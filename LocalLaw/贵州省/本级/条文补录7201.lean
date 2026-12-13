import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第七十五条（节选）　乌江流域实行生态环境保护责任制和考核评价制度。
制度运行与推行核对
-/
def check_560d0390d2af_75 : Rule :=
  ⟨"乌江流域", .stated, "", .operate, none, "生态环境保护责任制和考核评价制度"⟩
theorem rule_560d0390d2af_75 (e : Evidence) :
    review check_560d0390d2af_75 e = .matched ↔ confirmed check_560d0390d2af_75 e :=
  matched_iff check_560d0390d2af_75 e
example : tests check_560d0390d2af_75 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第九条（节选）　消费者普遍关注的商品价格和服务收费应当实行公示制度。
制度运行与推行核对
-/
def check_8eee5ecba6a4_9 : Rule :=
  ⟨"消费者普遍关注的商品价格和服务收费", .duty, "", .operate, none, "公示制度"⟩
theorem rule_8eee5ecba6a4_9 (e : Evidence) :
    review check_8eee5ecba6a4_9 e = .matched ↔ confirmed check_8eee5ecba6a4_9 e :=
  matched_iff check_8eee5ecba6a4_9 e
example : tests check_8eee5ecba6a4_9 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第四条（节选）　省人民政府建立民族工作联席会议制度，
制度建设动作核对
-/
def check_35fdb7b54d77_4 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "民族工作联席会议制度"⟩
theorem rule_35fdb7b54d77_4 (e : Evidence) :
    review check_35fdb7b54d77_4 e = .matched ↔ confirmed check_35fdb7b54d77_4 e :=
  matched_iff check_35fdb7b54d77_4 e
example : tests check_35fdb7b54d77_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第六条（节选）　保健用品实行卫生许可证制度。
制度运行与推行核对
-/
def check_a61d605622df_6 : Rule :=
  ⟨"保健用品", .stated, "", .operate, none, "卫生许可证制度"⟩
theorem rule_a61d605622df_6 (e : Evidence) :
    review check_a61d605622df_6 e = .matched ↔ confirmed check_a61d605622df_6 e :=
  matched_iff check_a61d605622df_6 e
example : tests check_a61d605622df_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第三十二条（节选）　建设完善以信息技术人才库、人才评价系统等信息交互平台为重点的信息技术人才服务支撑体系，
制度建设动作核对
-/
def check_ad01ba2e01b0_32 : Rule :=
  ⟨"建设", .stated, "", .improve, none, "以信息技术人才库、人才评价系统等信息交互平台为重点的信息技术人才服务支撑体系"⟩
theorem rule_ad01ba2e01b0_32 (e : Evidence) :
    review check_ad01ba2e01b0_32 e = .matched ↔ confirmed check_ad01ba2e01b0_32 e :=
  matched_iff check_ad01ba2e01b0_32 e
example : tests check_ad01ba2e01b0_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第五条（节选）　省人民政府建立健全反不正当竞争工作协调机制，
制度建立和完善分项核对
-/
def check_023d3308a771_5 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, (some .strengthen), "反不正当竞争工作协调机制"⟩
theorem rule_023d3308a771_5 (e : Evidence) :
    review check_023d3308a771_5 e = .matched ↔ confirmed check_023d3308a771_5 e :=
  matched_iff check_023d3308a771_5 e
example : tests check_023d3308a771_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第十七条（节选）　城市公共交通经营实行许可制度。
制度运行与推行核对
-/
def check_92abd2f60118_17 : Rule :=
  ⟨"城市公共交通经营", .stated, "", .operate, none, "许可制度"⟩
theorem rule_92abd2f60118_17 (e : Evidence) :
    review check_92abd2f60118_17 e = .matched ↔ confirmed check_92abd2f60118_17 e :=
  matched_iff check_92abd2f60118_17 e
example : tests check_92abd2f60118_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第七十九条（节选）　扶贫政策、项目、资金实行省、市、县、乡、村五级公告公示制度，
制度运行与推行核对
-/
def check_fbfe4831ebdb_79 : Rule :=
  ⟨"扶贫政策、项目、资金", .stated, "", .operate, none, "省、市、县、乡、村五级公告公示制度"⟩
theorem rule_fbfe4831ebdb_79 (e : Evidence) :
    review check_fbfe4831ebdb_79 e = .matched ↔ confirmed check_fbfe4831ebdb_79 e :=
  matched_iff check_fbfe4831ebdb_79 e
