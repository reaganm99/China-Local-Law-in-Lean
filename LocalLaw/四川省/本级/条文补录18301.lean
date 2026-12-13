import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第二十二条（节选）　选民的年龄计算，应以当地选举日为截止日期。
单字义务词与主语或事项与履行记录
-/
def check_9dd5f7b353fc_22 : Rule :=
  ⟨"选民的年龄计算，", .subject, "应以当地选举日为截止日期"⟩
theorem rule_9dd5f7b353fc_22 (e : Evidence) :
    review check_9dd5f7b353fc_22 e = .supports ↔ e.scope check_9dd5f7b353fc_22.lead = .yes ∧
      e.subject check_9dd5f7b353fc_22.lead = .yes ∧ frameMatches check_9dd5f7b353fc_22 e = .yes ∧ e.excepted = .no ∧
      found check_9dd5f7b353fc_22 e true = true ∧ found check_9dd5f7b353fc_22 e false = false :=
  support_iff check_9dd5f7b353fc_22 e
example : tests check_9dd5f7b353fc_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第十八条（节选）　县级以上地方各级人民政府应为少数民族地区和边远贫困地区定向培养、培训教师。
单字义务词与主语或事项与履行记录
-/
def check_76e25cb8a3bc_18 : Rule :=
  ⟨"县级以上地方各级人民政府", .subject, "应为少数民族地区和边远贫困地区定向培养、培训教师"⟩
theorem rule_76e25cb8a3bc_18 (e : Evidence) :
    review check_76e25cb8a3bc_18 e = .supports ↔ e.scope check_76e25cb8a3bc_18.lead = .yes ∧
      e.subject check_76e25cb8a3bc_18.lead = .yes ∧ frameMatches check_76e25cb8a3bc_18 e = .yes ∧ e.excepted = .no ∧
      found check_76e25cb8a3bc_18 e true = true ∧ found check_76e25cb8a3bc_18 e false = false :=
  support_iff check_76e25cb8a3bc_18 e
example : tests check_76e25cb8a3bc_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第二十六条（节选）　各级人民政府应积极建立教师医疗保险制度。
单字义务词与主语或事项与履行记录
-/
def check_76e25cb8a3bc_26 : Rule :=
  ⟨"各级人民政府", .subject, "应积极建立教师医疗保险制度"⟩
theorem rule_76e25cb8a3bc_26 (e : Evidence) :
    review check_76e25cb8a3bc_26 e = .supports ↔ e.scope check_76e25cb8a3bc_26.lead = .yes ∧
      e.subject check_76e25cb8a3bc_26.lead = .yes ∧ frameMatches check_76e25cb8a3bc_26 e = .yes ∧ e.excepted = .no ∧
      found check_76e25cb8a3bc_26 e true = true ∧ found check_76e25cb8a3bc_26 e false = false :=
  support_iff check_76e25cb8a3bc_26 e
example : tests check_76e25cb8a3bc_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第十九条（节选）　依照《中华人民共和国母婴保健法》第十八条、第十九条的规定接受终止妊娠手术或者结扎手术的，应按国家规定享受休假，休假视为出勤，手术费用按国家有关规定执行。
单字义务词与前件与履行记录
-/
def check_9d360930a176_19 : Rule :=
  ⟨"依照《中华人民共和国母婴保健法》第十八条、第十九条的规定接受终止妊娠手术或者结扎手术的，", .condition, "应按国家规定享受休假，休假视为出勤，手术费用按国家有关规定执行"⟩
theorem rule_9d360930a176_19 (e : Evidence) :
    review check_9d360930a176_19 e = .supports ↔ e.scope check_9d360930a176_19.lead = .yes ∧
      e.subject check_9d360930a176_19.lead = .yes ∧ frameMatches check_9d360930a176_19 e = .yes ∧ e.excepted = .no ∧
      found check_9d360930a176_19 e true = true ∧ found check_9d360930a176_19 e false = false :=
  support_iff check_9d360930a176_19 e
example : tests check_9d360930a176_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第二十二条（节选）　新生儿申报户口，须持有出生医学证明。
单字义务词与主语或事项与履行记录
-/
def check_9d360930a176_22 : Rule :=
  ⟨"新生儿申报户口，", .subject, "须持有出生医学证明"⟩
theorem rule_9d360930a176_22 (e : Evidence) :
    review check_9d360930a176_22 e = .supports ↔ e.scope check_9d360930a176_22.lead = .yes ∧
      e.subject check_9d360930a176_22.lead = .yes ∧ frameMatches check_9d360930a176_22 e = .yes ∧ e.excepted = .no ∧
      found check_9d360930a176_22 e true = true ∧ found check_9d360930a176_22 e false = false :=
  support_iff check_9d360930a176_22 e
