import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第十二条（节选）　市、县（区、市）人民政府应当合理布局、改造升级公共文化设施。
层级履行核对
-/
def check_1e7beb315855_12 : Rule :=
  ⟨"市、县（区、市）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "合理布局、改造升级公共文化设施"⟩
theorem rule_1e7beb315855_12 (e : Evidence) :
    review check_1e7beb315855_12 e = .differentLevel ↔
    (e check_1e7beb315855_12).area = .yes ∧ ∃ k, (e check_1e7beb315855_12).category = some k ∧
      k ∉ check_1e7beb315855_12.named := other_level_iff check_1e7beb315855_12 e
example : tests check_1e7beb315855_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第十七条（节选）　市、县（区、市）人民政府应当采取措施，在确保文物安全的前提下，推动文物保护单位、博物馆、纪念馆等文化资源纳入旅游线路，支持可移动文物陈列馆建设，推进文物保护与旅游产业融合发展。
层级履行核对
-/
def check_1e7beb315855_17 : Rule :=
  ⟨"市、县（区、市）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取措施，在确保文物安全的前提下，推动文物保护单位、博物馆、纪念馆等文化资源纳入旅游线路，支持可移动文物陈列馆建设，推进文物保护与旅游产业融合发展"⟩
theorem rule_1e7beb315855_17 (e : Evidence) :
    review check_1e7beb315855_17 e = .differentLevel ↔
    (e check_1e7beb315855_17).area = .yes ∧ ∃ k, (e check_1e7beb315855_17).category = some k ∧
      k ∉ check_1e7beb315855_17.named := other_level_iff check_1e7beb315855_17 e
example : tests check_1e7beb315855_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第十九条（节选）　市、县（区、市）人民政府应当依托邦典、木雕、竹器、藏香、藏文书法等非物质文化遗产，推动设立非物质文化遗产传承体验中心、非物质文化遗产工坊，开发具有本地特色的文化旅游产品和项目。
层级履行核对
-/
def check_1e7beb315855_19 : Rule :=
  ⟨"市、县（区、市）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托邦典、木雕、竹器、藏香、藏文书法等非物质文化遗产，推动设立非物质文化遗产传承体验中心、非物质文化遗产工坊，开发具有本地特色的文化旅游产品和项目"⟩
theorem rule_1e7beb315855_19 (e : Evidence) :
    review check_1e7beb315855_19 e = .differentLevel ↔
    (e check_1e7beb315855_19).area = .yes ∧ ∃ k, (e check_1e7beb315855_19).category = some k ∧
      k ∉ check_1e7beb315855_19.named := other_level_iff check_1e7beb315855_19 e
example : tests check_1e7beb315855_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第二十条（节选）　市、县（区、市）人民政府应当依托当地优势发展藏式传统赛马、打牛角、射箭等民族体育项目，支持举办骑行、徒步、登山、漂流等活动，打造具有当地特色的体育旅游融合项目。
层级履行核对
-/
def check_1e7beb315855_20 : Rule :=
  ⟨"市、县（区、市）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托当地优势发展藏式传统赛马、打牛角、射箭等民族体育项目，支持举办骑行、徒步、登山、漂流等活动，打造具有当地特色的体育旅游融合项目"⟩
theorem rule_1e7beb315855_20 (e : Evidence) :
    review check_1e7beb315855_20 e = .differentLevel ↔
    (e check_1e7beb315855_20).area = .yes ∧ ∃ k, (e check_1e7beb315855_20).category = some k ∧
      k ∉ check_1e7beb315855_20.named := other_level_iff check_1e7beb315855_20 e
example : tests check_1e7beb315855_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第二十一条（节选）　市、县（区、市）人民政府应当发挥清洁能源资源优势，打造低碳环保旅游接待中心、自驾营地等，推出清洁能源观光旅游胜地。
层级履行核对
-/
def check_1e7beb315855_21 : Rule :=
  ⟨"市、县（区、市）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥清洁能源资源优势，打造低碳环保旅游接待中心、自驾营地等，推出清洁能源观光旅游胜地"⟩
theorem rule_1e7beb315855_21 (e : Evidence) :
    review check_1e7beb315855_21 e = .differentLevel ↔
    (e check_1e7beb315855_21).area = .yes ∧ ∃ k, (e check_1e7beb315855_21).category = some k ∧
      k ∉ check_1e7beb315855_21.named := other_level_iff check_1e7beb315855_21 e
example : tests check_1e7beb315855_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第九条（节选）　市、县（区）人民政府应当对在文明行为促进工作中作出突出贡献的单位和个人给予表彰和奖励。
层级履行核对
-/
def check_7e072be06668_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在文明行为促进工作中作出突出贡献的单位和个人给予表彰和奖励"⟩
theorem rule_7e072be06668_9 (e : Evidence) :
    review check_7e072be06668_9 e = .differentLevel ↔
    (e check_7e072be06668_9).area = .yes ∧ ∃ k, (e check_7e072be06668_9).category = some k ∧
      k ∉ check_7e072be06668_9.named := other_level_iff check_7e072be06668_9 e
