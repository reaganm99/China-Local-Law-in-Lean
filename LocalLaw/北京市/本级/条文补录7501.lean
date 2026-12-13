import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第五十三条（节选）　市人民政府会同国务院相关部门建立示范区科技创新和产业化促进中心服务平台，
会同机构与办理环节
-/
def check_735b9808b856_53 : Rule :=
  ⟨"市人民政府", "国务院相关部门", "建立示范区科技创新和产业化促进中心服务平台", false⟩
theorem rule_735b9808b856_53 (e : Evidence) :
    review check_735b9808b856_53 e = .matched ↔ confirmed check_735b9808b856_53 e :=
  matched_iff check_735b9808b856_53 e
example : tests check_735b9808b856_53 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第三十条（节选）　具体办法由市专利管理部门、市财政部门会同市科学技术、发展改革、经济和信息化等有关部门制定。
会同机构与办理环节
-/
def check_a8bf81800eda_30 : Rule :=
  ⟨"具体办法由市专利管理部门、市财政部门", "市科学技术、发展改革、经济和信息化等有关部门", "制定", false⟩
theorem rule_a8bf81800eda_30 (e : Evidence) :
    review check_a8bf81800eda_30 e = .matched ↔ confirmed check_a8bf81800eda_30 e :=
  matched_iff check_a8bf81800eda_30 e
example : tests check_a8bf81800eda_30 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第三十三条（节选）　市专利管理工作部门会同市科学技术、发展改革、经济和信息化、教育、农业农村等相关部门建立企业、高等院校、科研院所、社会组织等各类创新主体认定的专利考核指标体系，
会同机构与办理环节
-/
def check_a8bf81800eda_33 : Rule :=
  ⟨"市专利管理工作部门", "市科学技术、发展改革、经济和信息化、教育、农业农村等相关部门", "建立企业、高等院校、科研院所、社会组织等各类创新主体认定的专利考核指标体系", false⟩
theorem rule_a8bf81800eda_33 (e : Evidence) :
    review check_a8bf81800eda_33 e = .matched ↔ confirmed check_a8bf81800eda_33 e :=
  matched_iff check_a8bf81800eda_33 e
example : tests check_a8bf81800eda_33 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第五十二条（节选）　市交通部门会同有关部门建立货物多式联运公共信息平台，
会同机构与办理环节
-/
def check_00d0640f5c72_52 : Rule :=
  ⟨"市交通部门", "有关部门", "建立货物多式联运公共信息平台", false⟩
theorem rule_00d0640f5c72_52 (e : Evidence) :
    review check_00d0640f5c72_52 e = .matched ↔ confirmed check_00d0640f5c72_52 e :=
  matched_iff check_00d0640f5c72_52 e
example : tests check_00d0640f5c72_52 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第三十三条（节选）　市民政部门会同有关部门拟订并适时调整开放床位入住条件、补贴和收费标准。
会同机构与办理环节
-/
def check_a5d1e412c3da_33 : Rule :=
  ⟨"市民政部门", "有关部门", "拟订并适时调整开放床位入住条件、补贴和收费标准", false⟩
theorem rule_a5d1e412c3da_33 (e : Evidence) :
    review check_a5d1e412c3da_33 e = .matched ↔ confirmed check_a5d1e412c3da_33 e :=
  matched_iff check_a5d1e412c3da_33 e
example : tests check_a5d1e412c3da_33 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第七条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_b6dee3f2f244_7 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_b6dee3f2f244_7 (e : Evidence) :
    review check_b6dee3f2f244_7 e = .matched ↔ confirmed check_b6dee3f2f244_7 e :=
  matched_iff check_b6dee3f2f244_7 e
example : tests check_b6dee3f2f244_7 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第五十三条（节选）　市发展改革部门会同有关部门制定并公布节能技术和产品的推广目录；
会同机构与办理环节
-/
def check_5f0023bddd78_53 : Rule :=
  ⟨"市发展改革部门", "有关部门", "制定并公布节能技术和产品的推广目录", false⟩
