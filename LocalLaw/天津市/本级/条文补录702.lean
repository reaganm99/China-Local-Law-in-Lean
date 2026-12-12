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

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第三十六条（节选）　各级人民政府应当采取措施，提高防洪抗旱投入的总体水平，保证防洪抗旱工程设施建设资金及时到位和配套资金足额落实。
各级职责
-/
def check_9a1738c56eb8_36 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，提高防洪抗旱投入的总体水平，保证防洪抗旱工程设施建设资金及时到位和配套资金足额落实", false⟩
theorem rule_9a1738c56eb8_36 (xs : List Entry) :
    review check_9a1738c56eb8_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a1738c56eb8_36 x :=
  witness _ _
example : tests check_9a1738c56eb8_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合做好本辖区内非物质文化遗产保护工作。
乡镇和街道职责
-/
def check_15cc1f10c5cf_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好本辖区内非物质文化遗产保护工作", false⟩
theorem rule_15cc1f10c5cf_4 (xs : List Entry) :
    review check_15cc1f10c5cf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_15cc1f10c5cf_4 x :=
  witness _ _
example : tests check_15cc1f10c5cf_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第三条（节选）　任何组织或者个人不得教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为，以及为未成年人实施上述行为提供条件。
普遍禁止
-/
def check_7748fcb17c58_3 : Rule := ⟨.publicActors, "任何组织或者个人", "教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为，以及为未成年人实施上述行为提供条件", true⟩
theorem rule_7748fcb17c58_3 (xs : List Entry) :
    review check_7748fcb17c58_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7748fcb17c58_3 x :=
  witness _ _
example : tests check_7748fcb17c58_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第二十条（节选）　居民委员会、村民委员会应当积极开展有针对性的预防未成年人犯罪宣传活动，协助公安机关维护学校周围治安，及时掌握本辖区内未成年人的监护、就学和就业情况，组织、引导社区社会组织参与预防未成年人犯罪工作。
村居委员会职责
-/
def check_7748fcb17c58_20 : Rule := ⟨.committees, "居民委员会、村民委员会", "积极开展有针对性的预防未成年人犯罪宣传活动，协助公安机关维护学校周围治安，及时掌握本辖区内未成年人的监护、就学和就业情况，组织、引导社区社会组织参与预防未成年人犯罪工作", false⟩
theorem rule_7748fcb17c58_20 (xs : List Entry) :
    review check_7748fcb17c58_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7748fcb17c58_20 x :=
  witness _ _
example : tests check_7748fcb17c58_20 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
