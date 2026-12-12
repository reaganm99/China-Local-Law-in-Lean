import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当制定和适时调整全民健身服务购买目录，确定购买服务的具体项目和内容，向公众提供公共健身服务。
层级履行核对
-/
def check_c77e3f17aa62_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定和适时调整全民健身服务购买目录，确定购买服务的具体项目和内容，向公众提供公共健身服务"⟩
theorem rule_c77e3f17aa62_23 (e : Evidence) :
    review check_c77e3f17aa62_23 e = .differentLevel ↔
    (e check_c77e3f17aa62_23).area = .yes ∧ ∃ k, (e check_c77e3f17aa62_23).category = some k ∧
      k ∉ check_c77e3f17aa62_23.named := other_level_iff check_c77e3f17aa62_23 e
example : tests check_c77e3f17aa62_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第十七条（节选）　市、县（市、区）人民政府应当推广地下综合管廊建设。
层级履行核对
-/
def check_b8fd2ca845e3_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "推广地下综合管廊建设"⟩
theorem rule_b8fd2ca845e3_17 (e : Evidence) :
    review check_b8fd2ca845e3_17 e = .differentLevel ↔
    (e check_b8fd2ca845e3_17).area = .yes ∧ ∃ k, (e check_b8fd2ca845e3_17).category = some k ∧
      k ∉ check_b8fd2ca845e3_17.named := other_level_iff check_b8fd2ca845e3_17 e
example : tests check_b8fd2ca845e3_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当通过广播、电视、报刊、网络等媒体开展海绵城市建设管理的公益宣传和舆论监督，引导全社会积极参与海绵城市建设管理。
层级履行核对
-/
def check_8e637a517c4f_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "通过广播、电视、报刊、网络等媒体开展海绵城市建设管理的公益宣传和舆论监督，引导全社会积极参与海绵城市建设管理"⟩
theorem rule_8e637a517c4f_8 (e : Evidence) :
    review check_8e637a517c4f_8 e = .differentLevel ↔
    (e check_8e637a517c4f_8).area = .yes ∧ ∃ k, (e check_8e637a517c4f_8).category = some k ∧
      k ∉ check_8e637a517c4f_8.named := other_level_iff check_8e637a517c4f_8 e
example : tests check_8e637a517c4f_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第九条（节选）　市、县（市、区）人民政府应当根据本地自然地貌形态、气候条件，按照有利于大气污染物消散的原则，科学编制国土空间规划和城市规划，控制建筑物的高度、密度，构建区域生态大气廊道。
层级履行核对
-/
def check_baec4ad0fda2_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据本地自然地貌形态、气候条件，按照有利于大气污染物消散的原则，科学编制国土空间规划和城市规划，控制建筑物的高度、密度，构建区域生态大气廊道"⟩
theorem rule_baec4ad0fda2_9 (e : Evidence) :
    review check_baec4ad0fda2_9 e = .differentLevel ↔
    (e check_baec4ad0fda2_9).area = .yes ∧ ∃ k, (e check_baec4ad0fda2_9).category = some k ∧
      k ∉ check_baec4ad0fda2_9.named := other_level_iff check_baec4ad0fda2_9 e
example : tests check_baec4ad0fda2_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当优先发展公共汽车、轨道交通等公共交通事业，规划、建设和设置有利于公众乘坐公共交通运输工具、步行或者使用非机动车的道路、公共交通枢纽站、自行车租赁服务、充电加气等基础设施，实施公共交通财政补贴，合理控制机动车保有量，降低机动车出行量和使用强度。
层级履行核对
-/
def check_baec4ad0fda2_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "优先发展公共汽车、轨道交通等公共交通事业，规划、建设和设置有利于公众乘坐公共交通运输工具、步行或者使用非机动车的道路、公共交通枢纽站、自行车租赁服务、充电加气等基础设施，实施公共交通财政补贴，合理控制机动车保有量，降低机动车出行量和使用强度"⟩
theorem rule_baec4ad0fda2_22 (e : Evidence) :
    review check_baec4ad0fda2_22 e = .differentLevel ↔
    (e check_baec4ad0fda2_22).area = .yes ∧ ∃ k, (e check_baec4ad0fda2_22).category = some k ∧
      k ∉ check_baec4ad0fda2_22.named := other_level_iff check_baec4ad0fda2_22 e
