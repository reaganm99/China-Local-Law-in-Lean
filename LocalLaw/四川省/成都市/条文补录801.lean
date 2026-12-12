import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第四条（节选）　发展改革、交通运输、住建、规划和自然资源、生态环境、城市管理、农业农村、文广旅、财政、公园城市等主管部门按照各自职责，做好河道管理的相关工作。
职责分工事项
-/
def check_69225fb6b000_4 : Rule := ⟨.allocated, "发展改革、交通运输、住建、规划和自然资源、生态环境、城市管理、农业农村、文广旅、财政、公园城市等主管部门", "做好河道管理的相关工作"⟩
theorem rule_69225fb6b000_4 (x : Record) :
    assess check_69225fb6b000_4 x = .missing ↔
      x.inScope check_69225fb6b000_4.office check_69225fb6b000_4.matter = .yes ∧
      allocation check_69225fb6b000_4 x = .yes ∧ x.performed check_69225fb6b000_4.office check_69225fb6b000_4.matter = .no :=
  missing_iff _ _
example : tests check_69225fb6b000_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市《中华人民共和国献血法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
原文节选
第四条（节选）　市和区（市）县人民政府负责本行政区域内无偿献血组织领导工作。
直接负责事项
-/
def check_a6da7749e7e3_4 : Rule := ⟨.direct, "市和区（市）县人民政府", "本行政区域内无偿献血组织领导工作"⟩
theorem rule_a6da7749e7e3_4 (x : Record) :
    assess check_a6da7749e7e3_4 x = .missing ↔
      x.inScope check_a6da7749e7e3_4.office check_a6da7749e7e3_4.matter = .yes ∧
      allocation check_a6da7749e7e3_4 x = .yes ∧ x.performed check_a6da7749e7e3_4.office check_a6da7749e7e3_4.matter = .no :=
  missing_iff _ _
example : tests check_a6da7749e7e3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第五条（节选）　市发展和改革、规划和自然资源、城市管理、交通运输、文广旅、体育等部门在各自职责范围内负责三岔湖区域水环境保护相关工作的指导监督。
职责分工事项
-/
def check_fd93cda3a578_5 : Rule := ⟨.allocated, "市发展和改革、规划和自然资源、城市管理、交通运输、文广旅、体育等部门", "负责三岔湖区域水环境保护相关工作的指导监督"⟩
theorem rule_fd93cda3a578_5 (x : Record) :
    assess check_fd93cda3a578_5 x = .missing ↔
      x.inScope check_fd93cda3a578_5.office check_fd93cda3a578_5.matter = .yes ∧
      allocation check_fd93cda3a578_5 x = .yes ∧ x.performed check_fd93cda3a578_5.office check_fd93cda3a578_5.matter = .no :=
  missing_iff _ _
example : tests check_fd93cda3a578_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第四条（节选）　市市场监管部门负责统筹协调和组织实施本市行政区域内的专利保护和促进工作；
直接负责事项
-/
def check_44591fc634ca_4 : Rule := ⟨.direct, "市市场监管部门", "统筹协调和组织实施本市行政区域内的专利保护和促进工作"⟩
theorem rule_44591fc634ca_4 (x : Record) :
    assess check_44591fc634ca_4 x = .missing ↔
      x.inScope check_44591fc634ca_4.office check_44591fc634ca_4.matter = .yes ∧
      allocation check_44591fc634ca_4 x = .yes ∧ x.performed check_44591fc634ca_4.office check_44591fc634ca_4.matter = .no :=
  missing_iff _ _
example : tests check_44591fc634ca_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第五条（节选）　市产品质量监督部门负责本行政区域内的产品质量监督工作。
直接负责事项
-/
def check_6c9af649edd1_5 : Rule := ⟨.direct, "市产品质量监督部门", "本行政区域内的产品质量监督工作"⟩
theorem rule_6c9af649edd1_5 (x : Record) :
    assess check_6c9af649edd1_5 x = .missing ↔
      x.inScope check_6c9af649edd1_5.office check_6c9af649edd1_5.matter = .yes ∧
      allocation check_6c9af649edd1_5 x = .yes ∧ x.performed check_6c9af649edd1_5.office check_6c9af649edd1_5.matter = .no :=
  missing_iff _ _
example : tests check_6c9af649edd1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第六条（节选）　市和区（市）县会展业主管部门负责本辖区内会展业的促进发展、服务保障和监督管理等工作。
直接负责事项
-/
def check_4043a63a668d_6 : Rule := ⟨.direct, "市和区（市）县会展业主管部门", "本辖区内会展业的促进发展、服务保障和监督管理等工作"⟩
theorem rule_4043a63a668d_6 (x : Record) :
    assess check_4043a63a668d_6 x = .missing ↔
      x.inScope check_4043a63a668d_6.office check_4043a63a668d_6.matter = .yes ∧
      allocation check_4043a63a668d_6 x = .yes ∧ x.performed check_4043a63a668d_6.office check_4043a63a668d_6.matter = .no :=
  missing_iff _ _
example : tests check_4043a63a668d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第五条（节选）　县（市、区）人民政府住建主管部门负责本辖区内住房租赁活动的监督管理工作。
直接负责事项
-/
def check_5fd4f1b8ea7f_5 : Rule := ⟨.direct, "县（市、区）人民政府住建主管部门", "本辖区内住房租赁活动的监督管理工作"⟩
theorem rule_5fd4f1b8ea7f_5 (x : Record) :
    assess check_5fd4f1b8ea7f_5 x = .missing ↔
      x.inScope check_5fd4f1b8ea7f_5.office check_5fd4f1b8ea7f_5.matter = .yes ∧
      allocation check_5fd4f1b8ea7f_5 x = .yes ∧ x.performed check_5fd4f1b8ea7f_5.office check_5fd4f1b8ea7f_5.matter = .no :=
  missing_iff _ _
example : tests check_5fd4f1b8ea7f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第四条（节选）　市和县（市、区）卫生健康主管部门负责将运动健身纳入健康教育、疾病预防、健康管理等工作。
直接负责事项
-/
def check_96e70077625b_4 : Rule := ⟨.direct, "市和县（市、区）卫生健康主管部门", "将运动健身纳入健康教育、疾病预防、健康管理等工作"⟩
theorem rule_96e70077625b_4 (x : Record) :
    assess check_96e70077625b_4 x = .missing ↔
      x.inScope check_96e70077625b_4.office check_96e70077625b_4.matter = .yes ∧
      allocation check_96e70077625b_4 x = .yes ∧ x.performed check_96e70077625b_4.office check_96e70077625b_4.matter = .no :=
  missing_iff _ _
