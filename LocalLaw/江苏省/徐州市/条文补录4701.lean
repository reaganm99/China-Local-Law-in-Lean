import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当遵循保护为主、适度利用的原则，注重保护整体风貌，注重管控商业开发强度，合理增设公共开放空间，采用渐进式微改造的方式统筹推进历史文化名城的合理利用。
层级履行核对
-/
def check_ce53811ab09c_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "遵循保护为主、适度利用的原则，注重保护整体风貌，注重管控商业开发强度，合理增设公共开放空间，采用渐进式微改造的方式统筹推进历史文化名城的合理利用"⟩
theorem rule_ce53811ab09c_38 (e : Evidence) :
    review check_ce53811ab09c_38 e = .differentLevel ↔
    (e check_ce53811ab09c_38).area = .yes ∧ ∃ k, (e check_ce53811ab09c_38).category = some k ∧
      k ∉ check_ce53811ab09c_38.named := other_level_iff check_ce53811ab09c_38 e
example : tests check_ce53811ab09c_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第四十条（节选）　市、县（市、区）人民政府及其相关部门应当将历史文化保护工作融入城市更新和现代生活，统筹处理新城和老城关系，合理确定老城建设密度和强度，探索适应生产生活的历史文化表达方式，构建历史文化展示线路、廊道和网络，推动历史文化遗产成为公众生活元素。
层级履行核对
-/
def check_ce53811ab09c_40 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "相关部门"), true, .duty, "将历史文化保护工作融入城市更新和现代生活，统筹处理新城和老城关系，合理确定老城建设密度和强度，探索适应生产生活的历史文化表达方式，构建历史文化展示线路、廊道和网络，推动历史文化遗产成为公众生活元素"⟩
theorem rule_ce53811ab09c_40 (e : Evidence) :
    review check_ce53811ab09c_40 e = .differentLevel ↔
    (e check_ce53811ab09c_40).area = .yes ∧ ∃ k, (e check_ce53811ab09c_40).category = some k ∧
      k ∉ check_ce53811ab09c_40.named := other_level_iff check_ce53811ab09c_40 e
example : tests check_ce53811ab09c_40 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第三十四条（节选）　市、县（市、区）人民政府安全生产委员会应当指导、协调本地区安全生产工作，分析、研究、解决安全生产工作中的重大问题。
层级履行核对
-/
def check_5de143724a26_34 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "安全生产委员会"), false, .duty, "指导、协调本地区安全生产工作，分析、研究、解决安全生产工作中的重大问题"⟩
theorem rule_5de143724a26_34 (e : Evidence) :
    review check_5de143724a26_34 e = .differentLevel ↔
    (e check_5de143724a26_34).area = .yes ∧ ∃ k, (e check_5de143724a26_34).category = some k ∧
      k ∉ check_5de143724a26_34.named := other_level_iff check_5de143724a26_34 e
example : tests check_5de143724a26_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当因地制宜，创造条件为快递从业人员提供休息场所和车辆充电等配套服务，营造社会关心关爱快递从业人员的良好氛围。
层级履行核对
-/
def check_6d93102ff9e3_46 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "因地制宜，创造条件为快递从业人员提供休息场所和车辆充电等配套服务，营造社会关心关爱快递从业人员的良好氛围"⟩
theorem rule_6d93102ff9e3_46 (e : Evidence) :
    review check_6d93102ff9e3_46 e = .differentLevel ↔
    (e check_6d93102ff9e3_46).area = .yes ∧ ∃ k, (e check_6d93102ff9e3_46).category = some k ∧
      k ∉ check_6d93102ff9e3_46.named := other_level_iff check_6d93102ff9e3_46 e
example : tests check_6d93102ff9e3_46 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第四十条（节选）　市、县（市、区）人民政府及其有关部门应当加强与苏皖鲁豫省际交界区域相关城市人民政府及其有关部门的沟通联系，建立健全扬尘污染跨区域治理机制，推动信息共享，开展联合执法，共同做好扬尘污染防治工作。
层级履行核对
-/
def check_daf7360b461e_40 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "加强与苏皖鲁豫省际交界区域相关城市人民政府及其有关部门的沟通联系，建立健全扬尘污染跨区域治理机制，推动信息共享，开展联合执法，共同做好扬尘污染防治工作"⟩
theorem rule_daf7360b461e_40 (e : Evidence) :
    review check_daf7360b461e_40 e = .differentLevel ↔
    (e check_daf7360b461e_40).area = .yes ∧ ∃ k, (e check_daf7360b461e_40).category = some k ∧
      k ∉ check_daf7360b461e_40.named := other_level_iff check_daf7360b461e_40 e
