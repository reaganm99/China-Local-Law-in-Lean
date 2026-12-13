import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第二十三条（节选）　物业管理委员会主任可以由街道办事处、乡镇人民政府或者居（村）民委员会的代表担任。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f5f9713e0230_23 : Rule :=
  ⟨"物业管理委员会主任", "本分句依上下文确定的适用主体", "", "由街道办事处、乡镇人民政府或者居（村）民委员会的代表担任", .choice⟩
theorem rule_f5f9713e0230_23 (e : Evidence) :
    review check_f5f9713e0230_23 e = outcome check_f5f9713e0230_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5f9713e0230_23.context = .yes ∧ e.party check_f5f9713e0230_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5f9713e0230_23.action = .yes ∧ qualification check_f5f9713e0230_23 e = .yes :=
  review_iff check_f5f9713e0230_23 e
example : tests check_f5f9713e0230_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第十四条（节选）　公安、司法机关和相关单位对见义勇为人员及其亲属应当采取有效措施予以保护。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2cb6c1df2582_14 : Rule :=
  ⟨"公安、司法机关和相关单位对见义勇为人员及其亲属", "本分句依上下文确定的适用主体", "", "采取有效措施予以保护", .duty⟩
theorem rule_2cb6c1df2582_14 (e : Evidence) :
    review check_2cb6c1df2582_14 e = outcome check_2cb6c1df2582_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cb6c1df2582_14.context = .yes ∧ e.party check_2cb6c1df2582_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cb6c1df2582_14.action = .yes ∧ qualification check_2cb6c1df2582_14 e = .yes :=
  review_iff check_2cb6c1df2582_14 e
example : tests check_2cb6c1df2582_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第四十一条（节选）　建设单位或者个人在建设工程施工区临时搭建的施工设施和应当拆除的原有建筑物、构筑物，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a3a759068a4b_41 : Rule :=
  ⟨"建设单位或者个人在建设工程施工区临时搭建的施工设施和", "本分句依上下文确定的适用主体", "", "拆除的原有建筑物、构筑物", .duty⟩
theorem rule_a3a759068a4b_41 (e : Evidence) :
    review check_a3a759068a4b_41 e = outcome check_a3a759068a4b_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3a759068a4b_41.context = .yes ∧ e.party check_a3a759068a4b_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3a759068a4b_41.action = .yes ∧ qualification check_a3a759068a4b_41 e = .yes :=
  review_iff check_a3a759068a4b_41 e
example : tests check_a3a759068a4b_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第十七条（节选）　禁止在中小学校周围二百米范围内设立互联网上网服务营业场所、营业性电子游戏室等影响正常教学秩序的经营性场所；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9ad8c88dbd6b_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在中小学校周围二百米范围内设立互联网上网服务营业场所、营业性电子游戏室等影响正常教学秩序的经营性场所", .ban⟩
theorem rule_9ad8c88dbd6b_17 (e : Evidence) :
    review check_9ad8c88dbd6b_17 e = outcome check_9ad8c88dbd6b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ad8c88dbd6b_17.context = .yes ∧ e.party check_9ad8c88dbd6b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ad8c88dbd6b_17.action = .yes ∧ qualification check_9ad8c88dbd6b_17 e = .yes :=
  review_iff check_9ad8c88dbd6b_17 e
example : tests check_9ad8c88dbd6b_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第三十九条（节选）　禁止任何单位和个人擅自使用或者伪造、冒用“洛阳牡丹”地理标志证明商标和地理标志专用标志，或者使用与地理标志证明商标和地理标志专用标志相近、易产生误解的名称或者标识，以及可能误导消费者的文字或者图案标志。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7028c42ba2d4_39 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人擅自使用或者伪造、冒用“洛阳牡丹”地理标志证明商标和地理标志专用标志，或者使用与地理标志证明商标和地理标志专用标志相近、易产生误解的名称或者标识，以及可能误导消费者的文字或者图案标志", .ban⟩
theorem rule_7028c42ba2d4_39 (e : Evidence) :
    review check_7028c42ba2d4_39 e = outcome check_7028c42ba2d4_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_7028c42ba2d4_39.context = .yes ∧ e.party check_7028c42ba2d4_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7028c42ba2d4_39.action = .yes ∧ qualification check_7028c42ba2d4_39 e = .yes :=
  review_iff check_7028c42ba2d4_39 e
example : tests check_7028c42ba2d4_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第十八条（节选）　对生态区位重要、生态功能明显，但面积较小不适宜设立湿地自然保护区和湿地自然公园的湿地，县（区）人民政府可以采取建立湿地保护小区的方式，保持湿地的自然特性和生态特征。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_feaebb307d06_18 : Rule :=
  ⟨"对生态区位重要、生态功能明显，但面积较小不适宜设立湿地自然保护区和湿地自然公园的湿地", "县（区）人民政府", "", "采取建立湿地保护小区的方式，保持湿地的自然特性和生态特征", .choice⟩
theorem rule_feaebb307d06_18 (e : Evidence) :
    review check_feaebb307d06_18 e = outcome check_feaebb307d06_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_feaebb307d06_18.context = .yes ∧ e.party check_feaebb307d06_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_feaebb307d06_18.action = .yes ∧ qualification check_feaebb307d06_18 e = .yes :=
  review_iff check_feaebb307d06_18 e
example : tests check_feaebb307d06_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第四十七条（节选）　本条例规定的行政处罚，可以由市、县（市）燃气管理部门委托的燃气管理机构实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_615ac503356b_47 : Rule :=
  ⟨"本条例规定的行政处罚，", "本分句依上下文确定的适用主体", "", "由市、县（市）燃气管理部门委托的燃气管理机构实施", .choice⟩
theorem rule_615ac503356b_47 (e : Evidence) :
    review check_615ac503356b_47 e = outcome check_615ac503356b_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_615ac503356b_47.context = .yes ∧ e.party check_615ac503356b_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_615ac503356b_47.action = .yes ∧ qualification check_615ac503356b_47 e = .yes :=
  review_iff check_615ac503356b_47 e
example : tests check_615ac503356b_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第十七条（节选）　不得擅自改变机动车已登记的结构、构造或者特征，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1a070ede4f66_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "擅自改变机动车已登记的结构、构造或者特征", .ban⟩
theorem rule_1a070ede4f66_17 (e : Evidence) :
    review check_1a070ede4f66_17 e = outcome check_1a070ede4f66_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a070ede4f66_17.context = .yes ∧ e.party check_1a070ede4f66_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a070ede4f66_17.action = .yes ∧ qualification check_1a070ede4f66_17 e = .yes :=
  review_iff check_1a070ede4f66_17 e
example : tests check_1a070ede4f66_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第十三条（节选）　陆浑水库饮用水水源一级保护区内的水质，不得低于国家规定的地表水环境质量标准Ⅱ类标准，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3cf0aa85e823_13 : Rule :=
  ⟨"陆浑水库饮用水水源一级保护区内的水质，", "本分句依上下文确定的适用主体", "", "低于国家规定的地表水环境质量标准Ⅱ类标准", .ban⟩
theorem rule_3cf0aa85e823_13 (e : Evidence) :
    review check_3cf0aa85e823_13 e = outcome check_3cf0aa85e823_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cf0aa85e823_13.context = .yes ∧ e.party check_3cf0aa85e823_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cf0aa85e823_13.action = .yes ∧ qualification check_3cf0aa85e823_13 e = .yes :=
  review_iff check_3cf0aa85e823_13 e
example : tests check_3cf0aa85e823_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
