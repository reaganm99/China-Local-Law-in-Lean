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

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第二十三条（节选）　乡（镇）人民政府、街道办事处应当在辖区村、社区设立养老服务中心（站），提供健康指导、日间照料、助餐助浴、文化娱乐、心理慰藉等基本养老服务。
乡镇和街道职责
-/
def check_55da72512b7b_23 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在辖区村、社区设立养老服务中心（站），提供健康指导、日间照料、助餐助浴、文化娱乐、心理慰藉等基本养老服务", false⟩
theorem rule_55da72512b7b_23 (xs : List Entry) :
    review check_55da72512b7b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_55da72512b7b_23 x :=
  witness _ _
example : tests check_55da72512b7b_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第五条（节选）　乡（镇）人民政府和街道办事处应当协助做好辖区内地热水资源的保护和管理工作。
乡镇和街道职责
-/
def check_0b88e91d8f22_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "协助做好辖区内地热水资源的保护和管理工作", false⟩
theorem rule_0b88e91d8f22_5 (xs : List Entry) :
    review check_0b88e91d8f22_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b88e91d8f22_5 x :=
  witness _ _
example : tests check_0b88e91d8f22_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第三十九条（节选）　任何单位和个人不得擅自改装、移动、覆盖、拆除、损坏、变卖供热管网、井盖、阀门、仪表等共用供热设施和供热安全警示识别标志。
普遍禁止
-/
def check_1c75d3640d9e_39 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改装、移动、覆盖、拆除、损坏、变卖供热管网、井盖、阀门、仪表等共用供热设施和供热安全警示识别标志", true⟩
theorem rule_1c75d3640d9e_39 (xs : List Entry) :
    review check_1c75d3640d9e_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c75d3640d9e_39 x :=
  witness _ _
example : tests check_1c75d3640d9e_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当将气象灾害防御纳入平安社区创建和网格化管理体系，及时传递预警信息，落实气象灾害防御措施。
乡镇和街道职责
-/
def check_ecbdbed0905e_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将气象灾害防御纳入平安社区创建和网格化管理体系，及时传递预警信息，落实气象灾害防御措施", false⟩
theorem rule_ecbdbed0905e_3 (xs : List Entry) :
    review check_ecbdbed0905e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ecbdbed0905e_3 x :=
  witness _ _
example : tests check_ecbdbed0905e_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助文化和旅游主管部门做好辖区内非物质文化遗产保护工作。
乡镇和街道职责
-/
def check_343f08b9059a_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助文化和旅游主管部门做好辖区内非物质文化遗产保护工作", false⟩
theorem rule_343f08b9059a_5 (xs : List Entry) :
    review check_343f08b9059a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_343f08b9059a_5 x :=
  witness _ _
example : tests check_343f08b9059a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第五条（节选）　村（居）民委员会应当依法做好本区域内的饮用水水源保护工作。
村居委员会职责
-/
def check_eb769f1df913_5 : Rule := ⟨.committees, "村（居）民委员会", "依法做好本区域内的饮用水水源保护工作", false⟩
theorem rule_eb769f1df913_5 (xs : List Entry) :
    review check_eb769f1df913_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb769f1df913_5 x :=
  witness _ _
example : tests check_eb769f1df913_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第十一条（节选）　任何单位和个人不得涂改、损毁或者擅自移动饮用水水源保护区地理界标、警示标志、隔离设施。
普遍禁止
-/
def check_eb769f1df913_11 : Rule := ⟨.publicActors, "任何单位和个人", "涂改、损毁或者擅自移动饮用水水源保护区地理界标、警示标志、隔离设施", true⟩
theorem rule_eb769f1df913_11 (xs : List Entry) :
    review check_eb769f1df913_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb769f1df913_11 x :=
  witness _ _
example : tests check_eb769f1df913_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
