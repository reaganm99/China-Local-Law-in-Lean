import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第九条（节选）　提请省人大常委会讨论、决定重大事项，应当以议案或者报告形式提出，并主要包括以下内容：（一）重大事项的基本情况；（二）决策方案及其必要性、可行性说明，相关决策的参考资料；
列举前两项归类核对
-/
def check_89b11d5aa2ba_9 : Rule :=
  ⟨"提请省人大常委会讨论、决定重大事项，应当以议案或者报告形式提出，并主要包括以下内容", .member, "重大事项的基本情况", "决策方案及其必要性、可行性说明，相关决策的参考资料"⟩
theorem rule_89b11d5aa2ba_9 (e : Evidence) (i : Position) :
    review check_89b11d5aa2ba_9 e i = .listed ↔
    e.applies check_89b11d5aa2ba_9 i (words check_89b11d5aa2ba_9 i) = .yes ∧
    e.fact check_89b11d5aa2ba_9 i (words check_89b11d5aa2ba_9 i) = .yes :=
  positive_iff check_89b11d5aa2ba_9 e i
example : tests check_89b11d5aa2ba_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第十一条（节选）　各类金融机构应当按照国家规定采取以下措施支持中小企业发展：（一）增加小型微型企业融资规模和比例，运用再贷款、再贴现资金，发行小型微型企业专项金融债；（二）创新中小企业中长期贷款产品，提高中长期贷款比重；
列举前两项分别核对
-/
def check_9df1f1e7481e_11 : Rule :=
  ⟨"各类金融机构应当按照国家规定采取以下措施支持中小企业发展", .must, "增加小型微型企业融资规模和比例，运用再贷款、再贴现资金，发行小型微型企业专项金融债", "创新中小企业中长期贷款产品，提高中长期贷款比重"⟩
theorem rule_9df1f1e7481e_11 (e : Evidence) (i : Position) :
    review check_9df1f1e7481e_11 e i = .fulfilled ↔
    e.applies check_9df1f1e7481e_11 i (words check_9df1f1e7481e_11 i) = .yes ∧
    e.fact check_9df1f1e7481e_11 i (words check_9df1f1e7481e_11 i) = .yes :=
  positive_iff check_9df1f1e7481e_11 e i
example : tests check_9df1f1e7481e_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第六条（节选）　关系社会公共利益、公众安全的基础设施建设项目的招标范围包括：（一）煤炭、石油、天然气、电力、新能源等能源项目；（二）铁路、公路、管道、水运、航空、交通运输辅助业以及其他交通运输业等交通运输项目；
列举前两项归类核对
-/
def check_4067b4996b07_6 : Rule :=
  ⟨"关系社会公共利益、公众安全的基础设施建设项目的招标范围包括", .member, "煤炭、石油、天然气、电力、新能源等能源项目", "铁路、公路、管道、水运、航空、交通运输辅助业以及其他交通运输业等交通运输项目"⟩
theorem rule_4067b4996b07_6 (e : Evidence) (i : Position) :
    review check_4067b4996b07_6 e i = .listed ↔
    e.applies check_4067b4996b07_6 i (words check_4067b4996b07_6 i) = .yes ∧
    e.fact check_4067b4996b07_6 i (words check_4067b4996b07_6 i) = .yes :=
  positive_iff check_4067b4996b07_6 e i
example : tests check_4067b4996b07_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第七条（节选）　关系社会公共利益、公众安全的公用事业建设项目的招标范围包括：（一）供水、供电、供气、供热、园林绿化等市政工程项目；（二）科技、教育、文化等项目；
列举前两项归类核对
-/
def check_4067b4996b07_7 : Rule :=
  ⟨"关系社会公共利益、公众安全的公用事业建设项目的招标范围包括", .member, "供水、供电、供气、供热、园林绿化等市政工程项目", "科技、教育、文化等项目"⟩
