import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第五十二条（节选）　鼓励对矿井水、雨水、再生水等非常规水资源的开发利用。
鼓励事项
-/
def check_7b43cc60864e_52 : Rule := ⟨.encourage, "", none, "对矿井水、雨水、再生水等非常规水资源的开发利用"⟩
theorem rule_7b43cc60864e_52 (e : Evidence) (c : Claim) :
    review check_7b43cc60864e_52 e c = .matchesText ↔ applies check_7b43cc60864e_52 e c :=
  matches_iff check_7b43cc60864e_52 e c
example : tests check_7b43cc60864e_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第五条（节选）　鼓励举办民办普通高级中学、职业中专学校、职业高级中学、幼儿园。
鼓励事项
-/
def check_03b79c1e8901_5 : Rule := ⟨.encourage, "", none, "举办民办普通高级中学、职业中专学校、职业高级中学、幼儿园"⟩
theorem rule_03b79c1e8901_5 (e : Evidence) (c : Claim) :
    review check_03b79c1e8901_5 e c = .matchesText ↔ applies check_03b79c1e8901_5 e c :=
  matches_iff check_03b79c1e8901_5 e c
example : tests check_03b79c1e8901_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第十三条（节选）　鼓励创建无吸烟单位。
鼓励事项
-/
def check_c628b85c2c8b_13 : Rule := ⟨.encourage, "", none, "创建无吸烟单位"⟩
theorem rule_c628b85c2c8b_13 (e : Evidence) (c : Claim) :
    review check_c628b85c2c8b_13 e c = .matchesText ↔ applies check_c628b85c2c8b_13 e c :=
  matches_iff check_c628b85c2c8b_13 e c
example : tests check_c628b85c2c8b_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第三十七条（节选）　鼓励公民、法人和其他组织以捐赠、资助、认保、认养、提供技术服务或者提出建议等方式参与历史文化名城的保护和利用工作。
鼓励事项
-/
def check_25f57fdafde8_37 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以捐赠、资助、认保、认养、提供技术服务或者提出建议等方式参与历史文化名城的保护和利用工作"⟩
theorem rule_25f57fdafde8_37 (e : Evidence) (c : Claim) :
    review check_25f57fdafde8_37 e c = .matchesText ↔ applies check_25f57fdafde8_37 e c :=
  matches_iff check_25f57fdafde8_37 e c
example : tests check_25f57fdafde8_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第五条（节选）　鼓励、支持社会力量投资兴办公园。
鼓励与支持事项
-/
def check_db2744900f6b_5 : Rule := ⟨.both, "", none, "社会力量投资兴办公园"⟩
theorem rule_db2744900f6b_5 (e : Evidence) (c : Claim) :
    review check_db2744900f6b_5 e c = .matchesText ↔ applies check_db2744900f6b_5 e c :=
  matches_iff check_db2744900f6b_5 e c
example : tests check_db2744900f6b_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第三十六条（节选）　鼓励和支持依法登记的涉犬行业协会、动物保护组织等社会组织和志愿者依法开展犬只救助、文明养犬宣传等活动。
鼓励与支持事项
-/
def check_a9d12d9a9870_36 : Rule := ⟨.both, "", none, "依法登记的涉犬行业协会、动物保护组织等社会组织和志愿者依法开展犬只救助、文明养犬宣传等活动"⟩
theorem rule_a9d12d9a9870_36 (e : Evidence) (c : Claim) :
    review check_a9d12d9a9870_36 e c = .matchesText ↔ applies check_a9d12d9a9870_36 e c :=
  matches_iff check_a9d12d9a9870_36 e c
example : tests check_a9d12d9a9870_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第二十条（节选）　鼓励已建包装印刷、制鞋等项目使用低挥发性有机物含量的涂料、油墨、胶粘剂等原辅材料。
鼓励事项
-/
def check_d6b2df6b6a33_20 : Rule := ⟨.encourage, "", none, "已建包装印刷、制鞋等项目使用低挥发性有机物含量的涂料、油墨、胶粘剂等原辅材料"⟩
theorem rule_d6b2df6b6a33_20 (e : Evidence) (c : Claim) :
    review check_d6b2df6b6a33_20 e c = .matchesText ↔ applies check_d6b2df6b6a33_20 e c :=
  matches_iff check_d6b2df6b6a33_20 e c
