import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第四十三条（节选）　市、县（市、区）人民政府有关部门应当依托互联网，推行在线监管。
层级履行核对
-/
def check_5ba6611f49a4_43 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), false, .duty, "依托互联网，推行在线监管"⟩
theorem rule_5ba6611f49a4_43 (e : Evidence) :
    review check_5ba6611f49a4_43 e = .differentLevel ↔
    (e check_5ba6611f49a4_43).area = .yes ∧ ∃ k, (e check_5ba6611f49a4_43).category = some k ∧
      k ∉ check_5ba6611f49a4_43.named := other_level_iff check_5ba6611f49a4_43 e
example : tests check_5ba6611f49a4_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当建设完善招标投标电子系统，实现项目进场登记、公告公示发布、专家抽取、开标评标等环节全流程电子化。
层级履行核对
-/
def check_5ba6611f49a4_44 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设完善招标投标电子系统，实现项目进场登记、公告公示发布、专家抽取、开标评标等环节全流程电子化"⟩
theorem rule_5ba6611f49a4_44 (e : Evidence) :
    review check_5ba6611f49a4_44 e = .differentLevel ↔
    (e check_5ba6611f49a4_44).area = .yes ∧ ∃ k, (e check_5ba6611f49a4_44).category = some k ∧
      k ∉ check_5ba6611f49a4_44.named := other_level_iff check_5ba6611f49a4_44 e
example : tests check_5ba6611f49a4_44 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第四十八条（节选）　市、县（市、区）人民政府及其有关部门应当依法落实企业研发费用税前加计扣除、高新技术企业所得税减免、科学技术人员取得职务科技成果转化现金奖励个人所得税减征、企业以及个人以技术成果投资入股递延缴纳所得税等促进科技成果转化的有关税收优惠政策。
层级履行核对
-/
def check_736701d5a470_48 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "依法落实企业研发费用税前加计扣除、高新技术企业所得税减免、科学技术人员取得职务科技成果转化现金奖励个人所得税减征、企业以及个人以技术成果投资入股递延缴纳所得税等促进科技成果转化的有关税收优惠政策"⟩
theorem rule_736701d5a470_48 (e : Evidence) :
    review check_736701d5a470_48 e = .differentLevel ↔
    (e check_736701d5a470_48).area = .yes ∧ ∃ k, (e check_736701d5a470_48).category = some k ∧
      k ∉ check_736701d5a470_48.named := other_level_iff check_736701d5a470_48 e
example : tests check_736701d5a470_48 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当按照合理布局、规范管理的原则，通过新建、购买服务或者其他方式提供犬只收容场所。
层级履行核对
-/
def check_8c3326efec32_36 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照合理布局、规范管理的原则，通过新建、购买服务或者其他方式提供犬只收容场所"⟩
theorem rule_8c3326efec32_36 (e : Evidence) :
    review check_8c3326efec32_36 e = .differentLevel ↔
    (e check_8c3326efec32_36).area = .yes ∧ ∃ k, (e check_8c3326efec32_36).category = some k ∧
      k ∉ check_8c3326efec32_36.named := other_level_iff check_8c3326efec32_36 e
example : tests check_8c3326efec32_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第十二条（节选）　市、县（市、区）人民政府应当根据本地自然地貌形态、气候条件，按照有利于大气污染物消散的原则，科学编制城市规划，控制建筑物的高度、密度、布局，预留城市通风廊道。
层级履行核对
-/
def check_56768805f4ca_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据本地自然地貌形态、气候条件，按照有利于大气污染物消散的原则，科学编制城市规划，控制建筑物的高度、密度、布局，预留城市通风廊道"⟩
theorem rule_56768805f4ca_12 (e : Evidence) :
    review check_56768805f4ca_12 e = .differentLevel ↔
    (e check_56768805f4ca_12).area = .yes ∧ ∃ k, (e check_56768805f4ca_12).category = some k ∧
      k ∉ check_56768805f4ca_12.named := other_level_iff check_56768805f4ca_12 e
example : tests check_56768805f4ca_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当根据地理、气象、污染特征以及不同污染类型对城区和相关城市传输影响进行产业园区规划；
层级履行核对
-/
def check_56768805f4ca_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据地理、气象、污染特征以及不同污染类型对城区和相关城市传输影响进行产业园区规划"⟩
theorem rule_56768805f4ca_27 (e : Evidence) :
    review check_56768805f4ca_27 e = .differentLevel ↔
    (e check_56768805f4ca_27).area = .yes ∧ ∃ k, (e check_56768805f4ca_27).category = some k ∧
      k ∉ check_56768805f4ca_27.named := other_level_iff check_56768805f4ca_27 e
example : tests check_56768805f4ca_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当整合扬尘污染防治工作监管信息，实现扬尘污染防治工作监测网络和数字化管理信息共享。
层级履行核对
-/
def check_56768805f4ca_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "整合扬尘污染防治工作监管信息，实现扬尘污染防治工作监测网络和数字化管理信息共享"⟩
theorem rule_56768805f4ca_38 (e : Evidence) :
    review check_56768805f4ca_38 e = .differentLevel ↔
    (e check_56768805f4ca_38).area = .yes ∧ ∃ k, (e check_56768805f4ca_38).category = some k ∧
      k ∉ check_56768805f4ca_38.named := other_level_iff check_56768805f4ca_38 e
example : tests check_56768805f4ca_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第四十二条（节选）　县（市、区）人民政府可以根据实际确定农村地区生活垃圾收集运输单位，或者通过公开招投标方式委托具备资质的单位，负责农村地区生活垃圾分类收集运输。
层级权限核对
-/
def check_ae5fe15a34b6_42 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .power, "根据实际确定农村地区生活垃圾收集运输单位，或者通过公开招投标方式委托具备资质的单位，负责农村地区生活垃圾分类收集运输"⟩
theorem rule_ae5fe15a34b6_42 (e : Evidence) :
    review check_ae5fe15a34b6_42 e = .differentLevel ↔
    (e check_ae5fe15a34b6_42).area = .yes ∧ ∃ k, (e check_ae5fe15a34b6_42).category = some k ∧
      k ∉ check_ae5fe15a34b6_42.named := other_level_iff check_ae5fe15a34b6_42 e
example : tests check_ae5fe15a34b6_42 =
    [.differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第十六条（节选）　市、县（市、区）人民政府应当将秸秆露天焚烧管理和综合利用工作纳入目标责任制，作为考核评价下一级人民政府和所属部门工作实绩的重要内容。
层级履行核对
-/
def check_c3614a2155ae_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将秸秆露天焚烧管理和综合利用工作纳入目标责任制，作为考核评价下一级人民政府和所属部门工作实绩的重要内容"⟩
theorem rule_c3614a2155ae_16 (e : Evidence) :
    review check_c3614a2155ae_16 e = .differentLevel ↔
    (e check_c3614a2155ae_16).area = .yes ∧ ∃ k, (e check_c3614a2155ae_16).category = some k ∧
      k ∉ check_c3614a2155ae_16.named := other_level_iff check_c3614a2155ae_16 e
example : tests check_c3614a2155ae_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