example : tests check_baec4ad0fda2_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第三条（节选）　市、县（市、区）人民政府应当遵循国家有关水质标准、规范等要求确定水源，按照饮用水水源保护的相关规划，合理布局取水口，依法划定饮用水水源地保护区或者保护范围，建立饮用水水源地保护工作机制，将饮用水水源地保护工作纳入水环境保护目标责任制考核评价体系。
层级履行核对
-/
def check_a51a1a7c7a97_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "遵循国家有关水质标准、规范等要求确定水源，按照饮用水水源保护的相关规划，合理布局取水口，依法划定饮用水水源地保护区或者保护范围，建立饮用水水源地保护工作机制，将饮用水水源地保护工作纳入水环境保护目标责任制考核评价体系"⟩
theorem rule_a51a1a7c7a97_3 (e : Evidence) :
    review check_a51a1a7c7a97_3 e = .differentLevel ↔
    (e check_a51a1a7c7a97_3).area = .yes ∧ ∃ k, (e check_a51a1a7c7a97_3).category = some k ∧
      k ∉ check_a51a1a7c7a97_3.named := other_level_iff check_a51a1a7c7a97_3 e
example : tests check_a51a1a7c7a97_3 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第七条（节选）　市、县（市、区）人民政府应当依法划定集中式饮用水水源地保护区，设置地理界标、警示标志、隔离防护设施及宣传牌，治理周边环境，保证城乡居民饮用水安全。
层级履行核对
-/
def check_a51a1a7c7a97_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依法划定集中式饮用水水源地保护区，设置地理界标、警示标志、隔离防护设施及宣传牌，治理周边环境，保证城乡居民饮用水安全"⟩
theorem rule_a51a1a7c7a97_7 (e : Evidence) :
    review check_a51a1a7c7a97_7 e = .differentLevel ↔
    (e check_a51a1a7c7a97_7).area = .yes ∧ ∃ k, (e check_a51a1a7c7a97_7).category = some k ∧
      k ∉ check_a51a1a7c7a97_7.named := other_level_iff check_a51a1a7c7a97_7 e
example : tests check_a51a1a7c7a97_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第十条（节选）　县（市、区）人民政府应当每三年开展一次分散式饮用水水源地基础环境调查，对水源地保护范围内污染状况进行综合评估，建立动态数据库。
层级履行核对
-/
def check_a51a1a7c7a97_10 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "每三年开展一次分散式饮用水水源地基础环境调查，对水源地保护范围内污染状况进行综合评估，建立动态数据库"⟩
theorem rule_a51a1a7c7a97_10 (e : Evidence) :
    review check_a51a1a7c7a97_10 e = .differentLevel ↔
    (e check_a51a1a7c7a97_10).area = .yes ∧ ∃ k, (e check_a51a1a7c7a97_10).category = some k ∧
      k ∉ check_a51a1a7c7a97_10.named := other_level_iff check_a51a1a7c7a97_10 e
example : tests check_a51a1a7c7a97_10 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当依法监测、评估本行政区域内饮用水水源地、供水单位供水和用户终端出水的水质等饮用水安全状况，每季度向社会公开饮用水安全状况信息。
层级履行核对
-/
def check_a51a1a7c7a97_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "依法监测、评估本行政区域内饮用水水源地、供水单位供水和用户终端出水的水质等饮用水安全状况，每季度向社会公开饮用水安全状况信息"⟩
theorem rule_a51a1a7c7a97_14 (e : Evidence) :
    review check_a51a1a7c7a97_14 e = .differentLevel ↔
    (e check_a51a1a7c7a97_14).area = .yes ∧ ∃ k, (e check_a51a1a7c7a97_14).category = some k ∧
      k ∉ check_a51a1a7c7a97_14.named := other_level_iff check_a51a1a7c7a97_14 e
example : tests check_a51a1a7c7a97_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
