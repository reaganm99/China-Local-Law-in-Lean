import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第二十条（节选）　自贸试验区应当建立评估、推广机制，
同一记录办理事项核对
-/
def check_9698b9dfea35_20 : Rule :=
  ⟨"自贸试验区应当", false, .actBuild, "评估、推广机制"⟩
theorem rule_9698b9dfea35_20 (e : Evidence) :
    review check_9698b9dfea35_20 e = .matched ↔ backed check_9698b9dfea35_20 e :=
  matched_iff check_9698b9dfea35_20 e
example : tests check_9698b9dfea35_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第五十五条（节选）　自贸试验区应当落实中部地区崛起战略，
同一记录办理事项核对
-/
def check_9698b9dfea35_55 : Rule :=
  ⟨"自贸试验区应当", false, .actImplement, "中部地区崛起战略"⟩
theorem rule_9698b9dfea35_55 (e : Evidence) :
    review check_9698b9dfea35_55 e = .matched ↔ backed check_9698b9dfea35_55 e :=
  matched_iff check_9698b9dfea35_55 e
example : tests check_9698b9dfea35_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第四十一条（节选）　依法成立的专利鉴定机构可以接受有关部门及当事人的委托，
同一记录可选事项核对
-/
def check_f5980266d9bc_41 : Rule :=
  ⟨"依法成立的专利鉴定机构可以", true, .actUndergo, "有关部门及当事人的委托"⟩
theorem rule_f5980266d9bc_41 (e : Evidence) :
    review check_f5980266d9bc_41 e = .matched ↔ backed check_f5980266d9bc_41 e :=
  matched_iff check_f5980266d9bc_41 e
example : tests check_f5980266d9bc_41 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第三十一条（节选）　有关专门委员会审议法规案时，应当召开委员会全体会议进行审议，
同一记录办理事项核对
-/
def check_f6f074ff7291_31 : Rule :=
  ⟨"有关专门委员会审议法规案时，应当", false, .actConvene, "委员会全体会议进行审议"⟩
theorem rule_f6f074ff7291_31 (e : Evidence) :
    review check_f6f074ff7291_31 e = .matched ↔ backed check_f6f074ff7291_31 e :=
  matched_iff check_f6f074ff7291_31 e
example : tests check_f6f074ff7291_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第三十五条（节选）　对涉及利益关系重大调整或者社会普遍关注的重要法规草案，应当开展立法协商，
同一记录办理事项核对
-/
def check_f6f074ff7291_35 : Rule :=
  ⟨"对涉及利益关系重大调整或者社会普遍关注的重要法规草案，应当", false, .actCarryOut, "立法协商"⟩
theorem rule_f6f074ff7291_35 (e : Evidence) :
    review check_f6f074ff7291_35 e = .matched ↔ backed check_f6f074ff7291_35 e :=
  matched_iff check_f6f074ff7291_35 e
example : tests check_f6f074ff7291_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第三十九条（节选）　法规草案规定的调整对象和范围不清晰、执法主体和部门职责划分不明确、重大问题不一致的，有关专门委员会或者工作委员会应当召开有关部门座谈会，
同一记录办理事项核对
-/
def check_f6f074ff7291_39 : Rule :=
  ⟨"法规草案规定的调整对象和范围不清晰、执法主体和部门职责划分不明确、重大问题不一致的，有关专门委员会或者工作委员会应当", false, .actConvene, "有关部门座谈会"⟩
theorem rule_f6f074ff7291_39 (e : Evidence) :
    review check_f6f074ff7291_39 e = .matched ↔ backed check_f6f074ff7291_39 e :=
  matched_iff check_f6f074ff7291_39 e
example : tests check_f6f074ff7291_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第三条（节选）　专题询问应当遵循《中华人民共和国各级人民代表大会常务委员会监督法》规定的指导思想和原则，
同一记录办理事项核对
-/
def check_02df75c25954_3 : Rule :=
  ⟨"专题询问应当", false, .actFollow, "《中华人民共和国各级人民代表大会常务委员会监督法》规定的指导思想和原则"⟩
theorem rule_02df75c25954_3 (e : Evidence) :
    review check_02df75c25954_3 e = .matched ↔ backed check_02df75c25954_3 e :=
  matched_iff check_02df75c25954_3 e
example : tests check_02df75c25954_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第十条（节选）　根据专题询问需要，经主任会议允许，被询问单位可以邀请有关社会组织、企业事业单位负责人到会就有关问题作补充说明。
同一记录可选事项核对
-/
def check_02df75c25954_10 : Rule :=
  ⟨"根据专题询问需要，经主任会议允许，被询问单位可以", true, .actInvite, "有关社会组织、企业事业单位负责人到会就有关问题作补充说明"⟩
theorem rule_02df75c25954_10 (e : Evidence) :
    review check_02df75c25954_10 e = .matched ↔ backed check_02df75c25954_10 e :=
  matched_iff check_02df75c25954_10 e
example : tests check_02df75c25954_10 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第八条（节选）　对于涉及利益关系重大调整或者社会普遍关注的重要法规草案，应当开展立法协商，
同一记录办理事项核对
-/
def check_b4219dd11694_8 : Rule :=
  ⟨"对于涉及利益关系重大调整或者社会普遍关注的重要法规草案，应当", false, .actCarryOut, "立法协商"⟩
theorem rule_b4219dd11694_8 (e : Evidence) :
    review check_b4219dd11694_8 e = .matched ↔ backed check_b4219dd11694_8 e :=
  matched_iff check_b4219dd11694_8 e
example : tests check_b4219dd11694_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第十四条（节选）　常务委员会组成人员在常务委员会的各种会议上，应当遵守常务委员会议事规则和其他有关规定，
同一记录办理事项核对
-/
def check_31e115af7719_14 : Rule :=
  ⟨"常务委员会组成人员在常务委员会的各种会议上，应当", false, .actObserve, "常务委员会议事规则和其他有关规定"⟩
theorem rule_31e115af7719_14 (e : Evidence) :
    review check_31e115af7719_14 e = .matched ↔ backed check_31e115af7719_14 e :=
  matched_iff check_31e115af7719_14 e
