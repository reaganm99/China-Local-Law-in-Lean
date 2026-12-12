import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第三条（节选）　市、县（市）教育行政管理部门负责所辖中小学校用地的保护管理和监督；
直接负责事项
-/
def check_926f2a0c6d85_3 : Rule := ⟨.direct, "市、县（市）教育行政管理部门", "所辖中小学校用地的保护管理和监督"⟩
theorem rule_926f2a0c6d85_3 (x : Record) :
    assess check_926f2a0c6d85_3 x = .missing ↔
      x.inScope check_926f2a0c6d85_3.office check_926f2a0c6d85_3.matter = .yes ∧
      allocation check_926f2a0c6d85_3 x = .yes ∧ x.performed check_926f2a0c6d85_3.office check_926f2a0c6d85_3.matter = .no :=
  missing_iff _ _
example : tests check_926f2a0c6d85_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第十六条（节选）　市人民政府法制工作机构负责组织协调和督促指导市人民政府有关部门落实立法规划、年度立法计划项目。
直接负责事项
-/
def check_10332f7df3b4_16 : Rule := ⟨.direct, "市人民政府法制工作机构", "组织协调和督促指导市人民政府有关部门落实立法规划、年度立法计划项目"⟩
theorem rule_10332f7df3b4_16 (x : Record) :
    assess check_10332f7df3b4_16 x = .missing ↔
      x.inScope check_10332f7df3b4_16.office check_10332f7df3b4_16.matter = .yes ∧
      allocation check_10332f7df3b4_16 x = .yes ∧ x.performed check_10332f7df3b4_16.office check_10332f7df3b4_16.matter = .no :=
  missing_iff _ _
example : tests check_10332f7df3b4_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第四条（节选）　市物业行政主管部门负责全市物业管理活动的行业指导和监督管理工作。
直接负责事项
-/
def check_03e880ae9453_4 : Rule := ⟨.direct, "市物业行政主管部门", "全市物业管理活动的行业指导和监督管理工作"⟩
theorem rule_03e880ae9453_4 (x : Record) :
    assess check_03e880ae9453_4 x = .missing ↔
      x.inScope check_03e880ae9453_4.office check_03e880ae9453_4.matter = .yes ∧
      allocation check_03e880ae9453_4 x = .yes ∧ x.performed check_03e880ae9453_4.office check_03e880ae9453_4.matter = .no :=
  missing_iff _ _
example : tests check_03e880ae9453_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第五条（节选）　同级人民政府其他有关部门按照各自的职责，负责农业技术推广的有关工作。
职责分工事项
-/
def check_d819d76c342a_5 : Rule := ⟨.allocated, "同级人民政府其他有关部门", "负责农业技术推广的有关工作"⟩
theorem rule_d819d76c342a_5 (x : Record) :
    assess check_d819d76c342a_5 x = .missing ↔
      x.inScope check_d819d76c342a_5.office check_d819d76c342a_5.matter = .yes ∧
      allocation check_d819d76c342a_5 x = .yes ∧ x.performed check_d819d76c342a_5.office check_d819d76c342a_5.matter = .no :=
  missing_iff _ _
example : tests check_d819d76c342a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第四条（节选）　市文广旅游、财政、自然资源、发展改革、城市管理、公安、民族宗教等部门按照各自职责权限，负责做好本市历史街区、历史建筑保护、利用和管理的相关工作。
职责分工事项
-/
def check_7677cf8e5ebb_4 : Rule := ⟨.allocated, "市文广旅游、财政、自然资源、发展改革、城市管理、公安、民族宗教等部门", "负责做好本市历史街区、历史建筑保护、利用和管理的相关工作"⟩
theorem rule_7677cf8e5ebb_4 (x : Record) :
    assess check_7677cf8e5ebb_4 x = .missing ↔
      x.inScope check_7677cf8e5ebb_4.office check_7677cf8e5ebb_4.matter = .yes ∧
      allocation check_7677cf8e5ebb_4 x = .yes ∧ x.performed check_7677cf8e5ebb_4.office check_7677cf8e5ebb_4.matter = .no :=
  missing_iff _ _
