import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第七条（节选）　学生父母或者其他监护人应当履行监护职责，对学生进行安全教育，配合学校落实安全管理制度和安全保护措施。
应为事项正反记录核对
-/
def check_328fb01f80c8_7 : Rule :=
  ⟨"学生父母或者其他监护人", .duty, "履行监护职责，对学生进行安全教育，配合学校落实安全管理制度和安全保护措施"⟩
theorem rule_328fb01f80c8_7 (e : Evidence) :
    (review check_328fb01f80c8_7 e = present check_328fb01f80c8_7.mode ↔ eligible check_328fb01f80c8_7 e ∧
      e.confirms check_328fb01f80c8_7.conduct = .yes ∧ e.refutes check_328fb01f80c8_7.conduct = .no) ∧
    (review check_328fb01f80c8_7 e = absent check_328fb01f80c8_7.mode ↔ eligible check_328fb01f80c8_7 e ∧
      e.confirms check_328fb01f80c8_7.conduct = .no ∧ e.refutes check_328fb01f80c8_7.conduct = .yes) ∧
    (review check_328fb01f80c8_7 e = .conflict ↔ eligible check_328fb01f80c8_7 e ∧
      e.confirms check_328fb01f80c8_7.conduct = .yes ∧ e.refutes check_328fb01f80c8_7.conduct = .yes) :=
  outcomes check_328fb01f80c8_7 e
example : tests check_328fb01f80c8_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第二十三条（节选）　新建住宅小区物业交付使用前，物业服务企业和建设单位应当按照国家有关规定和前期物业服务合同约定，共同对物业共用部位、共用设施设备进行承接查验。
应为事项正反记录核对
-/
def check_07db8bafcc31_23 : Rule :=
  ⟨"新建住宅小区物业交付使用前，物业服务企业和建设单位", .duty, "按照国家有关规定和前期物业服务合同约定，共同对物业共用部位、共用设施设备进行承接查验"⟩
theorem rule_07db8bafcc31_23 (e : Evidence) :
    (review check_07db8bafcc31_23 e = present check_07db8bafcc31_23.mode ↔ eligible check_07db8bafcc31_23 e ∧
      e.confirms check_07db8bafcc31_23.conduct = .yes ∧ e.refutes check_07db8bafcc31_23.conduct = .no) ∧
    (review check_07db8bafcc31_23 e = absent check_07db8bafcc31_23.mode ↔ eligible check_07db8bafcc31_23 e ∧
      e.confirms check_07db8bafcc31_23.conduct = .no ∧ e.refutes check_07db8bafcc31_23.conduct = .yes) ∧
    (review check_07db8bafcc31_23 e = .conflict ↔ eligible check_07db8bafcc31_23 e ∧
      e.confirms check_07db8bafcc31_23.conduct = .yes ∧ e.refutes check_07db8bafcc31_23.conduct = .yes) :=
  outcomes check_07db8bafcc31_23 e
example : tests check_07db8bafcc31_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第十条（节选）　列入公共资源交易目录的项目应当进入公共资源交易中心交易。
应为事项正反记录核对
-/
def check_ce3e65f7da7d_10 : Rule :=
  ⟨"列入公共资源交易目录的项目", .duty, "进入公共资源交易中心交易"⟩
theorem rule_ce3e65f7da7d_10 (e : Evidence) :
    (review check_ce3e65f7da7d_10 e = present check_ce3e65f7da7d_10.mode ↔ eligible check_ce3e65f7da7d_10 e ∧
      e.confirms check_ce3e65f7da7d_10.conduct = .yes ∧ e.refutes check_ce3e65f7da7d_10.conduct = .no) ∧
    (review check_ce3e65f7da7d_10 e = absent check_ce3e65f7da7d_10.mode ↔ eligible check_ce3e65f7da7d_10 e ∧
      e.confirms check_ce3e65f7da7d_10.conduct = .no ∧ e.refutes check_ce3e65f7da7d_10.conduct = .yes) ∧
    (review check_ce3e65f7da7d_10 e = .conflict ↔ eligible check_ce3e65f7da7d_10 e ∧
      e.confirms check_ce3e65f7da7d_10.conduct = .yes ∧ e.refutes check_ce3e65f7da7d_10.conduct = .yes) :=
  outcomes check_ce3e65f7da7d_10 e
