import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第三条（节选）　发展改革、经济和信息化、教育、公安、财政、人力资源社会保障、商务、国有资产管理、工商行政管理等部门应当按照各自职责，做好专利管理的相关工作。
职责分工事项
-/
def check_c70014a067ec_3 : Rule := ⟨.allocated, "发展改革、经济和信息化、教育、公安、财政、人力资源社会保障、商务、国有资产管理、工商行政管理等部门", "做好专利管理的相关工作"⟩
theorem rule_c70014a067ec_3 (x : Record) :
    assess check_c70014a067ec_3 x = .missing ↔
      x.inScope check_c70014a067ec_3.office check_c70014a067ec_3.matter = .yes ∧
      allocation check_c70014a067ec_3 x = .yes ∧ x.performed check_c70014a067ec_3.office check_c70014a067ec_3.matter = .no :=
  missing_iff _ _
example : tests check_c70014a067ec_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第五条（节选）　市、区县信息化主管部门负责本行政区域内信息化的规划、组织、协调和监督管理工作；
直接负责事项
-/
def check_a29dac7b1305_5 : Rule := ⟨.direct, "市、区县信息化主管部门", "本行政区域内信息化的规划、组织、协调和监督管理工作"⟩
theorem rule_a29dac7b1305_5 (x : Record) :
    assess check_a29dac7b1305_5 x = .missing ↔
      x.inScope check_a29dac7b1305_5.office check_a29dac7b1305_5.matter = .yes ∧
      allocation check_a29dac7b1305_5 x = .yes ∧ x.performed check_a29dac7b1305_5.office check_a29dac7b1305_5.matter = .no :=
  missing_iff _ _
example : tests check_a29dac7b1305_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第五条（节选）　自然资源和规划、住房城乡建设、水利、农业农村、文化和旅游、体育、城市管理等部门负责各自行业、领域的全域公园城市建设管理工作。
直接负责事项
-/
def check_4e77e667146b_5 : Rule := ⟨.direct, "自然资源和规划、住房城乡建设、水利、农业农村、文化和旅游、体育、城市管理等部门", "各自行业、领域的全域公园城市建设管理工作"⟩
theorem rule_4e77e667146b_5 (x : Record) :
    assess check_4e77e667146b_5 x = .missing ↔
      x.inScope check_4e77e667146b_5.office check_4e77e667146b_5.matter = .yes ∧
      allocation check_4e77e667146b_5 x = .yes ∧ x.performed check_4e77e667146b_5.office check_4e77e667146b_5.matter = .no :=
  missing_iff _ _
example : tests check_4e77e667146b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第四条（节选）　公安、规划、建设、物价、工商行政管理等部门按照各自的职责协同做好公共汽车客运管理工作。
职责分工事项
-/
def check_84ff438e164a_4 : Rule := ⟨.allocated, "公安、规划、建设、物价、工商行政管理等部门", "协同做好公共汽车客运管理工作"⟩
theorem rule_84ff438e164a_4 (x : Record) :
    assess check_84ff438e164a_4 x = .missing ↔
      x.inScope check_84ff438e164a_4.office check_84ff438e164a_4.matter = .yes ∧
      allocation check_84ff438e164a_4 x = .yes ∧ x.performed check_84ff438e164a_4.office check_84ff438e164a_4.matter = .no :=
  missing_iff _ _
example : tests check_84ff438e164a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第五条（节选）　市、区县人民政府财政部门、农业综合开发机构按照各自职责，共同做好本行政区域农业综合开发项目的管护工作。
职责分工事项
-/
def check_214e34e24580_5 : Rule := ⟨.allocated, "市、区县人民政府财政部门、农业综合开发机构", "共同做好本行政区域农业综合开发项目的管护工作"⟩
theorem rule_214e34e24580_5 (x : Record) :
    assess check_214e34e24580_5 x = .missing ↔
      x.inScope check_214e34e24580_5.office check_214e34e24580_5.matter = .yes ∧
      allocation check_214e34e24580_5 x = .yes ∧ x.performed check_214e34e24580_5.office check_214e34e24580_5.matter = .no :=
  missing_iff _ _
