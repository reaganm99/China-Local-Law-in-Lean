import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第九条（节选）　没有列入常务委员会会议议题计划的重大事项，确需列入的，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_632d27a5ca05_9 : Rule := ⟨"没有列入常务委员会会议议题计划的重大事项，确需列入的，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_632d27a5ca05_9 (e : Evidence) :
    review check_632d27a5ca05_9 e = .missing ↔ gap check_632d27a5ca05_9 e :=
  gap_iff check_632d27a5ca05_9 e
example : tests check_632d27a5ca05_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第九条（节选）　人防指挥工程，由县级以上人民政府组织修建。
组织实施主体
-/
def check_c198bf5948d9_9 : Rule := ⟨"人防指挥工程，", "县级以上人民政府", .organize, "组织修建", false, false⟩
theorem rule_c198bf5948d9_9 (e : Evidence) :
    review check_c198bf5948d9_9 e = .missing ↔ gap check_c198bf5948d9_9 e :=
  gap_iff check_c198bf5948d9_9 e
example : tests check_c198bf5948d9_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第二十一条（节选）　出租人和承租人通过住房租赁经纪机构签订住房租赁合同的，由住房租赁经纪机构办理住房租赁合同备案。
办理管理主体
-/
def check_ced654bb83db_21 : Rule := ⟨"出租人和承租人通过住房租赁经纪机构签订住房租赁合同的，", "住房租赁经纪机构", .administer, "办理住房租赁合同备案", false, false⟩
theorem rule_ced654bb83db_21 (e : Evidence) :
    review check_ced654bb83db_21 e = .missing ↔ gap check_ced654bb83db_21 e :=
  gap_iff check_ced654bb83db_21 e
example : tests check_ced654bb83db_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第八条（节选）　县道的养护由县级人民政府交通运输主管部门组织实施。
组织实施主体
-/
def check_a64842f22181_8 : Rule := ⟨"县道的养护", "县级人民政府交通运输主管部门", .organize, "组织实施", false, false⟩
theorem rule_a64842f22181_8 (e : Evidence) :
    review check_a64842f22181_8 e = .missing ↔ gap check_a64842f22181_8 e :=
  gap_iff check_a64842f22181_8 e
example : tests check_a64842f22181_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第十一条（节选）　农村宅基地批准书由乡镇人民政府核发；
办理管理主体
-/
def check_bb6772669a0f_11 : Rule := ⟨"农村宅基地批准书", "乡镇人民政府", .administer, "核发", false, false⟩
theorem rule_bb6772669a0f_11 (e : Evidence) :
    review check_bb6772669a0f_11 e = .missing ↔ gap check_bb6772669a0f_11 e :=
  gap_iff check_bb6772669a0f_11 e
example : tests check_bb6772669a0f_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第二十七条（节选）　用人单位未以货币形式支付劳动者劳动报酬的，由劳动保障主管部门责令限期改正；
责令改正主体
-/
def check_5978dd261ea6_27 : Rule := ⟨"用人单位未以货币形式支付劳动者劳动报酬的，", "劳动保障主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_5978dd261ea6_27 (e : Evidence) :
    review check_5978dd261ea6_27 e = .missing ↔ gap check_5978dd261ea6_27 e :=
  gap_iff check_5978dd261ea6_27 e
example : tests check_5978dd261ea6_27 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第十一条（节选）　立法计划确需调整的，由主任会议审议决定。
决定审批主体
-/
def check_01f462d4213f_11 : Rule := ⟨"立法计划确需调整的，", "主任会议", .decide, "审议决定", false, false⟩
theorem rule_01f462d4213f_11 (e : Evidence) :
    review check_01f462d4213f_11 e = .missing ↔ gap check_01f462d4213f_11 e :=
  gap_iff check_01f462d4213f_11 e
example : tests check_01f462d4213f_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第十八条（节选）　列入市人民代表大会会议议程的法规案，大会全体会议听取关于该法规案说明后，由各代表团审议。
决定审批主体
-/
def check_01f462d4213f_18 : Rule := ⟨"列入市人民代表大会会议议程的法规案，大会全体会议听取关于该法规案说明后，", "各代表团", .decide, "审议", false, false⟩
theorem rule_01f462d4213f_18 (e : Evidence) :
    review check_01f462d4213f_18 e = .missing ↔ gap check_01f462d4213f_18 e :=
  gap_iff check_01f462d4213f_18 e
