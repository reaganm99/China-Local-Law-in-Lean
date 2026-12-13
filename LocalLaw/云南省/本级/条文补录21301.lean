import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第二十六条（节选）　邮政普遍服务业务范围内的邮件和汇款的损失赔偿，适用《中华人民共和国邮政法》的规定。
文内指定范围与直接适用
-/
def check_5332dcce0624_26 : Rule :=
  ⟨none, "邮政普遍服务业务范围内的邮件和汇款的损失赔偿", .direct, "《中华人民共和国邮政法》的规定", false⟩
theorem rule_5332dcce0624_26 (e : Evidence) :
    review check_5332dcce0624_26 e = expected check_5332dcce0624_26 ↔ applies check_5332dcce0624_26 e :=
  conclusion_iff check_5332dcce0624_26 e
example : tests check_5332dcce0624_26 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
