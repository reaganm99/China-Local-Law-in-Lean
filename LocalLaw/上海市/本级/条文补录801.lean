import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第四条（节选）　其他有关行政部门应当按照各自职责，做好专利保护工作。
职责分工事项
-/
def check_2bfa62861a85_4 : Rule := ⟨.allocated, "其他有关行政部门", "做好专利保护工作"⟩
theorem rule_2bfa62861a85_4 (x : Record) :
    assess check_2bfa62861a85_4 x = .missing ↔
      x.inScope check_2bfa62861a85_4.office check_2bfa62861a85_4.matter = .yes ∧
      allocation check_2bfa62861a85_4 x = .yes ∧ x.performed check_2bfa62861a85_4.office check_2bfa62861a85_4.matter = .no :=
  missing_iff _ _
example : tests check_2bfa62861a85_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第五条（节选）　市、区中医药管理部门负责本行政区域内的中医药管理工作。
直接负责事项
-/
def check_081afdb5775d_5 : Rule := ⟨.direct, "市、区中医药管理部门", "本行政区域内的中医药管理工作"⟩
theorem rule_081afdb5775d_5 (x : Record) :
    assess check_081afdb5775d_5 x = .missing ↔
      x.inScope check_081afdb5775d_5.office check_081afdb5775d_5.matter = .yes ∧
      allocation check_081afdb5775d_5 x = .yes ∧ x.performed check_081afdb5775d_5.office check_081afdb5775d_5.matter = .no :=
  missing_iff _ _
example : tests check_081afdb5775d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第二十四条（节选）　市渔业行政主管部门与生态环境、水务（海洋）等部门应当按照各自职责及时调查处理。
职责分工事项
-/
def check_33c7f98e845e_24 : Rule := ⟨.allocated, "市渔业行政主管部门与生态环境、水务（海洋）等部门", "及时调查处理"⟩
theorem rule_33c7f98e845e_24 (x : Record) :
    assess check_33c7f98e845e_24 x = .missing ↔
      x.inScope check_33c7f98e845e_24.office check_33c7f98e845e_24.matter = .yes ∧
      allocation check_33c7f98e845e_24 x = .yes ∧ x.performed check_33c7f98e845e_24.office check_33c7f98e845e_24.matter = .no :=
  missing_iff _ _
example : tests check_33c7f98e845e_24 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第五条（节选）　发展改革、公安、国资、财政、人力资源社会保障、规划资源、交通、应急管理等部门应当按照各自职责，共同做好校外实践教育管理和保障工作。
职责分工事项
-/
def check_528fa7c693c3_5 : Rule := ⟨.allocated, "发展改革、公安、国资、财政、人力资源社会保障、规划资源、交通、应急管理等部门", "共同做好校外实践教育管理和保障工作"⟩
theorem rule_528fa7c693c3_5 (x : Record) :
    assess check_528fa7c693c3_5 x = .missing ↔
      x.inScope check_528fa7c693c3_5.office check_528fa7c693c3_5.matter = .yes ∧
      allocation check_528fa7c693c3_5 x = .yes ∧ x.performed check_528fa7c693c3_5.office check_528fa7c693c3_5.matter = .no :=
  missing_iff _ _
example : tests check_528fa7c693c3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第四条（节选）　发展改革、公安、人力资源社会保障、财政、税务、医保、民政、统计、教育、市场监管、药品监管、房屋管理等部门在各自的职责范围内，做好相关管理工作。
职责分工事项
-/
def check_638d23623fa4_4 : Rule := ⟨.allocated, "发展改革、公安、人力资源社会保障、财政、税务、医保、民政、统计、教育、市场监管、药品监管、房屋管理等部门", "做好相关管理工作"⟩
theorem rule_638d23623fa4_4 (x : Record) :
    assess check_638d23623fa4_4 x = .missing ↔
      x.inScope check_638d23623fa4_4.office check_638d23623fa4_4.matter = .yes ∧
      allocation check_638d23623fa4_4 x = .yes ∧ x.performed check_638d23623fa4_4.office check_638d23623fa4_4.matter = .no :=
  missing_iff _ _
example : tests check_638d23623fa4_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第十一条（节选）　市和区卫生健康部门负责实施人口与计划生育实施方案的日常工作。
直接负责事项
-/
def check_638d23623fa4_11 : Rule := ⟨.direct, "市和区卫生健康部门", "实施人口与计划生育实施方案的日常工作"⟩
theorem rule_638d23623fa4_11 (x : Record) :
    assess check_638d23623fa4_11 x = .missing ↔
      x.inScope check_638d23623fa4_11.office check_638d23623fa4_11.matter = .yes ∧
      allocation check_638d23623fa4_11 x = .yes ∧ x.performed check_638d23623fa4_11.office check_638d23623fa4_11.matter = .no :=
  missing_iff _ _
example : tests check_638d23623fa4_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第四条（节选）　本市经济信息化、商务、政务服务、市场监管、住房城乡建设、规划资源、司法行政、地方金融、知识产权、数据等部门应当按照各自职责，做好优化营商环境相关工作。
职责分工事项
-/
def check_9f983cac7d49_4 : Rule := ⟨.allocated, "本市经济信息化、商务、政务服务、市场监管、住房城乡建设、规划资源、司法行政、地方金融、知识产权、数据等部门", "做好优化营商环境相关工作"⟩
theorem rule_9f983cac7d49_4 (x : Record) :
    assess check_9f983cac7d49_4 x = .missing ↔
      x.inScope check_9f983cac7d49_4.office check_9f983cac7d49_4.matter = .yes ∧
      allocation check_9f983cac7d49_4 x = .yes ∧ x.performed check_9f983cac7d49_4.office check_9f983cac7d49_4.matter = .no :=
  missing_iff _ _
example : tests check_9f983cac7d49_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第四十四条（节选）　市有关部门、区人民政府应当按照各自职责，做好进博会城市服务保障工作。
职责分工事项
-/
def check_56181f5cf451_44 : Rule := ⟨.allocated, "市有关部门、区人民政府", "做好进博会城市服务保障工作"⟩
theorem rule_56181f5cf451_44 (x : Record) :
    assess check_56181f5cf451_44 x = .missing ↔
      x.inScope check_56181f5cf451_44.office check_56181f5cf451_44.matter = .yes ∧
      allocation check_56181f5cf451_44 x = .yes ∧ x.performed check_56181f5cf451_44.office check_56181f5cf451_44.matter = .no :=
  missing_iff _ _
example : tests check_56181f5cf451_44 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第四条（节选）　市房屋行政管理部门负责全市物业管理的监督管理工作。
直接负责事项
-/
def check_8951bc663b8b_4 : Rule := ⟨.direct, "市房屋行政管理部门", "全市物业管理的监督管理工作"⟩
theorem rule_8951bc663b8b_4 (x : Record) :
    assess check_8951bc663b8b_4 x = .missing ↔
      x.inScope check_8951bc663b8b_4.office check_8951bc663b8b_4.matter = .yes ∧
      allocation check_8951bc663b8b_4 x = .yes ∧ x.performed check_8951bc663b8b_4.office check_8951bc663b8b_4.matter = .no :=
  missing_iff _ _
example : tests check_8951bc663b8b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第二条（节选）　劳动保障、民政、人事、工商、房地资源、统计等行政管理部门按照各自职责，协同实施本规定。
职责分工事项
-/
def check_0ef1299d72aa_2 : Rule := ⟨.allocated, "劳动保障、民政、人事、工商、房地资源、统计等行政管理部门", "协同实施本规定"⟩
theorem rule_0ef1299d72aa_2 (x : Record) :
    assess check_0ef1299d72aa_2 x = .missing ↔
      x.inScope check_0ef1299d72aa_2.office check_0ef1299d72aa_2.matter = .yes ∧
      allocation check_0ef1299d72aa_2 x = .yes ∧ x.performed check_0ef1299d72aa_2.office check_0ef1299d72aa_2.matter = .no :=
  missing_iff _ _
example : tests check_0ef1299d72aa_2 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第六条（节选）　市住房城乡建设管理部门负责本市住房租赁工作的综合协调。
直接负责事项
-/
def check_c9246deba8e8_6 : Rule := ⟨.direct, "市住房城乡建设管理部门", "本市住房租赁工作的综合协调"⟩
theorem rule_c9246deba8e8_6 (x : Record) :
    assess check_c9246deba8e8_6 x = .missing ↔
      x.inScope check_c9246deba8e8_6.office check_c9246deba8e8_6.matter = .yes ∧
      allocation check_c9246deba8e8_6 x = .yes ∧ x.performed check_c9246deba8e8_6.office check_c9246deba8e8_6.matter = .no :=
  missing_iff _ _
example : tests check_c9246deba8e8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第四条（节选）　卫生健康部门负责将运动健身纳入健康教育、疾病预防、健康管理等工作。
直接负责事项
-/
def check_5ebc768aea75_4 : Rule := ⟨.direct, "卫生健康部门", "将运动健身纳入健康教育、疾病预防、健康管理等工作"⟩
theorem rule_5ebc768aea75_4 (x : Record) :
    assess check_5ebc768aea75_4 x = .missing ↔
      x.inScope check_5ebc768aea75_4.office check_5ebc768aea75_4.matter = .yes ∧
      allocation check_5ebc768aea75_4 x = .yes ∧ x.performed check_5ebc768aea75_4.office check_5ebc768aea75_4.matter = .no :=
  missing_iff _ _
example : tests check_5ebc768aea75_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第二十八条（节选）　市体育、人力资源社会保障、公务员管理部门负责优秀运动员退役安置工作。
直接负责事项
-/
def check_5ebc768aea75_28 : Rule := ⟨.direct, "市体育、人力资源社会保障、公务员管理部门", "优秀运动员退役安置工作"⟩
theorem rule_5ebc768aea75_28 (x : Record) :
    assess check_5ebc768aea75_28 x = .missing ↔
      x.inScope check_5ebc768aea75_28.office check_5ebc768aea75_28.matter = .yes ∧
      allocation check_5ebc768aea75_28 x = .yes ∧ x.performed check_5ebc768aea75_28.office check_5ebc768aea75_28.matter = .no :=
  missing_iff _ _
example : tests check_5ebc768aea75_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第三十七条（节选）　规划资源、住房城乡建设管理、房屋管理等部门和消防救援机构应当按照各自职责，在规划审批、土地供应、建筑和房屋安全、消防安全等方面予以指导。
职责分工事项
-/
def check_5ebc768aea75_37 : Rule := ⟨.allocated, "规划资源、住房城乡建设管理、房屋管理等部门和消防救援机构", "在规划审批、土地供应、建筑和房屋安全、消防安全等方面予以指导"⟩
theorem rule_5ebc768aea75_37 (x : Record) :
    assess check_5ebc768aea75_37 x = .missing ↔
      x.inScope check_5ebc768aea75_37.office check_5ebc768aea75_37.matter = .yes ∧
      allocation check_5ebc768aea75_37 x = .yes ∧ x.performed check_5ebc768aea75_37.office check_5ebc768aea75_37.matter = .no :=
  missing_iff _ _
example : tests check_5ebc768aea75_37 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文节选
第五条（节选）　农业农村部门负责本行政区域内农业科技进步活动的协调推进、服务保障和监督管理。
直接负责事项
-/
def check_1c694a87be53_5 : Rule := ⟨.direct, "农业农村部门", "本行政区域内农业科技进步活动的协调推进、服务保障和监督管理"⟩
theorem rule_1c694a87be53_5 (x : Record) :
    assess check_1c694a87be53_5 x = .missing ↔
      x.inScope check_1c694a87be53_5.office check_1c694a87be53_5.matter = .yes ∧
      allocation check_1c694a87be53_5 x = .yes ∧ x.performed check_1c694a87be53_5.office check_1c694a87be53_5.matter = .no :=
  missing_iff _ _
example : tests check_1c694a87be53_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第四条（节选）　发展改革、经济信息化、财政、教育、卫生健康、人力资源社会保障、国有资产管理等行政管理部门按照各自职责，做好大型科学仪器设施共享的相关工作。
职责分工事项
-/
def check_3530722c2e52_4 : Rule := ⟨.allocated, "发展改革、经济信息化、财政、教育、卫生健康、人力资源社会保障、国有资产管理等行政管理部门", "做好大型科学仪器设施共享的相关工作"⟩
theorem rule_3530722c2e52_4 (x : Record) :
    assess check_3530722c2e52_4 x = .missing ↔
      x.inScope check_3530722c2e52_4.office check_3530722c2e52_4.matter = .yes ∧
      allocation check_3530722c2e52_4 x = .yes ∧ x.performed check_3530722c2e52_4.office check_3530722c2e52_4.matter = .no :=
  missing_iff _ _
