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

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第六条（节选）　乡（镇）人民政府和街道办事处应当配合做好养犬管理工作。
乡镇和街道职责
-/
def check_2f4a81e183ee_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "配合做好养犬管理工作", false⟩
theorem rule_2f4a81e183ee_6 (xs : List Entry) :
    review check_2f4a81e183ee_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f4a81e183ee_6 x :=
  witness _ _
example : tests check_2f4a81e183ee_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第二十七条（节选）　任何单位和个人不得在电力、通讯、有线电视、监控等架空管线杆架上擅自搭挂线缆。
普遍禁止
-/
def check_70b5883bd33c_27 : Rule := ⟨.publicActors, "任何单位和个人", "在电力、通讯、有线电视、监控等架空管线杆架上擅自搭挂线缆", true⟩
theorem rule_70b5883bd33c_27 (xs : List Entry) :
    review check_70b5883bd33c_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70b5883bd33c_27 x :=
  witness _ _
example : tests check_70b5883bd33c_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照有关规定和要求，做好本辖区文明行为促进工作。
乡镇和街道职责
-/
def check_50a9c0b106b1_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照有关规定和要求，做好本辖区文明行为促进工作", false⟩
theorem rule_50a9c0b106b1_6 (xs : List Entry) :
    review check_50a9c0b106b1_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50a9c0b106b1_6 x :=
  witness _ _
example : tests check_50a9c0b106b1_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
