import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第十一条（节选）　如机构名称改变且业务范围调整的，须提请重新任命。
单字义务词与前件与履行记录
-/
def check_68a99bfa92ab_11 : Rule :=
  ⟨"如机构名称改变且业务范围调整的，", .condition, "须提请重新任命"⟩
theorem rule_68a99bfa92ab_11 (e : Evidence) :
    review check_68a99bfa92ab_11 e = .supports ↔ e.scope check_68a99bfa92ab_11.lead = .yes ∧
      e.subject check_68a99bfa92ab_11.lead = .yes ∧ frameMatches check_68a99bfa92ab_11 e = .yes ∧ e.excepted = .no ∧
      found check_68a99bfa92ab_11 e true = true ∧ found check_68a99bfa92ab_11 e false = false :=
  support_iff check_68a99bfa92ab_11 e
example : tests check_68a99bfa92ab_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第八条（节选）　办案单位收到举报案件后，应在六个月内将处理结果告知署名举报人和举报机构。
单字义务词与办理场合与履行记录
-/
def check_f69ec1744fd5_8 : Rule :=
  ⟨"办案单位收到举报案件后，", .event, "应在六个月内将处理结果告知署名举报人和举报机构"⟩
theorem rule_f69ec1744fd5_8 (e : Evidence) :
    review check_f69ec1744fd5_8 e = .supports ↔ e.scope check_f69ec1744fd5_8.lead = .yes ∧
      e.subject check_f69ec1744fd5_8.lead = .yes ∧ frameMatches check_f69ec1744fd5_8 e = .yes ∧ e.excepted = .no ∧
      found check_f69ec1744fd5_8 e true = true ∧ found check_f69ec1744fd5_8 e false = false :=
  support_iff check_f69ec1744fd5_8 e
example : tests check_f69ec1744fd5_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第十六条（节选）　工程建设项目除商业区、居住区外，确因特殊原因不能按照绿化规划进行绿化建设的，须经城市绿化行政主管部门批准。
单字义务词与前件与履行记录
-/
def check_b31bf001f97b_16 : Rule :=
  ⟨"工程建设项目除商业区、居住区外，确因特殊原因不能按照绿化规划进行绿化建设的，", .condition, "须经城市绿化行政主管部门批准"⟩
theorem rule_b31bf001f97b_16 (e : Evidence) :
    review check_b31bf001f97b_16 e = .supports ↔ e.scope check_b31bf001f97b_16.lead = .yes ∧
      e.subject check_b31bf001f97b_16.lead = .yes ∧ frameMatches check_b31bf001f97b_16 e = .yes ∧ e.excepted = .no ∧
      found check_b31bf001f97b_16 e true = true ∧ found check_b31bf001f97b_16 e false = false :=
  support_iff check_b31bf001f97b_16 e
example : tests check_b31bf001f97b_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第三十三条（节选）　选区选举工作领导小组汇总本选区推荐出的代表候选人名单和代表候选人情况，报该级选举委员会，选举委员会应于选举日的十五日前按选区公布代表候选人名单及代表候选人的基本情况。
单字义务词与主语或事项与履行记录
-/
def check_da67b11b6fa3_33 : Rule :=
  ⟨"选区选举工作领导小组汇总本选区推荐出的代表候选人名单和代表候选人情况，报该级选举委员会，选举委员会", .subject, "应于选举日的十五日前按选区公布代表候选人名单及代表候选人的基本情况"⟩
theorem rule_da67b11b6fa3_33 (e : Evidence) :
    review check_da67b11b6fa3_33 e = .supports ↔ e.scope check_da67b11b6fa3_33.lead = .yes ∧
      e.subject check_da67b11b6fa3_33.lead = .yes ∧ frameMatches check_da67b11b6fa3_33 e = .yes ∧ e.excepted = .no ∧
      found check_da67b11b6fa3_33 e true = true ∧ found check_da67b11b6fa3_33 e false = false :=
  support_iff check_da67b11b6fa3_33 e