example : tests check_daf7360b461e_40 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第三十条（节选）　市、县（市、区）人民政府应当引导多元主体设立或者参与组建数据企业，开展数据企业认定相关工作。
层级履行核对
-/
def check_bbd1aecc70a7_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "引导多元主体设立或者参与组建数据企业，开展数据企业认定相关工作"⟩
theorem rule_bbd1aecc70a7_30 (e : Evidence) :
    review check_bbd1aecc70a7_30 e = .differentLevel ↔
    (e check_bbd1aecc70a7_30).area = .yes ∧ ∃ k, (e check_bbd1aecc70a7_30).category = some k ∧
      k ∉ check_bbd1aecc70a7_30.named := other_level_iff check_bbd1aecc70a7_30 e
example : tests check_bbd1aecc70a7_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第二十条（节选）　市、县（市）、区人民政府应当对在文明行为促进中做出突出贡献的单位和个人给予表彰奖励。
层级履行核对
-/
def check_ff3fe3fcde9a_20 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在文明行为促进中做出突出贡献的单位和个人给予表彰奖励"⟩
theorem rule_ff3fe3fcde9a_20 (e : Evidence) :
    review check_ff3fe3fcde9a_20 e = .differentLevel ↔
    (e check_ff3fe3fcde9a_20).area = .yes ∧ ∃ k, (e check_ff3fe3fcde9a_20).category = some k ∧
      k ∉ check_ff3fe3fcde9a_20.named := other_level_iff check_ff3fe3fcde9a_20 e
example : tests check_ff3fe3fcde9a_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第十条（节选）　市、县（市）、区人民政府负责组织实施本地区旅游发展规划，并对执行情况进行评估，评估结果向社会公布。
层级职责核对
-/
def check_fd78f67ece92_10 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "组织实施本地区旅游发展规划，并对执行情况进行评估，评估结果向社会公布"⟩
theorem rule_fd78f67ece92_10 (e : Evidence) :
    review check_fd78f67ece92_10 e = .differentLevel ↔
    (e check_fd78f67ece92_10).area = .yes ∧ ∃ k, (e check_fd78f67ece92_10).category = some k ∧
      k ∉ check_fd78f67ece92_10.named := other_level_iff check_fd78f67ece92_10 e
example : tests check_fd78f67ece92_10 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第二十一条（节选）　市、县（市）、区人民政府及其有关部门应当加强与淮海经济区、特大城市以及其他地区的合作，建立完善旅游合作机制，培育区域旅游市场，实现旅游资源共享。
层级履行核对
-/
def check_fd78f67ece92_21 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "加强与淮海经济区、特大城市以及其他地区的合作，建立完善旅游合作机制，培育区域旅游市场，实现旅游资源共享"⟩
theorem rule_fd78f67ece92_21 (e : Evidence) :
    review check_fd78f67ece92_21 e = .differentLevel ↔
    (e check_fd78f67ece92_21).area = .yes ∧ ∃ k, (e check_fd78f67ece92_21).category = some k ∧
      k ∉ check_fd78f67ece92_21.named := other_level_iff check_fd78f67ece92_21 e
example : tests check_fd78f67ece92_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第二十五条（节选）　市、县（市）、区人民政府及其有关部门应当对旅游志愿服务提供必要的指导，保障旅游志愿服务组织为旅游者提供服务与帮助。
层级履行核对
-/
def check_fd78f67ece92_25 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对旅游志愿服务提供必要的指导，保障旅游志愿服务组织为旅游者提供服务与帮助"⟩
theorem rule_fd78f67ece92_25 (e : Evidence) :
    review check_fd78f67ece92_25 e = .differentLevel ↔
    (e check_fd78f67ece92_25).area = .yes ∧ ∃ k, (e check_fd78f67ece92_25).category = some k ∧
      k ∉ check_fd78f67ece92_25.named := other_level_iff check_fd78f67ece92_25 e
example : tests check_fd78f67ece92_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第八条（节选）　市、县（市）、区人民政府应当鼓励和引导社会资本参与景区土地的利用和开发建设。
层级履行核对
-/
def check_60a15d8de365_8 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "鼓励和引导社会资本参与景区土地的利用和开发建设"⟩
theorem rule_60a15d8de365_8 (e : Evidence) :
    review check_60a15d8de365_8 e = .differentLevel ↔
    (e check_60a15d8de365_8).area = .yes ∧ ∃ k, (e check_60a15d8de365_8).category = some k ∧
      k ∉ check_60a15d8de365_8.named := other_level_iff check_60a15d8de365_8 e
