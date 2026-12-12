import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第二条（节选）　凡在本市行政区域内的一切水域（含宜渔稻田）、滩涂从事养殖和采捕水生动物、水生植物等渔业活动，都应当遵守本实施办法。
遵守执行核对
-/
def check_10943c2a2fd2_2 : Rule := ⟨"凡在本市行政区域内的一切水域（含宜渔稻田）、滩涂从事养殖和采捕水生动物、水生植物等渔业活动，都", some "本市行政区域内", .observe, "本实施办法",
    "本实施办法", [], none⟩
theorem rule_10943c2a2fd2_2 (e : Evidence) :
    review check_10943c2a2fd2_2 e = .unmet ↔ gap check_10943c2a2fd2_2 e :=
  gap_iff check_10943c2a2fd2_2 e
example : tests check_10943c2a2fd2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第四条（节选）　市人大常委会开展执法检查，应当遵循依法实施、集体行权、科学合理、客观公正、注重实效的原则。
原则适用核对
-/
def check_f1fee392650e_4 : Rule := ⟨"市人大常委会开展执法检查，", none, .principle, "依法实施、集体行权、科学合理、客观公正、注重实效的原则",
    "依法实施", ["集体行权", "科学合理", "客观公正", "注重实效"], none⟩
theorem rule_f1fee392650e_4 (e : Evidence) :
    review check_f1fee392650e_4 e = .unmet ↔ gap check_f1fee392650e_4 e :=
  gap_iff check_f1fee392650e_4 e
example : tests check_f1fee392650e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第四条（节选）　公厕管理应当遵循科学规划、建管并重、方便公众、功能完善、卫生适用、绿色环保的原则。
原则适用核对
-/
def check_a88d2e34a41d_4 : Rule := ⟨"公厕管理", none, .principle, "科学规划、建管并重、方便公众、功能完善、卫生适用、绿色环保的原则",
    "科学规划、建管并重、方便公众、功能完善、卫生适用、绿色环保的原则", [], none⟩
theorem rule_a88d2e34a41d_4 (e : Evidence) :
    review check_a88d2e34a41d_4 e = .unmet ↔ gap check_a88d2e34a41d_4 e :=
  gap_iff check_a88d2e34a41d_4 e
example : tests check_a88d2e34a41d_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第四条（节选）　古树名木保护和管理应当坚持政府主导、社会参与、属地管理、原地保护、科学管护的原则。
原则适用核对
-/
def check_986f4c53a5f9_4 : Rule := ⟨"古树名木保护和管理", none, .principle, "政府主导、社会参与、属地管理、原地保护、科学管护的原则",
    "政府主导、社会参与、属地管理、原地保护、科学管护的原则", [], none⟩
theorem rule_986f4c53a5f9_4 (e : Evidence) :
    review check_986f4c53a5f9_4 e = .unmet ↔ gap check_986f4c53a5f9_4 e :=
  gap_iff check_986f4c53a5f9_4 e
example : tests check_986f4c53a5f9_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第二条（节选）　本市行政区域内城乡规划的制定、实施、修改、监督检查以及在城乡规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_e8fa2328d344_2 : Rule := ⟨"本市行政区域内城乡规划的制定、实施、修改、监督检查以及在城乡规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e8fa2328d344_2 (e : Evidence) :
    review check_e8fa2328d344_2 e = .unmet ↔ gap check_e8fa2328d344_2 e :=
  gap_iff check_e8fa2328d344_2 e
example : tests check_e8fa2328d344_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第三十一条（节选）　机动车、船舶通过桥涵设施应当遵守限重、限高、限宽规定。
遵守执行核对
-/
def check_9d62371b0773_31 : Rule := ⟨"机动车、船舶通过桥涵设施", none, .observe, "限重、限高、限宽规定",
    "限重、限高、限宽规定", [], none⟩
theorem rule_9d62371b0773_31 (e : Evidence) :
    review check_9d62371b0773_31 e = .unmet ↔ gap check_9d62371b0773_31 e :=
  gap_iff check_9d62371b0773_31 e
example : tests check_9d62371b0773_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第四条（节选）　房屋使用安全管理应当遵循预防为主、防治结合、确保安全、节约资源的原则。
原则适用核对
-/
def check_fdf4e9e1e583_4 : Rule := ⟨"房屋使用安全管理", none, .principle, "预防为主、防治结合、确保安全、节约资源的原则",
    "预防为主、防治结合、确保安全、节约资源的原则", [], none⟩
theorem rule_fdf4e9e1e583_4 (e : Evidence) :
    review check_fdf4e9e1e583_4 e = .unmet ↔ gap check_fdf4e9e1e583_4 e :=
  gap_iff check_fdf4e9e1e583_4 e
example : tests check_fdf4e9e1e583_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第二条（节选）　在本市行政区域内开展法制宣传教育活动，应当遵守本条例。
遵守执行核对
-/
def check_f7b7ac4345d5_2 : Rule := ⟨"在本市行政区域内开展法制宣传教育活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f7b7ac4345d5_2 (e : Evidence) :
    review check_f7b7ac4345d5_2 e = .unmet ↔ gap check_f7b7ac4345d5_2 e :=
  gap_iff check_f7b7ac4345d5_2 e
