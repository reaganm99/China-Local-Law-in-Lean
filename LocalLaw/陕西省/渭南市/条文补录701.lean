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

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第二十四条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_6bd8705c5241_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_6bd8705c5241_24 (xs : List Entry) :
    review check_6bd8705c5241_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6bd8705c5241_24 x :=
  witness _ _
example : tests check_6bd8705c5241_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第十四条（节选）　任何单位和个人不得擅自设置、移动、掩埋、涂改或者损毁保护标志。
普遍禁止
-/
def check_fa2fa2b150d9_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、掩埋、涂改或者损毁保护标志", true⟩
theorem rule_fa2fa2b150d9_14 (xs : List Entry) :
    review check_fa2fa2b150d9_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa2fa2b150d9_14 x :=
  witness _ _
example : tests check_fa2fa2b150d9_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第二十八条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_8710586137b1_28 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_8710586137b1_28 (xs : List Entry) :
    review check_8710586137b1_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8710586137b1_28 x :=
  witness _ _
example : tests check_8710586137b1_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第五条（节选）　村（居）民委员会应当协助当地人民政府和有关主管部门依法做好饮用水水源地保护相关工作，把饮用水水源地保护纳入村规民约或者居民公约，开展宣传教育。
村居委员会职责
-/
def check_a51a1a7c7a97_5 : Rule := ⟨.committees, "村（居）民委员会", "协助当地人民政府和有关主管部门依法做好饮用水水源地保护相关工作，把饮用水水源地保护纳入村规民约或者居民公约，开展宣传教育", false⟩
theorem rule_a51a1a7c7a97_5 (xs : List Entry) :
    review check_a51a1a7c7a97_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a51a1a7c7a97_5 x :=
  witness _ _
example : tests check_a51a1a7c7a97_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第十四条（节选）　任何单位和个人不得擅自移动、拆除、损毁魏长城保护标识、隔离设施和警示标志。
普遍禁止
-/
def check_96824477e22c_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、拆除、损毁魏长城保护标识、隔离设施和警示标志", true⟩
theorem rule_96824477e22c_14 (xs : List Entry) :
    review check_96824477e22c_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_96824477e22c_14 x :=
  witness _ _
example : tests check_96824477e22c_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