example : tests check_96e70077625b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第三十一条（节选）　市体育主管部门负责组织参加以城市为参赛单位的全国综合性运动会和四川省运动会。
直接负责事项
-/
def check_96e70077625b_31 : Rule := ⟨.direct, "市体育主管部门", "组织参加以城市为参赛单位的全国综合性运动会和四川省运动会"⟩
theorem rule_96e70077625b_31 (x : Record) :
    assess check_96e70077625b_31 x = .missing ↔
      x.inScope check_96e70077625b_31.office check_96e70077625b_31.matter = .yes ∧
      allocation check_96e70077625b_31 x = .yes ∧ x.performed check_96e70077625b_31.office check_96e70077625b_31.matter = .no :=
  missing_iff _ _
example : tests check_96e70077625b_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第五十一条（节选）　市和县（市、区）体育、教育、住建、文广旅、卫生健康、市场监管、消防等部门应当按照各自职责依法对公共体育场馆、经营性体育场所的消防安全、建（构）筑物结构以及体育设备、器材等进行监督管理。
职责分工事项
-/
def check_96e70077625b_51 : Rule := ⟨.allocated, "市和县（市、区）体育、教育、住建、文广旅、卫生健康、市场监管、消防等部门", "依法对公共体育场馆、经营性体育场所的消防安全、建（构）筑物结构以及体育设备、器材等进行监督管理"⟩
theorem rule_96e70077625b_51 (x : Record) :
    assess check_96e70077625b_51 x = .missing ↔
      x.inScope check_96e70077625b_51.office check_96e70077625b_51.matter = .yes ∧
      allocation check_96e70077625b_51 x = .yes ∧ x.performed check_96e70077625b_51.office check_96e70077625b_51.matter = .no :=
  missing_iff _ _
example : tests check_96e70077625b_51 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第五条（节选）　市和县（市、区）生态环境主管部门负责饮用水水源保护和水源水质监测工作。
直接负责事项
-/
def check_2b41c3236617_5 : Rule := ⟨.direct, "市和县（市、区）生态环境主管部门", "饮用水水源保护和水源水质监测工作"⟩
theorem rule_2b41c3236617_5 (x : Record) :
    assess check_2b41c3236617_5 x = .missing ↔
      x.inScope check_2b41c3236617_5.office check_2b41c3236617_5.matter = .yes ∧
      allocation check_2b41c3236617_5 x = .yes ∧ x.performed check_2b41c3236617_5.office check_2b41c3236617_5.matter = .no :=
  missing_iff _ _
example : tests check_2b41c3236617_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第五条（节选）　市和县（市、区）人民政府发展改革、商务、财政、人力资源和社会保障等部门应当按照各自职责，做好促进律师业高质量发展工作。
职责分工事项
-/
def check_ec88b77a0d40_5 : Rule := ⟨.allocated, "市和县（市、区）人民政府发展改革、商务、财政、人力资源和社会保障等部门", "做好促进律师业高质量发展工作"⟩
theorem rule_ec88b77a0d40_5 (x : Record) :
    assess check_ec88b77a0d40_5 x = .missing ↔
      x.inScope check_ec88b77a0d40_5.office check_ec88b77a0d40_5.matter = .yes ∧
      allocation check_ec88b77a0d40_5 x = .yes ∧ x.performed check_ec88b77a0d40_5.office check_ec88b77a0d40_5.matter = .no :=
  missing_iff _ _
example : tests check_ec88b77a0d40_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第五条（节选）　市和县（市、区）人民政府旅游主管部门负责本辖区内旅游业融合发展工作的统筹协调、行业指导、宣传推广、公共服务和监督管理等工作。
直接负责事项
-/
def check_81eb5e09953f_5 : Rule := ⟨.direct, "市和县（市、区）人民政府旅游主管部门", "本辖区内旅游业融合发展工作的统筹协调、行业指导、宣传推广、公共服务和监督管理等工作"⟩
theorem rule_81eb5e09953f_5 (x : Record) :
    assess check_81eb5e09953f_5 x = .missing ↔
      x.inScope check_81eb5e09953f_5.office check_81eb5e09953f_5.matter = .yes ∧
      allocation check_81eb5e09953f_5 x = .yes ∧ x.performed check_81eb5e09953f_5.office check_81eb5e09953f_5.matter = .no :=
  missing_iff _ _
example : tests check_81eb5e09953f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第五条（节选）　有关行政管理部门按照各自职责，负责公园的有关工作。
职责分工事项
-/
def check_150ddaea0c1c_5 : Rule := ⟨.allocated, "有关行政管理部门", "负责公园的有关工作"⟩
theorem rule_150ddaea0c1c_5 (x : Record) :
    assess check_150ddaea0c1c_5 x = .missing ↔
      x.inScope check_150ddaea0c1c_5.office check_150ddaea0c1c_5.matter = .yes ∧
      allocation check_150ddaea0c1c_5 x = .yes ∧ x.performed check_150ddaea0c1c_5.office check_150ddaea0c1c_5.matter = .no :=
  missing_iff _ _
example : tests check_150ddaea0c1c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第七条（节选）　市和区（市）县民政部门负责养老服务行业规范、业务指导和监督管理工作。
直接负责事项
-/
def check_f429f881d0e9_7 : Rule := ⟨.direct, "市和区（市）县民政部门", "养老服务行业规范、业务指导和监督管理工作"⟩
theorem rule_f429f881d0e9_7 (x : Record) :
    assess check_f429f881d0e9_7 x = .missing ↔
      x.inScope check_f429f881d0e9_7.office check_f429f881d0e9_7.matter = .yes ∧
      allocation check_f429f881d0e9_7 x = .yes ∧ x.performed check_f429f881d0e9_7.office check_f429f881d0e9_7.matter = .no :=
  missing_iff _ _
example : tests check_f429f881d0e9_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第五条（节选）　区（市）县房产主管部门负责本辖区历史建筑保护的日常监督管理工作。
直接负责事项
-/
def check_25e98c4a04dc_5 : Rule := ⟨.direct, "区（市）县房产主管部门", "本辖区历史建筑保护的日常监督管理工作"⟩
theorem rule_25e98c4a04dc_5 (x : Record) :
    assess check_25e98c4a04dc_5 x = .missing ↔
      x.inScope check_25e98c4a04dc_5.office check_25e98c4a04dc_5.matter = .yes ∧
      allocation check_25e98c4a04dc_5 x = .yes ∧ x.performed check_25e98c4a04dc_5.office check_25e98c4a04dc_5.matter = .no :=
  missing_iff _ _