example : tests check_01f462d4213f_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第二十六条（节选）　法制委员会根据会议审议意见进行修改，提出法规草案表决稿，由主任会议决定提请常务委员会全体会议表决。
决定审批主体
-/
def check_01f462d4213f_26 : Rule := ⟨"法制委员会根据会议审议意见进行修改，提出法规草案表决稿，", "主任会议", .decide, "决定提请常务委员会全体会议表决", false, false⟩
theorem rule_01f462d4213f_26 (e : Evidence) :
    review check_01f462d4213f_26 e = .missing ↔ gap check_01f462d4213f_26 e :=
  gap_iff check_01f462d4213f_26 e
example : tests check_01f462d4213f_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第二十七条（节选）　法制委员会根据会议审议意见进行修改，提出法规草案表决稿，由主任会议决定提请全体会议表决。
决定审批主体
-/
def check_01f462d4213f_27 : Rule := ⟨"法制委员会根据会议审议意见进行修改，提出法规草案表决稿，", "主任会议", .decide, "决定提请全体会议表决", false, false⟩
theorem rule_01f462d4213f_27 (e : Evidence) :
    review check_01f462d4213f_27 e = .missing ↔ gap check_01f462d4213f_27 e :=
  gap_iff check_01f462d4213f_27 e
example : tests check_01f462d4213f_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第九条（节选）　县人民政府所在地镇的总体规划由县人民政府组织编制，
组织实施主体
-/
def check_134f0ac6503e_9 : Rule := ⟨"县人民政府所在地镇的总体规划", "县人民政府", .organize, "组织编制", false, false⟩
theorem rule_134f0ac6503e_9 (e : Evidence) :
    review check_134f0ac6503e_9 e = .missing ↔ gap check_134f0ac6503e_9 e :=
  gap_iff check_134f0ac6503e_9 e
example : tests check_134f0ac6503e_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第十条（节选）　其他镇的控制性详细规划和重要地块的修建性详细规划由镇人民政府根据镇总体规划的要求组织编制，
制定编制主体
-/
def check_134f0ac6503e_10 : Rule := ⟨"其他镇的控制性详细规划和重要地块的修建性详细规划", "镇人民政府根据镇总体规划的要求组织", .prepare, "编制", false, false⟩
theorem rule_134f0ac6503e_10 (e : Evidence) :
    review check_134f0ac6503e_10 e = .missing ↔ gap check_134f0ac6503e_10 e :=
  gap_iff check_134f0ac6503e_10 e
example : tests check_134f0ac6503e_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第十二条（节选）　专项规划由相关行政主管部门组织编制，
组织实施主体
-/
def check_134f0ac6503e_12 : Rule := ⟨"专项规划", "相关行政主管部门", .organize, "组织编制", false, false⟩
theorem rule_134f0ac6503e_12 (e : Evidence) :
    review check_134f0ac6503e_12 e = .missing ↔ gap check_134f0ac6503e_12 e :=
  gap_iff check_134f0ac6503e_12 e
example : tests check_134f0ac6503e_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第十七条（节选）　自建设施供水的，供水设施由用户和管理单位负责维护和管理。
办理管理主体
-/
def check_22bbf3183a68_17 : Rule := ⟨"自建设施供水的，供水设施", "用户和管理单位", .administer, "负责维护和管理", false, false⟩
theorem rule_22bbf3183a68_17 (e : Evidence) :
    review check_22bbf3183a68_17 e = .missing ↔ gap check_22bbf3183a68_17 e :=
  gap_iff check_22bbf3183a68_17 e
example : tests check_22bbf3183a68_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第十九条（节选）　具体办法由市人民政府规定。
制定编制主体
-/
def check_09ed195d39de_19 : Rule := ⟨"具体办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_09ed195d39de_19 (e : Evidence) :
    review check_09ed195d39de_19 e = .missing ↔ gap check_09ed195d39de_19 e :=
  gap_iff check_09ed195d39de_19 e
