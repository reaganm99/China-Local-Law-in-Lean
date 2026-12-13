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

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第八条（节选）　任何单位或者个人不得违反法律、法规规定，在公路上设站（卡）收取车辆通行费。
普遍禁止
-/
def check_7c328f5835db_8 : Rule := ⟨.publicActors, "任何单位或者个人", "违反法律、法规规定，在公路上设站（卡）收取车辆通行费", true⟩
theorem rule_7c328f5835db_8 (xs : List Entry) :
    review check_7c328f5835db_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c328f5835db_8 x :=
  witness _ _
example : tests check_7c328f5835db_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
