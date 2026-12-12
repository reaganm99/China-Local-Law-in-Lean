import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第八条（节选）　常务委员会每届任期的最后一年由常务委员会主任会议提出下一届立法规划建议草案，
制定编制主体
-/
def check_3cb1c0258161_8 : Rule := ⟨"常务委员会每届任期的最后一年", "常务委员会主任会议", .prepare, "提出下一届立法规划建议草案", false, false⟩
theorem rule_3cb1c0258161_8 (e : Evidence) :
    review check_3cb1c0258161_8 e = .missing ↔ gap check_3cb1c0258161_8 e :=
  gap_iff check_3cb1c0258161_8 e
example : tests check_3cb1c0258161_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第五条（节选）　会议召开日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_d46332588422_5 : Rule := ⟨"会议召开日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_d46332588422_5 (e : Evidence) :
    review check_d46332588422_5 e = .missing ↔ gap check_d46332588422_5 e :=
  gap_iff check_d46332588422_5 e
example : tests check_d46332588422_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第四十一条（节选）　各项报告的决议草案，经主席团讨论，由各代表团审议。
决定审批主体
-/
def check_d46332588422_41 : Rule := ⟨"各项报告的决议草案，经主席团讨论，", "各代表团", .decide, "审议", false, false⟩
theorem rule_d46332588422_41 (e : Evidence) :
    review check_d46332588422_41 e = .missing ↔ gap check_d46332588422_41 e :=
  gap_iff check_d46332588422_41 e
example : tests check_d46332588422_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第五十二条（节选）　选举办法由本级人民代表大会决定。
决定审批主体
-/
def check_d46332588422_52 : Rule := ⟨"选举办法", "本级人民代表大会", .decide, "决定", false, false⟩
theorem rule_d46332588422_52 (e : Evidence) :
    review check_d46332588422_52 e = .missing ↔ gap check_d46332588422_52 e :=
  gap_iff check_d46332588422_52 e
example : tests check_d46332588422_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第三十一条（节选）　城镇公共输（配）水主干管线到居民用水户分界点范围内供水设施的更新改造所需资金由市、旗县区财政安排专项资金；
办理管理主体
-/
def check_dd076b7da067_31 : Rule := ⟨"城镇公共输（配）水主干管线到居民用水户分界点范围内供水设施的更新改造所需资金", "市、旗县区财政", .administer, "安排专项资金", false, false⟩
theorem rule_dd076b7da067_31 (e : Evidence) :
    review check_dd076b7da067_31 e = .missing ↔ gap check_dd076b7da067_31 e :=
  gap_iff check_dd076b7da067_31 e
example : tests check_dd076b7da067_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第三十条（节选）　补贴办法由市人民政府制定。
制定编制主体
-/
def check_62d4cfe243e5_30 : Rule := ⟨"补贴办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_62d4cfe243e5_30 (e : Evidence) :
    review check_62d4cfe243e5_30 e = .missing ↔ gap check_62d4cfe243e5_30 e :=
  gap_iff check_62d4cfe243e5_30 e
example : tests check_62d4cfe243e5_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第二十条（节选）　未超过标准的，检测费由用水单位承担。
办理管理主体
-/
def check_17accc1d7e15_20 : Rule := ⟨"未超过标准的，检测费", "用水单位", .administer, "承担", false, false⟩
theorem rule_17accc1d7e15_20 (e : Evidence) :
    review check_17accc1d7e15_20 e = .missing ↔ gap check_17accc1d7e15_20 e :=
  gap_iff check_17accc1d7e15_20 e
example : tests check_17accc1d7e15_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第二十六条（节选）　劳动保障行政部门对用人单位工资支付制度实行分级分类备案管理，具体办法由市劳动保障行政部门制定。
制定编制主体
-/
def check_14d503fd401a_26 : Rule := ⟨"劳动保障行政部门对用人单位工资支付制度实行分级分类备案管理，具体办法", "市劳动保障行政部门", .prepare, "制定", false, false⟩
theorem rule_14d503fd401a_26 (e : Evidence) :
    review check_14d503fd401a_26 e = .missing ↔ gap check_14d503fd401a_26 e :=
  gap_iff check_14d503fd401a_26 e
example : tests check_14d503fd401a_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第五条（节选）　市商业网点行政主管部门与昆都仑区、青山区、东河区、郊区商业网点行政主管部门的管理职权划分，由市人民政府确定。
决定审批主体
-/
def check_16cacf10d39e_5 : Rule := ⟨"市商业网点行政主管部门与昆都仑区、青山区、东河区、郊区商业网点行政主管部门的管理职权划分，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_16cacf10d39e_5 (e : Evidence) :
    review check_16cacf10d39e_5 e = .missing ↔ gap check_16cacf10d39e_5 e :=
  gap_iff check_16cacf10d39e_5 e
example : tests check_16cacf10d39e_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第八条（节选）　规划委员会的组成形式、议事制度等由市人民政府决定。
决定审批主体
-/
def check_4bcc27febdad_8 : Rule := ⟨"规划委员会的组成形式、议事制度等", "市人民政府", .decide, "决定", false, false⟩
theorem rule_4bcc27febdad_8 (e : Evidence) :
    review check_4bcc27febdad_8 e = .missing ↔ gap check_4bcc27febdad_8 e :=
  gap_iff check_4bcc27febdad_8 e
