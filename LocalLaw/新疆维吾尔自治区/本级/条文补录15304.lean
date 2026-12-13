import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第八条（节选）　在自治区通过互联网站、应用程序、论坛、博客、微博客、即时通讯工具、搜索引擎、直播平台以及其他具有新闻舆论或社会动员功能的应用，向社会公众提供新闻信息采编发布、转载服务，以及提供新闻信息发布平台服务，应当取得互联网新闻信息服务许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f36dea8153e_8 : Rule :=
  ⟨"在自治区通过互联网站、应用程序、论坛、博客、微博客、即时通讯工具、搜索引擎、直播平台以及其他具有新闻舆论或社会动员功能的应用，向社会公众提供新闻信息采编发布、转载服务，以及提供新闻信息发布平台服务，", "本分句依上下文确定的适用主体", "", "取得互联网新闻信息服务许可", .duty⟩
theorem rule_9f36dea8153e_8 (e : Evidence) :
    review check_9f36dea8153e_8 e = outcome check_9f36dea8153e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f36dea8153e_8.context = .yes ∧ e.party check_9f36dea8153e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f36dea8153e_8.action = .yes ∧ qualification check_9f36dea8153e_8 e = .yes :=
  review_iff check_9f36dea8153e_8 e
example : tests check_9f36dea8153e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第五条（节选）　预防未成年人犯罪工作应当坚持党委领导、政府主导、部门联动、村（居）民委员会协助、学校和家庭尽责、社会协同、公众参与、法治保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ebf0ceac28a_5 : Rule :=
  ⟨"预防未成年人犯罪工作", "预防未成年人犯罪工作", "", "坚持党委领导、政府主导、部门联动、村（居）民委员会协助、学校和家庭尽责、社会协同、公众参与、法治保障", .duty⟩
theorem rule_6ebf0ceac28a_5 (e : Evidence) :
    review check_6ebf0ceac28a_5 e = outcome check_6ebf0ceac28a_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_5.context = .yes ∧ e.party check_6ebf0ceac28a_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_5.action = .yes ∧ qualification check_6ebf0ceac28a_5 e = .yes :=
  review_iff check_6ebf0ceac28a_5 e
example : tests check_6ebf0ceac28a_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第十六条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他有关社会组织，应当根据自身的特点和优势，组织、举办展览会、报告会、演讲会、文艺汇演、法治文化基层行等多种形式的活动，加强预防未成年人犯罪的法治宣传教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ebf0ceac28a_16 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他有关社会组织，", "本分句依上下文确定的适用主体", "", "根据自身的特点和优势，组织、举办展览会、报告会、演讲会、文艺汇演、法治文化基层行等多种形式的活动，加强预防未成年人犯罪的法治宣传教育", .duty⟩
theorem rule_6ebf0ceac28a_16 (e : Evidence) :
    review check_6ebf0ceac28a_16 e = outcome check_6ebf0ceac28a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_16.context = .yes ∧ e.party check_6ebf0ceac28a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_16.action = .yes ∧ qualification check_6ebf0ceac28a_16 e = .yes :=
  review_iff check_6ebf0ceac28a_16 e
example : tests check_6ebf0ceac28a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第四十条（节选）　依法进行查询的单位和个人应当对相关记录信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ebf0ceac28a_40 : Rule :=
  ⟨"依法进行查询的单位和个人", "依法进行查询的单位和个人", "", "对相关记录信息予以保密", .duty⟩
theorem rule_6ebf0ceac28a_40 (e : Evidence) :
    review check_6ebf0ceac28a_40 e = outcome check_6ebf0ceac28a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_40.context = .yes ∧ e.party check_6ebf0ceac28a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_40.action = .yes ∧ qualification check_6ebf0ceac28a_40 e = .yes :=
  review_iff check_6ebf0ceac28a_40 e
example : tests check_6ebf0ceac28a_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第四十二条（节选）　因被拘留、逮捕以及在未成年犯管教所执行刑罚没有完成义务教育的未成年人，公安机关、人民检察院、人民法院、司法行政部门应当与教育行政部门相互配合，从场地、师资、经费等方面保证未成年人继续接受义务教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ebf0ceac28a_42 : Rule :=
  ⟨"因被拘留、逮捕以及在未成年犯管教所执行刑罚没有完成义务教育的未成年人", "公安机关、人民检察院、人民法院、司法行政部门", "", "与教育行政部门相互配合，从场地、师资、经费等方面保证未成年人继续接受义务教育", .duty⟩