example : tests check_3530722c2e52_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第三条（节选）　发展改革、财政、市场监管、规划资源、商务、金融、人力资源社会保障、绿化市容（林业）、科技、文化旅游、生态环境、水务、气象等部门应当按照各自职责，做好促进家庭农场发展的相关工作。
职责分工事项
-/
def check_b4a32d80851a_3 : Rule := ⟨.allocated, "发展改革、财政、市场监管、规划资源、商务、金融、人力资源社会保障、绿化市容（林业）、科技、文化旅游、生态环境、水务、气象等部门", "做好促进家庭农场发展的相关工作"⟩
theorem rule_b4a32d80851a_3 (x : Record) :
    assess check_b4a32d80851a_3 x = .missing ↔
      x.inScope check_b4a32d80851a_3.office check_b4a32d80851a_3.matter = .yes ∧
      allocation check_b4a32d80851a_3 x = .yes ∧ x.performed check_b4a32d80851a_3.office check_b4a32d80851a_3.matter = .no :=
  missing_iff _ _
example : tests check_b4a32d80851a_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第五条（节选）　市经济信息化行政管理部门负责组织、指导和协调电子商务的推广以及相关的信息化推进、管理工作。
直接负责事项
-/
def check_22cbefb63cac_5 : Rule := ⟨.direct, "市经济信息化行政管理部门", "组织、指导和协调电子商务的推广以及相关的信息化推进、管理工作"⟩
theorem rule_22cbefb63cac_5 (x : Record) :
    assess check_22cbefb63cac_5 x = .missing ↔
      x.inScope check_22cbefb63cac_5.office check_22cbefb63cac_5.matter = .yes ∧
      allocation check_22cbefb63cac_5 x = .yes ∧ x.performed check_22cbefb63cac_5.office check_22cbefb63cac_5.matter = .no :=
  missing_iff _ _
example : tests check_22cbefb63cac_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第四条（节选）　发展改革、财政、人力资源社会保障、地方金融、网信、市场监管、统计、公安、气象等部门按照各自职责，做好促进邮轮经济发展相关工作。
职责分工事项
-/
def check_233745c2c5d5_4 : Rule := ⟨.allocated, "发展改革、财政、人力资源社会保障、地方金融、网信、市场监管、统计、公安、气象等部门", "做好促进邮轮经济发展相关工作"⟩
theorem rule_233745c2c5d5_4 (x : Record) :
    assess check_233745c2c5d5_4 x = .missing ↔
      x.inScope check_233745c2c5d5_4.office check_233745c2c5d5_4.matter = .yes ∧
      allocation check_233745c2c5d5_4 x = .yes ∧ x.performed check_233745c2c5d5_4.office check_233745c2c5d5_4.matter = .no :=
  missing_iff _ _
example : tests check_233745c2c5d5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第四条（节选）　区、县电力行政管理部门按照各自职责，做好本行政区域内的电力设施保护和用电秩序维护工作。
职责分工事项
-/
def check_6db54d7417f6_4 : Rule := ⟨.allocated, "区、县电力行政管理部门", "做好本行政区域内的电力设施保护和用电秩序维护工作"⟩
theorem rule_6db54d7417f6_4 (x : Record) :
    assess check_6db54d7417f6_4 x = .missing ↔
      x.inScope check_6db54d7417f6_4.office check_6db54d7417f6_4.matter = .yes ∧
      allocation check_6db54d7417f6_4 x = .yes ∧ x.performed check_6db54d7417f6_4.office check_6db54d7417f6_4.matter = .no :=
  missing_iff _ _
example : tests check_6db54d7417f6_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第五条（节选）　市、区文化旅游部门负责本行政区域内公共图书馆管理工作。
直接负责事项
-/
def check_c502f98652d6_5 : Rule := ⟨.direct, "市、区文化旅游部门", "本行政区域内公共图书馆管理工作"⟩
theorem rule_c502f98652d6_5 (x : Record) :
    assess check_c502f98652d6_5 x = .missing ↔
      x.inScope check_c502f98652d6_5.office check_c502f98652d6_5.matter = .yes ∧
      allocation check_c502f98652d6_5 x = .yes ∧ x.performed check_c502f98652d6_5.office check_c502f98652d6_5.matter = .no :=
  missing_iff _ _
example : tests check_c502f98652d6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第五条（节选）　教育主管部门负责组织、指导校园文化活动、文化艺术普及、学校文化体育设施共享等工作。
直接负责事项
-/
def check_59b5edb871ff_5 : Rule := ⟨.direct, "教育主管部门", "组织、指导校园文化活动、文化艺术普及、学校文化体育设施共享等工作"⟩
theorem rule_59b5edb871ff_5 (x : Record) :
    assess check_59b5edb871ff_5 x = .missing ↔
      x.inScope check_59b5edb871ff_5.office check_59b5edb871ff_5.matter = .yes ∧
      allocation check_59b5edb871ff_5 x = .yes ∧ x.performed check_59b5edb871ff_5.office check_59b5edb871ff_5.matter = .no :=
  missing_iff _ _
example : tests check_59b5edb871ff_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第六条（节选）　公安机关负责辅警的招聘、管理和使用。
直接负责事项
-/
def check_69c4d6e20a33_6 : Rule := ⟨.direct, "公安机关", "辅警的招聘、管理和使用"⟩
theorem rule_69c4d6e20a33_6 (x : Record) :
    assess check_69c4d6e20a33_6 x = .missing ↔
      x.inScope check_69c4d6e20a33_6.office check_69c4d6e20a33_6.matter = .yes ∧
      allocation check_69c4d6e20a33_6 x = .yes ∧ x.performed check_69c4d6e20a33_6.office check_69c4d6e20a33_6.matter = .no :=
  missing_iff _ _
example : tests check_69c4d6e20a33_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第五条（节选）　市交通行政管理部门负责本市公路的管理工作。
直接负责事项
-/
def check_a738fb39af4d_5 : Rule := ⟨.direct, "市交通行政管理部门", "本市公路的管理工作"⟩
theorem rule_a738fb39af4d_5 (x : Record) :
    assess check_a738fb39af4d_5 x = .missing ↔
      x.inScope check_a738fb39af4d_5.office check_a738fb39af4d_5.matter = .yes ∧
      allocation check_a738fb39af4d_5 x = .yes ∧ x.performed check_a738fb39af4d_5.office check_a738fb39af4d_5.matter = .no :=
  missing_iff _ _
example : tests check_a738fb39af4d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第十五条（节选）　区人民政府负责养老设施布局专项规划在本行政区域的推进落实。
直接负责事项
-/
def check_47edc0560861_15 : Rule := ⟨.direct, "区人民政府", "养老设施布局专项规划在本行政区域的推进落实"⟩
theorem rule_47edc0560861_15 (x : Record) :
    assess check_47edc0560861_15 x = .missing ↔
      x.inScope check_47edc0560861_15.office check_47edc0560861_15.matter = .yes ∧
      allocation check_47edc0560861_15 x = .yes ∧ x.performed check_47edc0560861_15.office check_47edc0560861_15.matter = .no :=
  missing_iff _ _
example : tests check_47edc0560861_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第八十三条（节选）　发展改革、民政、住房城乡建设管理、规划资源、金融管理、房屋管理、市场监管等部门按照各自职责，做好规范指导工作。
职责分工事项
-/
def check_47edc0560861_83 : Rule := ⟨.allocated, "发展改革、民政、住房城乡建设管理、规划资源、金融管理、房屋管理、市场监管等部门", "做好规范指导工作"⟩
theorem rule_47edc0560861_83 (x : Record) :
    assess check_47edc0560861_83 x = .missing ↔
      x.inScope check_47edc0560861_83.office check_47edc0560861_83.matter = .yes ∧
      allocation check_47edc0560861_83 x = .yes ∧ x.performed check_47edc0560861_83.office check_47edc0560861_83.matter = .no :=
  missing_iff _ _
example : tests check_47edc0560861_83 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第四条（节选）　市场监管、公安、物价、教育、邮政、海关等行政管理部门按照各自职责，做好出版物发行的相关监督管理工作。
职责分工事项
-/
def check_d51453dc2516_4 : Rule := ⟨.allocated, "市场监管、公安、物价、教育、邮政、海关等行政管理部门", "做好出版物发行的相关监督管理工作"⟩
theorem rule_d51453dc2516_4 (x : Record) :
    assess check_d51453dc2516_4 x = .missing ↔
      x.inScope check_d51453dc2516_4.office check_d51453dc2516_4.matter = .yes ∧
      allocation check_d51453dc2516_4 x = .yes ∧ x.performed check_d51453dc2516_4.office check_d51453dc2516_4.matter = .no :=
  missing_iff _ _
example : tests check_d51453dc2516_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第三条（节选）　区人大常委会代表工作机构负责与人大街道工委的日常工作联系。
直接负责事项
-/
def check_6922a75821e5_3 : Rule := ⟨.direct, "区人大常委会代表工作机构", "与人大街道工委的日常工作联系"⟩
theorem rule_6922a75821e5_3 (x : Record) :
    assess check_6922a75821e5_3 x = .missing ↔
      x.inScope check_6922a75821e5_3.office check_6922a75821e5_3.matter = .yes ∧
      allocation check_6922a75821e5_3 x = .yes ∧ x.performed check_6922a75821e5_3.office check_6922a75821e5_3.matter = .no :=
  missing_iff _ _
example : tests check_6922a75821e5_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第十条（节选）　市数据部门负责协同监管服务平台的建设管理和运行维护。
直接负责事项
-/
def check_99fe222c87bb_10 : Rule := ⟨.direct, "市数据部门", "协同监管服务平台的建设管理和运行维护"⟩
theorem rule_99fe222c87bb_10 (x : Record) :
    assess check_99fe222c87bb_10 x = .missing ↔
      x.inScope check_99fe222c87bb_10.office check_99fe222c87bb_10.matter = .yes ∧
      allocation check_99fe222c87bb_10 x = .yes ∧ x.performed check_99fe222c87bb_10.office check_99fe222c87bb_10.matter = .no :=
  missing_iff _ _
example : tests check_99fe222c87bb_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第五条（节选）　文物管理部门负责历史文化名镇内文物保护的监督管理工作。
直接负责事项
-/
def check_7bb476508a3b_5 : Rule := ⟨.direct, "文物管理部门", "历史文化名镇内文物保护的监督管理工作"⟩
theorem rule_7bb476508a3b_5 (x : Record) :
    assess check_7bb476508a3b_5 x = .missing ↔
      x.inScope check_7bb476508a3b_5.office check_7bb476508a3b_5.matter = .yes ∧
      allocation check_7bb476508a3b_5 x = .yes ∧ x.performed check_7bb476508a3b_5.office check_7bb476508a3b_5.matter = .no :=
  missing_iff _ _
example : tests check_7bb476508a3b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第三条（节选）　市规划资源管理部门负责本市历史风貌区和优秀历史建筑保护的规划管理。
直接负责事项
-/
def check_2fb566997ab1_3 : Rule := ⟨.direct, "市规划资源管理部门", "本市历史风貌区和优秀历史建筑保护的规划管理"⟩
theorem rule_2fb566997ab1_3 (x : Record) :
    assess check_2fb566997ab1_3 x = .missing ↔
      x.inScope check_2fb566997ab1_3.office check_2fb566997ab1_3.matter = .yes ∧
      allocation check_2fb566997ab1_3 x = .yes ∧ x.performed check_2fb566997ab1_3.office check_2fb566997ab1_3.matter = .no :=
  missing_iff _ _
example : tests check_2fb566997ab1_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第五十六条（节选）　市发展改革、经济信息化、生态环境、住房城乡建设管理、交通、商务、市场监管、绿化市容、邮政管理等部门应当按照各自职责，加强对绿色转型相关活动的监督检查。
职责分工事项
-/
def check_0805a830aefd_56 : Rule := ⟨.allocated, "市发展改革、经济信息化、生态环境、住房城乡建设管理、交通、商务、市场监管、绿化市容、邮政管理等部门", "加强对绿色转型相关活动的监督检查"⟩
theorem rule_0805a830aefd_56 (x : Record) :
    assess check_0805a830aefd_56 x = .missing ↔
      x.inScope check_0805a830aefd_56.office check_0805a830aefd_56.matter = .yes ∧
      allocation check_0805a830aefd_56 x = .yes ∧ x.performed check_0805a830aefd_56.office check_0805a830aefd_56.matter = .no :=
  missing_iff _ _
