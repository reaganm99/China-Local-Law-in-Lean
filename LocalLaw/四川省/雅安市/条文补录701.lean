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

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当负责做好辖区内文明行为促进工作。
乡镇和街道职责
-/
def check_b9cd9e1204d7_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "负责做好辖区内文明行为促进工作", false⟩
theorem rule_b9cd9e1204d7_7 (xs : List Entry) :
    review check_b9cd9e1204d7_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9cd9e1204d7_7 x :=
  witness _ _
example : tests check_b9cd9e1204d7_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《雅安市电动车停放充电消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当依法履行消防工作职责，协助相关部门和单位做好辖区内电动车停放、充电消防安全管理工作，指导、支持和帮助村（居）民委员会开展相关工作。
乡镇和街道职责
-/
def check_8a7b007d5b76_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依法履行消防工作职责，协助相关部门和单位做好辖区内电动车停放、充电消防安全管理工作，指导、支持和帮助村（居）民委员会开展相关工作", false⟩
theorem rule_8a7b007d5b76_3 (xs : List Entry) :
    review check_8a7b007d5b76_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a7b007d5b76_3 x :=
  witness _ _
example : tests check_8a7b007d5b76_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第十四条（节选）　任何单位和个人不得损毁、涂改或者擅自移动地理界标、警示标志和隔离设施。
普遍禁止
-/
def check_8eb83104e554_14 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动地理界标、警示标志和隔离设施", true⟩
theorem rule_8eb83104e554_14 (xs : List Entry) :
    review check_8eb83104e554_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8eb83104e554_14 x :=
  witness _ _
example : tests check_8eb83104e554_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