example : tests check_4bcc27febdad_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第十一条（节选）　苏木乡规划、嘎查村庄规划，由苏木乡镇人民政府组织编制，
组织实施主体
-/
def check_4bcc27febdad_11 : Rule := ⟨"苏木乡规划、嘎查村庄规划，", "苏木乡镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_4bcc27febdad_11 (e : Evidence) :
    review check_4bcc27febdad_11 e = .missing ↔ gap check_4bcc27febdad_11 e :=
  gap_iff check_4bcc27febdad_11 e
example : tests check_4bcc27febdad_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第十四条（节选）　城市规划区内城市规划建设用地范围外的镇、苏木规划，由区人民政府依据市城市总体规划组织编制，
制定编制主体
-/
def check_4bcc27febdad_14 : Rule := ⟨"城市规划区内城市规划建设用地范围外的镇、苏木规划，", "区人民政府依据市城市总体规划组织", .prepare, "编制", false, false⟩
theorem rule_4bcc27febdad_14 (e : Evidence) :
    review check_4bcc27febdad_14 e = .missing ↔ gap check_4bcc27febdad_14 e :=
  gap_iff check_4bcc27febdad_14 e
example : tests check_4bcc27febdad_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第二十一条（节选）　具体标准由市人民政府制定。
制定编制主体
-/
def check_4bcc27febdad_21 : Rule := ⟨"具体标准", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_4bcc27febdad_21 (e : Evidence) :
    review check_4bcc27febdad_21 e = .missing ↔ gap check_4bcc27febdad_21 e :=
  gap_iff check_4bcc27febdad_21 e
example : tests check_4bcc27febdad_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第十七条（节选）　房地产开发项目的工程质量责任由房地产开发企业承担。
办理管理主体
-/
def check_8b7e46a3ca14_17 : Rule := ⟨"房地产开发项目的工程质量责任", "房地产开发企业", .administer, "承担", false, false⟩
theorem rule_8b7e46a3ca14_17 (e : Evidence) :
    review check_8b7e46a3ca14_17 e = .missing ↔ gap check_8b7e46a3ca14_17 e :=
  gap_iff check_8b7e46a3ca14_17 e
example : tests check_8b7e46a3ca14_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第十一条（节选）　实行自我管理的住宅小区，由业主委员会负责；
办理管理主体
-/
def check_93474a5f59a9_11 : Rule := ⟨"实行自我管理的住宅小区，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_93474a5f59a9_11 (e : Evidence) :
    review check_93474a5f59a9_11 e = .missing ↔ gap check_93474a5f59a9_11 e :=
  gap_iff check_93474a5f59a9_11 e
example : tests check_93474a5f59a9_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第十四条（节选）　建筑垃圾处理实行联单管理制度，由旗县区人民政府市容环境卫生主管部门负责监督管理。
办理管理主体
-/
def check_93474a5f59a9_14 : Rule := ⟨"建筑垃圾处理实行联单管理制度，", "旗县区人民政府市容环境卫生主管部门", .administer, "负责监督管理", false, false⟩
theorem rule_93474a5f59a9_14 (e : Evidence) :
    review check_93474a5f59a9_14 e = .missing ↔ gap check_93474a5f59a9_14 e :=
  gap_iff check_93474a5f59a9_14 e
example : tests check_93474a5f59a9_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第二十一条（节选）　建设为景观河道的河段，日常管理维护由建设单位负责，
办理管理主体
-/
def check_882f73f9d970_21 : Rule := ⟨"建设为景观河道的河段，日常管理维护", "建设单位", .administer, "负责", false, false⟩
theorem rule_882f73f9d970_21 (e : Evidence) :
    review check_882f73f9d970_21 e = .missing ↔ gap check_882f73f9d970_21 e :=
  gap_iff check_882f73f9d970_21 e
example : tests check_882f73f9d970_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第九条（节选）　联席会议由苏木乡镇人民政府、街道办事处负责召集，
办理管理主体
-/
def check_e2279b50fbf3_9 : Rule := ⟨"联席会议", "苏木乡镇人民政府、街道办事处", .administer, "负责召集", false, false⟩
theorem rule_e2279b50fbf3_9 (e : Evidence) :
    review check_e2279b50fbf3_9 e = .missing ↔ gap check_e2279b50fbf3_9 e :=
  gap_iff check_e2279b50fbf3_9 e
example : tests check_e2279b50fbf3_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文节选
第六条（节选）　实行休牧的区域和期限由旗县区人民政府依法确定。
决定审批主体
-/
def check_c10702ffd8f8_6 : Rule := ⟨"实行休牧的区域和期限", "旗县区人民政府", .decide, "确定", true, false⟩
theorem rule_c10702ffd8f8_6 (e : Evidence) :
    review check_c10702ffd8f8_6 e = .missing ↔ gap check_c10702ffd8f8_6 e :=
  gap_iff check_c10702ffd8f8_6 e
example : tests check_c10702ffd8f8_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第五十条（节选）　不按规定履行优待老年人义务的，由有关主管部门责令改正。
责令改正主体
-/
def check_a54a85d9a01c_50 : Rule := ⟨"不按规定履行优待老年人义务的，", "有关主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_a54a85d9a01c_50 (e : Evidence) :
    review check_a54a85d9a01c_50 e = .missing ↔ gap check_a54a85d9a01c_50 e :=
  gap_iff check_a54a85d9a01c_50 e
example : tests check_a54a85d9a01c_50 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
