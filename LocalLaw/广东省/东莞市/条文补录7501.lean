import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第六条（节选）　市人民政府、长安镇和黄江镇人民政府应当会同深圳市人民政府、相关区人民政府建立信息共享机制，
会同机构与办理环节
-/
def check_5f2ea196e95c_6 : Rule :=
  ⟨"市人民政府、长安镇和黄江镇人民政府应当", "深圳市人民政府、相关区人民政府", "建立信息共享机制", false⟩
theorem rule_5f2ea196e95c_6 (e : Evidence) :
    review check_5f2ea196e95c_6 e = .matched ↔ confirmed check_5f2ea196e95c_6 e :=
  matched_iff check_5f2ea196e95c_6 e
example : tests check_5f2ea196e95c_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
