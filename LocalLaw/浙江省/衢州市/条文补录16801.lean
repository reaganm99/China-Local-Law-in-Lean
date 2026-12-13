import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第二条（节选）　本市行政区域内的养犬行为以及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_19c6fb9332c4_2 : Rule :=
  ⟨some "本市行政区域内", "的养犬行为以及相关管理活动", .direct, "本条例", false⟩
theorem rule_19c6fb9332c4_2 (e : Evidence) :
    review check_19c6fb9332c4_2 e = expected check_19c6fb9332c4_2 ↔ applies check_19c6fb9332c4_2 e :=
  conclusion_iff check_19c6fb9332c4_2 e
example : tests check_19c6fb9332c4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改和废止地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d830d133f043_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改和废止地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_d830d133f043_2 (e : Evidence) :
    review check_d830d133f043_2 e = expected check_d830d133f043_2 ↔ applies check_d830d133f043_2 e :=
  conclusion_iff check_d830d133f043_2 e
example : tests check_d830d133f043_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第二条（节选）　本市行政区域内工业固体废物的产生、收集、贮存、运输、利用、处置及相关管理活动适用本规定。
独立分句的直接适用与事项核对
-/
def check_411f5f8d79e5_2 : Rule :=
  ⟨some "本市行政区域内", "工业固体废物的产生、收集、贮存、运输、利用、处置及相关管理活动", .direct, "本规定", false⟩
theorem rule_411f5f8d79e5_2 (e : Evidence) :
    review check_411f5f8d79e5_2 e = expected check_411f5f8d79e5_2 ↔ applies check_411f5f8d79e5_2 e :=
  conclusion_iff check_411f5f8d79e5_2 e
example : tests check_411f5f8d79e5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文节选
第二条（节选）　本市行政区域内烟花爆竹的经营、燃放等相关活动适用本规定。
独立分句的直接适用与事项核对
-/
def check_b17fc38c2c0d_2 : Rule :=
  ⟨some "本市行政区域内", "烟花爆竹的经营、燃放等相关活动", .direct, "本规定", false⟩
theorem rule_b17fc38c2c0d_2 (e : Evidence) :
    review check_b17fc38c2c0d_2 e = expected check_b17fc38c2c0d_2 ↔ applies check_b17fc38c2c0d_2 e :=
  conclusion_iff check_b17fc38c2c0d_2 e
example : tests check_b17fc38c2c0d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