example : tests check_214e34e24580_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第六条（节选）　市、区县林业行政主管部门负责本行政区域的国土绿化工作。
直接负责事项
-/
def check_4eb250060ce2_6 : Rule := ⟨.direct, "市、区县林业行政主管部门", "本行政区域的国土绿化工作"⟩
theorem rule_4eb250060ce2_6 (x : Record) :
    assess check_4eb250060ce2_6 x = .missing ↔
      x.inScope check_4eb250060ce2_6.office check_4eb250060ce2_6.matter = .yes ∧
      allocation check_4eb250060ce2_6 x = .yes ∧ x.performed check_4eb250060ce2_6.office check_4eb250060ce2_6.matter = .no :=
  missing_iff _ _
example : tests check_4eb250060ce2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第六条（节选）　住房城乡建设行政主管部门负责地下管线建设综合管理工作。
直接负责事项
-/
def check_c7fd25d443ef_6 : Rule := ⟨.direct, "住房城乡建设行政主管部门", "地下管线建设综合管理工作"⟩
theorem rule_c7fd25d443ef_6 (x : Record) :
    assess check_c7fd25d443ef_6 x = .missing ↔
      x.inScope check_c7fd25d443ef_6.office check_c7fd25d443ef_6.matter = .yes ∧
      allocation check_c7fd25d443ef_6 x = .yes ∧ x.performed check_c7fd25d443ef_6.office check_c7fd25d443ef_6.matter = .no :=
  missing_iff _ _
example : tests check_c7fd25d443ef_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第五条（节选）　市、区（县）土地行政主管部门负责本行政区域内基本农田保护的统一管理工作。
直接负责事项
-/
def check_ec16154cc421_5 : Rule := ⟨.direct, "市、区（县）土地行政主管部门", "本行政区域内基本农田保护的统一管理工作"⟩
theorem rule_ec16154cc421_5 (x : Record) :
    assess check_ec16154cc421_5 x = .missing ↔
      x.inScope check_ec16154cc421_5.office check_ec16154cc421_5.matter = .yes ∧
      allocation check_ec16154cc421_5 x = .yes ∧ x.performed check_ec16154cc421_5.office check_ec16154cc421_5.matter = .no :=
  missing_iff _ _
example : tests check_ec16154cc421_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第六条（节选）　市水行政主管部门负责水源地保护的监督管理；
直接负责事项
-/
def check_9e3a5f471a41_6 : Rule := ⟨.direct, "市水行政主管部门", "水源地保护的监督管理"⟩
theorem rule_9e3a5f471a41_6 (x : Record) :
    assess check_9e3a5f471a41_6 x = .missing ↔
      x.inScope check_9e3a5f471a41_6.office check_9e3a5f471a41_6.matter = .yes ∧
      allocation check_9e3a5f471a41_6 x = .yes ∧ x.performed check_9e3a5f471a41_6.office check_9e3a5f471a41_6.matter = .no :=
  missing_iff _ _
example : tests check_9e3a5f471a41_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第七条（节选）　博山区、淄川区、临淄区、张店区人民政府按照各自职责，组织实施辖区内水源地的保护管理工作。
职责分工事项
-/
def check_9e3a5f471a41_7 : Rule := ⟨.allocated, "博山区、淄川区、临淄区、张店区人民政府", "组织实施辖区内水源地的保护管理工作"⟩
theorem rule_9e3a5f471a41_7 (x : Record) :
    assess check_9e3a5f471a41_7 x = .missing ↔
      x.inScope check_9e3a5f471a41_7.office check_9e3a5f471a41_7.matter = .yes ∧
      allocation check_9e3a5f471a41_7 x = .yes ∧ x.performed check_9e3a5f471a41_7.office check_9e3a5f471a41_7.matter = .no :=
  missing_iff _ _
example : tests check_9e3a5f471a41_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第五条（节选）　卫生健康部门负责推进医养结合发展以及居家老年人医疗卫生服务、健康管理服务等工作；
直接负责事项
-/
def check_027ede070cb1_5 : Rule := ⟨.direct, "卫生健康部门", "推进医养结合发展以及居家老年人医疗卫生服务、健康管理服务等工作"⟩
theorem rule_027ede070cb1_5 (x : Record) :
    assess check_027ede070cb1_5 x = .missing ↔
      x.inScope check_027ede070cb1_5.office check_027ede070cb1_5.matter = .yes ∧
      allocation check_027ede070cb1_5 x = .yes ∧ x.performed check_027ede070cb1_5.office check_027ede070cb1_5.matter = .no :=
  missing_iff _ _
