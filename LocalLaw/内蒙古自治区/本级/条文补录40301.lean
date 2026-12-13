import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第三十条（节选）　高等医学院校中医药毕业生到边远地区、乡村振兴重点帮扶旗县以及苏木乡镇卫生事业单位工作，在转正定级和确定工资、津贴时给予特殊待遇。
地方行政主体、公共职责与适用对象
-/
-- 限高等医学院校中医药毕业生到相应卫生事业单位工作后给予特殊待遇的事项。第一项取「边远地区」这类主体或条件，第二项取「转正定级」这类对应事项。
def listedPair_ee63266b09b3_30 (scope item : String) : Bool :=
  (["边远地区", "乡村振兴重点帮扶旗县", "苏木乡镇"] : List String).contains scope && (["转正定级", "工资", "津贴"] : List String).contains item
theorem rule_ee63266b09b3_30 (s i : String) :
    listedPair_ee63266b09b3_30 s i = true ↔ s ∈ (["边远地区", "乡村振兴重点帮扶旗县", "苏木乡镇"] : List String) ∧ i ∈ (["转正定级", "工资", "津贴"] : List String) := by
  simp only [listedPair_ee63266b09b3_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ee63266b09b3_30 "边远地区" "转正定级" = true := by decide
example : listedPair_ee63266b09b3_30 "苏木乡镇" "津贴" = true := by decide
example : listedPair_ee63266b09b3_30 "边远地区" "未列事项" = false := by decide
example : listedPair_ee63266b09b3_30 "未列对象" "津贴" = false := by decide

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第三条（节选）　乌兰牧骑是面向基层、面向群众，具备先进性、群众性、民族性、时代性、示范性，队伍短小精干、队员一专多能、节目小型多样的文艺工作队。
地方行政主体、公共职责与适用对象
-/
-- 文艺工作队的法定特征。第一项取「乌兰牧骑」这类主体或条件，第二项取「先进性」这类对应事项。
def listedPair_72351ed1f65a_3 (scope item : String) : Bool :=
  (["乌兰牧骑"] : List String).contains scope && (["先进性", "群众性", "民族性", "时代性", "示范性"] : List String).contains item
theorem rule_72351ed1f65a_3 (s i : String) :
    listedPair_72351ed1f65a_3 s i = true ↔ s ∈ (["乌兰牧骑"] : List String) ∧ i ∈ (["先进性", "群众性", "民族性", "时代性", "示范性"] : List String) := by
  simp only [listedPair_72351ed1f65a_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_72351ed1f65a_3 "乌兰牧骑" "先进性" = true := by decide
example : listedPair_72351ed1f65a_3 "乌兰牧骑" "示范性" = true := by decide
example : listedPair_72351ed1f65a_3 "乌兰牧骑" "未列事项" = false := by decide
example : listedPair_72351ed1f65a_3 "未列对象" "示范性" = false := by decide

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第十七条（节选）　议案审查委员会在大会期间设办公室，在大会秘书处的领导下为议案审查委员会提供服务，承办具体事务。
地方行政主体、公共职责与适用对象
-/
-- 议案审查委员会在大会期间所设机构的任务。第一项取「办公室」这类主体或条件，第二项取「提供服务」这类对应事项。
def listedPair_6e1a6b7767d7_17 (scope item : String) : Bool :=
  (["办公室"] : List String).contains scope && (["提供服务", "承办具体事务"] : List String).contains item
theorem rule_6e1a6b7767d7_17 (s i : String) :
    listedPair_6e1a6b7767d7_17 s i = true ↔ s ∈ (["办公室"] : List String) ∧ i ∈ (["提供服务", "承办具体事务"] : List String) := by
  simp only [listedPair_6e1a6b7767d7_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6e1a6b7767d7_17 "办公室" "提供服务" = true := by decide
example : listedPair_6e1a6b7767d7_17 "办公室" "承办具体事务" = true := by decide
example : listedPair_6e1a6b7767d7_17 "办公室" "未列事项" = false := by decide
example : listedPair_6e1a6b7767d7_17 "未列对象" "承办具体事务" = false := by decide

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第三十五条（节选）　代表提出议案以及参加议案审议工作情况记入代表履职情况。
地方行政主体、公共职责与适用对象
-/
-- 应当记入的两种履职活动。第一项取「提出议案」这类主体或条件，第二项取「代表履职情况」这类对应事项。
def listedPair_6e1a6b7767d7_35 (scope item : String) : Bool :=
  (["提出议案", "参加议案审议"] : List String).contains scope && (["代表履职情况"] : List String).contains item
theorem rule_6e1a6b7767d7_35 (s i : String) :
    listedPair_6e1a6b7767d7_35 s i = true ↔ s ∈ (["提出议案", "参加议案审议"] : List String) ∧ i ∈ (["代表履职情况"] : List String) := by
  simp only [listedPair_6e1a6b7767d7_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6e1a6b7767d7_35 "提出议案" "代表履职情况" = true := by decide
example : listedPair_6e1a6b7767d7_35 "参加议案审议" "代表履职情况" = true := by decide
example : listedPair_6e1a6b7767d7_35 "提出议案" "未列事项" = false := by decide
example : listedPair_6e1a6b7767d7_35 "未列对象" "代表履职情况" = false := by decide

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第二十五条（节选）　常务委员会举行会议的时候，自治区主席或者副主席、监察委员会主任或者副主任、高级人民法院院长或者副院长、人民检察院检察长或者副检察长和有关机关、部门负责人，列席会议。
地方行政主体、公共职责与适用对象
-/
-- 核对常委会会议列席职务，副职限对应机关，正副职为选择关系。第一项取「自治区主席」这类主体或条件，第二项取「列席会议」这类对应事项。
def listedPair_3f6593e7d9cb_25 (scope item : String) : Bool :=
  (["自治区主席", "副主席", "监察委员会主任", "副主任", "高级人民法院院长", "副院长", "人民检察院检察长", "副检察长"] : List String).contains scope && (["列席会议"] : List String).contains item
theorem rule_3f6593e7d9cb_25 (s i : String) :
    listedPair_3f6593e7d9cb_25 s i = true ↔ s ∈ (["自治区主席", "副主席", "监察委员会主任", "副主任", "高级人民法院院长", "副院长", "人民检察院检察长", "副检察长"] : List String) ∧ i ∈ (["列席会议"] : List String) := by
  simp only [listedPair_3f6593e7d9cb_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3f6593e7d9cb_25 "自治区主席" "列席会议" = true := by decide
example : listedPair_3f6593e7d9cb_25 "副检察长" "列席会议" = true := by decide
example : listedPair_3f6593e7d9cb_25 "自治区主席" "未列事项" = false := by decide
example : listedPair_3f6593e7d9cb_25 "未列对象" "列席会议" = false := by decide

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第四十八条（节选）　自治区集中力量开展重点地区规模化防沙治沙，全力打好“三北”工程攻坚战，因地制宜、因害设防、分类施策，坚决打好黄河“几字弯”攻坚战、科尔沁和浑善达克两大沙地歼灭战，配合打好河西走廊—塔克拉玛干沙漠边缘阻击战。
地方行政主体、公共职责与适用对象
-/
-- 规模化防沙治沙工作原则。第一项取「自治区」这类主体或条件，第二项取「因地制宜」这类对应事项。
def listedPair_930d1af38599_48 (scope item : String) : Bool :=
  (["自治区"] : List String).contains scope && (["因地制宜", "因害设防", "分类施策"] : List String).contains item
theorem rule_930d1af38599_48 (s i : String) :
    listedPair_930d1af38599_48 s i = true ↔ s ∈ (["自治区"] : List String) ∧ i ∈ (["因地制宜", "因害设防", "分类施策"] : List String) := by
  simp only [listedPair_930d1af38599_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_930d1af38599_48 "自治区" "因地制宜" = true := by decide
example : listedPair_930d1af38599_48 "自治区" "分类施策" = true := by decide
example : listedPair_930d1af38599_48 "自治区" "未列事项" = false := by decide
example : listedPair_930d1af38599_48 "未列对象" "分类施策" = false := by decide

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第十四条（节选）　对克山病、大骨节病的病区采取优化种植结构、改善居住条件、提高婴幼儿营养水平等综合性预防措施。
地方行政主体、公共职责与适用对象
-/
-- 病区综合预防政策事项。第一项取「克山病」这类主体或条件，第二项取「优化种植结构」这类对应事项。
def listedPair_d67b3554f5c8_14 (scope item : String) : Bool :=
  (["克山病", "大骨节病"] : List String).contains scope && (["优化种植结构", "改善居住条件", "提高婴幼儿营养水平"] : List String).contains item
theorem rule_d67b3554f5c8_14 (s i : String) :
    listedPair_d67b3554f5c8_14 s i = true ↔ s ∈ (["克山病", "大骨节病"] : List String) ∧ i ∈ (["优化种植结构", "改善居住条件", "提高婴幼儿营养水平"] : List String) := by
  simp only [listedPair_d67b3554f5c8_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d67b3554f5c8_14 "克山病" "优化种植结构" = true := by decide
example : listedPair_d67b3554f5c8_14 "大骨节病" "提高婴幼儿营养水平" = true := by decide
example : listedPair_d67b3554f5c8_14 "克山病" "未列事项" = false := by decide
example : listedPair_d67b3554f5c8_14 "未列对象" "提高婴幼儿营养水平" = false := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第五条（节选）　城镇基本医疗保险在盟市级统筹的基础上，逐步实现自治区级统筹。
地方行政主体、公共职责与适用对象
-/
-- 城镇基本医疗保险统筹层级的逐步调整方向。第一项取「盟市级统筹」这类主体或条件，第二项取「自治区级统筹」这类对应事项。
def listedPair_0900a18a86fb_5 (scope item : String) : Bool :=
  (["盟市级统筹"] : List String).contains scope && (["自治区级统筹"] : List String).contains item
theorem rule_0900a18a86fb_5 (s i : String) :
    listedPair_0900a18a86fb_5 s i = true ↔ s ∈ (["盟市级统筹"] : List String) ∧ i ∈ (["自治区级统筹"] : List String) := by
  simp only [listedPair_0900a18a86fb_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0900a18a86fb_5 "盟市级统筹" "自治区级统筹" = true := by decide
example : listedPair_0900a18a86fb_5 "盟市级统筹" "自治区级统筹" = true := by decide
example : listedPair_0900a18a86fb_5 "盟市级统筹" "未列事项" = false := by decide
example : listedPair_0900a18a86fb_5 "未列对象" "自治区级统筹" = false := by decide

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第四十四条（节选）　在集中供热管网未覆盖的区域，推广使用新能源、清洁低碳能源供热，或者使用高效节能环保型锅炉和对原有锅炉进行技术升级改造。
地方行政主体、公共职责与适用对象
-/
-- 推广供热能源选项。第一项取「集中供热管网未覆盖的区域」这类主体或条件，第二项取「新能源」这类对应事项。
def listedPair_d4b55fb3a4a9_44 (scope item : String) : Bool :=
  (["集中供热管网未覆盖的区域"] : List String).contains scope && (["新能源", "清洁低碳能源"] : List String).contains item
theorem rule_d4b55fb3a4a9_44 (s i : String) :
    listedPair_d4b55fb3a4a9_44 s i = true ↔ s ∈ (["集中供热管网未覆盖的区域"] : List String) ∧ i ∈ (["新能源", "清洁低碳能源"] : List String) := by
  simp only [listedPair_d4b55fb3a4a9_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d4b55fb3a4a9_44 "集中供热管网未覆盖的区域" "新能源" = true := by decide
example : listedPair_d4b55fb3a4a9_44 "集中供热管网未覆盖的区域" "清洁低碳能源" = true := by decide
example : listedPair_d4b55fb3a4a9_44 "集中供热管网未覆盖的区域" "未列事项" = false := by decide
example : listedPair_d4b55fb3a4a9_44 "未列对象" "清洁低碳能源" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第十二条（节选）　自治区深入推进种业振兴，加强地方特色种质资源收集、保护和利用，提升种质资源保护利用水平，开展优势特色品种培育，建设现代化农作物制繁种基地、畜禽种源基地和草种繁育基地，加快优良品种推广应用，推动保种、育种、制种、用种全链条发展，推进生物育种产业化，促进种业高质量发展。
地方行政主体、公共职责与适用对象
-/
-- 政策加强的事项。第一项取「地方特色种质资源」这类主体或条件，第二项取「收集」这类对应事项。
def listedPair_fdeaff023468_12 (scope item : String) : Bool :=
  (["地方特色种质资源"] : List String).contains scope && (["收集", "保护", "利用"] : List String).contains item
theorem rule_fdeaff023468_12 (s i : String) :
    listedPair_fdeaff023468_12 s i = true ↔ s ∈ (["地方特色种质资源"] : List String) ∧ i ∈ (["收集", "保护", "利用"] : List String) := by
  simp only [listedPair_fdeaff023468_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fdeaff023468_12 "地方特色种质资源" "收集" = true := by decide
example : listedPair_fdeaff023468_12 "地方特色种质资源" "利用" = true := by decide
example : listedPair_fdeaff023468_12 "地方特色种质资源" "未列事项" = false := by decide
example : listedPair_fdeaff023468_12 "未列对象" "利用" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第十一条（节选）　城市的地下交通干线以及其他地下工程的规划与建设，应当兼顾人民防空需要，符合有关标准。
地方行政主体、公共职责与适用对象
-/
-- 城市工程须兼顾法定需要并符合有关标准的环节。第一项取「地下交通干线」这类主体或条件，第二项取「规划」这类对应事项。
def listedPair_1ea174deb3c7_11 (scope item : String) : Bool :=
  (["地下交通干线", "其他地下工程"] : List String).contains scope && (["规划", "建设"] : List String).contains item
theorem rule_1ea174deb3c7_11 (s i : String) :
    listedPair_1ea174deb3c7_11 s i = true ↔ s ∈ (["地下交通干线", "其他地下工程"] : List String) ∧ i ∈ (["规划", "建设"] : List String) := by
  simp only [listedPair_1ea174deb3c7_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1ea174deb3c7_11 "地下交通干线" "规划" = true := by decide
example : listedPair_1ea174deb3c7_11 "其他地下工程" "建设" = true := by decide
example : listedPair_1ea174deb3c7_11 "地下交通干线" "未列事项" = false := by decide
example : listedPair_1ea174deb3c7_11 "未列对象" "建设" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第三十四条（节选）　人民防空教育纳入国防教育体系。
地方行政主体、公共职责与适用对象
-/
-- 首句明确的教育体系归属。第一项取「人民防空教育」这类主体或条件，第二项取「国防教育体系」这类对应事项。
def listedPair_1ea174deb3c7_34 (scope item : String) : Bool :=
  (["人民防空教育"] : List String).contains scope && (["国防教育体系"] : List String).contains item
theorem rule_1ea174deb3c7_34 (s i : String) :
    listedPair_1ea174deb3c7_34 s i = true ↔ s ∈ (["人民防空教育"] : List String) ∧ i ∈ (["国防教育体系"] : List String) := by
  simp only [listedPair_1ea174deb3c7_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1ea174deb3c7_34 "人民防空教育" "国防教育体系" = true := by decide
example : listedPair_1ea174deb3c7_34 "人民防空教育" "国防教育体系" = true := by decide
example : listedPair_1ea174deb3c7_34 "人民防空教育" "未列事项" = false := by decide
example : listedPair_1ea174deb3c7_34 "未列对象" "国防教育体系" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第十三条（节选）　广播、电影、电视等以国家通用语言文字为基本用语用字。
地方行政主体、公共职责与适用对象
-/
-- 基本用语用字要求。第一项取「广播」这类主体或条件，第二项取「国家通用语言文字」这类对应事项。
def listedPair_8b478eeaee30_13 (scope item : String) : Bool :=
  (["广播", "电影", "电视"] : List String).contains scope && (["国家通用语言文字"] : List String).contains item
theorem rule_8b478eeaee30_13 (s i : String) :
    listedPair_8b478eeaee30_13 s i = true ↔ s ∈ (["广播", "电影", "电视"] : List String) ∧ i ∈ (["国家通用语言文字"] : List String) := by
  simp only [listedPair_8b478eeaee30_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8b478eeaee30_13 "广播" "国家通用语言文字" = true := by decide
example : listedPair_8b478eeaee30_13 "电视" "国家通用语言文字" = true := by decide
example : listedPair_8b478eeaee30_13 "广播" "未列事项" = false := by decide
example : listedPair_8b478eeaee30_13 "未列对象" "国家通用语言文字" = false := by decide

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第三条（节选）　家庭教育以立德树人为根本任务,培育和践行社会主义核心价值观,弘扬中华民族优秀传统文化、革命文化、社会主义先进文化,注重养成教育,促进未成年人健康成长。
地方行政主体、公共职责与适用对象
-/
-- 应弘扬的文化内容。第一项取「家庭教育」这类主体或条件，第二项取「中华民族优秀传统文化」这类对应事项。
def listedPair_96cd3e3aa08c_3 (scope item : String) : Bool :=
  (["家庭教育"] : List String).contains scope && (["中华民族优秀传统文化", "革命文化", "社会主义先进文化"] : List String).contains item
theorem rule_96cd3e3aa08c_3 (s i : String) :
    listedPair_96cd3e3aa08c_3 s i = true ↔ s ∈ (["家庭教育"] : List String) ∧ i ∈ (["中华民族优秀传统文化", "革命文化", "社会主义先进文化"] : List String) := by
  simp only [listedPair_96cd3e3aa08c_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_96cd3e3aa08c_3 "家庭教育" "中华民族优秀传统文化" = true := by decide
example : listedPair_96cd3e3aa08c_3 "家庭教育" "社会主义先进文化" = true := by decide
example : listedPair_96cd3e3aa08c_3 "家庭教育" "未列事项" = false := by decide
example : listedPair_96cd3e3aa08c_3 "未列对象" "社会主义先进文化" = false := by decide

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第三十四条（节选）　妇女联合会发挥妇女在弘扬中华民族家庭美德、树立良好家风等方面的独特作用,宣传普及家庭教育知识,通过家庭教育指导机构、城乡社区家长学校、文明家庭建设等多种渠道组织开展家庭教育实践活动,提供家庭教育指导服务。
地方行政主体、公共职责与适用对象
-/
-- 组织开展实践活动的渠道。第一项取「妇女联合会」这类主体或条件，第二项取「家庭教育指导机构」这类对应事项。
def listedPair_96cd3e3aa08c_34 (scope item : String) : Bool :=
  (["妇女联合会"] : List String).contains scope && (["家庭教育指导机构", "城乡社区家长学校", "文明家庭建设"] : List String).contains item
theorem rule_96cd3e3aa08c_34 (s i : String) :
    listedPair_96cd3e3aa08c_34 s i = true ↔ s ∈ (["妇女联合会"] : List String) ∧ i ∈ (["家庭教育指导机构", "城乡社区家长学校", "文明家庭建设"] : List String) := by
  simp only [listedPair_96cd3e3aa08c_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_96cd3e3aa08c_34 "妇女联合会" "家庭教育指导机构" = true := by decide
example : listedPair_96cd3e3aa08c_34 "妇女联合会" "文明家庭建设" = true := by decide
example : listedPair_96cd3e3aa08c_34 "妇女联合会" "未列事项" = false := by decide
example : listedPair_96cd3e3aa08c_34 "未列对象" "文明家庭建设" = false := by decide

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第五十一条（节选）　自治区做好“蒙贸通”等对外贸易综合平台建设，为对外贸易企业实时提供政策解读、贸易时讯、宣传推介、业务培训、物流对接、贸易融资、出口信保、救济援助等全方位便利服务。
地方行政主体、公共职责与适用对象
-/
-- 自治区建设平台提供的服务。第一项取「对外贸易企业」这类主体或条件，第二项取「政策解读」这类对应事项。
def listedPair_2f8fc2b24433_51 (scope item : String) : Bool :=
  (["对外贸易企业"] : List String).contains scope && (["政策解读", "贸易时讯", "宣传推介", "业务培训", "物流对接", "贸易融资", "出口信保", "救济援助"] : List String).contains item
theorem rule_2f8fc2b24433_51 (s i : String) :
    listedPair_2f8fc2b24433_51 s i = true ↔ s ∈ (["对外贸易企业"] : List String) ∧ i ∈ (["政策解读", "贸易时讯", "宣传推介", "业务培训", "物流对接", "贸易融资", "出口信保", "救济援助"] : List String) := by
  simp only [listedPair_2f8fc2b24433_51, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2f8fc2b24433_51 "对外贸易企业" "政策解读" = true := by decide
example : listedPair_2f8fc2b24433_51 "对外贸易企业" "救济援助" = true := by decide
example : listedPair_2f8fc2b24433_51 "对外贸易企业" "未列事项" = false := by decide
example : listedPair_2f8fc2b24433_51 "未列对象" "救济援助" = false := by decide

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第二十条（节选）　防护林体系建设应当与国土绿化、退耕还林、京津风沙源治理、“三北”防护林体系建设、土地沙化治理等重点区域生态保护和修复工程相结合，坚持生态保护优先，兼顾社会和经济效益，通过营造与改造相结合，因地制宜建设带、网、片相结合的高效防护林体系。
地方行政主体、公共职责与适用对象
-/
-- 应结合的生态保护修复工程。第一项取「防护林体系建设」这类主体或条件，第二项取「国土绿化」这类对应事项。
def listedPair_32c322bcd58d_20 (scope item : String) : Bool :=
  (["防护林体系建设"] : List String).contains scope && (["国土绿化", "退耕还林", "京津风沙源治理", "土地沙化治理"] : List String).contains item
theorem rule_32c322bcd58d_20 (s i : String) :
    listedPair_32c322bcd58d_20 s i = true ↔ s ∈ (["防护林体系建设"] : List String) ∧ i ∈ (["国土绿化", "退耕还林", "京津风沙源治理", "土地沙化治理"] : List String) := by
  simp only [listedPair_32c322bcd58d_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_32c322bcd58d_20 "防护林体系建设" "国土绿化" = true := by decide
example : listedPair_32c322bcd58d_20 "防护林体系建设" "土地沙化治理" = true := by decide
example : listedPair_32c322bcd58d_20 "防护林体系建设" "未列事项" = false := by decide
example : listedPair_32c322bcd58d_20 "未列对象" "土地沙化治理" = false := by decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第十条（节选）　常务委员会联系和指导苏木、乡、民族乡、镇人民代表大会的工作。
地方行政主体、公共职责与适用对象
-/
-- 联系和指导对应层级人民代表大会工作。第一项取「常务委员会」这类主体或条件，第二项取「苏木」这类对应事项。
def listedPair_af4a7468d5b3_10 (scope item : String) : Bool :=
  (["常务委员会"] : List String).contains scope && (["苏木", "乡", "民族乡", "镇"] : List String).contains item
theorem rule_af4a7468d5b3_10 (s i : String) :
    listedPair_af4a7468d5b3_10 s i = true ↔ s ∈ (["常务委员会"] : List String) ∧ i ∈ (["苏木", "乡", "民族乡", "镇"] : List String) := by
  simp only [listedPair_af4a7468d5b3_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_af4a7468d5b3_10 "常务委员会" "苏木" = true := by decide
example : listedPair_af4a7468d5b3_10 "常务委员会" "镇" = true := by decide
example : listedPair_af4a7468d5b3_10 "常务委员会" "未列事项" = false := by decide
example : listedPair_af4a7468d5b3_10 "未列对象" "镇" = false := by decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第五十六条（节选）　常务委员会要定期给代表印发刊物和有关材料，为代表履行职务提供方便。
地方行政主体、公共职责与适用对象
-/
-- 常委会应定期印发的对象与材料。第一项取「代表」这类主体或条件，第二项取「刊物」这类对应事项。
def listedPair_af4a7468d5b3_56 (scope item : String) : Bool :=
  (["代表"] : List String).contains scope && (["刊物", "有关材料"] : List String).contains item
theorem rule_af4a7468d5b3_56 (s i : String) :
    listedPair_af4a7468d5b3_56 s i = true ↔ s ∈ (["代表"] : List String) ∧ i ∈ (["刊物", "有关材料"] : List String) := by
  simp only [listedPair_af4a7468d5b3_56, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_af4a7468d5b3_56 "代表" "刊物" = true := by decide
example : listedPair_af4a7468d5b3_56 "代表" "有关材料" = true := by decide
example : listedPair_af4a7468d5b3_56 "代表" "未列事项" = false := by decide
example : listedPair_af4a7468d5b3_56 "未列对象" "有关材料" = false := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第四条（节选）　预防森林草原火灾、保护森林草原资源是每个公民的义务。
地方行政主体、公共职责与适用对象
-/
-- 公民义务。第一项取「每个公民」这类主体或条件，第二项取「预防森林草原火灾」这类对应事项。
def listedPair_462d6246078b_4 (scope item : String) : Bool :=
  (["每个公民"] : List String).contains scope && (["预防森林草原火灾", "保护森林草原资源"] : List String).contains item
theorem rule_462d6246078b_4 (s i : String) :
    listedPair_462d6246078b_4 s i = true ↔ s ∈ (["每个公民"] : List String) ∧ i ∈ (["预防森林草原火灾", "保护森林草原资源"] : List String) := by
  simp only [listedPair_462d6246078b_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_462d6246078b_4 "每个公民" "预防森林草原火灾" = true := by decide
example : listedPair_462d6246078b_4 "每个公民" "保护森林草原资源" = true := by decide
example : listedPair_462d6246078b_4 "每个公民" "未列事项" = false := by decide
example : listedPair_462d6246078b_4 "未列对象" "保护森林草原资源" = false := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第三十四条（节选）　防火期内，禁止在森林草原防火区烧灰积肥、烧荒烧炭、焚烧垃圾，点烧田（埂）、牧草、秸秆，吸烟、烧纸、烧香、烤火、野炊和燃放烟花爆竹、孔明灯等野外用火。
地方行政主体、公共职责与适用对象
-/
-- 仅防火期内列举禁止的部分野外用火行为。第一项取「森林草原防火区」这类主体或条件，第二项取「吸烟」这类对应事项。
def listedPair_462d6246078b_34 (scope item : String) : Bool :=
  (["森林草原防火区"] : List String).contains scope && (["吸烟", "烧纸", "烧香", "烤火", "野炊"] : List String).contains item
theorem rule_462d6246078b_34 (s i : String) :
    listedPair_462d6246078b_34 s i = true ↔ s ∈ (["森林草原防火区"] : List String) ∧ i ∈ (["吸烟", "烧纸", "烧香", "烤火", "野炊"] : List String) := by
  simp only [listedPair_462d6246078b_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_462d6246078b_34 "森林草原防火区" "吸烟" = true := by decide
example : listedPair_462d6246078b_34 "森林草原防火区" "野炊" = true := by decide
example : listedPair_462d6246078b_34 "森林草原防火区" "未列事项" = false := by decide
example : listedPair_462d6246078b_34 "未列对象" "野炊" = false := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第六十条（节选）　本条例所称森林草原火灾，分为一般火灾、较大火灾、重大火灾和特别重大火灾，具体划分标准按照国务院《森林防火条例》和国家有关规定执行。
地方行政主体、公共职责与适用对象
-/
-- 仅判断等级名称，划分标准外部给定。第一项取「森林草原火灾」这类主体或条件，第二项取「一般火灾」这类对应事项。
def listedPair_462d6246078b_60 (scope item : String) : Bool :=
  (["森林草原火灾"] : List String).contains scope && (["一般火灾", "较大火灾", "重大火灾", "特别重大火灾"] : List String).contains item
theorem rule_462d6246078b_60 (s i : String) :
    listedPair_462d6246078b_60 s i = true ↔ s ∈ (["森林草原火灾"] : List String) ∧ i ∈ (["一般火灾", "较大火灾", "重大火灾", "特别重大火灾"] : List String) := by
  simp only [listedPair_462d6246078b_60, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_462d6246078b_60 "森林草原火灾" "一般火灾" = true := by decide
example : listedPair_462d6246078b_60 "森林草原火灾" "特别重大火灾" = true := by decide
example : listedPair_462d6246078b_60 "森林草原火灾" "未列事项" = false := by decide
example : listedPair_462d6246078b_60 "未列对象" "特别重大火灾" = false := by decide

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第十六条（节选）　压力管道的安装、改造以及紧急抢修过程，应当经国务院特种设备安全监督管理部门核准的特种设备检验检测机构按照安全技术规范进行监督检验，未经监督检验合格的不得交付使用。
地方行政主体、公共职责与适用对象
-/
-- 压力管道须经核准机构依法监督检验的过程。第一项取「安装」这类主体或条件，第二项取「监督检验」这类对应事项。
def listedPair_9e1afc177b30_16 (scope item : String) : Bool :=
  (["安装", "改造", "紧急抢修"] : List String).contains scope && (["监督检验"] : List String).contains item
theorem rule_9e1afc177b30_16 (s i : String) :
    listedPair_9e1afc177b30_16 s i = true ↔ s ∈ (["安装", "改造", "紧急抢修"] : List String) ∧ i ∈ (["监督检验"] : List String) := by
  simp only [listedPair_9e1afc177b30_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9e1afc177b30_16 "安装" "监督检验" = true := by decide
example : listedPair_9e1afc177b30_16 "紧急抢修" "监督检验" = true := by decide
example : listedPair_9e1afc177b30_16 "安装" "未列事项" = false := by decide
example : listedPair_9e1afc177b30_16 "未列对象" "监督检验" = false := by decide

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第十四条（节选）　生产经营畜禽遗传材料的单位应当建立系谱档案、产品出入库记录、配种记录等信息资料，系谱档案应当长期保存。
地方行政主体、公共职责与适用对象
-/
-- 限生产经营畜禽遗传材料单位的档案义务。第一项取「系谱档案」这类主体或条件，第二项取「长期保存」这类对应事项。
def listedPair_8c196b277867_14 (scope item : String) : Bool :=
  (["系谱档案"] : List String).contains scope && (["长期保存"] : List String).contains item
theorem rule_8c196b277867_14 (s i : String) :
    listedPair_8c196b277867_14 s i = true ↔ s ∈ (["系谱档案"] : List String) ∧ i ∈ (["长期保存"] : List String) := by
  simp only [listedPair_8c196b277867_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8c196b277867_14 "系谱档案" "长期保存" = true := by decide
example : listedPair_8c196b277867_14 "系谱档案" "长期保存" = true := by decide
example : listedPair_8c196b277867_14 "系谱档案" "未列事项" = false := by decide
example : listedPair_8c196b277867_14 "未列对象" "长期保存" = false := by decide

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第三十五条（节选）　自治区培育畜牧科技服务企业，为中小养殖户提供良种繁育、饲料营养、疫病检测诊断治疗、机械化生产、产品储运、废弃物资源化利用等实用科技服务。
地方行政主体、公共职责与适用对象
-/
-- 科技服务企业的部分服务领域。第一项取「中小养殖户」这类主体或条件，第二项取「机械化生产」这类对应事项。
def listedPair_8c196b277867_35 (scope item : String) : Bool :=
  (["中小养殖户"] : List String).contains scope && (["机械化生产", "产品储运", "废弃物资源化利用"] : List String).contains item
theorem rule_8c196b277867_35 (s i : String) :
    listedPair_8c196b277867_35 s i = true ↔ s ∈ (["中小养殖户"] : List String) ∧ i ∈ (["机械化生产", "产品储运", "废弃物资源化利用"] : List String) := by
  simp only [listedPair_8c196b277867_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8c196b277867_35 "中小养殖户" "机械化生产" = true := by decide
example : listedPair_8c196b277867_35 "中小养殖户" "废弃物资源化利用" = true := by decide
example : listedPair_8c196b277867_35 "中小养殖户" "未列事项" = false := by decide
example : listedPair_8c196b277867_35 "未列对象" "废弃物资源化利用" = false := by decide

end LocalLaw.Supplement
