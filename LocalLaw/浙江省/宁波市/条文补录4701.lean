import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第二十九条（节选）　市人民政府应当在常务委员会会议举行三十日前，将拟提请会议审议的地方性法规草案提交常务委员会，未按照期限提交的，一般不列入该次常务委员会会议议程。
层级履行核对
-/
def check_ff1c158752a9_29 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "在常务委员会会议举行三十日前，将拟提请会议审议的地方性法规草案提交常务委员会，未按照期限提交的，一般不列入该次常务委员会会议议程"⟩
theorem rule_ff1c158752a9_29 (e : Evidence) :
    review check_ff1c158752a9_29 e = .differentLevel ↔
    (e check_ff1c158752a9_29).area = .yes ∧ ∃ k, (e check_ff1c158752a9_29).category = some k ∧
      k ∉ check_ff1c158752a9_29.named := other_level_iff check_ff1c158752a9_29 e
example : tests check_ff1c158752a9_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第三十五条（节选）　区（县、市）人民政府应当自市历史文化名村批准公布之日起一年内组织编制完成保护规划，报送市人民政府批准后公布。
层级履行核对
-/
def check_584f3ba643b1_35 : Rule :=
  ⟨"区（县、市）人民政府", [.countyCity, .county, .district], none, false, .duty, "自市历史文化名村批准公布之日起一年内组织编制完成保护规划，报送市人民政府批准后公布"⟩
theorem rule_584f3ba643b1_35 (e : Evidence) :
    review check_584f3ba643b1_35 e = .differentLevel ↔
    (e check_584f3ba643b1_35).area = .yes ∧ ∃ k, (e check_584f3ba643b1_35).category = some k ∧
      k ∉ check_584f3ba643b1_35.named := other_level_iff check_584f3ba643b1_35 e
example : tests check_584f3ba643b1_35 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第四条（节选）　市和县（市、区）人民政府应当对本行政区域内大气环境质量负责，将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入，综合运用法律、经济、科技、行政和宣传教育等措施，使大气环境质量达到规定的标准并逐步改善。
层级履行核对
-/
def check_32273f68a95a_4 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对本行政区域内大气环境质量负责，将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入，综合运用法律、经济、科技、行政和宣传教育等措施，使大气环境质量达到规定的标准并逐步改善"⟩
theorem rule_32273f68a95a_4 (e : Evidence) :
    review check_32273f68a95a_4 e = .differentLevel ↔
    (e check_32273f68a95a_4).area = .yes ∧ ∃ k, (e check_32273f68a95a_4).category = some k ∧
      k ∉ check_32273f68a95a_4.named := other_level_iff check_32273f68a95a_4 e
example : tests check_32273f68a95a_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第二十四条（节选）　市人民政府应当在本行政区域内划定禁止销售、燃用高污染燃料区域，并根据大气环境质量改善要求，逐步扩大区域范围。
层级履行核对
-/
def check_32273f68a95a_24 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "在本行政区域内划定禁止销售、燃用高污染燃料区域，并根据大气环境质量改善要求，逐步扩大区域范围"⟩
theorem rule_32273f68a95a_24 (e : Evidence) :
    review check_32273f68a95a_24 e = .differentLevel ↔
    (e check_32273f68a95a_24).area = .yes ∧ ∃ k, (e check_32273f68a95a_24).category = some k ∧
      k ∉ check_32273f68a95a_24.named := other_level_iff check_32273f68a95a_24 e
example : tests check_32273f68a95a_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第三十六条（节选）　市和县（市、区）人民政府应当采取措施加快推进集装箱车辆使用新能源或者清洁能源。
层级履行核对
-/
def check_32273f68a95a_36 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取措施加快推进集装箱车辆使用新能源或者清洁能源"⟩
theorem rule_32273f68a95a_36 (e : Evidence) :
    review check_32273f68a95a_36 e = .differentLevel ↔
    (e check_32273f68a95a_36).area = .yes ∧ ∃ k, (e check_32273f68a95a_36).category = some k ∧
      k ∉ check_32273f68a95a_36.named := other_level_iff check_32273f68a95a_36 e
example : tests check_32273f68a95a_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第三十七条（节选）　市人民政府可以根据大气污染防治的需要划定区域，限制、禁止高污染的车辆和非道路移动机械通行，并向社会公告。
层级权限核对
-/
def check_32273f68a95a_37 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据大气污染防治的需要划定区域，限制、禁止高污染的车辆和非道路移动机械通行，并向社会公告"⟩
theorem rule_32273f68a95a_37 (e : Evidence) :
    review check_32273f68a95a_37 e = .differentLevel ↔
    (e check_32273f68a95a_37).area = .yes ∧ ∃ k, (e check_32273f68a95a_37).category = some k ∧
      k ∉ check_32273f68a95a_37.named := other_level_iff check_32273f68a95a_37 e
example : tests check_32273f68a95a_37 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第五十条（节选）　市和县（市、区）人民政府应当在学校、居民住宅区、风景名胜区、水源保护地等周边区域划定禁止露天烧烤区域。
层级履行核对
-/
def check_32273f68a95a_50 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在学校、居民住宅区、风景名胜区、水源保护地等周边区域划定禁止露天烧烤区域"⟩
theorem rule_32273f68a95a_50 (e : Evidence) :
    review check_32273f68a95a_50 e = .differentLevel ↔
    (e check_32273f68a95a_50).area = .yes ∧ ∃ k, (e check_32273f68a95a_50).category = some k ∧
      k ∉ check_32273f68a95a_50.named := other_level_iff check_32273f68a95a_50 e
example : tests check_32273f68a95a_50 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
