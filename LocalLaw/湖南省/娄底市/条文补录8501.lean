import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第四十七条（节选）　地方性法规的修改、废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_c7b1e84ae1de_47 : Rule :=
  ⟨none, "地方性法规的修改、废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_c7b1e84ae1de_47 (e : Evidence) :
    review check_c7b1e84ae1de_47 e = expected check_c7b1e84ae1de_47 ↔ applies check_c7b1e84ae1de_47 e :=
  conclusion_iff check_c7b1e84ae1de_47 e
example : tests check_c7b1e84ae1de_47 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第二条（节选）　本条例适用于仙女寨区域的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_4f09f67f024d_2 : Rule :=
  ⟨none, "仙女寨区域的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_4f09f67f024d_2 (e : Evidence) :
    review check_4f09f67f024d_2 e = expected check_4f09f67f024d_2 ↔ applies check_4f09f67f024d_2 e :=
  conclusion_iff check_4f09f67f024d_2 e
example : tests check_4f09f67f024d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文节选
第二条（节选）　本条例适用于本市行政区域内城市、县城建成区以外的农村人居环境治理活动。
直接适用与事项核对
-/
def check_27f368b6d440_2 : Rule :=
  ⟨some "本市行政区域内", "城市、县城建成区以外的农村人居环境治理活动", .direct, "本条例", false⟩
theorem rule_27f368b6d440_2 (e : Evidence) :
    review check_27f368b6d440_2 e = expected check_27f368b6d440_2 ↔ applies check_27f368b6d440_2 e :=
  conclusion_iff check_27f368b6d440_2 e
example : tests check_27f368b6d440_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文节选
第十五条（节选）　在农村区域内的国有林场的人居环境治理活动，参照本条例执行。
参照执行与事项核对
-/
def check_27f368b6d440_15 : Rule :=
  ⟨none, "在农村区域内的国有林场的人居环境治理活动", .byReference, "本条例执行", false⟩
theorem rule_27f368b6d440_15 (e : Evidence) :
    review check_27f368b6d440_15 e = expected check_27f368b6d440_15 ↔ applies check_27f368b6d440_15 e :=
  conclusion_iff check_27f368b6d440_15 e
example : tests check_27f368b6d440_15 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第二条（节选）　本条例适用于本市行政区域内城镇规划区以外集体土地上农村村民新建、改建、扩建住房及其监督管理服务活动。
直接适用与事项核对
-/
def check_a48e59a5e5f7_2 : Rule :=
  ⟨some "本市行政区域内", "城镇规划区以外集体土地上农村村民新建、改建、扩建住房及其监督管理服务活动", .direct, "本条例", false⟩
theorem rule_a48e59a5e5f7_2 (e : Evidence) :
    review check_a48e59a5e5f7_2 e = expected check_a48e59a5e5f7_2 ↔ applies check_a48e59a5e5f7_2 e :=
  conclusion_iff check_a48e59a5e5f7_2 e
example : tests check_a48e59a5e5f7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第二条（节选）　本条例适用于森林公园的规划、建设、保护、利用和管理。
直接适用与事项核对
-/
def check_61a10b6a14ea_2 : Rule :=
  ⟨none, "森林公园的规划、建设、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_61a10b6a14ea_2 (e : Evidence) :
    review check_61a10b6a14ea_2 e = expected check_61a10b6a14ea_2 ↔ applies check_61a10b6a14ea_2 e :=
  conclusion_iff check_61a10b6a14ea_2 e
example : tests check_61a10b6a14ea_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第二条（节选）　本条例适用于湄江风景名胜区的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_b65071f4cc50_2 : Rule :=
  ⟨none, "湄江风景名胜区的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_b65071f4cc50_2 (e : Evidence) :
    review check_b65071f4cc50_2 e = expected check_b65071f4cc50_2 ↔ applies check_b65071f4cc50_2 e :=
  conclusion_iff check_b65071f4cc50_2 e
example : tests check_b65071f4cc50_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
