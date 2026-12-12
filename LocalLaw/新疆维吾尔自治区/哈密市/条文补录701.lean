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

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第十一条（节选）　任何单位和个人不得擅自移动或者损坏保护标志和界桩。
普遍禁止
-/
def check_982e49a788dd_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损坏保护标志和界桩", true⟩
theorem rule_982e49a788dd_11 (xs : List Entry) :
    review check_982e49a788dd_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_982e49a788dd_11 x :=
  witness _ _
example : tests check_982e49a788dd_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第六条（节选）　村（居）民委员会应当加强文明行为的宣传引导，协助做好相关文明行为促进工作。
村居委员会职责
-/
def check_6dfdd79723ff_6 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为的宣传引导，协助做好相关文明行为促进工作", false⟩
theorem rule_6dfdd79723ff_6 (xs : List Entry) :
    review check_6dfdd79723ff_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6dfdd79723ff_6 x :=
  witness _ _
example : tests check_6dfdd79723ff_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第十五条（节选）　任何单位和个人不得擅自调整。
普遍禁止
-/
def check_e74a124d20f1_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自调整", true⟩
theorem rule_e74a124d20f1_15 (xs : List Entry) :
    review check_e74a124d20f1_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e74a124d20f1_15 x :=
  witness _ _
example : tests check_e74a124d20f1_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助做好湿地公园保护工作，指导村、社区依法将湿地公园保护纳入村规民约。
乡镇和街道职责
-/
def check_593cb5228a2f_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好湿地公园保护工作，指导村、社区依法将湿地公园保护纳入村规民约", false⟩
theorem rule_593cb5228a2f_4 (xs : List Entry) :
    review check_593cb5228a2f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_593cb5228a2f_4 x :=
  witness _ _
example : tests check_593cb5228a2f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第九条（节选）　任何单位和个人不得擅自损毁、破坏、改变、移动标志和界标。
普遍禁止
-/
def check_593cb5228a2f_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自损毁、破坏、改变、移动标志和界标", true⟩
theorem rule_593cb5228a2f_9 (xs : List Entry) :
    review check_593cb5228a2f_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_593cb5228a2f_9 x :=
  witness _ _
example : tests check_593cb5228a2f_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第十三条（节选）　任何单位和个人不得破坏候鸟栖息和觅食环境。
普遍禁止
-/
def check_593cb5228a2f_13 : Rule := ⟨.publicActors, "任何单位和个人", "破坏候鸟栖息和觅食环境", true⟩
theorem rule_593cb5228a2f_13 (xs : List Entry) :
    review check_593cb5228a2f_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_593cb5228a2f_13 x :=
  witness _ _
example : tests check_593cb5228a2f_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
