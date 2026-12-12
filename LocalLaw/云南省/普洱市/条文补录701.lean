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

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处应当设立、运营综合养老服务中心，提供全托、日托和上门服务等综合性养老服务。
乡镇和街道职责
-/
def check_0e62bd00764a_13 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "设立、运营综合养老服务中心，提供全托、日托和上门服务等综合性养老服务", false⟩
theorem rule_0e62bd00764a_13 (xs : List Entry) :
    review check_0e62bd00764a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e62bd00764a_13 x :=
  witness _ _
example : tests check_0e62bd00764a_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照县（区）人民政府及有关部门的要求，推进本辖区内文明行为促进工作的具体落实。
乡镇和街道职责
-/
def check_0e8aec98c0c4_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照县（区）人民政府及有关部门的要求，推进本辖区内文明行为促进工作的具体落实", false⟩
theorem rule_0e8aec98c0c4_6 (xs : List Entry) :
    review check_0e8aec98c0c4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e8aec98c0c4_6 x :=
  witness _ _
example : tests check_0e8aec98c0c4_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处应当建立物业管理联席会议制度，适时组织召开物业管理联席会议。
乡镇和街道职责
-/
def check_445492ab2ce7_33 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立物业管理联席会议制度，适时组织召开物业管理联席会议", false⟩
theorem rule_445492ab2ce7_33 (xs : List Entry) :
    review check_445492ab2ce7_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_445492ab2ce7_33 x :=
  witness _ _
example : tests check_445492ab2ce7_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