example : tests check_fbfe4831ebdb_79 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第十条（节选）　本省建立健全妇女发展状况统计调查制度，
制度建立和完善分项核对
-/
def check_8c87335f528a_10 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "妇女发展状况统计调查制度"⟩
theorem rule_8c87335f528a_10 (e : Evidence) :
    review check_8c87335f528a_10 e = .matched ↔ confirmed check_8c87335f528a_10 e :=
  matched_iff check_8c87335f528a_10 e
example : tests check_8c87335f528a_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第二十七条（节选）　对少数民族大中专困难学生实行救助制度。
制度运行与推行核对
-/
def check_3c5c2a096c79_27 : Rule :=
  ⟨"对少数民族大中专困难学生", .stated, "", .operate, none, "救助制度"⟩
theorem rule_3c5c2a096c79_27 (e : Evidence) :
    review check_3c5c2a096c79_27 e = .matched ↔ confirmed check_3c5c2a096c79_27 e :=
  matched_iff check_3c5c2a096c79_27 e
example : tests check_3c5c2a096c79_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第十条（节选）　广播电视行政执法实行稽查制度。
制度运行与推行核对
-/
def check_375899f30040_10 : Rule :=
  ⟨"广播电视行政执法", .stated, "", .operate, none, "稽查制度"⟩
theorem rule_375899f30040_10 (e : Evidence) :
    review check_375899f30040_10 e = .matched ↔ confirmed check_375899f30040_10 e :=
  matched_iff check_375899f30040_10 e
example : tests check_375899f30040_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第十五条（节选）　新型墙体材料实行认定制度，
制度运行与推行核对
-/
def check_4a6f1fae5f98_15 : Rule :=
  ⟨"新型墙体材料", .stated, "", .operate, none, "认定制度"⟩
theorem rule_4a6f1fae5f98_15 (e : Evidence) :
    review check_4a6f1fae5f98_15 e = .matched ↔ confirmed check_4a6f1fae5f98_15 e :=
  matched_iff check_4a6f1fae5f98_15 e
example : tests check_4a6f1fae5f98_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第十八条（节选）　受让旅游景区经营权的企业应当建立、健全现代企业制度。
制度建立和完善分项核对
-/
def check_c368abf7ef45_18 : Rule :=
  ⟨"受让旅游景区经营权的企业", .duty, "", .establish, (some .strengthen), "现代企业制度"⟩
theorem rule_c368abf7ef45_18 (e : Evidence) :
    review check_c368abf7ef45_18 e = .matched ↔ confirmed check_c368abf7ef45_18 e :=
  matched_iff check_c368abf7ef45_18 e
example : tests check_c368abf7ef45_18 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第十七条（节选）　因地制宜推行垃圾分类制度，
制度运行与推行核对
-/
def check_11dd5901e280_17 : Rule :=
  ⟨"因地制宜", .stated, "", .promote, none, "垃圾分类制度"⟩
theorem rule_11dd5901e280_17 (e : Evidence) :
    review check_11dd5901e280_17 e = .matched ↔ confirmed check_11dd5901e280_17 e :=
  matched_iff check_11dd5901e280_17 e
example : tests check_11dd5901e280_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第二十二条（节选）　林木种苗生产经营实行许可制度。
制度运行与推行核对
-/
def check_bf9b91065aed_22 : Rule :=
  ⟨"林木种苗生产经营", .stated, "", .operate, none, "许可制度"⟩
theorem rule_bf9b91065aed_22 (e : Evidence) :
    review check_bf9b91065aed_22 e = .matched ↔ confirmed check_bf9b91065aed_22 e :=
  matched_iff check_bf9b91065aed_22 e
example : tests check_bf9b91065aed_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第四十七条（节选）　各级人民政府及有关部门建立健全行政执法违法行为投诉举报处理机制，
制度建立和完善分项核对
-/
def check_8717252db81a_47 : Rule :=
  ⟨"各级人民政府及有关部门", .stated, "", .establish, (some .strengthen), "行政执法违法行为投诉举报处理机制"⟩
theorem rule_8717252db81a_47 (e : Evidence) :
    review check_8717252db81a_47 e = .matched ↔ confirmed check_8717252db81a_47 e :=
  matched_iff check_8717252db81a_47 e
example : tests check_8717252db81a_47 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第五十三条（节选）　国家机关建立健全投诉举报处理机制，
制度建立和完善分项核对
-/
def check_8717252db81a_53 : Rule :=
  ⟨"国家机关", .stated, "", .establish, (some .strengthen), "投诉举报处理机制"⟩
