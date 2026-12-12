import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第二十九条（节选）　修改后的保护规划，应当按照原审批程序报送审批和备案。
依规办理核对
-/
def check_d27836e9ba4b_29 : Rule := ⟨"修改后的保护规划，", none, .applyRule, "原审批程序",
    "原审批程序", [], some "报送审批和备案"⟩
theorem rule_d27836e9ba4b_29 (e : Evidence) :
    review check_d27836e9ba4b_29 e = .unmet ↔ gap check_d27836e9ba4b_29 e :=
  gap_iff check_d27836e9ba4b_29 e
example : tests check_d27836e9ba4b_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第三条（节选）　学生伤害事故的预防与处理，应当遵循预防为主、处理及时、公正合理的原则。
原则适用核对
-/
def check_143a44566586_3 : Rule := ⟨"学生伤害事故的预防与处理，", none, .principle, "预防为主、处理及时、公正合理的原则",
    "预防为主、处理及时、公正合理的原则", [], none⟩
theorem rule_143a44566586_3 (e : Evidence) :
    review check_143a44566586_3 e = .unmet ↔ gap check_143a44566586_3 e :=
  gap_iff check_143a44566586_3 e
example : tests check_143a44566586_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第二条（节选）　经营者为消费者提供其生产、销售的商品或者提供服务，应当遵守本条例。
遵守执行核对
-/
def check_7193f0a2cdcc_2 : Rule := ⟨"经营者为消费者提供其生产、销售的商品或者提供服务，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7193f0a2cdcc_2 (e : Evidence) :
    review check_7193f0a2cdcc_2 e = .unmet ↔ gap check_7193f0a2cdcc_2 e :=
  gap_iff check_7193f0a2cdcc_2 e
example : tests check_7193f0a2cdcc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第二十一条（节选）　建设和施工单位应当按照批准的避让或保护方案保护古树名木。
依规办理核对
-/
def check_61d81efdf0f2_21 : Rule := ⟨"建设和施工单位", none, .applyRule, "批准的避让或保护方案",
    "批准的避让或保护方案", [], some "保护古树名木"⟩
theorem rule_61d81efdf0f2_21 (e : Evidence) :
    review check_61d81efdf0f2_21 e = .unmet ↔ gap check_61d81efdf0f2_21 e :=
  gap_iff check_61d81efdf0f2_21 e
example : tests check_61d81efdf0f2_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第二条（节选）　在遗址保护范围和建设控制地带内进行生产、生活及其他活动的一切单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_ae25c5f531da_2 : Rule := ⟨"在遗址保护范围和建设控制地带内进行生产、生活及其他活动的一切单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ae25c5f531da_2 (e : Evidence) :
    review check_ae25c5f531da_2 e = .unmet ↔ gap check_ae25c5f531da_2 e :=
  gap_iff check_ae25c5f531da_2 e
example : tests check_ae25c5f531da_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第二条（节选）　本市城乡规划的制定和实施以及在规划区内进行各项建设活动，应当遵守本条例。
遵守执行核对
-/
def check_c9ea1e6622f2_2 : Rule := ⟨"本市城乡规划的制定和实施以及在规划区内进行各项建设活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c9ea1e6622f2_2 (e : Evidence) :
    review check_c9ea1e6622f2_2 e = .unmet ↔ gap check_c9ea1e6622f2_2 e :=
  gap_iff check_c9ea1e6622f2_2 e
example : tests check_c9ea1e6622f2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第三十条（节选）　市、区县人民政府和开发区管理委员会应当根据本条例和相关法律法规，完善检查监督、投诉举报、教育指导、诚信激励、失信惩戒、联合执法等文明行为促进工作机制。
办理依据核对
-/
def check_b941546247ee_30 : Rule := ⟨"市、区县人民政府和开发区管理委员会", none, .basedOn, "本条例和相关法律法规",
    "本条例和相关法律法规", [], some "完善检查监督、投诉举报、教育指导、诚信激励、失信惩戒、联合执法等文明行为促进工作机制"⟩
theorem rule_b941546247ee_30 (e : Evidence) :
    review check_b941546247ee_30 e = .unmet ↔ gap check_b941546247ee_30 e :=
  gap_iff check_b941546247ee_30 e
example : tests check_b941546247ee_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第三条（节选）　水环境保护应当坚持保护优先、预防为主、统筹规划、综合治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_13c7196527c7_3 : Rule := ⟨"水环境保护", none, .principle, "保护优先、预防为主、统筹规划、综合治理、公众参与、损害担责的原则",
    "保护优先、预防为主、统筹规划、综合治理、公众参与、损害担责的原则", [], none⟩
theorem rule_13c7196527c7_3 (e : Evidence) :
    review check_13c7196527c7_3 e = .unmet ↔ gap check_13c7196527c7_3 e :=
  gap_iff check_13c7196527c7_3 e
example : tests check_13c7196527c7_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_7a974c3dd5b4_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7a974c3dd5b4_2 (e : Evidence) :
    review check_7a974c3dd5b4_2 e = .unmet ↔ gap check_7a974c3dd5b4_2 e :=
  gap_iff check_7a974c3dd5b4_2 e
example : tests check_7a974c3dd5b4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