example : tests check_31e115af7719_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第十五条（节选）　行业协会应当遵守价格法律、法规，
同一记录办理事项核对
-/
def check_5ab207dc2548_15 : Rule :=
  ⟨"行业协会应当", false, .actObserve, "价格法律、法规"⟩
theorem rule_5ab207dc2548_15 (e : Evidence) :
    review check_5ab207dc2548_15 e = .matched ↔ backed check_5ab207dc2548_15 e :=
  matched_iff check_5ab207dc2548_15 e
example : tests check_5ab207dc2548_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第二十四条（节选）　被举报、投诉的单位及其工作人员，应当接受有关部门的调查，
同一记录办理事项核对
-/
def check_638c84fa5d80_24 : Rule :=
  ⟨"被举报、投诉的单位及其工作人员，应当", false, .actUndergo, "有关部门的调查"⟩
theorem rule_638c84fa5d80_24 (e : Evidence) :
    review check_638c84fa5d80_24 e = .matched ↔ backed check_638c84fa5d80_24 e :=
  matched_iff check_638c84fa5d80_24 e
example : tests check_638c84fa5d80_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第三条（节选）　促进战略性新兴产业集聚发展，应当落实创新、协调、绿色、开放、共享发展理念；
同一记录办理事项核对
-/
def check_7e7f5cd456b2_3 : Rule :=
  ⟨"促进战略性新兴产业集聚发展，应当", false, .actImplement, "创新、协调、绿色、开放、共享发展理念"⟩
theorem rule_7e7f5cd456b2_3 (e : Evidence) :
    review check_7e7f5cd456b2_3 e = .matched ↔ backed check_7e7f5cd456b2_3 e :=
  matched_iff check_7e7f5cd456b2_3 e
example : tests check_7e7f5cd456b2_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第三条（节选）　科技成果转化活动应当遵循市场规律和科技创新规律，
同一记录办理事项核对
-/
def check_b856d81d772a_3 : Rule :=
  ⟨"科技成果转化活动应当", false, .actFollow, "市场规律和科技创新规律"⟩
theorem rule_b856d81d772a_3 (e : Evidence) :
    review check_b856d81d772a_3 e = .matched ↔ backed check_b856d81d772a_3 e :=
  matched_iff check_b856d81d772a_3 e
example : tests check_b856d81d772a_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第三条（节选）　茶产业发展应当遵循茶文化、茶产业、茶科技统筹发展的理念，
同一记录办理事项核对
-/
def check_0bfba7b0e29b_3 : Rule :=
  ⟨"茶产业发展应当", false, .actFollow, "茶文化、茶产业、茶科技统筹发展的理念"⟩
theorem rule_0bfba7b0e29b_3 (e : Evidence) :
    review check_0bfba7b0e29b_3 e = .matched ↔ backed check_0bfba7b0e29b_3 e :=
  matched_iff check_0bfba7b0e29b_3 e
example : tests check_0bfba7b0e29b_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第三十五条（节选）　公证协会可以接受司法行政部门的委托，
同一记录可选事项核对
-/
def check_76c26e2caae5_35 : Rule :=
  ⟨"公证协会可以", true, .actUndergo, "司法行政部门的委托"⟩
theorem rule_76c26e2caae5_35 (e : Evidence) :
    review check_76c26e2caae5_35 e = .matched ↔ backed check_76c26e2caae5_35 e :=
  matched_iff check_76c26e2caae5_35 e
example : tests check_76c26e2caae5_35 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第三条（节选）　律师执业必须遵守宪法和法律，
同一记录办理事项核对
-/
def check_24e6fb19d3e7_3 : Rule :=
  ⟨"律师执业必须", false, .actObserve, "宪法和法律"⟩
theorem rule_24e6fb19d3e7_3 (e : Evidence) :
    review check_24e6fb19d3e7_3 e = .matched ↔ backed check_24e6fb19d3e7_3 e :=
  matched_iff check_24e6fb19d3e7_3 e
example : tests check_24e6fb19d3e7_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第八条（节选）　广播、电视、报刊、网络等应当履行公益宣传义务,开展敬老、爱老、养老、助老的宣传活动，
同一记录办理事项核对
-/
def check_11ce53b2c413_8 : Rule :=
  ⟨"广播、电视、报刊、网络等应当", false, .actFulfill, "公益宣传义务,开展敬老、爱老、养老、助老的宣传活动"⟩
theorem rule_11ce53b2c413_8 (e : Evidence) :
    review check_11ce53b2c413_8 e = .matched ↔ backed check_11ce53b2c413_8 e :=
  matched_iff check_11ce53b2c413_8 e
example : tests check_11ce53b2c413_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第十九条（节选）　农业投入品批发市场的开办者，应当审查入场销售者的经营资格，
同一记录办理事项核对
-/
def check_a962fe5dc407_19 : Rule :=
  ⟨"农业投入品批发市场的开办者，应当", false, .actExamine, "入场销售者的经营资格"⟩
theorem rule_a962fe5dc407_19 (e : Evidence) :
    review check_a962fe5dc407_19 e = .matched ↔ backed check_a962fe5dc407_19 e :=
  matched_iff check_a962fe5dc407_19 e
example : tests check_a962fe5dc407_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第二十七条（节选）　农产品批发市场的开办者，应当配备农产品质量检测设备与检测人员，
同一记录办理事项核对
-/
def check_a962fe5dc407_27 : Rule :=
  ⟨"农产品批发市场的开办者，应当", false, .actEquip, "农产品质量检测设备与检测人员"⟩
theorem rule_a962fe5dc407_27 (e : Evidence) :
    review check_a962fe5dc407_27 e = .matched ↔ backed check_a962fe5dc407_27 e :=
  matched_iff check_a962fe5dc407_27 e
example : tests check_a962fe5dc407_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第二十九条（节选）　禁止使用童工，用人单位必须执行国家和省有关女职工、未成年工劳动保护法律法规规定。
同一记录办理事项核对
-/
def check_4c8391f57392_29 : Rule :=
  ⟨"禁止使用童工，用人单位必须", false, .actExecute, "国家和省有关女职工、未成年工劳动保护法律法规规定"⟩