example : tests check_da67b11b6fa3_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第五十五条（节选）　罢免县级和乡级人民代表大会代表，须经原选区过半数的选民通过。
单字义务词与主语或事项与履行记录
-/
def check_da67b11b6fa3_55 : Rule :=
  ⟨"罢免县级和乡级人民代表大会代表，", .subject, "须经原选区过半数的选民通过"⟩
theorem rule_da67b11b6fa3_55 (e : Evidence) :
    review check_da67b11b6fa3_55 e = .supports ↔ e.scope check_da67b11b6fa3_55.lead = .yes ∧
      e.subject check_da67b11b6fa3_55.lead = .yes ∧ frameMatches check_da67b11b6fa3_55 e = .yes ∧ e.excepted = .no ∧
      found check_da67b11b6fa3_55 e true = true ∧ found check_da67b11b6fa3_55 e false = false :=
  support_iff check_da67b11b6fa3_55 e
example : tests check_da67b11b6fa3_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第二条（节选）　凡在本自治区行政区域内依法批准的矿区范围从事矿产资源勘探、设计、建设、生产、开采、闭坑和对矿山安全进行监督、管理的单位和个人，均须遵守本办法。
单字义务词与主语或事项与履行记录
-/
def check_0e915245e41b_2 : Rule :=
  ⟨"凡在本自治区行政区域内依法批准的矿区范围从事矿产资源勘探、设计、建设、生产、开采、闭坑和对矿山安全进行监督、管理的单位和个人，均", .subject, "须遵守本办法"⟩
theorem rule_0e915245e41b_2 (e : Evidence) :
    review check_0e915245e41b_2 e = .supports ↔ e.scope check_0e915245e41b_2.lead = .yes ∧
      e.subject check_0e915245e41b_2.lead = .yes ∧ frameMatches check_0e915245e41b_2 e = .yes ∧ e.excepted = .no ∧
      found check_0e915245e41b_2 e true = true ∧ found check_0e915245e41b_2 e false = false :=
  support_iff check_0e915245e41b_2 e
example : tests check_0e915245e41b_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第四条（节选）　凡自治区境内的国家机关、社会团体、企业事业单位、其他组织和公民，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_1563c21dc89d_4 : Rule :=
  ⟨"凡自治区境内的国家机关、社会团体、企业事业单位、其他组织和公民，均", .subject, "须遵守本条例"⟩
theorem rule_1563c21dc89d_4 (e : Evidence) :
    review check_1563c21dc89d_4 e = .supports ↔ e.scope check_1563c21dc89d_4.lead = .yes ∧
      e.subject check_1563c21dc89d_4.lead = .yes ∧ frameMatches check_1563c21dc89d_4 e = .yes ∧ e.excepted = .no ∧
      found check_1563c21dc89d_4 e true = true ∧ found check_1563c21dc89d_4 e false = false :=
  support_iff check_1563c21dc89d_4 e
example : tests check_1563c21dc89d_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第十五条（节选）　城镇暂住人员在申办暂住证和外来人员就业证时，须向公安、劳动和社会保障部门出示结核病防治机构或者医疗保健机构出具的结核病预防性体检证明。
单字义务词与办理场合与履行记录
-/
def check_2e395d601de4_15 : Rule :=
  ⟨"城镇暂住人员在申办暂住证和外来人员就业证时，", .event, "须向公安、劳动和社会保障部门出示结核病防治机构或者医疗保健机构出具的结核病预防性体检证明"⟩
theorem rule_2e395d601de4_15 (e : Evidence) :
    review check_2e395d601de4_15 e = .supports ↔ e.scope check_2e395d601de4_15.lead = .yes ∧
      e.subject check_2e395d601de4_15.lead = .yes ∧ frameMatches check_2e395d601de4_15 e = .yes ∧ e.excepted = .no ∧
      found check_2e395d601de4_15 e true = true ∧ found check_2e395d601de4_15 e false = false :=
  support_iff check_2e395d601de4_15 e
example : tests check_2e395d601de4_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
