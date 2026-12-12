import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当对诉求反映集中的高频次、共性问题，进行重点治理。
层级履行核对
-/
def check_59eb8441898c_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对诉求反映集中的高频次、共性问题，进行重点治理"⟩
theorem rule_59eb8441898c_33 (e : Evidence) :
    review check_59eb8441898c_33 e = .differentLevel ↔
    (e check_59eb8441898c_33).area = .yes ∧ ∃ k, (e check_59eb8441898c_33).category = some k ∧
      k ∉ check_59eb8441898c_33.named := other_level_iff check_59eb8441898c_33 e
example : tests check_59eb8441898c_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第九条（节选）　市人民政府负责协调化龙山保护区管理机构与镇坪县、平利县人民政府及其有关部门、镇人民政府、村（居）民委员会等有关单位，建立健全联合保护机制，依法制定化龙山保护区的联合保护公约和章程，协调做好森林防火、林地管理等保护和管理工作。
层级职责核对
-/
def check_bc198767c740_9 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "协调化龙山保护区管理机构与镇坪县、平利县人民政府及其有关部门、镇人民政府、村（居）民委员会等有关单位，建立健全联合保护机制，依法制定化龙山保护区的联合保护公约和章程，协调做好森林防火、林地管理等保护和管理工作"⟩
theorem rule_bc198767c740_9 (e : Evidence) :
    review check_bc198767c740_9 e = .differentLevel ↔
    (e check_bc198767c740_9).area = .yes ∧ ∃ k, (e check_bc198767c740_9).category = some k ∧
      k ∉ check_bc198767c740_9.named := other_level_iff check_bc198767c740_9 e
example : tests check_bc198767c740_9 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第六条（节选）　市、县（市、区）人民政府负责历史文化街区的保护利用与管理工作，将历史文化街区保护利用工作纳入国民经济和社会发展规划，所需经费列入本级财政预算。
层级职责核对
-/
def check_32044757cabb_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "历史文化街区的保护利用与管理工作，将历史文化街区保护利用工作纳入国民经济和社会发展规划，所需经费列入本级财政预算"⟩
theorem rule_32044757cabb_6 (e : Evidence) :
    review check_32044757cabb_6 e = .differentLevel ↔
    (e check_32044757cabb_6).area = .yes ∧ ∃ k, (e check_32044757cabb_6).category = some k ∧
      k ∉ check_32044757cabb_6.named := other_level_iff check_32044757cabb_6 e
example : tests check_32044757cabb_6 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第二十六条（节选）　市、县（市、区）人民政府和有关部门应当发挥历史文化街区的社会教育功能，挖掘阐释文化价值和精神内涵，弘扬中华优秀历史文化，彰显城市精神和乡风文明。
层级履行核对
-/
def check_32044757cabb_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "发挥历史文化街区的社会教育功能，挖掘阐释文化价值和精神内涵，弘扬中华优秀历史文化，彰显城市精神和乡风文明"⟩
theorem rule_32044757cabb_26 (e : Evidence) :
    review check_32044757cabb_26 e = .differentLevel ↔
    (e check_32044757cabb_26).area = .yes ∧ ∃ k, (e check_32044757cabb_26).category = some k ∧
      k ∉ check_32044757cabb_26.named := other_level_iff check_32044757cabb_26 e
example : tests check_32044757cabb_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第五条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门负责本行政区域内城市排水与污水处理的监督管理工作，统筹组织城市排水与污水处理设施的规划、建设、运行和维护。
层级职责核对
-/
def check_9aef9bf942a0_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "住房和城乡建设主管部门"), false, .assignment, "本行政区域内城市排水与污水处理的监督管理工作，统筹组织城市排水与污水处理设施的规划、建设、运行和维护"⟩
theorem rule_9aef9bf942a0_5 (e : Evidence) :
    review check_9aef9bf942a0_5 e = .differentLevel ↔
    (e check_9aef9bf942a0_5).area = .yes ∧ ∃ k, (e check_9aef9bf942a0_5).category = some k ∧
      k ∉ check_9aef9bf942a0_5.named := other_level_iff check_9aef9bf942a0_5 e
example : tests check_9aef9bf942a0_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第十条（节选）　市、县（市、区）人民政府应当保障城市排水与污水处理设施建设用地需求。
层级履行核对
-/
def check_9aef9bf942a0_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "保障城市排水与污水处理设施建设用地需求"⟩
theorem rule_9aef9bf942a0_10 (e : Evidence) :
    review check_9aef9bf942a0_10 e = .differentLevel ↔
    (e check_9aef9bf942a0_10).area = .yes ∧ ∃ k, (e check_9aef9bf942a0_10).category = some k ∧
      k ∉ check_9aef9bf942a0_10.named := other_level_iff check_9aef9bf942a0_10 e
