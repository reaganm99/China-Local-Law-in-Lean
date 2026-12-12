import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第二十条（节选）　市、区人民政府及其有关部门应当结合实际，通过规划引领、政策支持、市场主体培育等方式，推动新一代移动通信、系统集成、智能终端、软件服务业、数字贸易、信息安全等基础产业，云计算、大数据、人工智能、物联网、数字创意、电子竞技、虚拟现实技术等新兴产业，以及区块链、高精地图、北斗卫星服务等前沿产业的发展。
层级履行核对
-/
def check_43fca26123dc_20 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "结合实际，通过规划引领、政策支持、市场主体培育等方式，推动新一代移动通信、系统集成、智能终端、软件服务业、数字贸易、信息安全等基础产业，云计算、大数据、人工智能、物联网、数字创意、电子竞技、虚拟现实技术等新兴产业，以及区块链、高精地图、北斗卫星服务等前沿产业的发展"⟩
theorem rule_43fca26123dc_20 (e : Evidence) :
    review check_43fca26123dc_20 e = .differentLevel ↔
    (e check_43fca26123dc_20).area = .yes ∧ ∃ k, (e check_43fca26123dc_20).category = some k ∧
      k ∉ check_43fca26123dc_20.named := other_level_iff check_43fca26123dc_20 e
example : tests check_43fca26123dc_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第九条（节选）　市、区人民政府应当设立爱国卫生运动委员会（以下简称爱卫会），爱卫会是同级人民政府的议事协调机构，负责组织协调本行政区域内的爱国卫生工作。
层级履行核对
-/
def check_6b5b02c7cf71_9 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "设立爱国卫生运动委员会（以下简称爱卫会），爱卫会是同级人民政府的议事协调机构，负责组织协调本行政区域内的爱国卫生工作"⟩
theorem rule_6b5b02c7cf71_9 (e : Evidence) :
    review check_6b5b02c7cf71_9 e = .differentLevel ↔
    (e check_6b5b02c7cf71_9).area = .yes ∧ ∃ k, (e check_6b5b02c7cf71_9).category = some k ∧
      k ∉ check_6b5b02c7cf71_9.named := other_level_iff check_6b5b02c7cf71_9 e
example : tests check_6b5b02c7cf71_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第二十六条（节选）　市、区人民政府应当加强城中村、城乡结合部、背街小巷、建筑工地、闲置空地、水面等地段或者区域的环境卫生治理，保持环境卫生整洁有序。
层级履行核对
-/
def check_6b5b02c7cf71_26 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "加强城中村、城乡结合部、背街小巷、建筑工地、闲置空地、水面等地段或者区域的环境卫生治理，保持环境卫生整洁有序"⟩
theorem rule_6b5b02c7cf71_26 (e : Evidence) :
    review check_6b5b02c7cf71_26 e = .differentLevel ↔
    (e check_6b5b02c7cf71_26).area = .yes ∧ ∃ k, (e check_6b5b02c7cf71_26).category = some k ∧
      k ∉ check_6b5b02c7cf71_26.named := other_level_iff check_6b5b02c7cf71_26 e
example : tests check_6b5b02c7cf71_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第十条（节选）　市、区人民政府应当对在生活垃圾分类管理工作中成绩突出的单位和个人给予表彰、奖励。
层级履行核对
-/
def check_3275fa3ccb9d_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对在生活垃圾分类管理工作中成绩突出的单位和个人给予表彰、奖励"⟩
theorem rule_3275fa3ccb9d_10 (e : Evidence) :
    review check_3275fa3ccb9d_10 e = .differentLevel ↔
    (e check_3275fa3ccb9d_10).area = .yes ∧ ∃ k, (e check_3275fa3ccb9d_10).category = some k ∧
      k ∉ check_3275fa3ccb9d_10.named := other_level_iff check_3275fa3ccb9d_10 e