example : tests check_f7b7ac4345d5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第三条（节选）　在本市行政区域内从事烟草专卖品生产、运输、存储、销售以及专卖监督管理等活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_ccabcc784b16_3 : Rule := ⟨"在本市行政区域内从事烟草专卖品生产、运输、存储、销售以及专卖监督管理等活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ccabcc784b16_3 (e : Evidence) :
    review check_ccabcc784b16_3 e = .unmet ↔ gap check_ccabcc784b16_3 e :=
  gap_iff check_ccabcc784b16_3 e
example : tests check_ccabcc784b16_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第四条（节选）　本市物业管理相关主体应当遵循公开公平、诚实信用、权责对等、质价相符的原则。
原则适用核对
-/
def check_82d30cd49249_4 : Rule := ⟨"本市物业管理相关主体", none, .principle, "公开公平、诚实信用、权责对等、质价相符的原则",
    "公开公平、诚实信用、权责对等、质价相符的原则", [], none⟩
theorem rule_82d30cd49249_4 (e : Evidence) :
    review check_82d30cd49249_4 e = .unmet ↔ gap check_82d30cd49249_4 e :=
  gap_iff check_82d30cd49249_4 e
example : tests check_82d30cd49249_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第十五条（节选）　新建物业应当按照规定标准配置业主委员会用房和物业服务用房。
依规办理核对
-/
def check_82d30cd49249_15 : Rule := ⟨"新建物业", none, .applyRule, "规定标准",
    "规定标准", [], some "配置业主委员会用房和物业服务用房"⟩
theorem rule_82d30cd49249_15 (e : Evidence) :
    review check_82d30cd49249_15 e = .unmet ↔ gap check_82d30cd49249_15 e :=
  gap_iff check_82d30cd49249_15 e
example : tests check_82d30cd49249_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第四条（节选）　社区教育应当坚持政府主导与社会参与相结合、公益服务与市场机制相结合、全民学习与社区建设相结合的原则。
原则适用核对
-/
def check_946588ca726c_4 : Rule := ⟨"社区教育", none, .principle, "政府主导与社会参与相结合、公益服务与市场机制相结合、全民学习与社区建设相结合的原则",
    "政府主导与社会参与相结合、公益服务与市场机制相结合、全民学习与社区建设相结合的原则", [], none⟩
theorem rule_946588ca726c_4 (e : Evidence) :
    review check_946588ca726c_4 e = .unmet ↔ gap check_946588ca726c_4 e :=
  gap_iff check_946588ca726c_4 e
example : tests check_946588ca726c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第四条（节选）　绿色建筑发展应当遵循统筹规划、政府引导、分类指导、市场推动、公众参与、因地制宜、绿色低碳、立足当前、着眼长远的原则。
原则适用核对
-/
def check_f0914e60044f_4 : Rule := ⟨"绿色建筑发展", none, .principle, "统筹规划、政府引导、分类指导、市场推动、公众参与、因地制宜、绿色低碳、立足当前、着眼长远的原则",
    "统筹规划、政府引导、分类指导、市场推动、公众参与、因地制宜、绿色低碳、立足当前、着眼长远的原则", [], none⟩
theorem rule_f0914e60044f_4 (e : Evidence) :
    review check_f0914e60044f_4 e = .unmet ↔ gap check_f0914e60044f_4 e :=
  gap_iff check_f0914e60044f_4 e
example : tests check_f0914e60044f_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第三十六条（节选）　绿色建筑停车场或者停车库应当按照国家、四川省有关规定配建电动汽车充电设施。
依规办理核对
-/
def check_f0914e60044f_36 : Rule := ⟨"绿色建筑停车场或者停车库", none, .applyRule, "国家、四川省有关规定",
    "国家、四川省有关规定", [], some "配建电动汽车充电设施"⟩
theorem rule_f0914e60044f_36 (e : Evidence) :
    review check_f0914e60044f_36 e = .unmet ↔ gap check_f0914e60044f_36 e :=
  gap_iff check_f0914e60044f_36 e
example : tests check_f0914e60044f_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第三条（节选）　职业教育应当坚持服务经济社会、满足社会需求、规范办学行为、立足学生的发展原则。
原则适用核对
-/
def check_76cf1a8fa0d1_3 : Rule := ⟨"职业教育", none, .principle, "服务经济社会、满足社会需求、规范办学行为、立足学生的发展原则",
    "服务经济社会、满足社会需求、规范办学行为、立足学生的发展原则", [], none⟩
theorem rule_76cf1a8fa0d1_3 (e : Evidence) :
    review check_76cf1a8fa0d1_3 e = .unmet ↔ gap check_76cf1a8fa0d1_3 e :=
  gap_iff check_76cf1a8fa0d1_3 e
example : tests check_76cf1a8fa0d1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第四条（节选）　市和区（市）县城乡规划、国土资源、建设、环境保护、水行政、林业、园林、农业、文化、旅游、交通等主管部门应当按照职责分工负责灌区保护的相关工作。
依规办理核对
-/
def check_54ccddac04ca_4 : Rule := ⟨"市和区（市）县城乡规划、国土资源、建设、环境保护、水行政、林业、园林、农业、文化、旅游、交通等主管部门", none, .applyRule, "职责分工",
    "职责分工", [], some "负责灌区保护的相关工作"⟩
theorem rule_54ccddac04ca_4 (e : Evidence) :
    review check_54ccddac04ca_4 e = .unmet ↔ gap check_54ccddac04ca_4 e :=
  gap_iff check_54ccddac04ca_4 e
example : tests check_54ccddac04ca_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
