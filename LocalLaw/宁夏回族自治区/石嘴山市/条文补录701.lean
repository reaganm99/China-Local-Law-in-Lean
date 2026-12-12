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

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第二十条（节选）　任何单位和个人不得在建（构）筑物外立面上涂写、刻画。
普遍禁止
-/
def check_049b5ff1637b_20 : Rule := ⟨.publicActors, "任何单位和个人", "在建（构）筑物外立面上涂写、刻画", true⟩
theorem rule_049b5ff1637b_20 (xs : List Entry) :
    review check_049b5ff1637b_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_049b5ff1637b_20 x :=
  witness _ _
example : tests check_049b5ff1637b_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石嘴山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b
原文节选
第五条（节选）　村（居）民委员会应当协助文明祭祀工作，将文明祭祀纳入村规民约、居民公约，发挥红白理事会、道德评议会等群众组织的引导协调作用，倡导文明祭祀。
村居委员会职责
-/
def check_c60ebdb02dd1_5 : Rule := ⟨.committees, "村（居）民委员会", "协助文明祭祀工作，将文明祭祀纳入村规民约、居民公约，发挥红白理事会、道德评议会等群众组织的引导协调作用，倡导文明祭祀", false⟩
theorem rule_c60ebdb02dd1_5 (xs : List Entry) :
    review check_c60ebdb02dd1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c60ebdb02dd1_5 x :=
  witness _ _
example : tests check_c60ebdb02dd1_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文节选
第八条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁湿地保护标志。
普遍禁止
-/
def check_01a1ca8ec1fb_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁湿地保护标志", true⟩
theorem rule_01a1ca8ec1fb_8 (xs : List Entry) :
    review check_01a1ca8ec1fb_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a1ca8ec1fb_8 x :=
  witness _ _
example : tests check_01a1ca8ec1fb_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