example : tests check_9d360930a176_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第三十七条（节选）　乡（镇）医疗保健机构的母婴保健人员的工资、补贴，应由县、乡（镇）人民政府负责解决。
单字义务词与主语或事项与履行记录
-/
def check_9d360930a176_37 : Rule :=
  ⟨"乡（镇）医疗保健机构的母婴保健人员的工资、补贴，", .subject, "应由县、乡（镇）人民政府负责解决"⟩
theorem rule_9d360930a176_37 (e : Evidence) :
    review check_9d360930a176_37 e = .supports ↔ e.scope check_9d360930a176_37.lead = .yes ∧
      e.subject check_9d360930a176_37.lead = .yes ∧ frameMatches check_9d360930a176_37 e = .yes ∧ e.excepted = .no ∧
      found check_9d360930a176_37 e true = true ∧ found check_9d360930a176_37 e false = false :=
  support_iff check_9d360930a176_37 e
example : tests check_9d360930a176_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第十二条（节选）　用于渔业并兼有调蓄、灌溉等功能的水体，渔业行政主管部门等有关主管部门应确定渔业生产所需的最低水位线。
单字义务词与主语或事项与履行记录
-/
def check_9fa4ccb2e777_12 : Rule :=
  ⟨"用于渔业并兼有调蓄、灌溉等功能的水体，渔业行政主管部门等有关主管部门", .subject, "应确定渔业生产所需的最低水位线"⟩
theorem rule_9fa4ccb2e777_12 (e : Evidence) :
    review check_9fa4ccb2e777_12 e = .supports ↔ e.scope check_9fa4ccb2e777_12.lead = .yes ∧
      e.subject check_9fa4ccb2e777_12.lead = .yes ∧ frameMatches check_9fa4ccb2e777_12 e = .yes ∧ e.excepted = .no ∧
      found check_9fa4ccb2e777_12 e true = true ∧ found check_9fa4ccb2e777_12 e false = false :=
  support_iff check_9fa4ccb2e777_12 e
example : tests check_9fa4ccb2e777_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第七条（节选）　矿山企业应按国家和行业规定建立健全安全生产规章制度和安全生产责任制。
单字义务词与主语或事项与履行记录
-/
def check_c96271d04ce1_7 : Rule :=
  ⟨"矿山企业", .subject, "应按国家和行业规定建立健全安全生产规章制度和安全生产责任制"⟩
theorem rule_c96271d04ce1_7 (e : Evidence) :
    review check_c96271d04ce1_7 e = .supports ↔ e.scope check_c96271d04ce1_7.lead = .yes ∧
      e.subject check_c96271d04ce1_7.lead = .yes ∧ frameMatches check_c96271d04ce1_7 e = .yes ∧ e.excepted = .no ∧
      found check_c96271d04ce1_7 e true = true ∧ found check_c96271d04ce1_7 e false = false :=
  support_iff check_c96271d04ce1_7 e
example : tests check_c96271d04ce1_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第十条（节选）　出具矿山安全检测公正数据的检测检验机构，应经省劳动行政部门审查合格。
单字义务词与主语或事项与履行记录
-/
def check_c96271d04ce1_10 : Rule :=
  ⟨"出具矿山安全检测公正数据的检测检验机构，", .subject, "应经省劳动行政部门审查合格"⟩
theorem rule_c96271d04ce1_10 (e : Evidence) :
    review check_c96271d04ce1_10 e = .supports ↔ e.scope check_c96271d04ce1_10.lead = .yes ∧
      e.subject check_c96271d04ce1_10.lead = .yes ∧ frameMatches check_c96271d04ce1_10 e = .yes ∧ e.excepted = .no ∧
      found check_c96271d04ce1_10 e true = true ∧ found check_c96271d04ce1_10 e false = false :=
  support_iff check_c96271d04ce1_10 e
example : tests check_c96271d04ce1_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第七条（节选）　宣传、文化旅游、精神文明建设部门及各新闻媒体应积极宣传见义勇为先进事迹。
单字义务词与主语或事项与履行记录
-/
def check_4596a561c399_7 : Rule :=
  ⟨"宣传、文化旅游、精神文明建设部门及各新闻媒体", .subject, "应积极宣传见义勇为先进事迹"⟩
theorem rule_4596a561c399_7 (e : Evidence) :
    review check_4596a561c399_7 e = .supports ↔ e.scope check_4596a561c399_7.lead = .yes ∧
      e.subject check_4596a561c399_7.lead = .yes ∧ frameMatches check_4596a561c399_7 e = .yes ∧ e.excepted = .no ∧
      found check_4596a561c399_7 e true = true ∧ found check_4596a561c399_7 e false = false :=
  support_iff check_4596a561c399_7 e
