import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第七条（节选）　市、县（市）区人民政府及有关部门应当逐步建立统一、公开的信用信息服务平台，
办理程度核对
-/
def check_f0533ce8fba7_7 : Rule := ⟨"市、县（市）区人民政府及有关部门", .quality, "逐步", "建立统一、公开的信用信息服务平台"⟩
theorem rule_f0533ce8fba7_7 (e : Evidence) :
    review check_f0533ce8fba7_7 e = .met ↔ fulfilled check_f0533ce8fba7_7 e :=
  met_iff check_f0533ce8fba7_7 e
example : tests check_f0533ce8fba7_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第六条（节选）　市、县（市）、区人民政府应当积极推进城市市容和环境卫生事业的改革，
办理程度核对
-/
def check_3e34c64940f9_6 : Rule := ⟨"市、县（市）、区人民政府", .quality, "积极", "推进城市市容和环境卫生事业的改革"⟩
theorem rule_3e34c64940f9_6 (e : Evidence) :
    review check_3e34c64940f9_6 e = .met ↔ fulfilled check_3e34c64940f9_6 e :=
  met_iff check_3e34c64940f9_6 e
example : tests check_3e34c64940f9_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第十一条（节选）　市、县（市）区人民政府教育督导机构，应当依法对幼儿园布局规划落实、普惠性幼儿园建设、学前教育经费保障、幼儿园保育教育、幼儿园教师合法权益等情况进行督导。
行动合法性核对
-/
def check_fc7537a5f477_11 : Rule := ⟨"市、县（市）区人民政府教育督导机构，", .lawful, "依法", "对幼儿园布局规划落实、普惠性幼儿园建设、学前教育经费保障、幼儿园保育教育、幼儿园教师合法权益等情况进行督导"⟩
theorem rule_fc7537a5f477_11 (e : Evidence) :
    review check_fc7537a5f477_11 e = .met ↔ fulfilled check_fc7537a5f477_11 e :=
  met_iff check_fc7537a5f477_11 e
example : tests check_fc7537a5f477_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第六条（节选）　国家机关、基层自治组织、企业事业单位和社会组织应当积极参与文明行为促进工作。
办理程度核对
-/
def check_94b247d91894_6 : Rule := ⟨"国家机关、基层自治组织、企业事业单位和社会组织", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_94b247d91894_6 (e : Evidence) :
    review check_94b247d91894_6 e = .met ↔ fulfilled check_94b247d91894_6 e :=
  met_iff check_94b247d91894_6 e
example : tests check_94b247d91894_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第八条（节选）　市、县（市、区）人民政府组织编制国土空间规划和其他有关规划时，应当充分考虑促进旅游发展需要，
办理程度核对
-/
def check_a1555adecda5_8 : Rule := ⟨"市、县（市、区）人民政府组织编制国土空间规划和其他有关规划时，", .quality, "充分", "考虑促进旅游发展需要"⟩
theorem rule_a1555adecda5_8 (e : Evidence) :
    review check_a1555adecda5_8 e = .met ↔ fulfilled check_a1555adecda5_8 e :=
  met_iff check_a1555adecda5_8 e
example : tests check_a1555adecda5_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第二十七条（节选）　监察机关和司法机关在履职过程中，需要对涉案民营经济组织及其相关人员采取留置或强制措施的，应当严格履行法定程序，
办理程度核对
-/
def check_ff4d8589746a_27 : Rule := ⟨"监察机关和司法机关在履职过程中，需要对涉案民营经济组织及其相关人员采取留置或强制措施的，", .quality, "严格", "履行法定程序"⟩
theorem rule_ff4d8589746a_27 (e : Evidence) :
    review check_ff4d8589746a_27 e = .met ↔ fulfilled check_ff4d8589746a_27 e :=
  met_iff check_ff4d8589746a_27 e
example : tests check_ff4d8589746a_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