example : tests check_7677cf8e5ebb_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第四条（节选）　县（市）城乡规划行政主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_50564963874a_4 : Rule := ⟨.direct, "县（市）城乡规划行政主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_50564963874a_4 (x : Record) :
    assess check_50564963874a_4 x = .missing ↔
      x.inScope check_50564963874a_4.office check_50564963874a_4.matter = .yes ∧
      allocation check_50564963874a_4 x = .yes ∧ x.performed check_50564963874a_4.office check_50564963874a_4.matter = .no :=
  missing_iff _ _
example : tests check_50564963874a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第四条（节选）　发展改革、财政、生态环境、卫生健康、水务、自然资源、公安、应急管理、市场监督管理和城市管理等行政主管部门按照各自职责，做好城市供水用水相关工作。
职责分工事项
-/
def check_1245f874bc44_4 : Rule := ⟨.allocated, "发展改革、财政、生态环境、卫生健康、水务、自然资源、公安、应急管理、市场监督管理和城市管理等行政主管部门", "做好城市供水用水相关工作"⟩
theorem rule_1245f874bc44_4 (x : Record) :
    assess check_1245f874bc44_4 x = .missing ↔
      x.inScope check_1245f874bc44_4.office check_1245f874bc44_4.matter = .yes ∧
      allocation check_1245f874bc44_4 x = .yes ∧ x.performed check_1245f874bc44_4.office check_1245f874bc44_4.matter = .no :=
  missing_iff _ _
example : tests check_1245f874bc44_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第四条（节选）　市供热行政主管部门负责本市的供热管理工作。
直接负责事项
-/
def check_8f69590cdc44_4 : Rule := ⟨.direct, "市供热行政主管部门", "本市的供热管理工作"⟩
theorem rule_8f69590cdc44_4 (x : Record) :
    assess check_8f69590cdc44_4 x = .missing ↔
      x.inScope check_8f69590cdc44_4.office check_8f69590cdc44_4.matter = .yes ∧
      allocation check_8f69590cdc44_4 x = .yes ∧ x.performed check_8f69590cdc44_4.office check_8f69590cdc44_4.matter = .no :=
  missing_iff _ _
example : tests check_8f69590cdc44_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第四条（节选）　市城市绿化行政主管部门负责全市城市绿化工作。
直接负责事项
-/
def check_cfa8b89b2fd6_4 : Rule := ⟨.direct, "市城市绿化行政主管部门", "全市城市绿化工作"⟩
theorem rule_cfa8b89b2fd6_4 (x : Record) :
    assess check_cfa8b89b2fd6_4 x = .missing ↔
      x.inScope check_cfa8b89b2fd6_4.office check_cfa8b89b2fd6_4.matter = .yes ∧
      allocation check_cfa8b89b2fd6_4 x = .yes ∧ x.performed check_cfa8b89b2fd6_4.office check_cfa8b89b2fd6_4.matter = .no :=
  missing_iff _ _
example : tests check_cfa8b89b2fd6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第四条（节选）　规划、国土资源、水务、信息产业、公安交通、城市管理、工商管理、环境保护、消防、电力等部门应当按照各自的职责，配合市建设行政主管部门共同做好城市道路管理工作。
职责分工事项
-/
def check_a8236ae3b22d_4 : Rule := ⟨.allocated, "规划、国土资源、水务、信息产业、公安交通、城市管理、工商管理、环境保护、消防、电力等部门", "配合市建设行政主管部门共同做好城市道路管理工作"⟩
theorem rule_a8236ae3b22d_4 (x : Record) :
    assess check_a8236ae3b22d_4 x = .missing ↔
      x.inScope check_a8236ae3b22d_4.office check_a8236ae3b22d_4.matter = .yes ∧
      allocation check_a8236ae3b22d_4 x = .yes ∧ x.performed check_a8236ae3b22d_4.office check_a8236ae3b22d_4.matter = .no :=
  missing_iff _ _