theorem rule_4067b4996b07_7 (e : Evidence) (i : Position) :
    review check_4067b4996b07_7 e i = .listed ↔
    e.applies check_4067b4996b07_7 i (words check_4067b4996b07_7 i) = .yes ∧
    e.fact check_4067b4996b07_7 i (words check_4067b4996b07_7 i) = .yes :=
  positive_iff check_4067b4996b07_7 e i
example : tests check_4067b4996b07_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第八条（节选）　全部或者部分使用国有资金投资的建设项目的招标范围包括：（一）使用各级财政预算资金的项目；（二）使用纳入财政管理的各种政府性专项建设基金的项目；
列举前两项归类核对
-/
def check_4067b4996b07_8 : Rule :=
  ⟨"全部或者部分使用国有资金投资的建设项目的招标范围包括", .member, "使用各级财政预算资金的项目", "使用纳入财政管理的各种政府性专项建设基金的项目"⟩
theorem rule_4067b4996b07_8 (e : Evidence) (i : Position) :
    review check_4067b4996b07_8 e i = .listed ↔
    e.applies check_4067b4996b07_8 i (words check_4067b4996b07_8 i) = .yes ∧
    e.fact check_4067b4996b07_8 i (words check_4067b4996b07_8 i) = .yes :=
  positive_iff check_4067b4996b07_8 e i
example : tests check_4067b4996b07_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第九条（节选）　国家融资的建设项目的招标范围包括：（一）使用国家发行债券所筹资金的项目；（二）使用国家对外借款或者担保所筹资金的项目；
列举前两项归类核对
-/
def check_4067b4996b07_9 : Rule :=
  ⟨"国家融资的建设项目的招标范围包括", .member, "使用国家发行债券所筹资金的项目", "使用国家对外借款或者担保所筹资金的项目"⟩
theorem rule_4067b4996b07_9 (e : Evidence) (i : Position) :
    review check_4067b4996b07_9 e i = .listed ↔
    e.applies check_4067b4996b07_9 i (words check_4067b4996b07_9 i) = .yes ∧
    e.fact check_4067b4996b07_9 i (words check_4067b4996b07_9 i) = .yes :=
  positive_iff check_4067b4996b07_9 e i
example : tests check_4067b4996b07_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第十条（节选）　使用国际组织或者外国政府贷款、援助资金的建设项目的招标范围包括：（一）使用世界银行、亚洲开发银行等国际金融组织贷款资金的项目；（二）使用外国政府及其机构贷款资金的项目；
列举前两项归类核对
-/
def check_4067b4996b07_10 : Rule :=
  ⟨"使用国际组织或者外国政府贷款、援助资金的建设项目的招标范围包括", .member, "使用世界银行、亚洲开发银行等国际金融组织贷款资金的项目", "使用外国政府及其机构贷款资金的项目"⟩
theorem rule_4067b4996b07_10 (e : Evidence) (i : Position) :
    review check_4067b4996b07_10 e i = .listed ↔
    e.applies check_4067b4996b07_10 i (words check_4067b4996b07_10 i) = .yes ∧
    e.fact check_4067b4996b07_10 i (words check_4067b4996b07_10 i) = .yes :=
  positive_iff check_4067b4996b07_10 e i
example : tests check_4067b4996b07_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第六条（节选）　扶持革命老区发展资金包括：（一）中央安排的革命老区专项转移支付资金；（二）扶贫开发资金中扶持革命老区发展的专项资金；
列举前两项归类核对
-/
def check_6e03cfe2ca23_6 : Rule :=
  ⟨"扶持革命老区发展资金包括", .member, "中央安排的革命老区专项转移支付资金", "扶贫开发资金中扶持革命老区发展的专项资金"⟩
