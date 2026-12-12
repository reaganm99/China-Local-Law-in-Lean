import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第三条（节选）　合作创新区的建设发展应当坚持党的领导、规划引领、改革创新、港产城融合原则；
原则适用核对
-/
def check_45c98f39f27d_3 : Rule := ⟨"合作创新区的建设发展", none, .principle, "党的领导、规划引领、改革创新、港产城融合原则",
    "党的领导、规划引领、改革创新、港产城融合原则", [], none⟩
theorem rule_45c98f39f27d_3 (e : Evidence) :
    review check_45c98f39f27d_3 e = .unmet ↔ gap check_45c98f39f27d_3 e :=
  gap_iff check_45c98f39f27d_3 e
example : tests check_45c98f39f27d_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第三条（节选）　市人大常委会讨论、决定重大事项应当遵循坚持中国共产党的领导、人民主体地位、依法治国、围绕中心服务大局、从本市实际出发的原则。
原则适用核对
-/
def check_99d4e1d7223e_3 : Rule := ⟨"市人大常委会讨论、决定重大事项", none, .principle, "坚持中国共产党的领导、人民主体地位、依法治国、围绕中心服务大局、从本市实际出发的原则",
    "坚持中国共产党的领导、人民主体地位、依法治国、围绕中心服务大局、从本市实际出发的原则", [], none⟩
theorem rule_99d4e1d7223e_3 (e : Evidence) :
    review check_99d4e1d7223e_3 e = .unmet ↔ gap check_99d4e1d7223e_3 e :=
  gap_iff check_99d4e1d7223e_3 e
example : tests check_99d4e1d7223e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第三条（节选）　华侨权益保护应当遵循平等保护的原则。
原则适用核对
-/
def check_54ae7fbd9045_3 : Rule := ⟨"华侨权益保护", none, .principle, "平等保护的原则",
    "平等保护的原则", [], none⟩
theorem rule_54ae7fbd9045_3 (e : Evidence) :
    review check_54ae7fbd9045_3 e = .unmet ↔ gap check_54ae7fbd9045_3 e :=
  gap_iff check_54ae7fbd9045_3 e
example : tests check_54ae7fbd9045_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第二十五条（节选）　国土空间总体规划应当按照国家和省有关规定划定落实生态保护红线、永久基本农田和城镇开发边界三条控制线。
依规办理核对
-/
def check_a10de80f26eb_25 : Rule := ⟨"国土空间总体规划", none, .applyRule, "国家和省有关规定",
    "国家和省有关规定", [], some "划定落实生态保护红线、永久基本农田和城镇开发边界三条控制线"⟩
theorem rule_a10de80f26eb_25 (e : Evidence) :
    review check_a10de80f26eb_25 e = .unmet ↔ gap check_a10de80f26eb_25 e :=
  gap_iff check_a10de80f26eb_25 e
example : tests check_a10de80f26eb_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第二十七条（节选）　处置生活垃圾应当符合环境卫生质量标准和规范。
符合要求核对
-/
def check_48e1b85af5a7_27 : Rule := ⟨"处置生活垃圾", none, .matchRule, "环境卫生质量标准和规范",
    "环境卫生质量标准和规范", [], none⟩
theorem rule_48e1b85af5a7_27 (e : Evidence) :
    review check_48e1b85af5a7_27 e = .unmet ↔ gap check_48e1b85af5a7_27 e :=
  gap_iff check_48e1b85af5a7_27 e
example : tests check_48e1b85af5a7_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第十七条（节选）　客运出租汽车经营者投入营运的车辆，应当符合市人民政府规定的标准车型、车身色饰及其他条件。
符合要求核对
-/
def check_968474dd1085_17 : Rule := ⟨"客运出租汽车经营者投入营运的车辆，", none, .matchRule, "市人民政府规定的标准车型、车身色饰及其他条件",
    "市人民政府规定的标准车型、车身色饰及其他条件", [], none⟩
theorem rule_968474dd1085_17 (e : Evidence) :
    review check_968474dd1085_17 e = .unmet ↔ gap check_968474dd1085_17 e :=
  gap_iff check_968474dd1085_17 e
example : tests check_968474dd1085_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第二十六条（节选）　市及区（市）县人民政府有关部门及有关单位，应当依照法律、法规和国家有关规定，设置或者建设废物回收设施。
依规办理核对
-/
def check_97356cbeecd9_26 : Rule := ⟨"市及区（市）县人民政府有关部门及有关单位，", none, .applyRule, "法律、法规和国家有关规定",
    "法律、法规和国家有关规定", [], some "设置或者建设废物回收设施"⟩
theorem rule_97356cbeecd9_26 (e : Evidence) :
    review check_97356cbeecd9_26 e = .unmet ↔ gap check_97356cbeecd9_26 e :=
  gap_iff check_97356cbeecd9_26 e
example : tests check_97356cbeecd9_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第三条（节选）　海洋环境保护应当坚持陆海统筹、综合治理、公众参与、节约和保护优先、自然恢复为主、损害担责的原则。
原则适用核对
-/
def check_5dad91f0e2d5_3 : Rule := ⟨"海洋环境保护", none, .principle, "陆海统筹、综合治理、公众参与、节约和保护优先、自然恢复为主、损害担责的原则",
    "陆海统筹、综合治理、公众参与、节约和保护优先、自然恢复为主、损害担责的原则", [], none⟩
theorem rule_5dad91f0e2d5_3 (e : Evidence) :
    review check_5dad91f0e2d5_3 e = .unmet ↔ gap check_5dad91f0e2d5_3 e :=
  gap_iff check_5dad91f0e2d5_3 e
example : tests check_5dad91f0e2d5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第三条（节选）　物业管理应当遵循业主自治管理、专业服务、社区治理、政府监管相结合的原则。
原则适用核对
-/
def check_588eaf6617b7_3 : Rule := ⟨"物业管理", none, .principle, "业主自治管理、专业服务、社区治理、政府监管相结合的原则",
    "业主自治管理、专业服务、社区治理、政府监管相结合的原则", [], none⟩
theorem rule_588eaf6617b7_3 (e : Evidence) :
    review check_588eaf6617b7_3 e = .unmet ↔ gap check_588eaf6617b7_3 e :=
  gap_iff check_588eaf6617b7_3 e
example : tests check_588eaf6617b7_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第四十四条（节选）　物业服务收费应当按照国家和省有关规定分别实行政府指导价和市场调节价。
依规办理核对
-/
def check_588eaf6617b7_44 : Rule := ⟨"物业服务收费", none, .applyRule, "国家和省有关规定",
    "国家和省有关规定", [], some "分别实行政府指导价和市场调节价"⟩
theorem rule_588eaf6617b7_44 (e : Evidence) :
    review check_588eaf6617b7_44 e = .unmet ↔ gap check_588eaf6617b7_44 e :=
  gap_iff check_588eaf6617b7_44 e
example : tests check_588eaf6617b7_44 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第五条（节选）　市邮政管理部门对邮政市场实施监督管理，应当遵循公开、公平、公正以及鼓励竞争、促进发展的原则。
原则适用核对
-/
def check_282d85aeb833_5 : Rule := ⟨"市邮政管理部门对邮政市场实施监督管理，", none, .principle, "公开、公平、公正以及鼓励竞争、促进发展的原则",
    "公开、公平、公正以及鼓励竞争、促进发展的原则", [], none⟩
theorem rule_282d85aeb833_5 (e : Evidence) :
    review check_282d85aeb833_5 e = .unmet ↔ gap check_282d85aeb833_5 e :=
  gap_iff check_282d85aeb833_5 e
example : tests check_282d85aeb833_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
