import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第五条（节选）　市、县（区）教育行政部门负责组织、协调、指导、监督和检查学校学生人身伤害事故预防与处理工作。
直接负责事项
-/
def check_328fb01f80c8_5 : Rule := ⟨.direct, "市、县（区）教育行政部门", "组织、协调、指导、监督和检查学校学生人身伤害事故预防与处理工作"⟩
theorem rule_328fb01f80c8_5 (x : Record) :
    assess check_328fb01f80c8_5 x = .missing ↔
      x.inScope check_328fb01f80c8_5.office check_328fb01f80c8_5.matter = .yes ∧
      allocation check_328fb01f80c8_5 x = .yes ∧ x.performed check_328fb01f80c8_5.office check_328fb01f80c8_5.matter = .no :=
  missing_iff _ _
example : tests check_328fb01f80c8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第五条（节选）　市场监督管理部门负责产品质量促进的组织、协调、指导等工作。
直接负责事项
-/
def check_59c390957df4_5 : Rule := ⟨.direct, "市场监督管理部门", "产品质量促进的组织、协调、指导等工作"⟩
theorem rule_59c390957df4_5 (x : Record) :
    assess check_59c390957df4_5 x = .missing ↔
      x.inScope check_59c390957df4_5.office check_59c390957df4_5.matter = .yes ∧
      allocation check_59c390957df4_5 x = .yes ∧ x.performed check_59c390957df4_5.office check_59c390957df4_5.matter = .no :=
  missing_iff _ _
example : tests check_59c390957df4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第二十五条（节选）　农业农村部门负责食用农产品从种植养殖到进入批发、零售市场或生产加工企业前的质量安全监管；
直接负责事项
-/
def check_59c390957df4_25 : Rule := ⟨.direct, "农业农村部门", "食用农产品从种植养殖到进入批发、零售市场或生产加工企业前的质量安全监管"⟩
theorem rule_59c390957df4_25 (x : Record) :
    assess check_59c390957df4_25 x = .missing ↔
      x.inScope check_59c390957df4_25.office check_59c390957df4_25.matter = .yes ∧
      allocation check_59c390957df4_25 x = .yes ∧ x.performed check_59c390957df4_25.office check_59c390957df4_25.matter = .no :=
  missing_iff _ _
example : tests check_59c390957df4_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第七条（节选）　司法、经信、财政、民政等部门按照各自职责，做好相关监管保障工作。
职责分工事项
-/
def check_07db8bafcc31_7 : Rule := ⟨.allocated, "司法、经信、财政、民政等部门", "做好相关监管保障工作"⟩
theorem rule_07db8bafcc31_7 (x : Record) :
    assess check_07db8bafcc31_7 x = .missing ↔
      x.inScope check_07db8bafcc31_7.office check_07db8bafcc31_7.matter = .yes ∧
      allocation check_07db8bafcc31_7 x = .yes ∧ x.performed check_07db8bafcc31_7.office check_07db8bafcc31_7.matter = .no :=
  missing_iff _ _
example : tests check_07db8bafcc31_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第六条（节选）　发展改革、国有资产监督管理、交通运输、财政、市场监督管理、住房保障和房产管理、人民防空、应急管理等部门根据各自职责，做好停车场规划、建设和管理有关工作。
职责分工事项
-/
def check_6c355f97f29f_6 : Rule := ⟨.allocated, "发展改革、国有资产监督管理、交通运输、财政、市场监督管理、住房保障和房产管理、人民防空、应急管理等部门", "做好停车场规划、建设和管理有关工作"⟩
theorem rule_6c355f97f29f_6 (x : Record) :
    assess check_6c355f97f29f_6 x = .missing ↔
      x.inScope check_6c355f97f29f_6.office check_6c355f97f29f_6.matter = .yes ∧
      allocation check_6c355f97f29f_6 x = .yes ∧ x.performed check_6c355f97f29f_6.office check_6c355f97f29f_6.matter = .no :=
  missing_iff _ _
