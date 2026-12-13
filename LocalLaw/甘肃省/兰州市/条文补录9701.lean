import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第十三条（节选）　市人民代表大会常务委员会主任会议应当根据五年立法规划，结合实际情况，于每年第一季度编制出年度立法计划。
应为事项正反记录核对
-/
def check_e40e3e9871ba_13 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议", .duty, "根据五年立法规划，结合实际情况，于每年第一季度编制出年度立法计划"⟩
theorem rule_e40e3e9871ba_13 (e : Evidence) :
    (review check_e40e3e9871ba_13 e = present check_e40e3e9871ba_13.mode ↔ eligible check_e40e3e9871ba_13 e ∧
      e.confirms check_e40e3e9871ba_13.conduct = .yes ∧ e.refutes check_e40e3e9871ba_13.conduct = .no) ∧
    (review check_e40e3e9871ba_13 e = absent check_e40e3e9871ba_13.mode ↔ eligible check_e40e3e9871ba_13 e ∧
      e.confirms check_e40e3e9871ba_13.conduct = .no ∧ e.refutes check_e40e3e9871ba_13.conduct = .yes) ∧
    (review check_e40e3e9871ba_13 e = .conflict ↔ eligible check_e40e3e9871ba_13 e ∧
      e.confirms check_e40e3e9871ba_13.conduct = .yes ∧ e.refutes check_e40e3e9871ba_13.conduct = .yes) :=
  outcomes check_e40e3e9871ba_13 e
example : tests check_e40e3e9871ba_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第三条（节选）　城市发展应当坚持以人民为中心的发展思想，把人民生命安全摆在城市发展的首位，统筹城市发展和安全。
应为事项正反记录核对
-/
def check_8329ec8dcfcf_3 : Rule :=
  ⟨"城市发展", .duty, "坚持以人民为中心的发展思想，把人民生命安全摆在城市发展的首位，统筹城市发展和安全"⟩
theorem rule_8329ec8dcfcf_3 (e : Evidence) :
    (review check_8329ec8dcfcf_3 e = present check_8329ec8dcfcf_3.mode ↔ eligible check_8329ec8dcfcf_3 e ∧
      e.confirms check_8329ec8dcfcf_3.conduct = .yes ∧ e.refutes check_8329ec8dcfcf_3.conduct = .no) ∧
    (review check_8329ec8dcfcf_3 e = absent check_8329ec8dcfcf_3.mode ↔ eligible check_8329ec8dcfcf_3 e ∧
      e.confirms check_8329ec8dcfcf_3.conduct = .no ∧ e.refutes check_8329ec8dcfcf_3.conduct = .yes) ∧
    (review check_8329ec8dcfcf_3 e = .conflict ↔ eligible check_8329ec8dcfcf_3 e ∧
      e.confirms check_8329ec8dcfcf_3.conduct = .yes ∧ e.refutes check_8329ec8dcfcf_3.conduct = .yes) :=
  outcomes check_8329ec8dcfcf_3 e
example : tests check_8329ec8dcfcf_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第四条（节选）　城市安全发展工作应当坚持以人为本、生命至上，安全第一、预防为主，系统治理、依法治理、源头治理，统筹推进、综合施策的基本原则。
应为事项正反记录核对
-/
def check_8329ec8dcfcf_4 : Rule :=
  ⟨"城市安全发展工作", .duty, "坚持以人为本、生命至上，安全第一、预防为主，系统治理、依法治理、源头治理，统筹推进、综合施策的基本原则"⟩
theorem rule_8329ec8dcfcf_4 (e : Evidence) :
    (review check_8329ec8dcfcf_4 e = present check_8329ec8dcfcf_4.mode ↔ eligible check_8329ec8dcfcf_4 e ∧
      e.confirms check_8329ec8dcfcf_4.conduct = .yes ∧ e.refutes check_8329ec8dcfcf_4.conduct = .no) ∧
    (review check_8329ec8dcfcf_4 e = absent check_8329ec8dcfcf_4.mode ↔ eligible check_8329ec8dcfcf_4 e ∧
      e.confirms check_8329ec8dcfcf_4.conduct = .no ∧ e.refutes check_8329ec8dcfcf_4.conduct = .yes) ∧
    (review check_8329ec8dcfcf_4 e = .conflict ↔ eligible check_8329ec8dcfcf_4 e ∧
      e.confirms check_8329ec8dcfcf_4.conduct = .yes ∧ e.refutes check_8329ec8dcfcf_4.conduct = .yes) :=
  outcomes check_8329ec8dcfcf_4 e
