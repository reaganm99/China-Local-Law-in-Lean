import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第六条（节选）　在本规定第四条规定以外的区域开采砂、石、土，由市资源规划管理部门会同市建设、生态环境、林业、园林绿化、农业、水利、水土保持等行政管理部门划定开采区域和编制开采规划，
会同机构与办理环节
-/
def check_ec0c86a69adf_6 : Rule :=
  ⟨"在本规定第四条规定以外的区域开采砂、石、土，由市资源规划管理部门", "市建设、生态环境、林业、园林绿化、农业、水利、水土保持等行政管理部门", "划定开采区域和编制开采规划", false⟩
theorem rule_ec0c86a69adf_6 (e : Evidence) :
    review check_ec0c86a69adf_6 e = .matched ↔ confirmed check_ec0c86a69adf_6 e :=
  matched_iff check_ec0c86a69adf_6 e
example : tests check_ec0c86a69adf_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