example : tests check_027ede070cb1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第三条（节选）　市、区县人民政府城市管理部门负责本行政区域内的市容和环境卫生管理工作。
直接负责事项
-/
def check_a8d377d02356_3 : Rule := ⟨.direct, "市、区县人民政府城市管理部门", "本行政区域内的市容和环境卫生管理工作"⟩
theorem rule_a8d377d02356_3 (x : Record) :
    assess check_a8d377d02356_3 x = .missing ↔
      x.inScope check_a8d377d02356_3.office check_a8d377d02356_3.matter = .yes ∧
      allocation check_a8d377d02356_3 x = .yes ∧ x.performed check_a8d377d02356_3.office check_a8d377d02356_3.matter = .no :=
  missing_iff _ _
example : tests check_a8d377d02356_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第五条（节选）　市、区县人民政府城市管理部门负责市政基础设施使用、养护、维修的监督管理工作。
直接负责事项
-/
def check_a706f4520460_5 : Rule := ⟨.direct, "市、区县人民政府城市管理部门", "市政基础设施使用、养护、维修的监督管理工作"⟩
theorem rule_a706f4520460_5 (x : Record) :
    assess check_a706f4520460_5 x = .missing ↔
      x.inScope check_a706f4520460_5.office check_a706f4520460_5.matter = .yes ∧
      allocation check_a706f4520460_5 x = .yes ∧ x.performed check_a706f4520460_5.office check_a706f4520460_5.matter = .no :=
  missing_iff _ _
example : tests check_a706f4520460_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第四条（节选）　城市管理主管部门负责户外广告设置和建筑物外立面保持整洁的监督管理工作。
直接负责事项
-/
def check_1c37f3c31ecf_4 : Rule := ⟨.direct, "城市管理主管部门", "户外广告设置和建筑物外立面保持整洁的监督管理工作"⟩
theorem rule_1c37f3c31ecf_4 (x : Record) :
    assess check_1c37f3c31ecf_4 x = .missing ↔
      x.inScope check_1c37f3c31ecf_4.office check_1c37f3c31ecf_4.matter = .yes ∧
      allocation check_1c37f3c31ecf_4 x = .yes ∧ x.performed check_1c37f3c31ecf_4.office check_1c37f3c31ecf_4.matter = .no :=
  missing_iff _ _
example : tests check_1c37f3c31ecf_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第四条（节选）　市、区县住房城乡建设主管部门负责本行政区域内房地产开发经营的监督管理工作。
直接负责事项
-/
def check_a18af50f8859_4 : Rule := ⟨.direct, "市、区县住房城乡建设主管部门", "本行政区域内房地产开发经营的监督管理工作"⟩
theorem rule_a18af50f8859_4 (x : Record) :
    assess check_a18af50f8859_4 x = .missing ↔
      x.inScope check_a18af50f8859_4.office check_a18af50f8859_4.matter = .yes ∧
      allocation check_a18af50f8859_4 x = .yes ∧ x.performed check_a18af50f8859_4.office check_a18af50f8859_4.matter = .no :=
  missing_iff _ _
example : tests check_a18af50f8859_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第四条（节选）　市、区县人民政府发展改革部门负责指导和协调本行政区域的招标投标工作。
直接负责事项
-/
def check_c4f65ec0abb4_4 : Rule := ⟨.direct, "市、区县人民政府发展改革部门", "指导和协调本行政区域的招标投标工作"⟩
theorem rule_c4f65ec0abb4_4 (x : Record) :
    assess check_c4f65ec0abb4_4 x = .missing ↔
      x.inScope check_c4f65ec0abb4_4.office check_c4f65ec0abb4_4.matter = .yes ∧
      allocation check_c4f65ec0abb4_4 x = .yes ∧ x.performed check_c4f65ec0abb4_4.office check_c4f65ec0abb4_4.matter = .no :=
  missing_iff _ _
