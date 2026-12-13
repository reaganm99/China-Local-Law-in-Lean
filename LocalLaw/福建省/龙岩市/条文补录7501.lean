import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第三十七条（节选）　市人民政府应当会同梅州市人民政府建立汀江—韩江流域上下游暴雨灾害预警与响应工作联席会议制度，
会同机构与办理环节
-/
def check_26d719a891ec_37 : Rule :=
  ⟨"市人民政府应当", "梅州市人民政府", "建立汀江—韩江流域上下游暴雨灾害预警与响应工作联席会议制度", false⟩
theorem rule_26d719a891ec_37 (e : Evidence) :
    review check_26d719a891ec_37 e = .matched ↔ confirmed check_26d719a891ec_37 e :=
  matched_iff check_26d719a891ec_37 e
example : tests check_26d719a891ec_37 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