theorem rule_4c8391f57392_29 (e : Evidence) :
    review check_4c8391f57392_29 e = .matched ↔ backed check_4c8391f57392_29 e :=
  matched_iff check_4c8391f57392_29 e
example : tests check_4c8391f57392_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第三条（节选）　华侨捐赠应当遵循自愿无偿和尊重捐赠人意愿的原则。
同一记录办理事项核对
-/
def check_0cd88a91fe5b_3 : Rule :=
  ⟨"华侨捐赠应当", false, .actFollow, "自愿无偿和尊重捐赠人意愿的原则"⟩
theorem rule_0cd88a91fe5b_3 (e : Evidence) :
    review check_0cd88a91fe5b_3 e = .matched ↔ backed check_0cd88a91fe5b_3 e :=
  matched_iff check_0cd88a91fe5b_3 e
example : tests check_0cd88a91fe5b_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第八条（节选）　司法鉴定机构和司法鉴定人应当履行司法鉴定援助义务，
同一记录办理事项核对
-/
def check_f750bbe7913a_8 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人应当", false, .actFulfill, "司法鉴定援助义务"⟩
theorem rule_f750bbe7913a_8 (e : Evidence) :
    review check_f750bbe7913a_8 e = .matched ↔ backed check_f750bbe7913a_8 e :=
  matched_iff check_f750bbe7913a_8 e
example : tests check_f750bbe7913a_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第三十条（节选）　依法从事市容环境卫生作业服务，应当遵循市容环境卫生作业服务规范，
同一记录办理事项核对
-/
def check_1c86b9f9bc44_30 : Rule :=
  ⟨"依法从事市容环境卫生作业服务，应当", false, .actFollow, "市容环境卫生作业服务规范"⟩
theorem rule_1c86b9f9bc44_30 (e : Evidence) :
    review check_1c86b9f9bc44_30 e = .matched ↔ backed check_1c86b9f9bc44_30 e :=
  matched_iff check_1c86b9f9bc44_30 e
example : tests check_1c86b9f9bc44_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第三十六条（节选）　城市街道两侧、居住区以及城市商店（场）、集贸市场、饭店、旅游景点、车站、港口等公共场所，应当设置封闭式垃圾容器、废物箱等设施及其指示牌。
同一记录办理事项核对
-/
def check_1c86b9f9bc44_36 : Rule :=
  ⟨"城市街道两侧、居住区以及城市商店（场）、集贸市场、饭店、旅游景点、车站、港口等公共场所，应当", false, .actSetUp, "封闭式垃圾容器、废物箱等设施及其指示牌"⟩
theorem rule_1c86b9f9bc44_36 (e : Evidence) :
    review check_1c86b9f9bc44_36 e = .matched ↔ backed check_1c86b9f9bc44_36 e :=
  matched_iff check_1c86b9f9bc44_36 e
example : tests check_1c86b9f9bc44_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第十八条（节选）　特殊教育机构应当配备适合残疾幼儿特点的场所和设施，
同一记录办理事项核对
-/
def check_4a2203e96636_18 : Rule :=
  ⟨"特殊教育机构应当", false, .actEquip, "适合残疾幼儿特点的场所和设施"⟩
theorem rule_4a2203e96636_18 (e : Evidence) :
    review check_4a2203e96636_18 e = .matched ↔ backed check_4a2203e96636_18 e :=
  matched_iff check_4a2203e96636_18 e
example : tests check_4a2203e96636_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第九条（节选）　各级人民政府及有关部门、新闻媒体应当开展学校安全知识和相关法律法规的宣传，
同一记录办理事项核对
-/
def check_1e50f183f091_9 : Rule :=
  ⟨"各级人民政府及有关部门、新闻媒体应当", false, .actCarryOut, "学校安全知识和相关法律法规的宣传"⟩
theorem rule_1e50f183f091_9 (e : Evidence) :
    review check_1e50f183f091_9 e = .matched ↔ backed check_1e50f183f091_9 e :=
  matched_iff check_1e50f183f091_9 e
example : tests check_1e50f183f091_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第三十九条（节选）　教职工应当遵守职业道德和工作纪律，
同一记录办理事项核对
-/
def check_1e50f183f091_39 : Rule :=
  ⟨"教职工应当", false, .actObserve, "职业道德和工作纪律"⟩
theorem rule_1e50f183f091_39 (e : Evidence) :
    review check_1e50f183f091_39 e = .matched ↔ backed check_1e50f183f091_39 e :=
  matched_iff check_1e50f183f091_39 e
example : tests check_1e50f183f091_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第九条（节选）　生产经营单位制定或者修改有关安全生产的规章制度，应当听取工会的意见。
同一记录办理事项核对
-/
def check_685a58746ce8_9 : Rule :=
  ⟨"生产经营单位制定或者修改有关安全生产的规章制度，应当", false, .actHear, "工会的意见"⟩
theorem rule_685a58746ce8_9 (e : Evidence) :
    review check_685a58746ce8_9 e = .matched ↔ backed check_685a58746ce8_9 e :=
  matched_iff check_685a58746ce8_9 e
example : tests check_685a58746ce8_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第五十一条（节选）　外国人在本省进行宗教活动应当遵守中国的法律、法规和规章，
同一记录办理事项核对
-/
def check_761811f510b9_51 : Rule :=
  ⟨"外国人在本省进行宗教活动应当", false, .actObserve, "中国的法律、法规和规章"⟩
theorem rule_761811f510b9_51 (e : Evidence) :
    review check_761811f510b9_51 e = .matched ↔ backed check_761811f510b9_51 e :=
  matched_iff check_761811f510b9_51 e
example : tests check_761811f510b9_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第二条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_18ed021294cb_2 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_18ed021294cb_2 (e : Evidence) :
    review check_18ed021294cb_2 e = .matched ↔ backed check_18ed021294cb_2 e :=
  matched_iff check_18ed021294cb_2 e