example : tests check_7e072be06668_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第九条（节选）　市、县（区）人民政府应当对在红色文化资源保护利用方面做出突出贡献的公民、法人和其他组织给予表彰或者奖励。
层级履行核对
-/
def check_5b6f965d9a34_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在红色文化资源保护利用方面做出突出贡献的公民、法人和其他组织给予表彰或者奖励"⟩
theorem rule_5b6f965d9a34_9 (e : Evidence) :
    review check_5b6f965d9a34_9 e = .differentLevel ↔
    (e check_5b6f965d9a34_9).area = .yes ∧ ∃ k, (e check_5b6f965d9a34_9).category = some k ∧
      k ∉ check_5b6f965d9a34_9.named := other_level_iff check_5b6f965d9a34_9 e
example : tests check_5b6f965d9a34_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第二十五条（节选）　市、县（区）人民政府应当大力挖掘物质和精神层面的红色文化资源，加强对红色文化内涵和革命历史价值的发掘、研究，组织开展爱国主义和革命传统教育。
层级履行核对
-/
def check_5b6f965d9a34_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "大力挖掘物质和精神层面的红色文化资源，加强对红色文化内涵和革命历史价值的发掘、研究，组织开展爱国主义和革命传统教育"⟩
theorem rule_5b6f965d9a34_25 (e : Evidence) :
    review check_5b6f965d9a34_25 e = .differentLevel ↔
    (e check_5b6f965d9a34_25).area = .yes ∧ ∃ k, (e check_5b6f965d9a34_25).category = some k ∧
      k ∉ check_5b6f965d9a34_25.named := other_level_iff check_5b6f965d9a34_25 e
example : tests check_5b6f965d9a34_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第十三条（节选）　市、县人民政府应当在羊卓雍错流域逐步完善城乡污水处理设施建设，加强生产生活污水治理。
层级履行核对
-/
def check_0a781e34c219_13 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "在羊卓雍错流域逐步完善城乡污水处理设施建设，加强生产生活污水治理"⟩
theorem rule_0a781e34c219_13 (e : Evidence) :
    review check_0a781e34c219_13 e = .differentLevel ↔
    (e check_0a781e34c219_13).area = .yes ∧ ∃ k, (e check_0a781e34c219_13).category = some k ∧
      k ∉ check_0a781e34c219_13.named := other_level_iff check_0a781e34c219_13 e
example : tests check_0a781e34c219_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第十四条（节选）　市、县人民政府应当在羊卓雍错流域统筹建设城乡垃圾分类收集、运输、处理设施，实现垃圾无害化处理和资源化利用。
层级履行核对
-/
def check_0a781e34c219_14 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "在羊卓雍错流域统筹建设城乡垃圾分类收集、运输、处理设施，实现垃圾无害化处理和资源化利用"⟩
theorem rule_0a781e34c219_14 (e : Evidence) :
    review check_0a781e34c219_14 e = .differentLevel ↔
    (e check_0a781e34c219_14).area = .yes ∧ ∃ k, (e check_0a781e34c219_14).category = some k ∧
      k ∉ check_0a781e34c219_14.named := other_level_iff check_0a781e34c219_14 e
example : tests check_0a781e34c219_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第十五条（节选）　市、县人民政府应当在羊卓雍错流域加强畜禽养殖监管，划分畜禽养殖禁养区。
层级履行核对
-/
def check_0a781e34c219_15 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "在羊卓雍错流域加强畜禽养殖监管，划分畜禽养殖禁养区"⟩
theorem rule_0a781e34c219_15 (e : Evidence) :
    review check_0a781e34c219_15 e = .differentLevel ↔
    (e check_0a781e34c219_15).area = .yes ∧ ∃ k, (e check_0a781e34c219_15).category = some k ∧
      k ∉ check_0a781e34c219_15.named := other_level_iff check_0a781e34c219_15 e
example : tests check_0a781e34c219_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第十三条（节选）　市、县（区、市）人民政府应当在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志。
层级履行核对
-/
def check_aa2f5b14d9e3_13 : Rule :=
  ⟨"市、县（区、市）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志"⟩
theorem rule_aa2f5b14d9e3_13 (e : Evidence) :
    review check_aa2f5b14d9e3_13 e = .differentLevel ↔
    (e check_aa2f5b14d9e3_13).area = .yes ∧ ∃ k, (e check_aa2f5b14d9e3_13).category = some k ∧
      k ∉ check_aa2f5b14d9e3_13.named := other_level_iff check_aa2f5b14d9e3_13 e
example : tests check_aa2f5b14d9e3_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
