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

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照市、县（区）精神文明建设指导委员会的要求，推进本辖区文明行为促进工作的具体落实。
乡镇和街道职责
-/
def check_7db97db6278d_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照市、县（区）精神文明建设指导委员会的要求，推进本辖区文明行为促进工作的具体落实", false⟩
theorem rule_7db97db6278d_5 (xs : List Entry) :
    review check_7db97db6278d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7db97db6278d_5 x :=
  witness _ _
example : tests check_7db97db6278d_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当依法做好残疾人社会保障工作，支持、指导村（居）民委员会参与残疾人工作。
乡镇和街道职责
-/
def check_4df25df5a7c3_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依法做好残疾人社会保障工作，支持、指导村（居）民委员会参与残疾人工作", false⟩
theorem rule_4df25df5a7c3_4 (xs : List Entry) :
    review check_4df25df5a7c3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4df25df5a7c3_4 x :=
  witness _ _
example : tests check_4df25df5a7c3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
