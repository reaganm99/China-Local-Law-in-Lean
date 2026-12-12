import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第十一条（节选）　市、县（市、区）人民政府应当创新城市综合管理运行服务机制，通过开展政府与社会资本合作，采取政府购买服务等方式，推进环境卫生作业、市政设施维护、园林绿化管养等公共服务社会化和市场化。
层级履行核对
-/
def check_43dd72750018_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "创新城市综合管理运行服务机制，通过开展政府与社会资本合作，采取政府购买服务等方式，推进环境卫生作业、市政设施维护、园林绿化管养等公共服务社会化和市场化"⟩
theorem rule_43dd72750018_11 (e : Evidence) :
    review check_43dd72750018_11 e = .differentLevel ↔
    (e check_43dd72750018_11).area = .yes ∧ ∃ k, (e check_43dd72750018_11).category = some k ∧
      k ∉ check_43dd72750018_11.named := other_level_iff check_43dd72750018_11 e
example : tests check_43dd72750018_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当有计划地规划和建设专业市场，引导从事车辆销售、修理、清洗和夜市排档等经营者归行入市。
层级履行核对
-/
def check_43dd72750018_29 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "有计划地规划和建设专业市场，引导从事车辆销售、修理、清洗和夜市排档等经营者归行入市"⟩
theorem rule_43dd72750018_29 (e : Evidence) :
    review check_43dd72750018_29 e = .differentLevel ↔
    (e check_43dd72750018_29).area = .yes ∧ ∃ k, (e check_43dd72750018_29).category = some k ∧
      k ∉ check_43dd72750018_29.named := other_level_iff check_43dd72750018_29 e
example : tests check_43dd72750018_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第七条（节选）　市、县（市、区）人民政府应当对在城市绿化工作中成绩显著的单位和个人给予褒扬激励。
层级履行核对
-/
def check_9a0586dae762_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在城市绿化工作中成绩显著的单位和个人给予褒扬激励"⟩
theorem rule_9a0586dae762_7 (e : Evidence) :
    review check_9a0586dae762_7 e = .differentLevel ↔
    (e check_9a0586dae762_7).area = .yes ∧ ∃ k, (e check_9a0586dae762_7).category = some k ∧
      k ∉ check_9a0586dae762_7.named := other_level_iff check_9a0586dae762_7 e
example : tests check_9a0586dae762_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当制定措施推动府澴河流域工业项目进入工业集聚区，从源头上加强对工业废水排放的控制。
层级履行核对
-/
def check_8876d6ab3c17_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定措施推动府澴河流域工业项目进入工业集聚区，从源头上加强对工业废水排放的控制"⟩
theorem rule_8876d6ab3c17_24 (e : Evidence) :
    review check_8876d6ab3c17_24 e = .differentLevel ↔
    (e check_8876d6ab3c17_24).area = .yes ∧ ∃ k, (e check_8876d6ab3c17_24).category = some k ∧
      k ∉ check_8876d6ab3c17_24.named := other_level_iff check_8876d6ab3c17_24 e
example : tests check_8876d6ab3c17_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当科学规划，合理布局，建设完善与文明行为促进有关的道路交通、环境卫生、文化体育、应急救援、公益宣传等公共服务设施，加强日常检查和维护管理，保持设施完好并能正常使用。
层级履行核对
-/
def check_f8042fac423a_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "科学规划，合理布局，建设完善与文明行为促进有关的道路交通、环境卫生、文化体育、应急救援、公益宣传等公共服务设施，加强日常检查和维护管理，保持设施完好并能正常使用"⟩
theorem rule_f8042fac423a_21 (e : Evidence) :
    review check_f8042fac423a_21 e = .differentLevel ↔
    (e check_f8042fac423a_21).area = .yes ∧ ∃ k, (e check_f8042fac423a_21).category = some k ∧
      k ∉ check_f8042fac423a_21.named := other_level_iff check_f8042fac423a_21 e
example : tests check_f8042fac423a_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当通过报刊、广播、电视、网络等媒体，加强海绵城市科普宣传，引导单位和个人积极参与海绵城市建设管理。
层级履行核对
-/
def check_f565945dc484_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "通过报刊、广播、电视、网络等媒体，加强海绵城市科普宣传，引导单位和个人积极参与海绵城市建设管理"⟩
theorem rule_f565945dc484_6 (e : Evidence) :
    review check_f565945dc484_6 e = .differentLevel ↔
    (e check_f565945dc484_6).area = .yes ∧ ∃ k, (e check_f565945dc484_6).category = some k ∧
      k ∉ check_f565945dc484_6.named := other_level_iff check_f565945dc484_6 e
example : tests check_f565945dc484_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当将海绵城市建设理念落实到城市规划建设管理全过程，尊重自然地形地貌、植被土壤和水体形态，注重保护和修复河湖、湿地、坑塘等自然调蓄空间，构建城市良性水循环系统。
层级履行核对
-/
def check_f565945dc484_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "将海绵城市建设理念落实到城市规划建设管理全过程，尊重自然地形地貌、植被土壤和水体形态，注重保护和修复河湖、湿地、坑塘等自然调蓄空间，构建城市良性水循环系统"⟩
theorem rule_f565945dc484_7 (e : Evidence) :
    review check_f565945dc484_7 e = .differentLevel ↔
    (e check_f565945dc484_7).area = .yes ∧ ∃ k, (e check_f565945dc484_7).category = some k ∧
      k ∉ check_f565945dc484_7.named := other_level_iff check_f565945dc484_7 e
example : tests check_f565945dc484_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第九条（节选）　市、县（市、区）人民政府应当根据本行政区域经济社会发展需要和水资源开发利用现状，组织编制饮用水水源保护专项规划，对饮用水水源及相关工程建设进行统筹规划。
层级履行核对
-/
def check_0e4efea901d2_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据本行政区域经济社会发展需要和水资源开发利用现状，组织编制饮用水水源保护专项规划，对饮用水水源及相关工程建设进行统筹规划"⟩
theorem rule_0e4efea901d2_9 (e : Evidence) :
    review check_0e4efea901d2_9 e = .differentLevel ↔
    (e check_0e4efea901d2_9).area = .yes ∧ ∃ k, (e check_0e4efea901d2_9).category = some k ∧
      k ∉ check_0e4efea901d2_9.named := other_level_iff check_0e4efea901d2_9 e
example : tests check_0e4efea901d2_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当对饮用水水源保护工作实行目标责任制和考核评价制度，督促检查本级人民政府有关部门和下一级人民政府履行饮用水水源保护职责。
层级履行核对
-/
def check_0e4efea901d2_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对饮用水水源保护工作实行目标责任制和考核评价制度，督促检查本级人民政府有关部门和下一级人民政府履行饮用水水源保护职责"⟩
theorem rule_0e4efea901d2_28 (e : Evidence) :
    review check_0e4efea901d2_28 e = .differentLevel ↔
    (e check_0e4efea901d2_28).area = .yes ∧ ∃ k, (e check_0e4efea901d2_28).category = some k ∧
      k ∉ check_0e4efea901d2_28.named := other_level_iff check_0e4efea901d2_28 e
example : tests check_0e4efea901d2_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
