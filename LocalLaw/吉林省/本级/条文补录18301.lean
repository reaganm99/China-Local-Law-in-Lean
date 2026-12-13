import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第三条（节选）　凡进入保护区内活动的单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_812a4f9f750c_3 : Rule :=
  ⟨"凡进入保护区内活动的单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_812a4f9f750c_3 (e : Evidence) :
    review check_812a4f9f750c_3 e = .supports ↔ e.scope check_812a4f9f750c_3.lead = .yes ∧
      e.subject check_812a4f9f750c_3.lead = .yes ∧ frameMatches check_812a4f9f750c_3 e = .yes ∧ e.excepted = .no ∧
      found check_812a4f9f750c_3 e true = true ∧ found check_812a4f9f750c_3 e false = false :=
  support_iff check_812a4f9f750c_3 e
example : tests check_812a4f9f750c_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第二条（节选）　凡在吉林向海国家级自然保护区内活动的单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_a52e78b2d8da_2 : Rule :=
  ⟨"凡在吉林向海国家级自然保护区内活动的单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_a52e78b2d8da_2 (e : Evidence) :
    review check_a52e78b2d8da_2 e = .supports ↔ e.scope check_a52e78b2d8da_2.lead = .yes ∧
      e.subject check_a52e78b2d8da_2.lead = .yes ∧ frameMatches check_a52e78b2d8da_2 e = .yes ∧ e.excepted = .no ∧
      found check_a52e78b2d8da_2 e true = true ∧ found check_a52e78b2d8da_2 e false = false :=
  support_iff check_a52e78b2d8da_2 e
example : tests check_a52e78b2d8da_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第十七条（节选）　保护区所在县的公安部门应加强户籍管理，严格控制流入保护区的人口。
单字义务词与主语或事项与履行记录
-/
def check_a52e78b2d8da_17 : Rule :=
  ⟨"保护区所在县的公安部门", .subject, "应加强户籍管理，严格控制流入保护区的人口"⟩
theorem rule_a52e78b2d8da_17 (e : Evidence) :
    review check_a52e78b2d8da_17 e = .supports ↔ e.scope check_a52e78b2d8da_17.lead = .yes ∧
      e.subject check_a52e78b2d8da_17.lead = .yes ∧ frameMatches check_a52e78b2d8da_17 e = .yes ∧ e.excepted = .no ∧
      found check_a52e78b2d8da_17 e true = true ∧ found check_a52e78b2d8da_17 e false = false :=
  support_iff check_a52e78b2d8da_17 e
example : tests check_a52e78b2d8da_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第十条（节选）　主任会议召开的两天前，应将开会的日期、议题通知主任会议组成人员，并送达有关材料。
单字义务词与办理场合与履行记录
-/
def check_896b435b3e96_10 : Rule :=
  ⟨"主任会议召开的两天前，", .event, "应将开会的日期、议题通知主任会议组成人员，并送达有关材料"⟩
theorem rule_896b435b3e96_10 (e : Evidence) :
    review check_896b435b3e96_10 e = .supports ↔ e.scope check_896b435b3e96_10.lead = .yes ∧
      e.subject check_896b435b3e96_10.lead = .yes ∧ frameMatches check_896b435b3e96_10 e = .yes ∧ e.excepted = .no ∧
      found check_896b435b3e96_10 e true = true ∧ found check_896b435b3e96_10 e false = false :=
  support_iff check_896b435b3e96_10 e
example : tests check_896b435b3e96_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第二十七条（节选）　依照前条第一款规定提请的人事任免案，须由提请人或者提请人委托的人员到主任会议作说明；
单字义务词与主语或事项与履行记录
-/
def check_9dd387639822_27 : Rule :=
  ⟨"依照前条第一款规定提请的人事任免案，", .subject, "须由提请人或者提请人委托的人员到主任会议作说明"⟩
theorem rule_9dd387639822_27 (e : Evidence) :
    review check_9dd387639822_27 e = .supports ↔ e.scope check_9dd387639822_27.lead = .yes ∧
      e.subject check_9dd387639822_27.lead = .yes ∧ frameMatches check_9dd387639822_27 e = .yes ∧ e.excepted = .no ∧
      found check_9dd387639822_27 e true = true ∧ found check_9dd387639822_27 e false = false :=
  support_iff check_9dd387639822_27 e