example : tests check_6c355f97f29f_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第五条（节选）　城乡规划、城市管理行政执法、质量技术监督和其他有关部门应当按照各自职责做好公园的规划、建设、保护和管理等工作。
职责分工事项
-/
def check_418d09fd4e43_5 : Rule := ⟨.allocated, "城乡规划、城市管理行政执法、质量技术监督和其他有关部门", "做好公园的规划、建设、保护和管理等工作"⟩
theorem rule_418d09fd4e43_5 (x : Record) :
    assess check_418d09fd4e43_5 x = .missing ↔
      x.inScope check_418d09fd4e43_5.office check_418d09fd4e43_5.matter = .yes ∧
      allocation check_418d09fd4e43_5 x = .yes ∧ x.performed check_418d09fd4e43_5.office check_418d09fd4e43_5.matter = .no :=
  missing_iff _ _
example : tests check_418d09fd4e43_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第五条（节选）　市、县（区）人民政府地名委员会负责组织、协调本行政区域内的地名管理工作。
直接负责事项
-/
def check_d817c29c4d9b_5 : Rule := ⟨.direct, "市、县（区）人民政府地名委员会", "组织、协调本行政区域内的地名管理工作"⟩
theorem rule_d817c29c4d9b_5 (x : Record) :
    assess check_d817c29c4d9b_5 x = .missing ↔
      x.inScope check_d817c29c4d9b_5.office check_d817c29c4d9b_5.matter = .yes ∧
      allocation check_d817c29c4d9b_5 x = .yes ∧ x.performed check_d817c29c4d9b_5.office check_d817c29c4d9b_5.matter = .no :=
  missing_iff _ _
example : tests check_d817c29c4d9b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第三条（节选）　县、区、乡镇人民政府和国土资源、城乡建设、房地产管理、城市管理行政执法等部门按照各自职责，做好城乡规划的有关工作。
职责分工事项
-/
def check_52f23aa4c87d_3 : Rule := ⟨.allocated, "县、区、乡镇人民政府和国土资源、城乡建设、房地产管理、城市管理行政执法等部门", "做好城乡规划的有关工作"⟩
theorem rule_52f23aa4c87d_3 (x : Record) :
    assess check_52f23aa4c87d_3 x = .missing ↔
      x.inScope check_52f23aa4c87d_3.office check_52f23aa4c87d_3.matter = .yes ∧
      allocation check_52f23aa4c87d_3 x = .yes ∧ x.performed check_52f23aa4c87d_3.office check_52f23aa4c87d_3.matter = .no :=
  missing_iff _ _
example : tests check_52f23aa4c87d_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第四条（节选）　市、县城乡规划委员会负责审议、协调本行政区域内城乡规划制定和实施中的重大事项。
直接负责事项
-/
def check_52f23aa4c87d_4 : Rule := ⟨.direct, "市、县城乡规划委员会", "审议、协调本行政区域内城乡规划制定和实施中的重大事项"⟩
theorem rule_52f23aa4c87d_4 (x : Record) :
    assess check_52f23aa4c87d_4 x = .missing ↔
      x.inScope check_52f23aa4c87d_4.office check_52f23aa4c87d_4.matter = .yes ∧
      allocation check_52f23aa4c87d_4 x = .yes ∧ x.performed check_52f23aa4c87d_4.office check_52f23aa4c87d_4.matter = .no :=
  missing_iff _ _
example : tests check_52f23aa4c87d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第三十六条（节选）　县、区人民政府和乡镇人民政府负责组织、协调、实施违法建设的制止和拆除工作。
直接负责事项
-/
def check_52f23aa4c87d_36 : Rule := ⟨.direct, "县、区人民政府和乡镇人民政府", "组织、协调、实施违法建设的制止和拆除工作"⟩
theorem rule_52f23aa4c87d_36 (x : Record) :
    assess check_52f23aa4c87d_36 x = .missing ↔
      x.inScope check_52f23aa4c87d_36.office check_52f23aa4c87d_36.matter = .yes ∧
      allocation check_52f23aa4c87d_36 x = .yes ∧ x.performed check_52f23aa4c87d_36.office check_52f23aa4c87d_36.matter = .no :=
  missing_iff _ _
