import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第十二条（节选）　违反本条例规定，侵占中小学校用地的，由市、县（市）教育行政管理部门会同规划、国土资源行政管理部门责令限期退出，
会同机构与办理环节
-/
def check_926f2a0c6d85_12 : Rule :=
  ⟨"违反本条例规定，侵占中小学校用地的，由市、县（市）教育行政管理部门", "规划、国土资源行政管理部门", "责令限期退出", false⟩
theorem rule_926f2a0c6d85_12 (e : Evidence) :
    review check_926f2a0c6d85_12 e = .matched ↔ confirmed check_926f2a0c6d85_12 e :=
  matched_iff check_926f2a0c6d85_12 e
example : tests check_926f2a0c6d85_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第三十七条（节选）　维护、修缮标准由市住建部门会同城乡规划行政主管部门制定。
会同机构与办理环节
-/
def check_7677cf8e5ebb_37 : Rule :=
  ⟨"维护、修缮标准由市住建部门", "城乡规划行政主管部门", "制定", false⟩
theorem rule_7677cf8e5ebb_37 (e : Evidence) :
    review check_7677cf8e5ebb_37 e = .matched ↔ confirmed check_7677cf8e5ebb_37 e :=
  matched_iff check_7677cf8e5ebb_37 e
example : tests check_7677cf8e5ebb_37 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
