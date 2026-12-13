import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第二十一条（节选）　有关法律法规另有规定的，从其规定。
另有规定援引核对
-/
def check_4a0f2003a56d_21 : Rule :=
  ⟨"", "有关法律法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_4a0f2003a56d_21 (e : Evidence) :
    review check_4a0f2003a56d_21 e = branch check_4a0f2003a56d_21 ↔ matched check_4a0f2003a56d_21 e :=
  branch_iff check_4a0f2003a56d_21 e
example : tests check_4a0f2003a56d_21 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第十二条（节选）　除法律、法规另有规定外，允许将同一地址登记为多个市场主体的住所或者经营场所。
另有规定例外核对
-/
def check_4cd3ec951b68_12 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，允许将同一地址登记为多个市场主体的住所或者经营场所", .law, [.regulation], false⟩
theorem rule_4cd3ec951b68_12 (e : Evidence) :
    review check_4cd3ec951b68_12 e = branch check_4cd3ec951b68_12 ↔ matched check_4cd3ec951b68_12 e :=
  branch_iff check_4cd3ec951b68_12 e
example : tests check_4cd3ec951b68_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第三十三条（节选）　除法律、法规另有规定外，国家机关、事业单位、社会团体等签发的电子证照应当向电子证照库实时归集，并在行政审批、公共服务、现场执法等领域推广运用电子证照。
另有规定例外核对
-/
def check_4cd3ec951b68_33 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，国家机关、事业单位、社会团体等签发的电子证照应当向电子证照库实时归集，并在行政审批、公共服务、现场执法等领域推广运用电子证照", .law, [.regulation], false⟩
theorem rule_4cd3ec951b68_33 (e : Evidence) :
    review check_4cd3ec951b68_33 e = branch check_4cd3ec951b68_33 ↔ matched check_4cd3ec951b68_33 e :=
  branch_iff check_4cd3ec951b68_33 e
example : tests check_4cd3ec951b68_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第五十三条（节选）　采取普遍停产、停业等措施的，应当提前书面通知企业或者向社会公告，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_4cd3ec951b68_53 : Rule :=
  ⟨"采取普遍停产、停业等措施的，应当提前书面通知企业或者向社会公告，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_4cd3ec951b68_53 (e : Evidence) :
    review check_4cd3ec951b68_53 e = branch check_4cd3ec951b68_53 ↔ matched check_4cd3ec951b68_53 e :=
  branch_iff check_4cd3ec951b68_53 e
example : tests check_4cd3ec951b68_53 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第三十六条（节选）　对违反本条例的行为，法律、法规已有处罚规定的从其规定。
另有规定援引核对
-/
def check_f3dcf22360fa_36 : Rule :=
  ⟨"对违反本条例的行为，", "法律、法规已有处罚规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_f3dcf22360fa_36 (e : Evidence) :
    review check_f3dcf22360fa_36 e = branch check_f3dcf22360fa_36 ↔ matched check_f3dcf22360fa_36 e :=
  branch_iff check_f3dcf22360fa_36 e
example : tests check_f3dcf22360fa_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第二条（节选）　城市规划区内的园林绿化规划、建设、保护和管理适用本条例，法律、法规已有规定的除外。
另有规定例外核对
-/
def check_437065f75dd8_2 : Rule :=
  ⟨"城市规划区内的园林绿化规划、建设、保护和管理适用本条例，", "法律、法规已有规定", "的除外", .law, [.regulation], false⟩
theorem rule_437065f75dd8_2 (e : Evidence) :
    review check_437065f75dd8_2 e = branch check_437065f75dd8_2 ↔ matched check_437065f75dd8_2 e :=
  branch_iff check_437065f75dd8_2 e
example : tests check_437065f75dd8_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第五十八条（节选）　行政机关、劳动人事争议仲裁机构、农村土地承包仲裁机构、人民调解组织和群团组织解决纠纷，不得向当事人收取费用或者报酬，法律法规另有规定的除外。
另有规定例外核对
-/
def check_9f21feb486e4_58 : Rule :=
  ⟨"行政机关、劳动人事争议仲裁机构、农村土地承包仲裁机构、人民调解组织和群团组织解决纠纷，不得向当事人收取费用或者报酬，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_9f21feb486e4_58 (e : Evidence) :
    review check_9f21feb486e4_58 e = branch check_9f21feb486e4_58 ↔ matched check_9f21feb486e4_58 e :=
  branch_iff check_9f21feb486e4_58 e