example : tests check_0805a830aefd_56 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第二十六条（节选）　市、区人民政府负责组织实施发展规划。
直接负责事项
-/
def check_0cdb7b1f3301_26 : Rule := ⟨.direct, "市、区人民政府", "组织实施发展规划"⟩
theorem rule_0cdb7b1f3301_26 (x : Record) :
    assess check_0cdb7b1f3301_26 x = .missing ↔
      x.inScope check_0cdb7b1f3301_26.office check_0cdb7b1f3301_26.matter = .yes ∧
      allocation check_0cdb7b1f3301_26 x = .yes ∧ x.performed check_0cdb7b1f3301_26.office check_0cdb7b1f3301_26.matter = .no :=
  missing_iff _ _
example : tests check_0cdb7b1f3301_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第六条（节选）　区司法行政部门负责本行政区域内司法鉴定机构、司法鉴定人及其司法鉴定活动的日常监督管理。
直接负责事项
-/
def check_48d2c42b3aa9_6 : Rule := ⟨.direct, "区司法行政部门", "本行政区域内司法鉴定机构、司法鉴定人及其司法鉴定活动的日常监督管理"⟩
theorem rule_48d2c42b3aa9_6 (x : Record) :
    assess check_48d2c42b3aa9_6 x = .missing ↔
      x.inScope check_48d2c42b3aa9_6.office check_48d2c42b3aa9_6.matter = .yes ∧
      allocation check_48d2c42b3aa9_6 x = .yes ∧ x.performed check_48d2c42b3aa9_6.office check_48d2c42b3aa9_6.matter = .no :=
  missing_iff _ _
example : tests check_48d2c42b3aa9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第四条（节选）　各级市场监督管理部门负责对商品交易市场主体资格的确认和经营行为的监督管理。
直接负责事项
-/
def check_4f1af66b8aff_4 : Rule := ⟨.direct, "各级市场监督管理部门", "对商品交易市场主体资格的确认和经营行为的监督管理"⟩
theorem rule_4f1af66b8aff_4 (x : Record) :
    assess check_4f1af66b8aff_4 x = .missing ↔
      x.inScope check_4f1af66b8aff_4.office check_4f1af66b8aff_4.matter = .yes ∧
      allocation check_4f1af66b8aff_4 x = .yes ∧ x.performed check_4f1af66b8aff_4.office check_4f1af66b8aff_4.matter = .no :=
  missing_iff _ _
example : tests check_4f1af66b8aff_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第七条（节选）　农业农村、绿化市容部门按照各自职责对农用地土壤污染防治实施监督管理。
职责分工事项
-/
def check_8b94bdea824c_7 : Rule := ⟨.allocated, "农业农村、绿化市容部门", "对农用地土壤污染防治实施监督管理"⟩
theorem rule_8b94bdea824c_7 (x : Record) :
    assess check_8b94bdea824c_7 x = .missing ↔
      x.inScope check_8b94bdea824c_7.office check_8b94bdea824c_7.matter = .yes ∧
      allocation check_8b94bdea824c_7 x = .yes ∧ x.performed check_8b94bdea824c_7.office check_8b94bdea824c_7.matter = .no :=
  missing_iff _ _
example : tests check_8b94bdea824c_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第五条（节选）　市和区建设行政管理部门负责地下空间开发的建筑活动的监督管理和地下市政基础设施建设管理的协调工作。
直接负责事项
-/
def check_4e0a855a74b7_5 : Rule := ⟨.direct, "市和区建设行政管理部门", "地下空间开发的建筑活动的监督管理和地下市政基础设施建设管理的协调工作"⟩
theorem rule_4e0a855a74b7_5 (x : Record) :
    assess check_4e0a855a74b7_5 x = .missing ↔
      x.inScope check_4e0a855a74b7_5.office check_4e0a855a74b7_5.matter = .yes ∧
      allocation check_4e0a855a74b7_5 x = .yes ∧ x.performed check_4e0a855a74b7_5.office check_4e0a855a74b7_5.matter = .no :=
  missing_iff _ _
example : tests check_4e0a855a74b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第五条（节选）　本市有关行政部门按照各自职责做好地名工作。
职责分工事项
-/
def check_ca0bdcdcb82c_5 : Rule := ⟨.allocated, "本市有关行政部门", "做好地名工作"⟩
theorem rule_ca0bdcdcb82c_5 (x : Record) :
    assess check_ca0bdcdcb82c_5 x = .missing ↔
      x.inScope check_ca0bdcdcb82c_5.office check_ca0bdcdcb82c_5.matter = .yes ∧
      allocation check_ca0bdcdcb82c_5 x = .yes ∧ x.performed check_ca0bdcdcb82c_5.office check_ca0bdcdcb82c_5.matter = .no :=
  missing_iff _ _
example : tests check_ca0bdcdcb82c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第四条（节选）　市水务行政管理部门负责本市地面沉降防治工作中的地下水开采与回灌的监督管理。
直接负责事项
-/
def check_655bb45f217c_4 : Rule := ⟨.direct, "市水务行政管理部门", "本市地面沉降防治工作中的地下水开采与回灌的监督管理"⟩
theorem rule_655bb45f217c_4 (x : Record) :
    assess check_655bb45f217c_4 x = .missing ↔
      x.inScope check_655bb45f217c_4.office check_655bb45f217c_4.matter = .yes ∧
      allocation check_655bb45f217c_4 x = .yes ∧ x.performed check_655bb45f217c_4.office check_655bb45f217c_4.matter = .no :=
  missing_iff _ _
example : tests check_655bb45f217c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第十四条（节选）　市规划资源、水务行政管理部门应当根据各自职责，建立并完善地面沉降监测设施和防治设施的维护和运行管理制度。
职责分工事项
-/
def check_655bb45f217c_14 : Rule := ⟨.allocated, "市规划资源、水务行政管理部门", "建立并完善地面沉降监测设施和防治设施的维护和运行管理制度"⟩
theorem rule_655bb45f217c_14 (x : Record) :
    assess check_655bb45f217c_14 x = .missing ↔
      x.inScope check_655bb45f217c_14.office check_655bb45f217c_14.matter = .yes ∧
      allocation check_655bb45f217c_14 x = .yes ∧ x.performed check_655bb45f217c_14.office check_655bb45f217c_14.matter = .no :=
  missing_iff _ _
example : tests check_655bb45f217c_14 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第六条（节选）　市规划行政管理部门负责本市城乡规划管理工作。
直接负责事项
-/
def check_f9563f9fdfd6_6 : Rule := ⟨.direct, "市规划行政管理部门", "本市城乡规划管理工作"⟩
theorem rule_f9563f9fdfd6_6 (x : Record) :
    assess check_f9563f9fdfd6_6 x = .missing ↔
      x.inScope check_f9563f9fdfd6_6.office check_f9563f9fdfd6_6.matter = .yes ∧
      allocation check_f9563f9fdfd6_6 x = .yes ∧ x.performed check_f9563f9fdfd6_6.office check_f9563f9fdfd6_6.matter = .no :=
  missing_iff _ _
example : tests check_f9563f9fdfd6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第五条（节选）　发展改革、房屋管理、交通、生态环境、绿化市容、水务、文化旅游、应急管理、民防、财政、科技、民政等其他有关部门在各自职责范围内，协同开展城市更新相关工作。
职责分工事项
-/
def check_6b4826a0ef79_5 : Rule := ⟨.allocated, "发展改革、房屋管理、交通、生态环境、绿化市容、水务、文化旅游、应急管理、民防、财政、科技、民政等其他有关部门", "协同开展城市更新相关工作"⟩
theorem rule_6b4826a0ef79_5 (x : Record) :
    assess check_6b4826a0ef79_5 x = .missing ↔
      x.inScope check_6b4826a0ef79_5.office check_6b4826a0ef79_5.matter = .yes ∧
      allocation check_6b4826a0ef79_5 x = .yes ∧ x.performed check_6b4826a0ef79_5.office check_6b4826a0ef79_5.matter = .no :=
  missing_iff _ _
example : tests check_6b4826a0ef79_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第五条（节选）　建设、交通、绿化市容、水务、生态环境、市场监管、房屋管理、规划资源、公安、财政等行政管理部门按照各自职责，协同做好城市管理综合行政执法的相关工作。
职责分工事项
-/
def check_36f69333fd7f_5 : Rule := ⟨.allocated, "建设、交通、绿化市容、水务、生态环境、市场监管、房屋管理、规划资源、公安、财政等行政管理部门", "协同做好城市管理综合行政执法的相关工作"⟩
theorem rule_36f69333fd7f_5 (x : Record) :
    assess check_36f69333fd7f_5 x = .missing ↔
      x.inScope check_36f69333fd7f_5.office check_36f69333fd7f_5.matter = .yes ∧
      allocation check_36f69333fd7f_5 x = .yes ∧ x.performed check_36f69333fd7f_5.office check_36f69333fd7f_5.matter = .no :=
  missing_iff _ _
example : tests check_36f69333fd7f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第十四条（节选）　区城管执法部门以及街道办事处、乡镇人民政府负责本辖区内违法行为的查处。
直接负责事项
-/
def check_36f69333fd7f_14 : Rule := ⟨.direct, "区城管执法部门以及街道办事处、乡镇人民政府", "本辖区内违法行为的查处"⟩
theorem rule_36f69333fd7f_14 (x : Record) :
    assess check_36f69333fd7f_14 x = .missing ↔
      x.inScope check_36f69333fd7f_14.office check_36f69333fd7f_14.matter = .yes ∧
      allocation check_36f69333fd7f_14 x = .yes ∧ x.performed check_36f69333fd7f_14.office check_36f69333fd7f_14.matter = .no :=
  missing_iff _ _
example : tests check_36f69333fd7f_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第五条（节选）　市其他有关部门在各自职责范围内，开展外商投资相关工作。
职责分工事项
-/
def check_c9d2e14e3855_5 : Rule := ⟨.allocated, "市其他有关部门", "开展外商投资相关工作"⟩
theorem rule_c9d2e14e3855_5 (x : Record) :
    assess check_c9d2e14e3855_5 x = .missing ↔
      x.inScope check_c9d2e14e3855_5.office check_c9d2e14e3855_5.matter = .yes ∧
      allocation check_c9d2e14e3855_5 x = .yes ∧ x.performed check_c9d2e14e3855_5.office check_c9d2e14e3855_5.matter = .no :=
  missing_iff _ _
example : tests check_c9d2e14e3855_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第五条（节选）　市和区发展改革、经济信息化、规划资源管理部门、交通行政管理部门负责能源结构调整、产业结构调整、产业布局优化和交通运输结构调整工作。
直接负责事项
-/
def check_8cf39f0bccc5_5 : Rule := ⟨.direct, "市和区发展改革、经济信息化、规划资源管理部门、交通行政管理部门", "能源结构调整、产业结构调整、产业布局优化和交通运输结构调整工作"⟩
theorem rule_8cf39f0bccc5_5 (x : Record) :
    assess check_8cf39f0bccc5_5 x = .missing ↔
      x.inScope check_8cf39f0bccc5_5.office check_8cf39f0bccc5_5.matter = .yes ∧
      allocation check_8cf39f0bccc5_5 x = .yes ∧ x.performed check_8cf39f0bccc5_5.office check_8cf39f0bccc5_5.matter = .no :=
  missing_iff _ _
example : tests check_8cf39f0bccc5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第七条（节选）　各有关部门应当在各自的职责范围内做好妇女发展规划的实施、监测、评估等工作。
职责分工事项
-/
def check_60170d42a2fb_7 : Rule := ⟨.allocated, "各有关部门", "做好妇女发展规划的实施、监测、评估等工作"⟩
theorem rule_60170d42a2fb_7 (x : Record) :
    assess check_60170d42a2fb_7 x = .missing ↔
      x.inScope check_60170d42a2fb_7.office check_60170d42a2fb_7.matter = .yes ∧
      allocation check_60170d42a2fb_7 x = .yes ∧ x.performed check_60170d42a2fb_7.office check_60170d42a2fb_7.matter = .no :=
  missing_iff _ _
example : tests check_60170d42a2fb_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第十三条（节选）　区和乡镇人民政府负责相关规划在本行政区域的推进落实。
直接负责事项
-/
def check_c1af9d7fab8a_13 : Rule := ⟨.direct, "区和乡镇人民政府", "相关规划在本行政区域的推进落实"⟩
theorem rule_c1af9d7fab8a_13 (x : Record) :
    assess check_c1af9d7fab8a_13 x = .missing ↔
      x.inScope check_c1af9d7fab8a_13.office check_c1af9d7fab8a_13.matter = .yes ∧
      allocation check_c1af9d7fab8a_13 x = .yes ∧ x.performed check_c1af9d7fab8a_13.office check_c1af9d7fab8a_13.matter = .no :=
  missing_iff _ _
