import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第十二条（节选）　市人民政府可以根据社会发展实际，增设临时或者永久禁止吸烟区域。
层级权限核对
-/
def check_0910a5af7287_12 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据社会发展实际，增设临时或者永久禁止吸烟区域"⟩
theorem rule_0910a5af7287_12 (e : Evidence) :
    review check_0910a5af7287_12 e = .differentLevel ↔
    (e check_0910a5af7287_12).area = .yes ∧ ∃ k, (e check_0910a5af7287_12).category = some k ∧
      k ∉ check_0910a5af7287_12.named := other_level_iff check_0910a5af7287_12 e
example : tests check_0910a5af7287_12 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第三条（节选）　市、县（区）人民政府应当把南北两山绿化作为生态文明建设的重要组成部分，纳入国民经济和社会发展规划和年度计划。
层级履行核对
-/
def check_c7b9dc5af577_3 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "把南北两山绿化作为生态文明建设的重要组成部分，纳入国民经济和社会发展规划和年度计划"⟩
theorem rule_c7b9dc5af577_3 (e : Evidence) :
    review check_c7b9dc5af577_3 e = .differentLevel ↔
    (e check_c7b9dc5af577_3).area = .yes ∧ ∃ k, (e check_c7b9dc5af577_3).category = some k ∧
      k ∉ check_c7b9dc5af577_3.named := other_level_iff check_c7b9dc5af577_3 e
example : tests check_c7b9dc5af577_3 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第十四条（节选）　市、县（区）人民政府应当依据法律、法规和国家、省级产业政策，执行安全生产禁止和限制类产业目录。
层级履行核对
-/
def check_8329ec8dcfcf_14 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依据法律、法规和国家、省级产业政策，执行安全生产禁止和限制类产业目录"⟩
theorem rule_8329ec8dcfcf_14 (e : Evidence) :
    review check_8329ec8dcfcf_14 e = .differentLevel ↔
    (e check_8329ec8dcfcf_14).area = .yes ∧ ∃ k, (e check_8329ec8dcfcf_14).category = some k ∧
      k ∉ check_8329ec8dcfcf_14.named := other_level_iff check_8329ec8dcfcf_14 e
example : tests check_8329ec8dcfcf_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门应当根据安全风险监测情况以及对安全风险信息的汇总分析，形成城市安全风险预警信息。
层级履行核对
-/
def check_8329ec8dcfcf_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "根据安全风险监测情况以及对安全风险信息的汇总分析，形成城市安全风险预警信息"⟩
theorem rule_8329ec8dcfcf_24 (e : Evidence) :
    review check_8329ec8dcfcf_24 e = .differentLevel ↔
    (e check_8329ec8dcfcf_24).area = .yes ∧ ∃ k, (e check_8329ec8dcfcf_24).category = some k ∧
      k ∉ check_8329ec8dcfcf_24.named := other_level_iff check_8329ec8dcfcf_24 e
example : tests check_8329ec8dcfcf_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第三十一条（节选）　市、县（区）人民政府及其有关部门应当持续开展城乡国土绿化，因地制宜建设城市绿色廊道，打造街心绿地、湿地和郊野公园。
层级履行核对
-/
def check_8329ec8dcfcf_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "持续开展城乡国土绿化，因地制宜建设城市绿色廊道，打造街心绿地、湿地和郊野公园"⟩
theorem rule_8329ec8dcfcf_31 (e : Evidence) :
    review check_8329ec8dcfcf_31 e = .differentLevel ↔
    (e check_8329ec8dcfcf_31).area = .yes ∧ ∃ k, (e check_8329ec8dcfcf_31).category = some k ∧
      k ∉ check_8329ec8dcfcf_31.named := other_level_iff check_8329ec8dcfcf_31 e
