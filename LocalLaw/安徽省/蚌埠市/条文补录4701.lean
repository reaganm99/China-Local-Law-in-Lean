import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第二十九条（节选）　市、县（区）人民政府应当加强与人民法院、人民检察院沟通协调，综合运用行政和司法手段，通过预算管理、绩效考核、审计监督、责任追究、强制执行等措施，防止和纠正利用优势地位拖欠市场主体账款、拒不履行合同、拒不履行生效判决等行为。
层级履行核对
-/
def check_5888c4d61225_29 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强与人民法院、人民检察院沟通协调，综合运用行政和司法手段，通过预算管理、绩效考核、审计监督、责任追究、强制执行等措施，防止和纠正利用优势地位拖欠市场主体账款、拒不履行合同、拒不履行生效判决等行为"⟩
theorem rule_5888c4d61225_29 (e : Evidence) :
    review check_5888c4d61225_29 e = .differentLevel ↔
    (e check_5888c4d61225_29).area = .yes ∧ ∃ k, (e check_5888c4d61225_29).category = some k ∧
      k ∉ check_5888c4d61225_29.named := other_level_iff check_5888c4d61225_29 e
example : tests check_5888c4d61225_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当围绕智能传感产业链上下游，发挥晶圆制造等带动作用，实施精准招商、产业链招商，促进延链、补链、强链，打造材料装备、研发设计、晶圆制造、封装测试、器件模组、终端应用、检验检测、系统集成等全产业链体系。
层级履行核对
-/
def check_7617de8bee8e_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "围绕智能传感产业链上下游，发挥晶圆制造等带动作用，实施精准招商、产业链招商，促进延链、补链、强链，打造材料装备、研发设计、晶圆制造、封装测试、器件模组、终端应用、检验检测、系统集成等全产业链体系"⟩
theorem rule_7617de8bee8e_7 (e : Evidence) :
    review check_7617de8bee8e_7 e = .differentLevel ↔
    (e check_7617de8bee8e_7).area = .yes ∧ ∃ k, (e check_7617de8bee8e_7).category = some k ∧
      k ∉ check_7617de8bee8e_7.named := other_level_iff check_7617de8bee8e_7 e
example : tests check_7617de8bee8e_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门应当建设或者支持企业、高等院校、科研机构等各类创新主体建设智能传感领域共性技术、关键核心技术等研发平台，概念验证、小试中试、孵化载体等成果转化平台，封装测试、检验检测等公共服务平台，开展研发服务和生产性服务。
层级履行核对
-/
def check_7617de8bee8e_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "建设或者支持企业、高等院校、科研机构等各类创新主体建设智能传感领域共性技术、关键核心技术等研发平台，概念验证、小试中试、孵化载体等成果转化平台，封装测试、检验检测等公共服务平台，开展研发服务和生产性服务"⟩
theorem rule_7617de8bee8e_9 (e : Evidence) :
    review check_7617de8bee8e_9 e = .differentLevel ↔
    (e check_7617de8bee8e_9).area = .yes ∧ ∃ k, (e check_7617de8bee8e_9).category = some k ∧
      k ∉ check_7617de8bee8e_9.named := other_level_iff check_7617de8bee8e_9 e
example : tests check_7617de8bee8e_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第十七条（节选）　市、县（区）人民政府及其有关部门应当营造市场化、法治化、国际化的营商环境，在项目审批备案、土地供应、环境影响评价、基础设施建设等方面依法保障智能传感产业发展。
层级履行核对
-/
def check_7617de8bee8e_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "营造市场化、法治化、国际化的营商环境，在项目审批备案、土地供应、环境影响评价、基础设施建设等方面依法保障智能传感产业发展"⟩
theorem rule_7617de8bee8e_17 (e : Evidence) :
    review check_7617de8bee8e_17 e = .differentLevel ↔
    (e check_7617de8bee8e_17).area = .yes ∧ ∃ k, (e check_7617de8bee8e_17).category = some k ∧
      k ∉ check_7617de8bee8e_17.named := other_level_iff check_7617de8bee8e_17 e
example : tests check_7617de8bee8e_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第四十条（节选）　市、县人民政府应当按照合理布局、方便群众的原则规划和建设公厕。
层级履行核对
-/
def check_06a49b6dc57f_40 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "按照合理布局、方便群众的原则规划和建设公厕"⟩
theorem rule_06a49b6dc57f_40 (e : Evidence) :
    review check_06a49b6dc57f_40 e = .differentLevel ↔
    (e check_06a49b6dc57f_40).area = .yes ∧ ∃ k, (e check_06a49b6dc57f_40).category = some k ∧
      k ∉ check_06a49b6dc57f_40.named := other_level_iff check_06a49b6dc57f_40 e