theorem rule_8717252db81a_53 (e : Evidence) :
    review check_8717252db81a_53 e = .matched ↔ confirmed check_8717252db81a_53 e :=
  matched_iff check_8717252db81a_53 e
example : tests check_8717252db81a_53 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第五条（节选）　县级以上人民政府生态环境主管部门对水污染防治实施统一监督管理，
制度运行与推行核对
-/
def check_065fd24002b8_5 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门对水污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_065fd24002b8_5 (e : Evidence) :
    review check_065fd24002b8_5 e = .matched ↔ confirmed check_065fd24002b8_5 e :=
  matched_iff check_065fd24002b8_5 e
example : tests check_065fd24002b8_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第十八条（节选）　省人民政府生态环境主管部门会同有关部门建立完善水环境质量、水污染物排放监测数据共享机制，
制度建立和完善分项核对
-/
def check_065fd24002b8_18 : Rule :=
  ⟨"省人民政府生态环境主管部门会同有关部门", .stated, "", .establish, (some .improve), "水环境质量、水污染物排放监测数据共享机制"⟩
theorem rule_065fd24002b8_18 (e : Evidence) :
    review check_065fd24002b8_18 e = .matched ↔ confirmed check_065fd24002b8_18 e :=
  matched_iff check_065fd24002b8_18 e
example : tests check_065fd24002b8_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第六十条（节选）　本省与周边地区以及省内各行政区域之间建立重点流域、区域水环境污染和生态破坏联合防治、风险预警防控协调机制，
制度建设动作核对
-/
def check_065fd24002b8_60 : Rule :=
  ⟨"本省与周边地区以及省内各行政区域之间", .stated, "", .establish, none, "重点流域、区域水环境污染和生态破坏联合防治、风险预警防控协调机制"⟩
theorem rule_065fd24002b8_60 (e : Evidence) :
    review check_065fd24002b8_60 e = .matched ↔ confirmed check_065fd24002b8_60 e :=
  matched_iff check_065fd24002b8_60 e
example : tests check_065fd24002b8_60 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第十九条（节选）　爱国卫生工作实行专业监督与群众监督、舆论监督相结合的社会监督制度。
制度运行与推行核对
-/
def check_75633743746a_19 : Rule :=
  ⟨"爱国卫生工作", .stated, "", .operate, none, "专业监督与群众监督、舆论监督相结合的社会监督制度"⟩
theorem rule_75633743746a_19 (e : Evidence) :
    review check_75633743746a_19 e = .matched ↔ confirmed check_75633743746a_19 e :=
  matched_iff check_75633743746a_19 e
example : tests check_75633743746a_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第三条（节选）　本省建立健全科学技术进步工作协调机制，
制度建立和完善分项核对
-/
def check_48c96caf5639_3 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "科学技术进步工作协调机制"⟩
theorem rule_48c96caf5639_3 (e : Evidence) :
    review check_48c96caf5639_3 e = .matched ↔ confirmed check_48c96caf5639_3 e :=
  matched_iff check_48c96caf5639_3 e
example : tests check_48c96caf5639_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第五条（节选）　省人民政府建立和完善科学技术奖励制度，
制度建立和完善分项核对
-/
def check_48c96caf5639_5 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, (some .improve), "科学技术奖励制度"⟩
theorem rule_48c96caf5639_5 (e : Evidence) :
    review check_48c96caf5639_5 e = .matched ↔ confirmed check_48c96caf5639_5 e :=
  matched_iff check_48c96caf5639_5 e
example : tests check_48c96caf5639_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第十二条（节选）　本省建立红色资源分类、认定、名录制度，
制度建设动作核对
-/
def check_de3c6091d0b1_12 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "红色资源分类、认定、名录制度"⟩
theorem rule_de3c6091d0b1_12 (e : Evidence) :
    review check_de3c6091d0b1_12 e = .matched ↔ confirmed check_de3c6091d0b1_12 e :=
  matched_iff check_de3c6091d0b1_12 e
example : tests check_de3c6091d0b1_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第四条（节选）　省人民政府建立和完善老年教育工作协调机制，
制度建立和完善分项核对
-/
def check_ea27cbe79a97_4 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, (some .improve), "老年教育工作协调机制"⟩
theorem rule_ea27cbe79a97_4 (e : Evidence) :
    review check_ea27cbe79a97_4 e = .matched ↔ confirmed check_ea27cbe79a97_4 e :=
  matched_iff check_ea27cbe79a97_4 e