example : tests check_9f21feb486e4_58 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第四十五条（节选）　除法律、法规另有规定外，未经监护人或者具有完全民事行为能力的学生同意，不得向第三方提供学生个人信息。
另有规定例外核对
-/
def check_b5496b09eb24_45 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，未经监护人或者具有完全民事行为能力的学生同意，不得向第三方提供学生个人信息", .law, [.regulation], false⟩
theorem rule_b5496b09eb24_45 (e : Evidence) :
    review check_b5496b09eb24_45 e = branch check_b5496b09eb24_45 ↔ matched check_b5496b09eb24_45 e :=
  branch_iff check_b5496b09eb24_45 e
example : tests check_b5496b09eb24_45 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第二十八条（节选）　除法律、法规另有规定外，经营者未经消费者本人同意，不得以任何理由将消费者的姓名、性别、职业、学历、联系方式、婚姻状况、工作单位、收入和财产状况、指纹、血型、病史等与消费者个人及其家庭有关的信息向第三人披露。
另有规定例外核对
-/
def check_daa5c4dc28a9_28 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，经营者未经消费者本人同意，不得以任何理由将消费者的姓名、性别、职业、学历、联系方式、婚姻状况、工作单位、收入和财产状况、指纹、血型、病史等与消费者个人及其家庭有关的信息向第三人披露", .law, [.regulation], false⟩
theorem rule_daa5c4dc28a9_28 (e : Evidence) :
    review check_daa5c4dc28a9_28 e = branch check_daa5c4dc28a9_28 ↔ matched check_daa5c4dc28a9_28 e :=
  branch_iff check_daa5c4dc28a9_28 e
example : tests check_daa5c4dc28a9_28 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第十五条（节选）　除法律法规另有规定外，旅游资源的所有权、管理权、经营权可以实行分离。
另有规定例外核对
-/
def check_50df47bf24e8_15 : Rule :=
  ⟨"除", "法律法规另有规定", "外，旅游资源的所有权、管理权、经营权可以实行分离", .law, [.regulation], false⟩
theorem rule_50df47bf24e8_15 (e : Evidence) :
    review check_50df47bf24e8_15 e = branch check_50df47bf24e8_15 ↔ matched check_50df47bf24e8_15 e :=
  branch_iff check_50df47bf24e8_15 e
example : tests check_50df47bf24e8_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第三十条（节选）　法律、法规对投诉事项的受理和处理另有规定的，从其规定。
另有规定援引核对
-/
def check_711703063382_30 : Rule :=
  ⟨"", "法律、法规对投诉事项的受理和处理另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_711703063382_30 (e : Evidence) :
    review check_711703063382_30 e = branch check_711703063382_30 ↔ matched check_711703063382_30 e :=
  branch_iff check_711703063382_30 e
example : tests check_711703063382_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第十三条（节选）　除法律另有规定外，不得以设置注册地、登记、备案、资质验证、所有制或者组织形式、产品产地来源等不合理限定条件限制或者排斥民营经济组织参与交易，不得指定或者变相指定交易相对人。
另有规定例外核对
-/
def check_7598e0f34fdd_13 : Rule :=
  ⟨"除", "法律另有规定", "外，不得以设置注册地、登记、备案、资质验证、所有制或者组织形式、产品产地来源等不合理限定条件限制或者排斥民营经济组织参与交易，不得指定或者变相指定交易相对人", .law, [], false⟩
theorem rule_7598e0f34fdd_13 (e : Evidence) :
    review check_7598e0f34fdd_13 e = branch check_7598e0f34fdd_13 ↔ matched check_7598e0f34fdd_13 e :=
  branch_iff check_7598e0f34fdd_13 e
example : tests check_7598e0f34fdd_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第五十九条（节选）　除法律、行政法规另有规定外，民营经济组织有权自主决定加入或者退出行业协会、商会等社会组织，任何单位和个人不得干预。
另有规定例外核对
-/
def check_7598e0f34fdd_59 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，民营经济组织有权自主决定加入或者退出行业协会、商会等社会组织，任何单位和个人不得干预", .law, [.administrative], false⟩
theorem rule_7598e0f34fdd_59 (e : Evidence) :
    review check_7598e0f34fdd_59 e = branch check_7598e0f34fdd_59 ↔ matched check_7598e0f34fdd_59 e :=
  branch_iff check_7598e0f34fdd_59 e