theorem rule_5f0023bddd78_53 (e : Evidence) :
    review check_5f0023bddd78_53 e = .matched ↔ confirmed check_5f0023bddd78_53 e :=
  matched_iff check_5f0023bddd78_53 e
example : tests check_5f0023bddd78_53 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第九条（节选）　全市防洪规划由市水行政主管部门会同有关部门编制，
会同机构与办理环节
-/
def check_48a8b1488034_9 : Rule :=
  ⟨"全市防洪规划由市水行政主管部门", "有关部门", "编制", false⟩
theorem rule_48a8b1488034_9 (e : Evidence) :
    review check_48a8b1488034_9 e = .matched ↔ confirmed check_48a8b1488034_9 e :=
  matched_iff check_48a8b1488034_9 e
example : tests check_48a8b1488034_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第二十三条（节选）　农村地区市容环境卫生责任区的责任标准由市城市管理部门会同市农业农村等有关部门制定。
会同机构与办理环节
-/
def check_eece1816ecf7_23 : Rule :=
  ⟨"农村地区市容环境卫生责任区的责任标准由市城市管理部门", "市农业农村等有关部门", "制定", false⟩
theorem rule_eece1816ecf7_23 (e : Evidence) :
    review check_eece1816ecf7_23 e = .matched ↔ confirmed check_eece1816ecf7_23 e :=
  matched_iff check_eece1816ecf7_23 e
example : tests check_eece1816ecf7_23 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第十四条（节选）　重大建设项目的具体范围由市交通主管部门会同相关部门制定。
会同机构与办理环节
-/
def check_68a446d89fc1_14 : Rule :=
  ⟨"重大建设项目的具体范围由市交通主管部门", "相关部门", "制定", false⟩
theorem rule_68a446d89fc1_14 (e : Evidence) :
    review check_68a446d89fc1_14 e = .matched ↔ confirmed check_68a446d89fc1_14 e :=
  matched_iff check_68a446d89fc1_14 e
example : tests check_68a446d89fc1_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第三十一条（节选）　具体办法由市交通主管部门会同相关部门制定。
会同机构与办理环节
-/
def check_68a446d89fc1_31 : Rule :=
  ⟨"具体办法由市交通主管部门", "相关部门", "制定", false⟩
theorem rule_68a446d89fc1_31 (e : Evidence) :
    review check_68a446d89fc1_31 e = .matched ↔ confirmed check_68a446d89fc1_31 e :=
  matched_iff check_68a446d89fc1_31 e
example : tests check_68a446d89fc1_31 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第九条（节选）　市水行政部门会同有关部门制定生产建设项目水土流失预防和治理、生态清洁小流域建设和水土保持监测等水土保持技术标准。
会同机构与办理环节
-/
def check_59c897e1fced_9 : Rule :=
  ⟨"市水行政部门", "有关部门", "制定生产建设项目水土流失预防和治理、生态清洁小流域建设和水土保持监测等水土保持技术标准", false⟩
theorem rule_59c897e1fced_9 (e : Evidence) :
    review check_59c897e1fced_9 e = .matched ↔ confirmed check_59c897e1fced_9 e :=
  matched_iff check_59c897e1fced_9 e
example : tests check_59c897e1fced_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第六十八条（节选）　市水务部门会同市生态环境部门确定本市重点河段和重点湖泊最低生态环境用水量，
会同机构与办理环节
-/
def check_c07088b7d566_68 : Rule :=
  ⟨"市水务部门", "市生态环境部门", "确定本市重点河段和重点湖泊最低生态环境用水量", false⟩
theorem rule_c07088b7d566_68 (e : Evidence) :
    review check_c07088b7d566_68 e = .matched ↔ confirmed check_c07088b7d566_68 e :=
  matched_iff check_c07088b7d566_68 e