example : tests check_ce3e65f7da7d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第十一条（节选）　公园建设与保护专项规划确定的公园用地，任何单位和个人不得侵占或者擅自改变其使用性质。
禁止事项正反记录核对
-/
def check_418d09fd4e43_11 : Rule :=
  ⟨"公园建设与保护专项规划确定的公园用地，任何单位和个人", .ban, "侵占或者擅自改变其使用性质"⟩
theorem rule_418d09fd4e43_11 (e : Evidence) :
    (review check_418d09fd4e43_11 e = present check_418d09fd4e43_11.mode ↔ eligible check_418d09fd4e43_11 e ∧
      e.confirms check_418d09fd4e43_11.conduct = .yes ∧ e.refutes check_418d09fd4e43_11.conduct = .no) ∧
    (review check_418d09fd4e43_11 e = absent check_418d09fd4e43_11.mode ↔ eligible check_418d09fd4e43_11 e ∧
      e.confirms check_418d09fd4e43_11.conduct = .no ∧ e.refutes check_418d09fd4e43_11.conduct = .yes) ∧
    (review check_418d09fd4e43_11 e = .conflict ↔ eligible check_418d09fd4e43_11 e ∧
      e.confirms check_418d09fd4e43_11.conduct = .yes ∧ e.refutes check_418d09fd4e43_11.conduct = .yes) :=
  outcomes check_418d09fd4e43_11 e
example : tests check_418d09fd4e43_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第二十条（节选）　用户缴清欠费后，供水企业应当在十八小时内恢复供水。
应为事项正反记录核对
-/
def check_62594e7cd1ca_20 : Rule :=
  ⟨"用户缴清欠费后，供水企业", .duty, "在十八小时内恢复供水"⟩
theorem rule_62594e7cd1ca_20 (e : Evidence) :
    (review check_62594e7cd1ca_20 e = present check_62594e7cd1ca_20.mode ↔ eligible check_62594e7cd1ca_20 e ∧
      e.confirms check_62594e7cd1ca_20.conduct = .yes ∧ e.refutes check_62594e7cd1ca_20.conduct = .no) ∧
    (review check_62594e7cd1ca_20 e = absent check_62594e7cd1ca_20.mode ↔ eligible check_62594e7cd1ca_20 e ∧
      e.confirms check_62594e7cd1ca_20.conduct = .no ∧ e.refutes check_62594e7cd1ca_20.conduct = .yes) ∧
    (review check_62594e7cd1ca_20 e = .conflict ↔ eligible check_62594e7cd1ca_20 e ∧
      e.confirms check_62594e7cd1ca_20.conduct = .yes ∧ e.refutes check_62594e7cd1ca_20.conduct = .yes) :=
  outcomes check_62594e7cd1ca_20 e
example : tests check_62594e7cd1ca_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第二十五条（节选）　建设系统各专业管理部门，以及工程档案形成单位的工程资料管理人员，应当经过工程资料管理的专业培训。
应为事项正反记录核对
-/
def check_55060b2510ec_25 : Rule :=
  ⟨"建设系统各专业管理部门，以及工程档案形成单位的工程资料管理人员，", .duty, "经过工程资料管理的专业培训"⟩
theorem rule_55060b2510ec_25 (e : Evidence) :
    (review check_55060b2510ec_25 e = present check_55060b2510ec_25.mode ↔ eligible check_55060b2510ec_25 e ∧
      e.confirms check_55060b2510ec_25.conduct = .yes ∧ e.refutes check_55060b2510ec_25.conduct = .no) ∧
    (review check_55060b2510ec_25 e = absent check_55060b2510ec_25.mode ↔ eligible check_55060b2510ec_25 e ∧
      e.confirms check_55060b2510ec_25.conduct = .no ∧ e.refutes check_55060b2510ec_25.conduct = .yes) ∧
    (review check_55060b2510ec_25 e = .conflict ↔ eligible check_55060b2510ec_25 e ∧
      e.confirms check_55060b2510ec_25.conduct = .yes ∧ e.refutes check_55060b2510ec_25.conduct = .yes) :=
  outcomes check_55060b2510ec_25 e