example : tests check_9aef9bf942a0_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第十六条（节选）　市、县（市、区）人民政府应当将适老化改造纳入城市更新、城镇老旧小区改造、农村危房改造、农村人居环境整治提升统筹推进，支持已建成的多层住宅加装电梯，在公共活动空间增设适合老年人活动、休息的设施。
层级履行核对
-/
def check_7b9186209e1a_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将适老化改造纳入城市更新、城镇老旧小区改造、农村危房改造、农村人居环境整治提升统筹推进，支持已建成的多层住宅加装电梯，在公共活动空间增设适合老年人活动、休息的设施"⟩
theorem rule_7b9186209e1a_16 (e : Evidence) :
    review check_7b9186209e1a_16 e = .differentLevel ↔
    (e check_7b9186209e1a_16).area = .yes ∧ ∃ k, (e check_7b9186209e1a_16).category = some k ∧
      k ∉ check_7b9186209e1a_16.named := other_level_iff check_7b9186209e1a_16 e
example : tests check_7b9186209e1a_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第十七条（节选）　市、县（市、区）人民政府应当制定重点治理行为清单并组织专项整治，治理情况向社会公布。
层级履行核对
-/
def check_a08ed858e78d_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定重点治理行为清单并组织专项整治，治理情况向社会公布"⟩
theorem rule_a08ed858e78d_17 (e : Evidence) :
    review check_a08ed858e78d_17 e = .differentLevel ↔
    (e check_a08ed858e78d_17).area = .yes ∧ ∃ k, (e check_a08ed858e78d_17).category = some k ∧
      k ∉ check_a08ed858e78d_17.named := other_level_iff check_a08ed858e78d_17 e
example : tests check_a08ed858e78d_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第十七条（节选）　市、县（市、区）人民政府应当坚持水质保护优先，依法规范渔业养殖、包装饮用水、亲水旅游、水电能源、航运等涉水产业发展，合理利用汉江流域水资源，促进绿色循环产业发展。
层级履行核对
-/
def check_cd8b0bce80e4_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持水质保护优先，依法规范渔业养殖、包装饮用水、亲水旅游、水电能源、航运等涉水产业发展，合理利用汉江流域水资源，促进绿色循环产业发展"⟩
theorem rule_cd8b0bce80e4_17 (e : Evidence) :
    review check_cd8b0bce80e4_17 e = .differentLevel ↔
    (e check_cd8b0bce80e4_17).area = .yes ∧ ∃ k, (e check_cd8b0bce80e4_17).category = some k ∧
      k ∉ check_cd8b0bce80e4_17.named := other_level_iff check_cd8b0bce80e4_17 e
example : tests check_cd8b0bce80e4_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第十二条（节选）　市、县（市、区）人民政府应当优化城乡空间结构，通过优化城镇功能、完善城乡布局、创新管理体制机制，提高城镇综合承载能力和空间资源利用效率。
层级履行核对
-/
def check_5d7e0c0b3893_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "优化城乡空间结构，通过优化城镇功能、完善城乡布局、创新管理体制机制，提高城镇综合承载能力和空间资源利用效率"⟩
theorem rule_5d7e0c0b3893_12 (e : Evidence) :
    review check_5d7e0c0b3893_12 e = .differentLevel ↔
    (e check_5d7e0c0b3893_12).area = .yes ∧ ∃ k, (e check_5d7e0c0b3893_12).category = some k ∧
      k ∉ check_5d7e0c0b3893_12.named := other_level_iff check_5d7e0c0b3893_12 e
example : tests check_5d7e0c0b3893_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强对本行政区域的大气环境质量监督管理，严格执行国家和地方大气污染物排放标准，控制或者逐步削减大气污染物排放量，提高大气环境空气质量。
层级履行核对
-/
def check_5d7e0c0b3893_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强对本行政区域的大气环境质量监督管理，严格执行国家和地方大气污染物排放标准，控制或者逐步削减大气污染物排放量，提高大气环境空气质量"⟩
theorem rule_5d7e0c0b3893_21 (e : Evidence) :
    review check_5d7e0c0b3893_21 e = .differentLevel ↔
    (e check_5d7e0c0b3893_21).area = .yes ∧ ∃ k, (e check_5d7e0c0b3893_21).category = some k ∧
      k ∉ check_5d7e0c0b3893_21.named := other_level_iff check_5d7e0c0b3893_21 e
