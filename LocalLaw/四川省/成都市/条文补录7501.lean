import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第四十一条（节选）　主管部门可以会同精神文明建设委员会办事机构对违反本条例规定的文明行为规范实施责任单位法定代表人或者主要负责人进行批评教育，
可选会同办理环节
-/
def check_fb6b8ec3676f_41 : Rule :=
  ⟨"主管部门可以", "精神文明建设委员会办事机构", "对违反本条例规定的文明行为规范实施责任单位法定代表人或者主要负责人进行批评教育", true⟩
theorem rule_fb6b8ec3676f_41 (e : Evidence) :
    review check_fb6b8ec3676f_41 e = .matched ↔ confirmed check_fb6b8ec3676f_41 e :=
  matched_iff check_fb6b8ec3676f_41 e
example : tests check_fb6b8ec3676f_41 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .unused, .pending] := by rfl

end LocalLaw.Supplement