example : tests check_c1af9d7fab8a_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第九条（节选）　其他有关部门在各自职责范围内，做好安全生产相关工作。
职责分工事项
-/
def check_52431c4bad2c_9 : Rule := ⟨.allocated, "其他有关部门", "做好安全生产相关工作"⟩
theorem rule_52431c4bad2c_9 (x : Record) :
    assess check_52431c4bad2c_9 x = .missing ↔
      x.inScope check_52431c4bad2c_9.office check_52431c4bad2c_9.matter = .yes ∧
      allocation check_52431c4bad2c_9 x = .yes ∧ x.performed check_52431c4bad2c_9.office check_52431c4bad2c_9.matter = .no :=
  missing_iff _ _
example : tests check_52431c4bad2c_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第三条（节选）　市和区其他有关行政部门在各自的职责范围内负责义务教育实施工作。
职责分工事项
-/
def check_3cfef4b3db1f_3 : Rule := ⟨.allocated, "市和区其他有关行政部门", "负责义务教育实施工作"⟩
theorem rule_3cfef4b3db1f_3 (x : Record) :
    assess check_3cfef4b3db1f_3 x = .missing ↔
      x.inScope check_3cfef4b3db1f_3.office check_3cfef4b3db1f_3.matter = .yes ∧
      allocation check_3cfef4b3db1f_3 x = .yes ∧ x.performed check_3cfef4b3db1f_3.office check_3cfef4b3db1f_3.matter = .no :=
  missing_iff _ _
example : tests check_3cfef4b3db1f_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第五条（节选）　市、区农业农村部门和乡镇人民政府按照各自职责，负责本行政区域内农民专业合作社的指导、扶持、服务和监督工作。
职责分工事项
-/
def check_e04cbaf9dbe2_5 : Rule := ⟨.allocated, "市、区农业农村部门和乡镇人民政府", "负责本行政区域内农民专业合作社的指导、扶持、服务和监督工作"⟩
theorem rule_e04cbaf9dbe2_5 (x : Record) :
    assess check_e04cbaf9dbe2_5 x = .missing ↔
      x.inScope check_e04cbaf9dbe2_5.office check_e04cbaf9dbe2_5.matter = .yes ∧
      allocation check_e04cbaf9dbe2_5 x = .yes ∧ x.performed check_e04cbaf9dbe2_5.office check_e04cbaf9dbe2_5.matter = .no :=
  missing_iff _ _
example : tests check_e04cbaf9dbe2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第二条（节选）　区规划资源部门负责本行政区域内土地的管理和监督工作。
直接负责事项
-/
def check_0a5e96b40015_2 : Rule := ⟨.direct, "区规划资源部门", "本行政区域内土地的管理和监督工作"⟩
theorem rule_0a5e96b40015_2 (x : Record) :
    assess check_0a5e96b40015_2 x = .missing ↔
      x.inScope check_0a5e96b40015_2.office check_0a5e96b40015_2.matter = .yes ∧
      allocation check_0a5e96b40015_2 x = .yes ∧ x.performed check_0a5e96b40015_2.office check_0a5e96b40015_2.matter = .no :=
  missing_iff _ _
example : tests check_0a5e96b40015_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第十二条（节选）　发展改革、规划资源、水务、财政等相关部门按照各自职责，做好协同实施工作。
职责分工事项
-/
def check_0a5e96b40015_12 : Rule := ⟨.allocated, "发展改革、规划资源、水务、财政等相关部门", "做好协同实施工作"⟩
theorem rule_0a5e96b40015_12 (x : Record) :
    assess check_0a5e96b40015_12 x = .missing ↔
      x.inScope check_0a5e96b40015_12.office check_0a5e96b40015_12.matter = .yes ∧
      allocation check_0a5e96b40015_12 x = .yes ∧ x.performed check_0a5e96b40015_12.office check_0a5e96b40015_12.matter = .no :=
  missing_iff _ _
example : tests check_0a5e96b40015_12 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第三条（节选）　区、县教育行政部门按照各自职责负责本行政区域内的教师工作。
职责分工事项
-/
def check_338df1f281c2_3 : Rule := ⟨.allocated, "区、县教育行政部门", "负责本行政区域内的教师工作"⟩
theorem rule_338df1f281c2_3 (x : Record) :
    assess check_338df1f281c2_3 x = .missing ↔
      x.inScope check_338df1f281c2_3.office check_338df1f281c2_3.matter = .yes ∧
      allocation check_338df1f281c2_3 x = .yes ∧ x.performed check_338df1f281c2_3.office check_338df1f281c2_3.matter = .no :=
  missing_iff _ _
example : tests check_338df1f281c2_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第三条（节选）　市邮政管理部门负责本市行政区域的邮政普遍服务和邮政市场的监督管理。
直接负责事项
-/
def check_363926a23f66_3 : Rule := ⟨.direct, "市邮政管理部门", "本市行政区域的邮政普遍服务和邮政市场的监督管理"⟩
theorem rule_363926a23f66_3 (x : Record) :
    assess check_363926a23f66_3 x = .missing ↔
      x.inScope check_363926a23f66_3.office check_363926a23f66_3.matter = .yes ∧
      allocation check_363926a23f66_3 x = .yes ∧ x.performed check_363926a23f66_3.office check_363926a23f66_3.matter = .no :=
  missing_iff _ _
example : tests check_363926a23f66_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第三条（节选）　市和区建设管理部门负责本行政区域内建设工程抗震设防的监督管理等工作。
直接负责事项
-/
def check_5883591698f6_3 : Rule := ⟨.direct, "市和区建设管理部门", "本行政区域内建设工程抗震设防的监督管理等工作"⟩
theorem rule_5883591698f6_3 (x : Record) :
    assess check_5883591698f6_3 x = .missing ↔
      x.inScope check_5883591698f6_3.office check_5883591698f6_3.matter = .yes ∧
      allocation check_5883591698f6_3 x = .yes ∧ x.performed check_5883591698f6_3.office check_5883591698f6_3.matter = .no :=
  missing_iff _ _
example : tests check_5883591698f6_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第五条（节选）　市、区发展改革、财政、人力资源社会保障、规划资源、住房城乡建设管理、卫生健康、市场监管、房屋管理、民政、教育、公安、统计等部门应当按照各自职责，做好家政服务管理和促进的相关工作。
职责分工事项
-/
def check_473182527b7b_5 : Rule := ⟨.allocated, "市、区发展改革、财政、人力资源社会保障、规划资源、住房城乡建设管理、卫生健康、市场监管、房屋管理、民政、教育、公安、统计等部门", "做好家政服务管理和促进的相关工作"⟩
theorem rule_473182527b7b_5 (x : Record) :
    assess check_473182527b7b_5 x = .missing ↔
      x.inScope check_473182527b7b_5.office check_473182527b7b_5.matter = .yes ∧
      allocation check_473182527b7b_5 x = .yes ∧ x.performed check_473182527b7b_5.office check_473182527b7b_5.matter = .no :=
  missing_iff _ _
example : tests check_473182527b7b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第五条（节选）　区绿化市容部门负责组织实施本行政区域内的市容环境卫生管理工作。
直接负责事项
-/
def check_99d08ad3a950_5 : Rule := ⟨.direct, "区绿化市容部门", "组织实施本行政区域内的市容环境卫生管理工作"⟩
theorem rule_99d08ad3a950_5 (x : Record) :
    assess check_99d08ad3a950_5 x = .missing ↔
      x.inScope check_99d08ad3a950_5.office check_99d08ad3a950_5.matter = .yes ∧
      allocation check_99d08ad3a950_5 x = .yes ∧ x.performed check_99d08ad3a950_5.office check_99d08ad3a950_5.matter = .no :=
  missing_iff _ _
example : tests check_99d08ad3a950_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第三条（节选）　市建设行政管理部门负责全市建筑市场的统一监督管理。
直接负责事项
-/
def check_0520e5e1d2ae_3 : Rule := ⟨.direct, "市建设行政管理部门", "全市建筑市场的统一监督管理"⟩
theorem rule_0520e5e1d2ae_3 (x : Record) :
    assess check_0520e5e1d2ae_3 x = .missing ↔
      x.inScope check_0520e5e1d2ae_3.office check_0520e5e1d2ae_3.matter = .yes ∧
      allocation check_0520e5e1d2ae_3 x = .yes ∧ x.performed check_0520e5e1d2ae_3.office check_0520e5e1d2ae_3.matter = .no :=
  missing_iff _ _
example : tests check_0520e5e1d2ae_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第三条（节选）　市建设行政管理部门负责建设工程材料的使用监督管理和新型建设工程材料推广应用管理。
直接负责事项
-/
def check_c911e051243c_3 : Rule := ⟨.direct, "市建设行政管理部门", "建设工程材料的使用监督管理和新型建设工程材料推广应用管理"⟩
theorem rule_c911e051243c_3 (x : Record) :
    assess check_c911e051243c_3 x = .missing ↔
      x.inScope check_c911e051243c_3.office check_c911e051243c_3.matter = .yes ∧
      allocation check_c911e051243c_3 x = .yes ∧ x.performed check_c911e051243c_3.office check_c911e051243c_3.matter = .no :=
  missing_iff _ _
example : tests check_c911e051243c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第五条（节选）　市人民政府征兵办公室负责办理全市的征兵工作。
直接负责事项
-/
def check_881baf7c18cf_5 : Rule := ⟨.direct, "市人民政府征兵办公室", "办理全市的征兵工作"⟩
theorem rule_881baf7c18cf_5 (x : Record) :
    assess check_881baf7c18cf_5 x = .missing ↔
      x.inScope check_881baf7c18cf_5.office check_881baf7c18cf_5.matter = .yes ∧
      allocation check_881baf7c18cf_5 x = .yes ∧ x.performed check_881baf7c18cf_5.office check_881baf7c18cf_5.matter = .no :=
  missing_iff _ _
example : tests check_881baf7c18cf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第十四条（节选）　区、县人民政府征兵办公室负责本行政区域内的兵役登记工作。
直接负责事项
-/
def check_881baf7c18cf_14 : Rule := ⟨.direct, "区、县人民政府征兵办公室", "本行政区域内的兵役登记工作"⟩
theorem rule_881baf7c18cf_14 (x : Record) :
    assess check_881baf7c18cf_14 x = .missing ↔
      x.inScope check_881baf7c18cf_14.office check_881baf7c18cf_14.matter = .yes ∧
      allocation check_881baf7c18cf_14 x = .yes ∧ x.performed check_881baf7c18cf_14.office check_881baf7c18cf_14.matter = .no :=
  missing_iff _ _
example : tests check_881baf7c18cf_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第九条（节选）　发展改革、财政、人力资源社会保障、教育、科技、文化旅游、卫生健康、应急管理、生态环境、司法行政、市场监管等部门按照各自职责，负责与志愿服务有关的工作。
职责分工事项
-/
def check_bfa4b7a34e12_9 : Rule := ⟨.allocated, "发展改革、财政、人力资源社会保障、教育、科技、文化旅游、卫生健康、应急管理、生态环境、司法行政、市场监管等部门", "负责与志愿服务有关的工作"⟩
theorem rule_bfa4b7a34e12_9 (x : Record) :
    assess check_bfa4b7a34e12_9 x = .missing ↔
      x.inScope check_bfa4b7a34e12_9.office check_bfa4b7a34e12_9.matter = .yes ∧
      allocation check_bfa4b7a34e12_9 x = .yes ∧ x.performed check_bfa4b7a34e12_9.office check_bfa4b7a34e12_9.matter = .no :=
  missing_iff _ _
example : tests check_bfa4b7a34e12_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第五条（节选）　区卫生健康行政部门负责管理本辖区内的急救医疗服务工作。
直接负责事项
-/
def check_28c4a859cadc_5 : Rule := ⟨.direct, "区卫生健康行政部门", "管理本辖区内的急救医疗服务工作"⟩
theorem rule_28c4a859cadc_5 (x : Record) :
    assess check_28c4a859cadc_5 x = .missing ↔
      x.inScope check_28c4a859cadc_5.office check_28c4a859cadc_5.matter = .yes ∧
      allocation check_28c4a859cadc_5 x = .yes ∧ x.performed check_28c4a859cadc_5.office check_28c4a859cadc_5.matter = .no :=
  missing_iff _ _
example : tests check_28c4a859cadc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第五条（节选）　区民政部门负责组织实施辖区的慈善工作。
直接负责事项
-/
def check_c72788648042_5 : Rule := ⟨.direct, "区民政部门", "组织实施辖区的慈善工作"⟩
theorem rule_c72788648042_5 (x : Record) :
    assess check_c72788648042_5 x = .missing ↔
      x.inScope check_c72788648042_5.office check_c72788648042_5.matter = .yes ∧
      allocation check_c72788648042_5 x = .yes ∧ x.performed check_c72788648042_5.office check_c72788648042_5.matter = .no :=
  missing_iff _ _
