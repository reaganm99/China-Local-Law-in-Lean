import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第十六条（节选）　任何单位和个人不得侵占承包方依法所有的林木和使用的林地。
普遍禁止
-/
def check_313ea1f1c963_16 : Rule := ⟨.publicActors, "任何单位和个人", "侵占承包方依法所有的林木和使用的林地", true⟩
theorem rule_313ea1f1c963_16 (xs : List Entry) :
    review check_313ea1f1c963_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_313ea1f1c963_16 x :=
  witness _ _
example : tests check_313ea1f1c963_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第十七条（节选）　任何单位和个人不得擅自启用公共消防供水设施取水。
普遍禁止
-/
def check_a9b90ffd6e59_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自启用公共消防供水设施取水", true⟩
theorem rule_a9b90ffd6e59_17 (xs : List Entry) :
    review check_a9b90ffd6e59_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9b90ffd6e59_17 x :=
  witness _ _
example : tests check_a9b90ffd6e59_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第十五条（节选）　任何单位或者个人不得使用未经评审或者评审未通过的地震安全性评价报告。
普遍禁止
-/
def check_1d9a8cfb5862_15 : Rule := ⟨.publicActors, "任何单位或者个人", "使用未经评审或者评审未通过的地震安全性评价报告", true⟩
theorem rule_1d9a8cfb5862_15 (xs : List Entry) :
    review check_1d9a8cfb5862_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d9a8cfb5862_15 x :=
  witness _ _
example : tests check_1d9a8cfb5862_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助上级人民政府及有关部门做好建设绿色发展样板城市的相关工作。
乡镇和街道职责
-/
def check_1445905ad4fa_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助上级人民政府及有关部门做好建设绿色发展样板城市的相关工作", false⟩
theorem rule_1445905ad4fa_4 (xs : List Entry) :
    review check_1445905ad4fa_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1445905ad4fa_4 x :=
  witness _ _
example : tests check_1445905ad4fa_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第五条（节选）　村（居）民委员会应当加强对文明行为的宣传、引导和促进工作。
村居委员会职责
-/
def check_c36ce0762149_5 : Rule := ⟨.committees, "村（居）民委员会", "加强对文明行为的宣传、引导和促进工作", false⟩
theorem rule_c36ce0762149_5 (xs : List Entry) :
    review check_c36ce0762149_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c36ce0762149_5 x :=
  witness _ _
example : tests check_c36ce0762149_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当建立消防安全委员会，根据实际成立消防工作站，建设专（兼）职消防队、志愿消防队，指导、支持和帮助村（居）民委员会开展消防工作。
乡镇和街道职责
-/
def check_628a85878e3b_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立消防安全委员会，根据实际成立消防工作站，建设专（兼）职消防队、志愿消防队，指导、支持和帮助村（居）民委员会开展消防工作", false⟩
theorem rule_628a85878e3b_3 (xs : List Entry) :
    review check_628a85878e3b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_628a85878e3b_3 x :=
  witness _ _
example : tests check_628a85878e3b_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第八条（节选）　任何单位和个人不得占用、堵塞、封闭消防车通道，妨碍消防车通行。
普遍禁止
-/
def check_628a85878e3b_8 : Rule := ⟨.publicActors, "任何单位和个人", "占用、堵塞、封闭消防车通道，妨碍消防车通行", true⟩
theorem rule_628a85878e3b_8 (xs : List Entry) :
    review check_628a85878e3b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_628a85878e3b_8 x :=
  witness _ _
example : tests check_628a85878e3b_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在职责范围内做好辖区湟水流域水生态环境保护工作。
乡镇和街道职责
-/
def check_6ace1ba4279a_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在职责范围内做好辖区湟水流域水生态环境保护工作", false⟩
theorem rule_6ace1ba4279a_4 (xs : List Entry) :
    review check_6ace1ba4279a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ace1ba4279a_4 x :=
  witness _ _
example : tests check_6ace1ba4279a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第六条（节选）　居（村）民委员会应当做好生活垃圾源头减量和分类投放的宣传教育、指导、落实等工作，引导居（村）民开展生活垃圾源头减量和分类投放。
村居委员会职责
-/
def check_31c67b253720_6 : Rule := ⟨.committees, "居（村）民委员会", "做好生活垃圾源头减量和分类投放的宣传教育、指导、落实等工作，引导居（村）民开展生活垃圾源头减量和分类投放", false⟩
theorem rule_31c67b253720_6 (xs : List Entry) :
    review check_31c67b253720_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31c67b253720_6 x :=
  witness _ _
example : tests check_31c67b253720_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内的节约用水工作。
乡镇和街道职责
-/
def check_10aa276102e6_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内的节约用水工作", false⟩
theorem rule_10aa276102e6_4 (xs : List Entry) :
    review check_10aa276102e6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_10aa276102e6_4 x :=
  witness _ _
example : tests check_10aa276102e6_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第十九条（节选）　任何组织和个人不得干预雷电灾害的调查、统计、评估与鉴定工作。
普遍禁止
-/
def check_c9ecac3a64b9_19 : Rule := ⟨.publicActors, "任何组织和个人", "干预雷电灾害的调查、统计、评估与鉴定工作", true⟩
theorem rule_c9ecac3a64b9_19 (xs : List Entry) :
    review check_c9ecac3a64b9_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9ecac3a64b9_19 x :=
  witness _ _
example : tests check_c9ecac3a64b9_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