example : tests check_25e98c4a04dc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第五条（节选）　文物、应急等部门及消防救援机构应当在各自职责范围内做好历史文化名镇、名村和传统村落保护工作。
职责分工事项
-/
def check_9df9ff1376d5_5 : Rule := ⟨.allocated, "文物、应急等部门及消防救援机构", "做好历史文化名镇、名村和传统村落保护工作"⟩
theorem rule_9df9ff1376d5_5 (x : Record) :
    assess check_9df9ff1376d5_5 x = .missing ↔
      x.inScope check_9df9ff1376d5_5.office check_9df9ff1376d5_5.matter = .yes ∧
      allocation check_9df9ff1376d5_5 x = .yes ∧ x.performed check_9df9ff1376d5_5.office check_9df9ff1376d5_5.matter = .no :=
  missing_iff _ _
example : tests check_9df9ff1376d5_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第五条（节选）　市园林绿化主管部门负责全市园林绿化监督管理工作；
直接负责事项
-/
def check_09c8087cfe6e_5 : Rule := ⟨.direct, "市园林绿化主管部门", "全市园林绿化监督管理工作"⟩
theorem rule_09c8087cfe6e_5 (x : Record) :
    assess check_09c8087cfe6e_5 x = .missing ↔
      x.inScope check_09c8087cfe6e_5.office check_09c8087cfe6e_5.matter = .yes ∧
      allocation check_09c8087cfe6e_5 x = .yes ∧ x.performed check_09c8087cfe6e_5.office check_09c8087cfe6e_5.matter = .no :=
  missing_iff _ _
example : tests check_09c8087cfe6e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第五条（节选）　公安机关负责地名标志的设置和维护管理工作。
直接负责事项
-/
def check_9d4a7a2729ee_5 : Rule := ⟨.direct, "公安机关", "地名标志的设置和维护管理工作"⟩
theorem rule_9d4a7a2729ee_5 (x : Record) :
    assess check_9d4a7a2729ee_5 x = .missing ↔
      x.inScope check_9d4a7a2729ee_5.office check_9d4a7a2729ee_5.matter = .yes ∧
      allocation check_9d4a7a2729ee_5 x = .yes ∧ x.performed check_9d4a7a2729ee_5.office check_9d4a7a2729ee_5.matter = .no :=
  missing_iff _ _
example : tests check_9d4a7a2729ee_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第五条（节选）　市人民政府负责全市城乡规划工作。
直接负责事项
-/
def check_e8fa2328d344_5 : Rule := ⟨.direct, "市人民政府", "全市城乡规划工作"⟩
theorem rule_e8fa2328d344_5 (x : Record) :
    assess check_e8fa2328d344_5 x = .missing ↔
      x.inScope check_e8fa2328d344_5.office check_e8fa2328d344_5.matter = .yes ∧
      allocation check_e8fa2328d344_5 x = .yes ∧ x.performed check_e8fa2328d344_5.office check_e8fa2328d344_5.matter = .no :=
  missing_iff _ _
example : tests check_e8fa2328d344_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第十八条（节选）　相关区（市）县人民政府负责乡村规划师的统筹管理。
直接负责事项
-/
def check_e8fa2328d344_18 : Rule := ⟨.direct, "相关区（市）县人民政府", "乡村规划师的统筹管理"⟩
theorem rule_e8fa2328d344_18 (x : Record) :
    assess check_e8fa2328d344_18 x = .missing ↔
      x.inScope check_e8fa2328d344_18.office check_e8fa2328d344_18.matter = .yes ∧
      allocation check_e8fa2328d344_18 x = .yes ∧ x.performed check_e8fa2328d344_18.office check_e8fa2328d344_18.matter = .no :=
  missing_iff _ _
example : tests check_e8fa2328d344_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第六十五条（节选）　市城乡规划主管部门负责对全市城乡规划的制定、实施情况进行监督管理。
直接负责事项
-/
def check_e8fa2328d344_65 : Rule := ⟨.direct, "市城乡规划主管部门", "对全市城乡规划的制定、实施情况进行监督管理"⟩
theorem rule_e8fa2328d344_65 (x : Record) :
    assess check_e8fa2328d344_65 x = .missing ↔
      x.inScope check_e8fa2328d344_65.office check_e8fa2328d344_65.matter = .yes ∧
      allocation check_e8fa2328d344_65 x = .yes ∧ x.performed check_e8fa2328d344_65.office check_e8fa2328d344_65.matter = .no :=
  missing_iff _ _
example : tests check_e8fa2328d344_65 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第六条（节选）　市和区（市）县人民政府有关部门按照各自职责做好城市景观风貌的保护工作。
职责分工事项
-/
def check_9bd4cf5abcf3_6 : Rule := ⟨.allocated, "市和区（市）县人民政府有关部门", "做好城市景观风貌的保护工作"⟩
theorem rule_9bd4cf5abcf3_6 (x : Record) :
    assess check_9bd4cf5abcf3_6 x = .missing ↔
      x.inScope check_9bd4cf5abcf3_6.office check_9bd4cf5abcf3_6.matter = .yes ∧
      allocation check_9bd4cf5abcf3_6 x = .yes ∧ x.performed check_9bd4cf5abcf3_6.office check_9bd4cf5abcf3_6.matter = .no :=
  missing_iff _ _
example : tests check_9bd4cf5abcf3_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第五条（节选）　市住建主管部门负责随新建、改建、扩建城市道路、下穿隧道及随新建房屋建筑同步实施的城市照明设施的建设管理工作。
直接负责事项
-/
def check_3c7f56a488ab_5 : Rule := ⟨.direct, "市住建主管部门", "随新建、改建、扩建城市道路、下穿隧道及随新建房屋建筑同步实施的城市照明设施的建设管理工作"⟩
theorem rule_3c7f56a488ab_5 (x : Record) :
    assess check_3c7f56a488ab_5 x = .missing ↔
      x.inScope check_3c7f56a488ab_5.office check_3c7f56a488ab_5.matter = .yes ∧
      allocation check_3c7f56a488ab_5 x = .yes ∧ x.performed check_3c7f56a488ab_5.office check_3c7f56a488ab_5.matter = .no :=
  missing_iff _ _
example : tests check_3c7f56a488ab_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第六条（节选）　市规划和自然资源主管部门负责城市轨道交通的规划及用地管理；
直接负责事项
-/
def check_41d7b33bcc53_6 : Rule := ⟨.direct, "市规划和自然资源主管部门", "城市轨道交通的规划及用地管理"⟩
theorem rule_41d7b33bcc53_6 (x : Record) :
    assess check_41d7b33bcc53_6 x = .missing ↔
      x.inScope check_41d7b33bcc53_6.office check_41d7b33bcc53_6.matter = .yes ∧
      allocation check_41d7b33bcc53_6 x = .yes ∧ x.performed check_41d7b33bcc53_6.office check_41d7b33bcc53_6.matter = .no :=
  missing_iff _ _
