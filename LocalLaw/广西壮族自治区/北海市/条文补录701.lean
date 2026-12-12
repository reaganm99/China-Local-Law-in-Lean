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

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第三十五条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。
普遍禁止
-/
def check_1a2c3b94b74e_35 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", true⟩
theorem rule_1a2c3b94b74e_35 (xs : List Entry) :
    review check_1a2c3b94b74e_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1a2c3b94b74e_35 x :=
  witness _ _
example : tests check_1a2c3b94b74e_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第十一条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标识、介绍牌。
普遍禁止
-/
def check_8ac48433caf4_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标识、介绍牌", true⟩
theorem rule_8ac48433caf4_11 (xs : List Entry) :
    review check_8ac48433caf4_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ac48433caf4_11 x :=
  witness _ _
example : tests check_8ac48433caf4_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第十八条（节选）　任何单位或者个人不得损坏或者擅自迁移、拆除重点历史文化街区保护范围内的历史建筑。
普遍禁止
-/
def check_8ac48433caf4_18 : Rule := ⟨.publicActors, "任何单位或者个人", "损坏或者擅自迁移、拆除重点历史文化街区保护范围内的历史建筑", true⟩
theorem rule_8ac48433caf4_18 (xs : List Entry) :
    review check_8ac48433caf4_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ac48433caf4_18 x :=
  witness _ _
example : tests check_8ac48433caf4_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助文化和旅游主管部门做好非物质文化遗产保护工作。
乡镇和街道职责
-/
def check_167d3175d0d2_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助文化和旅游主管部门做好非物质文化遗产保护工作", false⟩
theorem rule_167d3175d0d2_5 (xs : List Entry) :
    review check_167d3175d0d2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_167d3175d0d2_5 x :=
  witness _ _
example : tests check_167d3175d0d2_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