example : tests check_09ed195d39de_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第三十九条（节选）　城市轨道交通沿线的综合开发规划，由市交通主管部门组织编制，
组织实施主体
-/
def check_eb030e4753ed_39 : Rule := ⟨"城市轨道交通沿线的综合开发规划，", "市交通主管部门", .organize, "组织编制", false, false⟩
theorem rule_eb030e4753ed_39 (e : Evidence) :
    review check_eb030e4753ed_39 e = .missing ↔ gap check_eb030e4753ed_39 e :=
  gap_iff check_eb030e4753ed_39 e
example : tests check_eb030e4753ed_39 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第二十八条（节选）　具体规定由市人民政府制定。
制定编制主体
-/
def check_870b444ca203_28 : Rule := ⟨"具体规定", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_870b444ca203_28 (e : Evidence) :
    review check_870b444ca203_28 e = .missing ↔ gap check_870b444ca203_28 e :=
  gap_iff check_870b444ca203_28 e
example : tests check_870b444ca203_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第三十条（节选）　生态补偿的具体规定，由市人民政府制定。
制定编制主体
-/
def check_870b444ca203_30 : Rule := ⟨"生态补偿的具体规定，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_870b444ca203_30 (e : Evidence) :
    review check_870b444ca203_30 e = .missing ↔ gap check_870b444ca203_30 e :=
  gap_iff check_870b444ca203_30 e
example : tests check_870b444ca203_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第十条（节选）　维修资金专户实际收到的全部增值收益每年分配到分户账，具体办法由市人民政府制定。
制定编制主体
-/
def check_cc57744a5e67_10 : Rule := ⟨"维修资金专户实际收到的全部增值收益每年分配到分户账，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_cc57744a5e67_10 (e : Evidence) :
    review check_cc57744a5e67_10 e = .missing ↔ gap check_cc57744a5e67_10 e :=
  gap_iff check_cc57744a5e67_10 e
example : tests check_cc57744a5e67_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文节选
第七条（节选）　实行业主委员会管理的，由业主委员会负责；
办理管理主体
-/
def check_1ff56ce39906_7 : Rule := ⟨"实行业主委员会管理的，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_1ff56ce39906_7 (e : Evidence) :
    review check_1ff56ce39906_7 e = .missing ↔ gap check_1ff56ce39906_7 e :=
  gap_iff check_1ff56ce39906_7 e
example : tests check_1ff56ce39906_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第十一条（节选）　市人民政府投资的项目，由市人民政府发展和改革行政主管部门审查，
决定审批主体
-/
def check_de214a59729b_11 : Rule := ⟨"市人民政府投资的项目，", "市人民政府发展和改革行政主管部门", .decide, "审查", false, false⟩
theorem rule_de214a59729b_11 (e : Evidence) :
    review check_de214a59729b_11 e = .missing ↔ gap check_de214a59729b_11 e :=
  gap_iff check_de214a59729b_11 e
example : tests check_de214a59729b_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第十一条（节选）　城镇公益性公墓的收费标准由县级以上人民政府价格主管部门核定，
决定审批主体
-/
def check_db227fe0cec8_11 : Rule := ⟨"城镇公益性公墓的收费标准", "县级以上人民政府价格主管部门", .decide, "核定", false, false⟩
theorem rule_db227fe0cec8_11 (e : Evidence) :
    review check_db227fe0cec8_11 e = .missing ↔ gap check_db227fe0cec8_11 e :=
  gap_iff check_db227fe0cec8_11 e
example : tests check_db227fe0cec8_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第二十八条（节选）　奖励、补贴的具体办法，由市人民政府制定并且向社会公布。
制定编制主体
-/
def check_db227fe0cec8_28 : Rule := ⟨"奖励、补贴的具体办法，", "市人民政府", .prepare, "制定并且向社会公布", false, false⟩
theorem rule_db227fe0cec8_28 (e : Evidence) :
    review check_db227fe0cec8_28 e = .missing ↔ gap check_db227fe0cec8_28 e :=
  gap_iff check_db227fe0cec8_28 e
