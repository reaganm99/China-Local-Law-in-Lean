import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第四条（节选）　执法检查监督的主要内容：（一）贯彻实施法律、法规以及有关决议、决定的基本情况；（二）为实施有关法律、法规制定的规章或者其他规范性文件的合法性；
列举前两项归类核对
-/
def check_7567bd1001b7_4 : Rule :=
  ⟨"执法检查监督的主要内容", .member, "贯彻实施法律、法规以及有关决议、决定的基本情况", "为实施有关法律、法规制定的规章或者其他规范性文件的合法性"⟩
theorem rule_7567bd1001b7_4 (e : Evidence) (i : Position) :
    review check_7567bd1001b7_4 e i = .listed ↔
    e.applies check_7567bd1001b7_4 i (words check_7567bd1001b7_4 i) = .yes ∧
    e.fact check_7567bd1001b7_4 i (words check_7567bd1001b7_4 i) = .yes :=
  positive_iff check_7567bd1001b7_4 e i
example : tests check_7567bd1001b7_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第十条（节选）　预备会议议程包括：（一）选举主席团和秘书长；（二）表决会议议程草案；
列举前两项归类核对
-/
def check_5c39907991c8_10 : Rule :=
  ⟨"预备会议议程包括", .member, "选举主席团和秘书长", "表决会议议程草案"⟩
theorem rule_5c39907991c8_10 (e : Evidence) (i : Position) :
    review check_5c39907991c8_10 e i = .listed ↔
    e.applies check_5c39907991c8_10 i (words check_5c39907991c8_10 i) = .yes ∧
    e.fact check_5c39907991c8_10 i (words check_5c39907991c8_10 i) = .yes :=
  positive_iff check_5c39907991c8_10 e i
example : tests check_5c39907991c8_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第十二条（节选）　本省定价项目和下列关系群众切身利益的政府指导价和政府定价的制定或调整，应当建立听证会制度：（一）公用事业价格；（二）公益性服务价格；
列举前两项分别核对
-/
def check_888be99381b8_12 : Rule :=
  ⟨"本省定价项目和下列关系群众切身利益的政府指导价和政府定价的制定或调整，应当建立听证会制度", .must, "公用事业价格", "公益性服务价格"⟩
theorem rule_888be99381b8_12 (e : Evidence) (i : Position) :
    review check_888be99381b8_12 e i = .fulfilled ↔
    e.applies check_888be99381b8_12 i (words check_888be99381b8_12 i) = .yes ∧
    e.fact check_888be99381b8_12 i (words check_888be99381b8_12 i) = .yes :=
  positive_iff check_888be99381b8_12 e i
example : tests check_888be99381b8_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第二条（节选）　本规定所称华侨房屋包括：（一）华侨和归侨的私有房屋；（二）依法继承的华侨和归侨的私有房屋；
列举前两项归类核对
-/
def check_6e78ac9ad7a7_2 : Rule :=
  ⟨"本规定所称华侨房屋包括", .member, "华侨和归侨的私有房屋", "依法继承的华侨和归侨的私有房屋"⟩
theorem rule_6e78ac9ad7a7_2 (e : Evidence) (i : Position) :
    review check_6e78ac9ad7a7_2 e i = .listed ↔
    e.applies check_6e78ac9ad7a7_2 i (words check_6e78ac9ad7a7_2 i) = .yes ∧
    e.fact check_6e78ac9ad7a7_2 i (words check_6e78ac9ad7a7_2 i) = .yes :=
  positive_iff check_6e78ac9ad7a7_2 e i
example : tests check_6e78ac9ad7a7_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第六条（节选）　农民负担包括：（一）法律、法规规定农民应当缴纳的税金；（二）法律、法规规定农民应当向国家缴纳的资源费；
列举前两项归类核对
-/
def check_0e82387f850e_6 : Rule :=
  ⟨"农民负担包括", .member, "法律、法规规定农民应当缴纳的税金", "法律、法规规定农民应当向国家缴纳的资源费"⟩
theorem rule_0e82387f850e_6 (e : Evidence) (i : Position) :
    review check_0e82387f850e_6 e i = .listed ↔
    e.applies check_0e82387f850e_6 i (words check_0e82387f850e_6 i) = .yes ∧
    e.fact check_0e82387f850e_6 i (words check_0e82387f850e_6 i) = .yes :=
  positive_iff check_0e82387f850e_6 e i
