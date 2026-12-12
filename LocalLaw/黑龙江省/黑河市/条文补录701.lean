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

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内反餐饮浪费相关工作。
乡镇和街道职责
-/
def check_4bab1cb1801d_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内反餐饮浪费相关工作", false⟩
theorem rule_4bab1cb1801d_4 (xs : List Entry) :
    review check_4bab1cb1801d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bab1cb1801d_4 x :=
  witness _ _
example : tests check_4bab1cb1801d_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第七条（节选）　村民委员会、居民委员会应当将反餐饮浪费纳入村规民约、居民公约，协助有关部门做好反餐饮浪费工作。
村居委员会职责
-/
def check_4bab1cb1801d_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "将反餐饮浪费纳入村规民约、居民公约，协助有关部门做好反餐饮浪费工作", false⟩
theorem rule_4bab1cb1801d_7 (xs : List Entry) :
    review check_4bab1cb1801d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bab1cb1801d_7 x :=
  witness _ _
example : tests check_4bab1cb1801d_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合有关部门做好本辖区内寒区试车产业服务相关工作。
乡镇和街道职责
-/
def check_886aef6abb1e_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合有关部门做好本辖区内寒区试车产业服务相关工作", false⟩
theorem rule_886aef6abb1e_4 (xs : List Entry) :
    review check_886aef6abb1e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_886aef6abb1e_4 x :=
  witness _ _
example : tests check_886aef6abb1e_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当做好本辖区文明行为促进工作。
乡镇和街道职责
-/
def check_b6d9d8eb846f_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区文明行为促进工作", false⟩
theorem rule_b6d9d8eb846f_6 (xs : List Entry) :
    review check_b6d9d8eb846f_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b6d9d8eb846f_6 x :=
  witness _ _
example : tests check_b6d9d8eb846f_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第十六条（节选）　任何单位和个人不得阻碍网格员依法开展工作或者对网格员进行威胁、侮辱、殴打等行为。
普遍禁止
-/
def check_0b076f2f1946_16 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍网格员依法开展工作或者对网格员进行威胁、侮辱、殴打等行为", true⟩
theorem rule_0b076f2f1946_16 (xs : List Entry) :
    review check_0b076f2f1946_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b076f2f1946_16 x :=
  witness _ _
example : tests check_0b076f2f1946_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内饮用水水源保护相关工作。
乡镇和街道职责
-/
def check_a86f8e2c5bfa_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内饮用水水源保护相关工作", false⟩
theorem rule_a86f8e2c5bfa_4 (xs : List Entry) :
    review check_a86f8e2c5bfa_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a86f8e2c5bfa_4 x :=
  witness _ _
example : tests check_a86f8e2c5bfa_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
