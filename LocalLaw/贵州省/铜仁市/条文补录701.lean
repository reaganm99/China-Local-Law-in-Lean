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

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第十六条（节选）　任何组织和个人不得违反传统村落保护发展规划，改变传统村落内传统建筑原有高度、体量、形态、色彩等建筑风貌。
普遍禁止
-/
def check_04718a3f0212_16 : Rule := ⟨.publicActors, "任何组织和个人", "违反传统村落保护发展规划，改变传统村落内传统建筑原有高度、体量、形态、色彩等建筑风貌", true⟩
theorem rule_04718a3f0212_16 (xs : List Entry) :
    review check_04718a3f0212_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04718a3f0212_16 x :=
  witness _ _
example : tests check_04718a3f0212_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好本辖区内锦江流域生态环境保护规划执行的有关具体工作。
乡镇和街道职责
-/
def check_93fc3bbf704f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内锦江流域生态环境保护规划执行的有关具体工作", false⟩
theorem rule_93fc3bbf704f_5 (xs : List Entry) :
    review check_93fc3bbf704f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93fc3bbf704f_5 x :=
  witness _ _
example : tests check_93fc3bbf704f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第十七条（节选）　任何单位和个人不得擅自变更锦江流域水源涵养林、水土保持林等生态公益林和湿地用途。
普遍禁止
-/
def check_93fc3bbf704f_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更锦江流域水源涵养林、水土保持林等生态公益林和湿地用途", true⟩
theorem rule_93fc3bbf704f_17 (xs : List Entry) :
    review check_93fc3bbf704f_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93fc3bbf704f_17 x :=
  witness _ _
example : tests check_93fc3bbf704f_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