example : tests check_7598e0f34fdd_59 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第六十一条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_7598e0f34fdd_61 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_7598e0f34fdd_61 (e : Evidence) :
    review check_7598e0f34fdd_61 e = branch check_7598e0f34fdd_61 ↔ matched check_7598e0f34fdd_61 e :=
  branch_iff check_7598e0f34fdd_61 e
example : tests check_7598e0f34fdd_61 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第六十四条（节选）　除法律、法规另有规定外，任何单位和个人不得强制或者变相强制民营经济组织参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向民营经济组织收费或者变相收费。
另有规定例外核对
-/
def check_7598e0f34fdd_64 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得强制或者变相强制民营经济组织参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向民营经济组织收费或者变相收费", .law, [.regulation], false⟩
theorem rule_7598e0f34fdd_64 (e : Evidence) :
    review check_7598e0f34fdd_64 e = branch check_7598e0f34fdd_64 ↔ matched check_7598e0f34fdd_64 e :=
  branch_iff check_7598e0f34fdd_64 e
example : tests check_7598e0f34fdd_64 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第十七条（节选）　禁止在依法划设的机场范围内和机场净空保护区域内升放无人驾驶自由气球或者系留气球，但国家另有规定的除外。
另有规定例外核对
-/
def check_3ff2f7382de5_17 : Rule :=
  ⟨"禁止在依法划设的机场范围内和机场净空保护区域内升放无人驾驶自由气球或者系留气球，但", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_3ff2f7382de5_17 (e : Evidence) :
    review check_3ff2f7382de5_17 e = branch check_3ff2f7382de5_17 ↔ matched check_3ff2f7382de5_17 e :=
  branch_iff check_3ff2f7382de5_17 e
example : tests check_3ff2f7382de5_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第四十七条（节选）　本条例未规定处罚的其他违法行为，法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_798fa7fb70fa_47 : Rule :=
  ⟨"本条例未规定处罚的其他违法行为，", "法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_798fa7fb70fa_47 (e : Evidence) :
    review check_798fa7fb70fa_47 e = branch check_798fa7fb70fa_47 ↔ matched check_798fa7fb70fa_47 e :=
  branch_iff check_798fa7fb70fa_47 e
example : tests check_798fa7fb70fa_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第三十条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_5d90097a694d_30 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_5d90097a694d_30 (e : Evidence) :
    review check_5d90097a694d_30 e = branch check_5d90097a694d_30 ↔ matched check_5d90097a694d_30 e :=
  branch_iff check_5d90097a694d_30 e
example : tests check_5d90097a694d_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第三十七条（节选）　违反本办法规定，应当给予处罚，法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_c4cdc9040c4a_37 : Rule :=
  ⟨"违反本办法规定，应当给予处罚，", "法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_c4cdc9040c4a_37 (e : Evidence) :
    review check_c4cdc9040c4a_37 e = branch check_c4cdc9040c4a_37 ↔ matched check_c4cdc9040c4a_37 e :=
  branch_iff check_c4cdc9040c4a_37 e
example : tests check_c4cdc9040c4a_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第二十条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_fdf5f53d1ffe_20 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_fdf5f53d1ffe_20 (e : Evidence) :
    review check_fdf5f53d1ffe_20 e = branch check_fdf5f53d1ffe_20 ↔ matched check_fdf5f53d1ffe_20 e :=
  branch_iff check_fdf5f53d1ffe_20 e
example : tests check_fdf5f53d1ffe_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第十八条（节选）　法律另有规定的从其规定。
另有规定援引核对
-/
def check_852b3b54a213_18 : Rule :=
  ⟨"", "法律另有规定", "的从其规定", .law, [], true⟩
theorem rule_852b3b54a213_18 (e : Evidence) :
    review check_852b3b54a213_18 e = branch check_852b3b54a213_18 ↔ matched check_852b3b54a213_18 e :=
  branch_iff check_852b3b54a213_18 e
example : tests check_852b3b54a213_18 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第十条（节选）　除法律、行政法规另有规定外，不得设立专门面向农民的收费项目。
另有规定例外核对
-/
def check_f3d71c1a3787_10 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得设立专门面向农民的收费项目", .law, [.administrative], false⟩
theorem rule_f3d71c1a3787_10 (e : Evidence) :
    review check_f3d71c1a3787_10 e = branch check_f3d71c1a3787_10 ↔ matched check_f3d71c1a3787_10 e :=
  branch_iff check_f3d71c1a3787_10 e
example : tests check_f3d71c1a3787_10 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