example : tests check_c72788648042_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第三条（节选）　公安、工商等其他有关行政管理部门根据各自职责，协助做好拆除违法建筑的相关工作。
职责分工事项
-/
def check_074fa8033073_3 : Rule := ⟨.allocated, "公安、工商等其他有关行政管理部门", "协助做好拆除违法建筑的相关工作"⟩
theorem rule_074fa8033073_3 (x : Record) :
    assess check_074fa8033073_3 x = .missing ↔
      x.inScope check_074fa8033073_3.office check_074fa8033073_3.matter = .yes ∧
      allocation check_074fa8033073_3 x = .yes ∧ x.performed check_074fa8033073_3.office check_074fa8033073_3.matter = .no :=
  missing_iff _ _
example : tests check_074fa8033073_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第四十六条（节选）　市、区建设、水务等行政管理部门应当按照各自职责，对雨水源头减排设施的运行维护情况进行监督检查。
职责分工事项
-/
def check_efc9d9465cf8_46 : Rule := ⟨.allocated, "市、区建设、水务等行政管理部门", "对雨水源头减排设施的运行维护情况进行监督检查"⟩
theorem rule_efc9d9465cf8_46 (x : Record) :
    assess check_efc9d9465cf8_46 x = .missing ↔
      x.inScope check_efc9d9465cf8_46.office check_efc9d9465cf8_46.matter = .yes ∧
      allocation check_efc9d9465cf8_46 x = .yes ∧ x.performed check_efc9d9465cf8_46.office check_efc9d9465cf8_46.matter = .no :=
  missing_iff _ _
example : tests check_efc9d9465cf8_46 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第六条（节选）　市发展改革部门负责协调推进本市科技创新中心建设的重大体制机制改革、综合政策制定、重大投资以及区域联动等工作。
直接负责事项
-/
def check_4201e9beaee2_6 : Rule := ⟨.direct, "市发展改革部门", "协调推进本市科技创新中心建设的重大体制机制改革、综合政策制定、重大投资以及区域联动等工作"⟩
theorem rule_4201e9beaee2_6 (x : Record) :
    assess check_4201e9beaee2_6 x = .missing ↔
      x.inScope check_4201e9beaee2_6.office check_4201e9beaee2_6.matter = .yes ∧
      allocation check_4201e9beaee2_6 x = .yes ∧ x.performed check_4201e9beaee2_6.office check_4201e9beaee2_6.matter = .no :=
  missing_iff _ _
example : tests check_4201e9beaee2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第二十二条（节选）　市规划资源、住房城乡建设管理、交通、公安等部门应当按照各自职责，保障重大科技基础设施的正常运行。
职责分工事项
-/
def check_4201e9beaee2_22 : Rule := ⟨.allocated, "市规划资源、住房城乡建设管理、交通、公安等部门", "保障重大科技基础设施的正常运行"⟩
theorem rule_4201e9beaee2_22 (x : Record) :
    assess check_4201e9beaee2_22 x = .missing ↔
      x.inScope check_4201e9beaee2_22.office check_4201e9beaee2_22.matter = .yes ∧
      allocation check_4201e9beaee2_22 x = .yes ∧ x.performed check_4201e9beaee2_22.office check_4201e9beaee2_22.matter = .no :=
  missing_iff _ _
example : tests check_4201e9beaee2_22 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第五条（节选）　市网信部门负责统筹协调本市个人信息保护、网络数据安全和相关监管工作。
直接负责事项
-/
def check_73ae098bb7c2_5 : Rule := ⟨.direct, "市网信部门", "统筹协调本市个人信息保护、网络数据安全和相关监管工作"⟩
theorem rule_73ae098bb7c2_5 (x : Record) :
    assess check_73ae098bb7c2_5 x = .missing ↔
      x.inScope check_73ae098bb7c2_5.office check_73ae098bb7c2_5.matter = .yes ∧
      allocation check_73ae098bb7c2_5 x = .yes ∧ x.performed check_73ae098bb7c2_5.office check_73ae098bb7c2_5.matter = .no :=
  missing_iff _ _
example : tests check_73ae098bb7c2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市新建住宅交付使用许可规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1
原文节选
第三条（节选）　区房屋行政管理部门负责核发和管理本行政区域内的新建住宅交付使用许可证。
直接负责事项
-/
def check_9f837567d3ad_3 : Rule := ⟨.direct, "区房屋行政管理部门", "核发和管理本行政区域内的新建住宅交付使用许可证"⟩
theorem rule_9f837567d3ad_3 (x : Record) :
    assess check_9f837567d3ad_3 x = .missing ↔
      x.inScope check_9f837567d3ad_3.office check_9f837567d3ad_3.matter = .yes ∧
      allocation check_9f837567d3ad_3 x = .yes ∧ x.performed check_9f837567d3ad_3.office check_9f837567d3ad_3.matter = .no :=
  missing_iff _ _
example : tests check_9f837567d3ad_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第六条（节选）　相关行政管理部门按照各自职责，保障和促进旅游业的发展。
职责分工事项
-/
def check_e522a675232f_6 : Rule := ⟨.allocated, "相关行政管理部门", "保障和促进旅游业的发展"⟩
theorem rule_e522a675232f_6 (x : Record) :
    assess check_e522a675232f_6 x = .missing ↔
      x.inScope check_e522a675232f_6.office check_e522a675232f_6.matter = .yes ∧
      allocation check_e522a675232f_6 x = .yes ∧ x.performed check_e522a675232f_6.office check_e522a675232f_6.matter = .no :=
  missing_iff _ _
example : tests check_e522a675232f_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第四十八条（节选）　相关部门应当在各自职责范围内为志愿服务组织和志愿者开展志愿服务提供指导和帮助。
职责分工事项
-/
def check_041a6a6c507b_48 : Rule := ⟨.allocated, "相关部门", "为志愿服务组织和志愿者开展志愿服务提供指导和帮助"⟩
theorem rule_041a6a6c507b_48 (x : Record) :
    assess check_041a6a6c507b_48 x = .missing ↔
      x.inScope check_041a6a6c507b_48.office check_041a6a6c507b_48.matter = .yes ∧
      allocation check_041a6a6c507b_48 x = .yes ∧ x.performed check_041a6a6c507b_48.office check_041a6a6c507b_48.matter = .no :=
  missing_iff _ _
example : tests check_041a6a6c507b_48 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第五条（节选）　交通部门负责道路、交通运输设施无障碍设施工程建设活动和使用状况的监督管理工作。
直接负责事项
-/
def check_8ffd735b1987_5 : Rule := ⟨.direct, "交通部门", "道路、交通运输设施无障碍设施工程建设活动和使用状况的监督管理工作"⟩
theorem rule_8ffd735b1987_5 (x : Record) :
    assess check_8ffd735b1987_5 x = .missing ↔
      x.inScope check_8ffd735b1987_5.office check_8ffd735b1987_5.matter = .yes ∧
      allocation check_8ffd735b1987_5 x = .yes ∧ x.performed check_8ffd735b1987_5.office check_8ffd735b1987_5.matter = .no :=
  missing_iff _ _
example : tests check_8ffd735b1987_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第十三条（节选）　农业农村、住房城乡建设管理、交通、经济信息化等相关部门按照各自职责开展相关工作。
职责分工事项
-/
def check_8ffd735b1987_13 : Rule := ⟨.allocated, "农业农村、住房城乡建设管理、交通、经济信息化等相关部门", "开展相关工作"⟩
theorem rule_8ffd735b1987_13 (x : Record) :
    assess check_8ffd735b1987_13 x = .missing ↔
      x.inScope check_8ffd735b1987_13.office check_8ffd735b1987_13.matter = .yes ∧
      allocation check_8ffd735b1987_13 x = .yes ∧ x.performed check_8ffd735b1987_13.office check_8ffd735b1987_13.matter = .no :=
  missing_iff _ _
example : tests check_8ffd735b1987_13 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第四十九条（节选）　网信部门负责统筹协调本市未成年人网络保护和相关监督管理工作。
直接负责事项
-/
def check_c997d5bb5253_49 : Rule := ⟨.direct, "网信部门", "统筹协调本市未成年人网络保护和相关监督管理工作"⟩
theorem rule_c997d5bb5253_49 (x : Record) :
    assess check_c997d5bb5253_49 x = .missing ↔
      x.inScope check_c997d5bb5253_49.office check_c997d5bb5253_49.matter = .yes ∧
      allocation check_c997d5bb5253_49 x = .yes ∧ x.performed check_c997d5bb5253_49.office check_c997d5bb5253_49.matter = .no :=
  missing_iff _ _
example : tests check_c997d5bb5253_49 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第四十二条（节选）　监察机关和发展改革、财政、审计、规划资源、绿化市容、生态环境等部门根据各自职责范围依法对机关运行保障工作进行监督。
职责分工事项
-/
def check_374ee63cd649_42 : Rule := ⟨.allocated, "监察机关和发展改革、财政、审计、规划资源、绿化市容、生态环境等部门", "依法对机关运行保障工作进行监督"⟩
theorem rule_374ee63cd649_42 (x : Record) :
    assess check_374ee63cd649_42 x = .missing ↔
      x.inScope check_374ee63cd649_42.office check_374ee63cd649_42.matter = .yes ∧
      allocation check_374ee63cd649_42 x = .yes ∧ x.performed check_374ee63cd649_42.office check_374ee63cd649_42.matter = .no :=
  missing_iff _ _
example : tests check_374ee63cd649_42 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第五条（节选）　市和区民政部门负责指导村民委员会换届选举工作。
直接负责事项
-/
def check_c9dfe2428413_5 : Rule := ⟨.direct, "市和区民政部门", "指导村民委员会换届选举工作"⟩
theorem rule_c9dfe2428413_5 (x : Record) :
    assess check_c9dfe2428413_5 x = .missing ↔
      x.inScope check_c9dfe2428413_5.office check_c9dfe2428413_5.matter = .yes ∧
      allocation check_c9dfe2428413_5 x = .yes ∧ x.performed check_c9dfe2428413_5.office check_c9dfe2428413_5.matter = .no :=
  missing_iff _ _
example : tests check_c9dfe2428413_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第四条（节选）　发展改革、公安、财政、市场监管、卫生健康、规划资源、绿化市容、房屋管理、生态环境、网信、农业农村、交通等部门应当按照各自职责，配合民政部门共同做好殡葬活动的管理工作。
职责分工事项
-/
def check_39929d89fc2b_4 : Rule := ⟨.allocated, "发展改革、公安、财政、市场监管、卫生健康、规划资源、绿化市容、房屋管理、生态环境、网信、农业农村、交通等部门", "配合民政部门共同做好殡葬活动的管理工作"⟩
theorem rule_39929d89fc2b_4 (x : Record) :
    assess check_39929d89fc2b_4 x = .missing ↔
      x.inScope check_39929d89fc2b_4.office check_39929d89fc2b_4.matter = .yes ∧
      allocation check_39929d89fc2b_4 x = .yes ∧ x.performed check_39929d89fc2b_4.office check_39929d89fc2b_4.matter = .no :=
  missing_iff _ _
example : tests check_39929d89fc2b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第五条（节选）　区、县卫生行政部门负责本辖区内母婴保健工作。
直接负责事项
-/
def check_014077948906_5 : Rule := ⟨.direct, "区、县卫生行政部门", "本辖区内母婴保健工作"⟩
theorem rule_014077948906_5 (x : Record) :
    assess check_014077948906_5 x = .missing ↔
      x.inScope check_014077948906_5.office check_014077948906_5.matter = .yes ∧
      allocation check_014077948906_5 x = .yes ∧ x.performed check_014077948906_5.office check_014077948906_5.matter = .no :=
  missing_iff _ _
example : tests check_014077948906_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第二十七条（节选）　应急管理部门、气象主管机构以及有关部门应当按照各自职责，加强对重点单位气象灾害防御工作的服务、指导和监督；
职责分工事项
-/
def check_3d1bc764b829_27 : Rule := ⟨.allocated, "应急管理部门、气象主管机构以及有关部门", "加强对重点单位气象灾害防御工作的服务、指导和监督"⟩
theorem rule_3d1bc764b829_27 (x : Record) :
    assess check_3d1bc764b829_27 x = .missing ↔
      x.inScope check_3d1bc764b829_27.office check_3d1bc764b829_27.matter = .yes ∧
      allocation check_3d1bc764b829_27 x = .yes ∧ x.performed check_3d1bc764b829_27.office check_3d1bc764b829_27.matter = .no :=
  missing_iff _ _
