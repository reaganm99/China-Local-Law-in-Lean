import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第三十九条（节选）　学前教育机构中的学龄前儿童以及青少年宫、少年儿童活动中心、少年业余体校和其他校外教育机构的未成年学生人身伤害事故的预防与处理，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_328fb01f80c8_39 : Rule :=
  ⟨none, "学前教育机构中的学龄前儿童以及青少年宫、少年儿童活动中心、少年业余体校和其他校外教育机构的未成年学生人身伤害事故的预防与处理", .byReference, "本条例执行", false⟩
theorem rule_328fb01f80c8_39 (e : Evidence) :
    review check_328fb01f80c8_39 e = expected check_328fb01f80c8_39 ↔ applies check_328fb01f80c8_39 e :=
  conclusion_iff check_328fb01f80c8_39 e
example : tests check_328fb01f80c8_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
