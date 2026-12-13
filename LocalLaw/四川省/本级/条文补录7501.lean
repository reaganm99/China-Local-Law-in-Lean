import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第六条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_77dc3832dd4d_6 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_77dc3832dd4d_6 (e : Evidence) :
    review check_77dc3832dd4d_6 e = .matched ↔ confirmed check_77dc3832dd4d_6 e :=
  matched_iff check_77dc3832dd4d_6 e
example : tests check_77dc3832dd4d_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第八条（节选）　全省水资源综合规划，由省水行政主管部门会同省级有关部门编制，
会同机构与办理环节
-/
def check_86573cdf3649_8 : Rule :=
  ⟨"全省水资源综合规划，由省水行政主管部门", "省级有关部门", "编制", false⟩
theorem rule_86573cdf3649_8 (e : Evidence) :
    review check_86573cdf3649_8 e = .matched ↔ confirmed check_86573cdf3649_8 e :=
  matched_iff check_86573cdf3649_8 e
example : tests check_86573cdf3649_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第八条（节选）　矿山企业的主管部门会同劳动行政部门依法对矿长和分管安全工作的副矿长进行安全知识培训、考核；
会同机构与办理环节
-/
def check_c96271d04ce1_8 : Rule :=
  ⟨"矿山企业的主管部门", "劳动行政部门", "依法对矿长和分管安全工作的副矿长进行安全知识培训、考核", false⟩
theorem rule_c96271d04ce1_8 (e : Evidence) :
    review check_c96271d04ce1_8 e = .matched ↔ confirmed check_c96271d04ce1_8 e :=
  matched_iff check_c96271d04ce1_8 e
example : tests check_c96271d04ce1_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第二十八条（节选）　县级以上地方人民政府节能主管部门会同同级有关部门负责向重点用能单位下达节能目标，
会同机构与办理环节
-/
def check_085d916a94dc_28 : Rule :=
  ⟨"县级以上地方人民政府节能主管部门", "同级有关部门", "负责向重点用能单位下达节能目标", false⟩
theorem rule_085d916a94dc_28 (e : Evidence) :
    review check_085d916a94dc_28 e = .matched ↔ confirmed check_085d916a94dc_28 e :=
  matched_iff check_085d916a94dc_28 e
example : tests check_085d916a94dc_28 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第十六条（节选）　企业事业单位从事专利管理工作人员职称评定的具体办法由省管理专利工作的部门会同省人力资源和社会保障部门另行制定。
会同机构与办理环节
-/
def check_f1f6318e690d_16 : Rule :=
  ⟨"企业事业单位从事专利管理工作人员职称评定的具体办法由省管理专利工作的部门", "省人力资源和社会保障部门", "另行制定", false⟩
theorem rule_f1f6318e690d_16 (e : Evidence) :
    review check_f1f6318e690d_16 e = .matched ↔ confirmed check_f1f6318e690d_16 e :=
  matched_iff check_f1f6318e690d_16 e
example : tests check_f1f6318e690d_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第十一条（节选）　省人民政府住房城乡建设主管部门会同相关部门指导市（州）、县（市、区）人民政府开展传统村落资源的普查登记，
会同机构与办理环节
-/
def check_2faf9ab3acd2_11 : Rule :=
  ⟨"省人民政府住房城乡建设主管部门", "相关部门", "指导市（州）、县（市、区）人民政府开展传统村落资源的普查登记", false⟩
theorem rule_2faf9ab3acd2_11 (e : Evidence) :
    review check_2faf9ab3acd2_11 e = .matched ↔ confirmed check_2faf9ab3acd2_11 e :=
  matched_iff check_2faf9ab3acd2_11 e
example : tests check_2faf9ab3acd2_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第十二条（节选）　具体办法由省人民政府住房城乡建设主管部门会同相关部门制定。
会同机构与办理环节
-/
def check_2faf9ab3acd2_12 : Rule :=
  ⟨"具体办法由省人民政府住房城乡建设主管部门", "相关部门", "制定", false⟩
theorem rule_2faf9ab3acd2_12 (e : Evidence) :
    review check_2faf9ab3acd2_12 e = .matched ↔ confirmed check_2faf9ab3acd2_12 e :=
  matched_iff check_2faf9ab3acd2_12 e