example : tests check_3d1bc764b829_27 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第三条（节选）　本市渔业行政管理部门负责组织各级水产、渔政监督管理机构实施本规定。
直接负责事项
-/
def check_9902f1bb7bab_3 : Rule := ⟨.direct, "本市渔业行政管理部门", "组织各级水产、渔政监督管理机构实施本规定"⟩
theorem rule_9902f1bb7bab_3 (x : Record) :
    assess check_9902f1bb7bab_3 x = .missing ↔
      x.inScope check_9902f1bb7bab_3.office check_9902f1bb7bab_3.matter = .yes ∧
      allocation check_9902f1bb7bab_3 x = .yes ∧ x.performed check_9902f1bb7bab_3.office check_9902f1bb7bab_3.matter = .no :=
  missing_iff _ _
example : tests check_9902f1bb7bab_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第三条（节选）　市水务行政管理部门负责本市水资源的统一管理和监督工作。
直接负责事项
-/
def check_fd9a52212196_3 : Rule := ⟨.direct, "市水务行政管理部门", "本市水资源的统一管理和监督工作"⟩
theorem rule_fd9a52212196_3 (x : Record) :
    assess check_fd9a52212196_3 x = .missing ↔
      x.inScope check_fd9a52212196_3.office check_fd9a52212196_3.matter = .yes ∧
      allocation check_fd9a52212196_3 x = .yes ∧ x.performed check_fd9a52212196_3.office check_fd9a52212196_3.matter = .no :=
  missing_iff _ _
example : tests check_fd9a52212196_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第三条（节选）　发展改革、财政、民政、人力资源社会保障、退役军人事务、消防救援、教育、数据、档案等部门和机构按照各自职责，为法律援助工作提供支持和保障。
职责分工事项
-/
def check_3d46e120560d_3 : Rule := ⟨.allocated, "发展改革、财政、民政、人力资源社会保障、退役军人事务、消防救援、教育、数据、档案等部门和机构", "为法律援助工作提供支持和保障"⟩
theorem rule_3d46e120560d_3 (x : Record) :
    assess check_3d46e120560d_3 x = .missing ↔
      x.inScope check_3d46e120560d_3.office check_3d46e120560d_3.matter = .yes ∧
      allocation check_3d46e120560d_3 x = .yes ∧ x.performed check_3d46e120560d_3.office check_3d46e120560d_3.matter = .no :=
  missing_iff _ _
example : tests check_3d46e120560d_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第四条（节选）　本市其他有关部门和区、县有关部门应当按照各自的职责，管理本部门或者本行政区域内的测绘工作。
职责分工事项
-/
def check_8babb139263a_4 : Rule := ⟨.allocated, "本市其他有关部门和区、县有关部门", "管理本部门或者本行政区域内的测绘工作"⟩
theorem rule_8babb139263a_4 (x : Record) :
    assess check_8babb139263a_4 x = .missing ↔
      x.inScope check_8babb139263a_4.office check_8babb139263a_4.matter = .yes ∧
      allocation check_8babb139263a_4 x = .yes ∧ x.performed check_8babb139263a_4.office check_8babb139263a_4.matter = .no :=
  missing_iff _ _
example : tests check_8babb139263a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第三条（节选）　本市各级人民政府负责本行政区域内的消防工作。
直接负责事项
-/
def check_7fa2c991aff9_3 : Rule := ⟨.direct, "本市各级人民政府", "本行政区域内的消防工作"⟩
theorem rule_7fa2c991aff9_3 (x : Record) :
    assess check_7fa2c991aff9_3 x = .missing ↔
      x.inScope check_7fa2c991aff9_3.office check_7fa2c991aff9_3.matter = .yes ∧
      allocation check_7fa2c991aff9_3 x = .yes ∧ x.performed check_7fa2c991aff9_3.office check_7fa2c991aff9_3.matter = .no :=
  missing_iff _ _
example : tests check_7fa2c991aff9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第四条（节选）　市商业行政主管部门负责清真食品的行业规划和生产、经营管理工作。
直接负责事项
-/
def check_75d74e810280_4 : Rule := ⟨.direct, "市商业行政主管部门", "清真食品的行业规划和生产、经营管理工作"⟩
theorem rule_75d74e810280_4 (x : Record) :
    assess check_75d74e810280_4 x = .missing ↔
      x.inScope check_75d74e810280_4.office check_75d74e810280_4.matter = .yes ∧
      allocation check_75d74e810280_4 x = .yes ∧ x.performed check_75d74e810280_4.office check_75d74e810280_4.matter = .no :=
  missing_iff _ _
example : tests check_75d74e810280_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第四条（节选）　安全生产监督管理部门负责烟花爆竹的安全生产监督管理。
直接负责事项
-/
def check_0ff6f9b14ffd_4 : Rule := ⟨.direct, "安全生产监督管理部门", "烟花爆竹的安全生产监督管理"⟩
theorem rule_0ff6f9b14ffd_4 (x : Record) :
    assess check_0ff6f9b14ffd_4 x = .missing ↔
      x.inScope check_0ff6f9b14ffd_4.office check_0ff6f9b14ffd_4.matter = .yes ∧
      allocation check_0ff6f9b14ffd_4 x = .yes ∧ x.performed check_0ff6f9b14ffd_4.office check_0ff6f9b14ffd_4.matter = .no :=
  missing_iff _ _
example : tests check_0ff6f9b14ffd_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第五条（节选）　发展改革、规划资源、市场监管、交通、商务、房屋管理、公安、应急、城管执法、消防救援等部门和机构在各自职责范围内，协同做好燃气相关工作。
职责分工事项
-/
def check_177d5a71248a_5 : Rule := ⟨.allocated, "发展改革、规划资源、市场监管、交通、商务、房屋管理、公安、应急、城管执法、消防救援等部门和机构", "协同做好燃气相关工作"⟩
theorem rule_177d5a71248a_5 (x : Record) :
    assess check_177d5a71248a_5 x = .missing ↔
      x.inScope check_177d5a71248a_5.office check_177d5a71248a_5.matter = .yes ∧
      allocation check_177d5a71248a_5 x = .yes ∧ x.performed check_177d5a71248a_5.office check_177d5a71248a_5.matter = .no :=
  missing_iff _ _
example : tests check_177d5a71248a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第五条（节选）　各行业主管部门负责指导和督促本行业、本领域有关单位和个人开展爱国卫生与健康促进工作。
直接负责事项
-/
def check_998b11a0c8b4_5 : Rule := ⟨.direct, "各行业主管部门", "指导和督促本行业、本领域有关单位和个人开展爱国卫生与健康促进工作"⟩
theorem rule_998b11a0c8b4_5 (x : Record) :
    assess check_998b11a0c8b4_5 x = .missing ↔
      x.inScope check_998b11a0c8b4_5.office check_998b11a0c8b4_5.matter = .yes ∧
      allocation check_998b11a0c8b4_5 x = .yes ∧ x.performed check_998b11a0c8b4_5.office check_998b11a0c8b4_5.matter = .no :=
  missing_iff _ _
example : tests check_998b11a0c8b4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第三条（节选）　公安机关负责特种行业和公共场所的治安管理工作。
直接负责事项
-/
def check_645beb1a974f_3 : Rule := ⟨.direct, "公安机关", "特种行业和公共场所的治安管理工作"⟩
theorem rule_645beb1a974f_3 (x : Record) :
    assess check_645beb1a974f_3 x = .missing ↔
      x.inScope check_645beb1a974f_3.office check_645beb1a974f_3.matter = .yes ∧
      allocation check_645beb1a974f_3 x = .yes ∧ x.performed check_645beb1a974f_3.office check_645beb1a974f_3.matter = .no :=
  missing_iff _ _
example : tests check_645beb1a974f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第九条（节选）　发展改革、财政、教育、公安、市场监管、人力资源社会保障、规划资源、住房城乡建设、广播电视、电影、新闻出版、文化旅游等部门应当按照各自职责，协同做好献血工作。
职责分工事项
-/
def check_467b73f31d73_9 : Rule := ⟨.allocated, "发展改革、财政、教育、公安、市场监管、人力资源社会保障、规划资源、住房城乡建设、广播电视、电影、新闻出版、文化旅游等部门", "协同做好献血工作"⟩
theorem rule_467b73f31d73_9 (x : Record) :
    assess check_467b73f31d73_9 x = .missing ↔
      x.inScope check_467b73f31d73_9.office check_467b73f31d73_9.matter = .yes ∧
      allocation check_467b73f31d73_9 x = .yes ∧ x.performed check_467b73f31d73_9.office check_467b73f31d73_9.matter = .no :=
  missing_iff _ _
example : tests check_467b73f31d73_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第六条（节选）　区绿化市容部门负责所辖区域内生活垃圾管理工作的具体组织、协调、指导和监督。
直接负责事项
-/
def check_247de5fb2342_6 : Rule := ⟨.direct, "区绿化市容部门", "所辖区域内生活垃圾管理工作的具体组织、协调、指导和监督"⟩
theorem rule_247de5fb2342_6 (x : Record) :
    assess check_247de5fb2342_6 x = .missing ↔
      x.inScope check_247de5fb2342_6.office check_247de5fb2342_6.matter = .yes ∧
      allocation check_247de5fb2342_6 x = .yes ∧ x.performed check_247de5fb2342_6.office check_247de5fb2342_6.matter = .no :=
  missing_iff _ _
example : tests check_247de5fb2342_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第五条（节选）　国有资产监管、经济信息化、科技、商务、公安、发展改革、财政、司法行政等有关部门按照各自职责，配合做好知识产权保护工作。
职责分工事项
-/
def check_e20ebd3c05f8_5 : Rule := ⟨.allocated, "国有资产监管、经济信息化、科技、商务、公安、发展改革、财政、司法行政等有关部门", "配合做好知识产权保护工作"⟩
theorem rule_e20ebd3c05f8_5 (x : Record) :
    assess check_e20ebd3c05f8_5 x = .missing ↔
      x.inScope check_e20ebd3c05f8_5.office check_e20ebd3c05f8_5.matter = .yes ∧
      allocation check_e20ebd3c05f8_5 x = .yes ∧ x.performed check_e20ebd3c05f8_5.office check_e20ebd3c05f8_5.matter = .no :=
  missing_iff _ _
example : tests check_e20ebd3c05f8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第五条（节选）　教育、房屋管理、人力资源社会保障、卫生健康、应急管理、医疗保障等部门按照各自职责，负责相应的社会救助管理工作。
职责分工事项
-/
def check_f63336d1b683_5 : Rule := ⟨.allocated, "教育、房屋管理、人力资源社会保障、卫生健康、应急管理、医疗保障等部门", "负责相应的社会救助管理工作"⟩
theorem rule_f63336d1b683_5 (x : Record) :
    assess check_f63336d1b683_5 x = .missing ↔
      x.inScope check_f63336d1b683_5.office check_f63336d1b683_5.matter = .yes ∧
      allocation check_f63336d1b683_5 x = .yes ∧ x.performed check_f63336d1b683_5.office check_f63336d1b683_5.matter = .no :=
  missing_iff _ _
example : tests check_f63336d1b683_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第十二条（节选）　综治委办公室负责社会治安综合治理的日常工作。
直接负责事项
-/
def check_b665fd80fd95_12 : Rule := ⟨.direct, "综治委办公室", "社会治安综合治理的日常工作"⟩
theorem rule_b665fd80fd95_12 (x : Record) :
    assess check_b665fd80fd95_12 x = .missing ↔
      x.inScope check_b665fd80fd95_12.office check_b665fd80fd95_12.matter = .yes ∧
      allocation check_b665fd80fd95_12 x = .yes ∧ x.performed check_b665fd80fd95_12.office check_b665fd80fd95_12.matter = .no :=
  missing_iff _ _
example : tests check_b665fd80fd95_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第五条（节选）　区、县文化行政部门负责本行政区域内的社区公共文化服务工作。
直接负责事项
-/
def check_4634fbdddd88_5 : Rule := ⟨.direct, "区、县文化行政部门", "本行政区域内的社区公共文化服务工作"⟩
theorem rule_4634fbdddd88_5 (x : Record) :
    assess check_4634fbdddd88_5 x = .missing ↔
      x.inScope check_4634fbdddd88_5.office check_4634fbdddd88_5.matter = .yes ∧
      allocation check_4634fbdddd88_5 x = .yes ∧ x.performed check_4634fbdddd88_5.office check_4634fbdddd88_5.matter = .no :=
  missing_iff _ _
example : tests check_4634fbdddd88_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第九条（节选）　居（村）民委员会负责所辖区域内居（村）民综合文化活动室的日常运行管理。
直接负责事项
-/
def check_4634fbdddd88_9 : Rule := ⟨.direct, "居（村）民委员会", "所辖区域内居（村）民综合文化活动室的日常运行管理"⟩
theorem rule_4634fbdddd88_9 (x : Record) :
    assess check_4634fbdddd88_9 x = .missing ↔
      x.inScope check_4634fbdddd88_9.office check_4634fbdddd88_9.matter = .yes ∧
      allocation check_4634fbdddd88_9 x = .yes ∧ x.performed check_4634fbdddd88_9.office check_4634fbdddd88_9.matter = .no :=
  missing_iff _ _
