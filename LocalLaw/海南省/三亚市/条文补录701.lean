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

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第十条（节选）　任何单位和个人不得以出租、合资、合作等方式侵占公园用地或者擅自改变公园用地性质。
普遍禁止
-/
def check_e0227a6c11db_10 : Rule := ⟨.publicActors, "任何单位和个人", "以出租、合资、合作等方式侵占公园用地或者擅自改变公园用地性质", true⟩
theorem rule_e0227a6c11db_10 (xs : List Entry) :
    review check_e0227a6c11db_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0227a6c11db_10 x :=
  witness _ _
example : tests check_e0227a6c11db_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第十四条（节选）　任何单位和个人不得违反规划，擅自在公园内建设住宅、办公楼、高档餐厅、会所、茶楼、酒店等与公园功能无关的建（构）筑物及临时设施。
普遍禁止
-/
def check_e0227a6c11db_14 : Rule := ⟨.publicActors, "任何单位和个人", "违反规划，擅自在公园内建设住宅、办公楼、高档餐厅、会所、茶楼、酒店等与公园功能无关的建（构）筑物及临时设施", true⟩
theorem rule_e0227a6c11db_14 (xs : List Entry) :
    review check_e0227a6c11db_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0227a6c11db_14 x :=
  witness _ _
example : tests check_e0227a6c11db_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第四条（节选）　村（居）民委员会应当协助市、区人民政府及有关部门做好停车场建设和管理的相关工作。
村居委员会职责
-/
def check_1c2267857186_4 : Rule := ⟨.committees, "村（居）民委员会", "协助市、区人民政府及有关部门做好停车场建设和管理的相关工作", false⟩
theorem rule_1c2267857186_4 (xs : List Entry) :
    review check_1c2267857186_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c2267857186_4 x :=
  witness _ _
example : tests check_1c2267857186_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
