import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第五条（节选）　自治州、县（市）人民政府水行政主管部门会同自然资源部门、交通运输主管部门划定辖区内河道管理范围，
会同机构与办理环节
-/
def check_6a4b5f84a57c_5 : Rule :=
  ⟨"自治州、县（市）人民政府水行政主管部门", "自然资源部门、交通运输主管部门", "划定辖区内河道管理范围", false⟩
theorem rule_6a4b5f84a57c_5 (e : Evidence) :
    review check_6a4b5f84a57c_5 e = .matched ↔ confirmed check_6a4b5f84a57c_5 e :=
  matched_iff check_6a4b5f84a57c_5 e
example : tests check_6a4b5f84a57c_5 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
