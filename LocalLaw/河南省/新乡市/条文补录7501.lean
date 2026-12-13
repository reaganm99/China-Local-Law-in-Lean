import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第十条（节选）　网格长、网格员的配备、调整、考核、激励等事项的具体办法，由县（市）、区网格化服务管理主管部门会同财政、人力资源社会保障等部门制定。
会同机构与办理环节
-/
def check_b000c7a555cc_10 : Rule :=
  ⟨"网格长、网格员的配备、调整、考核、激励等事项的具体办法，由县（市）、区网格化服务管理主管部门", "财政、人力资源社会保障等部门", "制定", false⟩
theorem rule_b000c7a555cc_10 (e : Evidence) :
    review check_b000c7a555cc_10 e = .matched ↔ confirmed check_b000c7a555cc_10 e :=
  matched_iff check_b000c7a555cc_10 e
example : tests check_b000c7a555cc_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
