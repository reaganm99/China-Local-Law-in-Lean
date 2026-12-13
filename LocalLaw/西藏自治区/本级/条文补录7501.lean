import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第三十条（节选）　各级工会组织会同用人单位组织职工开展群众性的合理化建议、技术革新、劳动和技能竞赛活动，
会同机构与办理环节
-/
def check_6b3e1c481ee2_30 : Rule :=
  ⟨"各级工会组织", "用人单位", "组织职工开展群众性的合理化建议、技术革新、劳动和技能竞赛活动", false⟩
theorem rule_6b3e1c481ee2_30 (e : Evidence) :
    review check_6b3e1c481ee2_30 e = .matched ↔ confirmed check_6b3e1c481ee2_30 e :=
  matched_iff check_6b3e1c481ee2_30 e
example : tests check_6b3e1c481ee2_30 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第三十条（节选）　新型研究开发机构的认定和管理办法，由自治区人民政府科学技术行政部门会同自治区有关部门制定。
会同机构与办理环节
-/
def check_54079843570b_30 : Rule :=
  ⟨"新型研究开发机构的认定和管理办法，由自治区人民政府科学技术行政部门", "自治区有关部门", "制定", false⟩
theorem rule_54079843570b_30 (e : Evidence) :
    review check_54079843570b_30 e = .matched ↔ confirmed check_54079843570b_30 e :=
  matched_iff check_54079843570b_30 e
example : tests check_54079843570b_30 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第十八条（节选）　全国重点文物保护单位的建设控制地带，由自治区人民政府文物行政部门会同本级人民政府自然资源等有关部门划定。
会同机构与办理环节
-/
def check_51bd77633b37_18 : Rule :=
  ⟨"全国重点文物保护单位的建设控制地带，由自治区人民政府文物行政部门", "本级人民政府自然资源等有关部门", "划定", false⟩
theorem rule_51bd77633b37_18 (e : Evidence) :
    review check_51bd77633b37_18 e = .matched ↔ confirmed check_51bd77633b37_18 e :=
  matched_iff check_51bd77633b37_18 e
example : tests check_51bd77633b37_18 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第二十四条（节选）　司法行政部门会同有关部门组织开展法治宣传教育示范创建活动，
会同机构与办理环节
-/
def check_ea614c42eb4b_24 : Rule :=
  ⟨"司法行政部门", "有关部门", "组织开展法治宣传教育示范创建活动", false⟩
theorem rule_ea614c42eb4b_24 (e : Evidence) :
    review check_ea614c42eb4b_24 e = .matched ↔ confirmed check_ea614c42eb4b_24 e :=
  matched_iff check_ea614c42eb4b_24 e
example : tests check_ea614c42eb4b_24 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第十条（节选）　本条所指通信设施由城建部门会同自治区邮电通信主管部门制定设计标准，
会同机构与办理环节
-/
def check_c351da1cef2c_10 : Rule :=
  ⟨"本条所指通信设施由城建部门", "自治区邮电通信主管部门", "制定设计标准", false⟩
theorem rule_c351da1cef2c_10 (e : Evidence) :
    review check_c351da1cef2c_10 e = .matched ↔ confirmed check_c351da1cef2c_10 e :=
  matched_iff check_c351da1cef2c_10 e
example : tests check_c351da1cef2c_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
