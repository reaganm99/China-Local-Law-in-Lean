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

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第十七条（节选）　任何单位和个人不得擅自划设道路临时停车泊位或者铲除道路临时停车泊位标线。
普遍禁止
-/
def check_f0c272dc9683_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自划设道路临时停车泊位或者铲除道路临时停车泊位标线", true⟩
theorem rule_f0c272dc9683_17 (xs : List Entry) :
    review check_f0c272dc9683_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0c272dc9683_17 x :=
  witness _ _
example : tests check_f0c272dc9683_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第八条（节选）　村民委员会、居民委员会应当加强文明行为的宣传、教育和引导，推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作。
村居委员会职责
-/
def check_26b1e29f03cf_8 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强文明行为的宣传、教育和引导，推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作", false⟩
theorem rule_26b1e29f03cf_8 (xs : List Entry) :
    review check_26b1e29f03cf_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26b1e29f03cf_8 x :=
  witness _ _
example : tests check_26b1e29f03cf_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第四条（节选）　村（居）民委员会应当协助市、镇人民政府开展水环境保护工作。
村居委员会职责
-/
def check_a0789d8a85d8_4 : Rule := ⟨.committees, "村（居）民委员会", "协助市、镇人民政府开展水环境保护工作", false⟩
theorem rule_a0789d8a85d8_4 (xs : List Entry) :
    review check_a0789d8a85d8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0789d8a85d8_4 x :=
  witness _ _
example : tests check_a0789d8a85d8_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