example : tests check_8329ec8dcfcf_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第四十三条（节选）　市、县（区）人民政府及其有关部门应当以黄河兰州段沿岸沿线为重点，完善防洪监测预警机制，健全防洪减灾体系，加强防洪工程运行管护，因地制宜采取河道清障、清淤疏浚、岸坡整治、堤防加固、水土保持、河湖管护等治理措施，提高防洪能力，保障防洪安全。
层级履行核对
-/
def check_8329ec8dcfcf_43 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "以黄河兰州段沿岸沿线为重点，完善防洪监测预警机制，健全防洪减灾体系，加强防洪工程运行管护，因地制宜采取河道清障、清淤疏浚、岸坡整治、堤防加固、水土保持、河湖管护等治理措施，提高防洪能力，保障防洪安全"⟩
theorem rule_8329ec8dcfcf_43 (e : Evidence) :
    review check_8329ec8dcfcf_43 e = .differentLevel ↔
    (e check_8329ec8dcfcf_43).area = .yes ∧ ∃ k, (e check_8329ec8dcfcf_43).category = some k ∧
      k ∉ check_8329ec8dcfcf_43.named := other_level_iff check_8329ec8dcfcf_43 e
example : tests check_8329ec8dcfcf_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第五十一条（节选）　市、县（区）人民政府及其有关部门应当在国土空间规划中合理布局应急避难场所，将城镇广场、绿地、体育场、学校、公园、人防工程以及疏散基地等适宜场所确定为公共安全应急避难场所，公示具体位置，设置明显标志，确保基本设施齐全并正常使用。
层级履行核对
-/
def check_8329ec8dcfcf_51 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "在国土空间规划中合理布局应急避难场所，将城镇广场、绿地、体育场、学校、公园、人防工程以及疏散基地等适宜场所确定为公共安全应急避难场所，公示具体位置，设置明显标志，确保基本设施齐全并正常使用"⟩
theorem rule_8329ec8dcfcf_51 (e : Evidence) :
    review check_8329ec8dcfcf_51 e = .differentLevel ↔
    (e check_8329ec8dcfcf_51).area = .yes ∧ ∃ k, (e check_8329ec8dcfcf_51).category = some k ∧
      k ∉ check_8329ec8dcfcf_51.named := other_level_iff check_8329ec8dcfcf_51 e
example : tests check_8329ec8dcfcf_51 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第二十四条（节选）　市、县（区）人民政府应当积极扩大城市天然气用户和连片集中供热范围，改变燃料结构，鼓励、支持净菜进城和回收、利用废旧物资，减少城市垃圾。
层级履行核对
-/
def check_1fa8fa7fea79_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "积极扩大城市天然气用户和连片集中供热范围，改变燃料结构，鼓励、支持净菜进城和回收、利用废旧物资，减少城市垃圾"⟩
theorem rule_1fa8fa7fea79_24 (e : Evidence) :
    review check_1fa8fa7fea79_24 e = .differentLevel ↔
    (e check_1fa8fa7fea79_24).area = .yes ∧ ∃ k, (e check_1fa8fa7fea79_24).category = some k ∧
      k ∉ check_1fa8fa7fea79_24.named := other_level_iff check_1fa8fa7fea79_24 e
example : tests check_1fa8fa7fea79_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第四条（节选）　市、县（区）人民政府负责本辖区范围内的大气污染防治工作，将大气污染防治工作纳入本级国民经济和社会发展规划，大气污染防治经费列入本级财政预算。
层级职责核对
-/
def check_50618bb65177_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本辖区范围内的大气污染防治工作，将大气污染防治工作纳入本级国民经济和社会发展规划，大气污染防治经费列入本级财政预算"⟩
theorem rule_50618bb65177_4 (e : Evidence) :
    review check_50618bb65177_4 e = .differentLevel ↔
    (e check_50618bb65177_4).area = .yes ∧ ∃ k, (e check_50618bb65177_4).category = some k ∧
      k ∉ check_50618bb65177_4.named := other_level_iff check_50618bb65177_4 e
