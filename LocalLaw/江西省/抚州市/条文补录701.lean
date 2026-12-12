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

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第五条（节选）　居（村）民委员会应当协助街道办事处、乡镇人民政府依法开展物业管理的相关工作。
村居委员会职责
-/
def check_2b54dc849111_5 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、乡镇人民政府依法开展物业管理的相关工作", false⟩
theorem rule_2b54dc849111_5 (xs : List Entry) :
    review check_2b54dc849111_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b54dc849111_5 x :=
  witness _ _
example : tests check_2b54dc849111_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助相关主管部门做好辖区内电梯安全监督管理工作。
乡镇和街道职责
-/
def check_7de882cb0b8e_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助相关主管部门做好辖区内电梯安全监督管理工作", false⟩
theorem rule_7de882cb0b8e_3 (xs : List Entry) :
    review check_7de882cb0b8e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7de882cb0b8e_3 x :=
  witness _ _
example : tests check_7de882cb0b8e_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当组织群众做好辖区内犬只疫病预防与控制工作，组织协调村（居）民委员会做好辖区内流浪犬的控制和处置。
乡镇和街道职责
-/
def check_ed088fda0b03_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织群众做好辖区内犬只疫病预防与控制工作，组织协调村（居）民委员会做好辖区内流浪犬的控制和处置", false⟩
theorem rule_ed088fda0b03_3 (xs : List Entry) :
    review check_ed088fda0b03_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed088fda0b03_3 x :=
  witness _ _
example : tests check_ed088fda0b03_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第四条（节选）　村（居）民委员会应当在乡（镇）人民政府、街道办事处指导下，协助做好文明行为促进工作。
村居委员会职责
-/
def check_fa826f46ec5b_4 : Rule := ⟨.committees, "村（居）民委员会", "在乡（镇）人民政府、街道办事处指导下，协助做好文明行为促进工作", false⟩
theorem rule_fa826f46ec5b_4 (xs : List Entry) :
    review check_fa826f46ec5b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa826f46ec5b_4 x :=
  witness _ _
example : tests check_fa826f46ec5b_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
