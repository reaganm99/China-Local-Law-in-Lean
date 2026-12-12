import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第六十条（节选）　市、县（市、区）人民政府劳动和社会保障行政部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题。
层级履行核对
-/
def check_441b8cf717e2_60 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "劳动和社会保障行政部门"), false, .duty, "会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题"⟩
theorem rule_441b8cf717e2_60 (e : Evidence) :
    review check_441b8cf717e2_60 e = .differentLevel ↔
    (e check_441b8cf717e2_60).area = .yes ∧ ∃ k, (e check_441b8cf717e2_60).category = some k ∧
      k ∉ check_441b8cf717e2_60.named := other_level_iff check_441b8cf717e2_60 e
example : tests check_441b8cf717e2_60 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当安排福利彩票和体育彩票的公益金用于资助老年、残疾、孤寡、贫困妇女的公益事业和支持开展妇女文体活动。
层级履行核对
-/
def check_579dbfe4c4c3_29 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "安排福利彩票和体育彩票的公益金用于资助老年、残疾、孤寡、贫困妇女的公益事业和支持开展妇女文体活动"⟩
theorem rule_579dbfe4c4c3_29 (e : Evidence) :
    review check_579dbfe4c4c3_29 e = .differentLevel ↔
    (e check_579dbfe4c4c3_29).area = .yes ∧ ∃ k, (e check_579dbfe4c4c3_29).category = some k ∧
      k ∉ check_579dbfe4c4c3_29.named := other_level_iff check_579dbfe4c4c3_29 e
example : tests check_579dbfe4c4c3_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第五条（节选）　市、县（市、区）人民政府应当自文物保护单位公布之日起一年内划定公布同级文物保护单位的保护范围，做出标志说明，建立记录档案，设置专门机构或者指定专人负责管理。
层级履行核对
-/
def check_6c4074b13540_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "自文物保护单位公布之日起一年内划定公布同级文物保护单位的保护范围，做出标志说明，建立记录档案，设置专门机构或者指定专人负责管理"⟩
theorem rule_6c4074b13540_5 (e : Evidence) :
    review check_6c4074b13540_5 e = .differentLevel ↔
    (e check_6c4074b13540_5).area = .yes ∧ ∃ k, (e check_6c4074b13540_5).category = some k ∧
      k ∉ check_6c4074b13540_5.named := other_level_iff check_6c4074b13540_5 e
example : tests check_6c4074b13540_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第六条（节选）　市、县（市、区）人民政府应当实行水土保持工作目标责任制和年度考核奖惩制度。
层级履行核对
-/
def check_3c9b7394c1ce_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "实行水土保持工作目标责任制和年度考核奖惩制度"⟩
theorem rule_3c9b7394c1ce_6 (e : Evidence) :
    review check_3c9b7394c1ce_6 e = .differentLevel ↔
    (e check_3c9b7394c1ce_6).area = .yes ∧ ∃ k, (e check_3c9b7394c1ce_6).category = some k ∧
      k ∉ check_3c9b7394c1ce_6.named := other_level_iff check_3c9b7394c1ce_6 e
example : tests check_3c9b7394c1ce_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第四条（节选）　市、县（市、区）人民政府应当将水土保持规划纳入国民经济和社会发展计划，安排专项资金并组织实施，定期向同级人民代表大会或者其常务委员会报告水土保持工作。
层级履行核对
-/
def check_6dd2040e348e_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将水土保持规划纳入国民经济和社会发展计划，安排专项资金并组织实施，定期向同级人民代表大会或者其常务委员会报告水土保持工作"⟩
theorem rule_6dd2040e348e_4 (e : Evidence) :
    review check_6dd2040e348e_4 e = .differentLevel ↔
    (e check_6dd2040e348e_4).area = .yes ∧ ∃ k, (e check_6dd2040e348e_4).category = some k ∧
      k ∉ check_6dd2040e348e_4.named := other_level_iff check_6dd2040e348e_4 e
example : tests check_6dd2040e348e_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第三条（节选）　市、县（市、区）人民政府应当将防震减灾工作作为重要职责，加强领导，建立健全地震工作机构和防震减灾工作机制,完善防震减灾联席会议制度，及时研究、协调和解决防震减灾工作中遇到的重大问题；
层级履行核对
-/
def check_6130f85cc416_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将防震减灾工作作为重要职责，加强领导，建立健全地震工作机构和防震减灾工作机制,完善防震减灾联席会议制度，及时研究、协调和解决防震减灾工作中遇到的重大问题"⟩
theorem rule_6130f85cc416_3 (e : Evidence) :
    review check_6130f85cc416_3 e = .differentLevel ↔
    (e check_6130f85cc416_3).area = .yes ∧ ∃ k, (e check_6130f85cc416_3).category = some k ∧
      k ∉ check_6130f85cc416_3.named := other_level_iff check_6130f85cc416_3 e
example : tests check_6130f85cc416_3 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
