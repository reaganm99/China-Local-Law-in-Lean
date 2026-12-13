import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第十五条（节选）　城镇各类管线及其检查井、箱柜和城镇道路附属设施，应当由其产权单位负责维修养护，
明示承办与办理环节
-/
def check_0a398d4df8c8_15 : Rule :=
  ⟨"城镇各类管线及其检查井、箱柜和城镇道路附属设施，应当", false, .unit, "其产权单位", .operation, "负责维修养护"⟩
theorem rule_0a398d4df8c8_15 (e : Evidence) :
    review check_0a398d4df8c8_15 e = .matched ↔ confirmed check_0a398d4df8c8_15 e :=
  matched_iff check_0a398d4df8c8_15 e
example : tests check_0a398d4df8c8_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