example : tests check_9dd387639822_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第二条（节选）　在本省行政区域内，从事公路的规划、建设、养护、路政管理和监督，以及其他与公路有关的活动，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_7a7bb120f123_2 : Rule :=
  ⟨"在本省行政区域内，从事公路的规划、建设、养护、路政管理和监督，以及其他与公路有关的活动，均", .subject, "须遵守本条例"⟩
theorem rule_7a7bb120f123_2 (e : Evidence) :
    review check_7a7bb120f123_2 e = .supports ↔ e.scope check_7a7bb120f123_2.lead = .yes ∧
      e.subject check_7a7bb120f123_2.lead = .yes ∧ frameMatches check_7a7bb120f123_2 e = .yes ∧ e.excepted = .no ∧
      found check_7a7bb120f123_2 e true = true ∧ found check_7a7bb120f123_2 e false = false :=
  support_iff check_7a7bb120f123_2 e
example : tests check_7a7bb120f123_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第六条（节选）　凡在我省境内，从事与承包合同有关活动的单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_4d9ebb1a4ac5_6 : Rule :=
  ⟨"凡在我省境内，从事与承包合同有关活动的单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_4d9ebb1a4ac5_6 (e : Evidence) :
    review check_4d9ebb1a4ac5_6 e = .supports ↔ e.scope check_4d9ebb1a4ac5_6.lead = .yes ∧
      e.subject check_4d9ebb1a4ac5_6.lead = .yes ∧ frameMatches check_4d9ebb1a4ac5_6 e = .yes ∧ e.excepted = .no ∧
      found check_4d9ebb1a4ac5_6 e true = true ∧ found check_4d9ebb1a4ac5_6 e false = false :=
  support_iff check_4d9ebb1a4ac5_6 e
example : tests check_4d9ebb1a4ac5_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第二十一条（节选）　集体经济组织的重大经营项目及集体资产承包、租赁、联营、股份合作经营，须经集体经济组织成员大会或者成员代表大会讨论通过。
单字义务词与主语或事项与履行记录
-/
def check_4837add5bd72_21 : Rule :=
  ⟨"集体经济组织的重大经营项目及集体资产承包、租赁、联营、股份合作经营，", .subject, "须经集体经济组织成员大会或者成员代表大会讨论通过"⟩
theorem rule_4837add5bd72_21 (e : Evidence) :
    review check_4837add5bd72_21 e = .supports ↔ e.scope check_4837add5bd72_21.lead = .yes ∧
      e.subject check_4837add5bd72_21.lead = .yes ∧ frameMatches check_4837add5bd72_21 e = .yes ∧ e.excepted = .no ∧
      found check_4837add5bd72_21 e true = true ∧ found check_4837add5bd72_21 e false = false :=
  support_iff check_4837add5bd72_21 e
example : tests check_4837add5bd72_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第三条（节选）　在本省行政区域内的用人单位和与之形成劳动关系的劳动者、就业中介服务机构以及劳动保障监督执法活动，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_83574a9fca6b_3 : Rule :=
  ⟨"在本省行政区域内的用人单位和与之形成劳动关系的劳动者、就业中介服务机构以及劳动保障监督执法活动，均", .subject, "须遵守本条例"⟩
theorem rule_83574a9fca6b_3 (e : Evidence) :
    review check_83574a9fca6b_3 e = .supports ↔ e.scope check_83574a9fca6b_3.lead = .yes ∧
      e.subject check_83574a9fca6b_3.lead = .yes ∧ frameMatches check_83574a9fca6b_3 e = .yes ∧ e.excepted = .no ∧
      found check_83574a9fca6b_3 e true = true ∧ found check_83574a9fca6b_3 e false = false :=
  support_iff check_83574a9fca6b_3 e
example : tests check_83574a9fca6b_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第三十五条（节选）　在本行政区域内，一个选区的选民如需到另一个选区参选，选举委员会应将该选民的自然情况和表现向其所到选区选民介绍，并使其与选民见面。
单字义务词与主语或事项与履行记录
-/
def check_b609e7393bec_35 : Rule :=
  ⟨"在本行政区域内，一个选区的选民如需到另一个选区参选，选举委员会", .subject, "应将该选民的自然情况和表现向其所到选区选民介绍，并使其与选民见面"⟩
