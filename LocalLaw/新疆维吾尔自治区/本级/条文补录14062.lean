import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第十五条（节选）　国民经济和社会发展总体规划由县级以上人民政府组织编制，本级人民政府发展和改革部门会同有关部门负责拟订规划草案。
会同机构与办理环节
-/
def check_5d7268523e8a_15 : Rule :=
  ⟨"国民经济和社会发展总体规划由县级以上人民政府组织编制，本级人民政府发展和改革部门", "有关部门", "负责拟订规划草案", false⟩
theorem rule_5d7268523e8a_15 (e : Evidence) :
    review check_5d7268523e8a_15 e = .matched ↔ confirmed check_5d7268523e8a_15 e :=
  matched_iff check_5d7268523e8a_15 e
example : tests check_5d7268523e8a_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第十九条（节选）　国民经济和社会发展年度计划由县级以上人民政府组织编制，本级人民政府发展和改革部门会同有关部门负责拟定计划草案。
会同机构与办理环节
-/
def check_5d7268523e8a_19 : Rule :=
  ⟨"国民经济和社会发展年度计划由县级以上人民政府组织编制，本级人民政府发展和改革部门", "有关部门", "负责拟定计划草案", false⟩
theorem rule_5d7268523e8a_19 (e : Evidence) :
    review check_5d7268523e8a_19 e = .matched ↔ confirmed check_5d7268523e8a_19 e :=
  matched_iff check_5d7268523e8a_19 e
example : tests check_5d7268523e8a_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第三十三条（节选）　县级以上人民政府农业农村、林业草原主管部门应当会同有关部门推进种业信用管理制度建设，
会同机构与办理环节
-/
def check_4d2536d2ddb1_33 : Rule :=
  ⟨"县级以上人民政府农业农村、林业草原主管部门应当", "有关部门", "推进种业信用管理制度建设", false⟩
theorem rule_4d2536d2ddb1_33 (e : Evidence) :
    review check_4d2536d2ddb1_33 e = .matched ↔ confirmed check_4d2536d2ddb1_33 e :=
  matched_iff check_4d2536d2ddb1_33 e
example : tests check_4d2536d2ddb1_33 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
