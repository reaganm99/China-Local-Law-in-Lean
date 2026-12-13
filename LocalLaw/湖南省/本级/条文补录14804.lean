import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第二条（节选）　用于农业生产消费的商品因质量问题引起的修理、更换、退货责任，参照本规定执行。
参照执行与事项核对
-/
def check_4ca434741c2d_2 : Rule :=
  ⟨none, "用于农业生产消费的商品因质量问题引起的修理、更换、退货责任", .byReference, "本规定执行", false⟩
theorem rule_4ca434741c2d_2 (e : Evidence) :
    review check_4ca434741c2d_2 e = expected check_4ca434741c2d_2 ↔ applies check_4ca434741c2d_2 e :=
  conclusion_iff check_4ca434741c2d_2 e
example : tests check_4ca434741c2d_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