example : tests check_55060b2510ec_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第十三条（节选）　乡镇人民政府、街道办事处、居民委员会、村民委员会应当在调查取证、文书送达、行政强制、宣传教育、社区服务等方面，配合城市管理行政执法部门开展执法工作。
应为事项正反记录核对
-/
def check_d5683fd7101c_13 : Rule :=
  ⟨"乡镇人民政府、街道办事处、居民委员会、村民委员会", .duty, "在调查取证、文书送达、行政强制、宣传教育、社区服务等方面，配合城市管理行政执法部门开展执法工作"⟩
theorem rule_d5683fd7101c_13 (e : Evidence) :
    (review check_d5683fd7101c_13 e = present check_d5683fd7101c_13.mode ↔ eligible check_d5683fd7101c_13 e ∧
      e.confirms check_d5683fd7101c_13.conduct = .yes ∧ e.refutes check_d5683fd7101c_13.conduct = .no) ∧
    (review check_d5683fd7101c_13 e = absent check_d5683fd7101c_13.mode ↔ eligible check_d5683fd7101c_13 e ∧
      e.confirms check_d5683fd7101c_13.conduct = .no ∧ e.refutes check_d5683fd7101c_13.conduct = .yes) ∧
    (review check_d5683fd7101c_13 e = .conflict ↔ eligible check_d5683fd7101c_13 e ∧
      e.confirms check_d5683fd7101c_13.conduct = .yes ∧ e.refutes check_d5683fd7101c_13.conduct = .yes) :=
  outcomes check_d5683fd7101c_13 e
example : tests check_d5683fd7101c_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第十三条（节选）　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。
禁止事项正反记录核对
-/
def check_946d9b13395d_13 : Rule :=
  ⟨"任何单位和个人", .ban, "损坏或者擅自迁移、拆除历史建筑"⟩
theorem rule_946d9b13395d_13 (e : Evidence) :
    (review check_946d9b13395d_13 e = present check_946d9b13395d_13.mode ↔ eligible check_946d9b13395d_13 e ∧
      e.confirms check_946d9b13395d_13.conduct = .yes ∧ e.refutes check_946d9b13395d_13.conduct = .no) ∧
    (review check_946d9b13395d_13 e = absent check_946d9b13395d_13.mode ↔ eligible check_946d9b13395d_13 e ∧
      e.confirms check_946d9b13395d_13.conduct = .no ∧ e.refutes check_946d9b13395d_13.conduct = .yes) ∧
    (review check_946d9b13395d_13 e = .conflict ↔ eligible check_946d9b13395d_13 e ∧
      e.confirms check_946d9b13395d_13.conduct = .yes ∧ e.refutes check_946d9b13395d_13.conduct = .yes) :=
  outcomes check_946d9b13395d_13 e
example : tests check_946d9b13395d_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第二十二条（节选）　旅游景区、车站码头、临时货运停车场、公园、城市广场、街头游园、集贸市场以及专用道路等露天公共场所的市容环境卫生责任单位应当履行环境卫生保洁义务，防治扬尘污染。
应为事项正反记录核对
-/
def check_a2f3a4273e43_22 : Rule :=
  ⟨"旅游景区、车站码头、临时货运停车场、公园、城市广场、街头游园、集贸市场以及专用道路等露天公共场所的市容环境卫生责任单位", .duty, "履行环境卫生保洁义务，防治扬尘污染"⟩
