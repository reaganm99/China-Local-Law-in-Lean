import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第三十九条（节选）　本市行政区域内镇规划区停车场的规划、建设、使用和管理活动，可以参照本条例执行。
可选参照与事项核对
-/
def check_9fa9361329b2_39 : Rule :=
  ⟨some "本市行政区域内", "镇规划区停车场的规划、建设、使用和管理活动", .optional, "本条例执行", false⟩
theorem rule_9fa9361329b2_39 (e : Evidence) :
    review check_9fa9361329b2_39 e = expected check_9fa9361329b2_39 ↔ applies check_9fa9361329b2_39 e :=
  conclusion_iff check_9fa9361329b2_39 e
example : tests check_9fa9361329b2_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第五十八条（节选）　未实行城市化管理的区域可参照本条例执行。
可选参照与事项核对
-/
def check_1afae8ff2aa6_58 : Rule :=
  ⟨none, "未实行城市化管理的区域", .optional, "本条例执行", false⟩
theorem rule_1afae8ff2aa6_58 (e : Evidence) :
    review check_1afae8ff2aa6_58 e = expected check_1afae8ff2aa6_58 ↔ applies check_1afae8ff2aa6_58 e :=
  conclusion_iff check_1afae8ff2aa6_58 e
example : tests check_1afae8ff2aa6_58 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第二十八条（节选）　电动普通摩托车、电动轻便摩托车的回收、充电及消防安全管理参照本条例执行。
参照执行与事项核对
-/
def check_1663955cf742_28 : Rule :=
  ⟨none, "电动普通摩托车、电动轻便摩托车的回收、充电及消防安全管理", .byReference, "本条例执行", false⟩
theorem rule_1663955cf742_28 (e : Evidence) :
    review check_1663955cf742_28 e = expected check_1663955cf742_28 ↔ applies check_1663955cf742_28 e :=
  conclusion_iff check_1663955cf742_28 e
example : tests check_1663955cf742_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
