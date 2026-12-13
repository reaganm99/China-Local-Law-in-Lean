import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第二条（节选）　本市行政区域内宁津县、庆云县等其他县（市、区）的金丝小枣保护与发展工作，参照本条例执行。
参照执行与事项核对
-/
def check_44f21b9e8bee_2 : Rule :=
  ⟨some "本市行政区域内", "宁津县、庆云县等其他县（市、区）的金丝小枣保护与发展工作", .byReference, "本条例执行", false⟩
theorem rule_44f21b9e8bee_2 (e : Evidence) :
    review check_44f21b9e8bee_2 e = expected check_44f21b9e8bee_2 ↔ applies check_44f21b9e8bee_2 e :=
  conclusion_iff check_44f21b9e8bee_2 e
example : tests check_44f21b9e8bee_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第五十九条（节选）　地方性法规的修改和废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_36473c9b213a_59 : Rule :=
  ⟨none, "地方性法规的修改和废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_36473c9b213a_59 (e : Evidence) :
    review check_36473c9b213a_59 e = expected check_36473c9b213a_59 ↔ applies check_36473c9b213a_59 e :=
  conclusion_iff check_36473c9b213a_59 e
example : tests check_36473c9b213a_59 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会做出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_36473c9b213a_61 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会做出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_36473c9b213a_61 (e : Evidence) :
    review check_36473c9b213a_61 e = expected check_36473c9b213a_61 ↔ applies check_36473c9b213a_61 e :=
  conclusion_iff check_36473c9b213a_61 e
example : tests check_36473c9b213a_61 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第二条（节选）　本条例适用于德州市行政区域内扒鸡的传统制作技艺和文化传承、知识产权保护、生产经营、产业发展及其相关监督管理等活动。
直接适用与事项核对
-/
def check_5203a01d21d4_2 : Rule :=
  ⟨none, "德州市行政区域内扒鸡的传统制作技艺和文化传承、知识产权保护、生产经营、产业发展及其相关监督管理等活动", .direct, "本条例", false⟩
theorem rule_5203a01d21d4_2 (e : Evidence) :
    review check_5203a01d21d4_2 e = expected check_5203a01d21d4_2 ↔ applies check_5203a01d21d4_2 e :=
  conclusion_iff check_5203a01d21d4_2 e
example : tests check_5203a01d21d4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第二条（节选）　本市行政区域内燃气规划、工程建设、供应保障、经营服务、使用安全以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_02cc5790fb53_2 : Rule :=
  ⟨some "本市行政区域内", "燃气规划、工程建设、供应保障、经营服务、使用安全以及相关管理活动", .direct, "本条例", false⟩
theorem rule_02cc5790fb53_2 (e : Evidence) :
    review check_02cc5790fb53_2 e = expected check_02cc5790fb53_2 ↔ applies check_02cc5790fb53_2 e :=
  conclusion_iff check_02cc5790fb53_2 e
example : tests check_02cc5790fb53_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
