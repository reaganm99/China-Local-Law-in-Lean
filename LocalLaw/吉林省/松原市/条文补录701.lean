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

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第二十六条（节选）　任何单位和个人不得买卖、加工、随意弃置犬只尸体。
普遍禁止
-/
def check_3a41ff4b21d5_26 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、加工、随意弃置犬只尸体", true⟩
theorem rule_3a41ff4b21d5_26 (xs : List Entry) :
    review check_3a41ff4b21d5_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a41ff4b21d5_26 x :=
  witness _ _
example : tests check_3a41ff4b21d5_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第九条（节选）　任何单位和个人都不得擅自占用公园和广场绿化用地。
普遍禁止
-/
def check_eabaa9c45c24_9 : Rule := ⟨.publicActors, "任何单位和个人都", "擅自占用公园和广场绿化用地", true⟩
theorem rule_eabaa9c45c24_9 (xs : List Entry) :
    review check_eabaa9c45c24_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eabaa9c45c24_9 x :=
  witness _ _
example : tests check_eabaa9c45c24_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第五条（节选）　居民委员会、村民委员会应当协助相关单位开展文明行为促进工作。
村居委员会职责
-/
def check_6158e2e1cca6_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助相关单位开展文明行为促进工作", false⟩
theorem rule_6158e2e1cca6_5 (xs : List Entry) :
    review check_6158e2e1cca6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6158e2e1cca6_5 x :=
  witness _ _
example : tests check_6158e2e1cca6_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当保障具体承担爱国卫生工作的组织或者人员必要的工作条件。
乡镇和街道职责
-/
def check_a3af22f897c6_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "保障具体承担爱国卫生工作的组织或者人员必要的工作条件", false⟩
theorem rule_a3af22f897c6_13 (xs : List Entry) :
    review check_a3af22f897c6_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3af22f897c6_13 x :=
  witness _ _
example : tests check_a3af22f897c6_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当做好本行政区域内的饮用水水源保护工作，依法配合有关主管部门做好饮用水水源保护的相关工作。
乡镇和街道职责
-/
def check_b01c60b5529a_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本行政区域内的饮用水水源保护工作，依法配合有关主管部门做好饮用水水源保护的相关工作", false⟩
theorem rule_b01c60b5529a_7 (xs : List Entry) :
    review check_b01c60b5529a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b01c60b5529a_7 x :=
  witness _ _
example : tests check_b01c60b5529a_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