example : tests check_c4f65ec0abb4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第三条（节选）　市、区县商务行政主管部门负责本行政区域内散装水泥的监督管理工作。
直接负责事项
-/
def check_a452a06586d9_3 : Rule := ⟨.direct, "市、区县商务行政主管部门", "本行政区域内散装水泥的监督管理工作"⟩
theorem rule_a452a06586d9_3 (x : Record) :
    assess check_a452a06586d9_3 x = .missing ↔
      x.inScope check_a452a06586d9_3.office check_a452a06586d9_3.matter = .yes ∧
      allocation check_a452a06586d9_3 x = .yes ∧ x.performed check_a452a06586d9_3.office check_a452a06586d9_3.matter = .no :=
  missing_iff _ _
example : tests check_a452a06586d9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第四条（节选）　市各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_da961abc1585_4 : Rule := ⟨.direct, "市各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_da961abc1585_4 (x : Record) :
    assess check_da961abc1585_4 x = .missing ↔
      x.inScope check_da961abc1585_4.office check_da961abc1585_4.matter = .yes ∧
      allocation check_da961abc1585_4 x = .yes ∧ x.performed check_da961abc1585_4.office check_da961abc1585_4.matter = .no :=
  missing_iff _ _
example : tests check_da961abc1585_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第四条（节选）　市、区县住房城乡建设行政主管部门负责本行政区域内新型墙体材料发展应用与民用建筑节能的监督管理工作。
直接负责事项
-/
def check_9dc7230bb69a_4 : Rule := ⟨.direct, "市、区县住房城乡建设行政主管部门", "本行政区域内新型墙体材料发展应用与民用建筑节能的监督管理工作"⟩
theorem rule_9dc7230bb69a_4 (x : Record) :
    assess check_9dc7230bb69a_4 x = .missing ↔
      x.inScope check_9dc7230bb69a_4.office check_9dc7230bb69a_4.matter = .yes ∧
      allocation check_9dc7230bb69a_4 x = .yes ∧ x.performed check_9dc7230bb69a_4.office check_9dc7230bb69a_4.matter = .no :=
  missing_iff _ _
example : tests check_9dc7230bb69a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163c8d32d5f6c45
原文节选
第四条（节选）　市、区(县)民政部门负责本行政区域内的殡葬管理工作。
直接负责事项
-/
def check_9dcdcd6e169b_4 : Rule := ⟨.direct, "市、区(县)民政部门", "本行政区域内的殡葬管理工作"⟩
theorem rule_9dcdcd6e169b_4 (x : Record) :
    assess check_9dcdcd6e169b_4 x = .missing ↔
      x.inScope check_9dcdcd6e169b_4.office check_9dcdcd6e169b_4.matter = .yes ∧
      allocation check_9dcdcd6e169b_4 x = .yes ∧ x.performed check_9dcdcd6e169b_4.office check_9dcdcd6e169b_4.matter = .no :=
  missing_iff _ _
example : tests check_9dcdcd6e169b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第五条（节选）　生态环境部门负责监督对生态环境有影响的自然资源开发利用活动、重要生态环境建设和生态破坏恢复等工作；
直接负责事项
-/
def check_24f50eb6686a_5 : Rule := ⟨.direct, "生态环境部门", "监督对生态环境有影响的自然资源开发利用活动、重要生态环境建设和生态破坏恢复等工作"⟩
theorem rule_24f50eb6686a_5 (x : Record) :
    assess check_24f50eb6686a_5 x = .missing ↔
      x.inScope check_24f50eb6686a_5.office check_24f50eb6686a_5.matter = .yes ∧
      allocation check_24f50eb6686a_5 x = .yes ∧ x.performed check_24f50eb6686a_5.office check_24f50eb6686a_5.matter = .no :=
  missing_iff _ _
example : tests check_24f50eb6686a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第七条（节选）　市、区县人民政府水行政主管部门负责本行政区域内的水资源管理和监督工作。
直接负责事项
-/
def check_dc53312064fc_7 : Rule := ⟨.direct, "市、区县人民政府水行政主管部门", "本行政区域内的水资源管理和监督工作"⟩
theorem rule_dc53312064fc_7 (x : Record) :
    assess check_dc53312064fc_7 x = .missing ↔
      x.inScope check_dc53312064fc_7.office check_dc53312064fc_7.matter = .yes ∧
      allocation check_dc53312064fc_7 x = .yes ∧ x.performed check_dc53312064fc_7.office check_dc53312064fc_7.matter = .no :=
  missing_iff _ _
