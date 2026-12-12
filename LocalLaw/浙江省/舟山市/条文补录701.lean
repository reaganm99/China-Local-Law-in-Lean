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

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照规定职责落实促进行业发展的政策措施，做好辖区内海岛民宿相关工作。
乡镇和街道职责
-/
def check_2c5f88ec1d8a_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照规定职责落实促进行业发展的政策措施，做好辖区内海岛民宿相关工作", false⟩
theorem rule_2c5f88ec1d8a_4 (xs : List Entry) :
    review check_2c5f88ec1d8a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c5f88ec1d8a_4 x :=
  witness _ _
example : tests check_2c5f88ec1d8a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当履行属地管理职责，配合有关部门做好瓶装燃气运输与配送管理工作。
乡镇和街道职责
-/
def check_d280b65c46e7_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "履行属地管理职责，配合有关部门做好瓶装燃气运输与配送管理工作", false⟩
theorem rule_d280b65c46e7_4 (xs : List Entry) :
    review check_d280b65c46e7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d280b65c46e7_4 x :=
  witness _ _
example : tests check_d280b65c46e7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第六条（节选）　任何单位和个人不得擅自更改、故意损坏瓶装燃气气瓶电子标签。
普遍禁止
-/
def check_d280b65c46e7_6 : Rule := ⟨.publicActors, "任何单位和个人", "擅自更改、故意损坏瓶装燃气气瓶电子标签", true⟩
theorem rule_d280b65c46e7_6 (xs : List Entry) :
    review check_d280b65c46e7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d280b65c46e7_6 x :=
  witness _ _
example : tests check_d280b65c46e7_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助有关部门依法履行电梯安全监督管理职责。
乡镇和街道职责
-/
def check_c08b5b96b71b_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门依法履行电梯安全监督管理职责", false⟩
theorem rule_c08b5b96b71b_4 (xs : List Entry) :
    review check_c08b5b96b71b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c08b5b96b71b_4 x :=
  witness _ _
example : tests check_c08b5b96b71b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第三十七条（节选）　乡镇人民政府、街道办事处应当为专职网格员履行职责办理人身意外伤害保险。
乡镇和街道职责
-/
def check_17ccaf099dbb_37 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "为专职网格员履行职责办理人身意外伤害保险", false⟩
theorem rule_17ccaf099dbb_37 (xs : List Entry) :
    review check_17ccaf099dbb_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_17ccaf099dbb_37 x :=
  witness _ _
example : tests check_17ccaf099dbb_37 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