example : tests check_41d7b33bcc53_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第四十七条（节选）　市应急管理主管部门负责组织和指导城市轨道交通应急管理工作；
直接负责事项
-/
def check_41d7b33bcc53_47 : Rule := ⟨.direct, "市应急管理主管部门", "组织和指导城市轨道交通应急管理工作"⟩
theorem rule_41d7b33bcc53_47 (x : Record) :
    assess check_41d7b33bcc53_47 x = .missing ↔
      x.inScope check_41d7b33bcc53_47.office check_41d7b33bcc53_47.matter = .yes ∧
      allocation check_41d7b33bcc53_47 x = .yes ∧ x.performed check_41d7b33bcc53_47.office check_41d7b33bcc53_47.matter = .no :=
  missing_iff _ _
example : tests check_41d7b33bcc53_47 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第五条（节选）　市和区（市）县发展改革、经信、公安、财政、规划和自然资源、生态环境、住建、城市管理、交通运输、公园城市、商务、市场监管等部门按照各自职责做好城镇排水与污水处理相关工作。
职责分工事项
-/
def check_c61c57343173_5 : Rule := ⟨.allocated, "市和区（市）县发展改革、经信、公安、财政、规划和自然资源、生态环境、住建、城市管理、交通运输、公园城市、商务、市场监管等部门", "做好城镇排水与污水处理相关工作"⟩
theorem rule_c61c57343173_5 (x : Record) :
    assess check_c61c57343173_5 x = .missing ↔
      x.inScope check_c61c57343173_5.office check_c61c57343173_5.matter = .yes ∧
      allocation check_c61c57343173_5 x = .yes ∧ x.performed check_c61c57343173_5.office check_c61c57343173_5.matter = .no :=
  missing_iff _ _
example : tests check_c61c57343173_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第十四条（节选）　城市管理综合行政执法部门负责餐饮服务业油烟污染的执法工作。
直接负责事项
-/
def check_e5d34c41c2db_14 : Rule := ⟨.direct, "城市管理综合行政执法部门", "餐饮服务业油烟污染的执法工作"⟩
theorem rule_e5d34c41c2db_14 (x : Record) :
    assess check_e5d34c41c2db_14 x = .missing ↔
      x.inScope check_e5d34c41c2db_14.office check_e5d34c41c2db_14.matter = .yes ∧
      allocation check_e5d34c41c2db_14 x = .yes ∧ x.performed check_e5d34c41c2db_14.office check_e5d34c41c2db_14.matter = .no :=
  missing_iff _ _
example : tests check_e5d34c41c2db_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第十五条（节选）　城市管理综合行政执法部门负责城市建成区、工业集中发展区、农村新型社区以及其他实行城市化管理的区域内生活垃圾恶臭排放的统一监督管理。
直接负责事项
-/
def check_e5d34c41c2db_15 : Rule := ⟨.direct, "城市管理综合行政执法部门", "城市建成区、工业集中发展区、农村新型社区以及其他实行城市化管理的区域内生活垃圾恶臭排放的统一监督管理"⟩
theorem rule_e5d34c41c2db_15 (x : Record) :
    assess check_e5d34c41c2db_15 x = .missing ↔
      x.inScope check_e5d34c41c2db_15.office check_e5d34c41c2db_15.matter = .yes ∧
      allocation check_e5d34c41c2db_15 x = .yes ∧ x.performed check_e5d34c41c2db_15.office check_e5d34c41c2db_15.matter = .no :=
  missing_iff _ _
example : tests check_e5d34c41c2db_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第六条（节选）　发展改革、公安、财政、规划和自然资源、住建、农业农村、交通运输、水务、公园城市等有关部门应当按照各自职责做好大遗址保护相关工作。
职责分工事项
-/
def check_0dc2fec6ae05_6 : Rule := ⟨.allocated, "发展改革、公安、财政、规划和自然资源、住建、农业农村、交通运输、水务、公园城市等有关部门", "做好大遗址保护相关工作"⟩
theorem rule_0dc2fec6ae05_6 (x : Record) :
    assess check_0dc2fec6ae05_6 x = .missing ↔
      x.inScope check_0dc2fec6ae05_6.office check_0dc2fec6ae05_6.matter = .yes ∧
      allocation check_0dc2fec6ae05_6 x = .yes ∧ x.performed check_0dc2fec6ae05_6.office check_0dc2fec6ae05_6.matter = .no :=
  missing_iff _ _
example : tests check_0dc2fec6ae05_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第三条（节选）　市和区（市）县人民政府负责本行玫区域内的妇女权益保障工作。
直接负责事项
-/
def check_02a158a1f9fd_3 : Rule := ⟨.direct, "市和区（市）县人民政府", "本行玫区域内的妇女权益保障工作"⟩
theorem rule_02a158a1f9fd_3 (x : Record) :
    assess check_02a158a1f9fd_3 x = .missing ↔
      x.inScope check_02a158a1f9fd_3.office check_02a158a1f9fd_3.matter = .yes ∧
      allocation check_02a158a1f9fd_3 x = .yes ∧ x.performed check_02a158a1f9fd_3.office check_02a158a1f9fd_3.matter = .no :=
  missing_iff _ _
example : tests check_02a158a1f9fd_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第五条（节选）　教育、公安、民政、司法、人社、农业、卫生、计生等行政管理部门应当在各自的职责范围内做好妇女权益保障工作。
职责分工事项
-/
def check_02a158a1f9fd_5 : Rule := ⟨.allocated, "教育、公安、民政、司法、人社、农业、卫生、计生等行政管理部门", "做好妇女权益保障工作"⟩
theorem rule_02a158a1f9fd_5 (x : Record) :
    assess check_02a158a1f9fd_5 x = .missing ↔
      x.inScope check_02a158a1f9fd_5.office check_02a158a1f9fd_5.matter = .yes ∧
      allocation check_02a158a1f9fd_5 x = .yes ∧ x.performed check_02a158a1f9fd_5.office check_02a158a1f9fd_5.matter = .no :=
  missing_iff _ _
example : tests check_02a158a1f9fd_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第六条（节选）　市城市管理部门负责全市市容和环境卫生监督管理工作；
直接负责事项
-/
def check_20990d653258_6 : Rule := ⟨.direct, "市城市管理部门", "全市市容和环境卫生监督管理工作"⟩
theorem rule_20990d653258_6 (x : Record) :
    assess check_20990d653258_6 x = .missing ↔
      x.inScope check_20990d653258_6.office check_20990d653258_6.matter = .yes ∧
      allocation check_20990d653258_6 x = .yes ∧ x.performed check_20990d653258_6.office check_20990d653258_6.matter = .no :=
  missing_iff _ _