example : tests check_4596a561c399_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第十一条（节选）　医疗机构及其医务人员应及时对见义勇为负伤人员进行抢救。
单字义务词与主语或事项与履行记录
-/
def check_4596a561c399_11 : Rule :=
  ⟨"医疗机构及其医务人员", .subject, "应及时对见义勇为负伤人员进行抢救"⟩
theorem rule_4596a561c399_11 (e : Evidence) :
    review check_4596a561c399_11 e = .supports ↔ e.scope check_4596a561c399_11.lead = .yes ∧
      e.subject check_4596a561c399_11.lead = .yes ∧ frameMatches check_4596a561c399_11 e = .yes ∧ e.excepted = .no ∧
      found check_4596a561c399_11 e true = true ∧ found check_4596a561c399_11 e false = false :=
  support_iff check_4596a561c399_11 e
example : tests check_4596a561c399_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第十八条（节选）　见义勇为牺牲人员的配偶、子女及其扶养的亲属，在工作、学习、生产、生活中确有困难的，当地人民政府和有关部门、单位应给予重点照顾和帮助。
单字义务词与前件与履行记录
-/
def check_4596a561c399_18 : Rule :=
  ⟨"见义勇为牺牲人员的配偶、子女及其扶养的亲属，在工作、学习、生产、生活中确有困难的，当地人民政府和有关部门、单位", .condition, "应给予重点照顾和帮助"⟩
theorem rule_4596a561c399_18 (e : Evidence) :
    review check_4596a561c399_18 e = .supports ↔ e.scope check_4596a561c399_18.lead = .yes ∧
      e.subject check_4596a561c399_18.lead = .yes ∧ frameMatches check_4596a561c399_18 e = .yes ∧ e.excepted = .no ∧
      found check_4596a561c399_18 e true = true ∧ found check_4596a561c399_18 e false = false :=
  support_iff check_4596a561c399_18 e
example : tests check_4596a561c399_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第十三条（节选）　因国家建设需要征用公墓用地，给公墓管理组织和个人造成损失的，建设单位应按国家有关规定给予补偿。
单字义务词与前件与履行记录
-/
def check_1c5f20a953df_13 : Rule :=
  ⟨"因国家建设需要征用公墓用地，给公墓管理组织和个人造成损失的，建设单位", .condition, "应按国家有关规定给予补偿"⟩
theorem rule_1c5f20a953df_13 (e : Evidence) :
    review check_1c5f20a953df_13 e = .supports ↔ e.scope check_1c5f20a953df_13.lead = .yes ∧
      e.subject check_1c5f20a953df_13.lead = .yes ∧ frameMatches check_1c5f20a953df_13 e = .yes ∧ e.excepted = .no ∧
      found check_1c5f20a953df_13 e true = true ∧ found check_1c5f20a953df_13 e false = false :=
  support_iff check_1c5f20a953df_13 e
example : tests check_1c5f20a953df_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第四条（节选）　地方各级人民政府应加强农村机电提灌设施的建设，鼓励和引导国内外经济组织、社会团体和个人兴办农村机电提灌站，发展农村机电提灌专业化服务组织，以适应发展高产、优质、高效农业的需要。
单字义务词与主语或事项与履行记录
-/
def check_b6471b7a2ca4_4 : Rule :=
  ⟨"地方各级人民政府", .subject, "应加强农村机电提灌设施的建设，鼓励和引导国内外经济组织、社会团体和个人兴办农村机电提灌站，发展农村机电提灌专业化服务组织，以适应发展高产、优质、高效农业的需要"⟩
theorem rule_b6471b7a2ca4_4 (e : Evidence) :
    review check_b6471b7a2ca4_4 e = .supports ↔ e.scope check_b6471b7a2ca4_4.lead = .yes ∧
      e.subject check_b6471b7a2ca4_4.lead = .yes ∧ frameMatches check_b6471b7a2ca4_4 e = .yes ∧ e.excepted = .no ∧
      found check_b6471b7a2ca4_4 e true = true ∧ found check_b6471b7a2ca4_4 e false = false :=
  support_iff check_b6471b7a2ca4_4 e
example : tests check_b6471b7a2ca4_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第七条（节选）　农村机电提灌设施的建设和更新改造，应根据农村经济的发展需要和水源等条件，合理布局，统筹规划。
单字义务词与主语或事项与履行记录
-/
def check_b6471b7a2ca4_7 : Rule :=
  ⟨"农村机电提灌设施的建设和更新改造，", .subject, "应根据农村经济的发展需要和水源等条件，合理布局，统筹规划"⟩
theorem rule_b6471b7a2ca4_7 (e : Evidence) :
    review check_b6471b7a2ca4_7 e = .supports ↔ e.scope check_b6471b7a2ca4_7.lead = .yes ∧
      e.subject check_b6471b7a2ca4_7.lead = .yes ∧ frameMatches check_b6471b7a2ca4_7 e = .yes ∧ e.excepted = .no ∧
      found check_b6471b7a2ca4_7 e true = true ∧ found check_b6471b7a2ca4_7 e false = false :=
  support_iff check_b6471b7a2ca4_7 e
