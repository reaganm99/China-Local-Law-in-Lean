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

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第二十二条（节选）　各级人民政府应当给予互助养老幸福院资金扶持，制定优惠政策，提供公共服务，组织开展培训，进行管理服务指导。
各级职责
-/
def check_9f28d338bd12_22 : Rule := ⟨.localLevels, "各级人民政府", "给予互助养老幸福院资金扶持，制定优惠政策，提供公共服务，组织开展培训，进行管理服务指导", false⟩
theorem rule_9f28d338bd12_22 (xs : List Entry) :
    review check_9f28d338bd12_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f28d338bd12_22 x :=
  witness _ _
example : tests check_9f28d338bd12_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第三十六条（节选）　各级人民政府应当对见义勇为的人员及时依法确认。
各级职责
-/
def check_23258f84f155_36 : Rule := ⟨.localLevels, "各级人民政府", "对见义勇为的人员及时依法确认", false⟩
theorem rule_23258f84f155_36 (xs : List Entry) :
    review check_23258f84f155_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23258f84f155_36 x :=
  witness _ _
example : tests check_23258f84f155_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第十四条（节选）　任何单位和个人不得擅自以扩大农牧业灌溉面积等方式增加农牧业灌溉用水量。
普遍禁止
-/
def check_50b22565abb8_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自以扩大农牧业灌溉面积等方式增加农牧业灌溉用水量", true⟩
theorem rule_50b22565abb8_14 (xs : List Entry) :
    review check_50b22565abb8_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50b22565abb8_14 x :=
  witness _ _
example : tests check_50b22565abb8_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第十七条（节选）　任何单位和个人不得损毁、擅自改变、移动集中式饮用水水源保护地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_97982fe04933_17 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自改变、移动集中式饮用水水源保护地理界标、警示标志和隔离防护设施", true⟩
theorem rule_97982fe04933_17 (xs : List Entry) :
    review check_97982fe04933_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97982fe04933_17 x :=
  witness _ _
example : tests check_97982fe04933_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