theorem rule_b609e7393bec_35 (e : Evidence) :
    review check_b609e7393bec_35 e = .supports ↔ e.scope check_b609e7393bec_35.lead = .yes ∧
      e.subject check_b609e7393bec_35.lead = .yes ∧ frameMatches check_b609e7393bec_35 e = .yes ∧ e.excepted = .no ∧
      found check_b609e7393bec_35 e true = true ∧ found check_b609e7393bec_35 e false = false :=
  support_iff check_b609e7393bec_35 e
example : tests check_b609e7393bec_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第四十二条（节选）　选举日期，一般应由不设区的市、市辖区、县、自治县人大常委会或者选举委员会统一确定，选举日从投票日算起一至三天。
单字义务词与主语或事项与履行记录
-/
def check_b609e7393bec_42 : Rule :=
  ⟨"选举日期，一般", .subject, "应由不设区的市、市辖区、县、自治县人大常委会或者选举委员会统一确定，选举日从投票日算起一至三天"⟩
theorem rule_b609e7393bec_42 (e : Evidence) :
    review check_b609e7393bec_42 e = .supports ↔ e.scope check_b609e7393bec_42.lead = .yes ∧
      e.subject check_b609e7393bec_42.lead = .yes ∧ frameMatches check_b609e7393bec_42 e = .yes ∧ e.excepted = .no ∧
      found check_b609e7393bec_42 e true = true ∧ found check_b609e7393bec_42 e false = false :=
  support_iff check_b609e7393bec_42 e
example : tests check_b609e7393bec_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第二条（节选）　凡在本省行政区域内从事城市供热规划、建设、管理、经营的单位及用户，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_1e8b5130c80e_2 : Rule :=
  ⟨"凡在本省行政区域内从事城市供热规划、建设、管理、经营的单位及用户，均", .subject, "须遵守本条例"⟩
theorem rule_1e8b5130c80e_2 (e : Evidence) :
    review check_1e8b5130c80e_2 e = .supports ↔ e.scope check_1e8b5130c80e_2.lead = .yes ∧
      e.subject check_1e8b5130c80e_2.lead = .yes ∧ frameMatches check_1e8b5130c80e_2 e = .yes ∧ e.excepted = .no ∧
      found check_1e8b5130c80e_2 e true = true ∧ found check_1e8b5130c80e_2 e false = false :=
  support_iff check_1e8b5130c80e_2 e
example : tests check_1e8b5130c80e_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第三十八条（节选）　清理事故现场和恢复生产，须经政府组织的事故调查组确认，在不影响事故调查和发生事故危险已经排除的情况下进行。
单字义务词与主语或事项与履行记录
-/
def check_6661b50fcd3a_38 : Rule :=
  ⟨"清理事故现场和恢复生产，", .subject, "须经政府组织的事故调查组确认，在不影响事故调查和发生事故危险已经排除的情况下进行"⟩
theorem rule_6661b50fcd3a_38 (e : Evidence) :
    review check_6661b50fcd3a_38 e = .supports ↔ e.scope check_6661b50fcd3a_38.lead = .yes ∧
      e.subject check_6661b50fcd3a_38.lead = .yes ∧ frameMatches check_6661b50fcd3a_38 e = .yes ∧ e.excepted = .no ∧
      found check_6661b50fcd3a_38 e true = true ∧ found check_6661b50fcd3a_38 e false = false :=
  support_iff check_6661b50fcd3a_38 e
example : tests check_6661b50fcd3a_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第二条（节选）　在本省行政区域内从事与促进就业有关的活动，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_e90f7417c287_2 : Rule :=
  ⟨"在本省行政区域内从事与促进就业有关的活动，均", .subject, "须遵守本条例"⟩
theorem rule_e90f7417c287_2 (e : Evidence) :
    review check_e90f7417c287_2 e = .supports ↔ e.scope check_e90f7417c287_2.lead = .yes ∧
      e.subject check_e90f7417c287_2.lead = .yes ∧ frameMatches check_e90f7417c287_2 e = .yes ∧ e.excepted = .no ∧
      found check_e90f7417c287_2 e true = true ∧ found check_e90f7417c287_2 e false = false :=
  support_iff check_e90f7417c287_2 e
