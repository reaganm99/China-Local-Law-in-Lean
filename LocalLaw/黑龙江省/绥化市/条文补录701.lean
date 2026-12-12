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

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第十五条（节选）　任何单位和个人不得擅自设置、占用、撤除城市道路停车设施。
普遍禁止
-/
def check_210b5451dcb0_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、占用、撤除城市道路停车设施", true⟩
theorem rule_210b5451dcb0_15 (xs : List Entry) :
    review check_210b5451dcb0_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_210b5451dcb0_15 x :=
  witness _ _
example : tests check_210b5451dcb0_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第十条（节选）　各级人民政府有关部门应当加强社会信用管理，将单位或者个人违反餐厨废弃物管理规定的信息归集到公共信用信息平台，并依法依规对失信主体采取惩戒措施。
各级职责
-/
def check_da97ba154304_10 : Rule := ⟨.localLevels, "各级人民政府有关部门", "加强社会信用管理，将单位或者个人违反餐厨废弃物管理规定的信息归集到公共信用信息平台，并依法依规对失信主体采取惩戒措施", false⟩
theorem rule_da97ba154304_10 (xs : List Entry) :
    review check_da97ba154304_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da97ba154304_10 x :=
  witness _ _
example : tests check_da97ba154304_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第十五条（节选）　县级以上人民政府市容环境卫生主管部门应当按照法定程序通过招标等公平竞争的方式作出餐厨废弃物经营性收集、运输、处置许可的决定，向中标单位颁发许可证件，并向社会公布。
县级以上职责
-/
def check_da97ba154304_15 : Rule := ⟨.countyUp, "县级以上人民政府市容环境卫生主管部门", "按照法定程序通过招标等公平竞争的方式作出餐厨废弃物经营性收集、运输、处置许可的决定，向中标单位颁发许可证件，并向社会公布", false⟩
theorem rule_da97ba154304_15 (xs : List Entry) :
    review check_da97ba154304_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da97ba154304_15 x :=
  witness _ _
example : tests check_da97ba154304_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
