import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第二条（节选）　本市行政区域内全民义务植树活动，应当遵守本条例。
遵守执行核对
-/
def check_57a001b8b52d_2 : Rule := ⟨"本市行政区域内全民义务植树活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_57a001b8b52d_2 (e : Evidence) :
    review check_57a001b8b52d_2 e = .unmet ↔ gap check_57a001b8b52d_2 e :=
  gap_iff check_57a001b8b52d_2 e
example : tests check_57a001b8b52d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第三条（节选）　南北山绿化工作应当遵循生态优先、政府主导、市场参与、统一规划、建管并重的原则。
原则适用核对
-/
def check_313ea1f1c963_3 : Rule := ⟨"南北山绿化工作", none, .principle, "生态优先、政府主导、市场参与、统一规划、建管并重的原则",
    "生态优先、政府主导、市场参与、统一规划、建管并重的原则", [], none⟩
theorem rule_313ea1f1c963_3 (e : Evidence) :
    review check_313ea1f1c963_3 e = .unmet ↔ gap check_313ea1f1c963_3 e :=
  gap_iff check_313ea1f1c963_3 e
example : tests check_313ea1f1c963_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第二条（节选）　本市行政区域内制定、实施和修改城乡规划，在规划区内进行建设活动及其监督管理，应当遵守本条例。
遵守执行核对
-/
def check_162beafa22b5_2 : Rule := ⟨"本市行政区域内制定、实施和修改城乡规划，在规划区内进行建设活动及其监督管理，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_162beafa22b5_2 (e : Evidence) :
    review check_162beafa22b5_2 e = .unmet ↔ gap check_162beafa22b5_2 e :=
  gap_iff check_162beafa22b5_2 e
example : tests check_162beafa22b5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第三条（节选）　管廊的规划、建设、运营、维护和监督管理应当遵循政府主导、社会参与、科学规划、统筹建设、安全运行、有偿使用的原则。
原则适用核对
-/
def check_fc1a75d9e9cf_3 : Rule := ⟨"管廊的规划、建设、运营、维护和监督管理", none, .principle, "政府主导、社会参与、科学规划、统筹建设、安全运行、有偿使用的原则",
    "政府主导、社会参与、科学规划、统筹建设、安全运行、有偿使用的原则", [], none⟩
theorem rule_fc1a75d9e9cf_3 (e : Evidence) :
    review check_fc1a75d9e9cf_3 e = .unmet ↔ gap check_fc1a75d9e9cf_3 e :=
  gap_iff check_fc1a75d9e9cf_3 e
example : tests check_fc1a75d9e9cf_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第十四条（节选）　房地产开发企业开发建设的房地产项目，应当符合有关法律法规的规定和建筑工程勘察、设计、施工的质量、安全标准以及合同约定。
符合要求核对
-/
def check_9fb75a0608cc_14 : Rule := ⟨"房地产开发企业开发建设的房地产项目，", none, .matchRule, "有关法律法规的规定和建筑工程勘察、设计、施工的质量、安全标准以及合同约定",
    "有关法律法规的规定和建筑工程勘察、设计、施工的质量、安全标准以及合同约定", [], none⟩
theorem rule_9fb75a0608cc_14 (e : Evidence) :
    review check_9fb75a0608cc_14 e = .unmet ↔ gap check_9fb75a0608cc_14 e :=
  gap_iff check_9fb75a0608cc_14 e
example : tests check_9fb75a0608cc_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第三条（节选）　建设示范中心城市应当坚持生态优先、科学规划、绿色发展、创新驱动、示范引领、政府引导、社会参与的原则。
原则适用核对
-/
def check_97d706d20909_3 : Rule := ⟨"建设示范中心城市", none, .principle, "生态优先、科学规划、绿色发展、创新驱动、示范引领、政府引导、社会参与的原则",
    "生态优先、科学规划、绿色发展、创新驱动、示范引领、政府引导、社会参与的原则", [], none⟩
theorem rule_97d706d20909_3 (e : Evidence) :
    review check_97d706d20909_3 e = .unmet ↔ gap check_97d706d20909_3 e :=
  gap_iff check_97d706d20909_3 e
example : tests check_97d706d20909_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第十一条（节选）　从事技术广告活动应当遵守《中华人民共和国广告法》等有关法律法规的规定。
遵守执行核对
-/
def check_c66e1fa99fdb_11 : Rule := ⟨"从事技术广告活动", none, .observe, "《中华人民共和国广告法》等有关法律法规的规定",
    "《中华人民共和国广告法》等有关法律法规的规定", [], none⟩
theorem rule_c66e1fa99fdb_11 (e : Evidence) :
    review check_c66e1fa99fdb_11 e = .unmet ↔ gap check_c66e1fa99fdb_11 e :=
  gap_iff check_c66e1fa99fdb_11 e
example : tests check_c66e1fa99fdb_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第三条（节选）　旅游市场管理应当坚持政府主导、属地管理、部门联动、行业自律、社会参与的原则。
原则适用核对
-/
def check_282bce5024c0_3 : Rule := ⟨"旅游市场管理", none, .principle, "政府主导、属地管理、部门联动、行业自律、社会参与的原则",
    "政府主导、属地管理、部门联动、行业自律、社会参与的原则", [], none⟩
theorem rule_282bce5024c0_3 (e : Evidence) :
    review check_282bce5024c0_3 e = .unmet ↔ gap check_282bce5024c0_3 e :=
  gap_iff check_282bce5024c0_3 e
example : tests check_282bce5024c0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第九条（节选）　排放油烟、异味的专门烟道的高度和位置，应当符合有关规定。
符合要求核对
-/
def check_61f8618d7f65_9 : Rule := ⟨"排放油烟、异味的专门烟道的高度和位置，", none, .matchRule, "有关规定",
    "有关规定", [], none⟩
theorem rule_61f8618d7f65_9 (e : Evidence) :
    review check_61f8618d7f65_9 e = .unmet ↔ gap check_61f8618d7f65_9 e :=
  gap_iff check_61f8618d7f65_9 e
example : tests check_61f8618d7f65_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第三条（节选）　电梯安全工作应当遵循安全第一、预防为主、权责明确、便民高效的原则。
原则适用核对
-/
def check_fa6a11f072a8_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、权责明确、便民高效的原则",
    "安全第一、预防为主、权责明确、便民高效的原则", [], none⟩
theorem rule_fa6a11f072a8_3 (e : Evidence) :
    review check_fa6a11f072a8_3 e = .unmet ↔ gap check_fa6a11f072a8_3 e :=
  gap_iff check_fa6a11f072a8_3 e
example : tests check_fa6a11f072a8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