example : tests check_4634fbdddd88_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第三十六条（节选）　公安、司法行政、卫生健康、民政、人力资源社会保障、教育等部门应当按照各自职责，指导、支持、协助、参与社区戒毒工作。
职责分工事项
-/
def check_65323869b786_36 : Rule := ⟨.allocated, "公安、司法行政、卫生健康、民政、人力资源社会保障、教育等部门", "指导、支持、协助、参与社区戒毒工作"⟩
theorem rule_65323869b786_36 (x : Record) :
    assess check_65323869b786_36 x = .missing ↔
      x.inScope check_65323869b786_36.office check_65323869b786_36.matter = .yes ∧
      allocation check_65323869b786_36 x = .yes ∧ x.performed check_65323869b786_36.office check_65323869b786_36.matter = .no :=
  missing_iff _ _
example : tests check_65323869b786_36 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第五条（节选）　发展改革、财政、科技、规划资源、教育、人力资源社会保障、市场监管、知识产权等有关部门应当在各自职责范围内，做好种子工作。
职责分工事项
-/
def check_9e25e61ea8fc_5 : Rule := ⟨.allocated, "发展改革、财政、科技、规划资源、教育、人力资源社会保障、市场监管、知识产权等有关部门", "做好种子工作"⟩
theorem rule_9e25e61ea8fc_5 (x : Record) :
    assess check_9e25e61ea8fc_5 x = .missing ↔
      x.inScope check_9e25e61ea8fc_5.office check_9e25e61ea8fc_5.matter = .yes ∧
      allocation check_9e25e61ea8fc_5 x = .yes ∧ x.performed check_9e25e61ea8fc_5.office check_9e25e61ea8fc_5.matter = .no :=
  missing_iff _ _
example : tests check_9e25e61ea8fc_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第五条（节选）　生态环境、绿化市容、应急、民政、经济信息化、住房城乡建设、交通、体育、气象等其他行政管理部门应当按照各自职责开展科普工作。
职责分工事项
-/
def check_0001d21d3106_5 : Rule := ⟨.allocated, "生态环境、绿化市容、应急、民政、经济信息化、住房城乡建设、交通、体育、气象等其他行政管理部门", "开展科普工作"⟩
theorem rule_0001d21d3106_5 (x : Record) :
    assess check_0001d21d3106_5 x = .missing ↔
      x.inScope check_0001d21d3106_5.office check_0001d21d3106_5.matter = .yes ∧
      allocation check_0001d21d3106_5 x = .yes ∧ x.performed check_0001d21d3106_5.office check_0001d21d3106_5.matter = .no :=
  missing_iff _ _
example : tests check_0001d21d3106_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第四条（节选）　市、区科技行政部门负责本行政区域内科学技术进步活动的统筹协调、服务保障和管理监督；
直接负责事项
-/
def check_c4b09f2502ad_4 : Rule := ⟨.direct, "市、区科技行政部门", "本行政区域内科学技术进步活动的统筹协调、服务保障和管理监督"⟩
theorem rule_c4b09f2502ad_4 (x : Record) :
    assess check_c4b09f2502ad_4 x = .missing ↔
      x.inScope check_c4b09f2502ad_4.office check_c4b09f2502ad_4.matter = .yes ∧
      allocation check_c4b09f2502ad_4 x = .yes ∧ x.performed check_c4b09f2502ad_4.office check_c4b09f2502ad_4.matter = .no :=
  missing_iff _ _
example : tests check_c4b09f2502ad_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第五条（节选）　农业农村部门负责粮食生产的指导和监督管理。
直接负责事项
-/
def check_184b7bdb6999_5 : Rule := ⟨.direct, "农业农村部门", "粮食生产的指导和监督管理"⟩
theorem rule_184b7bdb6999_5 (x : Record) :
    assess check_184b7bdb6999_5 x = .missing ↔
      x.inScope check_184b7bdb6999_5.office check_184b7bdb6999_5.matter = .yes ∧
      allocation check_184b7bdb6999_5 x = .yes ∧ x.performed check_184b7bdb6999_5.office check_184b7bdb6999_5.matter = .no :=
  missing_iff _ _
example : tests check_184b7bdb6999_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第四条（节选）　区、县卫生计生部门负责本辖区内的精神卫生工作。
直接负责事项
-/
def check_fa1fa3a5574d_4 : Rule := ⟨.direct, "区、县卫生计生部门", "本辖区内的精神卫生工作"⟩
theorem rule_fa1fa3a5574d_4 (x : Record) :
    assess check_fa1fa3a5574d_4 x = .missing ↔
      x.inScope check_fa1fa3a5574d_4.office check_fa1fa3a5574d_4.matter = .yes ∧
      allocation check_fa1fa3a5574d_4 x = .yes ∧ x.performed check_fa1fa3a5574d_4.office check_fa1fa3a5574d_4.matter = .no :=
  missing_iff _ _
example : tests check_fa1fa3a5574d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第六条（节选）　退役军人事务部门负责红色资源中烈士纪念设施的保护利用以及烈士褒扬工作。
直接负责事项
-/
def check_37432314a98e_6 : Rule := ⟨.direct, "退役军人事务部门", "红色资源中烈士纪念设施的保护利用以及烈士褒扬工作"⟩
theorem rule_37432314a98e_6 (x : Record) :
    assess check_37432314a98e_6 x = .missing ↔
      x.inScope check_37432314a98e_6.office check_37432314a98e_6.matter = .yes ∧
      allocation check_37432314a98e_6 x = .yes ∧ x.performed check_37432314a98e_6.office check_37432314a98e_6.matter = .no :=
  missing_iff _ _
example : tests check_37432314a98e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第五条（节选）　发展改革、人力资源和社会保障、公务员管理、农业农村、财政、税务、市场监督管理、卫生健康、统计、民政、文化旅游、公安等有关部门按照各自职责，协同做好终身教育工作。
职责分工事项
-/
def check_8d9c19d30985_5 : Rule := ⟨.allocated, "发展改革、人力资源和社会保障、公务员管理、农业农村、财政、税务、市场监督管理、卫生健康、统计、民政、文化旅游、公安等有关部门", "协同做好终身教育工作"⟩
theorem rule_8d9c19d30985_5 (x : Record) :
    assess check_8d9c19d30985_5 x = .missing ↔
      x.inScope check_8d9c19d30985_5.office check_8d9c19d30985_5.matter = .yes ∧
      allocation check_8d9c19d30985_5 x = .yes ∧ x.performed check_8d9c19d30985_5.office check_8d9c19d30985_5.matter = .no :=
  missing_iff _ _
example : tests check_8d9c19d30985_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第十一条（节选）　教育部门负责成人学历教育工作。
直接负责事项
-/
def check_8d9c19d30985_11 : Rule := ⟨.direct, "教育部门", "成人学历教育工作"⟩
theorem rule_8d9c19d30985_11 (x : Record) :
    assess check_8d9c19d30985_11 x = .missing ↔
      x.inScope check_8d9c19d30985_11.office check_8d9c19d30985_11.matter = .yes ∧
      allocation check_8d9c19d30985_11 x = .yes ∧ x.performed check_8d9c19d30985_11.office check_8d9c19d30985_11.matter = .no :=
  missing_iff _ _
example : tests check_8d9c19d30985_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第十二条（节选）　教育、人力资源和社会保障、公务员管理等部门负责在职人员教育培训工作。
直接负责事项
-/
def check_8d9c19d30985_12 : Rule := ⟨.direct, "教育、人力资源和社会保障、公务员管理等部门", "在职人员教育培训工作"⟩
theorem rule_8d9c19d30985_12 (x : Record) :
    assess check_8d9c19d30985_12 x = .missing ↔
      x.inScope check_8d9c19d30985_12.office check_8d9c19d30985_12.matter = .yes ∧
      allocation check_8d9c19d30985_12 x = .yes ∧ x.performed check_8d9c19d30985_12.office check_8d9c19d30985_12.matter = .no :=
  missing_iff _ _
example : tests check_8d9c19d30985_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第十三条（节选）　人力资源和社会保障部门负责失业人员和进城就业农村劳动者就业培训工作。
直接负责事项
-/
def check_8d9c19d30985_13 : Rule := ⟨.direct, "人力资源和社会保障部门", "失业人员和进城就业农村劳动者就业培训工作"⟩
theorem rule_8d9c19d30985_13 (x : Record) :
    assess check_8d9c19d30985_13 x = .missing ↔
      x.inScope check_8d9c19d30985_13.office check_8d9c19d30985_13.matter = .yes ∧
      allocation check_8d9c19d30985_13 x = .yes ∧ x.performed check_8d9c19d30985_13.office check_8d9c19d30985_13.matter = .no :=
  missing_iff _ _
example : tests check_8d9c19d30985_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第十四条（节选）　农业农村部门负责农业教育培训工作。
直接负责事项
-/
def check_8d9c19d30985_14 : Rule := ⟨.direct, "农业农村部门", "农业教育培训工作"⟩
theorem rule_8d9c19d30985_14 (x : Record) :
    assess check_8d9c19d30985_14 x = .missing ↔
      x.inScope check_8d9c19d30985_14.office check_8d9c19d30985_14.matter = .yes ∧
      allocation check_8d9c19d30985_14 x = .yes ∧ x.performed check_8d9c19d30985_14.office check_8d9c19d30985_14.matter = .no :=
  missing_iff _ _
example : tests check_8d9c19d30985_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第十五条（节选）　教育、民政等部门负责老年教育工作。
直接负责事项
-/
def check_8d9c19d30985_15 : Rule := ⟨.direct, "教育、民政等部门", "老年教育工作"⟩
theorem rule_8d9c19d30985_15 (x : Record) :
    assess check_8d9c19d30985_15 x = .missing ↔
      x.inScope check_8d9c19d30985_15.office check_8d9c19d30985_15.matter = .yes ∧
      allocation check_8d9c19d30985_15 x = .yes ∧ x.performed check_8d9c19d30985_15.office check_8d9c19d30985_15.matter = .no :=
  missing_iff _ _
example : tests check_8d9c19d30985_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第六条（节选）　区、县卫生行政管理部门负责本行政区域内的职业病防治工作。
直接负责事项
-/
def check_7e65e32e17f3_6 : Rule := ⟨.direct, "区、县卫生行政管理部门", "本行政区域内的职业病防治工作"⟩
theorem rule_7e65e32e17f3_6 (x : Record) :
    assess check_7e65e32e17f3_6 x = .missing ↔
      x.inScope check_7e65e32e17f3_6.office check_7e65e32e17f3_6.matter = .yes ∧
      allocation check_7e65e32e17f3_6 x = .yes ∧ x.performed check_7e65e32e17f3_6.office check_7e65e32e17f3_6.matter = .no :=
  missing_iff _ _
example : tests check_7e65e32e17f3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第五条（节选）　本市发展改革、规划资源、生态环境、水务、绿化市容、经济信息化、科技、应急、城管执法等行政管理部门按照各自职责，做好船舶污染防治相关工作。
职责分工事项
-/
def check_9a97b3fe4cc8_5 : Rule := ⟨.allocated, "本市发展改革、规划资源、生态环境、水务、绿化市容、经济信息化、科技、应急、城管执法等行政管理部门", "做好船舶污染防治相关工作"⟩
theorem rule_9a97b3fe4cc8_5 (x : Record) :
    assess check_9a97b3fe4cc8_5 x = .missing ↔
      x.inScope check_9a97b3fe4cc8_5.office check_9a97b3fe4cc8_5.matter = .yes ∧
      allocation check_9a97b3fe4cc8_5 x = .yes ∧ x.performed check_9a97b3fe4cc8_5.office check_9a97b3fe4cc8_5.matter = .no :=
  missing_iff _ _
example : tests check_9a97b3fe4cc8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第六条（节选）　市水务部门负责本市节水工作的统一管理和监督；
直接负责事项
-/
def check_00e95d6e8d64_6 : Rule := ⟨.direct, "市水务部门", "本市节水工作的统一管理和监督"⟩
theorem rule_00e95d6e8d64_6 (x : Record) :
    assess check_00e95d6e8d64_6 x = .missing ↔
      x.inScope check_00e95d6e8d64_6.office check_00e95d6e8d64_6.matter = .yes ∧
      allocation check_00e95d6e8d64_6 x = .yes ∧ x.performed check_00e95d6e8d64_6.office check_00e95d6e8d64_6.matter = .no :=
  missing_iff _ _