example : tests check_dc53312064fc_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第八条（节选）　发展改革、经济和信息化、财政、国土资源、住房和城乡建设、环境保护、规划、农业、林业、卫生、物价等部门应当按照各自职责，做好水资源保护管理的相关工作。
职责分工事项
-/
def check_dc53312064fc_8 : Rule := ⟨.allocated, "发展改革、经济和信息化、财政、国土资源、住房和城乡建设、环境保护、规划、农业、林业、卫生、物价等部门", "做好水资源保护管理的相关工作"⟩
theorem rule_dc53312064fc_8 (x : Record) :
    assess check_dc53312064fc_8 x = .missing ↔
      x.inScope check_dc53312064fc_8.office check_dc53312064fc_8.matter = .yes ∧
      allocation check_dc53312064fc_8 x = .yes ∧ x.performed check_dc53312064fc_8.office check_dc53312064fc_8.matter = .no :=
  missing_iff _ _
example : tests check_dc53312064fc_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第四条（节选）　市及有关区县的油区管理部门负责本地油区的管理工作。
直接负责事项
-/
def check_cf3ea7570375_4 : Rule := ⟨.direct, "市及有关区县的油区管理部门", "本地油区的管理工作"⟩
theorem rule_cf3ea7570375_4 (x : Record) :
    assess check_cf3ea7570375_4 x = .missing ↔
      x.inScope check_cf3ea7570375_4.office check_cf3ea7570375_4.matter = .yes ∧
      allocation check_cf3ea7570375_4 x = .yes ∧ x.performed check_cf3ea7570375_4.office check_cf3ea7570375_4.matter = .no :=
  missing_iff _ _
example : tests check_cf3ea7570375_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第四条（节选）　市、区县人民政府有关部门应当在各自职责范围内依法做好消防工作。
职责分工事项
-/
def check_7e20130375a1_4 : Rule := ⟨.allocated, "市、区县人民政府有关部门", "依法做好消防工作"⟩
theorem rule_7e20130375a1_4 (x : Record) :
    assess check_7e20130375a1_4 x = .missing ↔
      x.inScope check_7e20130375a1_4.office check_7e20130375a1_4.matter = .yes ∧
      allocation check_7e20130375a1_4 x = .yes ∧ x.performed check_7e20130375a1_4.office check_7e20130375a1_4.matter = .no :=
  missing_iff _ _
example : tests check_7e20130375a1_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第四条（节选）　市、区县烟草专卖行政主管部门负责本行政区域内的烟草专卖管理工作。
直接负责事项
-/
def check_15b5ac0d291c_4 : Rule := ⟨.direct, "市、区县烟草专卖行政主管部门", "本行政区域内的烟草专卖管理工作"⟩
theorem rule_15b5ac0d291c_4 (x : Record) :
    assess check_15b5ac0d291c_4 x = .missing ↔
      x.inScope check_15b5ac0d291c_4.office check_15b5ac0d291c_4.matter = .yes ∧
      allocation check_15b5ac0d291c_4 x = .yes ∧ x.performed check_15b5ac0d291c_4.office check_15b5ac0d291c_4.matter = .no :=
  missing_iff _ _
example : tests check_15b5ac0d291c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第四条（节选）　区县住房城乡建设主管部门负责本行政区域内的燃气管理工作。
直接负责事项
-/
def check_01e3bef050d1_4 : Rule := ⟨.direct, "区县住房城乡建设主管部门", "本行政区域内的燃气管理工作"⟩
theorem rule_01e3bef050d1_4 (x : Record) :
    assess check_01e3bef050d1_4 x = .missing ↔
      x.inScope check_01e3bef050d1_4.office check_01e3bef050d1_4.matter = .yes ∧
      allocation check_01e3bef050d1_4 x = .yes ∧ x.performed check_01e3bef050d1_4.office check_01e3bef050d1_4.matter = .no :=
  missing_iff _ _
