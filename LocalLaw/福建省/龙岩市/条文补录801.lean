import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第五条（节选）　市、县（市、区）教育、自然资源、住房和城乡建设等主管部门按照各自职责，共同做好中小学校和幼儿园的规划编制、用地供给、建设管理等工作。
职责分工事项
-/
def check_7629b2acbbe3_5 : Rule := ⟨.allocated, "市、县（市、区）教育、自然资源、住房和城乡建设等主管部门", "共同做好中小学校和幼儿园的规划编制、用地供给、建设管理等工作"⟩
theorem rule_7629b2acbbe3_5 (x : Record) :
    assess check_7629b2acbbe3_5 x = .missing ↔
      x.inScope check_7629b2acbbe3_5.office check_7629b2acbbe3_5.matter = .yes ∧
      allocation check_7629b2acbbe3_5 x = .yes ∧ x.performed check_7629b2acbbe3_5.office check_7629b2acbbe3_5.matter = .no :=
  missing_iff _ _
example : tests check_7629b2acbbe3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第六条（节选）　市、县两级农业农村主管部门负责本行政区域内农村人居环境治理工作的统筹协调、宏观指导和监督检查工作。
直接负责事项
-/
def check_3599a8bb4526_6 : Rule := ⟨.direct, "市、县两级农业农村主管部门", "本行政区域内农村人居环境治理工作的统筹协调、宏观指导和监督检查工作"⟩
theorem rule_3599a8bb4526_6 (x : Record) :
    assess check_3599a8bb4526_6 x = .missing ↔
      x.inScope check_3599a8bb4526_6.office check_3599a8bb4526_6.matter = .yes ∧
      allocation check_3599a8bb4526_6 x = .yes ∧ x.performed check_3599a8bb4526_6.office check_3599a8bb4526_6.matter = .no :=
  missing_iff _ _
example : tests check_3599a8bb4526_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第五条（节选）　住房和城乡建设部门负责城市绿化的建设管理工作。
直接负责事项
-/
def check_27b322dc3cb1_5 : Rule := ⟨.direct, "住房和城乡建设部门", "城市绿化的建设管理工作"⟩
theorem rule_27b322dc3cb1_5 (x : Record) :
    assess check_27b322dc3cb1_5 x = .missing ↔
      x.inScope check_27b322dc3cb1_5.office check_27b322dc3cb1_5.matter = .yes ∧
      allocation check_27b322dc3cb1_5 x = .yes ∧ x.performed check_27b322dc3cb1_5.office check_27b322dc3cb1_5.matter = .no :=
  missing_iff _ _
example : tests check_27b322dc3cb1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第三十一条（节选）　城市绿化主管部门负责城市规划区内古树名木的管理、监督检查和技术指导工作。
直接负责事项
-/
def check_27b322dc3cb1_31 : Rule := ⟨.direct, "城市绿化主管部门", "城市规划区内古树名木的管理、监督检查和技术指导工作"⟩
theorem rule_27b322dc3cb1_31 (x : Record) :
    assess check_27b322dc3cb1_31 x = .missing ↔
      x.inScope check_27b322dc3cb1_31.office check_27b322dc3cb1_31.matter = .yes ∧
      allocation check_27b322dc3cb1_31 x = .yes ∧ x.performed check_27b322dc3cb1_31.office check_27b322dc3cb1_31.matter = .no :=
  missing_iff _ _
example : tests check_27b322dc3cb1_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第五条（节选）　漳平市其他有关行政主管部门应当在各自职责范围内做好遗址保护的相关工作。
职责分工事项
-/
def check_dc40a8f26159_5 : Rule := ⟨.allocated, "漳平市其他有关行政主管部门", "做好遗址保护的相关工作"⟩
theorem rule_dc40a8f26159_5 (x : Record) :
    assess check_dc40a8f26159_5 x = .missing ↔
      x.inScope check_dc40a8f26159_5.office check_dc40a8f26159_5.matter = .yes ∧
      allocation check_dc40a8f26159_5 x = .yes ∧ x.performed check_dc40a8f26159_5.office check_dc40a8f26159_5.matter = .no :=
  missing_iff _ _
