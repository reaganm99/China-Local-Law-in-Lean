import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第十条（节选）　市、县（市、区）人民政府应当根据农村环境卫生综合治理规划要求，结合当地实际情况，加强农村环境卫生基础设施建设。
层级履行核对
-/
def check_d2161f2e7789_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据农村环境卫生综合治理规划要求，结合当地实际情况，加强农村环境卫生基础设施建设"⟩
theorem rule_d2161f2e7789_10 (e : Evidence) :
    review check_d2161f2e7789_10 e = .differentLevel ↔
    (e check_d2161f2e7789_10).area = .yes ∧ ∃ k, (e check_d2161f2e7789_10).category = some k ∧
      k ∉ check_d2161f2e7789_10.named := other_level_iff check_d2161f2e7789_10 e
example : tests check_d2161f2e7789_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第三十二条（节选）　县（市、区）人民政府应当结合实际，逐步将厕所粪污、畜禽养殖废弃物同时处理并资源化利用。
层级履行核对
-/
def check_d2161f2e7789_32 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "结合实际，逐步将厕所粪污、畜禽养殖废弃物同时处理并资源化利用"⟩
theorem rule_d2161f2e7789_32 (e : Evidence) :
    review check_d2161f2e7789_32 e = .differentLevel ↔
    (e check_d2161f2e7789_32).area = .yes ∧ ∃ k, (e check_d2161f2e7789_32).category = some k ∧
      k ∉ check_d2161f2e7789_32.named := other_level_iff check_d2161f2e7789_32 e
example : tests check_d2161f2e7789_32 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第五条（节选）　市、县（市、区）人民政府负责本行政区域内农村自建房屋质量管理工作，将所需经费纳入本级财政预算。
层级职责核对
-/
def check_78ea5423b7fe_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内农村自建房屋质量管理工作，将所需经费纳入本级财政预算"⟩
theorem rule_78ea5423b7fe_5 (e : Evidence) :
    review check_78ea5423b7fe_5 e = .differentLevel ↔
    (e check_78ea5423b7fe_5).area = .yes ∧ ∃ k, (e check_78ea5423b7fe_5).category = some k ∧
      k ∉ check_78ea5423b7fe_5.named := other_level_iff check_78ea5423b7fe_5 e
example : tests check_78ea5423b7fe_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第二十条（节选）　县（市、区）人民政府应当根据农村自建房屋的需要，向具有执业资格的社会机构统一购买施工技术、施工监理和安全鉴定服务，为农村自建房屋提供监管和技术支持。
层级履行核对
-/
def check_78ea5423b7fe_20 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "根据农村自建房屋的需要，向具有执业资格的社会机构统一购买施工技术、施工监理和安全鉴定服务，为农村自建房屋提供监管和技术支持"⟩
theorem rule_78ea5423b7fe_20 (e : Evidence) :
    review check_78ea5423b7fe_20 e = .differentLevel ↔
    (e check_78ea5423b7fe_20).area = .yes ∧ ∃ k, (e check_78ea5423b7fe_20).category = some k ∧
      k ∉ check_78ea5423b7fe_20.named := other_level_iff check_78ea5423b7fe_20 e
example : tests check_78ea5423b7fe_20 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第十九条（节选）　市、县（市、区）人民政府应当支持和鼓励社会力量设立犬只收容场所，用于接收流浪、走失犬只。
层级履行核对
-/
def check_35e55a0b33be_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "支持和鼓励社会力量设立犬只收容场所，用于接收流浪、走失犬只"⟩
theorem rule_35e55a0b33be_19 (e : Evidence) :
    review check_35e55a0b33be_19 e = .differentLevel ↔
    (e check_35e55a0b33be_19).area = .yes ∧ ∃ k, (e check_35e55a0b33be_19).category = some k ∧
      k ∉ check_35e55a0b33be_19.named := other_level_iff check_35e55a0b33be_19 e