example : tests check_20990d653258_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第五条（节选）　市城市管理部门负责全市城市道路、桥涵、综合管廊、道路照明设施的管理工作；
直接负责事项
-/
def check_9d62371b0773_5 : Rule := ⟨.direct, "市城市管理部门", "全市城市道路、桥涵、综合管廊、道路照明设施的管理工作"⟩
theorem rule_9d62371b0773_5 (x : Record) :
    assess check_9d62371b0773_5 x = .missing ↔
      x.inScope check_9d62371b0773_5.office check_9d62371b0773_5.matter = .yes ∧
      allocation check_9d62371b0773_5 x = .yes ∧ x.performed check_9d62371b0773_5.office check_9d62371b0773_5.matter = .no :=
  missing_iff _ _
example : tests check_9d62371b0773_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第十二条（节选）　水务主管部门负责以水利工程立项的涉水市政工程设施工程移交前的监督管理。
直接负责事项
-/
def check_9d62371b0773_12 : Rule := ⟨.direct, "水务主管部门", "以水利工程立项的涉水市政工程设施工程移交前的监督管理"⟩
theorem rule_9d62371b0773_12 (x : Record) :
    assess check_9d62371b0773_12 x = .missing ↔
      x.inScope check_9d62371b0773_12.office check_9d62371b0773_12.matter = .yes ∧
      allocation check_9d62371b0773_12 x = .yes ∧ x.performed check_9d62371b0773_12.office check_9d62371b0773_12.matter = .no :=
  missing_iff _ _
example : tests check_9d62371b0773_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第六条（节选）　城市管理行政主管部门负责建筑垃圾处置的监督管理工作。
直接负责事项
-/
def check_56daf865b7ca_6 : Rule := ⟨.direct, "城市管理行政主管部门", "建筑垃圾处置的监督管理工作"⟩
theorem rule_56daf865b7ca_6 (x : Record) :
    assess check_56daf865b7ca_6 x = .missing ↔
      x.inScope check_56daf865b7ca_6.office check_56daf865b7ca_6.matter = .yes ∧
      allocation check_56daf865b7ca_6 x = .yes ∧ x.performed check_56daf865b7ca_6.office check_56daf865b7ca_6.matter = .no :=
  missing_iff _ _
example : tests check_56daf865b7ca_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第四条（节选）　市住建主管部门负责本市建设施工现场的监督管理。
直接负责事项
-/
def check_d299359a93b4_4 : Rule := ⟨.direct, "市住建主管部门", "本市建设施工现场的监督管理"⟩
theorem rule_d299359a93b4_4 (x : Record) :
    assess check_d299359a93b4_4 x = .missing ↔
      x.inScope check_d299359a93b4_4.office check_d299359a93b4_4.matter = .yes ∧
      allocation check_d299359a93b4_4 x = .yes ∧ x.performed check_d299359a93b4_4.office check_d299359a93b4_4.matter = .no :=
  missing_iff _ _
example : tests check_d299359a93b4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第五条（节选）　城市管理行政主管部门负责户外广告和招牌设置的监督管理工作；
直接负责事项
-/
def check_1d3a7abe210d_5 : Rule := ⟨.direct, "城市管理行政主管部门", "户外广告和招牌设置的监督管理工作"⟩
theorem rule_1d3a7abe210d_5 (x : Record) :
    assess check_1d3a7abe210d_5 x = .missing ↔
      x.inScope check_1d3a7abe210d_5.office check_1d3a7abe210d_5.matter = .yes ∧
      allocation check_1d3a7abe210d_5 x = .yes ∧ x.performed check_1d3a7abe210d_5.office check_1d3a7abe210d_5.matter = .no :=
  missing_iff _ _
example : tests check_1d3a7abe210d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第十八条（节选）　房屋使用安全管理部门和街道办事处、镇人民政府应当按照各自职责建立辖区内房屋结构安全管理档案。
职责分工事项
-/
def check_fdf4e9e1e583_18 : Rule := ⟨.allocated, "房屋使用安全管理部门和街道办事处、镇人民政府", "建立辖区内房屋结构安全管理档案"⟩
theorem rule_fdf4e9e1e583_18 (x : Record) :
    assess check_fdf4e9e1e583_18 x = .missing ↔
      x.inScope check_fdf4e9e1e583_18.office check_fdf4e9e1e583_18.matter = .yes ∧
      allocation check_fdf4e9e1e583_18 x = .yes ∧ x.performed check_fdf4e9e1e583_18.office check_fdf4e9e1e583_18.matter = .no :=
  missing_iff _ _
example : tests check_fdf4e9e1e583_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
原文节选
第五条（节选）　质监、工商、交通运输等行政管理部门应当按照各自的职责加强对摩托车产品质量、销售、维修等管理。
职责分工事项
-/
def check_e4e65d7c4a9f_5 : Rule := ⟨.allocated, "质监、工商、交通运输等行政管理部门", "加强对摩托车产品质量、销售、维修等管理"⟩
theorem rule_e4e65d7c4a9f_5 (x : Record) :
    assess check_e4e65d7c4a9f_5 x = .missing ↔
      x.inScope check_e4e65d7c4a9f_5.office check_e4e65d7c4a9f_5.matter = .yes ∧
      allocation check_e4e65d7c4a9f_5 x = .yes ∧ x.performed check_e4e65d7c4a9f_5.office check_e4e65d7c4a9f_5.matter = .no :=
  missing_iff _ _
example : tests check_e4e65d7c4a9f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第六条（节选）　发展改革、经信、新经济等部门按照各自职责，做好数据产业发展促进工作。
职责分工事项
-/
def check_d102e837a934_6 : Rule := ⟨.allocated, "发展改革、经信、新经济等部门", "做好数据产业发展促进工作"⟩
theorem rule_d102e837a934_6 (x : Record) :
    assess check_d102e837a934_6 x = .missing ↔
      x.inScope check_d102e837a934_6.office check_d102e837a934_6.matter = .yes ∧
      allocation check_d102e837a934_6 x = .yes ∧ x.performed check_d102e837a934_6.office check_d102e837a934_6.matter = .no :=
  missing_iff _ _
example : tests check_d102e837a934_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第四条（节选）　市和区（市）县精神文明建设委员会负责统筹、组织、协调、指导和监督本辖区内的文明行为促进工作。
直接负责事项
-/
def check_fb6b8ec3676f_4 : Rule := ⟨.direct, "市和区（市）县精神文明建设委员会", "统筹、组织、协调、指导和监督本辖区内的文明行为促进工作"⟩
theorem rule_fb6b8ec3676f_4 (x : Record) :
    assess check_fb6b8ec3676f_4 x = .missing ↔
      x.inScope check_fb6b8ec3676f_4.office check_fb6b8ec3676f_4.matter = .yes ∧
      allocation check_fb6b8ec3676f_4 x = .yes ∧ x.performed check_fb6b8ec3676f_4.office check_fb6b8ec3676f_4.matter = .no :=
  missing_iff _ _