example : tests check_ea27cbe79a97_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第九条（节选）　县级以上人民政府建立节能议事协调机制，
制度建设动作核对
-/
def check_ff441e9bcb99_9 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "节能议事协调机制"⟩
theorem rule_ff441e9bcb99_9 (e : Evidence) :
    review check_ff441e9bcb99_9 e = .matched ↔ confirmed check_ff441e9bcb99_9 e :=
  matched_iff check_ff441e9bcb99_9 e
example : tests check_ff441e9bcb99_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第三十五条（节选）　对重点用能单位节能实行分级管理。
制度运行与推行核对
-/
def check_ff441e9bcb99_35 : Rule :=
  ⟨"对重点用能单位节能", .stated, "", .operate, none, "分级管理"⟩
theorem rule_ff441e9bcb99_35 (e : Evidence) :
    review check_ff441e9bcb99_35 e = .matched ↔ confirmed check_ff441e9bcb99_35 e :=
  matched_iff check_ff441e9bcb99_35 e
example : tests check_ff441e9bcb99_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第三十七条（节选）　赤水河流域逐步实行水污染物排污权有偿使用和转让制度。
制度运行与推行核对
-/
def check_346715be7abf_37 : Rule :=
  ⟨"赤水河流域", .stated, "逐步", .operate, none, "水污染物排污权有偿使用和转让制度"⟩
theorem rule_346715be7abf_37 (e : Evidence) :
    review check_346715be7abf_37 e = .matched ↔ confirmed check_346715be7abf_37 e :=
  matched_iff check_346715be7abf_37 e
example : tests check_346715be7abf_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第六十四条（节选）　省人民政府与邻省人民政府共同建立赤水河流域联席会议协调机制，
制度建设动作核对
-/
def check_346715be7abf_64 : Rule :=
  ⟨"省人民政府与邻省人民政府", .stated, "共同", .establish, none, "赤水河流域联席会议协调机制"⟩
theorem rule_346715be7abf_64 (e : Evidence) :
    review check_346715be7abf_64 e = .matched ↔ confirmed check_346715be7abf_64 e :=
  matched_iff check_346715be7abf_64 e
example : tests check_346715be7abf_64 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第七十三条（节选）　本省与邻省共同建立健全赤水河流域司法工作协作机制，
制度建立和完善分项核对
-/
def check_346715be7abf_73 : Rule :=
  ⟨"本省与邻省", .stated, "共同", .establish, (some .strengthen), "赤水河流域司法工作协作机制"⟩
theorem rule_346715be7abf_73 (e : Evidence) :
    review check_346715be7abf_73 e = .matched ↔ confirmed check_346715be7abf_73 e :=
  matched_iff check_346715be7abf_73 e
example : tests check_346715be7abf_73 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第五条（节选）　省建立长征国家文化公园综合协调机制，
制度建设动作核对
-/
def check_19b0f537fac5_5 : Rule :=
  ⟨"省", .stated, "", .establish, none, "长征国家文化公园综合协调机制"⟩
theorem rule_19b0f537fac5_5 (e : Evidence) :
    review check_19b0f537fac5_5 e = .matched ↔ confirmed check_19b0f537fac5_5 e :=
  matched_iff check_19b0f537fac5_5 e
example : tests check_19b0f537fac5_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第二十六条（节选）　风景名胜区内建设项目实行建设项目选址意见书、建设用地规划许可证、建设工程规划许可证和环境影响评价制度。
制度运行与推行核对
-/
def check_5398ec2875e1_26 : Rule :=
  ⟨"风景名胜区内建设项目", .stated, "", .operate, none, "建设项目选址意见书、建设用地规划许可证、建设工程规划许可证和环境影响评价制度"⟩
theorem rule_5398ec2875e1_26 (e : Evidence) :
    review check_5398ec2875e1_26 e = .matched ↔ confirmed check_5398ec2875e1_26 e :=
  matched_iff check_5398ec2875e1_26 e
example : tests check_5398ec2875e1_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第六条（节选）　食盐实行定点批发制度。
制度运行与推行核对
-/
def check_573fc46674df_6 : Rule :=
  ⟨"食盐", .stated, "", .operate, none, "定点批发制度"⟩
theorem rule_573fc46674df_6 (e : Evidence) :
    review check_573fc46674df_6 e = .matched ↔ confirmed check_573fc46674df_6 e :=
  matched_iff check_573fc46674df_6 e
example : tests check_573fc46674df_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