theorem rule_a2f3a4273e43_22 (e : Evidence) :
    (review check_a2f3a4273e43_22 e = present check_a2f3a4273e43_22.mode ↔ eligible check_a2f3a4273e43_22 e ∧
      e.confirms check_a2f3a4273e43_22.conduct = .yes ∧ e.refutes check_a2f3a4273e43_22.conduct = .no) ∧
    (review check_a2f3a4273e43_22 e = absent check_a2f3a4273e43_22.mode ↔ eligible check_a2f3a4273e43_22 e ∧
      e.confirms check_a2f3a4273e43_22.conduct = .no ∧ e.refutes check_a2f3a4273e43_22.conduct = .yes) ∧
    (review check_a2f3a4273e43_22 e = .conflict ↔ eligible check_a2f3a4273e43_22 e ∧
      e.confirms check_a2f3a4273e43_22.conduct = .yes ∧ e.refutes check_a2f3a4273e43_22.conduct = .yes) :=
  outcomes check_a2f3a4273e43_22 e
example : tests check_a2f3a4273e43_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第十条（节选）　直接从江河、湖泊、地下取用水资源的，应当依法办理取水许可，并缴纳水资源费。
应为事项正反记录核对
-/
def check_7faa80535d7c_10 : Rule :=
  ⟨"直接从江河、湖泊、地下取用水资源的，", .duty, "依法办理取水许可，并缴纳水资源费"⟩
theorem rule_7faa80535d7c_10 (e : Evidence) :
    (review check_7faa80535d7c_10 e = present check_7faa80535d7c_10.mode ↔ eligible check_7faa80535d7c_10 e ∧
      e.confirms check_7faa80535d7c_10.conduct = .yes ∧ e.refutes check_7faa80535d7c_10.conduct = .no) ∧
    (review check_7faa80535d7c_10 e = absent check_7faa80535d7c_10.mode ↔ eligible check_7faa80535d7c_10 e ∧
      e.confirms check_7faa80535d7c_10.conduct = .no ∧ e.refutes check_7faa80535d7c_10.conduct = .yes) ∧
    (review check_7faa80535d7c_10 e = .conflict ↔ eligible check_7faa80535d7c_10 e ∧
      e.confirms check_7faa80535d7c_10.conduct = .yes ∧ e.refutes check_7faa80535d7c_10.conduct = .yes) :=
  outcomes check_7faa80535d7c_10 e
example : tests check_7faa80535d7c_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第八条（节选）　法治宣传教育责任主体应当按照法治宣传教育规划和年度计划，结合本单位实际，制定具体的法治宣传教育计划，并报司法行政部门备案。
应为事项正反记录核对
-/
def check_ab71613475ed_8 : Rule :=
  ⟨"法治宣传教育责任主体", .duty, "按照法治宣传教育规划和年度计划，结合本单位实际，制定具体的法治宣传教育计划，并报司法行政部门备案"⟩
theorem rule_ab71613475ed_8 (e : Evidence) :
    (review check_ab71613475ed_8 e = present check_ab71613475ed_8.mode ↔ eligible check_ab71613475ed_8 e ∧
      e.confirms check_ab71613475ed_8.conduct = .yes ∧ e.refutes check_ab71613475ed_8.conduct = .no) ∧
    (review check_ab71613475ed_8 e = absent check_ab71613475ed_8.mode ↔ eligible check_ab71613475ed_8 e ∧
      e.confirms check_ab71613475ed_8.conduct = .no ∧ e.refutes check_ab71613475ed_8.conduct = .yes) ∧
    (review check_ab71613475ed_8 e = .conflict ↔ eligible check_ab71613475ed_8 e ∧
      e.confirms check_ab71613475ed_8.conduct = .yes ∧ e.refutes check_ab71613475ed_8.conduct = .yes) :=
  outcomes check_ab71613475ed_8 e
example : tests check_ab71613475ed_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第十条（节选）　市和县、区人民政府及其有关部门应当科学布局，引导、支持淮南牛肉汤原材料标准化基地建设，推动淮南牛肉汤原材料生产规模化。
应为事项正反记录核对
-/
def check_ee3e9f77467a_10 : Rule :=
  ⟨"市和县、区人民政府及其有关部门", .duty, "科学布局，引导、支持淮南牛肉汤原材料标准化基地建设，推动淮南牛肉汤原材料生产规模化"⟩