example : tests check_d6b2df6b6a33_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第十七条（节选）　鼓励建设单位、施工单位优先使用可现场回收利用的建筑垃圾。
鼓励事项
-/
def check_f4ed72f05a64_17 : Rule := ⟨.encourage, "", none, "建设单位、施工单位优先使用可现场回收利用的建筑垃圾"⟩
theorem rule_f4ed72f05a64_17 (e : Evidence) (c : Claim) :
    review check_f4ed72f05a64_17 e c = .matchesText ↔ applies check_f4ed72f05a64_17 e c :=
  matches_iff check_f4ed72f05a64_17 e c
example : tests check_f4ed72f05a64_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第七条（节选）　鼓励采用新技术、新材料、新工艺制作、设置户外广告。
鼓励事项
-/
def check_b3f0046e0a4e_7 : Rule := ⟨.encourage, "", none, "采用新技术、新材料、新工艺制作、设置户外广告"⟩
theorem rule_b3f0046e0a4e_7 (e : Evidence) (c : Claim) :
    review check_b3f0046e0a4e_7 e c = .matchesText ↔ applies check_b3f0046e0a4e_7 e c :=
  matches_iff check_b3f0046e0a4e_7 e c
example : tests check_b3f0046e0a4e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第二十七条（节选）　鼓励公民、法人和其他组织开发、经营摩崖石刻文化创意产品和旅游项目。
鼓励事项
-/
def check_f727615c6232_27 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织开发、经营摩崖石刻文化创意产品和旅游项目"⟩
theorem rule_f727615c6232_27 (e : Evidence) (c : Claim) :
    review check_f727615c6232_27 e c = .matchesText ↔ applies check_f727615c6232_27 e c :=
  matches_iff check_f727615c6232_27 e c
example : tests check_f727615c6232_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第二十条（节选）　鼓励学校及其他教育机构、书店、出版发行机构等单位开展阅读推广活动。
鼓励事项
-/
def check_f90cb62a7e56_20 : Rule := ⟨.encourage, "", none, "学校及其他教育机构、书店、出版发行机构等单位开展阅读推广活动"⟩
theorem rule_f90cb62a7e56_20 (e : Evidence) (c : Claim) :
    review check_f90cb62a7e56_20 e c = .matchesText ↔ applies check_f90cb62a7e56_20 e c :=
  matches_iff check_f90cb62a7e56_20 e c
example : tests check_f90cb62a7e56_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第二十七条（节选）　支持公共场所和女职工集中的国家机关、企业事业单位按照有关规定配备母婴室。
支持事项
-/
def check_f90cb62a7e56_27 : Rule := ⟨.support, "", none, "公共场所和女职工集中的国家机关、企业事业单位按照有关规定配备母婴室"⟩
theorem rule_f90cb62a7e56_27 (e : Evidence) (c : Claim) :
    review check_f90cb62a7e56_27 e c = .matchesText ↔ applies check_f90cb62a7e56_27 e c :=
  matches_iff check_f90cb62a7e56_27 e c
example : tests check_f90cb62a7e56_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第五条（节选）　鼓励、支持单位和个人按照统一规划、合理利用的原则投资兴建水工程。
鼓励与支持事项
-/
def check_2a1923a44b40_5 : Rule := ⟨.both, "", none, "单位和个人按照统一规划、合理利用的原则投资兴建水工程"⟩
theorem rule_2a1923a44b40_5 (e : Evidence) (c : Claim) :
    review check_2a1923a44b40_5 e c = .matchesText ↔ applies check_2a1923a44b40_5 e c :=
  matches_iff check_2a1923a44b40_5 e c
example : tests check_2a1923a44b40_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第八条（节选）　鼓励和支持国内外投资者以合资、合作、独资以及其他方式投资建设防洪工程。
鼓励与支持事项
-/
def check_934be0f954a0_8 : Rule := ⟨.both, "", none, "国内外投资者以合资、合作、独资以及其他方式投资建设防洪工程"⟩
theorem rule_934be0f954a0_8 (e : Evidence) (c : Claim) :
    review check_934be0f954a0_8 e c = .matchesText ↔ applies check_934be0f954a0_8 e c :=
  matches_iff check_934be0f954a0_8 e c