example : tests check_50618bb65177_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第八条（节选）　市、县（区）人民政府应当制定政策，推广绿色建筑，采用先进的大气污染防治技术，使用清洁能源。
层级履行核对
-/
def check_50618bb65177_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "制定政策，推广绿色建筑，采用先进的大气污染防治技术，使用清洁能源"⟩
theorem rule_50618bb65177_8 (e : Evidence) :
    review check_50618bb65177_8 e = .differentLevel ↔
    (e check_50618bb65177_8).area = .yes ∧ ∃ k, (e check_50618bb65177_8).category = some k ∧
      k ∉ check_50618bb65177_8.named := other_level_iff check_50618bb65177_8 e
example : tests check_50618bb65177_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第三十条（节选）　市、县（区）人民政府应当采取措施，加强散煤的管理，禁止销售不符合散煤质量标准的煤炭，鼓励居民燃用优质煤炭和洁净型煤，推广节能环保型炉灶。
层级履行核对
-/
def check_50618bb65177_30 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "采取措施，加强散煤的管理，禁止销售不符合散煤质量标准的煤炭，鼓励居民燃用优质煤炭和洁净型煤，推广节能环保型炉灶"⟩
theorem rule_50618bb65177_30 (e : Evidence) :
    review check_50618bb65177_30 e = .differentLevel ↔
    (e check_50618bb65177_30).area = .yes ∧ ∃ k, (e check_50618bb65177_30).category = some k ∧
      k ∉ check_50618bb65177_30.named := other_level_iff check_50618bb65177_30 e
example : tests check_50618bb65177_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第八条（节选）　市、县（区）人民政府应当对客运出租汽车行业拾金不昧、救死扶伤、见义勇为等事迹突出的单位和个人按照国家有关规定予以表彰奖励。
层级履行核对
-/
def check_b5f79c8eeb78_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对客运出租汽车行业拾金不昧、救死扶伤、见义勇为等事迹突出的单位和个人按照国家有关规定予以表彰奖励"⟩
theorem rule_b5f79c8eeb78_8 (e : Evidence) :
    review check_b5f79c8eeb78_8 e = .differentLevel ↔
    (e check_b5f79c8eeb78_8).area = .yes ∧ ∃ k, (e check_b5f79c8eeb78_8).category = some k ∧
      k ∉ check_b5f79c8eeb78_8.named := other_level_iff check_b5f79c8eeb78_8 e
example : tests check_b5f79c8eeb78_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第十一条（节选）　市、县（区）人民政府及其有关部门应当科学规划、合理设计，完善公共设施的建设和管理，保障公共设施完好和正常使用。
层级履行核对
-/
def check_24ab4220355f_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "科学规划、合理设计，完善公共设施的建设和管理，保障公共设施完好和正常使用"⟩
theorem rule_24ab4220355f_11 (e : Evidence) :
    review check_24ab4220355f_11 e = .differentLevel ↔
    (e check_24ab4220355f_11).area = .yes ∧ ∃ k, (e check_24ab4220355f_11).category = some k ∧
      k ∉ check_24ab4220355f_11.named := other_level_iff check_24ab4220355f_11 e
example : tests check_24ab4220355f_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第七条（节选）　市、县（区）人民政府应当加强并改善城市交通管理，优化道路设置，完善道路交通配套设施，保障人行道和非机动车道的连续、畅通，改善机动车道路通行状况，减少交通拥堵，防治机动车怠速和低速行驶造成的污染。
层级履行核对
-/
def check_cb1297de6897_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强并改善城市交通管理，优化道路设置，完善道路交通配套设施，保障人行道和非机动车道的连续、畅通，改善机动车道路通行状况，减少交通拥堵，防治机动车怠速和低速行驶造成的污染"⟩
theorem rule_cb1297de6897_7 (e : Evidence) :
    review check_cb1297de6897_7 e = .differentLevel ↔
    (e check_cb1297de6897_7).area = .yes ∧ ∃ k, (e check_cb1297de6897_7).category = some k ∧
      k ∉ check_cb1297de6897_7.named := other_level_iff check_cb1297de6897_7 e
