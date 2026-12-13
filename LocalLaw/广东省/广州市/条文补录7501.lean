import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第十四条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_74b8b6e1b7e0_14 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_74b8b6e1b7e0_14 (e : Evidence) :
    review check_74b8b6e1b7e0_14 e = .matched ↔ confirmed check_74b8b6e1b7e0_14 e :=
  matched_iff check_74b8b6e1b7e0_14 e
example : tests check_74b8b6e1b7e0_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文节选
第十三条（节选）　长期失效充电设施的认定标准和管理办法由市工业和信息化主管部门会同相关单位制定公布。
会同机构与办理环节
-/
def check_1fe36ad3fe2d_13 : Rule :=
  ⟨"长期失效充电设施的认定标准和管理办法由市工业和信息化主管部门", "相关单位", "制定公布", false⟩
theorem rule_1fe36ad3fe2d_13 (e : Evidence) :
    review check_1fe36ad3fe2d_13 e = .matched ↔ confirmed check_1fe36ad3fe2d_13 e :=
  matched_iff check_1fe36ad3fe2d_13 e
example : tests check_1fe36ad3fe2d_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第四十九条（节选）　废旧电动自行车回收的具体办法，由市商务部门会同相关行政管理部门另行制定。
会同机构与办理环节
-/
def check_4d4de3aad202_49 : Rule :=
  ⟨"废旧电动自行车回收的具体办法，由市商务部门", "相关行政管理部门", "另行制定", false⟩
theorem rule_4d4de3aad202_49 (e : Evidence) :
    review check_4d4de3aad202_49 e = .matched ↔ confirmed check_4d4de3aad202_49 e :=
  matched_iff check_4d4de3aad202_49 e
example : tests check_4d4de3aad202_49 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