example : tests check_8329ec8dcfcf_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第十七条（节选）　新建宾馆、饭店、洗浴场所、文化体育设施、办公楼及居住小区，符合修建中水设施条件的，应当配套建设中水设施。
应为事项正反记录核对
-/
def check_56c3efcd5cb8_17 : Rule :=
  ⟨"新建宾馆、饭店、洗浴场所、文化体育设施、办公楼及居住小区，符合修建中水设施条件的，", .duty, "配套建设中水设施"⟩
theorem rule_56c3efcd5cb8_17 (e : Evidence) :
    (review check_56c3efcd5cb8_17 e = present check_56c3efcd5cb8_17.mode ↔ eligible check_56c3efcd5cb8_17 e ∧
      e.confirms check_56c3efcd5cb8_17.conduct = .yes ∧ e.refutes check_56c3efcd5cb8_17.conduct = .no) ∧
    (review check_56c3efcd5cb8_17 e = absent check_56c3efcd5cb8_17.mode ↔ eligible check_56c3efcd5cb8_17 e ∧
      e.confirms check_56c3efcd5cb8_17.conduct = .no ∧ e.refutes check_56c3efcd5cb8_17.conduct = .yes) ∧
    (review check_56c3efcd5cb8_17 e = .conflict ↔ eligible check_56c3efcd5cb8_17 e ∧
      e.confirms check_56c3efcd5cb8_17.conduct = .yes ∧ e.refutes check_56c3efcd5cb8_17.conduct = .yes) :=
  outcomes check_56c3efcd5cb8_17 e
example : tests check_56c3efcd5cb8_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第四条（节选）　文明城市建设促进工作应当坚持党委统一领导、政府组织推进、部门各负其责、社会共同参与，实现共建、共治、共享。
应为事项正反记录核对
-/
def check_24ab4220355f_4 : Rule :=
  ⟨"文明城市建设促进工作", .duty, "坚持党委统一领导、政府组织推进、部门各负其责、社会共同参与，实现共建、共治、共享"⟩
theorem rule_24ab4220355f_4 (e : Evidence) :
    (review check_24ab4220355f_4 e = present check_24ab4220355f_4.mode ↔ eligible check_24ab4220355f_4 e ∧
      e.confirms check_24ab4220355f_4.conduct = .yes ∧ e.refutes check_24ab4220355f_4.conduct = .no) ∧
    (review check_24ab4220355f_4 e = absent check_24ab4220355f_4.mode ↔ eligible check_24ab4220355f_4 e ∧
      e.confirms check_24ab4220355f_4.conduct = .no ∧ e.refutes check_24ab4220355f_4.conduct = .yes) ∧
    (review check_24ab4220355f_4 e = .conflict ↔ eligible check_24ab4220355f_4 e ∧
      e.confirms check_24ab4220355f_4.conduct = .yes ∧ e.refutes check_24ab4220355f_4.conduct = .yes) :=
  outcomes check_24ab4220355f_4 e
example : tests check_24ab4220355f_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第三十三条（节选）　燃气设施的管理、碰接、改造、更新和维修等，由燃气经营者负责组织实施，有关单位和个人应当予以配合。
应为事项正反记录核对
-/
def check_5e104a6dae02_33 : Rule :=
  ⟨"燃气设施的管理、碰接、改造、更新和维修等，由燃气经营者负责组织实施，有关单位和个人", .duty, "予以配合"⟩