theorem rule_6e03cfe2ca23_6 (e : Evidence) (i : Position) :
    review check_6e03cfe2ca23_6 e i = .listed ↔
    e.applies check_6e03cfe2ca23_6 i (words check_6e03cfe2ca23_6 i) = .yes ∧
    e.fact check_6e03cfe2ca23_6 i (words check_6e03cfe2ca23_6 i) = .yes :=
  positive_iff check_6e03cfe2ca23_6 e i
example : tests check_6e03cfe2ca23_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第八条（节选）　教育督导机构进行督导的主要内容是：（一）教育工作责任制的落实；（二）教育经费的投入、管理与使用；
列举前两项归类核对
-/
def check_af5d1b19f8e4_8 : Rule :=
  ⟨"教育督导机构进行督导的主要内容是", .member, "教育工作责任制的落实", "教育经费的投入、管理与使用"⟩
theorem rule_af5d1b19f8e4_8 (e : Evidence) (i : Position) :
    review check_af5d1b19f8e4_8 e i = .listed ↔
    e.applies check_af5d1b19f8e4_8 i (words check_af5d1b19f8e4_8 i) = .yes ∧
    e.fact check_af5d1b19f8e4_8 i (words check_af5d1b19f8e4_8 i) = .yes :=
  positive_iff check_af5d1b19f8e4_8 e i
example : tests check_af5d1b19f8e4_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第九条（节选）　现场救护基本知识与技能培训主要包括以下基础性急救内容：（一）呼吸心跳骤停的识别、胸外按压和人工呼吸等心肺复苏术；（二）自动体外除颤仪等急救设备的使用；
列举前两项归类核对
-/
def check_8d908d3a1c8b_9 : Rule :=
  ⟨"现场救护基本知识与技能培训主要包括以下基础性急救内容", .member, "呼吸心跳骤停的识别、胸外按压和人工呼吸等心肺复苏术", "自动体外除颤仪等急救设备的使用"⟩
theorem rule_8d908d3a1c8b_9 (e : Evidence) (i : Position) :
    review check_8d908d3a1c8b_9 e i = .listed ↔
    e.applies check_8d908d3a1c8b_9 i (words check_8d908d3a1c8b_9 i) = .yes ∧
    e.fact check_8d908d3a1c8b_9 i (words check_8d908d3a1c8b_9 i) = .yes :=
  positive_iff check_8d908d3a1c8b_9 e i
example : tests check_8d908d3a1c8b_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第二十六条（节选）　行政执法监督的主要内容：（一）法律、法规、规章的宣传贯彻；（二）规章和其他规范性文件的合法性；
列举前两项归类核对
-/
def check_012111d661a3_26 : Rule :=
  ⟨"行政执法监督的主要内容", .member, "法律、法规、规章的宣传贯彻", "规章和其他规范性文件的合法性"⟩
theorem rule_012111d661a3_26 (e : Evidence) (i : Position) :
    review check_012111d661a3_26 e i = .listed ↔
    e.applies check_012111d661a3_26 i (words check_012111d661a3_26 i) = .yes ∧
    e.fact check_012111d661a3_26 i (words check_012111d661a3_26 i) = .yes :=
  positive_iff check_012111d661a3_26 e i
example : tests check_012111d661a3_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第八条（节选）　行政执法监督主要包括下列内容：（一）履行行政执法职责、落实行政执法责任制情况；（二）行政执法主体、权限、程序的合法性和行政执法决定内容的合法性、适当性；
列举前两项归类核对
-/
def check_2212b37bff8f_8 : Rule :=
  ⟨"行政执法监督主要包括下列内容", .member, "履行行政执法职责、落实行政执法责任制情况", "行政执法主体、权限、程序的合法性和行政执法决定内容的合法性、适当性"⟩
theorem rule_2212b37bff8f_8 (e : Evidence) (i : Position) :
    review check_2212b37bff8f_8 e i = .listed ↔
    e.applies check_2212b37bff8f_8 i (words check_2212b37bff8f_8 i) = .yes ∧
    e.fact check_2212b37bff8f_8 i (words check_2212b37bff8f_8 i) = .yes :=
  positive_iff check_2212b37bff8f_8 e i
