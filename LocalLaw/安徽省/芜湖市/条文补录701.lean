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

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文节选
第十八条（节选）　各级人民政府应当推进农村户用卫生厕所建设和改造，逐步扩大厕所粪污无害化处理和资源化利用覆盖面。
各级职责
-/
def check_01d12d6e9bbe_18 : Rule := ⟨.localLevels, "各级人民政府", "推进农村户用卫生厕所建设和改造，逐步扩大厕所粪污无害化处理和资源化利用覆盖面", false⟩
theorem rule_01d12d6e9bbe_18 (xs : List Entry) :
    review check_01d12d6e9bbe_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01d12d6e9bbe_18 x :=
  witness _ _
example : tests check_01d12d6e9bbe_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第五条（节选）　居民委员会、村民委员会应当协助各级人民政府做好瓶装燃气管理工作。
村居委员会职责
-/
def check_ad0bf28ba75d_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助各级人民政府做好瓶装燃气管理工作", false⟩
theorem rule_ad0bf28ba75d_5 (xs : List Entry) :
    review check_ad0bf28ba75d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad0bf28ba75d_5 x :=
  witness _ _
example : tests check_ad0bf28ba75d_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第四条（节选）　村民委员会、居民委员会应当配合镇人民政府和街道办事处做好生活垃圾源头减量和分类投放的组织、动员、宣传、指导工作。
村居委员会职责
-/
def check_2488ea1ba969_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "配合镇人民政府和街道办事处做好生活垃圾源头减量和分类投放的组织、动员、宣传、指导工作", false⟩
theorem rule_2488ea1ba969_4 (xs : List Entry) :
    review check_2488ea1ba969_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2488ea1ba969_4 x :=
  witness _ _
example : tests check_2488ea1ba969_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第十条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_2488ea1ba969_10 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_2488ea1ba969_10 (xs : List Entry) :
    review check_2488ea1ba969_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2488ea1ba969_10 x :=
  witness _ _
example : tests check_2488ea1ba969_10 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
