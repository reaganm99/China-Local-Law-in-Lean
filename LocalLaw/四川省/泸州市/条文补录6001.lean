import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第十六条（节选）　山体保护专项规划应当划定保护山体周边的建设控制区，明确规划建设的管控要求。
并列行动分别核对
-/
def check_351d3dfb8959_16 : Rule :=
  ⟨"山体保护专项规划应当", "划定保护山体周边的建设控制区", "", "明确规划建设的管控要求", .must⟩
theorem rule_351d3dfb8959_16 (e : Evidence) :
    review check_351d3dfb8959_16 e = .met ↔ complete check_351d3dfb8959_16 e :=
  met_iff check_351d3dfb8959_16 e
example : tests check_351d3dfb8959_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第二十条（节选）　市人民代表大会常务委员会制定年度立法计划，应当与省人民代表大会常务委员会法制工作机构沟通，并在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会。
同案两步履行核对
-/
def check_27c17fb32b75_20 : Rule :=
  ⟨"市人民代表大会常务委员会制定年度立法计划，应当", "与省人民代表大会常务委员会法制工作机构沟通", "并", "在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会", .must⟩
theorem rule_27c17fb32b75_20 (e : Evidence) :
    review check_27c17fb32b75_20 e = .met ↔ complete check_27c17fb32b75_20 e :=
  met_iff check_27c17fb32b75_20 e
example : tests check_27c17fb32b75_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第七十六条（节选）　报请批准地方性法规，应当在省人民代表大会常务委员会会议举行一个月前向省人民代表大会常务委员会提出报请批准的议案，并附地方性法规的文本、说明以及论证情况、听证情况等有关资料。
同案两步履行核对
-/
def check_27c17fb32b75_76 : Rule :=
  ⟨"报请批准地方性法规，应当", "在省人民代表大会常务委员会会议举行一个月前向省人民代表大会常务委员会提出报请批准的议案", "并", "附地方性法规的文本、说明以及论证情况、听证情况等有关资料", .must⟩
theorem rule_27c17fb32b75_76 (e : Evidence) :
    review check_27c17fb32b75_76 e = .met ↔ complete check_27c17fb32b75_76 e :=
  met_iff check_27c17fb32b75_76 e
example : tests check_27c17fb32b75_76 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第十一条（节选）　建（构）筑物屋顶，临街的阳台、窗台、观景台、外走廊应当保持整洁，不得堆放、吊挂影响市容的物品。
同案履行及禁止核对
-/
def check_e4c724de63d9_11 : Rule :=
  ⟨"建（构）筑物屋顶，临街的阳台、窗台、观景台、外走廊应当", "保持整洁", "不得", "堆放、吊挂影响市容的物品", .mustNot⟩
theorem rule_e4c724de63d9_11 (e : Evidence) :
    review check_e4c724de63d9_11 e = .met ↔ complete check_e4c724de63d9_11 e :=
  met_iff check_e4c724de63d9_11 e
example : tests check_e4c724de63d9_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第九条（节选）　广播、电视、报刊、网络等新闻媒体应当开展海绵城市建设管理的公益宣传和舆论监督，引导全社会积极参与海绵城市建设管理。
并列行动分别核对
-/
def check_23566d75acb0_9 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体应当", "开展海绵城市建设管理的公益宣传和舆论监督", "", "引导全社会积极参与海绵城市建设管理", .must⟩
theorem rule_23566d75acb0_9 (e : Evidence) :
    review check_23566d75acb0_9 e = .met ↔ complete check_23566d75acb0_9 e :=
  met_iff check_23566d75acb0_9 e
example : tests check_23566d75acb0_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第三十二条（节选）　在白酒文化生态保护区域内新建、改造或者修缮建（构）筑物，应当尊重该区域的传统文化和历史风貌，并与之相协调。
同案两步履行核对
-/
def check_98c468a8704c_32 : Rule :=
  ⟨"在白酒文化生态保护区域内新建、改造或者修缮建（构）筑物，应当", "尊重该区域的传统文化和历史风貌", "并", "与之相协调", .must⟩
theorem rule_98c468a8704c_32 (e : Evidence) :
    review check_98c468a8704c_32 e = .met ↔ complete check_98c468a8704c_32 e :=
  met_iff check_98c468a8704c_32 e
example : tests check_98c468a8704c_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