example : tests check_18ed021294cb_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第四十一条（节选）　县级以上地方人民政府农业、林业等行政主管部门和乡（镇）人民政府或者街道办事处应当建立农村土地承包经营权流转信息库，
同一记录办理事项核对
-/
def check_f13257741bc5_41 : Rule :=
  ⟨"县级以上地方人民政府农业、林业等行政主管部门和乡（镇）人民政府或者街道办事处应当", false, .actBuild, "农村土地承包经营权流转信息库"⟩
theorem rule_f13257741bc5_41 (e : Evidence) :
    review check_f13257741bc5_41 e = .matched ↔ backed check_f13257741bc5_41 e :=
  matched_iff check_f13257741bc5_41 e
example : tests check_f13257741bc5_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第十六条（节选）　理事长或者理事会应当组织编制年度业务报告、盈余分配方案、亏损处理方案以及财务会计报告，
同一记录办理事项核对
-/
def check_df2309c455d7_16 : Rule :=
  ⟨"理事长或者理事会应当", false, .actOrganize, "编制年度业务报告、盈余分配方案、亏损处理方案以及财务会计报告"⟩
theorem rule_df2309c455d7_16 (e : Evidence) :
    review check_df2309c455d7_16 e = .matched ↔ backed check_df2309c455d7_16 e :=
  matched_iff check_df2309c455d7_16 e
example : tests check_df2309c455d7_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第四十三条（节选）　船舶营运产生的残油、油泥和船舶垃圾等应当实施分类收集、贮存、利用、处置。
同一记录办理事项核对
-/
def check_0f9032ecef29_43 : Rule :=
  ⟨"船舶营运产生的残油、油泥和船舶垃圾等应当", false, .actApply, "分类收集、贮存、利用、处置"⟩
theorem rule_0f9032ecef29_43 (e : Evidence) :
    review check_0f9032ecef29_43 e = .matched ↔ backed check_0f9032ecef29_43 e :=
  matched_iff check_0f9032ecef29_43 e
example : tests check_0f9032ecef29_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第五条（节选）　有关机关制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_a8e4bc7c704c_5 : Rule :=
  ⟨"有关机关制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_a8e4bc7c704c_5 (e : Evidence) :
    review check_a8e4bc7c704c_5 e = .matched ↔ backed check_a8e4bc7c704c_5 e :=
  matched_iff check_a8e4bc7c704c_5 e
example : tests check_a8e4bc7c704c_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第二十二条（节选）　县级以上人民政府或者有关部门应当落实慈善表彰制度，
同一记录办理事项核对
-/
def check_60c3ae8f77e9_22 : Rule :=
  ⟨"县级以上人民政府或者有关部门应当", false, .actImplement, "慈善表彰制度"⟩
theorem rule_60c3ae8f77e9_22 (e : Evidence) :
    review check_60c3ae8f77e9_22 e = .matched ↔ backed check_60c3ae8f77e9_22 e :=
  matched_iff check_60c3ae8f77e9_22 e
example : tests check_60c3ae8f77e9_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第二十九条（节选）　报刊、广播电视、互联网等媒体应当开展慈善公益宣传，
同一记录办理事项核对
-/
def check_60c3ae8f77e9_29 : Rule :=
  ⟨"报刊、广播电视、互联网等媒体应当", false, .actCarryOut, "慈善公益宣传"⟩
theorem rule_60c3ae8f77e9_29 (e : Evidence) :
    review check_60c3ae8f77e9_29 e = .matched ↔ backed check_60c3ae8f77e9_29 e :=
  matched_iff check_60c3ae8f77e9_29 e
example : tests check_60c3ae8f77e9_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第十七条（节选）　重大活动和突发事件的办理部门、应对部门或者专门设立的临时机构应当制定重大活动和突发事件档案工作方案，
同一记录办理事项核对
-/
def check_2e0a6486a30a_17 : Rule :=
  ⟨"重大活动和突发事件的办理部门、应对部门或者专门设立的临时机构应当", false, .actMake, "重大活动和突发事件档案工作方案"⟩
theorem rule_2e0a6486a30a_17 (e : Evidence) :
    review check_2e0a6486a30a_17 e = .matched ↔ backed check_2e0a6486a30a_17 e :=
  matched_iff check_2e0a6486a30a_17 e
example : tests check_2e0a6486a30a_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第二十四条（节选）　国家档案馆应当建立馆藏档案开放审核协同机制，
同一记录办理事项核对
-/
def check_2e0a6486a30a_24 : Rule :=
  ⟨"国家档案馆应当", false, .actBuild, "馆藏档案开放审核协同机制"⟩
theorem rule_2e0a6486a30a_24 (e : Evidence) :
    review check_2e0a6486a30a_24 e = .matched ↔ backed check_2e0a6486a30a_24 e :=
  matched_iff check_2e0a6486a30a_24 e
example : tests check_2e0a6486a30a_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第五十条（节选）　规范异地执法行为，办理案件需要异地执法的，应当遵守法定权限、条件和程序，
同一记录办理事项核对
-/
def check_3156a40e9e32_50 : Rule :=
  ⟨"规范异地执法行为，办理案件需要异地执法的，应当", false, .actObserve, "法定权限、条件和程序"⟩
theorem rule_3156a40e9e32_50 (e : Evidence) :
    review check_3156a40e9e32_50 e = .matched ↔ backed check_3156a40e9e32_50 e :=
  matched_iff check_3156a40e9e32_50 e
example : tests check_3156a40e9e32_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第二十一条（节选）　渔业船舶应当配备有效的安全设备、设施，
同一记录办理事项核对
-/
def check_8d566647e2ed_21 : Rule :=
  ⟨"渔业船舶应当", false, .actEquip, "有效的安全设备、设施"⟩
theorem rule_8d566647e2ed_21 (e : Evidence) :
    review check_8d566647e2ed_21 e = .matched ↔ backed check_8d566647e2ed_21 e :=
  matched_iff check_8d566647e2ed_21 e