example : tests check_60a15d8de365_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第三十八条（节选）　市、县（市）、区人民政府应当合理布局船舶修造、检测等产业，满足船舶修造、维护保养日常需要，引导船舶业向高技术、高效能、绿色低碳方向发展。
层级履行核对
-/
def check_ce61188afabf_38 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "合理布局船舶修造、检测等产业，满足船舶修造、维护保养日常需要，引导船舶业向高技术、高效能、绿色低碳方向发展"⟩
theorem rule_ce61188afabf_38 (e : Evidence) :
    review check_ce61188afabf_38 e = .differentLevel ↔
    (e check_ce61188afabf_38).area = .yes ∧ ∃ k, (e check_ce61188afabf_38).category = some k ∧
      k ∉ check_ce61188afabf_38.named := other_level_iff check_ce61188afabf_38 e
example : tests check_ce61188afabf_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第七条（节选）　市、县（市）、区人民政府应当建立健全河湖管理单位。
层级履行核对
-/
def check_1e49854159e3_7 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立健全河湖管理单位"⟩
theorem rule_1e49854159e3_7 (e : Evidence) :
    review check_1e49854159e3_7 e = .differentLevel ↔
    (e check_1e49854159e3_7).area = .yes ∧ ∃ k, (e check_1e49854159e3_7).category = some k ∧
      k ∉ check_1e49854159e3_7.named := other_level_iff check_1e49854159e3_7 e
example : tests check_1e49854159e3_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第三十七条（节选）　市、县（市）、区人民政府应当根据保障行洪安全、保护河湖生态、保持河湖景观的实际需要，制定和定期调整禁止钓鱼、游泳的河湖名单和区域，并向社会公布。
层级履行核对
-/
def check_1e49854159e3_37 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据保障行洪安全、保护河湖生态、保持河湖景观的实际需要，制定和定期调整禁止钓鱼、游泳的河湖名单和区域，并向社会公布"⟩
theorem rule_1e49854159e3_37 (e : Evidence) :
    review check_1e49854159e3_37 e = .differentLevel ↔
    (e check_1e49854159e3_37).area = .yes ∧ ∃ k, (e check_1e49854159e3_37).category = some k ∧
      k ∉ check_1e49854159e3_37.named := other_level_iff check_1e49854159e3_37 e
example : tests check_1e49854159e3_37 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第二十条（节选）　市、县（市、区）人民政府应当对为老年教育工作做出突出贡献的教学、科研、管理人员以及其他有关单位和个人进行表彰和奖励。
层级履行核对
-/
def check_b254fc823888_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对为老年教育工作做出突出贡献的教学、科研、管理人员以及其他有关单位和个人进行表彰和奖励"⟩
theorem rule_b254fc823888_20 (e : Evidence) :
    review check_b254fc823888_20 e = .differentLevel ↔
    (e check_b254fc823888_20).area = .yes ∧ ∃ k, (e check_b254fc823888_20).category = some k ∧
      k ∉ check_b254fc823888_20.named := other_level_iff check_b254fc823888_20 e
example : tests check_b254fc823888_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第三条（节选）　市人民政府所属工作部门负责本系统的行政执法监督工作，其所属的法制工作机构（以下简称部门法制工作机构）负责本系统的行政执法监督具体工作。
层级职责核对
-/
def check_e3947e19bafc_3 : Rule :=
  ⟨"市人民政府", [.city], (some "所属工作部门"), false, .assignment, "本系统的行政执法监督工作，其所属的法制工作机构（以下简称部门法制工作机构）负责本系统的行政执法监督具体工作"⟩
theorem rule_e3947e19bafc_3 (e : Evidence) :
    review check_e3947e19bafc_3 e = .differentLevel ↔
    (e check_e3947e19bafc_3).area = .yes ∧ ∃ k, (e check_e3947e19bafc_3).category = some k ∧
      k ∉ check_e3947e19bafc_3.named := other_level_iff check_e3947e19bafc_3 e
example : tests check_e3947e19bafc_3 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第十条（节选）　市、县（市）、区人民政府应当在同级预算中安排质量促进专项资金，用于先进质量管理方法推广应用、质量品牌的创建、质量激励、质量监督抽查、计量强制检定、质量基础设施建设、质量研究、质量培训和其他质量促进项目。
层级履行核对
-/
def check_aa4c9ac8c224_10 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在同级预算中安排质量促进专项资金，用于先进质量管理方法推广应用、质量品牌的创建、质量激励、质量监督抽查、计量强制检定、质量基础设施建设、质量研究、质量培训和其他质量促进项目"⟩
theorem rule_aa4c9ac8c224_10 (e : Evidence) :
    review check_aa4c9ac8c224_10 e = .differentLevel ↔
    (e check_aa4c9ac8c224_10).area = .yes ∧ ∃ k, (e check_aa4c9ac8c224_10).category = some k ∧
      k ∉ check_aa4c9ac8c224_10.named := other_level_iff check_aa4c9ac8c224_10 e
example : tests check_aa4c9ac8c224_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
