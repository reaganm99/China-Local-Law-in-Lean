import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第二十条（节选）　市、县人民政府应当按照科学定位、突出特色、发挥功能、多样展示的原则，依托明中都城和明皇陵遗址组织建设博物馆和明中都皇故城国家考古遗址公园等，形成具备保护、收藏、科研、参观、宣传、教育等功能的公共空间。
层级履行核对
-/
def check_71b5291fa827_20 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "按照科学定位、突出特色、发挥功能、多样展示的原则，依托明中都城和明皇陵遗址组织建设博物馆和明中都皇故城国家考古遗址公园等，形成具备保护、收藏、科研、参观、宣传、教育等功能的公共空间"⟩
theorem rule_71b5291fa827_20 (e : Evidence) :
    review check_71b5291fa827_20 e = .differentLevel ↔
    (e check_71b5291fa827_20).area = .yes ∧ ∃ k, (e check_71b5291fa827_20).category = some k ∧
      k ∉ check_71b5291fa827_20.named := other_level_iff check_71b5291fa827_20 e
example : tests check_71b5291fa827_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门应当优化乡村旅游营商环境，依法为乡村旅游项目建设、证照办理、税费减免、奖补申请等事项办理提供便利。
层级履行核对
-/
def check_6aea984817b4_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "优化乡村旅游营商环境，依法为乡村旅游项目建设、证照办理、税费减免、奖补申请等事项办理提供便利"⟩
theorem rule_6aea984817b4_20 (e : Evidence) :
    review check_6aea984817b4_20 e = .differentLevel ↔
    (e check_6aea984817b4_20).area = .yes ∧ ∃ k, (e check_6aea984817b4_20).category = some k ∧
      k ∉ check_6aea984817b4_20.named := other_level_iff check_6aea984817b4_20 e
example : tests check_6aea984817b4_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当保障民宿、农家乐、旅游营地等乡村旅游经营者用水、用电、用气需求，并参照有关收费标准依法给予优惠或者补贴。
层级履行核对
-/
def check_6aea984817b4_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "保障民宿、农家乐、旅游营地等乡村旅游经营者用水、用电、用气需求，并参照有关收费标准依法给予优惠或者补贴"⟩
theorem rule_6aea984817b4_21 (e : Evidence) :
    review check_6aea984817b4_21 e = .differentLevel ↔
    (e check_6aea984817b4_21).area = .yes ∧ ∃ k, (e check_6aea984817b4_21).category = some k ∧
      k ∉ check_6aea984817b4_21.named := other_level_iff check_6aea984817b4_21 e
example : tests check_6aea984817b4_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加快推进开发园区赋权工作，结合实际编制开发园区赋权清单，将经济管理、行政审批、行政执法等权限，依照法定程序通过委托、下放等方式赋予开发园区管理机构行使。
层级履行核对
-/
def check_3a4a2cfe2c46_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加快推进开发园区赋权工作，结合实际编制开发园区赋权清单，将经济管理、行政审批、行政执法等权限，依照法定程序通过委托、下放等方式赋予开发园区管理机构行使"⟩
theorem rule_3a4a2cfe2c46_31 (e : Evidence) :
    review check_3a4a2cfe2c46_31 e = .differentLevel ↔
    (e check_3a4a2cfe2c46_31).area = .yes ∧ ∃ k, (e check_3a4a2cfe2c46_31).category = some k ∧
      k ∉ check_3a4a2cfe2c46_31.named := other_level_iff check_3a4a2cfe2c46_31 e
example : tests check_3a4a2cfe2c46_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当创新监管理念和方式，建立健全光伏产业创新创业容错机制，对光伏领域的新技术、新产业、新业态、新模式，依法实行包容审慎监管。
层级履行核对
-/
def check_b70f48f99b83_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "创新监管理念和方式，建立健全光伏产业创新创业容错机制，对光伏领域的新技术、新产业、新业态、新模式，依法实行包容审慎监管"⟩
theorem rule_b70f48f99b83_33 (e : Evidence) :
    review check_b70f48f99b83_33 e = .differentLevel ↔
    (e check_b70f48f99b83_33).area = .yes ∧ ∃ k, (e check_b70f48f99b83_33).category = some k ∧
      k ∉ check_b70f48f99b83_33.named := other_level_iff check_b70f48f99b83_33 e
example : tests check_b70f48f99b83_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第二十五条（节选）　县（市、区）人民政府应当为失能、失智、重度残疾等特殊困难老年人提供集中托养服务。
层级履行核对
-/
def check_0b0baaf00115_25 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "为失能、失智、重度残疾等特殊困难老年人提供集中托养服务"⟩
theorem rule_0b0baaf00115_25 (e : Evidence) :
    review check_0b0baaf00115_25 e = .differentLevel ↔
    (e check_0b0baaf00115_25).area = .yes ∧ ∃ k, (e check_0b0baaf00115_25).category = some k ∧
      k ∉ check_0b0baaf00115_25.named := other_level_iff check_0b0baaf00115_25 e
example : tests check_0b0baaf00115_25 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内的历史文化名城保护工作，将历史文化名城保护纳入本级国民经济和社会发展规划，建立和完善保护机制，根据本地实际情况安排保护资金，列入本级财政预算。
层级职责核对
-/
def check_1ee4ce11d046_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的历史文化名城保护工作，将历史文化名城保护纳入本级国民经济和社会发展规划，建立和完善保护机制，根据本地实际情况安排保护资金，列入本级财政预算"⟩
theorem rule_1ee4ce11d046_4 (e : Evidence) :
    review check_1ee4ce11d046_4 e = .differentLevel ↔
    (e check_1ee4ce11d046_4).area = .yes ∧ ∃ k, (e check_1ee4ce11d046_4).category = some k ∧
      k ∉ check_1ee4ce11d046_4.named := other_level_iff check_1ee4ce11d046_4 e