example : tests check_8d566647e2ed_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第十一条（节选）　公民参加献血的，其所在单位应当提供便利条件，
同一记录办理事项核对
-/
def check_b50419df9aef_11 : Rule :=
  ⟨"公民参加献血的，其所在单位应当", false, .actSupply, "便利条件"⟩
theorem rule_b50419df9aef_11 (e : Evidence) :
    review check_b50419df9aef_11 e = .matched ↔ backed check_b50419df9aef_11 e :=
  matched_iff check_b50419df9aef_11 e
example : tests check_b50419df9aef_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第十条（节选）　每年农历九月初九老年节，国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织应当开展敬老、助老活动。
同一记录办理事项核对
-/
def check_c7d8836680aa_10 : Rule :=
  ⟨"每年农历九月初九老年节，国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织应当", false, .actCarryOut, "敬老、助老活动"⟩
theorem rule_c7d8836680aa_10 (e : Evidence) :
    review check_c7d8836680aa_10 e = .matched ↔ backed check_c7d8836680aa_10 e :=
  matched_iff check_c7d8836680aa_10 e
example : tests check_c7d8836680aa_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第十七条（节选）　机动车号牌可以采取计算机选号的方式发放。
同一记录可选事项核对
-/
def check_aef7a980b8d3_17 : Rule :=
  ⟨"机动车号牌可以", true, .actTake, "计算机选号的方式发放"⟩
theorem rule_aef7a980b8d3_17 (e : Evidence) :
    review check_aef7a980b8d3_17 e = .matched ↔ backed check_aef7a980b8d3_17 e :=
  matched_iff check_aef7a980b8d3_17 e
example : tests check_aef7a980b8d3_17 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第二十一条（节选）　与建设项目直接有关的建设、勘察、设计、施工、监理、采购等单位的财务收支，应当接受审计机关的审计监督。
同一记录办理事项核对
-/
def check_21f3867fc71d_21 : Rule :=
  ⟨"与建设项目直接有关的建设、勘察、设计、施工、监理、采购等单位的财务收支，应当", false, .actUndergo, "审计机关的审计监督"⟩
theorem rule_21f3867fc71d_21 (e : Evidence) :
    review check_21f3867fc71d_21 e = .matched ↔ backed check_21f3867fc71d_21 e :=
  matched_iff check_21f3867fc71d_21 e
example : tests check_21f3867fc71d_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第三十七条（节选）　中小学等学校应当执行国家和省教育行政部门关于课时和作业量的规定，
同一记录办理事项核对
-/
def check_129b2d25c469_37 : Rule :=
  ⟨"中小学等学校应当", false, .actExecute, "国家和省教育行政部门关于课时和作业量的规定"⟩
theorem rule_129b2d25c469_37 (e : Evidence) :
    review check_129b2d25c469_37 e = .matched ↔ backed check_129b2d25c469_37 e :=
  matched_iff check_129b2d25c469_37 e
example : tests check_129b2d25c469_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第四十三条（节选）　报刊、广播、电视、网络等媒体应当开展家庭教育公益宣传，
同一记录办理事项核对
-/
def check_129b2d25c469_43 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体应当", false, .actCarryOut, "家庭教育公益宣传"⟩
theorem rule_129b2d25c469_43 (e : Evidence) :
    review check_129b2d25c469_43 e = .matched ↔ backed check_129b2d25c469_43 e :=
  matched_iff check_129b2d25c469_43 e
example : tests check_129b2d25c469_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第二十六条（节选）　广播电台、电视台应当遵守广告审查和播放管理制度，
同一记录办理事项核对
-/
def check_a6fb4b4326b4_26 : Rule :=
  ⟨"广播电台、电视台应当", false, .actObserve, "广告审查和播放管理制度"⟩
theorem rule_a6fb4b4326b4_26 (e : Evidence) :
    review check_a6fb4b4326b4_26 e = .matched ↔ backed check_a6fb4b4326b4_26 e :=
  matched_iff check_a6fb4b4326b4_26 e
example : tests check_a6fb4b4326b4_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第六条（节选）　项目建议书编写和可行性研究阶段应当编制投资估算。
同一记录办理事项核对
-/
def check_49976b2cb930_6 : Rule :=
  ⟨"项目建议书编写和可行性研究阶段应当", false, .actPrepare, "投资估算"⟩
theorem rule_49976b2cb930_6 (e : Evidence) :
    review check_49976b2cb930_6 e = .matched ↔ backed check_49976b2cb930_6 e :=
  matched_iff check_49976b2cb930_6 e
example : tests check_49976b2cb930_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第七条（节选）　初步设计阶段应当编制设计概算。
同一记录办理事项核对
-/
def check_49976b2cb930_7 : Rule :=
  ⟨"初步设计阶段应当", false, .actPrepare, "设计概算"⟩
theorem rule_49976b2cb930_7 (e : Evidence) :
    review check_49976b2cb930_7 e = .matched ↔ backed check_49976b2cb930_7 e :=
  matched_iff check_49976b2cb930_7 e
example : tests check_49976b2cb930_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第六条（节选）　广播、电视、报刊、网络等媒体应当开展志愿服务宣传活动，
同一记录办理事项核对
-/
def check_66b8747fe55b_6 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "志愿服务宣传活动"⟩
theorem rule_66b8747fe55b_6 (e : Evidence) :
    review check_66b8747fe55b_6 e = .matched ↔ backed check_66b8747fe55b_6 e :=
  matched_iff check_66b8747fe55b_6 e
example : tests check_66b8747fe55b_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第五条（节选）　技术交易活动应当遵守国家法律、法规，
同一记录办理事项核对
-/
def check_ddacd40fa304_5 : Rule :=
  ⟨"技术交易活动应当", false, .actObserve, "国家法律、法规"⟩
theorem rule_ddacd40fa304_5 (e : Evidence) :
    review check_ddacd40fa304_5 e = .matched ↔ backed check_ddacd40fa304_5 e :=
  matched_iff check_ddacd40fa304_5 e
