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

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第六条（节选）　居民委员会、村民委员会应当将制止餐饮浪费纳入社区居民公约、村规民约，配合相关部门做好制止餐饮浪费相关工作。
村居委员会职责
-/
def check_67362e82c276_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "将制止餐饮浪费纳入社区居民公约、村规民约，配合相关部门做好制止餐饮浪费相关工作", false⟩
theorem rule_67362e82c276_6 (xs : List Entry) :
    review check_67362e82c276_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67362e82c276_6 x :=
  witness _ _
example : tests check_67362e82c276_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