example : tests check_e90f7417c287_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第四条（节选）　凡在本省行政区域内的单位和个人均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_6af593f55ae3_4 : Rule :=
  ⟨"凡在本省行政区域内的单位和个人均", .subject, "应遵守本条例"⟩
theorem rule_6af593f55ae3_4 (e : Evidence) :
    review check_6af593f55ae3_4 e = .supports ↔ e.scope check_6af593f55ae3_4.lead = .yes ∧
      e.subject check_6af593f55ae3_4.lead = .yes ∧ frameMatches check_6af593f55ae3_4 e = .yes ∧ e.excepted = .no ∧
      found check_6af593f55ae3_4 e true = true ∧ found check_6af593f55ae3_4 e false = false :=
  support_iff check_6af593f55ae3_4 e
example : tests check_6af593f55ae3_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第二十条（节选）　性病患者或疑似性病患者，应及时到性病防治机构进行诊断和治疗。
单字义务词与主语或事项与履行记录
-/
def check_6af593f55ae3_20 : Rule :=
  ⟨"性病患者或疑似性病患者，", .subject, "应及时到性病防治机构进行诊断和治疗"⟩
theorem rule_6af593f55ae3_20 (e : Evidence) :
    review check_6af593f55ae3_20 e = .supports ↔ e.scope check_6af593f55ae3_20.lead = .yes ∧
      e.subject check_6af593f55ae3_20.lead = .yes ∧ frameMatches check_6af593f55ae3_20 e = .yes ∧ e.excepted = .no ∧
      found check_6af593f55ae3_20 e true = true ∧ found check_6af593f55ae3_20 e false = false :=
  support_iff check_6af593f55ae3_20 e
example : tests check_6af593f55ae3_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第二十一条（节选）　艾滋病患者应在卫生行政部门指定的场所隔离治疗。
单字义务词与主语或事项与履行记录
-/
def check_6af593f55ae3_21 : Rule :=
  ⟨"艾滋病患者", .subject, "应在卫生行政部门指定的场所隔离治疗"⟩
theorem rule_6af593f55ae3_21 (e : Evidence) :
    review check_6af593f55ae3_21 e = .supports ↔ e.scope check_6af593f55ae3_21.lead = .yes ∧
      e.subject check_6af593f55ae3_21.lead = .yes ∧ frameMatches check_6af593f55ae3_21 e = .yes ∧ e.excepted = .no ∧
      found check_6af593f55ae3_21 e true = true ∧ found check_6af593f55ae3_21 e false = false :=
  support_iff check_6af593f55ae3_21 e
example : tests check_6af593f55ae3_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第十九条（节选）　考古发掘中的重大发现，须由省人民政府文物行政部门或者其确定的单位对外公布。
单字义务词与主语或事项与履行记录
-/
def check_79b0a8d5c013_19 : Rule :=
  ⟨"考古发掘中的重大发现，", .subject, "须由省人民政府文物行政部门或者其确定的单位对外公布"⟩
theorem rule_79b0a8d5c013_19 (e : Evidence) :
    review check_79b0a8d5c013_19 e = .supports ↔ e.scope check_79b0a8d5c013_19.lead = .yes ∧
      e.subject check_79b0a8d5c013_19.lead = .yes ∧ frameMatches check_79b0a8d5c013_19 e = .yes ∧ e.excepted = .no ∧
      found check_79b0a8d5c013_19 e true = true ∧ found check_79b0a8d5c013_19 e false = false :=
  support_iff check_79b0a8d5c013_19 e
example : tests check_79b0a8d5c013_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第十二条（节选）　公办学校危险房屋的拆除，须经技术部门检查鉴定，并报上级教育行政部门或学校主管部门备案。
单字义务词与主语或事项与履行记录
-/
def check_de1b0fa35d92_12 : Rule :=
  ⟨"公办学校危险房屋的拆除，", .subject, "须经技术部门检查鉴定，并报上级教育行政部门或学校主管部门备案"⟩