example : tests check_b6471b7a2ca4_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第十三条（节选）　农村集体经济组织和个人购置、转让小于3.75千瓦机电提灌设备，须在当地乡镇农业机械管理服务站登记;
单字义务词与主语或事项与履行记录
-/
def check_b6471b7a2ca4_13 : Rule :=
  ⟨"农村集体经济组织和个人购置、转让小于3.75千瓦机电提灌设备，", .subject, "须在当地乡镇农业机械管理服务站登记"⟩
theorem rule_b6471b7a2ca4_13 (e : Evidence) :
    review check_b6471b7a2ca4_13 e = .supports ↔ e.scope check_b6471b7a2ca4_13.lead = .yes ∧
      e.subject check_b6471b7a2ca4_13.lead = .yes ∧ frameMatches check_b6471b7a2ca4_13 e = .yes ∧ e.excepted = .no ∧
      found check_b6471b7a2ca4_13 e true = true ∧ found check_b6471b7a2ca4_13 e false = false :=
  support_iff check_b6471b7a2ca4_13 e
example : tests check_b6471b7a2ca4_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第十八条（节选）　采矿权人停办或关闭矿山，应按期完成有关水土保持、植被恢复、土地复垦等矿山地质环境的恢复、治理工作。
单字义务词与主语或事项与履行记录
-/
def check_875e9e82cd67_18 : Rule :=
  ⟨"采矿权人停办或关闭矿山，", .subject, "应按期完成有关水土保持、植被恢复、土地复垦等矿山地质环境的恢复、治理工作"⟩
theorem rule_875e9e82cd67_18 (e : Evidence) :
    review check_875e9e82cd67_18 e = .supports ↔ e.scope check_875e9e82cd67_18.lead = .yes ∧
      e.subject check_875e9e82cd67_18.lead = .yes ∧ frameMatches check_875e9e82cd67_18 e = .yes ∧ e.excepted = .no ∧
      found check_875e9e82cd67_18 e true = true ∧ found check_875e9e82cd67_18 e false = false :=
  support_iff check_875e9e82cd67_18 e
example : tests check_875e9e82cd67_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第三十五条（节选）　城市园林绿化管理部门和树权单位，对妨碍交通、管线、房屋安全的树枝应及时剪除，保持规定的安全间距。
单字义务词与主语或事项与履行记录
-/
def check_69c6da57150c_35 : Rule :=
  ⟨"城市园林绿化管理部门和树权单位，对妨碍交通、管线、房屋安全的树枝", .subject, "应及时剪除，保持规定的安全间距"⟩
theorem rule_69c6da57150c_35 (e : Evidence) :
    review check_69c6da57150c_35 e = .supports ↔ e.scope check_69c6da57150c_35.lead = .yes ∧
      e.subject check_69c6da57150c_35.lead = .yes ∧ frameMatches check_69c6da57150c_35 e = .yes ∧ e.excepted = .no ∧
      found check_69c6da57150c_35 e true = true ∧ found check_69c6da57150c_35 e false = false :=
  support_iff check_69c6da57150c_35 e
example : tests check_69c6da57150c_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第三十条（节选）　各级林业主管部门、森林经营单位和集体经济组织，应根据天然林保护规划和总体设计组织营造生态公益林，有计划地更新改造低效林。
单字义务词与主语或事项与履行记录
-/
def check_0b15e21c1158_30 : Rule :=
  ⟨"各级林业主管部门、森林经营单位和集体经济组织，", .subject, "应根据天然林保护规划和总体设计组织营造生态公益林，有计划地更新改造低效林"⟩
theorem rule_0b15e21c1158_30 (e : Evidence) :
    review check_0b15e21c1158_30 e = .supports ↔ e.scope check_0b15e21c1158_30.lead = .yes ∧
      e.subject check_0b15e21c1158_30.lead = .yes ∧ frameMatches check_0b15e21c1158_30 e = .yes ∧ e.excepted = .no ∧
      found check_0b15e21c1158_30 e true = true ∧ found check_0b15e21c1158_30 e false = false :=
  support_iff check_0b15e21c1158_30 e
example : tests check_0b15e21c1158_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第二条（节选）　四川省行政区域内的城镇企业事业单位及其职工、民办非企业单位及其职工、社会团体及其专职人员和国家机关中的事业编制人员、劳动合同制工人（以下简称单位和职工），应按本条例规定参加失业保险。
单字义务词与主语或事项与履行记录
-/
def check_de1a15ab58c6_2 : Rule :=
  ⟨"四川省行政区域内的城镇企业事业单位及其职工、民办非企业单位及其职工、社会团体及其专职人员和国家机关中的事业编制人员、劳动合同制工人（以下简称单位和职工），", .subject, "应按本条例规定参加失业保险"⟩