example : tests check_52f23aa4c87d_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第三条（节选）　公用事业行政主管部门负责城市供水、用水监督管理工作。
直接负责事项
-/
def check_62594e7cd1ca_3 : Rule := ⟨.direct, "公用事业行政主管部门", "城市供水、用水监督管理工作"⟩
theorem rule_62594e7cd1ca_3 (x : Record) :
    assess check_62594e7cd1ca_3 x = .missing ↔
      x.inScope check_62594e7cd1ca_3.office check_62594e7cd1ca_3.matter = .yes ∧
      allocation check_62594e7cd1ca_3 x = .yes ∧ x.performed check_62594e7cd1ca_3.office check_62594e7cd1ca_3.matter = .no :=
  missing_iff _ _
example : tests check_62594e7cd1ca_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第六条（节选）　城市规划、工商、公安、交通、房地产、公用事业、卫生、环保等部门应当按照各自职责，协同市容行政主管部门做好城市市容和环境卫生管理工作。
职责分工事项
-/
def check_8c9f6a70c9f2_6 : Rule := ⟨.allocated, "城市规划、工商、公安、交通、房地产、公用事业、卫生、环保等部门", "协同市容行政主管部门做好城市市容和环境卫生管理工作"⟩
theorem rule_8c9f6a70c9f2_6 (x : Record) :
    assess check_8c9f6a70c9f2_6 x = .missing ↔
      x.inScope check_8c9f6a70c9f2_6.office check_8c9f6a70c9f2_6.matter = .yes ∧
      allocation check_8c9f6a70c9f2_6 x = .yes ∧ x.performed check_8c9f6a70c9f2_6.office check_8c9f6a70c9f2_6.matter = .no :=
  missing_iff _ _
example : tests check_8c9f6a70c9f2_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第四条（节选）　市人民政府建设行政主管部门负责本市城市建设档案管理工作。
直接负责事项
-/
def check_55060b2510ec_4 : Rule := ⟨.direct, "市人民政府建设行政主管部门", "本市城市建设档案管理工作"⟩
theorem rule_55060b2510ec_4 (x : Record) :
    assess check_55060b2510ec_4 x = .missing ↔
      x.inScope check_55060b2510ec_4.office check_55060b2510ec_4.matter = .yes ∧
      allocation check_55060b2510ec_4 x = .yes ∧ x.performed check_55060b2510ec_4.office check_55060b2510ec_4.matter = .no :=
  missing_iff _ _
example : tests check_55060b2510ec_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第四条（节选）　县、区城市管理行政执法部门和淮南经济技术开发区、淮南高新技术产业开发区（山南新区）、毛集社会发展综合实验区的城市管理行政执法机构负责本辖区内的城市管理行政执法工作。
直接负责事项
-/
def check_d5683fd7101c_4 : Rule := ⟨.direct, "县、区城市管理行政执法部门和淮南经济技术开发区、淮南高新技术产业开发区（山南新区）、毛集社会发展综合实验区的城市管理行政执法机构", "本辖区内的城市管理行政执法工作"⟩
theorem rule_d5683fd7101c_4 (x : Record) :
    assess check_d5683fd7101c_4 x = .missing ↔
      x.inScope check_d5683fd7101c_4.office check_d5683fd7101c_4.matter = .yes ∧
      allocation check_d5683fd7101c_4 x = .yes ∧ x.performed check_d5683fd7101c_4.office check_d5683fd7101c_4.matter = .no :=
  missing_iff _ _