example : tests check_934be0f954a0_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第九条（节选）　鼓励公民、法人和其他组织依法设立海丝史迹保护社会基金。
鼓励事项
-/
def check_04200050cec4_9 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法设立海丝史迹保护社会基金"⟩
theorem rule_04200050cec4_9 (e : Evidence) (c : Claim) :
    review check_04200050cec4_9 e c = .matchesText ↔ applies check_04200050cec4_9 e c :=
  matches_iff check_04200050cec4_9 e c
example : tests check_04200050cec4_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第三十五条（节选）　鼓励大型商业综合体、超高层公共建筑的管理机构以及三级医院、高等院校、大型连锁企业等单位聘用取得一级注册消防工程师执业资格的人员担任消防安全管理人或者参与单位消防工作。
鼓励事项
-/
def check_31bbeea1599a_35 : Rule := ⟨.encourage, "", none, "大型商业综合体、超高层公共建筑的管理机构以及三级医院、高等院校、大型连锁企业等单位聘用取得一级注册消防工程师执业资格的人员担任消防安全管理人或者参与单位消防工作"⟩
theorem rule_31bbeea1599a_35 (e : Evidence) (c : Claim) :
    review check_31bbeea1599a_35 e c = .matchesText ↔ applies check_31bbeea1599a_35 e c :=
  matches_iff check_31bbeea1599a_35 e c
example : tests check_31bbeea1599a_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第三十九条（节选）　鼓励在国家机关、企业事业单位、社区等场所设置可回收物的分类回收设施。
鼓励事项
-/
def check_f7489d76a3d3_39 : Rule := ⟨.encourage, "", none, "在国家机关、企业事业单位、社区等场所设置可回收物的分类回收设施"⟩
theorem rule_f7489d76a3d3_39 (e : Evidence) (c : Claim) :
    review check_f7489d76a3d3_39 e c = .matchesText ↔ applies check_f7489d76a3d3_39 e c :=
  matches_iff check_f7489d76a3d3_39 e c
example : tests check_f7489d76a3d3_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第四十条（节选）　鼓励企业、个人采取创新奖励方式发动居民和单位开展生活垃圾源头减量和分类。
鼓励事项
-/
def check_f7489d76a3d3_40 : Rule := ⟨.encourage, "", none, "企业、个人采取创新奖励方式发动居民和单位开展生活垃圾源头减量和分类"⟩
theorem rule_f7489d76a3d3_40 (e : Evidence) (c : Claim) :
    review check_f7489d76a3d3_40 e c = .matchesText ↔ applies check_f7489d76a3d3_40 e c :=
  matches_iff check_f7489d76a3d3_40 e c
example : tests check_f7489d76a3d3_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第九条（节选）　鼓励研究开发机构、高等学校、学术团体和科学技术工作者与国（境）内外科技界建立合作关系。
鼓励事项
-/
def check_22c06a0b0122_9 : Rule := ⟨.encourage, "", none, "研究开发机构、高等学校、学术团体和科学技术工作者与国（境）内外科技界建立合作关系"⟩
theorem rule_22c06a0b0122_9 (e : Evidence) (c : Claim) :
    review check_22c06a0b0122_9 e c = .matchesText ↔ applies check_22c06a0b0122_9 e c :=
  matches_iff check_22c06a0b0122_9 e c
example : tests check_22c06a0b0122_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第十条（节选）　鼓励企业、事业单位和群众性科技组织进行中间试验、工业性试验、农业试验示范。
鼓励事项
-/
def check_22c06a0b0122_10 : Rule := ⟨.encourage, "", none, "企业、事业单位和群众性科技组织进行中间试验、工业性试验、农业试验示范"⟩
theorem rule_22c06a0b0122_10 (e : Evidence) (c : Claim) :
    review check_22c06a0b0122_10 e c = .matchesText ↔ applies check_22c06a0b0122_10 e c :=
  matches_iff check_22c06a0b0122_10 e c
