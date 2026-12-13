import Std

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
国家库镜像公布日 2026-07-31，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
-/

namespace LocalLaw.«北京市».«本级».«北京市人民代表大会常务委员会财政经济工作监督办法»

/- 原文 · 第五十七条
第五十七条　市财政部门应当自市级决算批准之日起二十日内，批复市级各预算单位的部门决算；自批复市级部门决算后三十日内，将批复情况抄送财政经济工作机构（预算工作委员会）。
市财政等部门应当在市级决算批准后，依法及时公开市级决算、部门及所属二级单位决算。
-/

/-- 1 号「自市级决算批准之日起二十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft57 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (20 - (elapsed : Int))
  | _, _ => none

theorem notOverdue57 (elapsed : Nat) :
    ((∃ r : Int, daysLeft57 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 20) := by
  all_goals simp [daysLeft57] <;> omega

example : (daysLeft57 1 false 19, daysLeft57 1 false 20, daysLeft57 1 false 21, daysLeft57 1 true 20) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市人民代表大会常务委员会财政经济工作监督办法»


/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
北京市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
-/

namespace LocalLaw.«北京市».«本级».«北京市人民代表大会常务委员会财政经济工作监督办法».Extra60

/- 原文
第六十条　常务委员会应当在任期届满前的一年内，结合听取和审议国有资产管理情况综合报告开展专题询问，其他年份在听取和审议国有资产管理情况专项报告时可以根据需要开展专题询问。
-/

/- 国资报告的专题询问时点。任期届满前一年须结合综合报告询问，其他年听审专项报告可按需询问 -/
-- 第一项为应开展的专题询问，第二项为按需开展的权限。两项均为假时不从本款推出禁令。
def stateAssetSpecialInquiryTiming (finalTermYear comprehensiveAssetReport specialAssetReport inquiryNeeded : Bool) : Bool × Bool :=
  (finalTermYear && comprehensiveAssetReport, !finalTermYear && specialAssetReport && inquiryNeeded)

theorem stateAssetSpecialInquiryTimingBoundary (s n : Bool) :
    stateAssetSpecialInquiryTiming true true s n = (true, false) := by
  simp [stateAssetSpecialInquiryTiming]

example : stateAssetSpecialInquiryTiming true true true true = (true, false) := by decide
example : stateAssetSpecialInquiryTiming true false true true = (false, false) := by decide
example : stateAssetSpecialInquiryTiming false false true true = (false, true) := by decide
example : stateAssetSpecialInquiryTiming false false true false = (false, false) := by decide

/- 原文
第六十三条　常务委员会围绕年度国有资产管理情况报告议题组织开展专题调查研究，形成专题调查研究报告。
-/

/- 常委会国有资产专题调查研究。围绕年度国有资产管理报告开展专题调查研究并形成报告 -/
def annualStateAssetInvestigationReport (standingCommittee annualStateAssetTopic conductsSpecialStudy producesResearchReport : Bool) : Bool :=
  standingCommittee && annualStateAssetTopic && conductsSpecialStudy && producesResearchReport

theorem annualStateAssetInvestigationReportBoundary :
    annualStateAssetInvestigationReport true true true true = true ∧ annualStateAssetInvestigationReport true true true false = false := by decide

example : annualStateAssetInvestigationReport true true true true = true := by decide
example : annualStateAssetInvestigationReport true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市人民代表大会常务委员会财政经济工作监督办法».Extra60
