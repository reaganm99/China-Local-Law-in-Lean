import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第二条（节选）　本条例适用于自治州区域内库尔勒香梨种植管理、质量监督、品牌建设与保护、产业扶持与服务等产业发展的相关活动。
直接适用与事项核对
-/
def check_4649d597b744_2 : Rule :=
  ⟨some "自治州区域内", "库尔勒香梨种植管理、质量监督、品牌建设与保护、产业扶持与服务等产业发展的相关活动", .direct, "本条例", false⟩
theorem rule_4649d597b744_2 (e : Evidence) :
    review check_4649d597b744_2 e = expected check_4649d597b744_2 ↔ applies check_4649d597b744_2 e :=
  conclusion_iff check_4649d597b744_2 e
example : tests check_4649d597b744_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