example : tests check_d5683fd7101c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第四条（节选）　市供热行政主管部门负责城市供热监督管理工作。
直接负责事项
-/
def check_3915041743a0_4 : Rule := ⟨.direct, "市供热行政主管部门", "城市供热监督管理工作"⟩
theorem rule_3915041743a0_4 (x : Record) :
    assess check_3915041743a0_4 x = .missing ↔
      x.inScope check_3915041743a0_4.office check_3915041743a0_4.matter = .yes ∧
      allocation check_3915041743a0_4 x = .yes ∧ x.performed check_3915041743a0_4.office check_3915041743a0_4.matter = .no :=
  missing_iff _ _
example : tests check_3915041743a0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第六条（节选）　县（区）人民政府负责学前教育的规划建设、布局调整和管理工作。
直接负责事项
-/
def check_ce006ee71984_6 : Rule := ⟨.direct, "县（区）人民政府", "学前教育的规划建设、布局调整和管理工作"⟩
theorem rule_ce006ee71984_6 (x : Record) :
    assess check_ce006ee71984_6 x = .missing ↔
      x.inScope check_ce006ee71984_6.office check_ce006ee71984_6.matter = .yes ∧
      allocation check_ce006ee71984_6 x = .yes ∧ x.performed check_ce006ee71984_6.office check_ce006ee71984_6.matter = .no :=
  missing_iff _ _
example : tests check_ce006ee71984_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第三十三条（节选）　卫生行政部门负责监督和指导辖区内学前教育机构卫生保健工作。
直接负责事项
-/
def check_ce006ee71984_33 : Rule := ⟨.direct, "卫生行政部门", "监督和指导辖区内学前教育机构卫生保健工作"⟩
theorem rule_ce006ee71984_33 (x : Record) :
    assess check_ce006ee71984_33 x = .missing ↔
      x.inScope check_ce006ee71984_33.office check_ce006ee71984_33.matter = .yes ∧
      allocation check_ce006ee71984_33 x = .yes ∧ x.performed check_ce006ee71984_33.office check_ce006ee71984_33.matter = .no :=
  missing_iff _ _
example : tests check_ce006ee71984_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第三十六条（节选）　市政设施管理机构负责政府投资的城市停车场设施的统一使用管理。
直接负责事项
-/
def check_060a05c4725d_36 : Rule := ⟨.direct, "市政设施管理机构", "政府投资的城市停车场设施的统一使用管理"⟩
theorem rule_060a05c4725d_36 (x : Record) :
    assess check_060a05c4725d_36 x = .missing ↔
      x.inScope check_060a05c4725d_36.office check_060a05c4725d_36.matter = .yes ∧
      allocation check_060a05c4725d_36 x = .yes ∧ x.performed check_060a05c4725d_36.office check_060a05c4725d_36.matter = .no :=
  missing_iff _ _
example : tests check_060a05c4725d_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第五条（节选）　住房和城乡建设部门负责房屋建筑及市政基础设施的建设、装饰装修等工程施工、园林绿化和城市道路养护工程施工、预拌混凝土和砂浆生产等扬尘污染防治的监督管理。
直接负责事项
-/
def check_a2f3a4273e43_5 : Rule := ⟨.direct, "住房和城乡建设部门", "房屋建筑及市政基础设施的建设、装饰装修等工程施工、园林绿化和城市道路养护工程施工、预拌混凝土和砂浆生产等扬尘污染防治的监督管理"⟩
theorem rule_a2f3a4273e43_5 (x : Record) :
    assess check_a2f3a4273e43_5 x = .missing ↔
      x.inScope check_a2f3a4273e43_5.office check_a2f3a4273e43_5.matter = .yes ∧
      allocation check_a2f3a4273e43_5 x = .yes ∧ x.performed check_a2f3a4273e43_5.office check_a2f3a4273e43_5.matter = .no :=
  missing_iff _ _