example : tests check_0e82387f850e_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第九条（节选）　下列规范性文件，应当报送本级人大常委会备案：（一）省人民政府、设区的市人民政府制定的规章；（二）县级以上地方各级人民政府制定以及经其批准以政府组成部门、办事机构、直属机构名义制定的规范性文件；
列举前两项分别核对
-/
def check_74d45ed4ac3e_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人大常委会备案", .must, "省人民政府、设区的市人民政府制定的规章", "县级以上地方各级人民政府制定以及经其批准以政府组成部门、办事机构、直属机构名义制定的规范性文件"⟩
theorem rule_74d45ed4ac3e_9 (e : Evidence) (i : Position) :
    review check_74d45ed4ac3e_9 e i = .fulfilled ↔
    e.applies check_74d45ed4ac3e_9 i (words check_74d45ed4ac3e_9 i) = .yes ∧
    e.fact check_74d45ed4ac3e_9 i (words check_74d45ed4ac3e_9 i) = .yes :=
  positive_iff check_74d45ed4ac3e_9 e i
example : tests check_74d45ed4ac3e_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人大常委会备案：（一）设区的市、县级人大及其常委会作出的决议、决定等规范性文件；（二）乡、民族乡、镇人大作出的决议、决定等规范性文件；
列举前两项分别核对
-/
def check_74d45ed4ac3e_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人大常委会备案", .must, "设区的市、县级人大及其常委会作出的决议、决定等规范性文件", "乡、民族乡、镇人大作出的决议、决定等规范性文件"⟩
theorem rule_74d45ed4ac3e_10 (e : Evidence) (i : Position) :
    review check_74d45ed4ac3e_10 e i = .fulfilled ↔
    e.applies check_74d45ed4ac3e_10 i (words check_74d45ed4ac3e_10 i) = .yes ∧
    e.fact check_74d45ed4ac3e_10 i (words check_74d45ed4ac3e_10 i) = .yes :=
  positive_iff check_74d45ed4ac3e_10 e i
example : tests check_74d45ed4ac3e_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第二十三条（节选）　以划拨方式取得建设用地的，应当提交的权属来源证明文件包括：（一）人民政府批准用地文件；（二）征地红线图；
列举前两项分别核对
-/
def check_2e6325da2d62_23 : Rule :=
  ⟨"以划拨方式取得建设用地的，应当提交的权属来源证明文件包括", .must, "人民政府批准用地文件", "征地红线图"⟩
theorem rule_2e6325da2d62_23 (e : Evidence) (i : Position) :
    review check_2e6325da2d62_23 e i = .fulfilled ↔
    e.applies check_2e6325da2d62_23 i (words check_2e6325da2d62_23 i) = .yes ∧
    e.fact check_2e6325da2d62_23 i (words check_2e6325da2d62_23 i) = .yes :=
  positive_iff check_2e6325da2d62_23 e i
example : tests check_2e6325da2d62_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第二十四条（节选）　以出让方式取得土地使用权的，应当提交的权属来源证明文件包括：（一）国有土地使用权出让合同；（二）人民政府批准用地文件；
列举前两项分别核对
-/
def check_2e6325da2d62_24 : Rule :=
  ⟨"以出让方式取得土地使用权的，应当提交的权属来源证明文件包括", .must, "国有土地使用权出让合同", "人民政府批准用地文件"⟩
theorem rule_2e6325da2d62_24 (e : Evidence) (i : Position) :
    review check_2e6325da2d62_24 e i = .fulfilled ↔
    e.applies check_2e6325da2d62_24 i (words check_2e6325da2d62_24 i) = .yes ∧
    e.fact check_2e6325da2d62_24 i (words check_2e6325da2d62_24 i) = .yes :=
  positive_iff check_2e6325da2d62_24 e i
example : tests check_2e6325da2d62_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第二十六条（节选）　变更登记分为：（一）土地权属变更登记；（二）更名登记；
列举前两项归类核对
-/
def check_2e6325da2d62_26 : Rule :=
  ⟨"变更登记分为", .member, "土地权属变更登记", "更名登记"⟩
