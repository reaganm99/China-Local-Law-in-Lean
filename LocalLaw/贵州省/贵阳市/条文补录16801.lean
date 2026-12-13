import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第二条（节选）　本条例适用于本市行政区域规划区范围内地下空间的规划管理、开发建设、登记使用、服务保障等相关活动。
独立分句的直接适用与事项核对
-/
def check_6af9e89ced0c_2 : Rule :=
  ⟨none, "本市行政区域规划区范围内地下空间的规划管理、开发建设、登记使用、服务保障等相关活动", .direct, "本条例", false⟩
theorem rule_6af9e89ced0c_2 (e : Evidence) :
    review check_6af9e89ced0c_2 e = expected check_6af9e89ced0c_2 ↔ applies check_6af9e89ced0c_2 e :=
  conclusion_iff check_6af9e89ced0c_2 e
example : tests check_6af9e89ced0c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规等立法活动，市人民政府规章的备案审查，适用本条例。
独立分句的直接适用与事项核对
-/
def check_01f462d4213f_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规等立法活动，市人民政府规章的备案审查", .direct, "本条例", false⟩
theorem rule_01f462d4213f_2 (e : Evidence) :
    review check_01f462d4213f_2 e = expected check_01f462d4213f_2 ↔ applies check_01f462d4213f_2 e :=
  conclusion_iff check_01f462d4213f_2 e
example : tests check_01f462d4213f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第二条（节选）　本市城乡规划的制定、实施、修改、监督检查以及在规划区内进行建设活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_134f0ac6503e_2 : Rule :=
  ⟨none, "本市城乡规划的制定、实施、修改、监督检查以及在规划区内进行建设活动", .direct, "本条例", false⟩
theorem rule_134f0ac6503e_2 (e : Evidence) :
    review check_134f0ac6503e_2 e = expected check_134f0ac6503e_2 ↔ applies check_134f0ac6503e_2 e :=
  conclusion_iff check_134f0ac6503e_2 e
example : tests check_134f0ac6503e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第二条（节选）　本条例适用于本市行政区域城镇范围和县级人民政府根据城乡一体化管理需要确定的其他区域内犬只的饲养、免疫、登记、经营、服务以及相关管理活动。
独立分句的直接适用与事项核对
-/
def check_36189ff49cb2_2 : Rule :=
  ⟨none, "本市行政区域城镇范围和县级人民政府根据城乡一体化管理需要确定的其他区域内犬只的饲养、免疫、登记、经营、服务以及相关管理活动", .direct, "本条例", false⟩
theorem rule_36189ff49cb2_2 (e : Evidence) :
    review check_36189ff49cb2_2 e = expected check_36189ff49cb2_2 ↔ applies check_36189ff49cb2_2 e :=
  conclusion_iff check_36189ff49cb2_2 e
example : tests check_36189ff49cb2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第二条（节选）　本条例适用于本市行政区域国有土地范围内商品房、非租赁型保障性住房、统一建设用于安置的房屋以及相关配套建筑的房屋专项维修资金（以下简称维修资金）的归集、管理、使用和监督。
独立分句的直接适用与事项核对
-/
def check_cc57744a5e67_2 : Rule :=
  ⟨none, "本市行政区域国有土地范围内商品房、非租赁型保障性住房、统一建设用于安置的房屋以及相关配套建筑的房屋专项维修资金（以下简称维修资金）的归集、管理、使用和监督", .direct, "本条例", false⟩
theorem rule_cc57744a5e67_2 (e : Evidence) :
    review check_cc57744a5e67_2 e = expected check_cc57744a5e67_2 ↔ applies check_cc57744a5e67_2 e :=
  conclusion_iff check_cc57744a5e67_2 e
example : tests check_cc57744a5e67_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第三条（节选）　县级以上人民政府使用财政性资金、以财政性资金承担还款担保的借贷性资金、政府融资资金投资的基础性、公益性基本建设项目的管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_de214a59729b_3 : Rule :=
  ⟨none, "县级以上人民政府使用财政性资金、以财政性资金承担还款担保的借贷性资金、政府融资资金投资的基础性、公益性基本建设项目的管理", .direct, "本条例", false⟩
theorem rule_de214a59729b_3 (e : Evidence) :
    review check_de214a59729b_3 e = expected check_de214a59729b_3 ↔ applies check_de214a59729b_3 e :=
  conclusion_iff check_de214a59729b_3 e
example : tests check_de214a59729b_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