example : tests check_5d7e0c0b3893_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当发展生态农业，推行生态循环种养模式，实施农业投入品减量增效，培育提升绿色农业品牌，促进绿色富硒有机农产品、地理标志农产品发展，壮大绿色特色农业产业。
层级履行核对
-/
def check_5d7e0c0b3893_36 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发展生态农业，推行生态循环种养模式，实施农业投入品减量增效，培育提升绿色农业品牌，促进绿色富硒有机农产品、地理标志农产品发展，壮大绿色特色农业产业"⟩
theorem rule_5d7e0c0b3893_36 (e : Evidence) :
    review check_5d7e0c0b3893_36 e = .differentLevel ↔
    (e check_5d7e0c0b3893_36).area = .yes ∧ ∃ k, (e check_5d7e0c0b3893_36).category = some k ∧
      k ∉ check_5d7e0c0b3893_36.named := other_level_iff check_5d7e0c0b3893_36 e
example : tests check_5d7e0c0b3893_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当引导和支持金融机构、地方金融组织加大绿色金融产品和服务创新，为新技术、新能源、新材料、新业态等绿色产业提供金融产品和服务。
层级履行核对
-/
def check_5d7e0c0b3893_41 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "引导和支持金融机构、地方金融组织加大绿色金融产品和服务创新，为新技术、新能源、新材料、新业态等绿色产业提供金融产品和服务"⟩
theorem rule_5d7e0c0b3893_41 (e : Evidence) :
    review check_5d7e0c0b3893_41 e = .differentLevel ↔
    (e check_5d7e0c0b3893_41).area = .yes ∧ ∃ k, (e check_5d7e0c0b3893_41).category = some k ∧
      k ∉ check_5d7e0c0b3893_41.named := other_level_iff check_5d7e0c0b3893_41 e
example : tests check_5d7e0c0b3893_41 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第七条（节选）　市、县（市、区）人民政府应当对本行政区域内的文物古迹、文化遗产、野生动植物、地质遗迹等旅游资源进行普查、评估，建立旅游资源库，协调生态旅游资源保护与开发。
层级履行核对
-/
def check_4bfbf97d6eb8_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对本行政区域内的文物古迹、文化遗产、野生动植物、地质遗迹等旅游资源进行普查、评估，建立旅游资源库，协调生态旅游资源保护与开发"⟩
theorem rule_4bfbf97d6eb8_7 (e : Evidence) :
    review check_4bfbf97d6eb8_7 e = .differentLevel ↔
    (e check_4bfbf97d6eb8_7).area = .yes ∧ ∃ k, (e check_4bfbf97d6eb8_7).category = some k ∧
      k ∉ check_4bfbf97d6eb8_7.named := other_level_iff check_4bfbf97d6eb8_7 e
example : tests check_4bfbf97d6eb8_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当保护、传承安康特色美食制作技艺，开发具有安康特色的餐饮项目，扶持特色餐饮品牌，建立本地特色美食品牌推荐名录，鼓励和支持各类餐饮业态与生态旅游融合发展。
层级履行核对
-/
def check_4bfbf97d6eb8_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "保护、传承安康特色美食制作技艺，开发具有安康特色的餐饮项目，扶持特色餐饮品牌，建立本地特色美食品牌推荐名录，鼓励和支持各类餐饮业态与生态旅游融合发展"⟩
theorem rule_4bfbf97d6eb8_28 (e : Evidence) :
    review check_4bfbf97d6eb8_28 e = .differentLevel ↔
    (e check_4bfbf97d6eb8_28).area = .yes ∧ ∃ k, (e check_4bfbf97d6eb8_28).category = some k ∧
      k ∉ check_4bfbf97d6eb8_28.named := other_level_iff check_4bfbf97d6eb8_28 e
example : tests check_4bfbf97d6eb8_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第二十条（节选）　市人民政府文化主管部门应当加强与汉中市、商洛市相关部门之间的工作协作，通过区域会商、信息共享等方式，提高陕南民歌保护传承发展水平。
层级履行核对
-/
def check_335dc8225a58_20 : Rule :=
  ⟨"市人民政府", [.city], (some "文化主管部门"), false, .duty, "加强与汉中市、商洛市相关部门之间的工作协作，通过区域会商、信息共享等方式，提高陕南民歌保护传承发展水平"⟩
theorem rule_335dc8225a58_20 (e : Evidence) :
    review check_335dc8225a58_20 e = .differentLevel ↔
    (e check_335dc8225a58_20).area = .yes ∧ ∃ k, (e check_335dc8225a58_20).category = some k ∧
      k ∉ check_335dc8225a58_20.named := other_level_iff check_335dc8225a58_20 e
example : tests check_335dc8225a58_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强和支持陕南民歌保护传承发展研究工作。
层级履行核对
-/
def check_335dc8225a58_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强和支持陕南民歌保护传承发展研究工作"⟩
theorem rule_335dc8225a58_21 (e : Evidence) :
    review check_335dc8225a58_21 e = .differentLevel ↔
    (e check_335dc8225a58_21).area = .yes ∧ ∃ k, (e check_335dc8225a58_21).category = some k ∧
      k ∉ check_335dc8225a58_21.named := other_level_iff check_335dc8225a58_21 e
example : tests check_335dc8225a58_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
