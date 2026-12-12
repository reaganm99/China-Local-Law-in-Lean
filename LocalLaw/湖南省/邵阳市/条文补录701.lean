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

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文节选
第五条（节选）　任何单位和个人不得以任何名义向途经乡村公路的车辆收取公路通行费。
普遍禁止
-/
def check_193bcf9ccfb6_5 : Rule := ⟨.publicActors, "任何单位和个人", "以任何名义向途经乡村公路的车辆收取公路通行费", true⟩
theorem rule_193bcf9ccfb6_5 (xs : List Entry) :
    review check_193bcf9ccfb6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_193bcf9ccfb6_5 x :=
  witness _ _
example : tests check_193bcf9ccfb6_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第八条（节选）　村（居）民委员会应当利用广播、宣传栏、文化娱乐活动等群众喜闻乐见的形式，宣传乡村清洁工作。
村居委员会职责
-/
def check_c0b764f00d2f_8 : Rule := ⟨.committees, "村（居）民委员会", "利用广播、宣传栏、文化娱乐活动等群众喜闻乐见的形式，宣传乡村清洁工作", false⟩
theorem rule_c0b764f00d2f_8 (xs : List Entry) :
    review check_c0b764f00d2f_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0b764f00d2f_8 x :=
  witness _ _
example : tests check_c0b764f00d2f_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处应当在本辖区内建设建筑垃圾收纳场所。
乡镇和街道职责
-/
def check_c0b764f00d2f_13 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在本辖区内建设建筑垃圾收纳场所", false⟩
theorem rule_c0b764f00d2f_13 (xs : List Entry) :
    review check_c0b764f00d2f_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0b764f00d2f_13 x :=
  witness _ _
example : tests check_c0b764f00d2f_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当根据职责和上级人民政府工作安排，开展本辖区内大气颗粒物污染防治工作。
乡镇和街道职责
-/
def check_a75f9036b285_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据职责和上级人民政府工作安排，开展本辖区内大气颗粒物污染防治工作", false⟩
theorem rule_a75f9036b285_3 (xs : List Entry) :
    review check_a75f9036b285_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a75f9036b285_3 x :=
  witness _ _
example : tests check_a75f9036b285_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当在职责范围内，落实各项文明行为促进措施。
乡镇和街道职责
-/
def check_e495f8387536_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内，落实各项文明行为促进措施", false⟩
theorem rule_e495f8387536_5 (xs : List Entry) :
    review check_e495f8387536_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e495f8387536_5 x :=
  witness _ _
example : tests check_e495f8387536_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邵阳市武冈历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7e1efc795a
原文节选
第八条（节选）　任何单位或者个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_18fa914de3e6_8 : Rule := ⟨.publicActors, "任何单位或者个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_18fa914de3e6_8 (xs : List Entry) :
    review check_18fa914de3e6_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18fa914de3e6_8 x :=
  witness _ _
example : tests check_18fa914de3e6_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
