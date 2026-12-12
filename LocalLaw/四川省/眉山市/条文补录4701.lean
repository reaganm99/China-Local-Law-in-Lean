import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第十二条（节选）　市、县（区）人民政府及其有关部门应当优化市场主体开办流程。
层级履行核对
-/
def check_3d593e3ad18e_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "优化市场主体开办流程"⟩
theorem rule_3d593e3ad18e_12 (e : Evidence) :
    review check_3d593e3ad18e_12 e = .differentLevel ↔
    (e check_3d593e3ad18e_12).area = .yes ∧ ∃ k, (e check_3d593e3ad18e_12).category = some k ∧
      k ∉ check_3d593e3ad18e_12.named := other_level_iff check_3d593e3ad18e_12 e
example : tests check_3d593e3ad18e_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第三十八条（节选）　市、县（区）人民政府及其有关部门应当依托政府信箱、12345政务服务便民热线等渠道，建立健全线上线下企业投诉快速响应机制。
层级履行核对
-/
def check_3d593e3ad18e_38 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "依托政府信箱、12345政务服务便民热线等渠道，建立健全线上线下企业投诉快速响应机制"⟩
theorem rule_3d593e3ad18e_38 (e : Evidence) :
    review check_3d593e3ad18e_38 e = .differentLevel ↔
    (e check_3d593e3ad18e_38).area = .yes ∧ ∃ k, (e check_3d593e3ad18e_38).category = some k ∧
      k ∉ check_3d593e3ad18e_38.named := other_level_iff check_3d593e3ad18e_38 e
example : tests check_3d593e3ad18e_38 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第二十四条（节选）　市、县人民政府应当按照绿地系统专项规划依法划定、公布城市绿线，保护绿地。
层级履行核对
-/
def check_adfa622165bf_24 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "按照绿地系统专项规划依法划定、公布城市绿线，保护绿地"⟩
theorem rule_adfa622165bf_24 (e : Evidence) :
    review check_adfa622165bf_24 e = .differentLevel ↔
    (e check_adfa622165bf_24).area = .yes ∧ ∃ k, (e check_adfa622165bf_24).category = some k ∧
      k ∉ check_adfa622165bf_24.named := other_level_iff check_adfa622165bf_24 e
example : tests check_adfa622165bf_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第二十五条（节选）　市、县人民政府应当按照城市水系专项规划依法划定、公布城市蓝线，保护水体。
层级履行核对
-/
def check_adfa622165bf_25 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "按照城市水系专项规划依法划定、公布城市蓝线，保护水体"⟩
theorem rule_adfa622165bf_25 (e : Evidence) :
    review check_adfa622165bf_25 e = .differentLevel ↔
    (e check_adfa622165bf_25).area = .yes ∧ ∃ k, (e check_adfa622165bf_25).category = some k ∧
      k ∉ check_adfa622165bf_25.named := other_level_iff check_adfa622165bf_25 e
example : tests check_adfa622165bf_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第十三条（节选）　市人民政府商务主管部门负责统一制定餐饮服务业发展规划，建立行业管理制度，指导餐饮服务协会加强行业自律，大力推广油烟污染防治技术。
层级职责核对
-/
def check_5ab7482024a3_13 : Rule :=
  ⟨"市人民政府", [.city], (some "商务主管部门"), false, .assignment, "统一制定餐饮服务业发展规划，建立行业管理制度，指导餐饮服务协会加强行业自律，大力推广油烟污染防治技术"⟩
theorem rule_5ab7482024a3_13 (e : Evidence) :
    review check_5ab7482024a3_13 e = .differentLevel ↔
    (e check_5ab7482024a3_13).area = .yes ∧ ∃ k, (e check_5ab7482024a3_13).category = some k ∧
      k ∉ check_5ab7482024a3_13.named := other_level_iff check_5ab7482024a3_13 e
example : tests check_5ab7482024a3_13 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第二十二条（节选）　市、县（区）人民政府可以根据本地区大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。
层级权限核对
-/
def check_5ab7482024a3_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "根据本地区大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域"⟩
theorem rule_5ab7482024a3_22 (e : Evidence) :
    review check_5ab7482024a3_22 e = .differentLevel ↔
    (e check_5ab7482024a3_22).area = .yes ∧ ∃ k, (e check_5ab7482024a3_22).category = some k ∧
      k ∉ check_5ab7482024a3_22.named := other_level_iff check_5ab7482024a3_22 e
example : tests check_5ab7482024a3_22 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第三十五条（节选）　市人民政府应当根据大气环境质量改善目标制定管控保障方案。
层级履行核对
-/
def check_5ab7482024a3_35 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "根据大气环境质量改善目标制定管控保障方案"⟩
theorem rule_5ab7482024a3_35 (e : Evidence) :
    review check_5ab7482024a3_35 e = .differentLevel ↔
    (e check_5ab7482024a3_35).area = .yes ∧ ∃ k, (e check_5ab7482024a3_35).category = some k ∧
      k ∉ check_5ab7482024a3_35.named := other_level_iff check_5ab7482024a3_35 e
example : tests check_5ab7482024a3_35 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