example : tests check_db227fe0cec8_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第十六条（节选）　修复、关闭的区域和最大客流控制人数，由湿地公园管理机构报主管部门确定并且公告。
决定审批主体
-/
def check_c73f9a51d1e1_16 : Rule := ⟨"修复、关闭的区域和最大客流控制人数，", "湿地公园管理机构报主管部门", .decide, "确定并且公告", false, false⟩
theorem rule_c73f9a51d1e1_16 (e : Evidence) :
    review check_c73f9a51d1e1_16 e = .missing ↔ gap check_c73f9a51d1e1_16 e :=
  gap_iff check_c73f9a51d1e1_16 e
example : tests check_c73f9a51d1e1_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第七条（节选）　原有物业实施物业管理，首次业主大会由物业所在地房地产行政主管部门组织召开。
组织实施主体
-/
def check_749d199b07f2_7 : Rule := ⟨"原有物业实施物业管理，首次业主大会", "物业所在地房地产行政主管部门", .organize, "组织召开", false, false⟩
theorem rule_749d199b07f2_7 (e : Evidence) :
    review check_749d199b07f2_7 e = .missing ↔ gap check_749d199b07f2_7 e :=
  gap_iff check_749d199b07f2_7 e
example : tests check_749d199b07f2_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第三条（节选）　环城林带包括第一环城林带、第二环城林带以及其他环城林带，其范围由市人民政府公布。
公告发布主体
-/
def check_3fda07564dcd_3 : Rule := ⟨"环城林带包括第一环城林带、第二环城林带以及其他环城林带，其范围", "市人民政府", .publish, "公布", false, false⟩
theorem rule_3fda07564dcd_3 (e : Evidence) :
    review check_3fda07564dcd_3 e = .missing ↔ gap check_3fda07564dcd_3 e :=
  gap_iff check_3fda07564dcd_3 e
example : tests check_3fda07564dcd_3 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第十条（节选）　本市生态公益林补偿标准由市人民政府规定。
制定编制主体
-/
def check_171765caf3f5_10 : Rule := ⟨"本市生态公益林补偿标准", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_171765caf3f5_10 (e : Evidence) :
    review check_171765caf3f5_10 e = .missing ↔ gap check_171765caf3f5_10 e :=
  gap_iff check_171765caf3f5_10 e
example : tests check_171765caf3f5_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第十六条（节选）　社区服务管理机构主要负责人按照公开推荐、民主选举的方式产生，具体办法由区（市、县）人民政府制定。
制定编制主体
-/
def check_9eca3a134421_16 : Rule := ⟨"社区服务管理机构主要负责人按照公开推荐、民主选举的方式产生，具体办法", "区（市、县）人民政府", .prepare, "制定", false, false⟩
theorem rule_9eca3a134421_16 (e : Evidence) :
    review check_9eca3a134421_16 e = .missing ↔ gap check_9eca3a134421_16 e :=
  gap_iff check_9eca3a134421_16 e
example : tests check_9eca3a134421_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第十七条（节选）　具体办法由区（市、县）人民政府制定。
制定编制主体
-/
def check_9eca3a134421_17 : Rule := ⟨"具体办法", "区（市、县）人民政府", .prepare, "制定", false, false⟩
theorem rule_9eca3a134421_17 (e : Evidence) :
    review check_9eca3a134421_17 e = .missing ↔ gap check_9eca3a134421_17 e :=
  gap_iff check_9eca3a134421_17 e
example : tests check_9eca3a134421_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第九条（节选）　实行林业生态红线、城市绿线和山体保护线管理制度，具体管理办法由市人民政府制定。
制定编制主体
-/
def check_43158a6b936e_9 : Rule := ⟨"实行林业生态红线、城市绿线和山体保护线管理制度，具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_43158a6b936e_9 (e : Evidence) :
    review check_43158a6b936e_9 e = .missing ↔ gap check_43158a6b936e_9 e :=
  gap_iff check_43158a6b936e_9 e
example : tests check_43158a6b936e_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