example : tests check_cb1297de6897_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第二十七条（节选）　市、县（区）人民政府及有关部门应当根据气象灾害发生情况，依照《中华人民共和国突发事件应对法》的规定及时采取应急处置措施；
层级履行核对
-/
def check_dd3e8bf2a08b_27 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "根据气象灾害发生情况，依照《中华人民共和国突发事件应对法》的规定及时采取应急处置措施"⟩
theorem rule_dd3e8bf2a08b_27 (e : Evidence) :
    review check_dd3e8bf2a08b_27 e = .differentLevel ↔
    (e check_dd3e8bf2a08b_27).area = .yes ∧ ∃ k, (e check_dd3e8bf2a08b_27).category = some k ∧
      k ∉ check_dd3e8bf2a08b_27.named := other_level_iff check_dd3e8bf2a08b_27 e
example : tests check_dd3e8bf2a08b_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第六条（节选）　市、县（区）人民政府应当对在爱国卫生工作中作出显著成绩的单位和个人，给予表彰、奖励。
层级履行核对
-/
def check_8633607682b5_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在爱国卫生工作中作出显著成绩的单位和个人，给予表彰、奖励"⟩
theorem rule_8633607682b5_6 (e : Evidence) :
    review check_8633607682b5_6 e = .differentLevel ↔
    (e check_8633607682b5_6).area = .yes ∧ ∃ k, (e check_8633607682b5_6).category = some k ∧
      k ∉ check_8633607682b5_6.named := other_level_iff check_8633607682b5_6 e
example : tests check_8633607682b5_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第二十六条（节选）　市、县（区）人民政府应当制定和实施卫生创建规划和计划，按照国家和省有关规定，组织开展各级各类卫生创建活动。
层级履行核对
-/
def check_8633607682b5_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "制定和实施卫生创建规划和计划，按照国家和省有关规定，组织开展各级各类卫生创建活动"⟩
theorem rule_8633607682b5_26 (e : Evidence) :
    review check_8633607682b5_26 e = .differentLevel ↔
    (e check_8633607682b5_26).area = .yes ∧ ∃ k, (e check_8633607682b5_26).category = some k ∧
      k ∉ check_8633607682b5_26.named := other_level_iff check_8633607682b5_26 e
example : tests check_8633607682b5_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第二十七条（节选）　市、县（区）人民政府应当积极探索和推进健康城市、健康镇村、健康社区、健康单位、健康家庭建设工作，不断完善健康服务，培育健康生活方式，构建健康社会。
层级履行核对
-/
def check_8633607682b5_27 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "积极探索和推进健康城市、健康镇村、健康社区、健康单位、健康家庭建设工作，不断完善健康服务，培育健康生活方式，构建健康社会"⟩
theorem rule_8633607682b5_27 (e : Evidence) :
    review check_8633607682b5_27 e = .differentLevel ↔
    (e check_8633607682b5_27).area = .yes ∧ ∃ k, (e check_8633607682b5_27).category = some k ∧
      k ∉ check_8633607682b5_27.named := other_level_iff check_8633607682b5_27 e
example : tests check_8633607682b5_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第六条（节选）　市、县（区）人民政府应当建立和完善促进科学技术进步的知识产权保护措施。
层级履行核对
-/
def check_7e245bdd920b_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立和完善促进科学技术进步的知识产权保护措施"⟩
theorem rule_7e245bdd920b_6 (e : Evidence) :
    review check_7e245bdd920b_6 e = .differentLevel ↔
    (e check_7e245bdd920b_6).area = .yes ∧ ∃ k, (e check_7e245bdd920b_6).category = some k ∧
      k ∉ check_7e245bdd920b_6.named := other_level_iff check_7e245bdd920b_6 e
example : tests check_7e245bdd920b_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第八条（节选）　市、县（区）人民政府应当营造尊重知识、尊重人才和有利于科学技术进步的社会环境。
层级履行核对
-/
def check_7e245bdd920b_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "营造尊重知识、尊重人才和有利于科学技术进步的社会环境"⟩
theorem rule_7e245bdd920b_8 (e : Evidence) :
    review check_7e245bdd920b_8 e = .differentLevel ↔
    (e check_7e245bdd920b_8).area = .yes ∧ ∃ k, (e check_7e245bdd920b_8).category = some k ∧
      k ∉ check_7e245bdd920b_8.named := other_level_iff check_7e245bdd920b_8 e
