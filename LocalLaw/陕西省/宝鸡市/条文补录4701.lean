import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第四条（节选）　市、县（区）人民政府负责本行政区域内市容环卫管理工作，加强对市容环卫管理工作的组织领导，将市容环卫事业纳入国民经济和社会发展规划，市容环卫管理工作所需经费列入本级财政预算。
层级职责核对
-/
def check_17caea9dfeb5_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域内市容环卫管理工作，加强对市容环卫管理工作的组织领导，将市容环卫事业纳入国民经济和社会发展规划，市容环卫管理工作所需经费列入本级财政预算"⟩
theorem rule_17caea9dfeb5_4 (e : Evidence) :
    review check_17caea9dfeb5_4 e = .differentLevel ↔
    (e check_17caea9dfeb5_4).area = .yes ∧ ∃ k, (e check_17caea9dfeb5_4).category = some k ∧
      k ∉ check_17caea9dfeb5_4.named := other_level_iff check_17caea9dfeb5_4 e
example : tests check_17caea9dfeb5_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第二十八条（节选）　市、县（区）人民政府可以根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。
层级权限核对
-/
def check_0af3265117b0_28 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域"⟩
theorem rule_0af3265117b0_28 (e : Evidence) :
    review check_0af3265117b0_28 e = .differentLevel ↔
    (e check_0af3265117b0_28).area = .yes ∧ ∃ k, (e check_0af3265117b0_28).category = some k ∧
      k ∉ check_0af3265117b0_28.named := other_level_iff check_0af3265117b0_28 e
example : tests check_0af3265117b0_28 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第三十九条（节选）　市、县（区）人民政府应当发展循环经济，推进清洁生产，鼓励支持大气环境高污染企业实施技术改造、技术升级或者自愿关闭、转产。
层级履行核对
-/
def check_0af3265117b0_39 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "发展循环经济，推进清洁生产，鼓励支持大气环境高污染企业实施技术改造、技术升级或者自愿关闭、转产"⟩
theorem rule_0af3265117b0_39 (e : Evidence) :
    review check_0af3265117b0_39 e = .differentLevel ↔
    (e check_0af3265117b0_39).area = .yes ∧ ∃ k, (e check_0af3265117b0_39).category = some k ∧
      k ∉ check_0af3265117b0_39.named := other_level_iff check_0af3265117b0_39 e
example : tests check_0af3265117b0_39 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第五条（节选）　市、县（区）人民政府负责本行政区域内非物质文化遗产的保护工作，将非物质文化遗产保护、传承和利用工作纳入本级国民经济和社会发展规划，建立非物质文化遗产保护部门联席会议制度，统筹协调解决非物质文化遗产保护、传承和利用工作中的重大问题。
层级职责核对
-/
def check_9ccd462ab41d_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域内非物质文化遗产的保护工作，将非物质文化遗产保护、传承和利用工作纳入本级国民经济和社会发展规划，建立非物质文化遗产保护部门联席会议制度，统筹协调解决非物质文化遗产保护、传承和利用工作中的重大问题"⟩
theorem rule_9ccd462ab41d_5 (e : Evidence) :
    review check_9ccd462ab41d_5 e = .differentLevel ↔
    (e check_9ccd462ab41d_5).area = .yes ∧ ∃ k, (e check_9ccd462ab41d_5).category = some k ∧
      k ∉ check_9ccd462ab41d_5.named := other_level_iff check_9ccd462ab41d_5 e
example : tests check_9ccd462ab41d_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第二十二条（节选）　市、县（区）人民政府应当发挥非物质文化遗产在乡村全面振兴中的作用，在财政支持、科技创新、用地保障、金融服务、税收优惠等方面予以扶持。
层级履行核对
-/
def check_9ccd462ab41d_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "发挥非物质文化遗产在乡村全面振兴中的作用，在财政支持、科技创新、用地保障、金融服务、税收优惠等方面予以扶持"⟩
theorem rule_9ccd462ab41d_22 (e : Evidence) :
    review check_9ccd462ab41d_22 e = .differentLevel ↔
    (e check_9ccd462ab41d_22).area = .yes ∧ ∃ k, (e check_9ccd462ab41d_22).category = some k ∧
      k ∉ check_9ccd462ab41d_22.named := other_level_iff check_9ccd462ab41d_22 e
example : tests check_9ccd462ab41d_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第十条（节选）　市、县（区）人民政府应当遵循优先保障居民生活用水的原则确定饮用水水源地；
层级履行核对
-/
def check_5fac70c1f092_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "遵循优先保障居民生活用水的原则确定饮用水水源地"⟩
theorem rule_5fac70c1f092_10 (e : Evidence) :
    review check_5fac70c1f092_10 e = .differentLevel ↔
    (e check_5fac70c1f092_10).area = .yes ∧ ∃ k, (e check_5fac70c1f092_10).category = some k ∧
      k ∉ check_5fac70c1f092_10.named := other_level_iff check_5fac70c1f092_10 e
example : tests check_5fac70c1f092_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第十五条（节选）　市、县（区）人民政府应当在饮用水水源保护区和分散式饮用水水源地保护范围的边界设立明确的地理界标和明显的警示标志。
层级履行核对
-/
def check_5fac70c1f092_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在饮用水水源保护区和分散式饮用水水源地保护范围的边界设立明确的地理界标和明显的警示标志"⟩
theorem rule_5fac70c1f092_15 (e : Evidence) :
    review check_5fac70c1f092_15 e = .differentLevel ↔
    (e check_5fac70c1f092_15).area = .yes ∧ ∃ k, (e check_5fac70c1f092_15).category = some k ∧
      k ∉ check_5fac70c1f092_15.named := other_level_iff check_5fac70c1f092_15 e
example : tests check_5fac70c1f092_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
