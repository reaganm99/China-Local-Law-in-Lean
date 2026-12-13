import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第四十四条（节选）　市人民政府及其有关部门制定关于府澴河流域保护的政府规章和规范性文件，应当与武汉市、孝感市人民政府及其有关部门进行沟通协商。
与字限定与同案行为核对
-/
def check_df40b98d88bb_44 : Rule :=
  ⟨"市人民政府及其有关部门制定关于府澴河流域保护的政府规章和规范性文件，", false, .withParty, "武汉市、孝感市人民政府及其有关部门", "进行", "沟通协商"⟩
theorem rule_df40b98d88bb_44 (e : Evidence) :
    review check_df40b98d88bb_44 e = .matched ↔ confirmed check_df40b98d88bb_44 e :=
  matched_iff check_df40b98d88bb_44 e
example : tests check_df40b98d88bb_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
