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

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第七条（节选）　任何单位和个人都应当尊重环卫工作人员的劳动。
普遍义务
-/
def check_e4f296a0cd49_7 : Rule := ⟨.publicActors, "任何单位和个人都", "尊重环卫工作人员的劳动", false⟩
theorem rule_e4f296a0cd49_7 (xs : List Entry) :
    review check_e4f296a0cd49_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4f296a0cd49_7 x :=
  witness _ _
example : tests check_e4f296a0cd49_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当加强文明行为的宣传和引导，推进文明行为促进工作。
乡镇和街道职责
-/
def check_830dcdfbbb1d_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强文明行为的宣传和引导，推进文明行为促进工作", false⟩
theorem rule_830dcdfbbb1d_6 (xs : List Entry) :
    review check_830dcdfbbb1d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_830dcdfbbb1d_6 x :=
  witness _ _
example : tests check_830dcdfbbb1d_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
