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

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第十一条（节选）　任何单位和个人不得擅自设立建筑垃圾处置设施和场所。
普遍禁止
-/
def check_2c926536c027_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设立建筑垃圾处置设施和场所", true⟩
theorem rule_2c926536c027_11 (xs : List Entry) :
    review check_2c926536c027_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c926536c027_11 x :=
  witness _ _
example : tests check_2c926536c027_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助文明祭祀管理部门做好辖区内祭祀管理工作的宣传教育、监督巡查和劝阻工作，引导居（村）民委员会、业主委员会、物业服务企业积极协助做好文明祭祀相关工作。
乡镇和街道职责
-/
def check_c876273e193c_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助文明祭祀管理部门做好辖区内祭祀管理工作的宣传教育、监督巡查和劝阻工作，引导居（村）民委员会、业主委员会、物业服务企业积极协助做好文明祭祀相关工作", false⟩
theorem rule_c876273e193c_4 (xs : List Entry) :
    review check_c876273e193c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c876273e193c_4 x :=
  witness _ _
example : tests check_c876273e193c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第十二条（节选）　任何单位和个人不得擅自占用河道水域岸线。
普遍禁止
-/
def check_b1c99735ff53_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用河道水域岸线", true⟩
theorem rule_b1c99735ff53_12 (xs : List Entry) :
    review check_b1c99735ff53_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1c99735ff53_12 x :=
  witness _ _
example : tests check_b1c99735ff53_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