example : tests check_35e55a0b33be_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第九条（节选）　市人民政府应当将省人民政府下达的重点大气污染物排放总量控制指标逐级分解落实到县（市、区）人民政府。
层级履行核对
-/
def check_d442be7e0010_9 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "将省人民政府下达的重点大气污染物排放总量控制指标逐级分解落实到县（市、区）人民政府"⟩
theorem rule_d442be7e0010_9 (e : Evidence) :
    review check_d442be7e0010_9 e = .differentLevel ↔
    (e check_d442be7e0010_9).area = .yes ∧ ∃ k, (e check_d442be7e0010_9).category = some k ∧
      k ∉ check_d442be7e0010_9.named := other_level_iff check_d442be7e0010_9 e
example : tests check_d442be7e0010_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第十三条（节选）　市人民政府生态环境主管部门负责组织建设与管理本行政区域大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本行政区域大气环境质量状况信息。
层级职责核对
-/
def check_d442be7e0010_13 : Rule :=
  ⟨"市人民政府", [.city], (some "生态环境主管部门"), false, .assignment, "组织建设与管理本行政区域大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本行政区域大气环境质量状况信息"⟩
theorem rule_d442be7e0010_13 (e : Evidence) :
    review check_d442be7e0010_13 e = .differentLevel ↔
    (e check_d442be7e0010_13).area = .yes ∧ ∃ k, (e check_d442be7e0010_13).category = some k ∧
      k ∉ check_d442be7e0010_13.named := other_level_iff check_d442be7e0010_13 e
example : tests check_d442be7e0010_13 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第三十六条（节选）　市、县（市、区）人民政府可以根据大气环境状况，划定并公布禁止使用高排放非道路移动机械的区域，以及柴油车禁限行区域、路线和时段。
层级权限核对
-/
def check_d442be7e0010_36 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .power, "根据大气环境状况，划定并公布禁止使用高排放非道路移动机械的区域，以及柴油车禁限行区域、路线和时段"⟩
theorem rule_d442be7e0010_36 (e : Evidence) :
    review check_d442be7e0010_36 e = .differentLevel ↔
    (e check_d442be7e0010_36).area = .yes ∧ ∃ k, (e check_d442be7e0010_36).category = some k ∧
      k ∉ check_d442be7e0010_36.named := other_level_iff check_d442be7e0010_36 e
example : tests check_d442be7e0010_36 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当对破坏岩溶地下水系统、危及岩溶地下水续存的采矿活动，依法采取限制开采、责令停止开采或者封闭矿井等措施；
层级履行核对
-/
def check_d0f08edf5771_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对破坏岩溶地下水系统、危及岩溶地下水续存的采矿活动，依法采取限制开采、责令停止开采或者封闭矿井等措施"⟩
theorem rule_d0f08edf5771_21 (e : Evidence) :
    review check_d0f08edf5771_21 e = .differentLevel ↔
    (e check_d0f08edf5771_21).area = .yes ∧ ∃ k, (e check_d0f08edf5771_21).category = some k ∧
      k ∉ check_d0f08edf5771_21.named := other_level_iff check_d0f08edf5771_21 e
example : tests check_d0f08edf5771_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当在岩溶泉域保护范围内采取植树造林、工程补水等措施保持水土、涵养水源。
层级履行核对
-/
def check_d0f08edf5771_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在岩溶泉域保护范围内采取植树造林、工程补水等措施保持水土、涵养水源"⟩
theorem rule_d0f08edf5771_22 (e : Evidence) :
    review check_d0f08edf5771_22 e = .differentLevel ↔
    (e check_d0f08edf5771_22).area = .yes ∧ ∃ k, (e check_d0f08edf5771_22).category = some k ∧
      k ∉ check_d0f08edf5771_22.named := other_level_iff check_d0f08edf5771_22 e
example : tests check_d0f08edf5771_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第九条（节选）　市、县（市、区）人民政府负责本行政区域内的文物建筑消防安全管理工作，建立文物建筑消防安全管理工作协调机制，落实文物建筑消防安全责任，将文物建筑消防工作经费列入本级财政预算。
层级职责核对
-/
def check_ba257292c685_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的文物建筑消防安全管理工作，建立文物建筑消防安全管理工作协调机制，落实文物建筑消防安全责任，将文物建筑消防工作经费列入本级财政预算"⟩
theorem rule_ba257292c685_9 (e : Evidence) :
    review check_ba257292c685_9 e = .differentLevel ↔
    (e check_ba257292c685_9).area = .yes ∧ ∃ k, (e check_ba257292c685_9).category = some k ∧
      k ∉ check_ba257292c685_9.named := other_level_iff check_ba257292c685_9 e