example : tests check_1ee4ce11d046_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第二十四条（节选）　市、县级人民政府应当规划、建设专用的建筑垃圾和工程渣土处置场，规范处置行为，推进资源综合利用。
层级履行核对
-/
def check_ad7f44e6dc70_24 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "规划、建设专用的建筑垃圾和工程渣土处置场，规范处置行为，推进资源综合利用"⟩
theorem rule_ad7f44e6dc70_24 (e : Evidence) :
    review check_ad7f44e6dc70_24 e = .differentLevel ↔
    (e check_ad7f44e6dc70_24).area = .yes ∧ ∃ k, (e check_ad7f44e6dc70_24).category = some k ∧
      k ∉ check_ad7f44e6dc70_24.named := other_level_iff check_ad7f44e6dc70_24 e
example : tests check_ad7f44e6dc70_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第六条（节选）　市、县（市、区）人民政府应当将非物质文化遗产保护工作所需经费列入本级财政预算，并设立非物质文化遗产保护专项资金，主要用于非物质文化遗产代表性项目、代表性传承人、区域性整体保护的资助或者补助等。
层级履行核对
-/
def check_a13211c19c37_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将非物质文化遗产保护工作所需经费列入本级财政预算，并设立非物质文化遗产保护专项资金，主要用于非物质文化遗产代表性项目、代表性传承人、区域性整体保护的资助或者补助等"⟩
theorem rule_a13211c19c37_6 (e : Evidence) :
    review check_a13211c19c37_6 e = .differentLevel ↔
    (e check_a13211c19c37_6).area = .yes ∧ ∃ k, (e check_a13211c19c37_6).category = some k ∧
      k ∉ check_a13211c19c37_6.named := other_level_iff check_a13211c19c37_6 e
example : tests check_a13211c19c37_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第十三条（节选）　市、县（市、区）人民政府及其有关部门应当落实税收、信贷、行政事业性收费等优惠政策，加强对与非物质文化遗产有关的商标、字号、著作权等知识产权的保护，并根据生产性项目现状、市场状况，制定扶持政策，在培育和开发市场，创新产品和服务方面提供帮助。
层级履行核对
-/
def check_a13211c19c37_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "落实税收、信贷、行政事业性收费等优惠政策，加强对与非物质文化遗产有关的商标、字号、著作权等知识产权的保护，并根据生产性项目现状、市场状况，制定扶持政策，在培育和开发市场，创新产品和服务方面提供帮助"⟩
theorem rule_a13211c19c37_13 (e : Evidence) :
    review check_a13211c19c37_13 e = .differentLevel ↔
    (e check_a13211c19c37_13).area = .yes ∧ ∃ k, (e check_a13211c19c37_13).category = some k ∧
      k ∉ check_a13211c19c37_13.named := other_level_iff check_a13211c19c37_13 e
example : tests check_a13211c19c37_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第十五条（节选）　县（市、区）人民政府应当节约集约利用耕地，保障高标准农田项目区必要的灌溉、排洪、道路、供电等配套设施用地。
层级履行核对
-/
def check_3e5cfa2a25a7_15 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "节约集约利用耕地，保障高标准农田项目区必要的灌溉、排洪、道路、供电等配套设施用地"⟩
theorem rule_3e5cfa2a25a7_15 (e : Evidence) :
    review check_3e5cfa2a25a7_15 e = .differentLevel ↔
    (e check_3e5cfa2a25a7_15).area = .yes ∧ ∃ k, (e check_3e5cfa2a25a7_15).category = some k ∧
      k ∉ check_3e5cfa2a25a7_15.named := other_level_iff check_3e5cfa2a25a7_15 e
example : tests check_3e5cfa2a25a7_15 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第十六条（节选）　县（市、区）人民政府自然资源主管部门应当依据国土空间规划，会同农业农村主管部门及时将符合条件的高标准农田划为永久基本农田。
层级履行核对
-/
def check_3e5cfa2a25a7_16 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "自然资源主管部门"), false, .duty, "依据国土空间规划，会同农业农村主管部门及时将符合条件的高标准农田划为永久基本农田"⟩
theorem rule_3e5cfa2a25a7_16 (e : Evidence) :
    review check_3e5cfa2a25a7_16 e = .differentLevel ↔
    (e check_3e5cfa2a25a7_16).area = .yes ∧ ∃ k, (e check_3e5cfa2a25a7_16).category = some k ∧
      k ∉ check_3e5cfa2a25a7_16.named := other_level_iff check_3e5cfa2a25a7_16 e
example : tests check_3e5cfa2a25a7_16 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第十八条（节选）　市、县（市、区）人民政府农业农村主管部门应当会同其他主管部门，依法推进农村土地承包经营权适度规模流转，保护农民合法权益，发展现代农业，实现高标准农田高效利用。
层级履行核对
-/
def check_3e5cfa2a25a7_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "农业农村主管部门"), false, .duty, "会同其他主管部门，依法推进农村土地承包经营权适度规模流转，保护农民合法权益，发展现代农业，实现高标准农田高效利用"⟩
theorem rule_3e5cfa2a25a7_18 (e : Evidence) :
    review check_3e5cfa2a25a7_18 e = .differentLevel ↔
    (e check_3e5cfa2a25a7_18).area = .yes ∧ ∃ k, (e check_3e5cfa2a25a7_18).category = some k ∧
      k ∉ check_3e5cfa2a25a7_18.named := other_level_iff check_3e5cfa2a25a7_18 e
example : tests check_3e5cfa2a25a7_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
