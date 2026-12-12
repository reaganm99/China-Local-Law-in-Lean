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

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第十条（节选）　任何单位和个人都应当关注学生的人身安全，支持学校做好安全工作。
普遍义务
-/
def check_63f3a9233628_10 : Rule := ⟨.publicActors, "任何单位和个人都", "关注学生的人身安全，支持学校做好安全工作", false⟩
theorem rule_63f3a9233628_10 (xs : List Entry) :
    review check_63f3a9233628_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_63f3a9233628_10 x :=
  witness _ _
example : tests check_63f3a9233628_10 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第六条（节选）　任何组织和个人不得侵犯深圳大运会知识产权。
普遍禁止
-/
def check_dfaa6934c8e3_6 : Rule := ⟨.publicActors, "任何组织和个人", "侵犯深圳大运会知识产权", true⟩
theorem rule_dfaa6934c8e3_6 (xs : List Entry) :
    review check_dfaa6934c8e3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfaa6934c8e3_6 x :=
  witness _ _
example : tests check_dfaa6934c8e3_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
