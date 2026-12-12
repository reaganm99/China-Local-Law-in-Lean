import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第四条（节选）　开发区的发展应当遵循市场经济规律、符合国际经济贸易规则和惯例要求。
原则适用核对
-/
def check_da0d7566ae59_4 : Rule := ⟨"开发区的发展", none, .principle, "市场经济规律、符合国际经济贸易规则和惯例要求",
    "市场经济规律、符合国际经济贸易规则和惯例要求", [], none⟩
theorem rule_da0d7566ae59_4 (e : Evidence) :
    review check_da0d7566ae59_4 e = .unmet ↔ gap check_da0d7566ae59_4 e :=
  gap_iff check_da0d7566ae59_4 e
example : tests check_da0d7566ae59_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第二十七条（节选）　现有的中小学校、幼儿园合并、分立、搬迁后的生均校园用地面积应当符合本条例第十一条、第十二条规定的标准。
符合要求核对
-/
def check_b0480dd66ff8_27 : Rule := ⟨"现有的中小学校、幼儿园合并、分立、搬迁后的生均校园用地面积", none, .matchRule, "本条例第十一条、第十二条规定的标准",
    "本条例第十一条、第十二条规定的标准", [], none⟩
theorem rule_b0480dd66ff8_27 (e : Evidence) :
    review check_b0480dd66ff8_27 e = .unmet ↔ gap check_b0480dd66ff8_27 e :=
  gap_iff check_b0480dd66ff8_27 e
example : tests check_b0480dd66ff8_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第九条（节选）　城市道路两侧、河道两侧、湖泊周边，有条件的应当结合周边环境规划建设公园。
结合因素核对
-/
def check_53f630ee850d_9 : Rule := ⟨"城市道路两侧、河道两侧、湖泊周边，有条件的", none, .consider, "周边环境规划",
    "周边环境规划", [], some "建设公园"⟩
theorem rule_53f630ee850d_9 (e : Evidence) :
    review check_53f630ee850d_9 e = .unmet ↔ gap check_53f630ee850d_9 e :=
  gap_iff check_53f630ee850d_9 e
example : tests check_53f630ee850d_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第二十八条（节选）　公园各类标识的文字、图形应当符合有关规范。
符合要求核对
-/
def check_53f630ee850d_28 : Rule := ⟨"公园各类标识的文字、图形", none, .matchRule, "有关规范",
    "有关规范", [], none⟩
theorem rule_53f630ee850d_28 (e : Evidence) :
    review check_53f630ee850d_28 e = .unmet ↔ gap check_53f630ee850d_28 e :=
  gap_iff check_53f630ee850d_28 e
example : tests check_53f630ee850d_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第十条（节选）　新建、改建或者扩建农贸市场应当符合农贸市场建设规范的要求。
符合要求核对
-/
def check_2a2244430007_10 : Rule := ⟨"新建、改建或者扩建农贸市场", none, .matchRule, "农贸市场建设规范的要求",
    "农贸市场建设规范的要求", [], none⟩
theorem rule_2a2244430007_10 (e : Evidence) :
    review check_2a2244430007_10 e = .unmet ↔ gap check_2a2244430007_10 e :=
  gap_iff check_2a2244430007_10 e
example : tests check_2a2244430007_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第五条（节选）　从事可能产生扬尘污染活动的企业事业单位和其他生产经营者以及裸露土地的所有人、管理人或者使用人，应当按照扬尘污染防治有关法律、法规和本条例规定的要求，采取措施防止产生扬尘污染。
依规办理核对
-/
def check_24ad716a342c_5 : Rule := ⟨"从事可能产生扬尘污染活动的企业事业单位和其他生产经营者以及裸露土地的所有人、管理人或者使用人，", none, .applyRule, "扬尘污染防治有关法律、法规和本条例规定的要求",
    "扬尘污染防治有关法律、法规和本条例规定的要求", [], some "采取措施防止产生扬尘污染"⟩
theorem rule_24ad716a342c_5 (e : Evidence) :
    review check_24ad716a342c_5 e = .unmet ↔ gap check_24ad716a342c_5 e :=
  gap_iff check_24ad716a342c_5 e
example : tests check_24ad716a342c_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第十条（节选）　清真食品的原料应当符合清真要求。
符合要求核对
-/
def check_5663b490f8fb_10 : Rule := ⟨"清真食品的原料", none, .matchRule, "清真要求",
    "清真要求", [], none⟩
theorem rule_5663b490f8fb_10 (e : Evidence) :
    review check_5663b490f8fb_10 e = .unmet ↔ gap check_5663b490f8fb_10 e :=
  gap_iff check_5663b490f8fb_10 e
example : tests check_5663b490f8fb_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第三条（节选）　生活垃圾分类应当遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则。
原则适用核对
-/
def check_6a263c1c4962_3 : Rule := ⟨"生活垃圾分类", none, .principle, "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则",
    "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则", [], none⟩
theorem rule_6a263c1c4962_3 (e : Evidence) :
    review check_6a263c1c4962_3 e = .unmet ↔ gap check_6a263c1c4962_3 e :=
  gap_iff check_6a263c1c4962_3 e
example : tests check_6a263c1c4962_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第二条（节选）　本市行政区域内车辆驾驶人、行人、乘车人，以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_c0ea741b3101_2 : Rule := ⟨"本市行政区域内车辆驾驶人、行人、乘车人，以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c0ea741b3101_2 (e : Evidence) :
    review check_c0ea741b3101_2 e = .unmet ↔ gap check_c0ea741b3101_2 e :=
  gap_iff check_c0ea741b3101_2 e
example : tests check_c0ea741b3101_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第三条（节选）　流域水污染防治应当坚持保护优先、预防为主、防治结合、综合治理的原则。
原则适用核对
-/
def check_04302eb74247_3 : Rule := ⟨"流域水污染防治", none, .principle, "保护优先、预防为主、防治结合、综合治理的原则",
    "保护优先、预防为主、防治结合、综合治理的原则", [], none⟩
theorem rule_04302eb74247_3 (e : Evidence) :
    review check_04302eb74247_3 e = .unmet ↔ gap check_04302eb74247_3 e :=
  gap_iff check_04302eb74247_3 e
example : tests check_04302eb74247_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第十五条（节选）　在经济技术开发区内进行项目开发建设，应当按照规定的期限投入资金、动工建设并按期竣工。
依规办理核对
-/
def check_be165f0c0486_15 : Rule := ⟨"在经济技术开发区内进行项目开发建设，", none, .applyRule, "规定的期限",
    "规定的期限", [], some "投入资金、动工建设并按期竣工"⟩
theorem rule_be165f0c0486_15 (e : Evidence) :
    review check_be165f0c0486_15 e = .unmet ↔ gap check_be165f0c0486_15 e :=
  gap_iff check_be165f0c0486_15 e
example : tests check_be165f0c0486_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