example : tests check_dc40a8f26159_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第四条（节选）　林业主管部门负责林长制组织实施的具体工作。
直接负责事项
-/
def check_76674ea6bbe2_4 : Rule := ⟨.direct, "林业主管部门", "林长制组织实施的具体工作"⟩
theorem rule_76674ea6bbe2_4 (x : Record) :
    assess check_76674ea6bbe2_4 x = .missing ↔
      x.inScope check_76674ea6bbe2_4.office check_76674ea6bbe2_4.matter = .yes ∧
      allocation check_76674ea6bbe2_4 x = .yes ∧ x.performed check_76674ea6bbe2_4.office check_76674ea6bbe2_4.matter = .no :=
  missing_iff _ _
example : tests check_76674ea6bbe2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第六条（节选）　市、县（市、区）人民政府交通运输主管部门负责对公路和水路运输以及工程施工、公路保洁和绿化养护作业、港口码头贮存物料和作业、公路和港口码头建（构）筑物拆除等扬尘污染防治实施监督管理。
直接负责事项
-/
def check_87d2ab12bcb9_6 : Rule := ⟨.direct, "市、县（市、区）人民政府交通运输主管部门", "对公路和水路运输以及工程施工、公路保洁和绿化养护作业、港口码头贮存物料和作业、公路和港口码头建（构）筑物拆除等扬尘污染防治实施监督管理"⟩
theorem rule_87d2ab12bcb9_6 (x : Record) :
    assess check_87d2ab12bcb9_6 x = .missing ↔
      x.inScope check_87d2ab12bcb9_6.office check_87d2ab12bcb9_6.matter = .yes ∧
      allocation check_87d2ab12bcb9_6 x = .yes ∧ x.performed check_87d2ab12bcb9_6.office check_87d2ab12bcb9_6.matter = .no :=
  missing_iff _ _
example : tests check_87d2ab12bcb9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第六条（节选）　水文机构负责管辖范围洪水的监测、预报和预警发布工作。
直接负责事项
-/
def check_26d719a891ec_6 : Rule := ⟨.direct, "水文机构", "管辖范围洪水的监测、预报和预警发布工作"⟩
theorem rule_26d719a891ec_6 (x : Record) :
    assess check_26d719a891ec_6 x = .missing ↔
      x.inScope check_26d719a891ec_6.office check_26d719a891ec_6.matter = .yes ∧
      allocation check_26d719a891ec_6 x = .yes ∧ x.performed check_26d719a891ec_6.office check_26d719a891ec_6.matter = .no :=
  missing_iff _ _
example : tests check_26d719a891ec_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第五条（节选）　市、县（区）水行政主管部门负责汀江流域水资源开发利用、河道整治、河道采砂、水利工程建设、水量调度、水土保持等监督管理工作。
直接负责事项
-/
def check_e2176cbef33e_5 : Rule := ⟨.direct, "市、县（区）水行政主管部门", "汀江流域水资源开发利用、河道整治、河道采砂、水利工程建设、水量调度、水土保持等监督管理工作"⟩
theorem rule_e2176cbef33e_5 (x : Record) :
    assess check_e2176cbef33e_5 x = .missing ↔
      x.inScope check_e2176cbef33e_5.office check_e2176cbef33e_5.matter = .yes ∧
      allocation check_e2176cbef33e_5 x = .yes ∧ x.performed check_e2176cbef33e_5.office check_e2176cbef33e_5.matter = .no :=
  missing_iff _ _
example : tests check_e2176cbef33e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第六条（节选）　发展改革、财政、自然资源、水行政、交通运输、生态环境、文化和旅游、应急管理、气象、水文等主管部门按照各自职责，做好海绵城市建设管理相关工作。
职责分工事项
-/
def check_3b8c7ecd69cf_6 : Rule := ⟨.allocated, "发展改革、财政、自然资源、水行政、交通运输、生态环境、文化和旅游、应急管理、气象、水文等主管部门", "做好海绵城市建设管理相关工作"⟩
theorem rule_3b8c7ecd69cf_6 (x : Record) :
    assess check_3b8c7ecd69cf_6 x = .missing ↔
      x.inScope check_3b8c7ecd69cf_6.office check_3b8c7ecd69cf_6.matter = .yes ∧
      allocation check_3b8c7ecd69cf_6 x = .yes ∧ x.performed check_3b8c7ecd69cf_6.office check_3b8c7ecd69cf_6.matter = .no :=
  missing_iff _ _
