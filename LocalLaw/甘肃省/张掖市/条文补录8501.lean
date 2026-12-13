import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第三十六条（节选）　城市规划区外的开发区、工业园区等各类园区的绿化工作参照本条例执行。
参照执行与事项核对
-/
def check_5a6c76bd6ca1_36 : Rule :=
  ⟨none, "城市规划区外的开发区、工业园区等各类园区的绿化工作", .byReference, "本条例执行", false⟩
theorem rule_5a6c76bd6ca1_36 (e : Evidence) :
    review check_5a6c76bd6ca1_36 e = expected check_5a6c76bd6ca1_36 ↔ applies check_5a6c76bd6ca1_36 e :=
  conclusion_iff check_5a6c76bd6ca1_36 e
example : tests check_5a6c76bd6ca1_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