example : tests check_00e95d6e8d64_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第三十三条（节选）　相关部门应当在各自职责范围内为志愿服务组织和志愿者开展节水志愿服务提供指导和帮助。
职责分工事项
-/
def check_00e95d6e8d64_33 : Rule := ⟨.allocated, "相关部门", "为志愿服务组织和志愿者开展节水志愿服务提供指导和帮助"⟩
theorem rule_00e95d6e8d64_33 (x : Record) :
    assess check_00e95d6e8d64_33 x = .missing ↔
      x.inScope check_00e95d6e8d64_33.office check_00e95d6e8d64_33.matter = .yes ∧
      allocation check_00e95d6e8d64_33 x = .yes ∧ x.performed check_00e95d6e8d64_33.office check_00e95d6e8d64_33.matter = .no :=
  missing_iff _ _
example : tests check_00e95d6e8d64_33 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第六条（节选）　卫生健康、医疗保障、科技、商务、市场监管、知识产权、生态环境、农业农村等部门根据各自职责共同做好相关管理工作。
职责分工事项
-/
def check_0b9a2e7e1cb4_6 : Rule := ⟨.allocated, "卫生健康、医疗保障、科技、商务、市场监管、知识产权、生态环境、农业农村等部门", "共同做好相关管理工作"⟩
theorem rule_0b9a2e7e1cb4_6 (x : Record) :
    assess check_0b9a2e7e1cb4_6 x = .missing ↔
      x.inScope check_0b9a2e7e1cb4_6.office check_0b9a2e7e1cb4_6.matter = .yes ∧
      allocation check_0b9a2e7e1cb4_6 x = .yes ∧ x.performed check_0b9a2e7e1cb4_6.office check_0b9a2e7e1cb4_6.matter = .no :=
  missing_iff _ _
example : tests check_0b9a2e7e1cb4_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第七条（节选）　发展改革、财政、市场监管、人力资源社会保障、外事、审计、税务、数据等有关部门按照各自职责，做好对行业协会商会发展的支持和指导。
职责分工事项
-/
def check_3795c534d58a_7 : Rule := ⟨.allocated, "发展改革、财政、市场监管、人力资源社会保障、外事、审计、税务、数据等有关部门", "做好对行业协会商会发展的支持和指导"⟩
theorem rule_3795c534d58a_7 (x : Record) :
    assess check_3795c534d58a_7 x = .missing ↔
      x.inScope check_3795c534d58a_7.office check_3795c534d58a_7.matter = .yes ∧
      allocation check_3795c534d58a_7 x = .yes ∧ x.performed check_3795c534d58a_7.office check_3795c534d58a_7.matter = .no :=
  missing_iff _ _
example : tests check_3795c534d58a_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第四条（节选）　公安机关负责道路交通安全管理工作。
直接负责事项
-/
def check_6554fedcb342_4 : Rule := ⟨.direct, "公安机关", "道路交通安全管理工作"⟩
theorem rule_6554fedcb342_4 (x : Record) :
    assess check_6554fedcb342_4 x = .missing ↔
      x.inScope check_6554fedcb342_4.office check_6554fedcb342_4.matter = .yes ∧
      allocation check_6554fedcb342_4 x = .yes ∧ x.performed check_6554fedcb342_4.office check_6554fedcb342_4.matter = .no :=
  missing_iff _ _
example : tests check_6554fedcb342_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第十四条（节选）　公安机关负责交通信号灯的新增和调整；
直接负责事项
-/
def check_6554fedcb342_14 : Rule := ⟨.direct, "公安机关", "交通信号灯的新增和调整"⟩
theorem rule_6554fedcb342_14 (x : Record) :
    assess check_6554fedcb342_14 x = .missing ↔
      x.inScope check_6554fedcb342_14.office check_6554fedcb342_14.matter = .yes ∧
      allocation check_6554fedcb342_14 x = .yes ∧ x.performed check_6554fedcb342_14.office check_6554fedcb342_14.matter = .no :=
  missing_iff _ _
example : tests check_6554fedcb342_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第三条（节选）　浦东新区以及闵行、宝山、嘉定、金山、松江、奉贤、青浦、崇明等区交通行政管理部门负责组织领导本行政区域内的道路运输管理工作。
直接负责事项
-/
def check_2306ce51d710_3 : Rule := ⟨.direct, "浦东新区以及闵行、宝山、嘉定、金山、松江、奉贤、青浦、崇明等区交通行政管理部门", "组织领导本行政区域内的道路运输管理工作"⟩
theorem rule_2306ce51d710_3 (x : Record) :
    assess check_2306ce51d710_3 x = .missing ↔
      x.inScope check_2306ce51d710_3.office check_2306ce51d710_3.matter = .yes ∧
      allocation check_2306ce51d710_3 x = .yes ∧ x.performed check_2306ce51d710_3.office check_2306ce51d710_3.matter = .no :=
  missing_iff _ _
example : tests check_2306ce51d710_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第六条（节选）　公安、民政、财政、教育、房屋、交通、经济信息化等行政管理部门应当在各自职责范围内，协助做好遗体捐献工作。
职责分工事项
-/
def check_ab8a3b0368e8_6 : Rule := ⟨.allocated, "公安、民政、财政、教育、房屋、交通、经济信息化等行政管理部门", "协助做好遗体捐献工作"⟩
theorem rule_ab8a3b0368e8_6 (x : Record) :
    assess check_ab8a3b0368e8_6 x = .missing ↔
      x.inScope check_ab8a3b0368e8_6.office check_ab8a3b0368e8_6.matter = .yes ∧
      allocation check_ab8a3b0368e8_6 x = .yes ∧ x.performed check_ab8a3b0368e8_6.office check_ab8a3b0368e8_6.matter = .no :=
  missing_iff _ _
example : tests check_ab8a3b0368e8_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第五条（节选）　市交通管理部门负责本市行政区域内地方铁路安全监督管理的具体工作。
直接负责事项
-/
def check_3e5067337c17_5 : Rule := ⟨.direct, "市交通管理部门", "本市行政区域内地方铁路安全监督管理的具体工作"⟩
theorem rule_3e5067337c17_5 (x : Record) :
    assess check_3e5067337c17_5 x = .missing ↔
      x.inScope check_3e5067337c17_5.office check_3e5067337c17_5.matter = .yes ∧
      allocation check_3e5067337c17_5 x = .yes ∧ x.performed check_3e5067337c17_5.office check_3e5067337c17_5.matter = .no :=
  missing_iff _ _
example : tests check_3e5067337c17_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第五条（节选）　市场监管部门负责非机动车及相关产品生产、销售的监督管理。
直接负责事项
-/
def check_6ce655c35f24_5 : Rule := ⟨.direct, "市场监管部门", "非机动车及相关产品生产、销售的监督管理"⟩
theorem rule_6ce655c35f24_5 (x : Record) :
    assess check_6ce655c35f24_5 x = .missing ↔
      x.inScope check_6ce655c35f24_5.office check_6ce655c35f24_5.matter = .yes ∧
      allocation check_6ce655c35f24_5 x = .yes ∧ x.performed check_6ce655c35f24_5.office check_6ce655c35f24_5.matter = .no :=
  missing_iff _ _
example : tests check_6ce655c35f24_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第四条（节选）　市和区、县人民政府文化行政管理部门负责本行政区域内的非物质文化遗产保护工作。
直接负责事项
-/
def check_866ab8169fa6_4 : Rule := ⟨.direct, "市和区、县人民政府文化行政管理部门", "本行政区域内的非物质文化遗产保护工作"⟩
theorem rule_866ab8169fa6_4 (x : Record) :
    assess check_866ab8169fa6_4 x = .missing ↔
      x.inScope check_866ab8169fa6_4.office check_866ab8169fa6_4.matter = .yes ∧
      allocation check_866ab8169fa6_4 x = .yes ∧ x.performed check_866ab8169fa6_4.office check_866ab8169fa6_4.matter = .no :=
  missing_iff _ _
example : tests check_866ab8169fa6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第五条（节选）　司法行政部门负责违法犯罪未成年人的教育管理、矫治和安置帮教工作。
直接负责事项
-/
def check_861079669184_5 : Rule := ⟨.direct, "司法行政部门", "违法犯罪未成年人的教育管理、矫治和安置帮教工作"⟩
theorem rule_861079669184_5 (x : Record) :
    assess check_861079669184_5 x = .missing ↔
      x.inScope check_861079669184_5.office check_861079669184_5.matter = .yes ∧
      allocation check_861079669184_5 x = .yes ∧ x.performed check_861079669184_5.office check_861079669184_5.matter = .no :=
  missing_iff _ _
example : tests check_861079669184_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第七条（节选）　市市场监督管理部门负责对本市食品、食品添加剂、食品相关产品生产经营活动实施监督管理；
直接负责事项
-/
def check_aabc3adf7d85_7 : Rule := ⟨.direct, "市市场监督管理部门", "对本市食品、食品添加剂、食品相关产品生产经营活动实施监督管理"⟩
theorem rule_aabc3adf7d85_7 (x : Record) :
    assess check_aabc3adf7d85_7 x = .missing ↔
      x.inScope check_aabc3adf7d85_7.office check_aabc3adf7d85_7.matter = .yes ∧
      allocation check_aabc3adf7d85_7 x = .yes ∧ x.performed check_aabc3adf7d85_7.office check_aabc3adf7d85_7.matter = .no :=
  missing_iff _ _
example : tests check_aabc3adf7d85_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第八条（节选）　市人民政府负责对区人民政府的食品安全监督管理工作进行评议、考核；
直接负责事项
-/
def check_aabc3adf7d85_8 : Rule := ⟨.direct, "市人民政府", "对区人民政府的食品安全监督管理工作进行评议、考核"⟩
theorem rule_aabc3adf7d85_8 (x : Record) :
    assess check_aabc3adf7d85_8 x = .missing ↔
      x.inScope check_aabc3adf7d85_8.office check_aabc3adf7d85_8.matter = .yes ∧
      allocation check_aabc3adf7d85_8 x = .yes ∧ x.performed check_aabc3adf7d85_8.office check_aabc3adf7d85_8.matter = .no :=
  missing_iff _ _
example : tests check_aabc3adf7d85_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第四条（节选）　港口、海事行政管理部门负责防止码头、船舶污染饮用水水源的监督管理。
直接负责事项
-/
def check_7cffcf441d6c_4 : Rule := ⟨.direct, "港口、海事行政管理部门", "防止码头、船舶污染饮用水水源的监督管理"⟩
theorem rule_7cffcf441d6c_4 (x : Record) :
    assess check_7cffcf441d6c_4 x = .missing ↔
      x.inScope check_7cffcf441d6c_4.office check_7cffcf441d6c_4.matter = .yes ∧
      allocation check_7cffcf441d6c_4 x = .yes ∧ x.performed check_7cffcf441d6c_4.office check_7cffcf441d6c_4.matter = .no :=
  missing_iff _ _
example : tests check_7cffcf441d6c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第六条（节选）　市发展改革、财政、人力资源社会保障、编制、规划国土资源、住房城乡建设、科技、国有资产监督、经济信息化、税务等部门按照各自职责，做好高等教育改革和发展的相关工作。
职责分工事项
-/
def check_5afeaa5b644d_6 : Rule := ⟨.allocated, "市发展改革、财政、人力资源社会保障、编制、规划国土资源、住房城乡建设、科技、国有资产监督、经济信息化、税务等部门", "做好高等教育改革和发展的相关工作"⟩
theorem rule_5afeaa5b644d_6 (x : Record) :
    assess check_5afeaa5b644d_6 x = .missing ↔
      x.inScope check_5afeaa5b644d_6.office check_5afeaa5b644d_6.matter = .yes ∧
      allocation check_5afeaa5b644d_6 x = .yes ∧ x.performed check_5afeaa5b644d_6.office check_5afeaa5b644d_6.matter = .no :=
  missing_iff _ _
example : tests check_5afeaa5b644d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第五条（节选）　市经济行政管理部门负责组织编制和实施全市的吸收与创新规划；
直接负责事项
-/
def check_c7d5c65f8696_5 : Rule := ⟨.direct, "市经济行政管理部门", "组织编制和实施全市的吸收与创新规划"⟩
theorem rule_c7d5c65f8696_5 (x : Record) :
    assess check_c7d5c65f8696_5 x = .missing ↔
      x.inScope check_c7d5c65f8696_5.office check_c7d5c65f8696_5.matter = .yes ∧
      allocation check_c7d5c65f8696_5 x = .yes ∧ x.performed check_c7d5c65f8696_5.office check_c7d5c65f8696_5.matter = .no :=
  missing_iff _ _
example : tests check_c7d5c65f8696_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