example : tests check_2faf9ab3acd2_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第十四条（节选）　省、市（州）人民政府住房城乡建设主管部门会同相关部门建立传统村落保护发展专家库，
会同机构与办理环节
-/
def check_2faf9ab3acd2_14 : Rule :=
  ⟨"省、市（州）人民政府住房城乡建设主管部门", "相关部门", "建立传统村落保护发展专家库", false⟩
theorem rule_2faf9ab3acd2_14 (e : Evidence) :
    review check_2faf9ab3acd2_14 e = .matched ↔ confirmed check_2faf9ab3acd2_14 e :=
  matched_iff check_2faf9ab3acd2_14 e
example : tests check_2faf9ab3acd2_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第五十五条（节选）　司法行政部门应当会同有关部门和单位建立完善公共法律服务首问负责、服务承诺、投诉处理和反馈、信息公开等制度机制，
会同机构与办理环节
-/
def check_711c07427cd1_55 : Rule :=
  ⟨"司法行政部门应当", "有关部门和单位", "建立完善公共法律服务首问负责、服务承诺、投诉处理和反馈、信息公开等制度机制", false⟩
theorem rule_711c07427cd1_55 (e : Evidence) :
    review check_711c07427cd1_55 e = .matched ↔ confirmed check_711c07427cd1_55 e :=
  matched_iff check_711c07427cd1_55 e
example : tests check_711c07427cd1_55 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第四十二条（节选）　县（市、区）人民政府交通运输主管部门应当会同有关部门、乡（镇）人民政府编制县道、乡道养护工程年度计划，
会同机构与办理环节
-/
def check_a98e25c936a4_42 : Rule :=
  ⟨"县（市、区）人民政府交通运输主管部门应当", "有关部门、乡（镇）人民政府", "编制县道、乡道养护工程年度计划", false⟩
theorem rule_a98e25c936a4_42 (e : Evidence) :
    review check_a98e25c936a4_42 e = .matched ↔ confirmed check_a98e25c936a4_42 e :=
  matched_iff check_a98e25c936a4_42 e
example : tests check_a98e25c936a4_42 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第十二条（节选）　省人民政府生态环境主管部门会同有关部门建立全省固体废物污染防治信息化管理平台，
会同机构与办理环节
-/
def check_4c3f3d7c25e8_12 : Rule :=
  ⟨"省人民政府生态环境主管部门", "有关部门", "建立全省固体废物污染防治信息化管理平台", false⟩
theorem rule_4c3f3d7c25e8_12 (e : Evidence) :
    review check_4c3f3d7c25e8_12 e = .matched ↔ confirmed check_4c3f3d7c25e8_12 e :=
  matched_iff check_4c3f3d7c25e8_12 e
example : tests check_4c3f3d7c25e8_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第十六条（节选）　县级以上机关事务管理部门会同有关部门统筹机关办公和公共服务需求，
会同机构与办理环节
-/
def check_95d83ec817d1_16 : Rule :=
  ⟨"县级以上机关事务管理部门", "有关部门", "统筹机关办公和公共服务需求", false⟩
theorem rule_95d83ec817d1_16 (e : Evidence) :
    review check_95d83ec817d1_16 e = .matched ↔ confirmed check_95d83ec817d1_16 e :=
  matched_iff check_95d83ec817d1_16 e
example : tests check_95d83ec817d1_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第二十四条（节选）　县级以上机关事务管理部门会同有关部门负责机关服务保障工作，
会同机构与办理环节
-/
def check_95d83ec817d1_24 : Rule :=
  ⟨"县级以上机关事务管理部门", "有关部门", "负责机关服务保障工作", false⟩
theorem rule_95d83ec817d1_24 (e : Evidence) :
    review check_95d83ec817d1_24 e = .matched ↔ confirmed check_95d83ec817d1_24 e :=
  matched_iff check_95d83ec817d1_24 e
example : tests check_95d83ec817d1_24 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第二十九条（节选）　逾期拒不火化的，由殡葬管理机构会同乡（镇）人民政府或城市街道办事处组织将遗体强行火化，
会同机构与办理环节
-/
def check_9ebfc8ee6000_29 : Rule :=
  ⟨"逾期拒不火化的，由殡葬管理机构", "乡（镇）人民政府或城市街道办事处", "组织将遗体强行火化", false⟩
theorem rule_9ebfc8ee6000_29 (e : Evidence) :
    review check_9ebfc8ee6000_29 e = .matched ↔ confirmed check_9ebfc8ee6000_29 e :=
  matched_iff check_9ebfc8ee6000_29 e
