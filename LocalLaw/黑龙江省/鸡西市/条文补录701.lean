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

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当结合本地实际，组织协调居（村）民委员会做好本辖区流浪犬的控制和处置，防止疫病传播。
乡镇和街道职责
-/
def check_703164445cdc_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "结合本地实际，组织协调居（村）民委员会做好本辖区流浪犬的控制和处置，防止疫病传播", false⟩
theorem rule_703164445cdc_6 (xs : List Entry) :
    review check_703164445cdc_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_703164445cdc_6 x :=
  witness _ _
example : tests check_703164445cdc_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照上级人民政府和精神文明建设指导委员会办事机构要求，做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_f006f1565eb7_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照上级人民政府和精神文明建设指导委员会办事机构要求，做好本辖区内的文明行为促进工作", false⟩
theorem rule_f006f1565eb7_4 (xs : List Entry) :
    review check_f006f1565eb7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f006f1565eb7_4 x :=
  witness _ _
example : tests check_f006f1565eb7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当督促本辖区内相关单位和个人做好煤矸石污染环境防治工作，及时发现、制止和配合查处煤矸石污染环境违法行为。
乡镇和街道职责
-/
def check_4ebd1e790f6a_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "督促本辖区内相关单位和个人做好煤矸石污染环境防治工作，及时发现、制止和配合查处煤矸石污染环境违法行为", false⟩
theorem rule_4ebd1e790f6a_5 (xs : List Entry) :
    review check_4ebd1e790f6a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ebd1e790f6a_5 x :=
  witness _ _
example : tests check_4ebd1e790f6a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当加强对本行政区域内生产经营单位防御雷电灾害安全状况的监督检查，协助上级人民政府有关部门依法履行防御雷电灾害监督管理职责。
乡镇和街道职责
-/
def check_b8e60fc5a8aa_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对本行政区域内生产经营单位防御雷电灾害安全状况的监督检查，协助上级人民政府有关部门依法履行防御雷电灾害监督管理职责", false⟩
theorem rule_b8e60fc5a8aa_4 (xs : List Entry) :
    review check_b8e60fc5a8aa_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8e60fc5a8aa_4 x :=
  witness _ _
example : tests check_b8e60fc5a8aa_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