example : tests check_a2f3a4273e43_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第三条（节选）　市、县、区民政部门负责本行政区域内的拥军优属工作。
直接负责事项
-/
def check_1733519e77a0_3 : Rule := ⟨.direct, "市、县、区民政部门", "本行政区域内的拥军优属工作"⟩
theorem rule_1733519e77a0_3 (x : Record) :
    assess check_1733519e77a0_3 x = .missing ↔
      x.inScope check_1733519e77a0_3.office check_1733519e77a0_3.matter = .yes ∧
      allocation check_1733519e77a0_3 x = .yes ∧ x.performed check_1733519e77a0_3.office check_1733519e77a0_3.matter = .no :=
  missing_iff _ _
example : tests check_1733519e77a0_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第四条（节选）　公安、交通运输、自然资源和规划、城乡建设、农业农村、水利、林业、城市管理、商务、市场监管等部门根据各自职责，做好机动车和非道路移动机械排放污染防治的有关监督管理工作。
职责分工事项
-/
def check_f7d4b1485ddf_4 : Rule := ⟨.allocated, "公安、交通运输、自然资源和规划、城乡建设、农业农村、水利、林业、城市管理、商务、市场监管等部门", "做好机动车和非道路移动机械排放污染防治的有关监督管理工作"⟩
theorem rule_f7d4b1485ddf_4 (x : Record) :
    assess check_f7d4b1485ddf_4 x = .missing ↔
      x.inScope check_f7d4b1485ddf_4.office check_f7d4b1485ddf_4.matter = .yes ∧
      allocation check_f7d4b1485ddf_4 x = .yes ∧ x.performed check_f7d4b1485ddf_4.office check_f7d4b1485ddf_4.matter = .no :=
  missing_iff _ _
example : tests check_f7d4b1485ddf_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第四条（节选）　水行政主管部门负责本行政区域内水资源的统一管理和监督工作。
直接负责事项
-/
def check_7faa80535d7c_4 : Rule := ⟨.direct, "水行政主管部门", "本行政区域内水资源的统一管理和监督工作"⟩
theorem rule_7faa80535d7c_4 (x : Record) :
    assess check_7faa80535d7c_4 x = .missing ↔
      x.inScope check_7faa80535d7c_4.office check_7faa80535d7c_4.matter = .yes ∧
      allocation check_7faa80535d7c_4 x = .yes ∧ x.performed check_7faa80535d7c_4.office check_7faa80535d7c_4.matter = .no :=
  missing_iff _ _
example : tests check_7faa80535d7c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第五条（节选）　省级经济技术开发区和其他功能园区的管理机构负责本园区内的消防安全管理工作。
直接负责事项
-/
def check_27fbc8545fb0_5 : Rule := ⟨.direct, "省级经济技术开发区和其他功能园区的管理机构", "本园区内的消防安全管理工作"⟩
theorem rule_27fbc8545fb0_5 (x : Record) :
    assess check_27fbc8545fb0_5 x = .missing ↔
      x.inScope check_27fbc8545fb0_5.office check_27fbc8545fb0_5.matter = .yes ∧
      allocation check_27fbc8545fb0_5 x = .yes ∧ x.performed check_27fbc8545fb0_5.office check_27fbc8545fb0_5.matter = .no :=
  missing_iff _ _
example : tests check_27fbc8545fb0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第三十四条（节选）　人力资源和社会保障部门负责淮南牛肉汤职业技能培训和等级认定工作。
直接负责事项
-/
def check_ee3e9f77467a_34 : Rule := ⟨.direct, "人力资源和社会保障部门", "淮南牛肉汤职业技能培训和等级认定工作"⟩
theorem rule_ee3e9f77467a_34 (x : Record) :
    assess check_ee3e9f77467a_34 x = .missing ↔
      x.inScope check_ee3e9f77467a_34.office check_ee3e9f77467a_34.matter = .yes ∧
      allocation check_ee3e9f77467a_34 x = .yes ∧ x.performed check_ee3e9f77467a_34.office check_ee3e9f77467a_34.matter = .no :=
  missing_iff _ _
