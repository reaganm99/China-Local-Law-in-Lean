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

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第三十一条（节选）　乡（镇）人民政府、街道办事处应当开展对历史建筑的日常消防安全巡查。
乡镇和街道职责
-/
def check_1df13cb0f7ea_31 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "开展对历史建筑的日常消防安全巡查", false⟩
theorem rule_1df13cb0f7ea_31 (xs : List Entry) :
    review check_1df13cb0f7ea_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1df13cb0f7ea_31 x :=
  witness _ _
example : tests check_1df13cb0f7ea_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第十二条（节选）　村（居）民委员会应当协助做好城市管理工作，组织、动员本区域单位和居民参与城市管理活动，发现并报告城市管理中存在的问题。
村居委员会职责
-/
def check_b173d151d448_12 : Rule := ⟨.committees, "村（居）民委员会", "协助做好城市管理工作，组织、动员本区域单位和居民参与城市管理活动，发现并报告城市管理中存在的问题", false⟩
theorem rule_b173d151d448_12 (xs : List Entry) :
    review check_b173d151d448_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b173d151d448_12 x :=
  witness _ _
example : tests check_b173d151d448_12 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上饶市婺源传统风貌保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
原文节选
第四条（节选）　村（居）民委员会应当协助做好婺源传统风貌保护和传承工作，结合当地实际推动在村规民约中约定婺源传统风貌保护措施。
村居委员会职责
-/
def check_fb85eb19f931_4 : Rule := ⟨.committees, "村（居）民委员会", "协助做好婺源传统风貌保护和传承工作，结合当地实际推动在村规民约中约定婺源传统风貌保护措施", false⟩
theorem rule_fb85eb19f931_4 (xs : List Entry) :
    review check_fb85eb19f931_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fb85eb19f931_4 x :=
  witness _ _
example : tests check_fb85eb19f931_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合相关部门做好辖区内的燃气安全管理工作。
乡镇和街道职责
-/
def check_b5f1390bb0a3_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合相关部门做好辖区内的燃气安全管理工作", false⟩
theorem rule_b5f1390bb0a3_4 (xs : List Entry) :
    review check_b5f1390bb0a3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5f1390bb0a3_4 x :=
  witness _ _
example : tests check_b5f1390bb0a3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合做好辖区内的矿区生态修复与利用工作。
乡镇和街道职责
-/
def check_b3860ac16f17_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好辖区内的矿区生态修复与利用工作", false⟩
theorem rule_b3860ac16f17_4 (xs : List Entry) :
    review check_b3860ac16f17_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3860ac16f17_4 x :=
  witness _ _
example : tests check_b3860ac16f17_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