theorem rule_ee3e9f77467a_10 (e : Evidence) :
    (review check_ee3e9f77467a_10 e = present check_ee3e9f77467a_10.mode ↔ eligible check_ee3e9f77467a_10 e ∧
      e.confirms check_ee3e9f77467a_10.conduct = .yes ∧ e.refutes check_ee3e9f77467a_10.conduct = .no) ∧
    (review check_ee3e9f77467a_10 e = absent check_ee3e9f77467a_10.mode ↔ eligible check_ee3e9f77467a_10 e ∧
      e.confirms check_ee3e9f77467a_10.conduct = .no ∧ e.refutes check_ee3e9f77467a_10.conduct = .yes) ∧
    (review check_ee3e9f77467a_10 e = .conflict ↔ eligible check_ee3e9f77467a_10 e ∧
      e.confirms check_ee3e9f77467a_10.conduct = .yes ∧ e.refutes check_ee3e9f77467a_10.conduct = .yes) :=
  outcomes check_ee3e9f77467a_10 e
example : tests check_ee3e9f77467a_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第五条（节选）　爱卫会成员单位应当依照法律、法规规定，按照职责分工做好爱国卫生工作。
应为事项正反记录核对
-/
def check_0af7a851c4f7_5 : Rule :=
  ⟨"爱卫会成员单位", .duty, "依照法律、法规规定，按照职责分工做好爱国卫生工作"⟩
theorem rule_0af7a851c4f7_5 (e : Evidence) :
    (review check_0af7a851c4f7_5 e = present check_0af7a851c4f7_5.mode ↔ eligible check_0af7a851c4f7_5 e ∧
      e.confirms check_0af7a851c4f7_5.conduct = .yes ∧ e.refutes check_0af7a851c4f7_5.conduct = .no) ∧
    (review check_0af7a851c4f7_5 e = absent check_0af7a851c4f7_5.mode ↔ eligible check_0af7a851c4f7_5 e ∧
      e.confirms check_0af7a851c4f7_5.conduct = .no ∧ e.refutes check_0af7a851c4f7_5.conduct = .yes) ∧
    (review check_0af7a851c4f7_5 e = .conflict ↔ eligible check_0af7a851c4f7_5 e ∧
      e.confirms check_0af7a851c4f7_5.conduct = .yes ∧ e.refutes check_0af7a851c4f7_5.conduct = .yes) :=
  outcomes check_0af7a851c4f7_5 e
example : tests check_0af7a851c4f7_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第十六条（节选）　住房和城乡建设部门、市场监督管理部门、乡镇人民政府或者街道办事处可以协助组织相关业主筹集资金。
可选事项正反记录核对
-/
def check_36bb9d6bc32e_16 : Rule :=
  ⟨"住房和城乡建设部门、市场监督管理部门、乡镇人民政府或者街道办事处", .choice, "协助组织相关业主筹集资金"⟩
theorem rule_36bb9d6bc32e_16 (e : Evidence) :
    (review check_36bb9d6bc32e_16 e = present check_36bb9d6bc32e_16.mode ↔ eligible check_36bb9d6bc32e_16 e ∧
      e.confirms check_36bb9d6bc32e_16.conduct = .yes ∧ e.refutes check_36bb9d6bc32e_16.conduct = .no) ∧
    (review check_36bb9d6bc32e_16 e = absent check_36bb9d6bc32e_16.mode ↔ eligible check_36bb9d6bc32e_16 e ∧
      e.confirms check_36bb9d6bc32e_16.conduct = .no ∧ e.refutes check_36bb9d6bc32e_16.conduct = .yes) ∧
    (review check_36bb9d6bc32e_16 e = .conflict ↔ eligible check_36bb9d6bc32e_16 e ∧
      e.confirms check_36bb9d6bc32e_16.conduct = .yes ∧ e.refutes check_36bb9d6bc32e_16.conduct = .yes) :=
  outcomes check_36bb9d6bc32e_16 e
example : tests check_36bb9d6bc32e_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