theorem rule_2e6325da2d62_26 (e : Evidence) (i : Position) :
    review check_2e6325da2d62_26 e i = .listed ↔
    e.applies check_2e6325da2d62_26 i (words check_2e6325da2d62_26 i) = .yes ∧
    e.fact check_2e6325da2d62_26 i (words check_2e6325da2d62_26 i) = .yes :=
  positive_iff check_2e6325da2d62_26 e i
example : tests check_2e6325da2d62_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第九条（节选）　土地管理部门的监察职责是：（一）监督检查土地法律、法规的实施情况；（二）受理对土地违法行为的检举或控告；
列举前两项归类核对
-/
def check_358088361cfc_9 : Rule :=
  ⟨"土地管理部门的监察职责是", .member, "监督检查土地法律、法规的实施情况", "受理对土地违法行为的检举或控告"⟩
theorem rule_358088361cfc_9 (e : Evidence) (i : Position) :
    review check_358088361cfc_9 e i = .listed ↔
    e.applies check_358088361cfc_9 i (words check_358088361cfc_9 i) = .yes ∧
    e.fact check_358088361cfc_9 i (words check_358088361cfc_9 i) = .yes :=
  positive_iff check_358088361cfc_9 e i
example : tests check_358088361cfc_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第六条（节选）　平安建设主管机构负责组织、协调、督促本行政区域内的平安建设工作，履行以下具体职责：（一）贯彻落实党中央、国务院关于平安建设的决策部署；（二）宣传和实施平安建设相关法律、法规、政策和建设规划；
列举前两项归类核对
-/
def check_55dd285e32aa_6 : Rule :=
  ⟨"平安建设主管机构负责组织、协调、督促本行政区域内的平安建设工作，履行以下具体职责", .member, "贯彻落实党中央、国务院关于平安建设的决策部署", "宣传和实施平安建设相关法律、法规、政策和建设规划"⟩
theorem rule_55dd285e32aa_6 (e : Evidence) (i : Position) :
    review check_55dd285e32aa_6 e i = .listed ↔
    e.applies check_55dd285e32aa_6 i (words check_55dd285e32aa_6 i) = .yes ∧
    e.fact check_55dd285e32aa_6 i (words check_55dd285e32aa_6 i) = .yes :=
  positive_iff check_55dd285e32aa_6 e i
example : tests check_55dd285e32aa_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第十六条（节选）　教育督导机构在基础教育、职业教育、高等教育、终身教育等各级各类教育方面，对本级人民政府相关部门和下级人民政府实施的教育督导，包括下列事项：（一）各级各类教育规划布局、协调发展情况；（二）义务教育普及水平、均衡发展状况；
列举前两项归类核对
-/
def check_96bc2f7f8a28_16 : Rule :=
  ⟨"教育督导机构在基础教育、职业教育、高等教育、终身教育等各级各类教育方面，对本级人民政府相关部门和下级人民政府实施的教育督导，包括下列事项", .member, "各级各类教育规划布局、协调发展情况", "义务教育普及水平、均衡发展状况"⟩
theorem rule_96bc2f7f8a28_16 (e : Evidence) (i : Position) :
    review check_96bc2f7f8a28_16 e i = .listed ↔
    e.applies check_96bc2f7f8a28_16 i (words check_96bc2f7f8a28_16 i) = .yes ∧
    e.fact check_96bc2f7f8a28_16 i (words check_96bc2f7f8a28_16 i) = .yes :=
  positive_iff check_96bc2f7f8a28_16 e i
example : tests check_96bc2f7f8a28_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第十七条（节选）　教育督导机构对学校实施的教育督导，包括下列事项：（一）依法自主办学与民主管理情况；（二）学生德、智、体、美全面发展情况；
列举前两项归类核对
-/
def check_96bc2f7f8a28_17 : Rule :=
  ⟨"教育督导机构对学校实施的教育督导，包括下列事项", .member, "依法自主办学与民主管理情况", "学生德、智、体、美全面发展情况"⟩
