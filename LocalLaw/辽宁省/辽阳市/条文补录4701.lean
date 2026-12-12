import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第十二条（节选）　市、县（市）区人民政府应当每五年向社会公布一次本级文物保护单位名录。
层级履行核对
-/
def check_43395950b01d_12 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "每五年向社会公布一次本级文物保护单位名录"⟩
theorem rule_43395950b01d_12 (e : Evidence) :
    review check_43395950b01d_12 e = .differentLevel ↔
    (e check_43395950b01d_12).area = .yes ∧ ∃ k, (e check_43395950b01d_12).category = some k ∧
      k ∉ check_43395950b01d_12.named := other_level_iff check_43395950b01d_12 e
example : tests check_43395950b01d_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第十三条（节选）　市、县（市）区人民政府应当在文物保护单位核定公布之日起一年内，依法对文物保护单位划定保护范围和建设控制地带，制作标志，建立记录档案，并通过政务信息平台向社会公开，接受社会监督。
层级履行核对
-/
def check_43395950b01d_13 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在文物保护单位核定公布之日起一年内，依法对文物保护单位划定保护范围和建设控制地带，制作标志，建立记录档案，并通过政务信息平台向社会公开，接受社会监督"⟩
theorem rule_43395950b01d_13 (e : Evidence) :
    review check_43395950b01d_13 e = .differentLevel ↔
    (e check_43395950b01d_13).area = .yes ∧ ∃ k, (e check_43395950b01d_13).category = some k ∧
      k ∉ check_43395950b01d_13.named := other_level_iff check_43395950b01d_13 e
example : tests check_43395950b01d_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第十九条（节选）　市、县（市）区人民政府及其有关部门应当把优化营商环境工作纳入绩效考核之中，将优化营商环境考核结果纳入领导干部考核内容，作为对各地区、各部门、各单位及其负责人奖励的主要依据。
层级履行核对
-/
def check_f0533ce8fba7_19 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "把优化营商环境工作纳入绩效考核之中，将优化营商环境考核结果纳入领导干部考核内容，作为对各地区、各部门、各单位及其负责人奖励的主要依据"⟩
theorem rule_f0533ce8fba7_19 (e : Evidence) :
    review check_f0533ce8fba7_19 e = .differentLevel ↔
    (e check_f0533ce8fba7_19).area = .yes ∧ ∃ k, (e check_f0533ce8fba7_19).category = some k ∧
      k ∉ check_f0533ce8fba7_19.named := other_level_iff check_f0533ce8fba7_19 e
example : tests check_f0533ce8fba7_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第三十五条（节选）　市、县（市、区）人民政府及其有关部门应当支持和引导民营经济组织完善法人治理结构、规范股东行为、强化内部监督，实现治理规范、合规经营。
层级履行核对
-/
def check_ff4d8589746a_35 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "支持和引导民营经济组织完善法人治理结构、规范股东行为、强化内部监督，实现治理规范、合规经营"⟩
theorem rule_ff4d8589746a_35 (e : Evidence) :
    review check_ff4d8589746a_35 e = .differentLevel ↔
    (e check_ff4d8589746a_35).area = .yes ∧ ∃ k, (e check_ff4d8589746a_35).category = some k ∧
      k ∉ check_ff4d8589746a_35.named := other_level_iff check_ff4d8589746a_35 e
example : tests check_ff4d8589746a_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第九条（节选）　市、县（市）区人民政府应当积极推动生活垃圾分类宣传教育工作。
层级履行核对
-/
def check_83e6d764a761_9 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "积极推动生活垃圾分类宣传教育工作"⟩
theorem rule_83e6d764a761_9 (e : Evidence) :
    review check_83e6d764a761_9 e = .differentLevel ↔
    (e check_83e6d764a761_9).area = .yes ∧ ∃ k, (e check_83e6d764a761_9).category = some k ∧
      k ∉ check_83e6d764a761_9.named := other_level_iff check_83e6d764a761_9 e
example : tests check_83e6d764a761_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
