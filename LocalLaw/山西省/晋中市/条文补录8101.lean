import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第六条（节选）　市、县（市、区）人民政府应当与周边同级人民政府建立极端天气联防联控机制，
与字限定与同案行为核对
-/
def check_1c19816269e7_6 : Rule :=
  ⟨"市、县（市、区）人民政府", false, .withParty, "周边同级人民政府", "建立", "极端天气联防联控机制"⟩
theorem rule_1c19816269e7_6 (e : Evidence) :
    review check_1c19816269e7_6 e = .matched ↔ confirmed check_1c19816269e7_6 e :=
  matched_iff check_1c19816269e7_6 e
example : tests check_1c19816269e7_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第二十五条（节选）　市、县（市、区）人民政府环境卫生主管部门可以与相关主管部门建立执法联动机制，
与字限定与同案行为核对
-/
def check_9dc24a9dc065_25 : Rule :=
  ⟨"市、县（市、区）人民政府环境卫生主管部门", true, .withParty, "相关主管部门", "建立", "执法联动机制"⟩
theorem rule_9dc24a9dc065_25 (e : Evidence) :
    review check_9dc24a9dc065_25 e = .matched ↔ confirmed check_9dc24a9dc065_25 e :=
  matched_iff check_9dc24a9dc065_25 e
example : tests check_9dc24a9dc065_25 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