example : tests check_ddacd40fa304_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第十九条（节选）　教育督导机构实施专项督导或者综合督导，应当征求人大代表、政协委员的意见，
同一记录办理事项核对
-/
def check_96c7bb66ac1e_19 : Rule :=
  ⟨"教育督导机构实施专项督导或者综合督导，应当", false, .actSeek, "人大代表、政协委员的意见"⟩
theorem rule_96c7bb66ac1e_19 (e : Evidence) :
    review check_96c7bb66ac1e_19 e = .matched ↔ backed check_96c7bb66ac1e_19 e :=
  matched_iff check_96c7bb66ac1e_19 e
example : tests check_96c7bb66ac1e_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第四十二条（节选）　无线电监测机构对涉及国家安全、公民人身财产安全和公共利益等重要无线电频率，应当实施保护性监测；
同一记录办理事项核对
-/
def check_679c8df46a00_42 : Rule :=
  ⟨"无线电监测机构对涉及国家安全、公民人身财产安全和公共利益等重要无线电频率，应当", false, .actApply, "保护性监测"⟩
theorem rule_679c8df46a00_42 (e : Evidence) :
    review check_679c8df46a00_42 e = .matched ↔ backed check_679c8df46a00_42 e :=
  matched_iff check_679c8df46a00_42 e
example : tests check_679c8df46a00_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第十八条（节选）　学校应当建立未成年学生体质监测制度，
同一记录办理事项核对
-/
def check_c64f875be52e_18 : Rule :=
  ⟨"学校应当", false, .actBuild, "未成年学生体质监测制度"⟩
theorem rule_c64f875be52e_18 (e : Evidence) :
    review check_c64f875be52e_18 e = .matched ↔ backed check_c64f875be52e_18 e :=
  matched_iff check_c64f875be52e_18 e
example : tests check_c64f875be52e_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第十七条（节选）　被约谈林长应当落实约谈提出的整改要求和整改措施。
同一记录办理事项核对
-/
def check_9cdf638a6ef6_17 : Rule :=
  ⟨"被约谈林长应当", false, .actImplement, "约谈提出的整改要求和整改措施"⟩
theorem rule_9cdf638a6ef6_17 (e : Evidence) :
    review check_9cdf638a6ef6_17 e = .matched ↔ backed check_9cdf638a6ef6_17 e :=
  matched_iff check_9cdf638a6ef6_17 e
example : tests check_9cdf638a6ef6_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第十七条（节选）　乘客应当遵守水上交通安全规定,服从安全管理。
同一记录办理事项核对
-/
def check_43af8a84b3e8_17 : Rule :=
  ⟨"乘客应当", false, .actObserve, "水上交通安全规定,服从安全管理"⟩
theorem rule_43af8a84b3e8_17 (e : Evidence) :
    review check_43af8a84b3e8_17 e = .matched ↔ backed check_43af8a84b3e8_17 e :=
  matched_iff check_43af8a84b3e8_17 e
example : tests check_43af8a84b3e8_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第十九条（节选）　能够确定有权处理部门的，应当告知申请人向有关部门申请处理。
同一记录办理事项核对
-/
def check_fedb2f4f837a_19 : Rule :=
  ⟨"能够确定有权处理部门的，应当", false, .actInform, "申请人向有关部门申请处理"⟩
theorem rule_fedb2f4f837a_19 (e : Evidence) :
    review check_fedb2f4f837a_19 e = .matched ↔ backed check_fedb2f4f837a_19 e :=
  matched_iff check_fedb2f4f837a_19 e
example : tests check_fedb2f4f837a_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第七条（节选）　每年12月4日国家宪法日和全国法制宣传日，国家机关、企业事业单位和其他组织应当开展宪法和法治宣传教育活动。
同一记录办理事项核对
-/
def check_2c3c4f340eb3_7 : Rule :=
  ⟨"每年12月4日国家宪法日和全国法制宣传日，国家机关、企业事业单位和其他组织应当", false, .actCarryOut, "宪法和法治宣传教育活动"⟩
theorem rule_2c3c4f340eb3_7 (e : Evidence) :
    review check_2c3c4f340eb3_7 e = .matched ↔ backed check_2c3c4f340eb3_7 e :=
  matched_iff check_2c3c4f340eb3_7 e
example : tests check_2c3c4f340eb3_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第二十三条（节选）　兴建地下工程设施或者进行地下勘探、采矿等活动，应当采取防护性措施，
同一记录办理事项核对
-/
def check_4cf22a455649_23 : Rule :=
  ⟨"兴建地下工程设施或者进行地下勘探、采矿等活动，应当", false, .actTake, "防护性措施"⟩
theorem rule_4cf22a455649_23 (e : Evidence) :
    review check_4cf22a455649_23 e = .matched ↔ backed check_4cf22a455649_23 e :=
  matched_iff check_4cf22a455649_23 e
example : tests check_4cf22a455649_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第二十八条（节选）　对具有重要饮用水源或者重要生态功能的湖泊，县级以上人民政府应当建立生态补偿机制，
同一记录办理事项核对
-/
def check_859254ef0180_28 : Rule :=
  ⟨"对具有重要饮用水源或者重要生态功能的湖泊，县级以上人民政府应当", false, .actBuild, "生态补偿机制"⟩
theorem rule_859254ef0180_28 (e : Evidence) :
    review check_859254ef0180_28 e = .matched ↔ backed check_859254ef0180_28 e :=
  matched_iff check_859254ef0180_28 e
example : tests check_859254ef0180_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第八十条（节选）　业主或者物业使用人对房屋进行装饰装修，应当遵守法律、法规和《住宅室内装饰装修管理办法》等规章的规定，
同一记录办理事项核对
-/
def check_4e5abe519af4_80 : Rule :=
  ⟨"业主或者物业使用人对房屋进行装饰装修，应当", false, .actObserve, "法律、法规和《住宅室内装饰装修管理办法》等规章的规定"⟩
theorem rule_4e5abe519af4_80 (e : Evidence) :
    review check_4e5abe519af4_80 e = .matched ↔ backed check_4e5abe519af4_80 e :=
  matched_iff check_4e5abe519af4_80 e
