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

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第二十八条（节选）　任何单位和个人不得在景区景点、机场、车站、码头、停车场、公路以及旅游集散中心等公共场所，采取强拉硬拽或者以尾随、阻拦、反复纠缠等违背旅游者意愿的方式招徕旅游、乘车、住宿或者推销产品、服务。
普遍禁止
-/
def check_21f5f5333ce7_28 : Rule := ⟨.publicActors, "任何单位和个人", "在景区景点、机场、车站、码头、停车场、公路以及旅游集散中心等公共场所，采取强拉硬拽或者以尾随、阻拦、反复纠缠等违背旅游者意愿的方式招徕旅游、乘车、住宿或者推销产品、服务", true⟩
theorem rule_21f5f5333ce7_28 (xs : List Entry) :
    review check_21f5f5333ce7_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21f5f5333ce7_28 x :=
  witness _ _
example : tests check_21f5f5333ce7_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第二十一条（节选）　任何单位和个人不得干扰和破坏非道路移动机械排气污染控制装置的正常使用。
普遍禁止
-/
def check_8c644459e7ab_21 : Rule := ⟨.publicActors, "任何单位和个人", "干扰和破坏非道路移动机械排气污染控制装置的正常使用", true⟩
theorem rule_8c644459e7ab_21 (xs : List Entry) :
    review check_8c644459e7ab_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c644459e7ab_21 x :=
  witness _ _
example : tests check_8c644459e7ab_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第六条（节选）　村民委员会和居民委员会应当协助和配合做好漓江风景名胜区的保护、利用和管理工作。
村居委员会职责
-/
def check_fdd725fcc9f1_6 : Rule := ⟨.committees, "村民委员会和居民委员会", "协助和配合做好漓江风景名胜区的保护、利用和管理工作", false⟩
theorem rule_fdd725fcc9f1_6 (xs : List Entry) :
    review check_fdd725fcc9f1_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdd725fcc9f1_6 x :=
  witness _ _
example : tests check_fdd725fcc9f1_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第十五条（节选）　任何单位和个人不得在原建筑物、构筑物上擅自搭建影响灵渠视线通廊和历史风貌的建筑物、构筑物或者附属设施。
普遍禁止
-/
def check_7d08e748f54f_15 : Rule := ⟨.publicActors, "任何单位和个人", "在原建筑物、构筑物上擅自搭建影响灵渠视线通廊和历史风貌的建筑物、构筑物或者附属设施", true⟩
theorem rule_7d08e748f54f_15 (xs : List Entry) :
    review check_7d08e748f54f_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d08e748f54f_15 x :=
  witness _ _
example : tests check_7d08e748f54f_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
