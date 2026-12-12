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

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第五条（节选）　村民委员会、居民委员会应当协助做好居家养老服务工作。
村居委员会职责
-/
def check_3ac151d1dd43_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好居家养老服务工作", false⟩
theorem rule_3ac151d1dd43_5 (xs : List Entry) :
    review check_3ac151d1dd43_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ac151d1dd43_5 x :=
  witness _ _
example : tests check_3ac151d1dd43_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第四条（节选）　村（居）民委员会应当加强文明行为宣传引导，协助有关单位开展文明行为促进工作。
村居委员会职责
-/
def check_b46706248e9c_4 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传引导，协助有关单位开展文明行为促进工作", false⟩
theorem rule_b46706248e9c_4 (xs : List Entry) :
    review check_b46706248e9c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b46706248e9c_4 x :=
  witness _ _
example : tests check_b46706248e9c_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第十一条（节选）　任何单位和个人不得擅自设置、移动、涂污、损毁纪念标识或者保护标识。
普遍禁止
-/
def check_d47625cdd606_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂污、损毁纪念标识或者保护标识", true⟩
theorem rule_d47625cdd606_11 (xs : List Entry) :
    review check_d47625cdd606_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d47625cdd606_11 x :=
  witness _ _
example : tests check_d47625cdd606_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