example : tests check_4e5abe519af4_80 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第十八条（节选）　公章刻制业经营者承制公章，应当建立印章刻制档案备查，
同一记录办理事项核对
-/
def check_87282fd196db_18 : Rule :=
  ⟨"公章刻制业经营者承制公章，应当", false, .actBuild, "印章刻制档案备查"⟩
theorem rule_87282fd196db_18 (e : Evidence) :
    review check_87282fd196db_18 e = .matched ↔ backed check_87282fd196db_18 e :=
  matched_iff check_87282fd196db_18 e
example : tests check_87282fd196db_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第七条（节选）　电动自行车相关行业协会、商会应当建立健全行业规范，
同一记录办理事项核对
-/
def check_8b0b2a698710_7 : Rule :=
  ⟨"电动自行车相关行业协会、商会应当", false, .actBuildAndImprove, "行业规范"⟩
theorem rule_8b0b2a698710_7 (e : Evidence) :
    review check_8b0b2a698710_7 e = .matched ↔ backed check_8b0b2a698710_7 e :=
  matched_iff check_8b0b2a698710_7 e
example : tests check_8b0b2a698710_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第三十三条（节选）　从事地质勘查的单位，必须接受省人民政府地质矿产主管部门的资格统检和质量监督，
同一记录办理事项核对
-/
def check_a5e857bb1b65_33 : Rule :=
  ⟨"从事地质勘查的单位，必须", false, .actUndergo, "省人民政府地质矿产主管部门的资格统检和质量监督"⟩
theorem rule_a5e857bb1b65_33 (e : Evidence) :
    review check_a5e857bb1b65_33 e = .matched ↔ backed check_a5e857bb1b65_33 e :=
  matched_iff check_a5e857bb1b65_33 e
example : tests check_a5e857bb1b65_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第十七条（节选）　报刊、广播、电视、新闻网站等媒体，应当开展多种形式的禁毒宣传，
同一记录办理事项核对
-/
def check_5438c35b5889_17 : Rule :=
  ⟨"报刊、广播、电视、新闻网站等媒体，应当", false, .actCarryOut, "多种形式的禁毒宣传"⟩
theorem rule_5438c35b5889_17 (e : Evidence) :
    review check_5438c35b5889_17 e = .matched ↔ backed check_5438c35b5889_17 e :=
  matched_iff check_5438c35b5889_17 e
example : tests check_5438c35b5889_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第九条（节选）　科协应当开展适合青少年特点的科学技术活动，
同一记录办理事项核对
-/
def check_ac090430a75e_9 : Rule :=
  ⟨"科协应当", false, .actCarryOut, "适合青少年特点的科学技术活动"⟩
theorem rule_ac090430a75e_9 (e : Evidence) :
    review check_ac090430a75e_9 e = .matched ↔ backed check_ac090430a75e_9 e :=
  matched_iff check_ac090430a75e_9 e
example : tests check_ac090430a75e_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第三条（节选）　科普工作应当遵循政府主导、全民参与、提升素质的原则，
同一记录办理事项核对
-/
def check_253f3f6f4997_3 : Rule :=
  ⟨"科普工作应当", false, .actFollow, "政府主导、全民参与、提升素质的原则"⟩
theorem rule_253f3f6f4997_3 (e : Evidence) :
    review check_253f3f6f4997_3 e = .matched ↔ backed check_253f3f6f4997_3 e :=
  matched_iff check_253f3f6f4997_3 e
example : tests check_253f3f6f4997_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第二十二条（节选）　职业学校、职业培训机构应当开展以增强就业能力为导向、提高职业技能为重点的科普活动。
同一记录办理事项核对
-/
def check_253f3f6f4997_22 : Rule :=
  ⟨"职业学校、职业培训机构应当", false, .actCarryOut, "以增强就业能力为导向、提高职业技能为重点的科普活动"⟩
theorem rule_253f3f6f4997_22 (e : Evidence) :
    review check_253f3f6f4997_22 e = .matched ↔ backed check_253f3f6f4997_22 e :=
  matched_iff check_253f3f6f4997_22 e
example : tests check_253f3f6f4997_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第三十五条（节选）　对受到奖励的见义勇为人员，县级以上平安建设工作机构应当建立档案，
同一记录办理事项核对
-/
def check_24a5bc6495e9_35 : Rule :=
  ⟨"对受到奖励的见义勇为人员，县级以上平安建设工作机构应当", false, .actBuild, "档案"⟩
theorem rule_24a5bc6495e9_35 (e : Evidence) :
    review check_24a5bc6495e9_35 e = .matched ↔ backed check_24a5bc6495e9_35 e :=
  matched_iff check_24a5bc6495e9_35 e
example : tests check_24a5bc6495e9_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第三十七条（节选）　见义勇为奖励和保障专项资金或者基金的管理和使用应当接受财政、审计部门监督和社会监督，
同一记录办理事项核对
-/
def check_24a5bc6495e9_37 : Rule :=
  ⟨"见义勇为奖励和保障专项资金或者基金的管理和使用应当", false, .actUndergo, "财政、审计部门监督和社会监督"⟩
theorem rule_24a5bc6495e9_37 (e : Evidence) :
    review check_24a5bc6495e9_37 e = .matched ↔ backed check_24a5bc6495e9_37 e :=
  matched_iff check_24a5bc6495e9_37 e
example : tests check_24a5bc6495e9_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第十九条（节选）　新增检验项目应当申请单项计量认证。
同一记录办理事项核对
-/
def check_e8ba5ef856ed_19 : Rule :=
  ⟨"新增检验项目应当", false, .actApplyFor, "单项计量认证"⟩
theorem rule_e8ba5ef856ed_19 (e : Evidence) :
    review check_e8ba5ef856ed_19 e = .matched ↔ backed check_e8ba5ef856ed_19 e :=
  matched_iff check_e8ba5ef856ed_19 e
example : tests check_e8ba5ef856ed_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第七条（节选）　从事铁路建设、运输、设备制造维修的相关企业应当落实企业安全生产主体责任，
同一记录办理事项核对
-/
def check_312269b9ddcc_7 : Rule :=
  ⟨"从事铁路建设、运输、设备制造维修的相关企业应当", false, .actImplement, "企业安全生产主体责任"⟩