theorem rule_de1a15ab58c6_2 (e : Evidence) :
    review check_de1a15ab58c6_2 e = .supports ↔ e.scope check_de1a15ab58c6_2.lead = .yes ∧
      e.subject check_de1a15ab58c6_2.lead = .yes ∧ frameMatches check_de1a15ab58c6_2 e = .yes ∧ e.excepted = .no ∧
      found check_de1a15ab58c6_2 e true = true ∧ found check_de1a15ab58c6_2 e false = false :=
  support_iff check_de1a15ab58c6_2 e
example : tests check_de1a15ab58c6_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第九条（节选）　按前两款规定缴纳失业保险费的单位，其工资总额应经失业保险经办机构核定。
单字义务词与主语或事项与履行记录
-/
def check_de1a15ab58c6_9 : Rule :=
  ⟨"按前两款规定缴纳失业保险费的单位，其工资总额", .subject, "应经失业保险经办机构核定"⟩
theorem rule_de1a15ab58c6_9 (e : Evidence) :
    review check_de1a15ab58c6_9 e = .supports ↔ e.scope check_de1a15ab58c6_9.lead = .yes ∧
      e.subject check_de1a15ab58c6_9.lead = .yes ∧ frameMatches check_de1a15ab58c6_9 e = .yes ∧ e.excepted = .no ∧
      found check_de1a15ab58c6_9 e true = true ∧ found check_de1a15ab58c6_9 e false = false :=
  support_iff check_de1a15ab58c6_9 e
example : tests check_de1a15ab58c6_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第三十一条（节选）　职业培训机构、职业介绍机构为享受失业保险待遇期间的失业人员提供职业培训和职业介绍服务的，失业保险经办机构应按规定给予费用补贴。
单字义务词与前件与履行记录
-/
def check_de1a15ab58c6_31 : Rule :=
  ⟨"职业培训机构、职业介绍机构为享受失业保险待遇期间的失业人员提供职业培训和职业介绍服务的，失业保险经办机构", .condition, "应按规定给予费用补贴"⟩
theorem rule_de1a15ab58c6_31 (e : Evidence) :
    review check_de1a15ab58c6_31 e = .supports ↔ e.scope check_de1a15ab58c6_31.lead = .yes ∧
      e.subject check_de1a15ab58c6_31.lead = .yes ∧ frameMatches check_de1a15ab58c6_31 e = .yes ∧ e.excepted = .no ∧
      found check_de1a15ab58c6_31 e true = true ∧ found check_de1a15ab58c6_31 e false = false :=
  support_iff check_de1a15ab58c6_31 e
example : tests check_de1a15ab58c6_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第二条（节选）　在四川省行政区域内设立和管理广播电台、电视台、有线广播电视台（站）及广播电视工程与设施，从事广播电视活动，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_e334d9eded5e_2 : Rule :=
  ⟨"在四川省行政区域内设立和管理广播电台、电视台、有线广播电视台（站）及广播电视工程与设施，从事广播电视活动，均", .subject, "应遵守本条例"⟩
theorem rule_e334d9eded5e_2 (e : Evidence) :
    review check_e334d9eded5e_2 e = .supports ↔ e.scope check_e334d9eded5e_2.lead = .yes ∧
      e.subject check_e334d9eded5e_2.lead = .yes ∧ frameMatches check_e334d9eded5e_2 e = .yes ∧ e.excepted = .no ∧
      found check_e334d9eded5e_2 e true = true ∧ found check_e334d9eded5e_2 e false = false :=
  support_iff check_e334d9eded5e_2 e
example : tests check_e334d9eded5e_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第七条（节选）　设立广播电台、电视台、有线广播电视台应具备国家规定的条件，并符合国家和省的广播电视事业建设规划和技术发展规划。
单字义务词与主语或事项与履行记录
-/
def check_e334d9eded5e_7 : Rule :=
  ⟨"设立广播电台、电视台、有线广播电视台", .subject, "应具备国家规定的条件，并符合国家和省的广播电视事业建设规划和技术发展规划"⟩
theorem rule_e334d9eded5e_7 (e : Evidence) :
    review check_e334d9eded5e_7 e = .supports ↔ e.scope check_e334d9eded5e_7.lead = .yes ∧
      e.subject check_e334d9eded5e_7.lead = .yes ∧ frameMatches check_e334d9eded5e_7 e = .yes ∧ e.excepted = .no ∧
      found check_e334d9eded5e_7 e true = true ∧ found check_e334d9eded5e_7 e false = false :=
  support_iff check_e334d9eded5e_7 e
