import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第十二条（节选）　本市仲裁机构自主建立适应仲裁业务发展、具有国际竞争力的仲裁员报酬体系。
制度建设动作核对
-/
def check_30f6a0731878_12 : Rule :=
  ⟨"本市仲裁机构自主", .stated, "", .establish, none, "适应仲裁业务发展、具有国际竞争力的仲裁员报酬体系"⟩
theorem rule_30f6a0731878_12 (e : Evidence) :
    review check_30f6a0731878_12 e = .matched ↔ confirmed check_30f6a0731878_12 e :=
  matched_iff check_30f6a0731878_12 e
example : tests check_30f6a0731878_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第十三条（节选）　本市仲裁机构自主实行符合国情、接轨国际、适应发展的仲裁等服务收费制度，
制度运行与推行核对
-/
def check_30f6a0731878_13 : Rule :=
  ⟨"本市仲裁机构自主", .stated, "", .operate, none, "符合国情、接轨国际、适应发展的仲裁等服务收费制度"⟩
theorem rule_30f6a0731878_13 (e : Evidence) :
    review check_30f6a0731878_13 e = .matched ↔ confirmed check_30f6a0731878_13 e :=
  matched_iff check_30f6a0731878_13 e
example : tests check_30f6a0731878_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第十一条（节选）　知识城办理行政审批事项实行一站式受理、集中审批、限时办结、跟踪服务等制度。
制度运行与推行核对
-/
def check_49c462488d24_11 : Rule :=
  ⟨"知识城办理行政审批事项", .stated, "", .operate, none, "一站式受理、集中审批、限时办结、跟踪服务等制度"⟩
theorem rule_49c462488d24_11 (e : Evidence) :
    review check_49c462488d24_11 e = .matched ↔ confirmed check_49c462488d24_11 e :=
  matched_iff check_49c462488d24_11 e
example : tests check_49c462488d24_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第二条（节选）　公园实行名录和分类、分级管理。
制度运行与推行核对
-/
def check_7f49e8eb3eca_2 : Rule :=
  ⟨"公园", .stated, "", .operate, none, "名录和分类、分级管理"⟩
theorem rule_7f49e8eb3eca_2 (e : Evidence) :
    review check_7f49e8eb3eca_2 e = .matched ↔ confirmed check_7f49e8eb3eca_2 e :=
  matched_iff check_7f49e8eb3eca_2 e
example : tests check_7f49e8eb3eca_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第七十条（节选）　本市实施养老服务市场失信惩戒机制，
制度运行与推行核对
-/
def check_9082bdd79955_70 : Rule :=
  ⟨"本市", .stated, "", .implement, none, "养老服务市场失信惩戒机制"⟩
theorem rule_9082bdd79955_70 (e : Evidence) :
    review check_9082bdd79955_70 e = .matched ↔ confirmed check_9082bdd79955_70 e :=
  matched_iff check_9082bdd79955_70 e
example : tests check_9082bdd79955_70 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第十二条（节选）　南沙新区管理机构办理行政审批事项实行一站式受理、集中审批、限时办结、跟踪服务等制度。
制度运行与推行核对
-/
def check_2779f59e98d6_12 : Rule :=
  ⟨"南沙新区管理机构办理行政审批事项", .stated, "", .operate, none, "一站式受理、集中审批、限时办结、跟踪服务等制度"⟩
theorem rule_2779f59e98d6_12 (e : Evidence) :
    review check_2779f59e98d6_12 e = .matched ↔ confirmed check_2779f59e98d6_12 e :=
  matched_iff check_2779f59e98d6_12 e
example : tests check_2779f59e98d6_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第六十七条（节选）　本市推行责任规划师制度，
制度运行与推行核对
-/
def check_394abda6a156_67 : Rule :=
  ⟨"本市", .stated, "", .promote, none, "责任规划师制度"⟩
