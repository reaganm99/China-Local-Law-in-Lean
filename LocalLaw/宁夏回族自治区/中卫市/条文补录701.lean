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

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助配合相关部门做好养犬管理工作，开展依法、文明养犬及狂犬病防治知识的宣传教育。
乡镇和街道职责
-/
def check_b8e19ce71264_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助配合相关部门做好养犬管理工作，开展依法、文明养犬及狂犬病防治知识的宣传教育", false⟩
theorem rule_b8e19ce71264_5 (xs : List Entry) :
    review check_b8e19ce71264_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8e19ce71264_5 x :=
  witness _ _
example : tests check_b8e19ce71264_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第五条（节选）　村（居）民委员会应当协助开展文明行为促进相关工作。
村居委员会职责
-/
def check_3f5cbf1f075b_5 : Rule := ⟨.committees, "村（居）民委员会", "协助开展文明行为促进相关工作", false⟩
theorem rule_3f5cbf1f075b_5 (xs : List Entry) :
    review check_3f5cbf1f075b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f5cbf1f075b_5 x :=
  witness _ _
example : tests check_3f5cbf1f075b_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第十二条（节选）　任何单位和个人不得擅自修改或者调整经批准的湿地保护规划。
普遍禁止
-/
def check_cbccb66906a4_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自修改或者调整经批准的湿地保护规划", true⟩
theorem rule_cbccb66906a4_12 (xs : List Entry) :
    review check_cbccb66906a4_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cbccb66906a4_12 x :=
  witness _ _
example : tests check_cbccb66906a4_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
