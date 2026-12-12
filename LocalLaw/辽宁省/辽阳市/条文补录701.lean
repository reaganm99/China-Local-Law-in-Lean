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

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第二十二条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_645ab9e87136_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_645ab9e87136_22 (xs : List Entry) :
    review check_645ab9e87136_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_645ab9e87136_22 x :=
  witness _ _
example : tests check_645ab9e87136_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第二十五条（节选）　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_645ab9e87136_25 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_645ab9e87136_25 (xs : List Entry) :
    review check_645ab9e87136_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_645ab9e87136_25 x :=
  witness _ _
example : tests check_645ab9e87136_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第七条（节选）　任何单位和个人不得擅自将规划的幼儿园建设用地改作他用。
普遍禁止
-/
def check_fc7537a5f477_7 : Rule := ⟨.publicActors, "任何单位和个人", "擅自将规划的幼儿园建设用地改作他用", true⟩
theorem rule_fc7537a5f477_7 (xs : List Entry) :
    review check_fc7537a5f477_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc7537a5f477_7 x :=
  witness _ _
example : tests check_fc7537a5f477_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第五条（节选）　乡(镇)人民政府、街道办事处应当按照上级人民政府和精神文明建设工作指导机构要求，做好本辖区文明行为促进工作。
乡镇和街道职责
-/
def check_94b247d91894_5 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "按照上级人民政府和精神文明建设工作指导机构要求，做好本辖区文明行为促进工作", false⟩
theorem rule_94b247d91894_5 (xs : List Entry) :
    review check_94b247d91894_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94b247d91894_5 x :=
  witness _ _
example : tests check_94b247d91894_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合县（市、区）政府有关部门，做好本行政区域内旅游资源保护利用、旅游产业发展、旅游安全和旅游环境秩序维护等工作。
乡镇和街道职责
-/
def check_a1555adecda5_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合县（市、区）政府有关部门，做好本行政区域内旅游资源保护利用、旅游产业发展、旅游安全和旅游环境秩序维护等工作", false⟩
theorem rule_a1555adecda5_4 (xs : List Entry) :
    review check_a1555adecda5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1555adecda5_4 x :=
  witness _ _
example : tests check_a1555adecda5_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第四条（节选）　各级人民政府应当建立健全联系服务民营经济组织制度，构建亲清新型政商关系，推动政商沟通联系常态化、制度化、规范化。
各级职责
-/
def check_ff4d8589746a_4 : Rule := ⟨.localLevels, "各级人民政府", "建立健全联系服务民营经济组织制度，构建亲清新型政商关系，推动政商沟通联系常态化、制度化、规范化", false⟩
theorem rule_ff4d8589746a_4 (xs : List Entry) :
    review check_ff4d8589746a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff4d8589746a_4 x :=
  witness _ _
example : tests check_ff4d8589746a_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第八条（节选）　居民委员会、村民委员会应当协助街道办事处、乡（镇）人民政府开展生活垃圾分类管理工作，组织、动员、监督辖区内单位和个人开展垃圾分类投放。
村居委员会职责
-/
def check_83e6d764a761_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助街道办事处、乡（镇）人民政府开展生活垃圾分类管理工作，组织、动员、监督辖区内单位和个人开展垃圾分类投放", false⟩
theorem rule_83e6d764a761_8 (xs : List Entry) :
    review check_83e6d764a761_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_83e6d764a761_8 x :=
  witness _ _
example : tests check_83e6d764a761_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
