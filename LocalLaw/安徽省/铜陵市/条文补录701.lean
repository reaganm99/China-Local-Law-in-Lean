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

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助有关行政管理部门做好住宅电梯安全监督管理工作。
乡镇和街道职责
-/
def check_4863eca0bb04_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关行政管理部门做好住宅电梯安全监督管理工作", false⟩
theorem rule_4863eca0bb04_3 (xs : List Entry) :
    review check_4863eca0bb04_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4863eca0bb04_3 x :=
  witness _ _
example : tests check_4863eca0bb04_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第二十五条（节选）　任何单位和个人都不得擅自占用城市绿化用地。
普遍禁止
-/
def check_118ab32d3244_25 : Rule := ⟨.publicActors, "任何单位和个人都", "擅自占用城市绿化用地", true⟩
theorem rule_118ab32d3244_25 (xs : List Entry) :
    review check_118ab32d3244_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_118ab32d3244_25 x :=
  witness _ _
example : tests check_118ab32d3244_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第五条（节选）　村民委员会、居民委员会应当协助开展扬尘污染防治工作。
村居委员会职责
-/
def check_94eb813a40e6_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助开展扬尘污染防治工作", false⟩
theorem rule_94eb813a40e6_5 (xs : List Entry) :
    review check_94eb813a40e6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94eb813a40e6_5 x :=
  witness _ _
example : tests check_94eb813a40e6_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第五条（节选）　居民委员会、村民委员会应当协助开展文明行为促进工作。
村居委员会职责
-/
def check_96e99a09e514_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助开展文明行为促进工作", false⟩
theorem rule_96e99a09e514_5 (xs : List Entry) :
    review check_96e99a09e514_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_96e99a09e514_5 x :=
  witness _ _
example : tests check_96e99a09e514_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第八条（节选）　居民委员会、村民委员会应当协助做好生活垃圾源头减量和分类投放的宣传教育，引导居民、村民将生活垃圾源头减量和分类投放行为规范纳入居民公约、村规民约。
村居委员会职责
-/
def check_31ab88d00845_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助做好生活垃圾源头减量和分类投放的宣传教育，引导居民、村民将生活垃圾源头减量和分类投放行为规范纳入居民公约、村规民约", false⟩
theorem rule_31ab88d00845_8 (xs : List Entry) :
    review check_31ab88d00845_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31ab88d00845_8 x :=
  witness _ _
example : tests check_31ab88d00845_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