example : tests check_3275fa3ccb9d_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第三十条（节选）　市、区人民政府及有关部门应当在全社会弘扬崇尚科学、尊重人才、勇于创新的社会风尚，推动创新文化、创新精神、创新价值融入城市精神，营造激励创新、宽容失败的社会氛围。
层级履行核对
-/
def check_199af14e04bf_30 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "在全社会弘扬崇尚科学、尊重人才、勇于创新的社会风尚，推动创新文化、创新精神、创新价值融入城市精神，营造激励创新、宽容失败的社会氛围"⟩
theorem rule_199af14e04bf_30 (e : Evidence) :
    review check_199af14e04bf_30 e = .differentLevel ↔
    (e check_199af14e04bf_30).area = .yes ∧ ∃ k, (e check_199af14e04bf_30).category = some k ∧
      k ∉ check_199af14e04bf_30.named := other_level_iff check_199af14e04bf_30 e
example : tests check_199af14e04bf_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第六条（节选）　市人民政府可以根据保护龙塘饮用水水源的需要和水质状况或者供水变化等情况，依法对龙塘饮用水水源保护区及准保护区的范围提出调整方案，报请省人民政府批准。
层级权限核对
-/
def check_c3860c10e9f3_6 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据保护龙塘饮用水水源的需要和水质状况或者供水变化等情况，依法对龙塘饮用水水源保护区及准保护区的范围提出调整方案，报请省人民政府批准"⟩
theorem rule_c3860c10e9f3_6 (e : Evidence) :
    review check_c3860c10e9f3_6 e = .differentLevel ↔
    (e check_c3860c10e9f3_6).area = .yes ∧ ∃ k, (e check_c3860c10e9f3_6).category = some k ∧
      k ∉ check_c3860c10e9f3_6.named := other_level_iff check_c3860c10e9f3_6 e
example : tests check_c3860c10e9f3_6 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第八条（节选）　市、区人民政府及其相关部门应当对龙塘饮用水水源一级保护区陆域的土地和房屋等依法进行征收和拆迁补偿，建设隔离、监控等设施，逐步对一级保护区实行封闭式管理。
层级履行核对
-/
def check_c3860c10e9f3_8 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "相关部门"), true, .duty, "对龙塘饮用水水源一级保护区陆域的土地和房屋等依法进行征收和拆迁补偿，建设隔离、监控等设施，逐步对一级保护区实行封闭式管理"⟩
theorem rule_c3860c10e9f3_8 (e : Evidence) :
    review check_c3860c10e9f3_8 e = .differentLevel ↔
    (e check_c3860c10e9f3_8).area = .yes ∧ ∃ k, (e check_c3860c10e9f3_8).category = some k ∧
      k ∉ check_c3860c10e9f3_8.named := other_level_iff check_c3860c10e9f3_8 e
example : tests check_c3860c10e9f3_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第十四条（节选）　市、区人民政府应当结合生态文明建设和美丽乡村建设，加强龙塘饮用水水源保护区、准保护区及周边镇、村环境综合治理，完善公共污水管网、污水集中处理、垃圾处理等设施建设，强化对排放污水的治理和监督，并采取建设截污沟(管)、人工湿地、水源涵养林、生态隔离带等措施，防止地表径流对龙塘饮用水水源的污染。
层级履行核对
-/
def check_c3860c10e9f3_14 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "结合生态文明建设和美丽乡村建设，加强龙塘饮用水水源保护区、准保护区及周边镇、村环境综合治理，完善公共污水管网、污水集中处理、垃圾处理等设施建设，强化对排放污水的治理和监督，并采取建设截污沟(管)、人工湿地、水源涵养林、生态隔离带等措施，防止地表径流对龙塘饮用水水源的污染"⟩
theorem rule_c3860c10e9f3_14 (e : Evidence) :
    review check_c3860c10e9f3_14 e = .differentLevel ↔
    (e check_c3860c10e9f3_14).area = .yes ∧ ∃ k, (e check_c3860c10e9f3_14).category = some k ∧
      k ∉ check_c3860c10e9f3_14.named := other_level_iff check_c3860c10e9f3_14 e
example : tests check_c3860c10e9f3_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
