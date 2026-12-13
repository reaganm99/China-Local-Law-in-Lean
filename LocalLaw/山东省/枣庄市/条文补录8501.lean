import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第六十二条（节选）　地方性法规的修改和废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_1a1ff0c24bb8_62 : Rule :=
  ⟨none, "地方性法规的修改和废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_1a1ff0c24bb8_62 (e : Evidence) :
    review check_1a1ff0c24bb8_62 e = expected check_1a1ff0c24bb8_62 ↔ applies check_1a1ff0c24bb8_62 e :=
  conclusion_iff check_1a1ff0c24bb8_62 e
example : tests check_1a1ff0c24bb8_62 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_1a1ff0c24bb8_69 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_1a1ff0c24bb8_69 (e : Evidence) :
    review check_1a1ff0c24bb8_69 e = expected check_1a1ff0c24bb8_69 ↔ applies check_1a1ff0c24bb8_69 e :=
  conclusion_iff check_1a1ff0c24bb8_69 e
example : tests check_1a1ff0c24bb8_69 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第二条（节选）　本条例适用于本市城市、镇建成区内城市绿化的规划、建设、保护和管理等活动。
直接适用与事项核对
-/
def check_51c709f4ad2e_2 : Rule :=
  ⟨none, "本市城市、镇建成区内城市绿化的规划、建设、保护和管理等活动", .direct, "本条例", false⟩
theorem rule_51c709f4ad2e_2 (e : Evidence) :
    review check_51c709f4ad2e_2 e = expected check_51c709f4ad2e_2 ↔ applies check_51c709f4ad2e_2 e :=
  conclusion_iff check_51c709f4ad2e_2 e
example : tests check_51c709f4ad2e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第二条（节选）　本市行政区域内燃气的规划与建设、经营与服务、使用、设施保护、安全管理与应急处置等相关活动，适用本条例。
直接适用与事项核对
-/
def check_82a418a2be96_2 : Rule :=
  ⟨some "本市行政区域内", "燃气的规划与建设、经营与服务、使用、设施保护、安全管理与应急处置等相关活动", .direct, "本条例", false⟩
theorem rule_82a418a2be96_2 (e : Evidence) :
    review check_82a418a2be96_2 e = expected check_82a418a2be96_2 ↔ applies check_82a418a2be96_2 e :=
  conclusion_iff check_82a418a2be96_2 e
example : tests check_82a418a2be96_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第二条（节选）　本市环城绿道的规划、建设、管理、维护和开发利用适用本条例。
直接适用与事项核对
-/
def check_dfeeb3f234f6_2 : Rule :=
  ⟨none, "本市环城绿道的规划、建设、管理、维护和开发利用", .direct, "本条例", false⟩
theorem rule_dfeeb3f234f6_2 (e : Evidence) :
    review check_dfeeb3f234f6_2 e = expected check_dfeeb3f234f6_2 ↔ applies check_dfeeb3f234f6_2 e :=
  conclusion_iff check_dfeeb3f234f6_2 e
example : tests check_dfeeb3f234f6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