example : tests check_7e245bdd920b_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第十二条（节选）　市、县（区）人民政府应当积极培育和发展技术市场，促进技术交易和技术服务，支持技术要素入股投资，促进科技成果转化为现实生产力。
层级履行核对
-/
def check_7e245bdd920b_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "积极培育和发展技术市场，促进技术交易和技术服务，支持技术要素入股投资，促进科技成果转化为现实生产力"⟩
theorem rule_7e245bdd920b_12 (e : Evidence) :
    review check_7e245bdd920b_12 e = .differentLevel ↔
    (e check_7e245bdd920b_12).area = .yes ∧ ∃ k, (e check_7e245bdd920b_12).category = some k ∧
      k ∉ check_7e245bdd920b_12.named := other_level_iff check_7e245bdd920b_12 e
example : tests check_7e245bdd920b_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第十三条（节选）　市、县（区）人民政府应当鼓励和支持公民、法人或者其他组织依法开展科学技术交流与合作，支持企业引进、消化、吸收先进技术和进行技术再创新，积极参与国际竞争。
层级履行核对
-/
def check_7e245bdd920b_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "鼓励和支持公民、法人或者其他组织依法开展科学技术交流与合作，支持企业引进、消化、吸收先进技术和进行技术再创新，积极参与国际竞争"⟩
theorem rule_7e245bdd920b_13 (e : Evidence) :
    review check_7e245bdd920b_13 e = .differentLevel ↔
    (e check_7e245bdd920b_13).area = .yes ∧ ∃ k, (e check_7e245bdd920b_13).category = some k ∧
      k ∉ check_7e245bdd920b_13.named := other_level_iff check_7e245bdd920b_13 e
example : tests check_7e245bdd920b_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第二十一条（节选）　市、县（区）人民政府应当设立科技型中小微企业创新资金，通过评估和选优，增加对科技型中小微企业在中试阶段的扶持，资助科技型中小微企业开发新产品、运用新技术，扶持具有创新优势的科技型中小微企业加速发展。
层级履行核对
-/
def check_7e245bdd920b_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "设立科技型中小微企业创新资金，通过评估和选优，增加对科技型中小微企业在中试阶段的扶持，资助科技型中小微企业开发新产品、运用新技术，扶持具有创新优势的科技型中小微企业加速发展"⟩
theorem rule_7e245bdd920b_21 (e : Evidence) :
    review check_7e245bdd920b_21 e = .differentLevel ↔
    (e check_7e245bdd920b_21).area = .yes ∧ ∃ k, (e check_7e245bdd920b_21).category = some k ∧
      k ∉ check_7e245bdd920b_21.named := other_level_iff check_7e245bdd920b_21 e
example : tests check_7e245bdd920b_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第四十二条（节选）　市、县（区）人民政府应当运用财政性科技资金，通过事前资助、事后补助、贷款贴息、资本金注入、风险投资跟进等方式，引导社会资金投向科技创新和高新技术产业。
层级履行核对
-/
def check_7e245bdd920b_42 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "运用财政性科技资金，通过事前资助、事后补助、贷款贴息、资本金注入、风险投资跟进等方式，引导社会资金投向科技创新和高新技术产业"⟩
theorem rule_7e245bdd920b_42 (e : Evidence) :
    review check_7e245bdd920b_42 e = .differentLevel ↔
    (e check_7e245bdd920b_42).area = .yes ∧ ∃ k, (e check_7e245bdd920b_42).category = some k ∧
      k ∉ check_7e245bdd920b_42.named := other_level_iff check_7e245bdd920b_42 e
