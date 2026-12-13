import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第三十八条（节选）　本条例施行后经法定程序列为扩展因素的遗产及其关联环境，适用本条例。
文内指定范围与直接适用
-/
def check_706626cb4662_38 : Rule :=
  ⟨none, "本条例施行后经法定程序列为扩展因素的遗产及其关联环境", .direct, "本条例", false⟩
theorem rule_706626cb4662_38 (e : Evidence) :
    review check_706626cb4662_38 e = expected check_706626cb4662_38 ↔ applies check_706626cb4662_38 e :=
  conclusion_iff check_706626cb4662_38 e
example : tests check_706626cb4662_38 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
