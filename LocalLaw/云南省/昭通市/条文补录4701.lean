import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第十六条（节选）　市、县（市、区）人民政府应当结合城市更新改造工程，加强住宅区公共设施无障碍改造，重点对坡道、楼梯、电梯、扶手等公共建筑节点进行改造。
层级履行核对
-/
def check_0acd04453aeb_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合城市更新改造工程，加强住宅区公共设施无障碍改造，重点对坡道、楼梯、电梯、扶手等公共建筑节点进行改造"⟩
theorem rule_0acd04453aeb_16 (e : Evidence) :
    review check_0acd04453aeb_16 e = .differentLevel ↔
    (e check_0acd04453aeb_16).area = .yes ∧ ∃ k, (e check_0acd04453aeb_16).category = some k ∧
      k ∉ check_0acd04453aeb_16.named := other_level_iff check_0acd04453aeb_16 e
example : tests check_0acd04453aeb_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当对符合条件的养老机构，按照国家有关规定给予建设补助、运营补贴、税收优惠和行政事业性收费减免。
层级履行核对
-/
def check_0acd04453aeb_39 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对符合条件的养老机构，按照国家有关规定给予建设补助、运营补贴、税收优惠和行政事业性收费减免"⟩
theorem rule_0acd04453aeb_39 (e : Evidence) :
    review check_0acd04453aeb_39 e = .differentLevel ↔
    (e check_0acd04453aeb_39).area = .yes ∧ ∃ k, (e check_0acd04453aeb_39).category = some k ∧
      k ∉ check_0acd04453aeb_39.named := other_level_iff check_0acd04453aeb_39 e
example : tests check_0acd04453aeb_39 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当建立健全老年教育网络，鼓励社会力量兴办老年大学或者多形式参与老年教育，将老年教育服务延伸到社区（村），方便老年人就近学习，为老年人提供线上线下相结合的教育服务。
层级履行核对
-/
def check_0acd04453aeb_44 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立健全老年教育网络，鼓励社会力量兴办老年大学或者多形式参与老年教育，将老年教育服务延伸到社区（村），方便老年人就近学习，为老年人提供线上线下相结合的教育服务"⟩
theorem rule_0acd04453aeb_44 (e : Evidence) :
    review check_0acd04453aeb_44 e = .differentLevel ↔
    (e check_0acd04453aeb_44).area = .yes ∧ ∃ k, (e check_0acd04453aeb_44).category = some k ∧
      k ∉ check_0acd04453aeb_44.named := other_level_iff check_0acd04453aeb_44 e
example : tests check_0acd04453aeb_44 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第十一条（节选）　县（市、区）人民政府应当组织编制城市河道整治年度计划。
层级履行核对
-/
def check_92702e30a3cb_11 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "组织编制城市河道整治年度计划"⟩
theorem rule_92702e30a3cb_11 (e : Evidence) :
    review check_92702e30a3cb_11 e = .differentLevel ↔
    (e check_92702e30a3cb_11).area = .yes ∧ ∃ k, (e check_92702e30a3cb_11).category = some k ∧
      k ∉ check_92702e30a3cb_11.named := other_level_iff check_92702e30a3cb_11 e
example : tests check_92702e30a3cb_11 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第八条（节选）　市、县（市、区）人民政府负责本行政区域内扬尘污染防治工作，组织制定扬尘污染防治方案和配套政策措施，建立扬尘污染防治统筹协调、长效管理和资金投入保障机制，并将扬尘污染防治工作纳入环境保护目标责任制考核。
层级职责核对
-/
def check_fa9499f38c15_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内扬尘污染防治工作，组织制定扬尘污染防治方案和配套政策措施，建立扬尘污染防治统筹协调、长效管理和资金投入保障机制，并将扬尘污染防治工作纳入环境保护目标责任制考核"⟩
theorem rule_fa9499f38c15_8 (e : Evidence) :
    review check_fa9499f38c15_8 e = .differentLevel ↔
    (e check_fa9499f38c15_8).area = .yes ∧ ∃ k, (e check_fa9499f38c15_8).category = some k ∧
      k ∉ check_fa9499f38c15_8.named := other_level_iff check_fa9499f38c15_8 e
example : tests check_fa9499f38c15_8 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
