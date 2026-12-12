import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第四条（节选）　市、县（市）区人民政府住房和城乡建设主管部门负责本行政区域内物业管理活动的监督管理工作，城市管理综合执法部门按照有关规定对违反物业管理法律、法规、规章的有关行为行使行政处罚权。
层级职责核对
-/
def check_e0f78c6b535f_4 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "住房和城乡建设主管部门"), false, .assignment, "本行政区域内物业管理活动的监督管理工作，城市管理综合执法部门按照有关规定对违反物业管理法律、法规、规章的有关行为行使行政处罚权"⟩
theorem rule_e0f78c6b535f_4 (e : Evidence) :
    review check_e0f78c6b535f_4 e = .differentLevel ↔
    (e check_e0f78c6b535f_4).area = .yes ∧ ∃ k, (e check_e0f78c6b535f_4).category = some k ∧
      k ∉ check_e0f78c6b535f_4.named := other_level_iff check_e0f78c6b535f_4 e
example : tests check_e0f78c6b535f_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第二十二条（节选）　市、县（市）人民政府住房和城乡建设主管部门应当建立并组织实施物业服务诚信评价制度，根据物业服务合同履行、投诉处理和日常检查等情况，对物业服务人实行等级评定，采取相应的激励或者惩戒措施；
层级履行核对
-/
def check_e0f78c6b535f_22 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], (some "住房和城乡建设主管部门"), false, .duty, "建立并组织实施物业服务诚信评价制度，根据物业服务合同履行、投诉处理和日常检查等情况，对物业服务人实行等级评定，采取相应的激励或者惩戒措施"⟩
theorem rule_e0f78c6b535f_22 (e : Evidence) :
    review check_e0f78c6b535f_22 e = .differentLevel ↔
    (e check_e0f78c6b535f_22).area = .yes ∧ ∃ k, (e check_e0f78c6b535f_22).category = some k ∧
      k ∉ check_e0f78c6b535f_22.named := other_level_iff check_e0f78c6b535f_22 e
example : tests check_e0f78c6b535f_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第三十二条（节选）　市、县（市）区人民政府应当完善环境卫生、公共秩序、交通出行、文化体育等公共服务设施，为践行文明行为提供保障。
层级履行核对
-/
def check_dddb7f1c173c_32 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "完善环境卫生、公共秩序、交通出行、文化体育等公共服务设施，为践行文明行为提供保障"⟩
theorem rule_dddb7f1c173c_32 (e : Evidence) :
    review check_dddb7f1c173c_32 e = .differentLevel ↔
    (e check_dddb7f1c173c_32).area = .yes ∧ ∃ k, (e check_dddb7f1c173c_32).category = some k ∧
      k ∉ check_dddb7f1c173c_32.named := other_level_iff check_dddb7f1c173c_32 e
example : tests check_dddb7f1c173c_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第十四条（节选）　市、县级人民政府文化行政主管部门应当在名录公布之日起一年内，完成不可移动红色文化遗存保护标志的设置。
层级履行核对
-/
def check_a2f0d393d55a_14 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "文化行政主管部门"), false, .duty, "在名录公布之日起一年内，完成不可移动红色文化遗存保护标志的设置"⟩
theorem rule_a2f0d393d55a_14 (e : Evidence) :
    review check_a2f0d393d55a_14 e = .differentLevel ↔
    (e check_a2f0d393d55a_14).area = .yes ∧ ∃ k, (e check_a2f0d393d55a_14).category = some k ∧
      k ∉ check_a2f0d393d55a_14.named := other_level_iff check_a2f0d393d55a_14 e
example : tests check_a2f0d393d55a_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第三十一条（节选）　市、县级人民政府应当立足本地红色文化遗存，打造红色文化品牌，建设多元传播平台，开展对外交流与合作，提高红色文化的认知度和影响力。
层级履行核对
-/
def check_a2f0d393d55a_31 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "立足本地红色文化遗存，打造红色文化品牌，建设多元传播平台，开展对外交流与合作，提高红色文化的认知度和影响力"⟩
theorem rule_a2f0d393d55a_31 (e : Evidence) :
    review check_a2f0d393d55a_31 e = .differentLevel ↔
    (e check_a2f0d393d55a_31).area = .yes ∧ ∃ k, (e check_a2f0d393d55a_31).category = some k ∧
      k ∉ check_a2f0d393d55a_31.named := other_level_iff check_a2f0d393d55a_31 e
example : tests check_a2f0d393d55a_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