example : tests check_ee3e9f77467a_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f610b6a612bc
原文节选
第四条（节选）　城市管理行政执法部门负责依法查处占道销售烟花爆竹以及燃放烟花爆竹影响环境卫生、毁坏城市绿化和市政设施等行为。
直接负责事项
-/
def check_6401aaf6b1db_4 : Rule := ⟨.direct, "城市管理行政执法部门", "依法查处占道销售烟花爆竹以及燃放烟花爆竹影响环境卫生、毁坏城市绿化和市政设施等行为"⟩
theorem rule_6401aaf6b1db_4 (x : Record) :
    assess check_6401aaf6b1db_4 x = .missing ↔
      x.inScope check_6401aaf6b1db_4.office check_6401aaf6b1db_4.matter = .yes ∧
      allocation check_6401aaf6b1db_4 x = .yes ∧ x.performed check_6401aaf6b1db_4.office check_6401aaf6b1db_4.matter = .no :=
  missing_iff _ _
example : tests check_6401aaf6b1db_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第四条（节选）　市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_36bb9d6bc32e_4 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_36bb9d6bc32e_4 (x : Record) :
    assess check_36bb9d6bc32e_4 x = .missing ↔
      x.inScope check_36bb9d6bc32e_4.office check_36bb9d6bc32e_4.matter = .yes ∧
      allocation check_36bb9d6bc32e_4 x = .yes ∧ x.performed check_36bb9d6bc32e_4.office check_36bb9d6bc32e_4.matter = .no :=
  missing_iff _ _
example : tests check_36bb9d6bc32e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第五条（节选）　市和县、区人民政府科学技术行政部门负责本行政区域内科技创新促进工作的综合管理和统筹协调。
直接负责事项
-/
def check_f6f7d46389e4_5 : Rule := ⟨.direct, "市和县、区人民政府科学技术行政部门", "本行政区域内科技创新促进工作的综合管理和统筹协调"⟩
theorem rule_f6f7d46389e4_5 (x : Record) :
    assess check_f6f7d46389e4_5 x = .missing ↔
      x.inScope check_f6f7d46389e4_5.office check_f6f7d46389e4_5.matter = .yes ∧
      allocation check_f6f7d46389e4_5 x = .yes ∧ x.performed check_f6f7d46389e4_5.office check_f6f7d46389e4_5.matter = .no :=
  missing_iff _ _
example : tests check_f6f7d46389e4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第八条（节选）　发展改革、公安、民政、财政、自然资源和规划、生态环境、住房和城乡建设、农业农村、水利、文化旅游、应急管理、城市管理等部门按照各自职责，做好风景区的有关管理工作。
职责分工事项
-/
def check_3b54be59c4c1_8 : Rule := ⟨.allocated, "发展改革、公安、民政、财政、自然资源和规划、生态环境、住房和城乡建设、农业农村、水利、文化旅游、应急管理、城市管理等部门", "做好风景区的有关管理工作"⟩
theorem rule_3b54be59c4c1_8 (x : Record) :
    assess check_3b54be59c4c1_8 x = .missing ↔
      x.inScope check_3b54be59c4c1_8.office check_3b54be59c4c1_8.matter = .yes ∧
      allocation check_3b54be59c4c1_8 x = .yes ∧ x.performed check_3b54be59c4c1_8.office check_3b54be59c4c1_8.matter = .no :=
  missing_iff _ _
example : tests check_3b54be59c4c1_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第四条（节选）　公安机关交通管理部门负责道路交通安全管理工作。
直接负责事项
-/
def check_1310f342a142_4 : Rule := ⟨.direct, "公安机关交通管理部门", "道路交通安全管理工作"⟩
theorem rule_1310f342a142_4 (x : Record) :
    assess check_1310f342a142_4 x = .missing ↔
      x.inScope check_1310f342a142_4.office check_1310f342a142_4.matter = .yes ∧
      allocation check_1310f342a142_4 x = .yes ∧ x.performed check_1310f342a142_4.office check_1310f342a142_4.matter = .no :=
  missing_iff _ _
example : tests check_1310f342a142_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