example : tests check_9ebfc8ee6000_29 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第二十六条（节选）　年检收费标准由省地质矿产行政主管部门会同省财政、物价部门制定。
会同机构与办理环节
-/
def check_0f49f4e0d995_26 : Rule :=
  ⟨"年检收费标准由省地质矿产行政主管部门", "省财政、物价部门", "制定", false⟩
theorem rule_0f49f4e0d995_26 (e : Evidence) :
    review check_0f49f4e0d995_26 e = .matched ↔ confirmed check_0f49f4e0d995_26 e :=
  matched_iff check_0f49f4e0d995_26 e
example : tests check_0f49f4e0d995_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第三十三条（节选）　省人民政府教育行政部门会同人力资源社会保障等有关部门建立全省统一的职业教育招生平台，
会同机构与办理环节
-/
def check_3198c03cb11b_33 : Rule :=
  ⟨"省人民政府教育行政部门", "人力资源社会保障等有关部门", "建立全省统一的职业教育招生平台", false⟩
theorem rule_3198c03cb11b_33 (e : Evidence) :
    review check_3198c03cb11b_33 e = .matched ↔ confirmed check_3198c03cb11b_33 e :=
  matched_iff check_3198c03cb11b_33 e
example : tests check_3198c03cb11b_33 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第五十四条（节选）　省人民政府教育行政部门、人力资源社会保障行政部门会同有关部门建立全省统一的校企合作信息服务平台，
会同机构与办理环节
-/
def check_3198c03cb11b_54 : Rule :=
  ⟨"省人民政府教育行政部门、人力资源社会保障行政部门", "有关部门", "建立全省统一的校企合作信息服务平台", false⟩
theorem rule_3198c03cb11b_54 (e : Evidence) :
    review check_3198c03cb11b_54 e = .matched ↔ confirmed check_3198c03cb11b_54 e :=
  matched_iff check_3198c03cb11b_54 e
example : tests check_3198c03cb11b_54 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第十三条（节选）　省环境保护行政主管部门会同省级有关自然保护区行政主管部门编制全省自然保护区总体规划，
会同机构与办理环节
-/
def check_b90efb018fd0_13 : Rule :=
  ⟨"省环境保护行政主管部门", "省级有关自然保护区行政主管部门", "编制全省自然保护区总体规划", false⟩
theorem rule_b90efb018fd0_13 (e : Evidence) :
    review check_b90efb018fd0_13 e = .matched ↔ confirmed check_b90efb018fd0_13 e :=
  matched_iff check_b90efb018fd0_13 e
example : tests check_b90efb018fd0_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第五十一条（节选）　本条例所称的交通不便的边远地区由省邮政管理部门会同省财政主管部门共同确定。
会同机构与办理环节
-/
def check_128215ca4c03_51 : Rule :=
  ⟨"本条例所称的交通不便的边远地区由省邮政管理部门", "省财政主管部门", "共同确定", false⟩
theorem rule_128215ca4c03_51 (e : Evidence) :
    review check_128215ca4c03_51 e = .matched ↔ confirmed check_128215ca4c03_51 e :=
  matched_iff check_128215ca4c03_51 e
example : tests check_128215ca4c03_51 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第二十条（节选）　全省长江水源涵养保护综合规划，由省国土管理部门会同有关部门组织编制，
会同机构与办理环节
-/
def check_7a3dcbde77b3_20 : Rule :=
  ⟨"全省长江水源涵养保护综合规划，由省国土管理部门", "有关部门", "组织编制", false⟩
theorem rule_7a3dcbde77b3_20 (e : Evidence) :
    review check_7a3dcbde77b3_20 e = .matched ↔ confirmed check_7a3dcbde77b3_20 e :=
  matched_iff check_7a3dcbde77b3_20 e
example : tests check_7a3dcbde77b3_20 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第四十条（节选）　具体办法由省人民政府交通运输主管部门会同有关部门另行制定。
会同机构与办理环节
-/
def check_e5669cdbddaf_40 : Rule :=
  ⟨"具体办法由省人民政府交通运输主管部门", "有关部门", "另行制定", false⟩
theorem rule_e5669cdbddaf_40 (e : Evidence) :
    review check_e5669cdbddaf_40 e = .matched ↔ confirmed check_e5669cdbddaf_40 e :=
  matched_iff check_e5669cdbddaf_40 e
example : tests check_e5669cdbddaf_40 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