theorem rule_5e104a6dae02_33 (e : Evidence) :
    (review check_5e104a6dae02_33 e = present check_5e104a6dae02_33.mode ↔ eligible check_5e104a6dae02_33 e ∧
      e.confirms check_5e104a6dae02_33.conduct = .yes ∧ e.refutes check_5e104a6dae02_33.conduct = .no) ∧
    (review check_5e104a6dae02_33 e = absent check_5e104a6dae02_33.mode ↔ eligible check_5e104a6dae02_33 e ∧
      e.confirms check_5e104a6dae02_33.conduct = .no ∧ e.refutes check_5e104a6dae02_33.conduct = .yes) ∧
    (review check_5e104a6dae02_33 e = .conflict ↔ eligible check_5e104a6dae02_33 e ∧
      e.confirms check_5e104a6dae02_33.conduct = .yes ∧ e.refutes check_5e104a6dae02_33.conduct = .yes) :=
  outcomes check_5e104a6dae02_33 e
example : tests check_5e104a6dae02_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第十六条（节选）　单位和个人应当积极参加环境卫生大扫除等城乡环境卫生整洁活动。
应为事项正反记录核对
-/
def check_8633607682b5_16 : Rule :=
  ⟨"单位和个人", .duty, "积极参加环境卫生大扫除等城乡环境卫生整洁活动"⟩
theorem rule_8633607682b5_16 (e : Evidence) :
    (review check_8633607682b5_16 e = present check_8633607682b5_16.mode ↔ eligible check_8633607682b5_16 e ∧
      e.confirms check_8633607682b5_16.conduct = .yes ∧ e.refutes check_8633607682b5_16.conduct = .no) ∧
    (review check_8633607682b5_16 e = absent check_8633607682b5_16.mode ↔ eligible check_8633607682b5_16 e ∧
      e.confirms check_8633607682b5_16.conduct = .no ∧ e.refutes check_8633607682b5_16.conduct = .yes) ∧
    (review check_8633607682b5_16 e = .conflict ↔ eligible check_8633607682b5_16 e ∧
      e.confirms check_8633607682b5_16.conduct = .yes ∧ e.refutes check_8633607682b5_16.conduct = .yes) :=
  outcomes check_8633607682b5_16 e
example : tests check_8633607682b5_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第三十六条（节选）　物业管理区域划定后，建设单位在销售房屋时，应当以图文形式将划定的物业管理区域向买受人明示并作为销售合同的附件。
应为事项正反记录核对
-/
def check_1688784fbd3c_36 : Rule :=
  ⟨"物业管理区域划定后，建设单位在销售房屋时，", .duty, "以图文形式将划定的物业管理区域向买受人明示并作为销售合同的附件"⟩
theorem rule_1688784fbd3c_36 (e : Evidence) :
    (review check_1688784fbd3c_36 e = present check_1688784fbd3c_36.mode ↔ eligible check_1688784fbd3c_36 e ∧
      e.confirms check_1688784fbd3c_36.conduct = .yes ∧ e.refutes check_1688784fbd3c_36.conduct = .no) ∧
    (review check_1688784fbd3c_36 e = absent check_1688784fbd3c_36.mode ↔ eligible check_1688784fbd3c_36 e ∧
      e.confirms check_1688784fbd3c_36.conduct = .no ∧ e.refutes check_1688784fbd3c_36.conduct = .yes) ∧
    (review check_1688784fbd3c_36 e = .conflict ↔ eligible check_1688784fbd3c_36 e ∧
      e.confirms check_1688784fbd3c_36.conduct = .yes ∧ e.refutes check_1688784fbd3c_36.conduct = .yes) :=
  outcomes check_1688784fbd3c_36 e
example : tests check_1688784fbd3c_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第三十八条（节选）　住宅建设单位与买受人签订物业销售合同时，应当将临时管理规约、前期物业服务合同作为销售合同的附件。
应为事项正反记录核对
-/
def check_1688784fbd3c_38 : Rule :=
  ⟨"住宅建设单位与买受人签订物业销售合同时，", .duty, "将临时管理规约、前期物业服务合同作为销售合同的附件"⟩