theorem rule_96bc2f7f8a28_17 (e : Evidence) (i : Position) :
    review check_96bc2f7f8a28_17 e i = .listed ↔
    e.applies check_96bc2f7f8a28_17 i (words check_96bc2f7f8a28_17 i) = .yes ∧
    e.fact check_96bc2f7f8a28_17 i (words check_96bc2f7f8a28_17 i) = .yes :=
  positive_iff check_96bc2f7f8a28_17 e i
example : tests check_96bc2f7f8a28_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第三十二条（节选）　审计事项主要包括：（一）年度财务收支计划及其执行情况；（二）村集体资产的管理、使用和债权、债务、损益情况；
列举前两项归类核对
-/
def check_a4e5b9f52cc8_32 : Rule :=
  ⟨"审计事项主要包括", .member, "年度财务收支计划及其执行情况", "村集体资产的管理、使用和债权、债务、损益情况"⟩
theorem rule_a4e5b9f52cc8_32 (e : Evidence) (i : Position) :
    review check_a4e5b9f52cc8_32 e i = .listed ↔
    e.applies check_a4e5b9f52cc8_32 i (words check_a4e5b9f52cc8_32 i) = .yes ∧
    e.fact check_a4e5b9f52cc8_32 i (words check_a4e5b9f52cc8_32 i) = .yes :=
  positive_iff check_a4e5b9f52cc8_32 e i
example : tests check_a4e5b9f52cc8_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第三十四条（节选）　地方各级人民政府应当按照本行政区域内的森林面积安排森林防火经费，森林防火经费使用范围包括：（一）森林火灾的扑救经费；（二）森林防火基础设施建设经费；
列举前两项归类核对
-/
def check_7241dc953955_34 : Rule :=
  ⟨"地方各级人民政府应当按照本行政区域内的森林面积安排森林防火经费，森林防火经费使用范围包括", .member, "森林火灾的扑救经费", "森林防火基础设施建设经费"⟩
theorem rule_7241dc953955_34 (e : Evidence) (i : Position) :
    review check_7241dc953955_34 e i = .listed ↔
    e.applies check_7241dc953955_34 i (words check_7241dc953955_34 i) = .yes ∧
    e.fact check_7241dc953955_34 i (words check_7241dc953955_34 i) = .yes :=
  positive_iff check_7241dc953955_34 e i
example : tests check_7241dc953955_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第十七条（节选）　武夷山国家公园的保护对象包括：（一）森林、山岭、草地、荒地，水流、滩涂以及其他湿地；（二）野生动植物；
列举前两项归类核对
-/
def check_3111ea86d4ef_17 : Rule :=
  ⟨"武夷山国家公园的保护对象包括", .member, "森林、山岭、草地、荒地，水流、滩涂以及其他湿地", "野生动植物"⟩
theorem rule_3111ea86d4ef_17 (e : Evidence) (i : Position) :
    review check_3111ea86d4ef_17 e i = .listed ↔
    e.applies check_3111ea86d4ef_17 i (words check_3111ea86d4ef_17 i) = .yes ∧
    e.fact check_3111ea86d4ef_17 i (words check_3111ea86d4ef_17 i) = .yes :=
  positive_iff check_3111ea86d4ef_17 e i
example : tests check_3111ea86d4ef_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第十条（节选）　海上搜寻救助应急预案主要包括：（一）海上搜寻救助应急组织指挥体系及其职责任务；（二）海上险情的预警和预防机制；
列举前两项归类核对
-/
def check_f310a655a25c_10 : Rule :=
  ⟨"海上搜寻救助应急预案主要包括", .member, "海上搜寻救助应急组织指挥体系及其职责任务", "海上险情的预警和预防机制"⟩
theorem rule_f310a655a25c_10 (e : Evidence) (i : Position) :
    review check_f310a655a25c_10 e i = .listed ↔
    e.applies check_f310a655a25c_10 i (words check_f310a655a25c_10 i) = .yes ∧
    e.fact check_f310a655a25c_10 i (words check_f310a655a25c_10 i) = .yes :=
  positive_iff check_f310a655a25c_10 e i