theorem rule_312269b9ddcc_7 (e : Evidence) :
    review check_312269b9ddcc_7 e = .matched ↔ backed check_312269b9ddcc_7 e :=
  matched_iff check_312269b9ddcc_7 e
example : tests check_312269b9ddcc_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第二十六条（节选）　对铁路线路两侧的塑料大棚、彩钢棚、广告牌、防尘网等轻质物体，所有权人或者管理人应当采取加固防护措施，
同一记录办理事项核对
-/
def check_312269b9ddcc_26 : Rule :=
  ⟨"对铁路线路两侧的塑料大棚、彩钢棚、广告牌、防尘网等轻质物体，所有权人或者管理人应当", false, .actTake, "加固防护措施"⟩
theorem rule_312269b9ddcc_26 (e : Evidence) :
    review check_312269b9ddcc_26 e = .matched ↔ backed check_312269b9ddcc_26 e :=
  matched_iff check_312269b9ddcc_26 e
example : tests check_312269b9ddcc_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第八条（节选）　船舶所有人、经营人或者管理人以及有关作业单位，应当建立健全船舶污染防治责任制和相应的管理制度，
同一记录办理事项核对
-/
def check_a0207cd7bf41_8 : Rule :=
  ⟨"船舶所有人、经营人或者管理人以及有关作业单位，应当", false, .actBuildAndImprove, "船舶污染防治责任制和相应的管理制度"⟩
theorem rule_a0207cd7bf41_8 (e : Evidence) :
    review check_a0207cd7bf41_8 e = .matched ↔ backed check_a0207cd7bf41_8 e :=
  matched_iff check_a0207cd7bf41_8 e
example : tests check_a0207cd7bf41_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第九条（节选）　船舶航行、停泊、作业，以及从事船舶洗舱、修造、拆解、装卸、打捞等作业活动，应当遵守污染防治、饮用水水源保护等有关法律、法规，
同一记录办理事项核对
-/
def check_a0207cd7bf41_9 : Rule :=
  ⟨"船舶航行、停泊、作业，以及从事船舶洗舱、修造、拆解、装卸、打捞等作业活动，应当", false, .actObserve, "污染防治、饮用水水源保护等有关法律、法规"⟩
theorem rule_a0207cd7bf41_9 (e : Evidence) :
    review check_a0207cd7bf41_9 e = .matched ↔ backed check_a0207cd7bf41_9 e :=
  matched_iff check_a0207cd7bf41_9 e
example : tests check_a0207cd7bf41_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第三十三条（节选）　县级以上人民政府应当建立健全目标考核和监督检查机制，
同一记录办理事项核对
-/
def check_ef08af2fbc0a_33 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuildAndImprove, "目标考核和监督检查机制"⟩
theorem rule_ef08af2fbc0a_33 (e : Evidence) :
    review check_ef08af2fbc0a_33 e = .matched ↔ backed check_ef08af2fbc0a_33 e :=
  matched_iff check_ef08af2fbc0a_33 e
example : tests check_ef08af2fbc0a_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第三十一条（节选）　非煤矿山生产过程中应当采取覆盖、绿化等措施；
同一记录办理事项核对
-/
def check_9a6a6185dab3_31 : Rule :=
  ⟨"非煤矿山生产过程中应当", false, .actTake, "覆盖、绿化等措施"⟩
theorem rule_9a6a6185dab3_31 (e : Evidence) :
    review check_9a6a6185dab3_31 e = .matched ↔ backed check_9a6a6185dab3_31 e :=
  matched_iff check_9a6a6185dab3_31 e
example : tests check_9a6a6185dab3_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第三十一条（节选）　利用非物质文化遗产资源，应当处理好保护、传承和开发、利用的关系，
同一记录办理事项核对
-/
def check_68013b865e6c_31 : Rule :=
  ⟨"利用非物质文化遗产资源，应当", false, .actHandle, "好保护、传承和开发、利用的关系"⟩
theorem rule_68013b865e6c_31 (e : Evidence) :
    review check_68013b865e6c_31 e = .matched ↔ backed check_68013b865e6c_31 e :=
  matched_iff check_68013b865e6c_31 e
example : tests check_68013b865e6c_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第五条（节选）　财政经济委员会或者预算委员会应当建立预算审查监督联席会议制度，
同一记录办理事项核对
-/
def check_b59635758246_5 : Rule :=
  ⟨"财政经济委员会或者预算委员会应当", false, .actBuild, "预算审查监督联席会议制度"⟩
theorem rule_b59635758246_5 (e : Evidence) :
    review check_b59635758246_5 e = .matched ↔ backed check_b59635758246_5 e :=
  matched_iff check_b59635758246_5 e
example : tests check_b59635758246_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第七十七条（节选）　报刊、广播、电视、网络等新闻媒体应当开展食品安全法律、法规以及食品安全知识的公益宣传，
同一记录办理事项核对
-/
def check_fc44524b33ec_77 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体应当", false, .actCarryOut, "食品安全法律、法规以及食品安全知识的公益宣传"⟩
theorem rule_fc44524b33ec_77 (e : Evidence) :
    review check_fc44524b33ec_77 e = .matched ↔ backed check_fc44524b33ec_77 e :=
  matched_iff check_fc44524b33ec_77 e
example : tests check_fc44524b33ec_77 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第十三条（节选）　风景名胜区内的奇峰异石、古树名木、名泉名瀑、冰川遗迹、石雕石刻等珍稀资源，应当建立档案，
同一记录办理事项核对
-/
def check_f60178427837_13 : Rule :=
  ⟨"风景名胜区内的奇峰异石、古树名木、名泉名瀑、冰川遗迹、石雕石刻等珍稀资源，应当", false, .actBuild, "档案"⟩
theorem rule_f60178427837_13 (e : Evidence) :
    review check_f60178427837_13 e = .matched ↔ backed check_f60178427837_13 e :=
  matched_iff check_f60178427837_13 e
example : tests check_f60178427837_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
