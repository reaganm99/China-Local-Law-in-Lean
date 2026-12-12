import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第十五条（节选）　乡村设计应当根据村庄规划和其他相关规划，对村庄田园景观、基础设施、公共服务设施以及其他开放空间、重要空间节点进行设计。
办理依据核对
-/
def check_c2dd2bc45fb5_15 : Rule := ⟨"乡村设计", none, .basedOn, "村庄规划和其他相关规划",
    "村庄规划和其他相关规划", [], some "对村庄田园景观、基础设施、公共服务设施以及其他开放空间、重要空间节点进行设计"⟩
theorem rule_c2dd2bc45fb5_15 (e : Evidence) :
    review check_c2dd2bc45fb5_15 e = .unmet ↔ gap check_c2dd2bc45fb5_15 e :=
  gap_iff check_c2dd2bc45fb5_15 e
example : tests check_c2dd2bc45fb5_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第三条（节选）　客运出租汽车行业应当遵循依法经营、安全运营、以人为本、规范服务、方便出行的原则。
原则适用核对
-/
def check_b777bb285ffe_3 : Rule := ⟨"客运出租汽车行业", none, .principle, "依法经营、安全运营、以人为本、规范服务、方便出行的原则",
    "依法经营", ["安全运营", "以人为本", "规范服务", "方便出行"], none⟩
theorem rule_b777bb285ffe_3 (e : Evidence) :
    review check_b777bb285ffe_3 e = .unmet ↔ gap check_b777bb285ffe_3 e :=
  gap_iff check_b777bb285ffe_3 e
example : tests check_b777bb285ffe_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第十七条（节选）　施工单位应当按照房屋结构改造安全行政许可决定实施改造；
依规办理核对
-/
def check_5d58f81c4c83_17 : Rule := ⟨"施工单位", none, .applyRule, "房屋结构改造安全行政许可决定",
    "房屋结构改造安全行政许可决定", [], some "实施改造"⟩
theorem rule_5d58f81c4c83_17 (e : Evidence) :
    review check_5d58f81c4c83_17 e = .unmet ↔ gap check_5d58f81c4c83_17 e :=
  gap_iff check_5d58f81c4c83_17 e
example : tests check_5d58f81c4c83_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第四条（节选）　排水管理应当遵循尊重自然、统筹城乡、科学规划、建管并重、保障安全、综合利用的原则。
原则适用核对
-/
def check_6104692c48a8_4 : Rule := ⟨"排水管理", none, .principle, "尊重自然、统筹城乡、科学规划、建管并重、保障安全、综合利用的原则",
    "尊重自然、统筹城乡、科学规划、建管并重、保障安全、综合利用的原则", [], none⟩
theorem rule_6104692c48a8_4 (e : Evidence) :
    review check_6104692c48a8_4 e = .unmet ↔ gap check_6104692c48a8_4 e :=
  gap_iff check_6104692c48a8_4 e
example : tests check_6104692c48a8_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第四条（节选）　生态补偿应当遵循政府主导、社会参与、权责一致、突出重点、统筹兼顾、逐步推进的原则。
原则适用核对
-/
def check_e4caa582a66f_4 : Rule := ⟨"生态补偿", none, .principle, "政府主导、社会参与、权责一致、突出重点、统筹兼顾、逐步推进的原则",
    "政府主导、社会参与、权责一致、突出重点、统筹兼顾、逐步推进的原则", [], none⟩
theorem rule_e4caa582a66f_4 (e : Evidence) :
    review check_e4caa582a66f_4 e = .unmet ↔ gap check_e4caa582a66f_4 e :=
  gap_iff check_e4caa582a66f_4 e
example : tests check_e4caa582a66f_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第五条（节选）　生活垃圾分类管理应当遵循政府主导、全民参与、城乡统筹、系统推进的原则。
原则适用核对
-/
def check_bf401be61809_5 : Rule := ⟨"生活垃圾分类管理", none, .principle, "政府主导、全民参与、城乡统筹、系统推进的原则",
    "政府主导、全民参与、城乡统筹、系统推进的原则", [], none⟩
theorem rule_bf401be61809_5 (e : Evidence) :
    review check_bf401be61809_5 e = .unmet ↔ gap check_bf401be61809_5 e :=
  gap_iff check_bf401be61809_5 e
example : tests check_bf401be61809_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第三条（节选）　电梯安全工作应当坚持安全第一、预防为主、权责明确、便民高效、综合治理的原则。
原则适用核对
-/
def check_e4260a4354b5_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、权责明确、便民高效、综合治理的原则",
    "安全第一、预防为主、权责明确、便民高效、综合治理的原则", [], none⟩
theorem rule_e4260a4354b5_3 (e : Evidence) :
    review check_e4260a4354b5_3 e = .unmet ↔ gap check_e4260a4354b5_3 e :=
  gap_iff check_e4260a4354b5_3 e
example : tests check_e4260a4354b5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《苏州市禁止猎捕陆生野生动物条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5
原文节选
第二条（节选）　在本市行政区域内，任何单位和个人应当遵守本条例。
遵守执行核对
-/
def check_106e6fd3205b_2 : Rule := ⟨"在本市行政区域内，任何单位和个人", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_106e6fd3205b_2 (e : Evidence) :
    review check_106e6fd3205b_2 e = .unmet ↔ gap check_106e6fd3205b_2 e :=
  gap_iff check_106e6fd3205b_2 e
example : tests check_106e6fd3205b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第三条（节选）　终身学习促进工作应当坚持政府主导、社会协同、全民参与、资源共享的原则。
原则适用核对
-/
def check_20e22f94e454_3 : Rule := ⟨"终身学习促进工作", none, .principle, "政府主导、社会协同、全民参与、资源共享的原则",
    "政府主导、社会协同、全民参与、资源共享的原则", [], none⟩
theorem rule_20e22f94e454_3 (e : Evidence) :
    review check_20e22f94e454_3 e = .unmet ↔ gap check_20e22f94e454_3 e :=
  gap_iff check_20e22f94e454_3 e
example : tests check_20e22f94e454_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第二条（节选）　在本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的其他单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_8c99fac24514_2 : Rule := ⟨"在本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的其他单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8c99fac24514_2 (e : Evidence) :
    review check_8c99fac24514_2 e = .unmet ↔ gap check_8c99fac24514_2 e :=
  gap_iff check_8c99fac24514_2 e
example : tests check_8c99fac24514_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