example : tests check_e334d9eded5e_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第十八条（节选）　各级广播电视监测机构应加强对广播电视传输覆盖网各项技术参数使用情况和传输、播出节目质量进行监测。
单字义务词与主语或事项与履行记录
-/
def check_e334d9eded5e_18 : Rule :=
  ⟨"各级广播电视监测机构", .subject, "应加强对广播电视传输覆盖网各项技术参数使用情况和传输、播出节目质量进行监测"⟩
theorem rule_e334d9eded5e_18 (e : Evidence) :
    review check_e334d9eded5e_18 e = .supports ↔ e.scope check_e334d9eded5e_18.lead = .yes ∧
      e.subject check_e334d9eded5e_18.lead = .yes ∧ frameMatches check_e334d9eded5e_18 e = .yes ∧ e.excepted = .no ∧
      found check_e334d9eded5e_18 e true = true ∧ found check_e334d9eded5e_18 e false = false :=
  support_iff check_e334d9eded5e_18 e
example : tests check_e334d9eded5e_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第五条（节选）　地处洪涝、地震、滑坡、泥石流等自然灾害易发地区的村镇，在村镇规划中应尽量避开或制定防灾措施。
单字义务词与主语或事项与履行记录
-/
def check_2ae89507143a_5 : Rule :=
  ⟨"地处洪涝、地震、滑坡、泥石流等自然灾害易发地区的村镇，在村镇规划中", .subject, "应尽量避开或制定防灾措施"⟩
theorem rule_2ae89507143a_5 (e : Evidence) :
    review check_2ae89507143a_5 e = .supports ↔ e.scope check_2ae89507143a_5.lead = .yes ∧
      e.subject check_2ae89507143a_5.lead = .yes ∧ frameMatches check_2ae89507143a_5 e = .yes ∧ e.excepted = .no ∧
      found check_2ae89507143a_5 e true = true ∧ found check_2ae89507143a_5 e false = false :=
  support_iff check_2ae89507143a_5 e
example : tests check_2ae89507143a_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第十四条（节选）　村镇规划期限，应与当地的经济社会发展目标一致，一般近期5年至10年，远期20年。
单字义务词与主语或事项与履行记录
-/
def check_2ae89507143a_14 : Rule :=
  ⟨"村镇规划期限，", .subject, "应与当地的经济社会发展目标一致，一般近期5年至10年，远期20年"⟩
theorem rule_2ae89507143a_14 (e : Evidence) :
    review check_2ae89507143a_14 e = .supports ↔ e.scope check_2ae89507143a_14.lead = .yes ∧
      e.subject check_2ae89507143a_14.lead = .yes ∧ frameMatches check_2ae89507143a_14 e = .yes ∧ e.excepted = .no ∧
      found check_2ae89507143a_14 e true = true ∧ found check_2ae89507143a_14 e false = false :=
  support_iff check_2ae89507143a_14 e
example : tests check_2ae89507143a_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第三十二条（节选）　任何单位和个人，都应遵守国家和地方有关村镇房屋、基础设施、环境保护管理规定，维护房屋、基础设施的正常使用和安全。
单字义务词与主语或事项与履行记录
-/
def check_2ae89507143a_32 : Rule :=
  ⟨"任何单位和个人，都", .subject, "应遵守国家和地方有关村镇房屋、基础设施、环境保护管理规定，维护房屋、基础设施的正常使用和安全"⟩
theorem rule_2ae89507143a_32 (e : Evidence) :
    review check_2ae89507143a_32 e = .supports ↔ e.scope check_2ae89507143a_32.lead = .yes ∧
      e.subject check_2ae89507143a_32.lead = .yes ∧ frameMatches check_2ae89507143a_32 e = .yes ∧ e.excepted = .no ∧
      found check_2ae89507143a_32 e true = true ∧ found check_2ae89507143a_32 e false = false :=
  support_iff check_2ae89507143a_32 e
example : tests check_2ae89507143a_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第十八条（节选）　在森林公园内从事经营活动，应经森林公园管理机构同意，并依法取得经营证照，在指定地点经营。
单字义务词与主语或事项与履行记录
-/
def check_ff6dbec764d2_18 : Rule :=
  ⟨"在森林公园内从事经营活动，", .subject, "应经森林公园管理机构同意，并依法取得经营证照，在指定地点经营"⟩
theorem rule_ff6dbec764d2_18 (e : Evidence) :
    review check_ff6dbec764d2_18 e = .supports ↔ e.scope check_ff6dbec764d2_18.lead = .yes ∧
      e.subject check_ff6dbec764d2_18.lead = .yes ∧ frameMatches check_ff6dbec764d2_18 e = .yes ∧ e.excepted = .no ∧
      found check_ff6dbec764d2_18 e true = true ∧ found check_ff6dbec764d2_18 e false = false :=
  support_iff check_ff6dbec764d2_18 e