example : tests check_2212b37bff8f_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第四条（节选）　下列规范性文件，应当报送本级人大常委会备案：（一）省、设区的市（自治州）人民政府制定的规章；（二）县级以上人民政府及其办公室（厅）制定的规范性文件；
列举前两项分别核对
-/
def check_2c926628545b_4 : Rule :=
  ⟨"下列规范性文件，应当报送本级人大常委会备案", .must, "省、设区的市（自治州）人民政府制定的规章", "县级以上人民政府及其办公室（厅）制定的规范性文件"⟩
theorem rule_2c926628545b_4 (e : Evidence) (i : Position) :
    review check_2c926628545b_4 e i = .fulfilled ↔
    e.applies check_2c926628545b_4 i (words check_2c926628545b_4 i) = .yes ∧
    e.fact check_2c926628545b_4 i (words check_2c926628545b_4 i) = .yes :=
  positive_iff check_2c926628545b_4 e i
example : tests check_2c926628545b_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第五条（节选）　下列规范性文件，应当报送上一级人大常委会备案：（一）设区的市（自治州）和县（市、区）人大及其常委会作出的决议、决定；（二）设区的市、自治州人民政府制定的规章；
列举前两项分别核对
-/
def check_2c926628545b_5 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人大常委会备案", .must, "设区的市（自治州）和县（市、区）人大及其常委会作出的决议、决定", "设区的市、自治州人民政府制定的规章"⟩
theorem rule_2c926628545b_5 (e : Evidence) (i : Position) :
    review check_2c926628545b_5 e i = .fulfilled ↔
    e.applies check_2c926628545b_5 i (words check_2c926628545b_5 i) = .yes ∧
    e.fact check_2c926628545b_5 i (words check_2c926628545b_5 i) = .yes :=
  positive_iff check_2c926628545b_5 e i
example : tests check_2c926628545b_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第七条（节选）　长株潭城市群区域内各市人民政府负责长株潭城市群区域规划在本行政区域内的实施，其职责是：（一）根据长株潭城市群区域规划编制、调整市域规划；（二）组织编制资源节约型和环境友好型社会建设示范区规划；
列举前两项归类核对
-/
def check_e14b7212c4f1_7 : Rule :=
  ⟨"长株潭城市群区域内各市人民政府负责长株潭城市群区域规划在本行政区域内的实施，其职责是", .member, "根据长株潭城市群区域规划编制、调整市域规划", "组织编制资源节约型和环境友好型社会建设示范区规划"⟩
theorem rule_e14b7212c4f1_7 (e : Evidence) (i : Position) :
    review check_e14b7212c4f1_7 e i = .listed ↔
    e.applies check_e14b7212c4f1_7 i (words check_e14b7212c4f1_7 i) = .yes ∧
    e.fact check_e14b7212c4f1_7 i (words check_e14b7212c4f1_7 i) = .yes :=
  positive_iff check_e14b7212c4f1_7 e i
example : tests check_e14b7212c4f1_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第九条（节选）　长株潭城市群区域规划的主要内容包括：（一）资源节约型和环境友好型社会的发展目标与总体空间结构；（二）主要城镇的功能定位和规模；
列举前两项归类核对
-/
def check_e14b7212c4f1_9 : Rule :=
  ⟨"长株潭城市群区域规划的主要内容包括", .member, "资源节约型和环境友好型社会的发展目标与总体空间结构", "主要城镇的功能定位和规模"⟩
theorem rule_e14b7212c4f1_9 (e : Evidence) (i : Position) :
    review check_e14b7212c4f1_9 e i = .listed ↔
    e.applies check_e14b7212c4f1_9 i (words check_e14b7212c4f1_9 i) = .yes ∧
    e.fact check_e14b7212c4f1_9 i (words check_e14b7212c4f1_9 i) = .yes :=
  positive_iff check_e14b7212c4f1_9 e i