theorem rule_6ebf0ceac28a_42 (e : Evidence) :
    review check_6ebf0ceac28a_42 e = outcome check_6ebf0ceac28a_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_42.context = .yes ∧ e.party check_6ebf0ceac28a_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_42.action = .yes ∧ qualification check_6ebf0ceac28a_42 e = .yes :=
  review_iff check_6ebf0ceac28a_42 e
example : tests check_6ebf0ceac28a_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第二十四条（节选）　食品小作坊对新投产、停产后重新生产或者改变生产工艺后生产的食品，应当委托有资质的检验机构进行检验；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60dd0b435128_24 : Rule :=
  ⟨"食品小作坊对新投产、停产后重新生产或者改变生产工艺后生产的食品，", "本分句依上下文确定的适用主体", "", "委托有资质的检验机构进行检验", .duty⟩
theorem rule_60dd0b435128_24 (e : Evidence) :
    review check_60dd0b435128_24 e = outcome check_60dd0b435128_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dd0b435128_24.context = .yes ∧ e.party check_60dd0b435128_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dd0b435128_24.action = .yes ∧ qualification check_60dd0b435128_24 e = .yes :=
  review_iff check_60dd0b435128_24 e
example : tests check_60dd0b435128_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第三十四条（节选）　县（市、区）人民政府应当组织市场监督、卫生健康、生态环境、城市管理、应急管理等有关部门和乡（镇）人民政府、街道办事处，对食品小作坊、小餐饮店、小食杂店和食品摊贩开展综合治理，依法查处违法生产经营行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60dd0b435128_34 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "组织市场监督、卫生健康、生态环境、城市管理、应急管理等有关部门和乡（镇）人民政府、街道办事处，对食品小作坊、小餐饮店、小食杂店和食品摊贩开展综合治理，依法查处违法生产经营行为", .duty⟩
theorem rule_60dd0b435128_34 (e : Evidence) :
    review check_60dd0b435128_34 e = outcome check_60dd0b435128_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dd0b435128_34.context = .yes ∧ e.party check_60dd0b435128_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dd0b435128_34.action = .yes ∧ qualification check_60dd0b435128_34 e = .yes :=
  review_iff check_60dd0b435128_34 e
example : tests check_60dd0b435128_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第三十九条（节选）　市场监督管理部门接到报告后应当按照法律、法规以及食品安全事故应急预案的规定，会同有关部门进行调查处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60dd0b435128_39 : Rule :=
  ⟨"市场监督管理部门接到报告后", "本分句依上下文确定的适用主体", "", "按照法律、法规以及食品安全事故应急预案的规定，会同有关部门进行调查处置", .duty⟩
theorem rule_60dd0b435128_39 (e : Evidence) :
    review check_60dd0b435128_39 e = outcome check_60dd0b435128_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dd0b435128_39.context = .yes ∧ e.party check_60dd0b435128_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dd0b435128_39.action = .yes ∧ qualification check_60dd0b435128_39 e = .yes :=
  review_iff check_60dd0b435128_39 e
example : tests check_60dd0b435128_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第十八条（节选）　高速公路经营者应当编制高速公路养护规划和年度养护计划，报自治区人民政府交通运输主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da3c012ad40b_18 : Rule :=
  ⟨"高速公路经营者", "高速公路经营者", "", "编制高速公路养护规划和年度养护计划，报自治区人民政府交通运输主管部门备案", .duty⟩
theorem rule_da3c012ad40b_18 (e : Evidence) :
    review check_da3c012ad40b_18 e = outcome check_da3c012ad40b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_18.context = .yes ∧ e.party check_da3c012ad40b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_18.action = .yes ∧ qualification check_da3c012ad40b_18 e = .yes :=
  review_iff check_da3c012ad40b_18 e
