import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第二条（节选）　本条例适用于三门峡市行政区内实行城市化管理的区域。
直接适用与事项核对
-/
def check_82213b7c4ea9_2 : Rule :=
  ⟨none, "三门峡市行政区内实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_82213b7c4ea9_2 (e : Evidence) :
    review check_82213b7c4ea9_2 e = expected check_82213b7c4ea9_2 ↔ applies check_82213b7c4ea9_2 e :=
  conclusion_iff check_82213b7c4ea9_2 e
example : tests check_82213b7c4ea9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯不适用本条例。
排除适用与事项核对
-/
def check_15acfa3d6f96_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本条例", false⟩
theorem rule_15acfa3d6f96_2 (e : Evidence) :
    review check_15acfa3d6f96_2 e = expected check_15acfa3d6f96_2 ↔ applies check_15acfa3d6f96_2 e :=
  conclusion_iff check_15acfa3d6f96_2 e
example : tests check_15acfa3d6f96_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