example : tests check_3b8c7ecd69cf_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文节选
第五条（节选）　城市管理主管部门负责依法查处销售燃放烟花爆竹过程中违法占道、影响环境卫生、破坏城市园林绿地的行为。
直接负责事项
-/
def check_8d50c6508339_5 : Rule := ⟨.direct, "城市管理主管部门", "依法查处销售燃放烟花爆竹过程中违法占道、影响环境卫生、破坏城市园林绿地的行为"⟩
theorem rule_8d50c6508339_5 (x : Record) :
    assess check_8d50c6508339_5 x = .missing ↔
      x.inScope check_8d50c6508339_5.office check_8d50c6508339_5.matter = .yes ∧
      allocation check_8d50c6508339_5 x = .yes ∧ x.performed check_8d50c6508339_5.office check_8d50c6508339_5.matter = .no :=
  missing_iff _ _
example : tests check_8d50c6508339_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第五条（节选）　市、县（市、区）人民政府公安机关交通管理部门负责电动自行车登记、通行等道路交通安全管理。
直接负责事项
-/
def check_0d4b833aeb67_5 : Rule := ⟨.direct, "市、县（市、区）人民政府公安机关交通管理部门", "电动自行车登记、通行等道路交通安全管理"⟩
theorem rule_0d4b833aeb67_5 (x : Record) :
    assess check_0d4b833aeb67_5 x = .missing ↔
      x.inScope check_0d4b833aeb67_5.office check_0d4b833aeb67_5.matter = .yes ∧
      allocation check_0d4b833aeb67_5 x = .yes ∧ x.performed check_0d4b833aeb67_5.office check_0d4b833aeb67_5.matter = .no :=
  missing_iff _ _
example : tests check_0d4b833aeb67_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第五条（节选）　市、县两级文化（文物）主管部门负责本行政区域内红色文化遗存保护工作的指导、监督和组织实施。
直接负责事项
-/
def check_099bab24fe28_5 : Rule := ⟨.direct, "市、县两级文化（文物）主管部门", "本行政区域内红色文化遗存保护工作的指导、监督和组织实施"⟩
theorem rule_099bab24fe28_5 (x : Record) :
    assess check_099bab24fe28_5 x = .missing ↔
      x.inScope check_099bab24fe28_5.office check_099bab24fe28_5.matter = .yes ∧
      allocation check_099bab24fe28_5 x = .yes ∧ x.performed check_099bab24fe28_5.office check_099bab24fe28_5.matter = .no :=
  missing_iff _ _
example : tests check_099bab24fe28_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第五条（节选）　县人民政府自然资源主管部门负责组织编制长汀历史文化名城保护与利用相关国土空间规划并监督实施。
直接负责事项
-/
def check_2a2e8e301f15_5 : Rule := ⟨.direct, "县人民政府自然资源主管部门", "组织编制长汀历史文化名城保护与利用相关国土空间规划并监督实施"⟩
theorem rule_2a2e8e301f15_5 (x : Record) :
    assess check_2a2e8e301f15_5 x = .missing ↔
      x.inScope check_2a2e8e301f15_5.office check_2a2e8e301f15_5.matter = .yes ∧
      allocation check_2a2e8e301f15_5 x = .yes ∧ x.performed check_2a2e8e301f15_5.office check_2a2e8e301f15_5.matter = .no :=
  missing_iff _ _
example : tests check_2a2e8e301f15_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第五条（节选）　市人民政府负责统一领导、组织、协调长汀水土流失区的生态文明建设工作。
直接负责事项
-/
def check_02ca895d971c_5 : Rule := ⟨.direct, "市人民政府", "统一领导、组织、协调长汀水土流失区的生态文明建设工作"⟩
theorem rule_02ca895d971c_5 (x : Record) :
    assess check_02ca895d971c_5 x = .missing ↔
      x.inScope check_02ca895d971c_5.office check_02ca895d971c_5.matter = .yes ∧
      allocation check_02ca895d971c_5 x = .yes ∧ x.performed check_02ca895d971c_5.office check_02ca895d971c_5.matter = .no :=
  missing_iff _ _
example : tests check_02ca895d971c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
