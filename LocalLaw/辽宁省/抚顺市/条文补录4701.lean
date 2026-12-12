import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门应当利用各种媒体加强旅游宣传，向国内外推介本行政区域的自然景观、人文景观、民俗风情等，开拓旅游客源市场。
层级履行核对
-/
def check_81282ad65c31_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "利用各种媒体加强旅游宣传，向国内外推介本行政区域的自然景观、人文景观、民俗风情等，开拓旅游客源市场"⟩
theorem rule_81282ad65c31_15 (e : Evidence) :
    review check_81282ad65c31_15 e = .differentLevel ↔
    (e check_81282ad65c31_15).area = .yes ∧ ∃ k, (e check_81282ad65c31_15).category = some k ∧
      k ∉ check_81282ad65c31_15.named := other_level_iff check_81282ad65c31_15 e
example : tests check_81282ad65c31_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第二十九条（节选）　市、县人民政府应当根据经济社会发展需要，按照城市公共交通规划，将城市公共交通发展资金纳入本级预算管理，用于城市公共交通基础设施建设、弥补政策性亏损、补贴车辆设备购置等。
层级履行核对
-/
def check_3b5b6e0a5ba0_29 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "根据经济社会发展需要，按照城市公共交通规划，将城市公共交通发展资金纳入本级预算管理，用于城市公共交通基础设施建设、弥补政策性亏损、补贴车辆设备购置等"⟩
theorem rule_3b5b6e0a5ba0_29 (e : Evidence) :
    review check_3b5b6e0a5ba0_29 e = .differentLevel ↔
    (e check_3b5b6e0a5ba0_29).area = .yes ∧ ∃ k, (e check_3b5b6e0a5ba0_29).category = some k ∧
      k ∉ check_3b5b6e0a5ba0_29.named := other_level_iff check_3b5b6e0a5ba0_29 e
example : tests check_3b5b6e0a5ba0_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文节选
第三条（节选）　市、县（区）人民政府负责本行政区域内堆场扬尘污染防治工作，制定堆场扬尘污染防治规划。
层级职责核对
-/
def check_b6e44c453ae2_3 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域内堆场扬尘污染防治工作，制定堆场扬尘污染防治规划"⟩
theorem rule_b6e44c453ae2_3 (e : Evidence) :
    review check_b6e44c453ae2_3 e = .differentLevel ↔
    (e check_b6e44c453ae2_3).area = .yes ∧ ∃ k, (e check_b6e44c453ae2_3).category = some k ∧
      k ∉ check_b6e44c453ae2_3.named := other_level_iff check_b6e44c453ae2_3 e
example : tests check_b6e44c453ae2_3 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第八条（节选）　市、县（区）人民政府应当按照先规划后建设的原则，依据排水规划，合理确定排水与污水处理设施建设标准，统筹安排管网、泵站、污水处理厂以及污泥处理处置、再生水利用、雨水调蓄和排放等排水与污水处理设施建设和改造。
层级履行核对
-/
def check_dab99ad0a425_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照先规划后建设的原则，依据排水规划，合理确定排水与污水处理设施建设标准，统筹安排管网、泵站、污水处理厂以及污泥处理处置、再生水利用、雨水调蓄和排放等排水与污水处理设施建设和改造"⟩
theorem rule_dab99ad0a425_8 (e : Evidence) :
    review check_dab99ad0a425_8 e = .differentLevel ↔
    (e check_dab99ad0a425_8).area = .yes ∧ ∃ k, (e check_dab99ad0a425_8).category = some k ∧
      k ∉ check_dab99ad0a425_8.named := other_level_iff check_dab99ad0a425_8 e
example : tests check_dab99ad0a425_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第二十条（节选）　市、县（区）人民政府负责本行政区域的国土绿化与生态修复，根据森林资源保护发展目标，统筹开展城乡国土绿化和山水林田湖草沙系统治理。
层级职责核对
-/
def check_6de4a3562e15_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域的国土绿化与生态修复，根据森林资源保护发展目标，统筹开展城乡国土绿化和山水林田湖草沙系统治理"⟩
theorem rule_6de4a3562e15_20 (e : Evidence) :
    review check_6de4a3562e15_20 e = .differentLevel ↔
    (e check_6de4a3562e15_20).area = .yes ∧ ∃ k, (e check_6de4a3562e15_20).category = some k ∧
      k ∉ check_6de4a3562e15_20.named := other_level_iff check_6de4a3562e15_20 e
example : tests check_6de4a3562e15_20 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第六条（节选）　市、县（区）人民政府负责本行政区域内红色资源保护利用工作，将红色资源保护利用纳入本级国民经济和社会发展规划、国土空间规划、文旅发展中长期规划等有关规划。
层级职责核对
-/
def check_b828ce1a951d_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域内红色资源保护利用工作，将红色资源保护利用纳入本级国民经济和社会发展规划、国土空间规划、文旅发展中长期规划等有关规划"⟩
theorem rule_b828ce1a951d_6 (e : Evidence) :
    review check_b828ce1a951d_6 e = .differentLevel ↔
    (e check_b828ce1a951d_6).area = .yes ∧ ∃ k, (e check_b828ce1a951d_6).category = some k ∧
      k ∉ check_b828ce1a951d_6.named := other_level_iff check_b828ce1a951d_6 e
example : tests check_b828ce1a951d_6 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第十六条（节选）　市、县（区）人民政府应当为生活困难的老年人开展多种形式的救助活动。
层级履行核对
-/
def check_1d737ae02982_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "为生活困难的老年人开展多种形式的救助活动"⟩
theorem rule_1d737ae02982_16 (e : Evidence) :
    review check_1d737ae02982_16 e = .differentLevel ↔
    (e check_1d737ae02982_16).area = .yes ∧ ∃ k, (e check_1d737ae02982_16).category = some k ∧
      k ∉ check_1d737ae02982_16.named := other_level_iff check_1d737ae02982_16 e
example : tests check_1d737ae02982_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第二十五条（节选）　市、县（区）人民政府应当对社会团体、企业事业单位和个人投资或者捐资兴办养老服务机构等社会养老公益事业给予相应的优惠政策。
层级履行核对
-/
def check_1d737ae02982_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对社会团体、企业事业单位和个人投资或者捐资兴办养老服务机构等社会养老公益事业给予相应的优惠政策"⟩
theorem rule_1d737ae02982_25 (e : Evidence) :
    review check_1d737ae02982_25 e = .differentLevel ↔
    (e check_1d737ae02982_25).area = .yes ∧ ∃ k, (e check_1d737ae02982_25).category = some k ∧
      k ∉ check_1d737ae02982_25.named := other_level_iff check_1d737ae02982_25 e
example : tests check_1d737ae02982_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