theorem rule_1688784fbd3c_38 (e : Evidence) :
    (review check_1688784fbd3c_38 e = present check_1688784fbd3c_38.mode ↔ eligible check_1688784fbd3c_38 e ∧
      e.confirms check_1688784fbd3c_38.conduct = .yes ∧ e.refutes check_1688784fbd3c_38.conduct = .no) ∧
    (review check_1688784fbd3c_38 e = absent check_1688784fbd3c_38.mode ↔ eligible check_1688784fbd3c_38 e ∧
      e.confirms check_1688784fbd3c_38.conduct = .no ∧ e.refutes check_1688784fbd3c_38.conduct = .yes) ∧
    (review check_1688784fbd3c_38 e = .conflict ↔ eligible check_1688784fbd3c_38 e ∧
      e.confirms check_1688784fbd3c_38.conduct = .yes ∧ e.refutes check_1688784fbd3c_38.conduct = .yes) :=
  outcomes check_1688784fbd3c_38 e
example : tests check_1688784fbd3c_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第六十五条（节选）　物业管理区域内按照规划建设的共用部位、共用设施设备和物业服务用房，需要改变原使用性质的，应当经业主大会同意并依法办理有关手续。
应为事项正反记录核对
-/
def check_1688784fbd3c_65 : Rule :=
  ⟨"物业管理区域内按照规划建设的共用部位、共用设施设备和物业服务用房，需要改变原使用性质的，", .duty, "经业主大会同意并依法办理有关手续"⟩
theorem rule_1688784fbd3c_65 (e : Evidence) :
    (review check_1688784fbd3c_65 e = present check_1688784fbd3c_65.mode ↔ eligible check_1688784fbd3c_65 e ∧
      e.confirms check_1688784fbd3c_65.conduct = .yes ∧ e.refutes check_1688784fbd3c_65.conduct = .no) ∧
    (review check_1688784fbd3c_65 e = absent check_1688784fbd3c_65.mode ↔ eligible check_1688784fbd3c_65 e ∧
      e.confirms check_1688784fbd3c_65.conduct = .no ∧ e.refutes check_1688784fbd3c_65.conduct = .yes) ∧
    (review check_1688784fbd3c_65 e = .conflict ↔ eligible check_1688784fbd3c_65 e ∧
      e.confirms check_1688784fbd3c_65.conduct = .yes ∧ e.refutes check_1688784fbd3c_65.conduct = .yes) :=
  outcomes check_1688784fbd3c_65 e
example : tests check_1688784fbd3c_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第十五条（节选）　工会、共青团、妇联、残联、红十字会等群团组织应当按照各自职责协同做好基层治理工作。
应为事项正反记录核对
-/
def check_a6cc13ee45bf_15 : Rule :=
  ⟨"工会、共青团、妇联、残联、红十字会等群团组织", .duty, "按照各自职责协同做好基层治理工作"⟩
theorem rule_a6cc13ee45bf_15 (e : Evidence) :
    (review check_a6cc13ee45bf_15 e = present check_a6cc13ee45bf_15.mode ↔ eligible check_a6cc13ee45bf_15 e ∧
      e.confirms check_a6cc13ee45bf_15.conduct = .yes ∧ e.refutes check_a6cc13ee45bf_15.conduct = .no) ∧
    (review check_a6cc13ee45bf_15 e = absent check_a6cc13ee45bf_15.mode ↔ eligible check_a6cc13ee45bf_15 e ∧
      e.confirms check_a6cc13ee45bf_15.conduct = .no ∧ e.refutes check_a6cc13ee45bf_15.conduct = .yes) ∧
    (review check_a6cc13ee45bf_15 e = .conflict ↔ eligible check_a6cc13ee45bf_15 e ∧
      e.confirms check_a6cc13ee45bf_15.conduct = .yes ∧ e.refutes check_a6cc13ee45bf_15.conduct = .yes) :=
  outcomes check_a6cc13ee45bf_15 e
example : tests check_a6cc13ee45bf_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第十条（节选）　航道建设工程项目、疏浚整治项目应当按照国家基本建设程序规定，依据国家航道技术等级标准组织实施。
应为事项正反记录核对
-/
def check_4f5ac9f18c67_10 : Rule :=
  ⟨"航道建设工程项目、疏浚整治项目", .duty, "按照国家基本建设程序规定，依据国家航道技术等级标准组织实施"⟩