theorem rule_de1b0fa35d92_12 (e : Evidence) :
    review check_de1b0fa35d92_12 e = .supports ↔ e.scope check_de1b0fa35d92_12.lead = .yes ∧
      e.subject check_de1b0fa35d92_12.lead = .yes ∧ frameMatches check_de1b0fa35d92_12 e = .yes ∧ e.excepted = .no ∧
      found check_de1b0fa35d92_12 e true = true ∧ found check_de1b0fa35d92_12 e false = false :=
  support_iff check_de1b0fa35d92_12 e
example : tests check_de1b0fa35d92_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第二十三条（节选）　林区村民委员会、国营企业事业等单位，应建立基层护林防火组织，配备专职或兼职护林员，划定森林保护责任区，订立护林防火公约，落实责任制，切实保护好森林资源。
单字义务词与主语或事项与履行记录
-/
def check_686679d1da66_23 : Rule :=
  ⟨"林区村民委员会、国营企业事业等单位，", .subject, "应建立基层护林防火组织，配备专职或兼职护林员，划定森林保护责任区，订立护林防火公约，落实责任制，切实保护好森林资源"⟩
theorem rule_686679d1da66_23 (e : Evidence) :
    review check_686679d1da66_23 e = .supports ↔ e.scope check_686679d1da66_23.lead = .yes ∧
      e.subject check_686679d1da66_23.lead = .yes ∧ frameMatches check_686679d1da66_23 e = .yes ∧ e.excepted = .no ∧
      found check_686679d1da66_23 e true = true ∧ found check_686679d1da66_23 e false = false :=
  support_iff check_686679d1da66_23 e
example : tests check_686679d1da66_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第二条（节选）　本省行政区域内与母婴保健有关的组织和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_ef929c25537b_2 : Rule :=
  ⟨"本省行政区域内与母婴保健有关的组织和个人，均", .subject, "须遵守本条例"⟩
theorem rule_ef929c25537b_2 (e : Evidence) :
    review check_ef929c25537b_2 e = .supports ↔ e.scope check_ef929c25537b_2.lead = .yes ∧
      e.subject check_ef929c25537b_2.lead = .yes ∧ frameMatches check_ef929c25537b_2 e = .yes ∧ e.excepted = .no ∧
      found check_ef929c25537b_2 e true = true ∧ found check_ef929c25537b_2 e false = false :=
  support_iff check_ef929c25537b_2 e
example : tests check_ef929c25537b_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第二条（节选）　凡在本省行政区域内从事气象探测、气象预报、气象灾害防御、气候资源利用、气象科学研究、气象信息的发布和传播以及其他气象活动，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_9f629c603d43_2 : Rule :=
  ⟨"凡在本省行政区域内从事气象探测、气象预报、气象灾害防御、气候资源利用、气象科学研究、气象信息的发布和传播以及其他气象活动，均", .subject, "须遵守本条例"⟩
theorem rule_9f629c603d43_2 (e : Evidence) :
    review check_9f629c603d43_2 e = .supports ↔ e.scope check_9f629c603d43_2.lead = .yes ∧
      e.subject check_9f629c603d43_2.lead = .yes ∧ frameMatches check_9f629c603d43_2 e = .yes ∧ e.excepted = .no ∧
      found check_9f629c603d43_2 e true = true ∧ found check_9f629c603d43_2 e false = false :=
  support_iff check_9f629c603d43_2 e
example : tests check_9f629c603d43_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第六条（节选）　矿产资源储量须由取得相应资格的机构或者专家评审。
单字义务词与主语或事项与履行记录
-/
def check_958672ca2485_6 : Rule :=
  ⟨"矿产资源储量", .subject, "须由取得相应资格的机构或者专家评审"⟩
theorem rule_958672ca2485_6 (e : Evidence) :
    review check_958672ca2485_6 e = .supports ↔ e.scope check_958672ca2485_6.lead = .yes ∧
      e.subject check_958672ca2485_6.lead = .yes ∧ frameMatches check_958672ca2485_6 e = .yes ∧ e.excepted = .no ∧
      found check_958672ca2485_6 e true = true ∧ found check_958672ca2485_6 e false = false :=
  support_iff check_958672ca2485_6 e