example : tests check_01e3bef050d1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第三十三条（节选）　公安、交通运输、应急管理、市场监管、住房城乡建设等部门应当按照各自职责加强对汽车加气站及车用燃气设施的安全监督管理。
职责分工事项
-/
def check_01e3bef050d1_33 : Rule := ⟨.allocated, "公安、交通运输、应急管理、市场监管、住房城乡建设等部门", "加强对汽车加气站及车用燃气设施的安全监督管理"⟩
theorem rule_01e3bef050d1_33 (x : Record) :
    assess check_01e3bef050d1_33 x = .missing ↔
      x.inScope check_01e3bef050d1_33.office check_01e3bef050d1_33.matter = .yes ∧
      allocation check_01e3bef050d1_33 x = .yes ∧ x.performed check_01e3bef050d1_33.office check_01e3bef050d1_33.matter = .no :=
  missing_iff _ _
example : tests check_01e3bef050d1_33 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第五条（节选）　市城市管理部门负责全市物业管理活动的监督管理工作。
直接负责事项
-/
def check_a19fcb1ab656_5 : Rule := ⟨.direct, "市城市管理部门", "全市物业管理活动的监督管理工作"⟩
theorem rule_a19fcb1ab656_5 (x : Record) :
    assess check_a19fcb1ab656_5 x = .missing ↔
      x.inScope check_a19fcb1ab656_5.office check_a19fcb1ab656_5.matter = .yes ∧
      allocation check_a19fcb1ab656_5 x = .yes ∧ x.performed check_a19fcb1ab656_5.office check_a19fcb1ab656_5.matter = .no :=
  missing_iff _ _
example : tests check_a19fcb1ab656_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第四条（节选）　市、区县卫生健康主管部门负责本行政区域内生活饮用水卫生监督工作。
直接负责事项
-/
def check_7b057df54041_4 : Rule := ⟨.direct, "市、区县卫生健康主管部门", "本行政区域内生活饮用水卫生监督工作"⟩
theorem rule_7b057df54041_4 (x : Record) :
    assess check_7b057df54041_4 x = .missing ↔
      x.inScope check_7b057df54041_4.office check_7b057df54041_4.matter = .yes ∧
      allocation check_7b057df54041_4 x = .yes ∧ x.performed check_7b057df54041_4.office check_7b057df54041_4.matter = .no :=
  missing_iff _ _
example : tests check_7b057df54041_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第四条（节选）　市、区（县）畜牧兽医行政主管部门负责本行政区域内生猪屠宰活动的监督管理。
直接负责事项
-/
def check_6c90f1998add_4 : Rule := ⟨.direct, "市、区（县）畜牧兽医行政主管部门", "本行政区域内生猪屠宰活动的监督管理"⟩
theorem rule_6c90f1998add_4 (x : Record) :
    assess check_6c90f1998add_4 x = .missing ↔
      x.inScope check_6c90f1998add_4.office check_6c90f1998add_4.matter = .yes ∧
      allocation check_6c90f1998add_4 x = .yes ∧ x.performed check_6c90f1998add_4.office check_6c90f1998add_4.matter = .no :=
  missing_iff _ _
example : tests check_6c90f1998add_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第四条（节选）　平安建设主管机构负责矛盾纠纷预防化解工作的统筹协调、督导检查和评估评价。
直接负责事项
-/
def check_20d9fd2edc59_4 : Rule := ⟨.direct, "平安建设主管机构", "矛盾纠纷预防化解工作的统筹协调、督导检查和评估评价"⟩
theorem rule_20d9fd2edc59_4 (x : Record) :
    assess check_20d9fd2edc59_4 x = .missing ↔
      x.inScope check_20d9fd2edc59_4.office check_20d9fd2edc59_4.matter = .yes ∧
      allocation check_20d9fd2edc59_4 x = .yes ∧ x.performed check_20d9fd2edc59_4.office check_20d9fd2edc59_4.matter = .no :=
  missing_iff _ _
