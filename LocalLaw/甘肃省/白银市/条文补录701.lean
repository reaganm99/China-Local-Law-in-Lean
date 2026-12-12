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

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助有关行政主管部门做好本辖区内的再生水利用管理工作。
乡镇和街道职责
-/
def check_fb37517ae2c8_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关行政主管部门做好本辖区内的再生水利用管理工作", false⟩
theorem rule_fb37517ae2c8_5 (xs : List Entry) :
    review check_fb37517ae2c8_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fb37517ae2c8_5 x :=
  witness _ _
example : tests check_fb37517ae2c8_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第十条（节选）　任何单位和个人不得擅自移动、拆除、损毁、设置保护标志和界桩。
普遍禁止
-/
def check_375f46d7720c_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、拆除、损毁、设置保护标志和界桩", true⟩
theorem rule_375f46d7720c_10 (xs : List Entry) :
    review check_375f46d7720c_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_375f46d7720c_10 x :=
  witness _ _
example : tests check_375f46d7720c_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在县（区）人民政府及其相关部门的指导下，做好辖区内黄河文化保护传承弘扬相关工作。
乡镇和街道职责
-/
def check_4f6fbe856662_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在县（区）人民政府及其相关部门的指导下，做好辖区内黄河文化保护传承弘扬相关工作", false⟩
theorem rule_4f6fbe856662_4 (xs : List Entry) :
    review check_4f6fbe856662_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f6fbe856662_4 x :=
  witness _ _
example : tests check_4f6fbe856662_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
