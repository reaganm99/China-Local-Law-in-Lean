import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第七十二条（节选）　规范性文件的备案审查，适用《河南省各级人民代表大会常务委员会规范性文件备案审查条例》。
文内指定范围与直接适用
-/
def check_139da42093eb_72 : Rule :=
  ⟨none, "规范性文件的备案审查", .direct, "《河南省各级人民代表大会常务委员会规范性文件备案审查条例》", false⟩
theorem rule_139da42093eb_72 (e : Evidence) :
    review check_139da42093eb_72 e = expected check_139da42093eb_72 ↔ applies check_139da42093eb_72 e :=
  conclusion_iff check_139da42093eb_72 e
example : tests check_139da42093eb_72 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河南省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec13092bc6
原文节选
第二条（节选）　省人民政府、设区的市人民政府制定规章依法对违反行政管理秩序的行为设定罚款的限额，适用本规定。
文内指定范围与直接适用
-/
def check_18ccb12271f1_2 : Rule :=
  ⟨none, "省人民政府、设区的市人民政府制定规章依法对违反行政管理秩序的行为设定罚款的限额", .direct, "本规定", false⟩
theorem rule_18ccb12271f1_2 (e : Evidence) :
    review check_18ccb12271f1_2 e = expected check_18ccb12271f1_2 ↔ applies check_18ccb12271f1_2 e :=
  conclusion_iff check_18ccb12271f1_2 e
example : tests check_18ccb12271f1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