example : tests check_ff6dbec764d2_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第三条（节选）　殡葬管理工作应坚持推行火葬，改革土葬，破除封建迷信和丧葬陋习，提倡文明节俭办丧事。
单字义务词与主语或事项与履行记录
-/
def check_9ebfc8ee6000_3 : Rule :=
  ⟨"殡葬管理工作", .subject, "应坚持推行火葬，改革土葬，破除封建迷信和丧葬陋习，提倡文明节俭办丧事"⟩
theorem rule_9ebfc8ee6000_3 (e : Evidence) :
    review check_9ebfc8ee6000_3 e = .supports ↔ e.scope check_9ebfc8ee6000_3.lead = .yes ∧
      e.subject check_9ebfc8ee6000_3.lead = .yes ∧ frameMatches check_9ebfc8ee6000_3 e = .yes ∧ e.excepted = .no ∧
      found check_9ebfc8ee6000_3 e true = true ∧ found check_9ebfc8ee6000_3 e false = false :=
  support_iff check_9ebfc8ee6000_3 e
example : tests check_9ebfc8ee6000_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第九条（节选）　公民在火葬区死亡后，其家属或所在单位应及时通知殡仪馆、火葬场或殡葬服务站接运遗体。
单字义务词与办理场合与履行记录
-/
def check_9ebfc8ee6000_9 : Rule :=
  ⟨"公民在火葬区死亡后，其家属或所在单位", .event, "应及时通知殡仪馆、火葬场或殡葬服务站接运遗体"⟩
theorem rule_9ebfc8ee6000_9 (e : Evidence) :
    review check_9ebfc8ee6000_9 e = .supports ↔ e.scope check_9ebfc8ee6000_9.lead = .yes ∧
      e.subject check_9ebfc8ee6000_9.lead = .yes ∧ frameMatches check_9ebfc8ee6000_9 e = .yes ∧ e.excepted = .no ∧
      found check_9ebfc8ee6000_9 e true = true ∧ found check_9ebfc8ee6000_9 e false = false :=
  support_iff check_9ebfc8ee6000_9 e
example : tests check_9ebfc8ee6000_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第三十七条（节选）　船员应经过安全、技能培训合格后持《船员服务簿》上岗。
单字义务词与主语或事项与履行记录
-/
def check_5395ba9b949f_37 : Rule :=
  ⟨"船员", .subject, "应经过安全、技能培训合格后持《船员服务簿》上岗"⟩
theorem rule_5395ba9b949f_37 (e : Evidence) :
    review check_5395ba9b949f_37 e = .supports ↔ e.scope check_5395ba9b949f_37.lead = .yes ∧
      e.subject check_5395ba9b949f_37.lead = .yes ∧ frameMatches check_5395ba9b949f_37 e = .yes ∧ e.excepted = .no ∧
      found check_5395ba9b949f_37 e true = true ∧ found check_5395ba9b949f_37 e false = false :=
  support_iff check_5395ba9b949f_37 e
example : tests check_5395ba9b949f_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第四条（节选）　办案机关在办理案件中，对价格不明、价格有争议或价格难以确定的涉案财物，应依法进行价格鉴证。
单字义务词与主语或事项与履行记录
-/
def check_c5d6f5f885ee_4 : Rule :=
  ⟨"办案机关在办理案件中，对价格不明、价格有争议或价格难以确定的涉案财物，", .subject, "应依法进行价格鉴证"⟩
theorem rule_c5d6f5f885ee_4 (e : Evidence) :
    review check_c5d6f5f885ee_4 e = .supports ↔ e.scope check_c5d6f5f885ee_4.lead = .yes ∧
      e.subject check_c5d6f5f885ee_4.lead = .yes ∧ frameMatches check_c5d6f5f885ee_4 e = .yes ∧ e.excepted = .no ∧
      found check_c5d6f5f885ee_4 e true = true ∧ found check_c5d6f5f885ee_4 e false = false :=
  support_iff check_c5d6f5f885ee_4 e
example : tests check_c5d6f5f885ee_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第九条（节选）　农村、牧区宜林宜竹宜草的荒山、荒坡、荒地、荒滩、荒原、疏林地和村旁、宅旁、水旁、路旁的空隙地，坡度25度以上的坡耕地，沙化土地，城市现有宜于绿化的土地和按城市总体规划确定的绿化用地，以及公路、铁路、河渠、堤坝沿线、库区周围应纳入绿化规划。
单字义务词与主语或事项与履行记录
-/
def check_1da57659e7a6_9 : Rule :=
  ⟨"农村、牧区宜林宜竹宜草的荒山、荒坡、荒地、荒滩、荒原、疏林地和村旁、宅旁、水旁、路旁的空隙地，坡度25度以上的坡耕地，沙化土地，城市现有宜于绿化的土地和按城市总体规划确定的绿化用地，以及公路、铁路、河渠、堤坝沿线、库区周围", .subject, "应纳入绿化规划"⟩