example : tests check_06a49b6dc57f_40 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第四十五条（节选）　市、县（区）人民政府城市管理行政执法部门负责建设数字化城市管理平台，推进网格管理，及时、准确掌握各类基础信息。
层级职责核对
-/
def check_06a49b6dc57f_45 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "城市管理行政执法部门"), false, .assignment, "建设数字化城市管理平台，推进网格管理，及时、准确掌握各类基础信息"⟩
theorem rule_06a49b6dc57f_45 (e : Evidence) :
    review check_06a49b6dc57f_45 e = .differentLevel ↔
    (e check_06a49b6dc57f_45).area = .yes ∧ ∃ k, (e check_06a49b6dc57f_45).category = some k ∧
      k ∉ check_06a49b6dc57f_45.named := other_level_iff check_06a49b6dc57f_45 e
example : tests check_06a49b6dc57f_45 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第十八条（节选）　市、县、区人民政府可以依托大遗址建立国家考古遗址公园和遗址博物馆，作为具有保护、收藏、科研、教育、参观、游憩等功能的公共场所。
层级权限核对
-/
def check_6d5f6a366d15_18 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .power, "依托大遗址建立国家考古遗址公园和遗址博物馆，作为具有保护、收藏、科研、教育、参观、游憩等功能的公共场所"⟩
theorem rule_6d5f6a366d15_18 (e : Evidence) :
    review check_6d5f6a366d15_18 e = .differentLevel ↔
    (e check_6d5f6a366d15_18).area = .yes ∧ ∃ k, (e check_6d5f6a366d15_18).category = some k ∧
      k ∉ check_6d5f6a366d15_18.named := other_level_iff check_6d5f6a366d15_18 e
example : tests check_6d5f6a366d15_18 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第十条（节选）　市、县（区）人民政府应当科学布局、明确职能，推进养老服务三级中心（站）建设，构建居家养老服务体系。
层级履行核对
-/
def check_6bc60f43a4a2_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "科学布局、明确职能，推进养老服务三级中心（站）建设，构建居家养老服务体系"⟩
theorem rule_6bc60f43a4a2_10 (e : Evidence) :
    review check_6bc60f43a4a2_10 e = .differentLevel ↔
    (e check_6bc60f43a4a2_10).area = .yes ∧ ∃ k, (e check_6bc60f43a4a2_10).category = some k ∧
      k ∉ check_6bc60f43a4a2_10.named := other_level_iff check_6bc60f43a4a2_10 e
example : tests check_6bc60f43a4a2_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第十七条（节选）　市、县、区人民政府文化行政主管部门应当实行保护单位、代表性传承人动态管理制度，定期对保护单位、代表性传承人履行职责或者义务情况进行检查、评估。
层级履行核对
-/
def check_c1217b4f2188_17 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], (some "文化行政主管部门"), false, .duty, "实行保护单位、代表性传承人动态管理制度，定期对保护单位、代表性传承人履行职责或者义务情况进行检查、评估"⟩
theorem rule_c1217b4f2188_17 (e : Evidence) :
    review check_c1217b4f2188_17 e = .differentLevel ↔
    (e check_c1217b4f2188_17).area = .yes ∧ ∃ k, (e check_c1217b4f2188_17).category = some k ∧
      k ∉ check_c1217b4f2188_17.named := other_level_iff check_c1217b4f2188_17 e
example : tests check_c1217b4f2188_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第二十二条（节选）　市、县、区人民政府城乡规划部门应当提炼精选一批凸显地域文化特色的非物质文化遗产经典性元素和标志性符号，纳入城乡规划和城市设计，合理应用于城市公共空间。
层级履行核对
-/
def check_c1217b4f2188_22 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], (some "城乡规划部门"), false, .duty, "提炼精选一批凸显地域文化特色的非物质文化遗产经典性元素和标志性符号，纳入城乡规划和城市设计，合理应用于城市公共空间"⟩
theorem rule_c1217b4f2188_22 (e : Evidence) :
    review check_c1217b4f2188_22 e = .differentLevel ↔
    (e check_c1217b4f2188_22).area = .yes ∧ ∃ k, (e check_c1217b4f2188_22).category = some k ∧
      k ∉ check_c1217b4f2188_22.named := other_level_iff check_c1217b4f2188_22 e
example : tests check_c1217b4f2188_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