example : tests check_da3c012ad40b_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第十九条（节选）　高速公路经营者应当按照有关规定对高速公路进行巡查、隐患排查，并制作完整记录；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da3c012ad40b_19 : Rule :=
  ⟨"高速公路经营者", "高速公路经营者", "", "按照有关规定对高速公路进行巡查、隐患排查，并制作完整记录", .duty⟩
theorem rule_da3c012ad40b_19 (e : Evidence) :
    review check_da3c012ad40b_19 e = outcome check_da3c012ad40b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_19.context = .yes ∧ e.party check_da3c012ad40b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_19.action = .yes ∧ qualification check_da3c012ad40b_19 e = .yes :=
  review_iff check_da3c012ad40b_19 e
example : tests check_da3c012ad40b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第三十五条（节选）　高速公路经营者应当在高速公路沿线和服务区公布报警求助电话号码，提供便民服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da3c012ad40b_35 : Rule :=
  ⟨"高速公路经营者", "高速公路经营者", "", "在高速公路沿线和服务区公布报警求助电话号码，提供便民服务", .duty⟩
theorem rule_da3c012ad40b_35 (e : Evidence) :
    review check_da3c012ad40b_35 e = outcome check_da3c012ad40b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_35.context = .yes ∧ e.party check_da3c012ad40b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_35.action = .yes ∧ qualification check_da3c012ad40b_35 e = .yes :=
  review_iff check_da3c012ad40b_35 e
example : tests check_da3c012ad40b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第五十四条（节选）　行人、非机动车、拖拉机、农用三轮车以及其他设计最高时速低于七十公里的机动车等，不得进入高速公路。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da3c012ad40b_54 : Rule :=
  ⟨"行人、非机动车、拖拉机、农用三轮车以及其他设计最高时速低于七十公里的机动车等，", "本分句依上下文确定的适用主体", "", "进入高速公路", .ban⟩
theorem rule_da3c012ad40b_54 (e : Evidence) :
    review check_da3c012ad40b_54 e = outcome check_da3c012ad40b_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_54.context = .yes ∧ e.party check_da3c012ad40b_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_54.action = .yes ∧ qualification check_da3c012ad40b_54 e = .yes :=
  review_iff check_da3c012ad40b_54 e
example : tests check_da3c012ad40b_54 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第十五条（节选）　投资者在开发区内投资兴办企业事业项目，应当符合国家和自治区的产业政策、产业导向和技术先进的新兴企业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5e04ada246c0_15 : Rule :=
  ⟨"投资者在开发区内投资兴办企业事业项目，", "本分句依上下文确定的适用主体", "", "符合国家和自治区的产业政策、产业导向和技术先进的新兴企业", .duty⟩
theorem rule_5e04ada246c0_15 (e : Evidence) :
    review check_5e04ada246c0_15 e = outcome check_5e04ada246c0_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e04ada246c0_15.context = .yes ∧ e.party check_5e04ada246c0_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e04ada246c0_15.action = .yes ∧ qualification check_5e04ada246c0_15 e = .yes :=
  review_iff check_5e04ada246c0_15 e
example : tests check_5e04ada246c0_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第四十条（节选）　中哈合作中心应当利用区位和政策优势，重点发展贸易洽谈、商品展示和销售、仓储运输、商业服务设施、金融服务、教育医疗服务、国际会展等综合功能，创新商业模式，拓宽服务贸易功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8dbf4e1cf7ea_40 : Rule :=
  ⟨"中哈合作中心", "本分句依上下文确定的适用主体", "", "利用区位和政策优势，重点发展贸易洽谈、商品展示和销售、仓储运输、商业服务设施、金融服务、教育医疗服务、国际会展等综合功能，创新商业模式，拓宽服务贸易功能", .duty⟩
theorem rule_8dbf4e1cf7ea_40 (e : Evidence) :
    review check_8dbf4e1cf7ea_40 e = outcome check_8dbf4e1cf7ea_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dbf4e1cf7ea_40.context = .yes ∧ e.party check_8dbf4e1cf7ea_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dbf4e1cf7ea_40.action = .yes ∧ qualification check_8dbf4e1cf7ea_40 e = .yes :=
  review_iff check_8dbf4e1cf7ea_40 e
example : tests check_8dbf4e1cf7ea_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
