import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第五十条（节选）　市、县（区）人民政府及其有关部门应当与人民法院建立市场主体破产协调联动机制，
与字限定与同案行为核对
-/
def check_3d593e3ad18e_50 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", false, .withParty, "人民法院", "建立", "市场主体破产协调联动机制"⟩
theorem rule_3d593e3ad18e_50 (e : Evidence) :
    review check_3d593e3ad18e_50 e = .matched ↔ confirmed check_3d593e3ad18e_50 e :=
  matched_iff check_3d593e3ad18e_50 e
example : tests check_3d593e3ad18e_50 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第五十九条（节选）　市、区县人民政府住房和城乡建设、自然资源主管部门可以与供水、供电、供燃气和建设工程勘察、设计、施工、监理单位建立行政执法协助机制，
与字限定与同案行为核对
-/
def check_f8d46ccd85fa_59 : Rule :=
  ⟨"市、区县人民政府住房和城乡建设、自然资源主管部门", true, .withParty, "供水、供电、供燃气和建设工程勘察、设计、施工、监理单位", "建立", "行政执法协助机制"⟩
theorem rule_f8d46ccd85fa_59 (e : Evidence) :
    review check_f8d46ccd85fa_59 e = .matched ↔ confirmed check_f8d46ccd85fa_59 e :=
  matched_iff check_f8d46ccd85fa_59 e
example : tests check_f8d46ccd85fa_59 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