example : tests check_7e245bdd920b_42 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第七条（节选）　市、县（区）人民政府应当对在黄河文化保护传承弘扬工作中做出突出贡献的单位和个人，按照国家有关规定予以表彰和奖励。
层级履行核对
-/
def check_e5b7f3e671d2_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对在黄河文化保护传承弘扬工作中做出突出贡献的单位和个人，按照国家有关规定予以表彰和奖励"⟩
theorem rule_e5b7f3e671d2_7 (e : Evidence) :
    review check_e5b7f3e671d2_7 e = .differentLevel ↔
    (e check_e5b7f3e671d2_7).area = .yes ∧ ∃ k, (e check_e5b7f3e671d2_7).category = some k ∧
      k ∉ check_e5b7f3e671d2_7.named := other_level_iff check_e5b7f3e671d2_7 e
example : tests check_e5b7f3e671d2_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门应当将黄河文化资源保护与生态环境保护修复、河道岸线治理管护、文化和旅游融合发展以及城乡区域统筹协调相结合，加强黄河文化的系统性、整体性保护。
层级履行核对
-/
def check_e5b7f3e671d2_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "将黄河文化资源保护与生态环境保护修复、河道岸线治理管护、文化和旅游融合发展以及城乡区域统筹协调相结合，加强黄河文化的系统性、整体性保护"⟩
theorem rule_e5b7f3e671d2_9 (e : Evidence) :
    review check_e5b7f3e671d2_9 e = .differentLevel ↔
    (e check_e5b7f3e671d2_9).area = .yes ∧ ∃ k, (e check_e5b7f3e671d2_9).category = some k ∧
      k ∉ check_e5b7f3e671d2_9.named := other_level_iff check_e5b7f3e671d2_9 e
example : tests check_e5b7f3e671d2_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第十九条（节选）　市、县（区）人民政府及其有关部门应当系统推进历史文化保护与城市更新协调发展，改善历史文化名城名镇名村、历史文化街区的基础设施、公共服务设施和人居环境，重点推进金城关、河口古民居群、西固工业遗产片区等区域的保护整治，强化其历史风貌完整性，创建国家历史文化名城名镇名村。
层级履行核对
-/
def check_e5b7f3e671d2_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "系统推进历史文化保护与城市更新协调发展，改善历史文化名城名镇名村、历史文化街区的基础设施、公共服务设施和人居环境，重点推进金城关、河口古民居群、西固工业遗产片区等区域的保护整治，强化其历史风貌完整性，创建国家历史文化名城名镇名村"⟩
theorem rule_e5b7f3e671d2_19 (e : Evidence) :
    review check_e5b7f3e671d2_19 e = .differentLevel ↔
    (e check_e5b7f3e671d2_19).area = .yes ∧ ∃ k, (e check_e5b7f3e671d2_19).category = some k ∧
      k ∉ check_e5b7f3e671d2_19.named := other_level_iff check_e5b7f3e671d2_19 e
example : tests check_e5b7f3e671d2_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第二十二条（节选）　市、县（区）人民政府应当按照真实性、整体性和传承性保护的要求，结合黄河文化的历史脉络与地域特征，推进黄河文化资源的创造性转化与创新性发展，赋能城市发展、促进乡村振兴、丰富人民精神文化生活。
层级履行核对
-/
def check_e5b7f3e671d2_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照真实性、整体性和传承性保护的要求，结合黄河文化的历史脉络与地域特征，推进黄河文化资源的创造性转化与创新性发展，赋能城市发展、促进乡村振兴、丰富人民精神文化生活"⟩
theorem rule_e5b7f3e671d2_22 (e : Evidence) :
    review check_e5b7f3e671d2_22 e = .differentLevel ↔
    (e check_e5b7f3e671d2_22).area = .yes ∧ ∃ k, (e check_e5b7f3e671d2_22).category = some k ∧
      k ∉ check_e5b7f3e671d2_22.named := other_level_iff check_e5b7f3e671d2_22 e