theorem rule_394abda6a156_67 (e : Evidence) :
    review check_394abda6a156_67 e = .matched ↔ confirmed check_394abda6a156_67 e :=
  matched_iff check_394abda6a156_67 e
example : tests check_394abda6a156_67 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第七十七条（节选）　常务委员会与市人民政府建立立法工作专班制度，
制度建设动作核对
-/
def check_c864b564e634_77 : Rule :=
  ⟨"常务委员会与市人民政府", .stated, "", .establish, none, "立法工作专班制度"⟩
theorem rule_c864b564e634_77 (e : Evidence) :
    review check_c864b564e634_77 e = .matched ↔ confirmed check_c864b564e634_77 e :=
  matched_iff check_c864b564e634_77 e
example : tests check_c864b564e634_77 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第二十三条（节选）　工会建立健全联系广泛、服务职工的工会工作体系，
制度建立和完善分项核对
-/
def check_74b8b6e1b7e0_23 : Rule :=
  ⟨"工会", .stated, "", .establish, (some .strengthen), "联系广泛、服务职工的工会工作体系"⟩
theorem rule_74b8b6e1b7e0_23 (e : Evidence) :
    review check_74b8b6e1b7e0_23 e = .matched ↔ confirmed check_74b8b6e1b7e0_23 e :=
  matched_iff check_74b8b6e1b7e0_23 e
example : tests check_74b8b6e1b7e0_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第十二条（节选）　本市建立健全重大突发事件应急处置机制，
制度建立和完善分项核对
-/
def check_139a36455d9b_12 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "重大突发事件应急处置机制"⟩
theorem rule_139a36455d9b_12 (e : Evidence) :
    review check_139a36455d9b_12 e = .matched ↔ confirmed check_139a36455d9b_12 e :=
  matched_iff check_139a36455d9b_12 e
example : tests check_139a36455d9b_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第六条（节选）　市、区人民政府建立幼儿教育联席会议制度，
制度建设动作核对
-/
def check_9d783a2744d0_6 : Rule :=
  ⟨"市、区人民政府", .stated, "", .establish, none, "幼儿教育联席会议制度"⟩
theorem rule_9d783a2744d0_6 (e : Evidence) :
    review check_9d783a2744d0_6 e = .matched ↔ confirmed check_9d783a2744d0_6 e :=
  matched_iff check_9d783a2744d0_6 e
example : tests check_9d783a2744d0_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第三十五条（节选）　餐饮垃圾、废弃食用油脂收运、处置实行联单管理，
制度运行与推行核对
-/
def check_b0306e9adc9d_35 : Rule :=
  ⟨"餐饮垃圾、废弃食用油脂收运、处置", .stated, "", .operate, none, "联单管理"⟩
theorem rule_b0306e9adc9d_35 (e : Evidence) :
    review check_b0306e9adc9d_35 e = .matched ↔ confirmed check_b0306e9adc9d_35 e :=
  matched_iff check_b0306e9adc9d_35 e
example : tests check_b0306e9adc9d_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第三十一条（节选）　本市实行生猪、生猪产品质量安全信用信息公示制度，
制度运行与推行核对
-/
def check_03f283a6cda7_31 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "生猪、生猪产品质量安全信用信息公示制度"⟩
theorem rule_03f283a6cda7_31 (e : Evidence) :
    review check_03f283a6cda7_31 e = .matched ↔ confirmed check_03f283a6cda7_31 e :=
  matched_iff check_03f283a6cda7_31 e
example : tests check_03f283a6cda7_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第四十五条（节选）　本市古树实行分级管理。
制度运行与推行核对
-/
def check_68e198947cb1_45 : Rule :=
  ⟨"本市古树", .stated, "", .operate, none, "分级管理"⟩
theorem rule_68e198947cb1_45 (e : Evidence) :
    review check_68e198947cb1_45 e = .matched ↔ confirmed check_68e198947cb1_45 e :=
  matched_iff check_68e198947cb1_45 e
example : tests check_68e198947cb1_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