example : tests check_ba257292c685_9 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第三十六条（节选）　市人民政府应当对区域内县级人民政府水资源、水土保持强制性约束控制指标等生态保护目标完成情况进行考核。
层级履行核对
-/
def check_0653bb47e2a6_36 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "对区域内县级人民政府水资源、水土保持强制性约束控制指标等生态保护目标完成情况进行考核"⟩
theorem rule_0653bb47e2a6_36 (e : Evidence) :
    review check_0653bb47e2a6_36 e = .differentLevel ↔
    (e check_0653bb47e2a6_36).area = .yes ∧ ∃ k, (e check_0653bb47e2a6_36).category = some k ∧
      k ∉ check_0653bb47e2a6_36.named := other_level_iff check_0653bb47e2a6_36 e
example : tests check_0653bb47e2a6_36 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第九条（节选）　市、县（市、区）人民政府应当对红色文化资源保护传承工作中做出突出贡献的单位和个人予以表彰和奖励。
层级履行核对
-/
def check_91d93685b12e_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对红色文化资源保护传承工作中做出突出贡献的单位和个人予以表彰和奖励"⟩
theorem rule_91d93685b12e_9 (e : Evidence) :
    review check_91d93685b12e_9 e = .differentLevel ↔
    (e check_91d93685b12e_9).area = .yes ∧ ∃ k, (e check_91d93685b12e_9).category = some k ∧
      k ∉ check_91d93685b12e_9.named := other_level_iff check_91d93685b12e_9 e
example : tests check_91d93685b12e_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第十三条（节选）　市、县（市、区）人民政府文化主管部门应当对列入非物质文化遗产代表性名录的项目确定保护单位。
层级履行核对
-/
def check_b15b918371c3_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "文化主管部门"), false, .duty, "对列入非物质文化遗产代表性名录的项目确定保护单位"⟩
theorem rule_b15b918371c3_13 (e : Evidence) :
    review check_b15b918371c3_13 e = .differentLevel ↔
    (e check_b15b918371c3_13).area = .yes ∧ ∃ k, (e check_b15b918371c3_13).category = some k ∧
      k ∉ check_b15b918371c3_13.named := other_level_iff check_b15b918371c3_13 e
example : tests check_b15b918371c3_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第十条（节选）　市、县（市、区）人民政府应当依法规定一定范围的水域、陆域，作为饮用水水源保护区。
层级履行核对
-/
def check_95c4083e6d74_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依法规定一定范围的水域、陆域，作为饮用水水源保护区"⟩
theorem rule_95c4083e6d74_10 (e : Evidence) :
    review check_95c4083e6d74_10 e = .differentLevel ↔
    (e check_95c4083e6d74_10).area = .yes ∧ ∃ k, (e check_95c4083e6d74_10).category = some k ∧
      k ∉ check_95c4083e6d74_10.named := other_level_iff check_95c4083e6d74_10 e
example : tests check_95c4083e6d74_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第三十二条（节选）　市、县（市、区）人民政府林业草原行政主管部门应当根据保护饮用水水源的实际需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止污染物直接排入饮用水水体。
层级履行核对
-/
def check_95c4083e6d74_32 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "林业草原行政主管部门"), false, .duty, "根据保护饮用水水源的实际需要，在准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止污染物直接排入饮用水水体"⟩
theorem rule_95c4083e6d74_32 (e : Evidence) :
    review check_95c4083e6d74_32 e = .differentLevel ↔
    (e check_95c4083e6d74_32).area = .yes ∧ ∃ k, (e check_95c4083e6d74_32).category = some k ∧
      k ∉ check_95c4083e6d74_32.named := other_level_iff check_95c4083e6d74_32 e
example : tests check_95c4083e6d74_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