example : tests check_e5b7f3e671d2_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第二十八条（节选）　市、县（区）人民政府应当整合黄河文化资源，按照相关规划与规定要求，依法推进落实黄河国家文化公园兰州段建设任务，突出桥梁文化、水车文化、皮筏文化、渡口文化、彩陶文化和奇石文化等特色黄河文化资源，构建黄河文化标识体系，推进文化兰州建设。
层级履行核对
-/
def check_e5b7f3e671d2_28 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "整合黄河文化资源，按照相关规划与规定要求，依法推进落实黄河国家文化公园兰州段建设任务，突出桥梁文化、水车文化、皮筏文化、渡口文化、彩陶文化和奇石文化等特色黄河文化资源，构建黄河文化标识体系，推进文化兰州建设"⟩
theorem rule_e5b7f3e671d2_28 (e : Evidence) :
    review check_e5b7f3e671d2_28 e = .differentLevel ↔
    (e check_e5b7f3e671d2_28).area = .yes ∧ ∃ k, (e check_e5b7f3e671d2_28).category = some k ∧
      k ∉ check_e5b7f3e671d2_28.named := other_level_iff check_e5b7f3e671d2_28 e
example : tests check_e5b7f3e671d2_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门应当将黄河文化保护传承弘扬与乡村振兴战略相结合，挖掘和整合农耕文化资源，支持兰派民居、特色村镇、乡村振兴示范带建设，推动开展以农事体验、节气节庆、田园观光等为主题的乡村文化旅游活动，培育、打造具有农耕特色的黄河文化富民产业。
层级履行核对
-/
def check_e5b7f3e671d2_30 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "将黄河文化保护传承弘扬与乡村振兴战略相结合，挖掘和整合农耕文化资源，支持兰派民居、特色村镇、乡村振兴示范带建设，推动开展以农事体验、节气节庆、田园观光等为主题的乡村文化旅游活动，培育、打造具有农耕特色的黄河文化富民产业"⟩
theorem rule_e5b7f3e671d2_30 (e : Evidence) :
    review check_e5b7f3e671d2_30 e = .differentLevel ↔
    (e check_e5b7f3e671d2_30).area = .yes ∧ ∃ k, (e check_e5b7f3e671d2_30).category = some k ∧
      k ∉ check_e5b7f3e671d2_30.named := other_level_iff check_e5b7f3e671d2_30 e
example : tests check_e5b7f3e671d2_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第十二条（节选）　市、县（区）人民政府应当科学规划，支持、引导构建兰州牛肉拉面原材料种植养殖、生产加工、物流配送的全产业链体系，推动兰州牛肉拉面原材料供给标准化、规模化、品牌化。
层级履行核对
-/
def check_738d7c8bed5c_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "科学规划，支持、引导构建兰州牛肉拉面原材料种植养殖、生产加工、物流配送的全产业链体系，推动兰州牛肉拉面原材料供给标准化、规模化、品牌化"⟩
theorem rule_738d7c8bed5c_12 (e : Evidence) :
    review check_738d7c8bed5c_12 e = .differentLevel ↔
    (e check_738d7c8bed5c_12).area = .yes ∧ ∃ k, (e check_738d7c8bed5c_12).category = some k ∧
      k ∉ check_738d7c8bed5c_12.named := other_level_iff check_738d7c8bed5c_12 e
example : tests check_738d7c8bed5c_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第三十五条（节选）　市、县（区）人民政府及其有关部门应当科学规划兰州牛肉拉面产业园区布局，引导社会资本参与产业园区建设，推动原材料生产加工、预处理、预包装食品生产销售以及相关电子商务、快递物流、包装印刷等市场主体入驻产业园区，打造兰州牛肉拉面产业集群。
层级履行核对
-/
def check_738d7c8bed5c_35 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "科学规划兰州牛肉拉面产业园区布局，引导社会资本参与产业园区建设，推动原材料生产加工、预处理、预包装食品生产销售以及相关电子商务、快递物流、包装印刷等市场主体入驻产业园区，打造兰州牛肉拉面产业集群"⟩
theorem rule_738d7c8bed5c_35 (e : Evidence) :
    review check_738d7c8bed5c_35 e = .differentLevel ↔
    (e check_738d7c8bed5c_35).area = .yes ∧ ∃ k, (e check_738d7c8bed5c_35).category = some k ∧
      k ∉ check_738d7c8bed5c_35.named := other_level_iff check_738d7c8bed5c_35 e
example : tests check_738d7c8bed5c_35 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
