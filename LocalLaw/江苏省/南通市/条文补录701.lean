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

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第五条（节选）　居（村）民委员会应当协助街道办事处（镇人民政府）做好物业管理的相关工作。
村居委员会职责
-/
def check_2af68e9d832a_5 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处（镇人民政府）做好物业管理的相关工作", false⟩
theorem rule_2af68e9d832a_5 (xs : List Entry) :
    review check_2af68e9d832a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2af68e9d832a_5 x :=
  witness _ _
example : tests check_2af68e9d832a_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第四条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织功能和优势，协助做好养老服务工作。
村居委员会职责
-/
def check_0b0128ef2a8e_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织功能和优势，协助做好养老服务工作", false⟩
theorem rule_0b0128ef2a8e_4 (xs : List Entry) :
    review check_0b0128ef2a8e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b0128ef2a8e_4 x :=
  witness _ _
example : tests check_0b0128ef2a8e_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第二十二条（节选）　任何单位和个人不得擅自设立建筑垃圾贮存、利用、处置场所。
普遍禁止
-/
def check_3024b1473153_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设立建筑垃圾贮存、利用、处置场所", true⟩
theorem rule_3024b1473153_22 (xs : List Entry) :
    review check_3024b1473153_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3024b1473153_22 x :=
  witness _ _
example : tests check_3024b1473153_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第六条（节选）　村民委员会、居民委员会应当加强文明行为的宣传、教育和引导，推动将文明行为要求纳入村规民约、居民公约，协助做好文明行为促进工作。
村居委员会职责
-/
def check_1aff33edb91e_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强文明行为的宣传、教育和引导，推动将文明行为要求纳入村规民约、居民公约，协助做好文明行为促进工作", false⟩
theorem rule_1aff33edb91e_6 (xs : List Entry) :
    review check_1aff33edb91e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1aff33edb91e_6 x :=
  witness _ _
example : tests check_1aff33edb91e_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第十条（节选）　任何单位和个人不得擅自移动、损毁、掩盖界桩和标识牌。
普遍禁止
-/
def check_39f3af7ad3ce_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁、掩盖界桩和标识牌", true⟩
theorem rule_39f3af7ad3ce_10 (xs : List Entry) :
    review check_39f3af7ad3ce_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39f3af7ad3ce_10 x :=
  witness _ _
example : tests check_39f3af7ad3ce_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