example : tests check_22c06a0b0122_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第十四条（节选）　鼓励企业、农村集体经济组织与具备条件的科研单位、高等院校建立产学研和农科教基地。
鼓励事项
-/
def check_22c06a0b0122_14 : Rule := ⟨.encourage, "", none, "企业、农村集体经济组织与具备条件的科研单位、高等院校建立产学研和农科教基地"⟩
theorem rule_22c06a0b0122_14 (e : Evidence) (c : Claim) :
    review check_22c06a0b0122_14 e c = .matchesText ↔ applies check_22c06a0b0122_14 e c :=
  matches_iff check_22c06a0b0122_14 e c
example : tests check_22c06a0b0122_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第十七条（节选）　支持有条件的科技型企业采取上市、发行企业债券等多种形式进行资本市场融资。
支持事项
-/
def check_22c06a0b0122_17 : Rule := ⟨.support, "", some "有条件的", "科技型企业采取上市、发行企业债券等多种形式进行资本市场融资"⟩
theorem rule_22c06a0b0122_17 (e : Evidence) (c : Claim) :
    review check_22c06a0b0122_17 e c = .matchesText ↔ applies check_22c06a0b0122_17 e c :=
  matches_iff check_22c06a0b0122_17 e c
example : tests check_22c06a0b0122_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第二十条（节选）　支持老年教育机构通过志愿服务、媒体宣传、公益义卖、专题展示等形式推广老年教育优质成果。
支持事项
-/
def check_d7bf4fdee09a_20 : Rule := ⟨.support, "", none, "老年教育机构通过志愿服务、媒体宣传、公益义卖、专题展示等形式推广老年教育优质成果"⟩
theorem rule_d7bf4fdee09a_20 (e : Evidence) (c : Claim) :
    review check_d7bf4fdee09a_20 e c = .matchesText ↔ applies check_d7bf4fdee09a_20 e c :=
  matches_iff check_d7bf4fdee09a_20 e c
example : tests check_d7bf4fdee09a_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第十条（节选）　鼓励蔬菜生产经营组织和承包经营者采取投资、投劳、以工补农等形式增加对蔬菜基地的投入。
鼓励事项
-/
def check_32a5609c54be_10 : Rule := ⟨.encourage, "", none, "蔬菜生产经营组织和承包经营者采取投资、投劳、以工补农等形式增加对蔬菜基地的投入"⟩
theorem rule_32a5609c54be_10 (e : Evidence) (c : Claim) :
    review check_32a5609c54be_10 e c = .matchesText ↔ applies check_32a5609c54be_10 e c :=
  matches_iff check_32a5609c54be_10 e c
example : tests check_32a5609c54be_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第八条（节选）　鼓励公民、法人或者其他组织投资轨道交通的建设和运营。
鼓励事项
-/
def check_c1c8ed7b74ac_8 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织投资轨道交通的建设和运营"⟩
theorem rule_c1c8ed7b74ac_8 (e : Evidence) (c : Claim) :
    review check_c1c8ed7b74ac_8 e c = .matchesText ↔ applies check_c1c8ed7b74ac_8 e c :=
  matches_iff check_c1c8ed7b74ac_8 e c
example : tests check_c1c8ed7b74ac_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第十六条（节选）　鼓励、支持教学、科研机构开展闽菜技艺文化理论研究和创新研发。
鼓励与支持事项
-/
def check_00618cc66b09_16 : Rule := ⟨.both, "", none, "教学、科研机构开展闽菜技艺文化理论研究和创新研发"⟩
theorem rule_00618cc66b09_16 (e : Evidence) (c : Claim) :
    review check_00618cc66b09_16 e c = .matchesText ↔ applies check_00618cc66b09_16 e c :=
  matches_iff check_00618cc66b09_16 e c
example : tests check_00618cc66b09_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第十九条（节选）　鼓励单位和个人按照国家规定进行风景名胜资源调查。
鼓励事项
-/
def check_f0449ff03fe0_19 : Rule := ⟨.encourage, "", none, "单位和个人按照国家规定进行风景名胜资源调查"⟩
theorem rule_f0449ff03fe0_19 (e : Evidence) (c : Claim) :
    review check_f0449ff03fe0_19 e c = .matchesText ↔ applies check_f0449ff03fe0_19 e c :=
  matches_iff check_f0449ff03fe0_19 e c
example : tests check_f0449ff03fe0_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
