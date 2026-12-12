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

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第六条（节选）　居（村）民委员会应当协助街道办事处、乡镇人民政府做好物业管理相关具体工作，指导和协助设立业主大会和选举业主委员会（物业管理委员会）、协助指导和监督业主大会和业主委员会（物业管理委员会）依法履行职责，协助调解物业纠纷。
村居委员会职责
-/
def check_60b93c32470a_6 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、乡镇人民政府做好物业管理相关具体工作，指导和协助设立业主大会和选举业主委员会（物业管理委员会）、协助指导和监督业主大会和业主委员会（物业管理委员会）依法履行职责，协助调解物业纠纷", false⟩
theorem rule_60b93c32470a_6 (xs : List Entry) :
    review check_60b93c32470a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60b93c32470a_6 x :=
  witness _ _
example : tests check_60b93c32470a_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第二十九条（节选）　任何单位和个人不得干预房屋征收评估、鉴定活动。
普遍禁止
-/
def check_bd5c2bb2fe08_29 : Rule := ⟨.publicActors, "任何单位和个人", "干预房屋征收评估、鉴定活动", true⟩
theorem rule_bd5c2bb2fe08_29 (xs : List Entry) :
    review check_bd5c2bb2fe08_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd5c2bb2fe08_29 x :=
  witness _ _
example : tests check_bd5c2bb2fe08_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《通化市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好本区域内的文明祭祀工作。
乡镇和街道职责
-/
def check_be7af8d17656_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本区域内的文明祭祀工作", false⟩
theorem rule_be7af8d17656_5 (xs : List Entry) :
    review check_be7af8d17656_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be7af8d17656_5 x :=
  witness _ _
example : tests check_be7af8d17656_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第二十一条（节选）　任何单位和个人不得擅自倾倒、堆放、弃置、遗撒污泥。
普遍禁止
-/
def check_8f5c0d76b74b_21 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、弃置、遗撒污泥", true⟩
theorem rule_8f5c0d76b74b_21 (xs : List Entry) :
    review check_8f5c0d76b74b_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8f5c0d76b74b_21 x :=
  witness _ _
example : tests check_8f5c0d76b74b_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