example : tests check_e14b7212c4f1_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第十八条（节选）　预算执行情况监督重点包括以下内容：（一）贯彻落实党中央重大方针政策、决策部署情况；（二）执行本级人民代表大会及其常务委员会有关预算决算决议、决定情况；
列举前两项归类核对
-/
def check_7f6c61f49d03_18 : Rule :=
  ⟨"预算执行情况监督重点包括以下内容", .member, "贯彻落实党中央重大方针政策、决策部署情况", "执行本级人民代表大会及其常务委员会有关预算决算决议、决定情况"⟩
theorem rule_7f6c61f49d03_18 (e : Evidence) (i : Position) :
    review check_7f6c61f49d03_18 e i = .listed ↔
    e.applies check_7f6c61f49d03_18 i (words check_7f6c61f49d03_18 i) = .yes ∧
    e.fact check_7f6c61f49d03_18 i (words check_7f6c61f49d03_18 i) = .yes :=
  positive_iff check_7f6c61f49d03_18 e i
example : tests check_7f6c61f49d03_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第二十三条（节选）　预算调整方案审查重点包括以下内容：（一）是否符合预算法等相关法律法规的规定；（二）预算调整的理由和依据是否充分；
列举前两项归类核对
-/
def check_7f6c61f49d03_23 : Rule :=
  ⟨"预算调整方案审查重点包括以下内容", .member, "是否符合预算法等相关法律法规的规定", "预算调整的理由和依据是否充分"⟩
theorem rule_7f6c61f49d03_23 (e : Evidence) (i : Position) :
    review check_7f6c61f49d03_23 e i = .listed ↔
    e.applies check_7f6c61f49d03_23 i (words check_7f6c61f49d03_23 i) = .yes ∧
    e.fact check_7f6c61f49d03_23 i (words check_7f6c61f49d03_23 i) = .yes :=
  positive_iff check_7f6c61f49d03_23 e i
example : tests check_7f6c61f49d03_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第三十二条（节选）　县级以上人民代表大会及其常务委员会对地方政府债务审查重点包括以下内容：（一）政府债务限额和分配方案的合理性；（二）政府债务资金使用方向；
列举前两项归类核对
-/
def check_7f6c61f49d03_32 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会对地方政府债务审查重点包括以下内容", .member, "政府债务限额和分配方案的合理性", "政府债务资金使用方向"⟩
theorem rule_7f6c61f49d03_32 (e : Evidence) (i : Position) :
    review check_7f6c61f49d03_32 e i = .listed ↔
    e.applies check_7f6c61f49d03_32 i (words check_7f6c61f49d03_32 i) = .yes ∧
    e.fact check_7f6c61f49d03_32 i (words check_7f6c61f49d03_32 i) = .yes :=
  positive_iff check_7f6c61f49d03_32 e i
example : tests check_7f6c61f49d03_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第三十三条（节选）　县级以上人民代表大会常务委员会对地方政府债务监督重点包括以下内容：（一）政府债务资金执行情况；（二）使用政府债务资金实施的重大建设项目进展情况；
列举前两项归类核对
-/
def check_7f6c61f49d03_33 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对地方政府债务监督重点包括以下内容", .member, "政府债务资金执行情况", "使用政府债务资金实施的重大建设项目进展情况"⟩
theorem rule_7f6c61f49d03_33 (e : Evidence) (i : Position) :
    review check_7f6c61f49d03_33 e i = .listed ↔
    e.applies check_7f6c61f49d03_33 i (words check_7f6c61f49d03_33 i) = .yes ∧
    e.fact check_7f6c61f49d03_33 i (words check_7f6c61f49d03_33 i) = .yes :=
  positive_iff check_7f6c61f49d03_33 e i
example : tests check_7f6c61f49d03_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