example : tests check_f310a655a25c_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第十条（节选）　爱国卫生监督员履行以下职责：（一）对所管理范围内的爱国卫生工作进行监督、检查和指导；（二）受爱卫会的委托，对违反本条例的行为进行调查、了解；
列举前两项归类核对
-/
def check_25d68d00f837_10 : Rule :=
  ⟨"爱国卫生监督员履行以下职责", .member, "对所管理范围内的爱国卫生工作进行监督、检查和指导", "受爱卫会的委托，对违反本条例的行为进行调查、了解"⟩
theorem rule_25d68d00f837_10 (e : Evidence) (i : Position) :
    review check_25d68d00f837_10 e i = .listed ↔
    e.applies check_25d68d00f837_10 i (words check_25d68d00f837_10 i) = .yes ∧
    e.fact check_25d68d00f837_10 i (words check_25d68d00f837_10 i) = .yes :=
  positive_iff check_25d68d00f837_10 e i
example : tests check_25d68d00f837_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第十八条（节选）　管理规约是以全体业主合意为基础，通过业主大会确定的程序以书面形式订立的，规范有关物业的使用、维护、管理以及业主的权利、义务，对全体业主具有约束力的自行管理行为准则，包括以下主要内容：（一）共有或者共用物业的使用、维护要求；（二）物业服务区域内专项维修资金的筹集、管理、使用及其他各类公共费用的分担；
列举前两项归类核对
-/
def check_52156570acf2_18 : Rule :=
  ⟨"管理规约是以全体业主合意为基础，通过业主大会确定的程序以书面形式订立的，规范有关物业的使用、维护、管理以及业主的权利、义务，对全体业主具有约束力的自行管理行为准则，包括以下主要内容", .member, "共有或者共用物业的使用、维护要求", "物业服务区域内专项维修资金的筹集、管理、使用及其他各类公共费用的分担"⟩
theorem rule_52156570acf2_18 (e : Evidence) (i : Position) :
    review check_52156570acf2_18 e i = .listed ↔
    e.applies check_52156570acf2_18 i (words check_52156570acf2_18 i) = .yes ∧
    e.fact check_52156570acf2_18 i (words check_52156570acf2_18 i) = .yes :=
  positive_iff check_52156570acf2_18 e i
example : tests check_52156570acf2_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第三条（节选）　主要包括：（一）重要机构、会议、事件、战役的旧址或者遗址；（二）重要人物和具有重要影响的英雄烈士的故居、旧居、活动地、墓地和遗物；
列举前两项归类核对
-/
def check_3e274fecfd86_3 : Rule :=
  ⟨"主要包括", .member, "重要机构、会议、事件、战役的旧址或者遗址", "重要人物和具有重要影响的英雄烈士的故居、旧居、活动地、墓地和遗物"⟩
theorem rule_3e274fecfd86_3 (e : Evidence) (i : Position) :
    review check_3e274fecfd86_3 e i = .listed ↔
    e.applies check_3e274fecfd86_3 i (words check_3e274fecfd86_3 i) = .yes ∧
    e.fact check_3e274fecfd86_3 i (words check_3e274fecfd86_3 i) = .yes :=
  positive_iff check_3e274fecfd86_3 e i
example : tests check_3e274fecfd86_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第六十四条（节选）　行政执法监督包括下列内容：（一）法律、法规、规章的实施情况；（二）行政执法主体和执法程序的合法性；
列举前两项归类核对
-/
def check_10af3cef6da8_64 : Rule :=
  ⟨"行政执法监督包括下列内容", .member, "法律、法规、规章的实施情况", "行政执法主体和执法程序的合法性"⟩
theorem rule_10af3cef6da8_64 (e : Evidence) (i : Position) :
    review check_10af3cef6da8_64 e i = .listed ↔
    e.applies check_10af3cef6da8_64 i (words check_10af3cef6da8_64 i) = .yes ∧
    e.fact check_10af3cef6da8_64 i (words check_10af3cef6da8_64 i) = .yes :=
  positive_iff check_10af3cef6da8_64 e i
example : tests check_10af3cef6da8_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文节选
第十条（节选）　移送案件通知书应包括以下内容：（一）案件移送的理由；（二）移送机关和接受移送机关名称；
列举前两项归类核对
-/
def check_8651ef4bffe6_10 : Rule :=
  ⟨"移送案件通知书应包括以下内容", .member, "案件移送的理由", "移送机关和接受移送机关名称"⟩
