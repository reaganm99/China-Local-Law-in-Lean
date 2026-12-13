import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第三十一条（节选）　农村集体经济组织建设办公室、警务室、卫生室、便民服务点、农产品加工作坊等房屋建筑，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_c6a002628e8d_31 : Rule :=
  ⟨none, "农村集体经济组织建设办公室、警务室、卫生室、便民服务点、农产品加工作坊等房屋建筑", .byReference, "本条例执行", false⟩
theorem rule_c6a002628e8d_31 (e : Evidence) :
    review check_c6a002628e8d_31 e = expected check_c6a002628e8d_31 ↔ applies check_c6a002628e8d_31 e :=
  conclusion_iff check_c6a002628e8d_31 e
example : tests check_c6a002628e8d_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