example : tests check_fb6b8ec3676f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第四条（节选）　区（市）县人民政府负责本辖区内的文物保护工作。
直接负责事项
-/
def check_188a14e6b874_4 : Rule := ⟨.direct, "区（市）县人民政府", "本辖区内的文物保护工作"⟩
theorem rule_188a14e6b874_4 (x : Record) :
    assess check_188a14e6b874_4 x = .missing ↔
      x.inScope check_188a14e6b874_4.office check_188a14e6b874_4.matter = .yes ∧
      allocation check_188a14e6b874_4 x = .yes ∧ x.performed check_188a14e6b874_4.office check_188a14e6b874_4.matter = .no :=
  missing_iff _ _
example : tests check_188a14e6b874_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第五条（节选）　市发展改革主管部门负责机动车停车场收费政策制定及监督。
直接负责事项
-/
def check_7ec8d810156a_5 : Rule := ⟨.direct, "市发展改革主管部门", "机动车停车场收费政策制定及监督"⟩
theorem rule_7ec8d810156a_5 (x : Record) :
    assess check_7ec8d810156a_5 x = .missing ↔
      x.inScope check_7ec8d810156a_5.office check_7ec8d810156a_5.matter = .yes ∧
      allocation check_7ec8d810156a_5 x = .yes ∧ x.performed check_7ec8d810156a_5.office check_7ec8d810156a_5.matter = .no :=
  missing_iff _ _
example : tests check_7ec8d810156a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第五条（节选）　区（市）县水行政主管部门负责本行政区域内水资源的统一管理和监督工作。
直接负责事项
-/
def check_a0564e1806c3_5 : Rule := ⟨.direct, "区（市）县水行政主管部门", "本行政区域内水资源的统一管理和监督工作"⟩
theorem rule_a0564e1806c3_5 (x : Record) :
    assess check_a0564e1806c3_5 x = .missing ↔
      x.inScope check_a0564e1806c3_5.office check_a0564e1806c3_5.matter = .yes ∧
      allocation check_a0564e1806c3_5 x = .yes ∧ x.performed check_a0564e1806c3_5.office check_a0564e1806c3_5.matter = .no :=
  missing_iff _ _
example : tests check_a0564e1806c3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第十条（节选）　司法机关、有关行政部门和仲裁机构应当在各自的职责范围内，支持并配合法律援助机构做好相关工作。
职责分工事项
-/
def check_05f22fa19209_10 : Rule := ⟨.allocated, "司法机关、有关行政部门和仲裁机构", "支持并配合法律援助机构做好相关工作"⟩
theorem rule_05f22fa19209_10 (x : Record) :
    assess check_05f22fa19209_10 x = .missing ↔
      x.inScope check_05f22fa19209_10.office check_05f22fa19209_10.matter = .yes ∧
      allocation check_05f22fa19209_10 x = .yes ∧ x.performed check_05f22fa19209_10.office check_05f22fa19209_10.matter = .no :=
  missing_iff _ _
example : tests check_05f22fa19209_10 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文节选
第四条（节选）　市和区（市）县民族事务行政主管部门负责本规定的组织实施；
直接负责事项
-/
def check_9deddc531d50_4 : Rule := ⟨.direct, "市和区（市）县民族事务行政主管部门", "本规定的组织实施"⟩
theorem rule_9deddc531d50_4 (x : Record) :
    assess check_9deddc531d50_4 x = .missing ↔
      x.inScope check_9deddc531d50_4.office check_9deddc531d50_4.matter = .yes ∧
      allocation check_9deddc531d50_4 x = .yes ∧ x.performed check_9deddc531d50_4.office check_9deddc531d50_4.matter = .no :=
  missing_iff _ _
example : tests check_9deddc531d50_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第四条（节选）　市烟草专卖行政主管部门负责本市行政区域内的烟草专卖监督管理工作。
直接负责事项
-/
def check_ccabcc784b16_4 : Rule := ⟨.direct, "市烟草专卖行政主管部门", "本市行政区域内的烟草专卖监督管理工作"⟩
theorem rule_ccabcc784b16_4 (x : Record) :
    assess check_ccabcc784b16_4 x = .missing ↔
      x.inScope check_ccabcc784b16_4.office check_ccabcc784b16_4.matter = .yes ∧
      allocation check_ccabcc784b16_4 x = .yes ∧ x.performed check_ccabcc784b16_4.office check_ccabcc784b16_4.matter = .no :=
  missing_iff _ _
example : tests check_ccabcc784b16_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第五条（节选）　市人民政府燃气管理部门负责全市燃气管理工作。
直接负责事项
-/
def check_4188d2d5268c_5 : Rule := ⟨.direct, "市人民政府燃气管理部门", "全市燃气管理工作"⟩
theorem rule_4188d2d5268c_5 (x : Record) :
    assess check_4188d2d5268c_5 x = .missing ↔
      x.inScope check_4188d2d5268c_5.office check_4188d2d5268c_5.matter = .yes ∧
      allocation check_4188d2d5268c_5 x = .yes ∧ x.performed check_4188d2d5268c_5.office check_4188d2d5268c_5.matter = .no :=
  missing_iff _ _
example : tests check_4188d2d5268c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第五十六条（节选）　区（市）县住建主管部门负责辖区内物业服务招投标活动的指导和监督。
直接负责事项
-/
def check_82d30cd49249_56 : Rule := ⟨.direct, "区（市）县住建主管部门", "辖区内物业服务招投标活动的指导和监督"⟩
theorem rule_82d30cd49249_56 (x : Record) :
    assess check_82d30cd49249_56 x = .missing ↔
      x.inScope check_82d30cd49249_56.office check_82d30cd49249_56.matter = .yes ∧
      allocation check_82d30cd49249_56 x = .yes ∧ x.performed check_82d30cd49249_56.office check_82d30cd49249_56.matter = .no :=
  missing_iff _ _
example : tests check_82d30cd49249_56 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第六条（节选）　市城乡规划行政主管部门负责环城生态区总体规划、控制性详细规划的编制、实施和监督管理工作。
直接负责事项
-/
def check_ab30fc61aa5b_6 : Rule := ⟨.direct, "市城乡规划行政主管部门", "环城生态区总体规划、控制性详细规划的编制、实施和监督管理工作"⟩
theorem rule_ab30fc61aa5b_6 (x : Record) :
    assess check_ab30fc61aa5b_6 x = .missing ↔
      x.inScope check_ab30fc61aa5b_6.office check_ab30fc61aa5b_6.matter = .yes ∧
      allocation check_ab30fc61aa5b_6 x = .yes ∧ x.performed check_ab30fc61aa5b_6.office check_ab30fc61aa5b_6.matter = .no :=
  missing_iff _ _