example : tests check_c07088b7d566_68 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第二十二条（节选）　本市地籍测绘规划由市测绘行政主管部门会同市国土房屋行政主管部门编制，
会同机构与办理环节
-/
def check_c48ba73bd3a9_22 : Rule :=
  ⟨"本市地籍测绘规划由市测绘行政主管部门", "市国土房屋行政主管部门", "编制", false⟩
theorem rule_c48ba73bd3a9_22 (e : Evidence) :
    review check_c48ba73bd3a9_22 e = .matched ↔ confirmed check_c48ba73bd3a9_22 e :=
  matched_iff check_c48ba73bd3a9_22 e
example : tests check_c48ba73bd3a9_22 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第二十八条（节选）　具体办法由市商务部门会同市农业农村部门制定。
会同机构与办理环节
-/
def check_1cbc7a1b3f49_28 : Rule :=
  ⟨"具体办法由市商务部门", "市农业农村部门", "制定", false⟩
theorem rule_1cbc7a1b3f49_28 (e : Evidence) :
    review check_1cbc7a1b3f49_28 e = .matched ↔ confirmed check_1cbc7a1b3f49_28 e :=
  matched_iff check_1cbc7a1b3f49_28 e
example : tests check_1cbc7a1b3f49_28 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第三十八条（节选）　知识产权部门会同商务等部门组织实施商标品牌战略工程，
会同机构与办理环节
-/
def check_37cf4ece56e5_38 : Rule :=
  ⟨"知识产权部门", "商务等部门", "组织实施商标品牌战略工程", false⟩
theorem rule_37cf4ece56e5_38 (e : Evidence) :
    review check_37cf4ece56e5_38 e = .matched ↔ confirmed check_37cf4ece56e5_38 e :=
  matched_iff check_37cf4ece56e5_38 e
example : tests check_37cf4ece56e5_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第二十四条（节选）　市交通主管部门所属的道路运输管理机构会同市商务、住房和城乡建设、农业农村、城市管理等相关部门建立协调配合机制，
会同机构与办理环节
-/
def check_80728dd05c7f_24 : Rule :=
  ⟨"市交通主管部门所属的道路运输管理机构", "市商务、住房和城乡建设、农业农村、城市管理等相关部门", "建立协调配合机制", false⟩
theorem rule_80728dd05c7f_24 (e : Evidence) :
    review check_80728dd05c7f_24 e = .matched ↔ confirmed check_80728dd05c7f_24 e :=
  matched_iff check_80728dd05c7f_24 e
example : tests check_80728dd05c7f_24 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第四十九条（节选）　涉及调整劳动关系的重大问题，由劳动保障行政部门会同同级工会和企业组织协调处理。
会同机构与办理环节
-/
def check_6c4a53bd9021_49 : Rule :=
  ⟨"涉及调整劳动关系的重大问题，由劳动保障行政部门", "同级工会和企业组织", "协调处理", false⟩
theorem rule_6c4a53bd9021_49 (e : Evidence) :
    review check_6c4a53bd9021_49 e = .matched ↔ confirmed check_6c4a53bd9021_49 e :=
  matched_iff check_6c4a53bd9021_49 e
example : tests check_6c4a53bd9021_49 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第三十五条（节选）　对代表性项目集中、形式和内涵保持完整、彰显古都文化和京味文化的特定区域，市文化和旅游主管部门应当会同有关部门和区人民政府制定专项保护规划，
会同机构与办理环节
-/
def check_b5d83e6244aa_35 : Rule :=
  ⟨"对代表性项目集中、形式和内涵保持完整、彰显古都文化和京味文化的特定区域，市文化和旅游主管部门应当", "有关部门和区人民政府", "制定专项保护规划", false⟩
theorem rule_b5d83e6244aa_35 (e : Evidence) :
    review check_b5d83e6244aa_35 e = .matched ↔ confirmed check_b5d83e6244aa_35 e :=
  matched_iff check_b5d83e6244aa_35 e
example : tests check_b5d83e6244aa_35 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
