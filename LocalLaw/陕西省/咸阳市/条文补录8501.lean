import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第二条（节选）　本条例适用于东庄水库库区周边生态保护修复、水资源节约集约利用、防洪、水污染防治以及高质量发展和文化保护传承弘扬等相关活动及其监督管理。
直接适用与事项核对
-/
def check_02bd70752234_2 : Rule :=
  ⟨none, "东庄水库库区周边生态保护修复、水资源节约集约利用、防洪、水污染防治以及高质量发展和文化保护传承弘扬等相关活动及其监督管理", .direct, "本条例", false⟩
theorem rule_02bd70752234_2 (e : Evidence) :
    review check_02bd70752234_2 e = expected check_02bd70752234_2 ↔ applies check_02bd70752234_2 e :=
  conclusion_iff check_02bd70752234_2 e
example : tests check_02bd70752234_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会作出的法规性决定，适用本条例有关规定。
直接适用与事项核对
-/
def check_6cb0dcf265d9_44 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的法规性决定", .direct, "本条例有关规定", true⟩
theorem rule_6cb0dcf265d9_44 (e : Evidence) :
    review check_6cb0dcf265d9_44 e = expected check_6cb0dcf265d9_44 ↔ applies check_6cb0dcf265d9_44 e :=
  conclusion_iff check_6cb0dcf265d9_44 e
example : tests check_6cb0dcf265d9_44 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