example : tests check_958672ca2485_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第二十五条（节选）　探矿权人或采矿权人提供评审、备案资料弄虚作假的，所造成后果由其自行承担，给他人造成经济损失的，应予以赔偿。
单字义务词与前件与履行记录
-/
def check_958672ca2485_25 : Rule :=
  ⟨"探矿权人或采矿权人提供评审、备案资料弄虚作假的，所造成后果由其自行承担，给他人造成经济损失的，", .condition, "应予以赔偿"⟩
theorem rule_958672ca2485_25 (e : Evidence) :
    review check_958672ca2485_25 e = .supports ↔ e.scope check_958672ca2485_25.lead = .yes ∧
      e.subject check_958672ca2485_25.lead = .yes ∧ frameMatches check_958672ca2485_25 e = .yes ∧ e.excepted = .no ∧
      found check_958672ca2485_25 e true = true ∧ found check_958672ca2485_25 e false = false :=
  support_iff check_958672ca2485_25 e
example : tests check_958672ca2485_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第二条（节选）　凡在本省行政区域内进行矿产资源勘查、开采和管理活动的有关单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_14d6367da2ce_2 : Rule :=
  ⟨"凡在本省行政区域内进行矿产资源勘查、开采和管理活动的有关单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_14d6367da2ce_2 (e : Evidence) :
    review check_14d6367da2ce_2 e = .supports ↔ e.scope check_14d6367da2ce_2.lead = .yes ∧
      e.subject check_14d6367da2ce_2.lead = .yes ∧ frameMatches check_14d6367da2ce_2 e = .yes ∧ e.excepted = .no ∧
      found check_14d6367da2ce_2 e true = true ∧ found check_14d6367da2ce_2 e false = false :=
  support_iff check_14d6367da2ce_2 e
example : tests check_14d6367da2ce_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第六条（节选）　各部门、各单位和有法定植树义务的公民，都应在当地人民政府的统一领导下，参加绿化活动，完成绿化任务。
单字义务词与主语或事项与履行记录
-/
def check_7d0bac280339_6 : Rule :=
  ⟨"各部门、各单位和有法定植树义务的公民，都", .subject, "应在当地人民政府的统一领导下，参加绿化活动，完成绿化任务"⟩
theorem rule_7d0bac280339_6 (e : Evidence) :
    review check_7d0bac280339_6 e = .supports ↔ e.scope check_7d0bac280339_6.lead = .yes ∧
      e.subject check_7d0bac280339_6.lead = .yes ∧ frameMatches check_7d0bac280339_6 e = .yes ∧ e.excepted = .no ∧
      found check_7d0bac280339_6 e true = true ∧ found check_7d0bac280339_6 e false = false :=
  support_iff check_7d0bac280339_6 e
example : tests check_7d0bac280339_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第六条（节选）　自然保护区总体发展规划应纳入本省国民经济和社会发展计划。
单字义务词与主语或事项与履行记录
-/
def check_28637dc7c46c_6 : Rule :=
  ⟨"自然保护区总体发展规划", .subject, "应纳入本省国民经济和社会发展计划"⟩
theorem rule_28637dc7c46c_6 (e : Evidence) :
    review check_28637dc7c46c_6 e = .supports ↔ e.scope check_28637dc7c46c_6.lead = .yes ∧
      e.subject check_28637dc7c46c_6.lead = .yes ∧ frameMatches check_28637dc7c46c_6 e = .yes ∧ e.excepted = .no ∧
      found check_28637dc7c46c_6 e true = true ∧ found check_28637dc7c46c_6 e false = false :=
  support_iff check_28637dc7c46c_6 e
example : tests check_28637dc7c46c_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第十条（节选）　省级、市级、县级自然保护区的撤销及其性质、范围、界线的调整或者改变，应经省人民政府批准，并报国务院环境保护行政主管部门和国务院有关自然保护区行政主管部门备案。
单字义务词与主语或事项与履行记录
-/
def check_28637dc7c46c_10 : Rule :=
  ⟨"省级、市级、县级自然保护区的撤销及其性质、范围、界线的调整或者改变，", .subject, "应经省人民政府批准，并报国务院环境保护行政主管部门和国务院有关自然保护区行政主管部门备案"⟩
