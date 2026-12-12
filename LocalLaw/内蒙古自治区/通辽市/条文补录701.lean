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

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第三条（节选）　任何单位和个人应当增强节约用水意识，爱护城市供水设施。
普遍义务
-/
def check_4b196dc35cd1_3 : Rule := ⟨.publicActors, "任何单位和个人", "增强节约用水意识，爱护城市供水设施", false⟩
theorem rule_4b196dc35cd1_3 (xs : List Entry) :
    review check_4b196dc35cd1_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b196dc35cd1_3 x :=
  witness _ _
example : tests check_4b196dc35cd1_3 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第三十一条（节选）　任何组织和个人都应当开展灭鼠、灭蝇、灭蚊、灭蟑螂等工作，并进行无害化处理。
普遍义务
-/
def check_a49dbf7bc2f6_31 : Rule := ⟨.publicActors, "任何组织和个人都", "开展灭鼠、灭蝇、灭蚊、灭蟑螂等工作，并进行无害化处理", false⟩
theorem rule_a49dbf7bc2f6_31 (xs : List Entry) :
    review check_a49dbf7bc2f6_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a49dbf7bc2f6_31 x :=
  witness _ _
example : tests check_a49dbf7bc2f6_31 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第四十二条（节选）　任何组织和个人不得随意倾倒、抛撒或者堆放建筑垃圾。
普遍禁止
-/
def check_a49dbf7bc2f6_42 : Rule := ⟨.publicActors, "任何组织和个人", "随意倾倒、抛撒或者堆放建筑垃圾", true⟩
theorem rule_a49dbf7bc2f6_42 (xs : List Entry) :
    review check_a49dbf7bc2f6_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a49dbf7bc2f6_42 x :=
  witness _ _
example : tests check_a49dbf7bc2f6_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第十五条（节选）　任何单位和个人不得在非排水功能的井口使用排水标识井盖。
普遍禁止
-/
def check_b81ffa0b4bf9_15 : Rule := ⟨.publicActors, "任何单位和个人", "在非排水功能的井口使用排水标识井盖", true⟩
theorem rule_b81ffa0b4bf9_15 (xs : List Entry) :
    review check_b81ffa0b4bf9_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b81ffa0b4bf9_15 x :=
  witness _ _
example : tests check_b81ffa0b4bf9_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
