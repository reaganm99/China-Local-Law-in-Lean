import Std

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2016-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国城乡规划法》办法»

/- 原文
第二十五条　建设单位应当在取得选址意见书后2年内取得建设用地规划许可证；期满需要延续的，应当在期限届满30日前向城乡规划主管部门提出申请，经批准可以延续1次，期限不得超过2年。未获得延续批准或者在规定的期限内未取得建设用地规划许可证的，选址意见书失效。
-/

/- 选址意见书延期。期满需要延续的，应至少提前三十日向城乡规划主管部门申请，经批准可延续一次，期限不超过两年。 -/
def siteOpinionExtensionMeetsRequirements (needed correctAuthority approved : Bool)
    (daysBefore previousExtensions extensionYears : Nat) : Prop :=
  needed = true ∧ correctAuthority = true ∧ approved = true ∧
    30 ≤ daysBefore ∧ previousExtensions = 0 ∧ extensionYears ≤ 2

theorem no_second_site_opinion_extension
    {needed correctAuthority approved : Bool}
    {daysBefore previousExtensions extensionYears : Nat}
    (prior : 0 < previousExtensions) :
    ¬ siteOpinionExtensionMeetsRequirements needed correctAuthority approved
      daysBefore previousExtensions extensionYears := by
  intro meets
  exact (Nat.ne_of_gt prior) meets.2.2.2.2.1

example : siteOpinionExtensionMeetsRequirements true true true 30 0 2 := by
  unfold siteOpinionExtensionMeetsRequirements
  decide

example : ¬ siteOpinionExtensionMeetsRequirements true true true 29 0 2 := by
  unfold siteOpinionExtensionMeetsRequirements
  decide

/- 原文
第四十四条　城乡规划主管部门或者自治区人民政府确定的镇人民政府审查规划许可申请时，对申请事项直接关系他人重大利益，且在已经公布的控制性详细规划、修建性详细规划和建设工程设计方案的总平面图中未明确的，应当在建设工程所涉区域进行公告。公告的期限不少于20日。申请人、利害关系人享有陈述权和申辩权，城乡规划主管部门或者自治区人民政府确定的镇人民政府应当听取申请人、利害关系人的意见。申请人、利害关系人要求听证的，应当依法组织听证。
-/

/- 规划许可审查中公告的触发与期限。申请事项直接关系他人重大利益且在公布的三类材料中均未明确时，须在建设工程所涉区域公告不少于二十日。 -/
def planningNoticeMeetsRequirements
    (directMajorInterest specifiedInPublishedMaterials postedInProjectArea : Bool)
    (noticeDays : Nat) : Prop :=
  (directMajorInterest = true ∧ specifiedInPublishedMaterials = false) →
    postedInProjectArea = true ∧ 20 ≤ noticeDays

theorem triggered_notice_minimum (noticeDays : Nat) :
    planningNoticeMeetsRequirements true false true noticeDays ↔
      20 ≤ noticeDays := by
  simp [planningNoticeMeetsRequirements]

example : planningNoticeMeetsRequirements true false true 20 := by
  unfold planningNoticeMeetsRequirements
  decide

example : ¬ planningNoticeMeetsRequirements true false true 19 := by
  unfold planningNoticeMeetsRequirements
  decide

example : planningNoticeMeetsRequirements true true false 0 := by
  unfold planningNoticeMeetsRequirements
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国城乡规划法》办法»