theorem rule_28637dc7c46c_10 (e : Evidence) :
    review check_28637dc7c46c_10 e = .supports ↔ e.scope check_28637dc7c46c_10.lead = .yes ∧
      e.subject check_28637dc7c46c_10.lead = .yes ∧ frameMatches check_28637dc7c46c_10 e = .yes ∧ e.excepted = .no ∧
      found check_28637dc7c46c_10 e true = true ∧ found check_28637dc7c46c_10 e false = false :=
  support_iff check_28637dc7c46c_10 e
example : tests check_28637dc7c46c_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第二十八条（节选）　自然保护区管理人员滥用职权、玩忽职守，徇私舞弊，应由其所在单位和上级机关给予行政处分；
单字义务词与主语或事项与履行记录
-/
def check_28637dc7c46c_28 : Rule :=
  ⟨"自然保护区管理人员滥用职权、玩忽职守，徇私舞弊，", .subject, "应由其所在单位和上级机关给予行政处分"⟩
theorem rule_28637dc7c46c_28 (e : Evidence) :
    review check_28637dc7c46c_28 e = .supports ↔ e.scope check_28637dc7c46c_28.lead = .yes ∧
      e.subject check_28637dc7c46c_28.lead = .yes ∧ frameMatches check_28637dc7c46c_28 e = .yes ∧ e.excepted = .no ∧
      found check_28637dc7c46c_28 e true = true ∧ found check_28637dc7c46c_28 e false = false :=
  support_iff check_28637dc7c46c_28 e
example : tests check_28637dc7c46c_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第七条（节选）　经营者用于贸易结算，并列入《实施强制管理的计量器具目录》的计量器具，安装使用前须经法定计量检定机构（含授权机构）进行检定，并加贴检定标记。
单字义务词与主语或事项与履行记录
-/
def check_b7724ec948d2_7 : Rule :=
  ⟨"经营者用于贸易结算，并列入《实施强制管理的计量器具目录》的计量器具，安装使用前", .subject, "须经法定计量检定机构（含授权机构）进行检定，并加贴检定标记"⟩
theorem rule_b7724ec948d2_7 (e : Evidence) :
    review check_b7724ec948d2_7 e = .supports ↔ e.scope check_b7724ec948d2_7.lead = .yes ∧
      e.subject check_b7724ec948d2_7.lead = .yes ∧ frameMatches check_b7724ec948d2_7 e = .yes ∧ e.excepted = .no ∧
      found check_b7724ec948d2_7 e true = true ∧ found check_b7724ec948d2_7 e false = false :=
  support_iff check_b7724ec948d2_7 e
example : tests check_b7724ec948d2_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第二十四条（节选）　有防汛任务的城市人民政府，在编制城市建设总体规划时，应将防汛规划纳入其总体规划中，并严格组织实施。
单字义务词与办理场合与履行记录
-/
def check_b7f3355d82a7_24 : Rule :=
  ⟨"有防汛任务的城市人民政府，在编制城市建设总体规划时，", .event, "应将防汛规划纳入其总体规划中，并严格组织实施"⟩
theorem rule_b7f3355d82a7_24 (e : Evidence) :
    review check_b7f3355d82a7_24 e = .supports ↔ e.scope check_b7f3355d82a7_24.lead = .yes ∧
      e.subject check_b7f3355d82a7_24.lead = .yes ∧ frameMatches check_b7f3355d82a7_24 e = .yes ∧ e.excepted = .no ∧
      found check_b7f3355d82a7_24 e true = true ∧ found check_b7f3355d82a7_24 e false = false :=
  support_iff check_b7f3355d82a7_24 e
example : tests check_b7f3355d82a7_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第二条（节选）　凡在本省行政区域内从事矿泉水勘查评价、鉴定、开采、保护的单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_c29aecaf7aab_2 : Rule :=
  ⟨"凡在本省行政区域内从事矿泉水勘查评价、鉴定、开采、保护的单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_c29aecaf7aab_2 (e : Evidence) :
    review check_c29aecaf7aab_2 e = .supports ↔ e.scope check_c29aecaf7aab_2.lead = .yes ∧
      e.subject check_c29aecaf7aab_2.lead = .yes ∧ frameMatches check_c29aecaf7aab_2 e = .yes ∧ e.excepted = .no ∧
      found check_c29aecaf7aab_2 e true = true ∧ found check_c29aecaf7aab_2 e false = false :=
  support_iff check_c29aecaf7aab_2 e