example : tests check_ab30fc61aa5b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第六条（节选）　市和区（市）县商务主管部门负责可回收物、再生资源的回收利用管理工作。
直接负责事项
-/
def check_2a90d6335968_6 : Rule := ⟨.direct, "市和区（市）县商务主管部门", "可回收物、再生资源的回收利用管理工作"⟩
theorem rule_2a90d6335968_6 (x : Record) :
    assess check_2a90d6335968_6 x = .missing ↔
      x.inScope check_2a90d6335968_6.office check_2a90d6335968_6.matter = .yes ∧
      allocation check_2a90d6335968_6 x = .yes ∧ x.performed check_2a90d6335968_6.office check_2a90d6335968_6.matter = .no :=
  missing_iff _ _
example : tests check_2a90d6335968_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第八条（节选）　司法行政、环保、城管、公安、防震减灾等部门负责提供法治宣传、环境保护、城市管理、公共安全防护、救灾避险等社区教育资源及教育培训服务。
直接负责事项
-/
def check_946588ca726c_8 : Rule := ⟨.direct, "司法行政、环保、城管、公安、防震减灾等部门", "提供法治宣传、环境保护、城市管理、公共安全防护、救灾避险等社区教育资源及教育培训服务"⟩
theorem rule_946588ca726c_8 (x : Record) :
    assess check_946588ca726c_8 x = .missing ↔
      x.inScope check_946588ca726c_8.office check_946588ca726c_8.matter = .yes ∧
      allocation check_946588ca726c_8 x = .yes ∧ x.performed check_946588ca726c_8.office check_946588ca726c_8.matter = .no :=
  missing_iff _ _
example : tests check_946588ca726c_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第四条（节选）　区（市）县人民政府负责本行政区域内的科学技术进步工作。
直接负责事项
-/
def check_dc9e860d555c_4 : Rule := ⟨.direct, "区（市）县人民政府", "本行政区域内的科学技术进步工作"⟩
theorem rule_dc9e860d555c_4 (x : Record) :
    assess check_dc9e860d555c_4 x = .missing ↔
      x.inScope check_dc9e860d555c_4.office check_dc9e860d555c_4.matter = .yes ∧
      allocation check_dc9e860d555c_4 x = .yes ∧ x.performed check_dc9e860d555c_4.office check_dc9e860d555c_4.matter = .no :=
  missing_iff _ _
example : tests check_dc9e860d555c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第五条（节选）　其他部门在各自的职责范围内，负责有关的科学技术进步工作。
职责分工事项
-/
def check_dc9e860d555c_5 : Rule := ⟨.allocated, "其他部门", "负责有关的科学技术进步工作"⟩
theorem rule_dc9e860d555c_5 (x : Record) :
    assess check_dc9e860d555c_5 x = .missing ↔
      x.inScope check_dc9e860d555c_5.office check_dc9e860d555c_5.matter = .yes ∧
      allocation check_dc9e860d555c_5 x = .yes ∧ x.performed check_dc9e860d555c_5.office check_dc9e860d555c_5.matter = .no :=
  missing_iff _ _
example : tests check_dc9e860d555c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第六条（节选）　市科学技术主管部门负责本市科技创新中心建设工作的指导协调和综合管理。
直接负责事项
-/
def check_74e310a9e7a9_6 : Rule := ⟨.direct, "市科学技术主管部门", "本市科技创新中心建设工作的指导协调和综合管理"⟩
theorem rule_74e310a9e7a9_6 (x : Record) :
    assess check_74e310a9e7a9_6 x = .missing ↔
      x.inScope check_74e310a9e7a9_6.office check_74e310a9e7a9_6.matter = .yes ∧
      allocation check_74e310a9e7a9_6 x = .yes ∧ x.performed check_74e310a9e7a9_6.office check_74e310a9e7a9_6.matter = .no :=
  missing_iff _ _
example : tests check_74e310a9e7a9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第七条（节选）　市和区（市）县住建主管部门负责本辖区内绿色建筑发展相关活动的指导和监督管理。
直接负责事项
-/
def check_f0914e60044f_7 : Rule := ⟨.direct, "市和区（市）县住建主管部门", "本辖区内绿色建筑发展相关活动的指导和监督管理"⟩
theorem rule_f0914e60044f_7 (x : Record) :
    assess check_f0914e60044f_7 x = .missing ↔
      x.inScope check_f0914e60044f_7.office check_f0914e60044f_7.matter = .yes ∧
      allocation check_f0914e60044f_7 x = .yes ∧ x.performed check_f0914e60044f_7.office check_f0914e60044f_7.matter = .no :=
  missing_iff _ _
example : tests check_f0914e60044f_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第十四条（节选）　市教育行政主管部门负责全市职业教育监督、管理和指导工作。
直接负责事项
-/
def check_76cf1a8fa0d1_14 : Rule := ⟨.direct, "市教育行政主管部门", "全市职业教育监督、管理和指导工作"⟩
theorem rule_76cf1a8fa0d1_14 (x : Record) :
    assess check_76cf1a8fa0d1_14 x = .missing ↔
      x.inScope check_76cf1a8fa0d1_14.office check_76cf1a8fa0d1_14.matter = .yes ∧
      allocation check_76cf1a8fa0d1_14 x = .yes ∧ x.performed check_76cf1a8fa0d1_14.office check_76cf1a8fa0d1_14.matter = .no :=
  missing_iff _ _
example : tests check_76cf1a8fa0d1_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第五条（节选）　市水行政主管部门负责全市的节约用水管理工作。
直接负责事项
-/
def check_62f076ed3d17_5 : Rule := ⟨.direct, "市水行政主管部门", "全市的节约用水管理工作"⟩
theorem rule_62f076ed3d17_5 (x : Record) :
    assess check_62f076ed3d17_5 x = .missing ↔
      x.inScope check_62f076ed3d17_5.office check_62f076ed3d17_5.matter = .yes ∧
      allocation check_62f076ed3d17_5 x = .yes ∧ x.performed check_62f076ed3d17_5.office check_62f076ed3d17_5.matter = .no :=
  missing_iff _ _
example : tests check_62f076ed3d17_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第四条（节选）　区(市)县质量技术监督行政管理部门负责本行政区域内的计量监督管理工作。
直接负责事项
-/
def check_0cf9e7f12707_4 : Rule := ⟨.direct, "区(市)县质量技术监督行政管理部门", "本行政区域内的计量监督管理工作"⟩
theorem rule_0cf9e7f12707_4 (x : Record) :
    assess check_0cf9e7f12707_4 x = .missing ↔
      x.inScope check_0cf9e7f12707_4.office check_0cf9e7f12707_4.matter = .yes ∧
      allocation check_0cf9e7f12707_4 x = .yes ∧ x.performed check_0cf9e7f12707_4.office check_0cf9e7f12707_4.matter = .no :=
  missing_iff _ _