theorem rule_8651ef4bffe6_10 (e : Evidence) (i : Position) :
    review check_8651ef4bffe6_10 e i = .listed ↔
    e.applies check_8651ef4bffe6_10 i (words check_8651ef4bffe6_10 i) = .yes ∧
    e.fact check_8651ef4bffe6_10 i (words check_8651ef4bffe6_10 i) = .yes :=
  positive_iff check_8651ef4bffe6_10 e i
example : tests check_8651ef4bffe6_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第十六条（节选）　对部门预算草案初步方案初步审查的重点包括：（一）部门各项收支全部纳入预算情况；（二）部门预算与支出政策、部门职能及承担的重点工作、重大改革任务衔接匹配情况；
列举前两项归类核对
-/
def check_d4eef2272051_16 : Rule :=
  ⟨"对部门预算草案初步方案初步审查的重点包括", .member, "部门各项收支全部纳入预算情况", "部门预算与支出政策、部门职能及承担的重点工作、重大改革任务衔接匹配情况"⟩
theorem rule_d4eef2272051_16 (e : Evidence) (i : Position) :
    review check_d4eef2272051_16 e i = .listed ↔
    e.applies check_d4eef2272051_16 i (words check_d4eef2272051_16 i) = .yes ∧
    e.fact check_d4eef2272051_16 i (words check_d4eef2272051_16 i) = .yes :=
  positive_iff check_d4eef2272051_16 e i
example : tests check_d4eef2272051_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第二十条（节选）　县级以上人民代表大会对预算草案及其报告、预算执行情况报告审查的重点包括：（一）上一年度预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算安排是否符合预算法等法律法规的规定；
列举前两项归类核对
-/
def check_d4eef2272051_20 : Rule :=
  ⟨"县级以上人民代表大会对预算草案及其报告、预算执行情况报告审查的重点包括", .member, "上一年度预算执行情况是否符合本级人民代表大会预算决议的要求", "预算安排是否符合预算法等法律法规的规定"⟩
theorem rule_d4eef2272051_20 (e : Evidence) (i : Position) :
    review check_d4eef2272051_20 e i = .listed ↔
    e.applies check_d4eef2272051_20 i (words check_d4eef2272051_20 i) = .yes ∧
    e.fact check_d4eef2272051_20 i (words check_d4eef2272051_20 i) = .yes :=
  positive_iff check_d4eef2272051_20 e i
example : tests check_d4eef2272051_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第二十六条（节选）　县级以上人大及其常委会对预算执行情况监督的重点包括：（一）执行预算法等法律法规和本级人大及其常委会有关预算决议、决定情况；（二）预算批复和公开情况；
列举前两项归类核对
-/
def check_d4eef2272051_26 : Rule :=
  ⟨"县级以上人大及其常委会对预算执行情况监督的重点包括", .member, "执行预算法等法律法规和本级人大及其常委会有关预算决议、决定情况", "预算批复和公开情况"⟩
theorem rule_d4eef2272051_26 (e : Evidence) (i : Position) :
    review check_d4eef2272051_26 e i = .listed ↔
    e.applies check_d4eef2272051_26 i (words check_d4eef2272051_26 i) = .yes ∧
    e.fact check_d4eef2272051_26 i (words check_d4eef2272051_26 i) = .yes :=
  positive_iff check_d4eef2272051_26 e i
example : tests check_d4eef2272051_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第三十一条（节选）　县级以上人大常委会对预算调整方案审查重点包括：（一）调整的理由和依据；（二）调整的项目和数额；
列举前两项归类核对
-/
def check_d4eef2272051_31 : Rule :=
  ⟨"县级以上人大常委会对预算调整方案审查重点包括", .member, "调整的理由和依据", "调整的项目和数额"⟩
theorem rule_d4eef2272051_31 (e : Evidence) (i : Position) :
    review check_d4eef2272051_31 e i = .listed ↔
    e.applies check_d4eef2272051_31 i (words check_d4eef2272051_31 i) = .yes ∧
    e.fact check_d4eef2272051_31 i (words check_d4eef2272051_31 i) = .yes :=
  positive_iff check_d4eef2272051_31 e i
example : tests check_d4eef2272051_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