example : tests check_a8236ae3b22d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第五条（节选）　市城镇排水与污水处理行政主管部门负责全市城镇排水与污水处理的监督管理工作。
直接负责事项
-/
def check_e7ff7a4e0033_5 : Rule := ⟨.direct, "市城镇排水与污水处理行政主管部门", "全市城镇排水与污水处理的监督管理工作"⟩
theorem rule_e7ff7a4e0033_5 (x : Record) :
    assess check_e7ff7a4e0033_5 x = .missing ↔
      x.inScope check_e7ff7a4e0033_5.office check_e7ff7a4e0033_5.matter = .yes ∧
      allocation check_e7ff7a4e0033_5 x = .yes ∧ x.performed check_e7ff7a4e0033_5.office check_e7ff7a4e0033_5.matter = .no :=
  missing_iff _ _
example : tests check_e7ff7a4e0033_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第三条（节选）　各县（市）、梅里斯达斡尔族区、富拉尔基区、昂昂溪区和碾子山区燃气行政主管部门负责所在地的燃气管理工作。
直接负责事项
-/
def check_4cbf957d3e1e_3 : Rule := ⟨.direct, "各县（市）、梅里斯达斡尔族区、富拉尔基区、昂昂溪区和碾子山区燃气行政主管部门", "所在地的燃气管理工作"⟩
theorem rule_4cbf957d3e1e_3 (x : Record) :
    assess check_4cbf957d3e1e_3 x = .missing ↔
      x.inScope check_4cbf957d3e1e_3.office check_4cbf957d3e1e_3.matter = .yes ∧
      allocation check_4cbf957d3e1e_3 x = .yes ∧ x.performed check_4cbf957d3e1e_3.office check_4cbf957d3e1e_3.matter = .no :=
  missing_iff _ _
example : tests check_4cbf957d3e1e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第五条（节选）　市市容环境卫生行政主管部门负责全市市容和环境卫生管理、监督工作。
直接负责事项
-/
def check_6677b34f8a8a_5 : Rule := ⟨.direct, "市市容环境卫生行政主管部门", "全市市容和环境卫生管理、监督工作"⟩
theorem rule_6677b34f8a8a_5 (x : Record) :
    assess check_6677b34f8a8a_5 x = .missing ↔
      x.inScope check_6677b34f8a8a_5.office check_6677b34f8a8a_5.matter = .yes ∧
      allocation check_6677b34f8a8a_5 x = .yes ∧ x.performed check_6677b34f8a8a_5.office check_6677b34f8a8a_5.matter = .no :=
  missing_iff _ _
example : tests check_6677b34f8a8a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第五条（节选）　市、县（市）区人民政府残疾人工作委员会负责组织、协调、指导、督促有关部门做好残疾人保障工作。
直接负责事项
-/
def check_c2108b97db0c_5 : Rule := ⟨.direct, "市、县（市）区人民政府残疾人工作委员会", "组织、协调、指导、督促有关部门做好残疾人保障工作"⟩
theorem rule_c2108b97db0c_5 (x : Record) :
    assess check_c2108b97db0c_5 x = .missing ↔
      x.inScope check_c2108b97db0c_5.office check_c2108b97db0c_5.matter = .yes ∧
      allocation check_c2108b97db0c_5 x = .yes ∧ x.performed check_c2108b97db0c_5.office check_c2108b97db0c_5.matter = .no :=
  missing_iff _ _
example : tests check_c2108b97db0c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第三条（节选）　县（市）、区民政部门负责所在行政区域内的殡葬管理工作。
直接负责事项
-/
def check_4c6156388635_3 : Rule := ⟨.direct, "县（市）、区民政部门", "所在行政区域内的殡葬管理工作"⟩
theorem rule_4c6156388635_3 (x : Record) :
    assess check_4c6156388635_3 x = .missing ↔
      x.inScope check_4c6156388635_3.office check_4c6156388635_3.matter = .yes ∧
      allocation check_4c6156388635_3 x = .yes ∧ x.performed check_4c6156388635_3.office check_4c6156388635_3.matter = .no :=
  missing_iff _ _
example : tests check_4c6156388635_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