example : tests check_0cf9e7f12707_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第二十条（节选）　市质量技术监督行政管理部门负责组织计量器具产（商）品质量监督检验工作。
直接负责事项
-/
def check_0cf9e7f12707_20 : Rule := ⟨.direct, "市质量技术监督行政管理部门", "组织计量器具产（商）品质量监督检验工作"⟩
theorem rule_0cf9e7f12707_20 (x : Record) :
    assess check_0cf9e7f12707_20 x = .missing ↔
      x.inScope check_0cf9e7f12707_20.office check_0cf9e7f12707_20.matter = .yes ∧
      allocation check_0cf9e7f12707_20 x = .yes ∧ x.performed check_0cf9e7f12707_20.office check_0cf9e7f12707_20.matter = .no :=
  missing_iff _ _
example : tests check_0cf9e7f12707_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第六条（节选）　市城市管理综合行政执法部门负责本市违法建设行政执法的指导、监督、考核和重大复杂违法建设案件的协调、查处工作。
直接负责事项
-/
def check_f71d83d87f9e_6 : Rule := ⟨.direct, "市城市管理综合行政执法部门", "本市违法建设行政执法的指导、监督、考核和重大复杂违法建设案件的协调、查处工作"⟩
theorem rule_f71d83d87f9e_6 (x : Record) :
    assess check_f71d83d87f9e_6 x = .missing ↔
      x.inScope check_f71d83d87f9e_6.office check_f71d83d87f9e_6.matter = .yes ∧
      allocation check_f71d83d87f9e_6 x = .yes ∧ x.performed check_f71d83d87f9e_6.office check_f71d83d87f9e_6.matter = .no :=
  missing_iff _ _
example : tests check_f71d83d87f9e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第四条（节选）　市邮政管理部门负责本市行政区域内邮政快递业的监督管理工作。
直接负责事项
-/
def check_a05e978f9e4b_4 : Rule := ⟨.direct, "市邮政管理部门", "本市行政区域内邮政快递业的监督管理工作"⟩
theorem rule_a05e978f9e4b_4 (x : Record) :
    assess check_a05e978f9e4b_4 x = .missing ↔
      x.inScope check_a05e978f9e4b_4.office check_a05e978f9e4b_4.matter = .yes ∧
      allocation check_a05e978f9e4b_4 x = .yes ∧ x.performed check_a05e978f9e4b_4.office check_a05e978f9e4b_4.matter = .no :=
  missing_iff _ _
example : tests check_a05e978f9e4b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第三条（节选）　市人民政府负责组织协调灌区内涉及多个部门或者多个领域的重大事项决策、重要专项工作推进、综合执法检查、重大案件查处等属于本市管理权限范围的工作或者事项。
直接负责事项
-/
def check_54ccddac04ca_3 : Rule := ⟨.direct, "市人民政府", "组织协调灌区内涉及多个部门或者多个领域的重大事项决策、重要专项工作推进、综合执法检查、重大案件查处等属于本市管理权限范围的工作或者事项"⟩
theorem rule_54ccddac04ca_3 (x : Record) :
    assess check_54ccddac04ca_3 x = .missing ↔
      x.inScope check_54ccddac04ca_3.office check_54ccddac04ca_3.matter = .yes ∧
      allocation check_54ccddac04ca_3 x = .yes ∧ x.performed check_54ccddac04ca_3.office check_54ccddac04ca_3.matter = .no :=
  missing_iff _ _
example : tests check_54ccddac04ca_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第五条（节选）　公安机关负责非机动车的登记和通行管理工作。
直接负责事项
-/
def check_096caa27ca8f_5 : Rule := ⟨.direct, "公安机关", "非机动车的登记和通行管理工作"⟩
theorem rule_096caa27ca8f_5 (x : Record) :
    assess check_096caa27ca8f_5 x = .missing ↔
      x.inScope check_096caa27ca8f_5.office check_096caa27ca8f_5.matter = .yes ∧
      allocation check_096caa27ca8f_5 x = .yes ∧ x.performed check_096caa27ca8f_5.office check_096caa27ca8f_5.matter = .no :=
  missing_iff _ _
example : tests check_096caa27ca8f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第二十一条（节选）　市和区（市）县农业、工商行政主管部门按各自的职责，负责食用农产品质量安全的监督检查。
职责分工事项
-/
def check_1c42001855f0_21 : Rule := ⟨.allocated, "市和区（市）县农业、工商行政主管部门", "负责食用农产品质量安全的监督检查"⟩
theorem rule_1c42001855f0_21 (x : Record) :
    assess check_1c42001855f0_21 x = .missing ↔
      x.inScope check_1c42001855f0_21.office check_1c42001855f0_21.matter = .yes ∧
      allocation check_1c42001855f0_21 x = .yes ∧ x.performed check_1c42001855f0_21.office check_1c42001855f0_21.matter = .no :=
  missing_iff _ _
example : tests check_1c42001855f0_21 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第六条（节选）　市和区（市）县生态环境行政主管部门负责对本行政区域内饮用水水源污染防治实施统一监督管理。
直接负责事项
-/
def check_316db6803b46_6 : Rule := ⟨.direct, "市和区（市）县生态环境行政主管部门", "对本行政区域内饮用水水源污染防治实施统一监督管理"⟩
theorem rule_316db6803b46_6 (x : Record) :
    assess check_316db6803b46_6 x = .missing ↔
      x.inScope check_316db6803b46_6.office check_316db6803b46_6.matter = .yes ∧
      allocation check_316db6803b46_6 x = .yes ∧ x.performed check_316db6803b46_6.office check_316db6803b46_6.matter = .no :=
  missing_iff _ _
example : tests check_316db6803b46_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第四条（节选）　市和区（市）县国土资源、环境保护、规划、建设、城市管理、水务、农业、林业、园林、安全生产等主管部门按照各自职责负责相关工作。
职责分工事项
-/
def check_e581c3678186_4 : Rule := ⟨.allocated, "市和区（市）县国土资源、环境保护、规划、建设、城市管理、水务、农业、林业、园林、安全生产等主管部门", "负责相关工作"⟩
theorem rule_e581c3678186_4 (x : Record) :
    assess check_e581c3678186_4 x = .missing ↔
      x.inScope check_e581c3678186_4.office check_e581c3678186_4.matter = .yes ∧
      allocation check_e581c3678186_4 x = .yes ∧ x.performed check_e581c3678186_4.office check_e581c3678186_4.matter = .no :=
  missing_iff _ _
example : tests check_e581c3678186_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
