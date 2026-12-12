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

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处应当落实乡村清洁违法行为的举报、受理、处理等制度，定期检查巡查，发现问题督促有关单位和个人及时整改。
乡镇和街道职责
-/
def check_27e85ef42534_18 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "落实乡村清洁违法行为的举报、受理、处理等制度，定期检查巡查，发现问题督促有关单位和个人及时整改", false⟩
theorem rule_27e85ef42534_18 (xs : List Entry) :
    review check_27e85ef42534_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27e85ef42534_18 x :=
  witness _ _
example : tests check_27e85ef42534_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处应当设立和运营综合养老服务中心，提供全托、日托和上门服务等综合性养老服务。
乡镇和街道职责
-/
def check_0acd04453aeb_18 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "设立和运营综合养老服务中心，提供全托、日托和上门服务等综合性养老服务", false⟩
theorem rule_0acd04453aeb_18 (xs : List Entry) :
    review check_0acd04453aeb_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0acd04453aeb_18 x :=
  witness _ _
example : tests check_0acd04453aeb_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
