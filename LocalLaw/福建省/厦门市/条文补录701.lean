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

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第七条（节选）　任何单位和个人不得违背捐赠人的意愿进行劝募、摊派。
普遍禁止
-/
def check_0d49b7259674_7 : Rule := ⟨.publicActors, "任何单位和个人", "违背捐赠人的意愿进行劝募、摊派", true⟩
theorem rule_0d49b7259674_7 (xs : List Entry) :
    review check_0d49b7259674_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0d49b7259674_7 x :=
  witness _ _
example : tests check_0d49b7259674_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第四十一条（节选）　任何单位和个人不得擅自拆除、迁移、改建、停用、关闭环境卫生设施和改变其用途。
普遍禁止
-/
def check_d60bbb56fa37_41 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、迁移、改建、停用、关闭环境卫生设施和改变其用途", true⟩
theorem rule_d60bbb56fa37_41 (xs : List Entry) :
    review check_d60bbb56fa37_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d60bbb56fa37_41 x :=
  witness _ _
example : tests check_d60bbb56fa37_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第二十二条（节选）　任何单位和个人不得借捐赠名义向归侨、侨眷摊派。
普遍禁止
-/
def check_7d9ddf058f06_22 : Rule := ⟨.publicActors, "任何单位和个人", "借捐赠名义向归侨、侨眷摊派", true⟩
theorem rule_7d9ddf058f06_22 (xs : List Entry) :
    review check_7d9ddf058f06_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d9ddf058f06_22 x :=
  witness _ _
example : tests check_7d9ddf058f06_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
