import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第六十条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_72594047bd5b_60 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_72594047bd5b_60 (e : Evidence) :
    review check_72594047bd5b_60 e = expected check_72594047bd5b_60 ↔ applies check_72594047bd5b_60 e :=
  conclusion_iff check_72594047bd5b_60 e
example : tests check_72594047bd5b_60 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第二条（节选）　本条例适用于本市行政区域内城市建成区以及城市建成区以外其他实行城市化管理的区域。
直接适用与事项核对
-/
def check_76429ab315e3_2 : Rule :=
  ⟨some "本市行政区域内", "城市建成区以及城市建成区以外其他实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_76429ab315e3_2 (e : Evidence) :
    review check_76429ab315e3_2 e = expected check_76429ab315e3_2 ↔ applies check_76429ab315e3_2 e :=
  conclusion_iff check_76429ab315e3_2 e
example : tests check_76429ab315e3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第二十七条（节选）　利用城市轨道交通车站、出入口、通道等公共空间向不特定公众发布广告的，适用本条例。
直接适用与事项核对
-/
def check_76429ab315e3_27 : Rule :=
  ⟨none, "利用城市轨道交通车站、出入口、通道等公共空间向不特定公众发布广告的", .direct, "本条例", false⟩
theorem rule_76429ab315e3_27 (e : Evidence) :
    review check_76429ab315e3_27 e = expected check_76429ab315e3_27 ↔ applies check_76429ab315e3_27 e :=
  conclusion_iff check_76429ab315e3_27 e
example : tests check_76429ab315e3_27 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第二条（节选）　本条例适用于绵阳市行政区域内的河流、湖泊、湿地、水库、塘堰、渠道等地表水体、地下水体的污染防治。
直接适用与事项核对
-/
def check_958467b713fd_2 : Rule :=
  ⟨none, "绵阳市行政区域内的河流、湖泊、湿地、水库、塘堰、渠道等地表水体、地下水体的污染防治", .direct, "本条例", false⟩
theorem rule_958467b713fd_2 (e : Evidence) :
    review check_958467b713fd_2 e = expected check_958467b713fd_2 ↔ applies check_958467b713fd_2 e :=
  conclusion_iff check_958467b713fd_2 e
example : tests check_958467b713fd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第二条（节选）　绵阳市行政区域内的物业管理活动及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_f64256987074_2 : Rule :=
  ⟨none, "绵阳市行政区域内的物业管理活动及其监督管理", .direct, "本条例", false⟩
theorem rule_f64256987074_2 (e : Evidence) :
    review check_f64256987074_2 e = expected check_f64256987074_2 ↔ applies check_f64256987074_2 e :=
  conclusion_iff check_f64256987074_2 e
example : tests check_f64256987074_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