example : tests check_20d9fd2edc59_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文节选
第四条（节选）　公安机关负责烟花爆竹的公共安全管理；
直接负责事项
-/
def check_61b347cb2aa0_4 : Rule := ⟨.direct, "公安机关", "烟花爆竹的公共安全管理"⟩
theorem rule_61b347cb2aa0_4 (x : Record) :
    assess check_61b347cb2aa0_4 x = .missing ↔
      x.inScope check_61b347cb2aa0_4.office check_61b347cb2aa0_4.matter = .yes ∧
      allocation check_61b347cb2aa0_4 x = .yes ∧ x.performed check_61b347cb2aa0_4.office check_61b347cb2aa0_4.matter = .no :=
  missing_iff _ _
example : tests check_61b347cb2aa0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第九条（节选）　发展改革部门负责节能工作联席会议的日常工作。
直接负责事项
-/
def check_95c5e029e881_9 : Rule := ⟨.direct, "发展改革部门", "节能工作联席会议的日常工作"⟩
theorem rule_95c5e029e881_9 (x : Record) :
    assess check_95c5e029e881_9 x = .missing ↔
      x.inScope check_95c5e029e881_9.office check_95c5e029e881_9.matter = .yes ∧
      allocation check_95c5e029e881_9 x = .yes ∧ x.performed check_95c5e029e881_9.office check_95c5e029e881_9.matter = .no :=
  missing_iff _ _
example : tests check_95c5e029e881_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1
原文节选
第五条（节选）　市人民政府有关部门按照各自的职责，分别受理推荐。
职责分工事项
-/
def check_e51f296a882d_5 : Rule := ⟨.allocated, "市人民政府有关部门", "分别受理推荐"⟩
theorem rule_e51f296a882d_5 (x : Record) :
    assess check_e51f296a882d_5 x = .missing ↔
      x.inScope check_e51f296a882d_5.office check_e51f296a882d_5.matter = .yes ∧
      allocation check_e51f296a882d_5 x = .yes ∧ x.performed check_e51f296a882d_5.office check_e51f296a882d_5.matter = .no :=
  missing_iff _ _
example : tests check_e51f296a882d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第四条（节选）　市水行政主管部门负责水库保护管理的监督和指导工作；
直接负责事项
-/
def check_8036a5a74981_4 : Rule := ⟨.direct, "市水行政主管部门", "水库保护管理的监督和指导工作"⟩
theorem rule_8036a5a74981_4 (x : Record) :
    assess check_8036a5a74981_4 x = .missing ↔
      x.inScope check_8036a5a74981_4.office check_8036a5a74981_4.matter = .yes ∧
      allocation check_8036a5a74981_4 x = .yes ∧ x.performed check_8036a5a74981_4.office check_8036a5a74981_4.matter = .no :=
  missing_iff _ _
example : tests check_8036a5a74981_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第六条（节选）　市、区县卫生健康主管部门负责监督管理本辖区院前医疗急救工作。
直接负责事项
-/
def check_a3808cc90842_6 : Rule := ⟨.direct, "市、区县卫生健康主管部门", "监督管理本辖区院前医疗急救工作"⟩
theorem rule_a3808cc90842_6 (x : Record) :
    assess check_a3808cc90842_6 x = .missing ↔
      x.inScope check_a3808cc90842_6.office check_a3808cc90842_6.matter = .yes ∧
      allocation check_a3808cc90842_6 x = .yes ∧ x.performed check_a3808cc90842_6.office check_a3808cc90842_6.matter = .no :=
  missing_iff _ _
example : tests check_a3808cc90842_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第四条（节选）　市水行政主管部门负责黄河水资源节约集约利用的统一管理和监督工作。
直接负责事项
-/
def check_1dbdd09f77f2_4 : Rule := ⟨.direct, "市水行政主管部门", "黄河水资源节约集约利用的统一管理和监督工作"⟩
theorem rule_1dbdd09f77f2_4 (x : Record) :
    assess check_1dbdd09f77f2_4 x = .missing ↔
      x.inScope check_1dbdd09f77f2_4.office check_1dbdd09f77f2_4.matter = .yes ∧
      allocation check_1dbdd09f77f2_4 x = .yes ∧ x.performed check_1dbdd09f77f2_4.office check_1dbdd09f77f2_4.matter = .no :=
  missing_iff _ _
example : tests check_1dbdd09f77f2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