theorem rule_1da57659e7a6_9 (e : Evidence) :
    review check_1da57659e7a6_9 e = .supports ↔ e.scope check_1da57659e7a6_9.lead = .yes ∧
      e.subject check_1da57659e7a6_9.lead = .yes ∧ frameMatches check_1da57659e7a6_9 e = .yes ∧ e.excepted = .no ∧
      found check_1da57659e7a6_9 e true = true ∧ found check_1da57659e7a6_9 e false = false :=
  support_iff check_1da57659e7a6_9 e
example : tests check_1da57659e7a6_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第十一条（节选）　县级以上地方人民政府根据本地绿化规划制定的本行政区绿化阶段目标或任期目标，应经同级人民代表大会或其常务委员会审议通过，并向社会公布，认真组织实施，严格考核。
单字义务词与主语或事项与履行记录
-/
def check_1da57659e7a6_11 : Rule :=
  ⟨"县级以上地方人民政府根据本地绿化规划制定的本行政区绿化阶段目标或任期目标，", .subject, "应经同级人民代表大会或其常务委员会审议通过，并向社会公布，认真组织实施，严格考核"⟩
theorem rule_1da57659e7a6_11 (e : Evidence) :
    review check_1da57659e7a6_11 e = .supports ↔ e.scope check_1da57659e7a6_11.lead = .yes ∧
      e.subject check_1da57659e7a6_11.lead = .yes ∧ frameMatches check_1da57659e7a6_11 e = .yes ∧ e.excepted = .no ∧
      found check_1da57659e7a6_11 e true = true ∧ found check_1da57659e7a6_11 e false = false :=
  support_iff check_1da57659e7a6_11 e
example : tests check_1da57659e7a6_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第八条（节选）　义务消防队应接受当地公安消防机构监督检查和业务指导。
单字义务词与主语或事项与履行记录
-/
def check_98b3c83a6de2_8 : Rule :=
  ⟨"义务消防队", .subject, "应接受当地公安消防机构监督检查和业务指导"⟩
theorem rule_98b3c83a6de2_8 (e : Evidence) :
    review check_98b3c83a6de2_8 e = .supports ↔ e.scope check_98b3c83a6de2_8.lead = .yes ∧
      e.subject check_98b3c83a6de2_8.lead = .yes ∧ frameMatches check_98b3c83a6de2_8 e = .yes ∧ e.excepted = .no ∧
      found check_98b3c83a6de2_8 e true = true ∧ found check_98b3c83a6de2_8 e false = false :=
  support_iff check_98b3c83a6de2_8 e
example : tests check_98b3c83a6de2_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第十二条（节选）　企业事业单位义务消防队，应根据灭火需要，配备相应种类、数量的消防器材、设备和设施。
单字义务词与主语或事项与履行记录
-/
def check_98b3c83a6de2_12 : Rule :=
  ⟨"企业事业单位义务消防队，", .subject, "应根据灭火需要，配备相应种类、数量的消防器材、设备和设施"⟩
theorem rule_98b3c83a6de2_12 (e : Evidence) :
    review check_98b3c83a6de2_12 e = .supports ↔ e.scope check_98b3c83a6de2_12.lead = .yes ∧
      e.subject check_98b3c83a6de2_12.lead = .yes ∧ frameMatches check_98b3c83a6de2_12 e = .yes ∧ e.excepted = .no ∧
      found check_98b3c83a6de2_12 e true = true ∧ found check_98b3c83a6de2_12 e false = false :=
  support_iff check_98b3c83a6de2_12 e
example : tests check_98b3c83a6de2_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第十四条（节选）　城市已建成的居民新区、街道，地名管理部门和相关部门应设置街道名称牌和门牌号码，并标注邮政编码。
单字义务词与主语或事项与履行记录
-/
def check_128215ca4c03_14 : Rule :=
  ⟨"城市已建成的居民新区、街道，地名管理部门和相关部门", .subject, "应设置街道名称牌和门牌号码，并标注邮政编码"⟩
theorem rule_128215ca4c03_14 (e : Evidence) :
    review check_128215ca4c03_14 e = .supports ↔ e.scope check_128215ca4c03_14.lead = .yes ∧
      e.subject check_128215ca4c03_14.lead = .yes ∧ frameMatches check_128215ca4c03_14 e = .yes ∧ e.excepted = .no ∧
      found check_128215ca4c03_14 e true = true ∧ found check_128215ca4c03_14 e false = false :=
  support_iff check_128215ca4c03_14 e
example : tests check_128215ca4c03_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
