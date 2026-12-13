import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第二条（节选）　周原遗址保护区划内的文物保护、考古发掘、展示利用、旅游开发、生产生活及其监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_9abb529e6cd5_2 : Rule :=
  ⟨none, "周原遗址保护区划内的文物保护、考古发掘、展示利用、旅游开发、生产生活及其监督管理活动", .direct, "本条例", false⟩
theorem rule_9abb529e6cd5_2 (e : Evidence) :
    review check_9abb529e6cd5_2 e = expected check_9abb529e6cd5_2 ↔ applies check_9abb529e6cd5_2 e :=
  conclusion_iff check_9abb529e6cd5_2 e
example : tests check_9abb529e6cd5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会作出的法规性决定，适用本条例有关规定。
直接适用与事项核对
-/
def check_b74a5cc24ea3_44 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的法规性决定", .direct, "本条例有关规定", true⟩
theorem rule_b74a5cc24ea3_44 (e : Evidence) :
    review check_b74a5cc24ea3_44 e = expected check_b74a5cc24ea3_44 ↔ applies check_b74a5cc24ea3_44 e :=
  conclusion_iff check_b74a5cc24ea3_44 e
example : tests check_b74a5cc24ea3_44 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第三条（节选）　本市市区范围内餐厨废弃物的产生、收集、运输、处置及相关的管理活动，适用本条例。
直接适用与事项核对
-/
def check_61bfda2ad365_3 : Rule :=
  ⟨some "本市市区范围内", "餐厨废弃物的产生、收集、运输、处置及相关的管理活动", .direct, "本条例", false⟩
theorem rule_61bfda2ad365_3 (e : Evidence) :
    review check_61bfda2ad365_3 e = expected check_61bfda2ad365_3 ↔ applies check_61bfda2ad365_3 e :=
  conclusion_iff check_61bfda2ad365_3 e
example : tests check_61bfda2ad365_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第三十二条（节选）　本市市辖县餐厨废弃物的无害化处理和资源化利用，可参照本条例执行。
可选参照与事项核对
-/
def check_61bfda2ad365_32 : Rule :=
  ⟨none, "本市市辖县餐厨废弃物的无害化处理和资源化利用", .optional, "本条例执行", false⟩
theorem rule_61bfda2ad365_32 (e : Evidence) :
    review check_61bfda2ad365_32 e = expected check_61bfda2ad365_32 ↔ applies check_61bfda2ad365_32 e :=
  conclusion_iff check_61bfda2ad365_32 e
example : tests check_61bfda2ad365_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