theorem rule_4f5ac9f18c67_10 (e : Evidence) :
    (review check_4f5ac9f18c67_10 e = present check_4f5ac9f18c67_10.mode ↔ eligible check_4f5ac9f18c67_10 e ∧
      e.confirms check_4f5ac9f18c67_10.conduct = .yes ∧ e.refutes check_4f5ac9f18c67_10.conduct = .no) ∧
    (review check_4f5ac9f18c67_10 e = absent check_4f5ac9f18c67_10.mode ↔ eligible check_4f5ac9f18c67_10 e ∧
      e.confirms check_4f5ac9f18c67_10.conduct = .no ∧ e.refutes check_4f5ac9f18c67_10.conduct = .yes) ∧
    (review check_4f5ac9f18c67_10 e = .conflict ↔ eligible check_4f5ac9f18c67_10 e ∧
      e.confirms check_4f5ac9f18c67_10.conduct = .yes ∧ e.refutes check_4f5ac9f18c67_10.conduct = .yes) :=
  outcomes check_4f5ac9f18c67_10 e
example : tests check_4f5ac9f18c67_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第四十八条（节选）　捐赠人对捐赠的黄河文化设施可以依法留名纪念。
可选事项正反记录核对
-/
def check_e5b7f3e671d2_48 : Rule :=
  ⟨"捐赠人对捐赠的黄河文化设施", .choice, "依法留名纪念"⟩
theorem rule_e5b7f3e671d2_48 (e : Evidence) :
    (review check_e5b7f3e671d2_48 e = present check_e5b7f3e671d2_48.mode ↔ eligible check_e5b7f3e671d2_48 e ∧
      e.confirms check_e5b7f3e671d2_48.conduct = .yes ∧ e.refutes check_e5b7f3e671d2_48.conduct = .no) ∧
    (review check_e5b7f3e671d2_48 e = absent check_e5b7f3e671d2_48.mode ↔ eligible check_e5b7f3e671d2_48 e ∧
      e.confirms check_e5b7f3e671d2_48.conduct = .no ∧ e.refutes check_e5b7f3e671d2_48.conduct = .yes) ∧
    (review check_e5b7f3e671d2_48 e = .conflict ↔ eligible check_e5b7f3e671d2_48 e ∧
      e.confirms check_e5b7f3e671d2_48.conduct = .yes ∧ e.refutes check_e5b7f3e671d2_48.conduct = .yes) :=
  outcomes check_e5b7f3e671d2_48 e
example : tests check_e5b7f3e671d2_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第二十四条（节选）　鼓励国内外各类人才在高新区工作和从事技术创新、学术交流活动，有关部门和单位应当为其提供工作、生活便利。
应为事项正反记录核对
-/
def check_946244cafcce_24 : Rule :=
  ⟨"鼓励国内外各类人才在高新区工作和从事技术创新、学术交流活动，有关部门和单位", .duty, "为其提供工作、生活便利"⟩
theorem rule_946244cafcce_24 (e : Evidence) :
    (review check_946244cafcce_24 e = present check_946244cafcce_24.mode ↔ eligible check_946244cafcce_24 e ∧
      e.confirms check_946244cafcce_24.conduct = .yes ∧ e.refutes check_946244cafcce_24.conduct = .no) ∧
    (review check_946244cafcce_24 e = absent check_946244cafcce_24.mode ↔ eligible check_946244cafcce_24 e ∧
      e.confirms check_946244cafcce_24.conduct = .no ∧ e.refutes check_946244cafcce_24.conduct = .yes) ∧
    (review check_946244cafcce_24 e = .conflict ↔ eligible check_946244cafcce_24 e ∧
      e.confirms check_946244cafcce_24.conduct = .yes ∧ e.refutes check_946244cafcce_24.conduct = .yes) :=
  outcomes check_946244cafcce_24 e
example : tests check_946244cafcce_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
