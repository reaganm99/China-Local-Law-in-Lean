import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第二十一条（节选）　县（市）、区人民代表大会常务委员会讨论、决定本行政区域内的重大事项，可以参照本规定执行。
可选参照与事项核对
-/
def check_b0c5f2f61d67_21 : Rule :=
  ⟨none, "县（市）、区人民代表大会常务委员会讨论、决定本行政区域内的重大事项", .optional, "本规定执行", false⟩
theorem rule_b0c5f2f61d67_21 (e : Evidence) :
    review check_b0c5f2f61d67_21 e = expected check_b0c5f2f61d67_21 ↔ applies check_b0c5f2f61d67_21 e :=
  conclusion_iff check_b0c5f2f61d67_21 e
example : tests check_b0c5f2f61d67_21 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第二条（节选）　在本市市区范围内，因敷设、维修地下管线或者进行其他建设工程，需要挖掘城市道路的，适用本条例。
直接适用与事项核对
-/
def check_b94fc1686d07_2 : Rule :=
  ⟨some "在本市市区范围内", "，因敷设、维修地下管线或者进行其他建设工程，需要挖掘城市道路的", .direct, "本条例", false⟩
theorem rule_b94fc1686d07_2 (e : Evidence) :
    review check_b94fc1686d07_2 e = expected check_b94fc1686d07_2 ↔ applies check_b94fc1686d07_2 e :=
  conclusion_iff check_b94fc1686d07_2 e
example : tests check_b94fc1686d07_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第三十二条（节选）　海城市、台安县、岫岩满族自治县城市道路挖掘管理参照本条例执行。
参照执行与事项核对
-/
def check_b94fc1686d07_32 : Rule :=
  ⟨none, "海城市、台安县、岫岩满族自治县城市道路挖掘管理", .byReference, "本条例执行", false⟩
theorem rule_b94fc1686d07_32 (e : Evidence) :
    review check_b94fc1686d07_32 e = expected check_b94fc1686d07_32 ↔ applies check_b94fc1686d07_32 e :=
  conclusion_iff check_b94fc1686d07_32 e
example : tests check_b94fc1686d07_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第六十条（节选）　农村的燃气管理参照本条例的规定执行。
参照执行与事项核对
-/
def check_8474f0cee302_60 : Rule :=
  ⟨none, "农村的燃气管理", .byReference, "本条例的规定执行", false⟩
theorem rule_8474f0cee302_60 (e : Evidence) :
    review check_8474f0cee302_60 e = expected check_8474f0cee302_60 ↔ applies check_8474f0cee302_60 e :=
  conclusion_iff check_8474f0cee302_60 e
example : tests check_8474f0cee302_60 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第二条（节选）　凡在本市行政区域内从事技术交易以及相关促进活动适用本条例。
直接适用与事项核对
-/
def check_2b88db53c693_2 : Rule :=
  ⟨some "凡在本市行政区域内", "从事技术交易以及相关促进活动", .direct, "本条例", false⟩
theorem rule_2b88db53c693_2 (e : Evidence) :
    review check_2b88db53c693_2 e = expected check_2b88db53c693_2 ↔ applies check_2b88db53c693_2 e :=
  conclusion_iff check_2b88db53c693_2 e
example : tests check_2b88db53c693_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第二条（节选）　本市生活垃圾分类投放、分类收集、分类运输、分类处理和源头减量及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_6b4fdfd03549_2 : Rule :=
  ⟨none, "本市生活垃圾分类投放、分类收集、分类运输、分类处理和源头减量及相关管理活动", .direct, "本条例", false⟩
theorem rule_6b4fdfd03549_2 (e : Evidence) :
    review check_6b4fdfd03549_2 e = expected check_6b4fdfd03549_2 ↔ applies check_6b4fdfd03549_2 e :=
  conclusion_iff check_6b4fdfd03549_2 e
example : tests check_6b4fdfd03549_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《鞍山市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbe2593cd6
原文节选
第二条（节选）　本行政区域内的机关、团体、企事业单位以及其他组织和公民，适用本条例。
直接适用与事项核对
-/
def check_83dc7b79cd7f_2 : Rule :=
  ⟨none, "本行政区域内的机关、团体、企事业单位以及其他组织和公民", .direct, "本条例", false⟩
theorem rule_83dc7b79cd7f_2 (e : Evidence) :
    review check_83dc7b79cd7f_2 e = expected check_83dc7b79cd7f_2 ↔ applies check_83dc7b79cd7f_2 e :=
  conclusion_iff check_83dc7b79cd7f_2 e
example : tests check_83dc7b79cd7f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
