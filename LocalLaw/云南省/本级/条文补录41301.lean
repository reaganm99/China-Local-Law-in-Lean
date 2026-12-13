import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第三十四条（节选）　促进种业自主创新、原始创新，加强种业知识产权保护，建立健全跨区域、跨部门联动保护和行政司法协同保护机制，维护育种领域知识产权权利人合法权益。
制度、人员、事项和地区的法定对应
-/
-- 建立联动保护机制的协作范围。第一项取「种业知识产权保护」这类主体或条件，第二项取「跨区域」这类对应事项。
def listedPair_013ccef456ad_34 (scope item : String) : Bool :=
  (["种业知识产权保护"] : List String).contains scope && (["跨区域", "跨部门"] : List String).contains item
theorem rule_013ccef456ad_34 (s i : String) :
    listedPair_013ccef456ad_34 s i = true ↔ s ∈ (["种业知识产权保护"] : List String) ∧ i ∈ (["跨区域", "跨部门"] : List String) := by
  simp only [listedPair_013ccef456ad_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_013ccef456ad_34 "种业知识产权保护" "跨区域" = true := by decide
example : listedPair_013ccef456ad_34 "种业知识产权保护" "跨部门" = true := by decide
example : listedPair_013ccef456ad_34 "种业知识产权保护" "未列事项" = false := by decide
example : listedPair_013ccef456ad_34 "未列对象" "跨部门" = false := by decide

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第六条（节选）　农药的经营，按照国务院《农药管理条例》、《危险化学品安全管理条例》的规定办理。
制度、人员、事项和地区的法定对应
-/
-- 条文指定的两项办理依据。第一项取「农药的经营」这类主体或条件，第二项取「农药管理条例」这类对应事项。
def listedPair_7d44156e580f_6 (scope item : String) : Bool :=
  (["农药的经营"] : List String).contains scope && (["农药管理条例", "危险化学品安全管理条例"] : List String).contains item
theorem rule_7d44156e580f_6 (s i : String) :
    listedPair_7d44156e580f_6 s i = true ↔ s ∈ (["农药的经营"] : List String) ∧ i ∈ (["农药管理条例", "危险化学品安全管理条例"] : List String) := by
  simp only [listedPair_7d44156e580f_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7d44156e580f_6 "农药的经营" "农药管理条例" = true := by decide
example : listedPair_7d44156e580f_6 "农药的经营" "危险化学品安全管理条例" = true := by decide
example : listedPair_7d44156e580f_6 "农药的经营" "未列事项" = false := by decide
example : listedPair_7d44156e580f_6 "未列对象" "危险化学品安全管理条例" = false := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第十条（节选）　动物疫病预防实行免疫证、卡、免疫标识和免疫档案管理制度。
制度、人员、事项和地区的法定对应
-/
-- 明列管理凭证和档案。第一项取「动物疫病预防」这类主体或条件，第二项取「免疫证」这类对应事项。
def listedPair_423421a802a5_10 (scope item : String) : Bool :=
  (["动物疫病预防"] : List String).contains scope && (["免疫证", "免疫标识", "免疫档案"] : List String).contains item
theorem rule_423421a802a5_10 (s i : String) :
    listedPair_423421a802a5_10 s i = true ↔ s ∈ (["动物疫病预防"] : List String) ∧ i ∈ (["免疫证", "免疫标识", "免疫档案"] : List String) := by
  simp only [listedPair_423421a802a5_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_423421a802a5_10 "动物疫病预防" "免疫证" = true := by decide
example : listedPair_423421a802a5_10 "动物疫病预防" "免疫档案" = true := by decide
example : listedPair_423421a802a5_10 "动物疫病预防" "未列事项" = false := by decide
example : listedPair_423421a802a5_10 "未列对象" "免疫档案" = false := by decide

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第十四条（节选）　劳动监察采取巡视检查、举报专查、专项监察等方式进行。
制度、人员、事项和地区的法定对应
-/
-- 法定监察方式举例。第一项取「劳动监察」这类主体或条件，第二项取「巡视检查」这类对应事项。
def listedPair_3721f41a2614_14 (scope item : String) : Bool :=
  (["劳动监察"] : List String).contains scope && (["巡视检查", "举报专查", "专项监察"] : List String).contains item
theorem rule_3721f41a2614_14 (s i : String) :
    listedPair_3721f41a2614_14 s i = true ↔ s ∈ (["劳动监察"] : List String) ∧ i ∈ (["巡视检查", "举报专查", "专项监察"] : List String) := by
  simp only [listedPair_3721f41a2614_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3721f41a2614_14 "劳动监察" "巡视检查" = true := by decide
example : listedPair_3721f41a2614_14 "劳动监察" "专项监察" = true := by decide
example : listedPair_3721f41a2614_14 "劳动监察" "未列事项" = false := by decide
example : listedPair_3721f41a2614_14 "未列对象" "专项监察" = false := by decide

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第四条（节选）　地质环境保护工作包括地质环境影响评价，地质环境监测，地质灾害防治，矿山、工程、水文等地质环境治理，地质遗迹和古生物化石保护。
制度、人员、事项和地区的法定对应
-/
-- 主要工作范围。第一项取「地质环境保护工作」这类主体或条件，第二项取「地质环境影响评价」这类对应事项。
def listedPair_e38c14fe24de_4 (scope item : String) : Bool :=
  (["地质环境保护工作"] : List String).contains scope && (["地质环境影响评价", "地质环境监测", "地质灾害防治"] : List String).contains item
theorem rule_e38c14fe24de_4 (s i : String) :
    listedPair_e38c14fe24de_4 s i = true ↔ s ∈ (["地质环境保护工作"] : List String) ∧ i ∈ (["地质环境影响评价", "地质环境监测", "地质灾害防治"] : List String) := by
  simp only [listedPair_e38c14fe24de_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e38c14fe24de_4 "地质环境保护工作" "地质环境影响评价" = true := by decide
example : listedPair_e38c14fe24de_4 "地质环境保护工作" "地质灾害防治" = true := by decide
example : listedPair_e38c14fe24de_4 "地质环境保护工作" "未列事项" = false := by decide
example : listedPair_e38c14fe24de_4 "未列对象" "地质灾害防治" = false := by decide

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第十九条（节选）　在农村开展农产品加工、保鲜、贮藏、运输以及农田机械作业等技术服务的基础设施用地，纳入农业建设用地的管理。
制度、人员、事项和地区的法定对应
-/
-- 农村相应农产品等技术服务基础设施用地的管理类别。第一项取「加工」这类主体或条件，第二项取「农业建设用地」这类对应事项。
def listedPair_793b1d32662b_19 (scope item : String) : Bool :=
  (["加工", "保鲜", "贮藏", "运输", "农田机械作业"] : List String).contains scope && (["农业建设用地"] : List String).contains item
theorem rule_793b1d32662b_19 (s i : String) :
    listedPair_793b1d32662b_19 s i = true ↔ s ∈ (["加工", "保鲜", "贮藏", "运输", "农田机械作业"] : List String) ∧ i ∈ (["农业建设用地"] : List String) := by
  simp only [listedPair_793b1d32662b_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_793b1d32662b_19 "加工" "农业建设用地" = true := by decide
example : listedPair_793b1d32662b_19 "农田机械作业" "农业建设用地" = true := by decide
example : listedPair_793b1d32662b_19 "加工" "未列事项" = false := by decide
example : listedPair_793b1d32662b_19 "未列对象" "农业建设用地" = false := by decide

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第十三条（节选）　技术经营机构中从事技术贸易工作的专业技术人员，可按其从事技术相对应的职称序列评审、聘任。
制度、人员、事项和地区的法定对应
-/
-- 从事技术贸易时可按相应职称序列处理。第一项取「专业技术人员」这类主体或条件，第二项取「评审」这类对应事项。
def listedPair_082ac1a05497_13 (scope item : String) : Bool :=
  (["专业技术人员"] : List String).contains scope && (["评审", "聘任"] : List String).contains item
theorem rule_082ac1a05497_13 (s i : String) :
    listedPair_082ac1a05497_13 s i = true ↔ s ∈ (["专业技术人员"] : List String) ∧ i ∈ (["评审", "聘任"] : List String) := by
  simp only [listedPair_082ac1a05497_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_082ac1a05497_13 "专业技术人员" "评审" = true := by decide
example : listedPair_082ac1a05497_13 "专业技术人员" "聘任" = true := by decide
example : listedPair_082ac1a05497_13 "专业技术人员" "未列事项" = false := by decide
example : listedPair_082ac1a05497_13 "未列对象" "聘任" = false := by decide

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第三十三条（节选）　罚没收入上缴国库。
制度、人员、事项和地区的法定对应
-/
-- 收入应当上缴的去向。第一项取「罚没收入」这类主体或条件，第二项取「国库」这类对应事项。
def listedPair_edad8907ec2f_33 (scope item : String) : Bool :=
  (["罚没收入"] : List String).contains scope && (["国库"] : List String).contains item
theorem rule_edad8907ec2f_33 (s i : String) :
    listedPair_edad8907ec2f_33 s i = true ↔ s ∈ (["罚没收入"] : List String) ∧ i ∈ (["国库"] : List String) := by
  simp only [listedPair_edad8907ec2f_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_edad8907ec2f_33 "罚没收入" "国库" = true := by decide
example : listedPair_edad8907ec2f_33 "罚没收入" "国库" = true := by decide
example : listedPair_edad8907ec2f_33 "罚没收入" "未列事项" = false := by decide
example : listedPair_edad8907ec2f_33 "未列对象" "国库" = false := by decide

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第二条（节选）　民族乡是在少数民族聚居的地方建立的乡级行政区域。
制度、人员、事项和地区的法定对应
-/
-- 少数民族聚居地设立的该类区域的层级。第一项取「民族乡」这类主体或条件，第二项取「乡级行政区域」这类对应事项。
def listedPair_31b103bfedbe_2 (scope item : String) : Bool :=
  (["民族乡"] : List String).contains scope && (["乡级行政区域"] : List String).contains item
theorem rule_31b103bfedbe_2 (s i : String) :
    listedPair_31b103bfedbe_2 s i = true ↔ s ∈ (["民族乡"] : List String) ∧ i ∈ (["乡级行政区域"] : List String) := by
  simp only [listedPair_31b103bfedbe_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_31b103bfedbe_2 "民族乡" "乡级行政区域" = true := by decide
example : listedPair_31b103bfedbe_2 "民族乡" "乡级行政区域" = true := by decide
example : listedPair_31b103bfedbe_2 "民族乡" "未列事项" = false := by decide
example : listedPair_31b103bfedbe_2 "未列对象" "乡级行政区域" = false := by decide

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第五条（节选）　法制宣传教育工作要总体规划，分步实施；条块结合，以块为主；因地制宜，分类指导；学用结合，注重实效。
制度、人员、事项和地区的法定对应
-/
-- 工作原则。第一项取「法制宣传教育工作」这类主体或条件，第二项取「总体规划」这类对应事项。
def listedPair_1b19e59470e3_5 (scope item : String) : Bool :=
  (["法制宣传教育工作"] : List String).contains scope && (["总体规划", "分步实施", "因地制宜", "分类指导", "学用结合", "注重实效"] : List String).contains item
theorem rule_1b19e59470e3_5 (s i : String) :
    listedPair_1b19e59470e3_5 s i = true ↔ s ∈ (["法制宣传教育工作"] : List String) ∧ i ∈ (["总体规划", "分步实施", "因地制宜", "分类指导", "学用结合", "注重实效"] : List String) := by
  simp only [listedPair_1b19e59470e3_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1b19e59470e3_5 "法制宣传教育工作" "总体规划" = true := by decide
example : listedPair_1b19e59470e3_5 "法制宣传教育工作" "注重实效" = true := by decide
example : listedPair_1b19e59470e3_5 "法制宣传教育工作" "未列事项" = false := by decide
example : listedPair_1b19e59470e3_5 "未列对象" "注重实效" = false := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第五十二条（节选）　拆迁安置房、经济适用住房适用本条例商品房的有关规定。
制度、人员、事项和地区的法定对应
-/
-- 两类住房参照的本条例规定范围。第一项取「拆迁安置房」这类主体或条件，第二项取「商品房」这类对应事项。
def listedPair_213c6e873c81_52 (scope item : String) : Bool :=
  (["拆迁安置房", "经济适用住房"] : List String).contains scope && (["商品房"] : List String).contains item
theorem rule_213c6e873c81_52 (s i : String) :
    listedPair_213c6e873c81_52 s i = true ↔ s ∈ (["拆迁安置房", "经济适用住房"] : List String) ∧ i ∈ (["商品房"] : List String) := by
  simp only [listedPair_213c6e873c81_52, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_213c6e873c81_52 "拆迁安置房" "商品房" = true := by decide
example : listedPair_213c6e873c81_52 "经济适用住房" "商品房" = true := by decide
example : listedPair_213c6e873c81_52 "拆迁安置房" "未列事项" = false := by decide
example : listedPair_213c6e873c81_52 "未列对象" "商品房" = false := by decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第五条（节选）　滇池水质适用国家《地表水环境质量标准》（GB3838—2002）。
制度、人员、事项和地区的法定对应
-/
-- 适用原文所列国家标准版本。第一项取「滇池水质」这类主体或条件，第二项取「地表水环境质量标准」这类对应事项。
def listedPair_d6c95ee6fdca_5 (scope item : String) : Bool :=
  (["滇池水质"] : List String).contains scope && (["地表水环境质量标准"] : List String).contains item
theorem rule_d6c95ee6fdca_5 (s i : String) :
    listedPair_d6c95ee6fdca_5 s i = true ↔ s ∈ (["滇池水质"] : List String) ∧ i ∈ (["地表水环境质量标准"] : List String) := by
  simp only [listedPair_d6c95ee6fdca_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d6c95ee6fdca_5 "滇池水质" "地表水环境质量标准" = true := by decide
example : listedPair_d6c95ee6fdca_5 "滇池水质" "地表水环境质量标准" = true := by decide
example : listedPair_d6c95ee6fdca_5 "滇池水质" "未列事项" = false := by decide
example : listedPair_d6c95ee6fdca_5 "未列对象" "地表水环境质量标准" = false := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第二十二条（节选）　管道燃气经营企业对其供气范围内的市政燃气设施、建筑区划红线内居民用户专有燃气设施以外的燃气设施承担运行、维护、抢修和更新改造的责任。
制度、人员、事项和地区的法定对应
-/
-- 限企业供气范围，第二类又限建筑区划红线内。第一项取「市政燃气设施」这类主体或条件，第二项取「运行」这类对应事项。
def listedPair_945afbc0a546_22 (scope item : String) : Bool :=
  (["市政燃气设施", "居民用户专有燃气设施以外的燃气设施"] : List String).contains scope && (["运行", "维护", "抢修", "更新改造"] : List String).contains item
theorem rule_945afbc0a546_22 (s i : String) :
    listedPair_945afbc0a546_22 s i = true ↔ s ∈ (["市政燃气设施", "居民用户专有燃气设施以外的燃气设施"] : List String) ∧ i ∈ (["运行", "维护", "抢修", "更新改造"] : List String) := by
  simp only [listedPair_945afbc0a546_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_945afbc0a546_22 "市政燃气设施" "运行" = true := by decide
example : listedPair_945afbc0a546_22 "居民用户专有燃气设施以外的燃气设施" "更新改造" = true := by decide
example : listedPair_945afbc0a546_22 "市政燃气设施" "未列事项" = false := by decide
example : listedPair_945afbc0a546_22 "未列对象" "更新改造" = false := by decide

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第五十条（节选）　人民法院可以通过依法提出司法建议和行政审判白皮书、人民检察院可以通过依法提出检察建议等形式，对执法办案中发现的有关矛盾纠纷化解的问题提出建议。
制度、人员、事项和地区的法定对应
-/
-- 依法开展相关工作的选用形式。第一项取「人民法院」这类主体或条件，第二项取「司法建议」这类对应事项。
def listedPair_107e7062defb_50 (scope item : String) : Bool :=
  (["人民法院"] : List String).contains scope && (["司法建议", "行政审判白皮书"] : List String).contains item
theorem rule_107e7062defb_50 (s i : String) :
    listedPair_107e7062defb_50 s i = true ↔ s ∈ (["人民法院"] : List String) ∧ i ∈ (["司法建议", "行政审判白皮书"] : List String) := by
  simp only [listedPair_107e7062defb_50, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_107e7062defb_50 "人民法院" "司法建议" = true := by decide
example : listedPair_107e7062defb_50 "人民法院" "行政审判白皮书" = true := by decide
example : listedPair_107e7062defb_50 "人民法院" "未列事项" = false := by decide
example : listedPair_107e7062defb_50 "未列对象" "行政审判白皮书" = false := by decide

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第三条（节选）　社会治安综合治理的基本任务是：动员和组织社会各方面的力量，运用政治的、法律的、行政的、经济的、文化的、教育的等多种手段，整治社会治安，打击犯罪和预防犯罪，保障社会稳定。
制度、人员、事项和地区的法定对应
-/
-- 动员社会力量运用的手段类别。第一项取「社会治安综合治理」这类主体或条件，第二项取「政治的」这类对应事项。
def listedPair_7782c8f83ee5_3 (scope item : String) : Bool :=
  (["社会治安综合治理"] : List String).contains scope && (["政治的", "法律的", "行政的", "经济的", "文化的"] : List String).contains item
theorem rule_7782c8f83ee5_3 (s i : String) :
    listedPair_7782c8f83ee5_3 s i = true ↔ s ∈ (["社会治安综合治理"] : List String) ∧ i ∈ (["政治的", "法律的", "行政的", "经济的", "文化的"] : List String) := by
  simp only [listedPair_7782c8f83ee5_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7782c8f83ee5_3 "社会治安综合治理" "政治的" = true := by decide
example : listedPair_7782c8f83ee5_3 "社会治安综合治理" "文化的" = true := by decide
example : listedPair_7782c8f83ee5_3 "社会治安综合治理" "未列事项" = false := by decide
example : listedPair_7782c8f83ee5_3 "未列对象" "文化的" = false := by decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第二十五条（节选）　国际道路运输包括国际道路旅客运输（包括定期和不定期）和国际道路货物运输（包括普通货物和危险货物）。
制度、人员、事项和地区的法定对应
-/
-- 运输法定类别。第一项取「国际道路运输」这类主体或条件，第二项取「国际道路旅客运输」这类对应事项。
def listedPair_6110da471c08_25 (scope item : String) : Bool :=
  (["国际道路运输"] : List String).contains scope && (["国际道路旅客运输", "国际道路货物运输"] : List String).contains item
theorem rule_6110da471c08_25 (s i : String) :
    listedPair_6110da471c08_25 s i = true ↔ s ∈ (["国际道路运输"] : List String) ∧ i ∈ (["国际道路旅客运输", "国际道路货物运输"] : List String) := by
  simp only [listedPair_6110da471c08_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6110da471c08_25 "国际道路运输" "国际道路旅客运输" = true := by decide
example : listedPair_6110da471c08_25 "国际道路运输" "国际道路货物运输" = true := by decide
example : listedPair_6110da471c08_25 "国际道路运输" "未列事项" = false := by decide
example : listedPair_6110da471c08_25 "未列对象" "国际道路货物运输" = false := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第三十四条（节选）　本条例第六条第一款、第二十三条关于邮件的规定，适用于快件；
制度、人员、事项和地区的法定对应
-/
-- 两条关于邮件的规定延伸适用的对象。第一项取「第六条第一款」这类主体或条件，第二项取「快件」这类对应事项。
def listedPair_5332dcce0624_34 (scope item : String) : Bool :=
  (["第六条第一款", "第二十三条"] : List String).contains scope && (["快件"] : List String).contains item
theorem rule_5332dcce0624_34 (s i : String) :
    listedPair_5332dcce0624_34 s i = true ↔ s ∈ (["第六条第一款", "第二十三条"] : List String) ∧ i ∈ (["快件"] : List String) := by
  simp only [listedPair_5332dcce0624_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5332dcce0624_34 "第六条第一款" "快件" = true := by decide
example : listedPair_5332dcce0624_34 "第二十三条" "快件" = true := by decide
example : listedPair_5332dcce0624_34 "第六条第一款" "未列事项" = false := by decide
example : listedPair_5332dcce0624_34 "未列对象" "快件" = false := by decide

end LocalLaw.Supplement
