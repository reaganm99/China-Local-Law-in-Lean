import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第三十八条（节选）　省人民代表大会每年举行会议时，省人民政府应当向会议提出关于本省上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
向字限定与同案行为核对
-/
def check_84590a6880d3_38 : Rule :=
  ⟨"省人民代表大会每年举行会议时，省人民政府", false, .toward, "会议", "提出", "关于本省上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_84590a6880d3_38 (e : Evidence) :
    review check_84590a6880d3_38 e = .matched ↔ confirmed check_84590a6880d3_38 e :=
  matched_iff check_84590a6880d3_38 e
example : tests check_84590a6880d3_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第四十五条（节选）　换届时，新的一届人民政府领导人员选举产生后，应当在两个月内提请人大常委会决定任命本级人民政府秘书长、厅长、局长、委员会主任等组成人员；
在字限定与同案行为核对
-/
def check_6d0701d9bc1f_45 : Rule :=
  ⟨"换届时，新的一届人民政府领导人员选举产生后，", false, .setting, "两个月内", "提请", "人大常委会决定任命本级人民政府秘书长、厅长、局长、委员会主任等组成人员"⟩
theorem rule_6d0701d9bc1f_45 (e : Evidence) :
    review check_6d0701d9bc1f_45 e = .matched ↔ confirmed check_6d0701d9bc1f_45 e :=
  matched_iff check_6d0701d9bc1f_45 e
example : tests check_6d0701d9bc1f_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第十六条（节选）　省人民政府交通运输主管部门应当对高速公路及其附属设施的养护情况进行检查，
对字限定与同案行为核对
-/
def check_b3ba3e7c2f82_16 : Rule :=
  ⟨"省人民政府交通运输主管部门", false, .regarding, "高速公路及其附属设施的养护情况", "进行", "检查"⟩
theorem rule_b3ba3e7c2f82_16 (e : Evidence) :
    review check_b3ba3e7c2f82_16 e = .matched ↔ confirmed check_b3ba3e7c2f82_16 e :=
  matched_iff check_b3ba3e7c2f82_16 e
example : tests check_b3ba3e7c2f82_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