example : tests check_c29aecaf7aab_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第二十二条（节选）　合作区内企业，应依法采取必要的劳动保护措施，保证职工在安全和卫生的条件下工作。
单字义务词与主语或事项与履行记录
-/
def check_5f28983519d0_22 : Rule :=
  ⟨"合作区内企业，", .subject, "应依法采取必要的劳动保护措施，保证职工在安全和卫生的条件下工作"⟩
theorem rule_5f28983519d0_22 (e : Evidence) :
    review check_5f28983519d0_22 e = .supports ↔ e.scope check_5f28983519d0_22.lead = .yes ∧
      e.subject check_5f28983519d0_22.lead = .yes ∧ frameMatches check_5f28983519d0_22 e = .yes ∧ e.excepted = .no ∧
      found check_5f28983519d0_22 e true = true ∧ found check_5f28983519d0_22 e false = false :=
  support_iff check_5f28983519d0_22 e
example : tests check_5f28983519d0_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第十五条（节选）　开发区内的外商投资企业实行本企业工资标准的，应保留中方劳动者档案工资。
单字义务词与前件与履行记录
-/
def check_c55ebd8bb030_15 : Rule :=
  ⟨"开发区内的外商投资企业实行本企业工资标准的，", .condition, "应保留中方劳动者档案工资"⟩
theorem rule_c55ebd8bb030_15 (e : Evidence) :
    review check_c55ebd8bb030_15 e = .supports ↔ e.scope check_c55ebd8bb030_15.lead = .yes ∧
      e.subject check_c55ebd8bb030_15.lead = .yes ∧ frameMatches check_c55ebd8bb030_15 e = .yes ∧ e.excepted = .no ∧
      found check_c55ebd8bb030_15 e true = true ∧ found check_c55ebd8bb030_15 e false = false :=
  support_iff check_c55ebd8bb030_15 e
example : tests check_c55ebd8bb030_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第六条（节选）　开发区应为投资者提供良好的基础设施、服务设施和法律、信息咨询服务。
单字义务词与主语或事项与履行记录
-/
def check_5cb5a7048bcc_6 : Rule :=
  ⟨"开发区", .subject, "应为投资者提供良好的基础设施、服务设施和法律、信息咨询服务"⟩
theorem rule_5cb5a7048bcc_6 (e : Evidence) :
    review check_5cb5a7048bcc_6 e = .supports ↔ e.scope check_5cb5a7048bcc_6.lead = .yes ∧
      e.subject check_5cb5a7048bcc_6.lead = .yes ∧ frameMatches check_5cb5a7048bcc_6 e = .yes ∧ e.excepted = .no ∧
      found check_5cb5a7048bcc_6 e true = true ∧ found check_5cb5a7048bcc_6 e false = false :=
  support_iff check_5cb5a7048bcc_6 e
example : tests check_5cb5a7048bcc_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第二十条（节选）　开发区内经管委会批准登记注册的企业应设立独立会计帐簿，实行独立核算，并按规定向开发区财政、税务、外汇管理等有关部门和银行报送会计报表，接受其监督。
单字义务词与主语或事项与履行记录
-/
def check_5cb5a7048bcc_20 : Rule :=
  ⟨"开发区内经管委会批准登记注册的企业", .subject, "应设立独立会计帐簿，实行独立核算，并按规定向开发区财政、税务、外汇管理等有关部门和银行报送会计报表，接受其监督"⟩
theorem rule_5cb5a7048bcc_20 (e : Evidence) :
    review check_5cb5a7048bcc_20 e = .supports ↔ e.scope check_5cb5a7048bcc_20.lead = .yes ∧
      e.subject check_5cb5a7048bcc_20.lead = .yes ∧ frameMatches check_5cb5a7048bcc_20 e = .yes ∧ e.excepted = .no ∧
      found check_5cb5a7048bcc_20 e true = true ∧ found check_5cb5a7048bcc_20 e false = false :=
  support_iff check_5cb5a7048bcc_20 e
example : tests check_5cb5a7048bcc_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
