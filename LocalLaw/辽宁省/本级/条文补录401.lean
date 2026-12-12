import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第十条（节选）　自主专利权首次转化使用在本省的，项目所在地的县级以上人民政府应当在项目立项、土地、场所等方面给予支持。
条件义务
-/
def check_c68baed0e66b_10 : Clause := .duty "自主专利权首次转化使用在本省的" "项目所在地的县级以上人民政府" "在项目立项、土地、场所等方面给予支持"
theorem rule_c68baed0e66b_10 (f : Key → Fact) :
    evaluate check_c68baed0e66b_10 f = .opposed ↔ Opposed check_c68baed0e66b_10 f :=
  opposed_iff _ _
example : probes check_c68baed0e66b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第二十八条（节选）　属地有关部门对相关违法案件难以处理的，应当及时报告上一级行政主管部门直接查办或者督办。
条件义务
-/
def check_16a55e2d1ea0_28 : Clause := .duty "属地有关部门对相关违法案件难以处理的" "" "及时报告上一级行政主管部门直接查办或者督办"
theorem rule_16a55e2d1ea0_28 (f : Key → Fact) :
    evaluate check_16a55e2d1ea0_28 f = .opposed ↔ Opposed check_16a55e2d1ea0_28 f :=
  opposed_iff _ _
example : probes check_16a55e2d1ea0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第六条（节选）　合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的，应当征求上一级中医药主管部门的意见。
条件义务
-/
def check_83c1cf6cfbdb_6 : Clause := .duty "合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的" "" "征求上一级中医药主管部门的意见"
theorem rule_83c1cf6cfbdb_6 (f : Key → Fact) :
    evaluate check_83c1cf6cfbdb_6 f = .opposed ↔ Opposed check_83c1cf6cfbdb_6 f :=
  opposed_iff _ _
example : probes check_83c1cf6cfbdb_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第十一条（节选）　在医疗活动中采用现代科学技术方法的，应当有利于保持和发挥中医药特色优势。
条件义务
-/
def check_83c1cf6cfbdb_11 : Clause := .duty "在医疗活动中采用现代科学技术方法的" "" "有利于保持和发挥中医药特色优势"
theorem rule_83c1cf6cfbdb_11 (f : Key → Fact) :
    evaluate check_83c1cf6cfbdb_11 f = .opposed ↔ Opposed check_83c1cf6cfbdb_11 f :=
  opposed_iff _ _
example : probes check_83c1cf6cfbdb_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第三十二条（节选）　不符合国家药品标准或者不按照省药品监督管理部门制定的炮制规范炮制的，不得出厂、销售。
条件禁止
-/
def check_83c1cf6cfbdb_32 : Clause := .ban "不符合国家药品标准或者不按照省药品监督管理部门制定的炮制规范炮制的" "" "出厂、销售"
theorem rule_83c1cf6cfbdb_32 (f : Key → Fact) :
    evaluate check_83c1cf6cfbdb_32 f = .opposed ↔ Opposed check_83c1cf6cfbdb_32 f :=
  opposed_iff _ _
example : probes check_83c1cf6cfbdb_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第六条（节选）　城市学校应当按照划定的学区招生，并将招生结果向社会公布。
并列义务
-/
def check_97cce4475a5f_6 : Clause := .both "城市学校" "按照划定的学区招生" "将招生结果向社会公布"
theorem rule_97cce4475a5f_6 (f : Key → Fact) :
    evaluate check_97cce4475a5f_6 f = .opposed ↔ Opposed check_97cce4475a5f_6 f :=
  opposed_iff _ _
example : probes check_97cce4475a5f_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第二十九条（节选）　从事职业中介活动的，应当在服务场所明示人力资源服务许可证。
条件义务
-/
def check_7dddee3249dd_29 : Clause := .duty "从事职业中介活动的" "" "在服务场所明示人力资源服务许可证"
theorem rule_7dddee3249dd_29 (f : Key → Fact) :
    evaluate check_7dddee3249dd_29 f = .opposed ↔ Opposed check_7dddee3249dd_29 f :=
  opposed_iff _ _
example : probes check_7dddee3249dd_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第三十三条（节选）　人力资源服务机构在业务活动中收集用人单位和个人信息的，不得泄露或者违法使用所知悉的商业秘密和个人信息。
条件禁止
-/
def check_7dddee3249dd_33 : Clause := .ban "人力资源服务机构在业务活动中收集用人单位和个人信息的" "" "泄露或者违法使用所知悉的商业秘密和个人信息"
theorem rule_7dddee3249dd_33 (f : Key → Fact) :
    evaluate check_7dddee3249dd_33 f = .opposed ↔ Opposed check_7dddee3249dd_33 f :=
  opposed_iff _ _
example : probes check_7dddee3249dd_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第六条（节选）　联名提出的，领衔代表应当使参加联名的代表了解建议、批评和意见的内容。
条件义务
-/
def check_e9a340d2d2fb_6 : Clause := .duty "联名提出的" "领衔代表" "使参加联名的代表了解建议、批评和意见的内容"
theorem rule_e9a340d2d2fb_6 (f : Key → Fact) :
    evaluate check_e9a340d2d2fb_6 f = .opposed ↔ Opposed check_e9a340d2d2fb_6 f :=
  opposed_iff _ _
example : probes check_e9a340d2d2fb_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第十一条（节选）　代表建议、批评和意见涉及国家秘密的，承办单位应当做好保密工作。
条件义务
-/
def check_e9a340d2d2fb_11 : Clause := .duty "代表建议、批评和意见涉及国家秘密的" "承办单位" "做好保密工作"
theorem rule_e9a340d2d2fb_11 (f : Key → Fact) :
    evaluate check_e9a340d2d2fb_11 f = .opposed ↔ Opposed check_e9a340d2d2fb_11 f :=
  opposed_iff _ _
example : probes check_e9a340d2d2fb_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第十三条（节选）　不附法规草案的，应当说明需要规范的主要内容和法律依据。
条件义务
-/
def check_98337048664b_13 : Clause := .duty "不附法规草案的" "" "说明需要规范的主要内容和法律依据"
theorem rule_98337048664b_13 (f : Key → Fact) :
    evaluate check_98337048664b_13 f = .opposed ↔ Opposed check_98337048664b_13 f :=
  opposed_iff _ _
example : probes check_98337048664b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_98337048664b_26 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_98337048664b_26 (f : Key → Fact) :
    evaluate check_98337048664b_26 f = .opposed ↔ Opposed check_98337048664b_26 f :=
  opposed_iff _ _
example : probes check_98337048664b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第五十四条（节选）　对不违背上述原则和规定的，应当在四个月内予以批准。
条件义务
-/
def check_98337048664b_54 : Clause := .duty "对不违背上述原则和规定的" "" "在四个月内予以批准"
theorem rule_98337048664b_54 (f : Key → Fact) :
    evaluate check_98337048664b_54 f = .opposed ↔ Opposed check_98337048664b_54 f :=
  opposed_iff _ _
example : probes check_98337048664b_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第八十五条（节选）　有关单位未能在期限内作出配套的具体规定的，应当向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_98337048664b_85 : Clause := .duty "有关单位未能在期限内作出配套的具体规定的" "" "向省人民代表大会常务委员会说明情况"
theorem rule_98337048664b_85 (f : Key → Fact) :
    evaluate check_98337048664b_85 f = .opposed ↔ Opposed check_98337048664b_85 f :=
  opposed_iff _ _
example : probes check_98337048664b_85 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第十二条（节选）　主任会议认为对拟任免人员情况需作补充说明的，提请机关的负责人应当到会或者书面作出说明。
条件义务
-/
def check_8b1f4985a375_12 : Clause := .duty "主任会议认为对拟任免人员情况需作补充说明的" "提请机关的负责人" "到会或者书面作出说明"
theorem rule_8b1f4985a375_12 (f : Key → Fact) :
    evaluate check_8b1f4985a375_12 f = .opposed ↔ Opposed check_8b1f4985a375_12 f :=
  opposed_iff _ _
example : probes check_8b1f4985a375_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第十三条（节选）　因病或者其他特殊原因不能出席会议的，应当通过常务委员会办公厅向常务委员会主任或者主任委托的副主任书面请假。
条件义务
-/
def check_fce6857bffaa_13 : Clause := .duty "因病或者其他特殊原因不能出席会议的" "" "通过常务委员会办公厅向常务委员会主任或者主任委托的副主任书面请假"
theorem rule_fce6857bffaa_13 (f : Key → Fact) :
    evaluate check_fce6857bffaa_13 f = .opposed ↔ Opposed check_fce6857bffaa_13 f :=
  opposed_iff _ _
example : probes check_fce6857bffaa_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第五十六条（节选）　在专门委员会会议上答复的，有关专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_43e1d2b81e64_56 : Clause := .duty "在专门委员会会议上答复的" "有关专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_43e1d2b81e64_56 (f : Key → Fact) :
    evaluate check_43e1d2b81e64_56 f = .opposed ↔ Opposed check_43e1d2b81e64_56 f :=
  opposed_iff _ _
example : probes check_43e1d2b81e64_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第五十九条（节选）　提供材料者要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_43e1d2b81e64_59 : Clause := .duty "提供材料者要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_43e1d2b81e64_59 (f : Key → Fact) :
    evaluate check_43e1d2b81e64_59 f = .opposed ↔ Opposed check_43e1d2b81e64_59 f :=
  opposed_iff _ _
example : probes check_43e1d2b81e64_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第二十三条（节选）　国有独资企业、国有独资公司和国有资本控股公司应当按照国家有关规定开展清产核资工作，并将清产核资工作结果报送国有资产监督管理机构审核。
并列义务
-/
def check_67cfe99e8bb9_23 : Clause := .both "国有独资企业、国有独资公司和国有资本控股公司" "按照国家有关规定开展清产核资工作" "将清产核资工作结果报送国有资产监督管理机构审核"
theorem rule_67cfe99e8bb9_23 (f : Key → Fact) :
    evaluate check_67cfe99e8bb9_23 f = .opposed ↔ Opposed check_67cfe99e8bb9_23 f :=
  opposed_iff _ _
example : probes check_67cfe99e8bb9_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第十八条（节选）　未设立档案机构的，应当在会计机构内部指定专人保管。
条件义务
-/
def check_b2252afcbf85_18 : Clause := .duty "未设立档案机构的" "" "在会计机构内部指定专人保管"
theorem rule_b2252afcbf85_18 (f : Key → Fact) :
    evaluate check_b2252afcbf85_18 f = .opposed ↔ Opposed check_b2252afcbf85_18 f :=
  opposed_iff _ _
example : probes check_b2252afcbf85_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第三十五条（节选）　企业、个体工商户经营高危险性体育项目的，应当依法办理行政许可。
条件义务
-/
def check_8524f5f043c9_35 : Clause := .duty "企业、个体工商户经营高危险性体育项目的" "" "依法办理行政许可"
theorem rule_8524f5f043c9_35 (f : Key → Fact) :
    evaluate check_8524f5f043c9_35 f = .opposed ↔ Opposed check_8524f5f043c9_35 f :=
  opposed_iff _ _
example : probes check_8524f5f043c9_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第三十五条（节选）　辅警在工作中表现突出、取得显著成绩或者作出突出贡献的，应当参照《公安机关人民警察奖励条令》等规定给予相应奖励。
条件义务
-/
def check_5a79a9060513_35 : Clause := .duty "辅警在工作中表现突出、取得显著成绩或者作出突出贡献的" "" "参照《公安机关人民警察奖励条令》等规定给予相应奖励"
theorem rule_5a79a9060513_35 (f : Key → Fact) :
    evaluate check_5a79a9060513_35 f = .opposed ↔ Opposed check_5a79a9060513_35 f :=
  opposed_iff _ _
example : probes check_5a79a9060513_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第五条（节选）　在公路上设立收费站（卡）收取车辆通行费的，应当严格执行国务院《收费公路管理条例》的规定。
条件义务
-/
def check_fd7c93069473_5 : Clause := .duty "在公路上设立收费站（卡）收取车辆通行费的" "" "严格执行国务院《收费公路管理条例》的规定"
theorem rule_fd7c93069473_5 (f : Key → Fact) :
    evaluate check_fd7c93069473_5 f = .opposed ↔ Opposed check_fd7c93069473_5 f :=
  opposed_iff _ _
example : probes check_fd7c93069473_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第十六条（节选）　对经交工验收合格批准试运营的公路或竣工验收合格批准运营的公路发生工程质量事故的，省交通运输主管部门应当及时调查处理。
条件义务
-/
def check_fd7c93069473_16 : Clause := .duty "对经交工验收合格批准试运营的公路或竣工验收合格批准运营的公路发生工程质量事故的" "省交通运输主管部门" "及时调查处理"
theorem rule_fd7c93069473_16 (f : Key → Fact) :
    evaluate check_fd7c93069473_16 f = .opposed ↔ Opposed check_fd7c93069473_16 f :=
  opposed_iff _ _
example : probes check_fd7c93069473_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第四十五条（节选）　对公路造成损害的，当事人应当向公路管理机构缴纳赔（补）偿费。
条件义务
-/
def check_fd7c93069473_45 : Clause := .duty "对公路造成损害的" "当事人" "向公路管理机构缴纳赔（补）偿费"
theorem rule_fd7c93069473_45 (f : Key → Fact) :
    evaluate check_fd7c93069473_45 f = .opposed ↔ Opposed check_fd7c93069473_45 f :=
  opposed_iff _ _
example : probes check_fd7c93069473_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第十八条（节选）　市、县人民政府应当指定本地区犬只销售的场所，并向社会公布。
并列义务
-/
def check_484b83c44705_18 : Clause := .both "市、县人民政府" "指定本地区犬只销售的场所" "向社会公布"
theorem rule_484b83c44705_18 (f : Key → Fact) :
    evaluate check_484b83c44705_18 f = .opposed ↔ Opposed check_484b83c44705_18 f :=
  opposed_iff _ _
example : probes check_484b83c44705_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第十一条（节选）　兽医变更注册的执业地点、执业类别和执业范围等规定内容的，必须到原注册管理部门办理变更注册手续。
条件义务
-/
def check_dd716b4fb974_11 : Clause := .duty "兽医变更注册的执业地点、执业类别和执业范围等规定内容的" "" "到原注册管理部门办理变更注册手续"
theorem rule_dd716b4fb974_11 (f : Key → Fact) :
    evaluate check_dd716b4fb974_11 f = .opposed ↔ Opposed check_dd716b4fb974_11 f :=
  opposed_iff _ _
example : probes check_dd716b4fb974_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第十六条（节选）　变更动物诊疗许可证规定内容的，必须办理变更手续。
条件义务
-/
def check_dd716b4fb974_16 : Clause := .duty "变更动物诊疗许可证规定内容的" "" "办理变更手续"
theorem rule_dd716b4fb974_16 (f : Key → Fact) :
    evaluate check_dd716b4fb974_16 f = .opposed ↔ Opposed check_dd716b4fb974_16 f :=
  opposed_iff _ _
example : probes check_dd716b4fb974_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第二十六条（节选）　农业机械产品质量、维修质量、有偿作业质量不符合标准或者技术规范的，应当依法予以修理、更换、退货、返工重做或者赔偿损失。
条件义务
-/
def check_fe950581c609_26 : Clause := .duty "农业机械产品质量、维修质量、有偿作业质量不符合标准或者技术规范的" "" "依法予以修理、更换、退货、返工重做或者赔偿损失"
theorem rule_fe950581c609_26 (f : Key → Fact) :
    evaluate check_fe950581c609_26 f = .opposed ↔ Opposed check_fe950581c609_26 f :=
  opposed_iff _ _
example : probes check_fe950581c609_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第十条（节选）　非权属单位的成员承包的，必须经权属单位的成员（村民）大会或者代表会议决定。
条件义务
-/
def check_77494c24e603_10 : Clause := .duty "非权属单位的成员承包的" "" "经权属单位的成员（村民）大会或者代表会议决定"
theorem rule_77494c24e603_10 (f : Key → Fact) :
    evaluate check_77494c24e603_10 f = .opposed ↔ Opposed check_77494c24e603_10 f :=
  opposed_iff _ _
example : probes check_77494c24e603_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第十八条（节选）　委托他人订立承包合同的，必须提交授权委托书。
条件义务
-/
def check_77494c24e603_18 : Clause := .duty "委托他人订立承包合同的" "" "提交授权委托书"
theorem rule_77494c24e603_18 (f : Key → Fact) :
    evaluate check_77494c24e603_18 f = .opposed ↔ Opposed check_77494c24e603_18 f :=
  opposed_iff _ _
example : probes check_77494c24e603_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第三十条（节选）　当事人一方违反合同的，应当向对方支付违约金。
条件义务
-/
def check_77494c24e603_30 : Clause := .duty "当事人一方违反合同的" "" "向对方支付违约金"
theorem rule_77494c24e603_30 (f : Key → Fact) :
    evaluate check_77494c24e603_30 f = .opposed ↔ Opposed check_77494c24e603_30 f :=
  opposed_iff _ _
example : probes check_77494c24e603_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第三十四条（节选）　调解达成协议或者对仲裁决定没有异议的，当事人应当履行。
条件义务
-/
def check_77494c24e603_34 : Clause := .duty "调解达成协议或者对仲裁决定没有异议的" "当事人" "履行"
theorem rule_77494c24e603_34 (f : Key → Fact) :
    evaluate check_77494c24e603_34 f = .opposed ↔ Opposed check_77494c24e603_34 f :=
  opposed_iff _ _
example : probes check_77494c24e603_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第二十一条（节选）　农村集体经济组织对集体资产实行承包、租赁、参股、联营、股份合作、中外合资、中外合作经营和转让的，应当事先向取得集体资产评估资格的评估机构申请评估。
条件义务
-/
def check_5695f3c00412_21 : Clause := .duty "农村集体经济组织对集体资产实行承包、租赁、参股、联营、股份合作、中外合资、中外合作经营和转让的" "" "事先向取得集体资产评估资格的评估机构申请评估"
theorem rule_5695f3c00412_21 (f : Key → Fact) :
    evaluate check_5695f3c00412_21 f = .opposed ↔ Opposed check_5695f3c00412_21 f :=
  opposed_iff _ _
example : probes check_5695f3c00412_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第六条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_d2e74a1f21c2_6 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_d2e74a1f21c2_6 (f : Key → Fact) :
    evaluate check_d2e74a1f21c2_6 f = .opposed ↔ Opposed check_d2e74a1f21c2_6 f :=
  opposed_iff _ _
example : probes check_d2e74a1f21c2_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第二十四条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_d2e74a1f21c2_24 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_d2e74a1f21c2_24 (f : Key → Fact) :
    evaluate check_d2e74a1f21c2_24 f = .opposed ↔ Opposed check_d2e74a1f21c2_24 f :=
  opposed_iff _ _
example : probes check_d2e74a1f21c2_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第二十一条（节选）　家庭暴力受害人或者人民法院、人民检察院、公安机关等相关单位要求出具医学诊断证明等材料的，医疗机构应当提供。
条件义务
-/
def check_d7cc887e46a1_21 : Clause := .duty "家庭暴力受害人或者人民法院、人民检察院、公安机关等相关单位要求出具医学诊断证明等材料的" "医疗机构" "提供"
theorem rule_d7cc887e46a1_21 (f : Key → Fact) :
    evaluate check_d7cc887e46a1_21 f = .opposed ↔ Opposed check_d7cc887e46a1_21 f :=
  opposed_iff _ _
example : probes check_d7cc887e46a1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第三十一条（节选）　居民委员会、村民委员会等发现被申请人违反人身安全保护令行为的，应当及时向人民法院报告或者向公安机关报案。
条件义务
-/
def check_d7cc887e46a1_31 : Clause := .duty "居民委员会、村民委员会等发现被申请人违反人身安全保护令行为的" "" "及时向人民法院报告或者向公安机关报案"
theorem rule_d7cc887e46a1_31 (f : Key → Fact) :
    evaluate check_d7cc887e46a1_31 f = .opposed ↔ Opposed check_d7cc887e46a1_31 f :=
  opposed_iff _ _
example : probes check_d7cc887e46a1_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第十六条（节选）　涉嫌犯罪的，应当移送海关侦查走私犯罪公安机构、地方公安机关依据案件管辖分工和法定程序办理。
条件义务
-/
def check_cbac84cf4eac_16 : Clause := .duty "涉嫌犯罪的" "" "移送海关侦查走私犯罪公安机构、地方公安机关依据案件管辖分工和法定程序办理"
theorem rule_cbac84cf4eac_16 (f : Key → Fact) :
    evaluate check_cbac84cf4eac_16 f = .opposed ↔ Opposed check_cbac84cf4eac_16 f :=
  opposed_iff _ _
example : probes check_cbac84cf4eac_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第三十条（节选）　委托人认为需要重新鉴定的，应当委托原鉴定机构以外的其他鉴定机构进行。
条件义务
-/
def check_bd4bf52e716e_30 : Clause := .duty "委托人认为需要重新鉴定的" "" "委托原鉴定机构以外的其他鉴定机构进行"
theorem rule_bd4bf52e716e_30 (f : Key → Fact) :
    evaluate check_bd4bf52e716e_30 f = .opposed ↔ Opposed check_bd4bf52e716e_30 f :=
  opposed_iff _ _
example : probes check_bd4bf52e716e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第三十二条（节选）　多人参加鉴定且对鉴定有不同意见的，应当注明。
条件义务
-/
def check_bd4bf52e716e_32 : Clause := .duty "多人参加鉴定且对鉴定有不同意见的" "" "注明"
theorem rule_bd4bf52e716e_32 (f : Key → Fact) :
    evaluate check_bd4bf52e716e_32 f = .opposed ↔ Opposed check_bd4bf52e716e_32 f :=
  opposed_iff _ _
example : probes check_bd4bf52e716e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第三十六条（节选）　法律援助受援人交纳司法鉴定费有困难的，鉴定机构应当缓收、减收或者免收。
条件义务
-/
def check_bd4bf52e716e_36 : Clause := .duty "法律援助受援人交纳司法鉴定费有困难的" "鉴定机构" "缓收、减收或者免收"
theorem rule_bd4bf52e716e_36 (f : Key → Fact) :
    evaluate check_bd4bf52e716e_36 f = .opposed ↔ Opposed check_bd4bf52e716e_36 f :=
  opposed_iff _ _
example : probes check_bd4bf52e716e_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第十八条（节选）　专门委员会、常务委员会工作机构和法制工作机构审查中有较大意见分歧的，应当向常务委员会主任会议报告。
条件义务
-/
def check_21c4442da8a2_18 : Clause := .duty "专门委员会、常务委员会工作机构和法制工作机构审查中有较大意见分歧的" "" "向常务委员会主任会议报告"
theorem rule_21c4442da8a2_18 (f : Key → Fact) :
    evaluate check_21c4442da8a2_18 f = .opposed ↔ Opposed check_21c4442da8a2_18 f :=
  opposed_iff _ _
example : probes check_21c4442da8a2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第二十二条（节选）　监察委员会、人民法院、人民检察院未按照审查意见对有关规范性文件予以修改或者废止的，制定机关应当向本级人民代表大会常务委员会提出专项报告。
条件义务
-/
def check_21c4442da8a2_22 : Clause := .duty "监察委员会、人民法院、人民检察院未按照审查意见对有关规范性文件予以修改或者废止的" "制定机关" "向本级人民代表大会常务委员会提出专项报告"
theorem rule_21c4442da8a2_22 (f : Key → Fact) :
    evaluate check_21c4442da8a2_22 f = .opposed ↔ Opposed check_21c4442da8a2_22 f :=
  opposed_iff _ _
example : probes check_21c4442da8a2_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第五十条（节选）　属于危险废物的，应当按照危险废物管理。
条件义务
-/
def check_4ccffeecb6d9_50 : Clause := .duty "属于危险废物的" "" "按照危险废物管理"
theorem rule_4ccffeecb6d9_50 (f : Key → Fact) :
    evaluate check_4ccffeecb6d9_50 f = .opposed ↔ Opposed check_4ccffeecb6d9_50 f :=
  opposed_iff _ _
example : probes check_4ccffeecb6d9_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第六十一条（节选）　通过水泥窑等设施协同处置危险废物的，应当符合国家标准。
条件义务
-/
def check_4ccffeecb6d9_61 : Clause := .duty "通过水泥窑等设施协同处置危险废物的" "" "符合国家标准"
theorem rule_4ccffeecb6d9_61 (f : Key → Fact) :
    evaluate check_4ccffeecb6d9_61 f = .opposed ↔ Opposed check_4ccffeecb6d9_61 f :=
  opposed_iff _ _
example : probes check_4ccffeecb6d9_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第十四条（节选）　建设单位未取得取水许可审批文件的，凿井施工单位不得承建该建设单位的凿井工程。
条件禁止
-/
def check_696461d51eb4_14 : Clause := .ban "建设单位未取得取水许可审批文件的" "凿井施工单位" "承建该建设单位的凿井工程"
theorem rule_696461d51eb4_14 (f : Key → Fact) :
    evaluate check_696461d51eb4_14 f = .opposed ↔ Opposed check_696461d51eb4_14 f :=
  opposed_iff _ _
example : probes check_696461d51eb4_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第二十三条（节选）　从事勘探、采矿、采油、工程建设等活动可能造成地下水资源污染的，建设单位应当采取防护性措施。
条件义务
-/
def check_696461d51eb4_23 : Clause := .duty "从事勘探、采矿、采油、工程建设等活动可能造成地下水资源污染的" "建设单位" "采取防护性措施"
theorem rule_696461d51eb4_23 (f : Key → Fact) :
    evaluate check_696461d51eb4_23 f = .opposed ↔ Opposed check_696461d51eb4_23 f :=
  opposed_iff _ _
example : probes check_696461d51eb4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文节选
第四条（节选）　财政部门应当按照有关规定及时、足额拨付本级地方储备粮的贷款利息、管理费用等财政补贴，并会同粮食和储备行政管理部门对有关财务执行情况实施监督检查。
并列义务
-/
def check_65ef02f4cd23_4 : Clause := .both "财政部门" "按照有关规定及时、足额拨付本级地方储备粮的贷款利息、管理费用等财政补贴" "会同粮食和储备行政管理部门对有关财务执行情况实施监督检查"
theorem rule_65ef02f4cd23_4 (f : Key → Fact) :
    evaluate check_65ef02f4cd23_4 f = .opposed ↔ Opposed check_65ef02f4cd23_4 f :=
  opposed_iff _ _
example : probes check_65ef02f4cd23_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第二十二条（节选）　在地质遗迹自然保护区内从事科学研究、教学实习以及标本采集等活动的，应当遵守国家有关规定。
条件义务
-/
def check_cf5fb2bd5728_22 : Clause := .duty "在地质遗迹自然保护区内从事科学研究、教学实习以及标本采集等活动的" "" "遵守国家有关规定"
theorem rule_cf5fb2bd5728_22 (f : Key → Fact) :
    evaluate check_cf5fb2bd5728_22 f = .opposed ↔ Opposed check_cf5fb2bd5728_22 f :=
  opposed_iff _ _
example : probes check_cf5fb2bd5728_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第二十三条（节选）　已办理暂停供热的用户需要恢复供热的，应当在供热期开始前或者按照供用热合同的约定及时交纳热费。
条件义务
-/
def check_0020b69fd860_23 : Clause := .duty "已办理暂停供热的用户需要恢复供热的" "" "在供热期开始前或者按照供用热合同的约定及时交纳热费"
theorem rule_0020b69fd860_23 (f : Key → Fact) :
    evaluate check_0020b69fd860_23 f = .opposed ↔ Opposed check_0020b69fd860_23 f :=
  opposed_iff _ _
example : probes check_0020b69fd860_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第二十五条（节选）　供热单位对未达标温度没有异议的，应当及时采取改进措施。
条件义务
-/
def check_0020b69fd860_25 : Clause := .duty "供热单位对未达标温度没有异议的" "" "及时采取改进措施"
theorem rule_0020b69fd860_25 (f : Key → Fact) :
    evaluate check_0020b69fd860_25 f = .opposed ↔ Opposed check_0020b69fd860_25 f :=
  opposed_iff _ _
example : probes check_0020b69fd860_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第三十三条（节选）　市、县人民政府应当建立健全城市管道燃气上下游价格联动机制，并逐步建立居民生活用气阶梯价格制度。
并列义务
-/
def check_94644be9d427_33 : Clause := .both "市、县人民政府" "建立健全城市管道燃气上下游价格联动机制" "逐步建立居民生活用气阶梯价格制度"
theorem rule_94644be9d427_33 (f : Key → Fact) :
    evaluate check_94644be9d427_33 f = .opposed ↔ Opposed check_94644be9d427_33 f :=
  opposed_iff _ _
example : probes check_94644be9d427_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第三十八条（节选）　市场监管部门应当加强对燃气燃烧器具、软管、燃气减压阀、燃气产品的质量监管，并公布不合格产品名单。
并列义务
-/
def check_94644be9d427_38 : Clause := .both "市场监管部门" "加强对燃气燃烧器具、软管、燃气减压阀、燃气产品的质量监管" "公布不合格产品名单"
theorem rule_94644be9d427_38 (f : Key → Fact) :
    evaluate check_94644be9d427_38 f = .opposed ↔ Opposed check_94644be9d427_38 f :=
  opposed_iff _ _
example : probes check_94644be9d427_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第四十六条（节选）　建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与燃气经营者共同制定燃气设施保护方案。
条件义务
-/
def check_94644be9d427_46 : Clause := .duty "建设工程施工范围内有地下燃气管线等重要燃气设施的" "建设单位" "会同施工单位与燃气经营者共同制定燃气设施保护方案"
theorem rule_94644be9d427_46 (f : Key → Fact) :
    evaluate check_94644be9d427_46 f = .opposed ↔ Opposed check_94644be9d427_46 f :=
  opposed_iff _ _
example : probes check_94644be9d427_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第五十条（节选）　对流动摊贩使用瓶装燃气的，燃气管理部门应当会同有关部门和单位加大监督检查力度。
条件义务
-/
def check_94644be9d427_50 : Clause := .duty "对流动摊贩使用瓶装燃气的" "燃气管理部门" "会同有关部门和单位加大监督检查力度"
theorem rule_94644be9d427_50 (f : Key → Fact) :
    evaluate check_94644be9d427_50 f = .opposed ↔ Opposed check_94644be9d427_50 f :=
  opposed_iff _ _
example : probes check_94644be9d427_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第五十四条（节选）　对燃气设施保护范围内建设的占压地下燃气管线的建筑物、构筑物或者其他设施的，市、县自然资源主管部门应当依照有关城乡规划的法律、行政法规的规定进行处罚。
条件义务
-/
def check_94644be9d427_54 : Clause := .duty "对燃气设施保护范围内建设的占压地下燃气管线的建筑物、构筑物或者其他设施的" "市、县自然资源主管部门" "依照有关城乡规划的法律、行政法规的规定进行处罚"
theorem rule_94644be9d427_54 (f : Key → Fact) :
    evaluate check_94644be9d427_54 f = .opposed ↔ Opposed check_94644be9d427_54 f :=
  opposed_iff _ _
example : probes check_94644be9d427_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第九条（节选）　各级人民政府应当定期组织检查、督促绿地系统规划的落实，并接受公众监督。
并列义务
-/
def check_6dc80aa549da_9 : Clause := .both "各级人民政府" "定期组织检查、督促绿地系统规划的落实" "接受公众监督"
theorem rule_6dc80aa549da_9 (f : Key → Fact) :
    evaluate check_6dc80aa549da_9 f = .opposed ↔ Opposed check_6dc80aa549da_9 f :=
  opposed_iff _ _
example : probes check_6dc80aa549da_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第十二条（节选）　因调整绿线减少规划绿地的，应当落实新的规划绿地。
条件义务
-/
def check_6dc80aa549da_12 : Clause := .duty "因调整绿线减少规划绿地的" "" "落实新的规划绿地"
theorem rule_6dc80aa549da_12 (f : Key → Fact) :
    evaluate check_6dc80aa549da_12 f = .opposed ↔ Opposed check_6dc80aa549da_12 f :=
  opposed_iff _ _
example : probes check_6dc80aa549da_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第三十一条（节选）　因树木生长影响管线、交通设施等公共设施安全的，城镇绿化管理部门应当按照兼顾公共设施安全使用和树木正常生长的原则组织修剪。
条件义务
-/
def check_6dc80aa549da_31 : Clause := .duty "因树木生长影响管线、交通设施等公共设施安全的" "城镇绿化管理部门" "按照兼顾公共设施安全使用和树木正常生长的原则组织修剪"
theorem rule_6dc80aa549da_31 (f : Key → Fact) :
    evaluate check_6dc80aa549da_31 f = .opposed ↔ Opposed check_6dc80aa549da_31 f :=
  opposed_iff _ _
example : probes check_6dc80aa549da_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第三十二条（节选）　法律、行政法规对数据收集的目的和范围有规定的，应当在规定的目的和范围内收集。
条件义务
-/
def check_7cf02a14d973_32 : Clause := .duty "法律、行政法规对数据收集的目的和范围有规定的" "" "在规定的目的和范围内收集"
theorem rule_7cf02a14d973_32 (f : Key → Fact) :
    evaluate check_7cf02a14d973_32 f = .opposed ↔ Opposed check_7cf02a14d973_32 f :=
  opposed_iff _ _
example : probes check_7cf02a14d973_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第十三条（节选）　建设项目的环境影响评价报告书或者报告表未经法律规定的审批部门审查或者审查后未予批准的，建设单位不得开工建设。
条件禁止
-/
def check_c35d5f74b45e_13 : Clause := .ban "建设项目的环境影响评价报告书或者报告表未经法律规定的审批部门审查或者审查后未予批准的" "建设单位" "开工建设"
theorem rule_c35d5f74b45e_13 (f : Key → Fact) :
    evaluate check_c35d5f74b45e_13 f = .opposed ↔ Opposed check_c35d5f74b45e_13 f :=
  opposed_iff _ _
example : probes check_c35d5f74b45e_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第五十三条（节选）　可能发生重污染天气的，应当及时向本级人民政府报告。
条件义务
-/
def check_c35d5f74b45e_53 : Clause := .duty "可能发生重污染天气的" "" "及时向本级人民政府报告"
theorem rule_c35d5f74b45e_53 (f : Key → Fact) :
    evaluate check_c35d5f74b45e_53 f = .opposed ↔ Opposed check_c35d5f74b45e_53 f :=
  opposed_iff _ _
example : probes check_c35d5f74b45e_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第五十五条（节选）　有关企业事业单位应当根据重污染天气应急预案的要求编制重污染天气应急响应操作方案，并按照规定执行相应的应急措施。
并列义务
-/
def check_c35d5f74b45e_55 : Clause := .both "有关企业事业单位" "根据重污染天气应急预案的要求编制重污染天气应急响应操作方案" "按照规定执行相应的应急措施"
theorem rule_c35d5f74b45e_55 (f : Key → Fact) :
    evaluate check_c35d5f74b45e_55 f = .opposed ↔ Opposed check_c35d5f74b45e_55 f :=
  opposed_iff _ _
example : probes check_c35d5f74b45e_55 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第五十六条（节选）　所在地生态环境主管部门应当及时对突发环境事件产生的大气污染物进行监测，并向社会公布监测信息。
并列义务
-/
def check_c35d5f74b45e_56 : Clause := .both "所在地生态环境主管部门" "及时对突发环境事件产生的大气污染物进行监测" "向社会公布监测信息"
theorem rule_c35d5f74b45e_56 (f : Key → Fact) :
    evaluate check_c35d5f74b45e_56 f = .opposed ↔ Opposed check_c35d5f74b45e_56 f :=
  opposed_iff _ _
example : probes check_c35d5f74b45e_56 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第十五条（节选）　对见义勇为负伤人员不够评定伤残等级而又生活困难或者已享受见义勇为伤亡人员抚恤补助待遇仍有特殊生活困难的，当地县级人民政府应当采取措施给予帮扶。
条件义务
-/
def check_d780a4c143d3_15 : Clause := .duty "对见义勇为负伤人员不够评定伤残等级而又生活困难或者已享受见义勇为伤亡人员抚恤补助待遇仍有特殊生活困难的" "当地县级人民政府" "采取措施给予帮扶"
theorem rule_d780a4c143d3_15 (f : Key → Fact) :
    evaluate check_d780a4c143d3_15 f = .opposed ↔ Opposed check_d780a4c143d3_15 f :=
  opposed_iff _ _
example : probes check_d780a4c143d3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第二十六条（节选）　见义勇为人员及其近亲属人身、财产安全需要保护的，公安机关应当依法采取措施予以保护。
条件义务
-/
def check_d780a4c143d3_26 : Clause := .duty "见义勇为人员及其近亲属人身、财产安全需要保护的" "公安机关" "依法采取措施予以保护"
theorem rule_d780a4c143d3_26 (f : Key → Fact) :
    evaluate check_d780a4c143d3_26 f = .opposed ↔ Opposed check_d780a4c143d3_26 f :=
  opposed_iff _ _
example : probes check_d780a4c143d3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第二十七条（节选）　见义勇为人员因见义勇为遭受人身伤害或者财产损失请求法律援助的，法律援助机构应当提供法律援助。
条件义务
-/
def check_d780a4c143d3_27 : Clause := .duty "见义勇为人员因见义勇为遭受人身伤害或者财产损失请求法律援助的" "法律援助机构" "提供法律援助"
theorem rule_d780a4c143d3_27 (f : Key → Fact) :
    evaluate check_d780a4c143d3_27 f = .opposed ↔ Opposed check_d780a4c143d3_27 f :=
  opposed_iff _ _
example : probes check_d780a4c143d3_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第十四条（节选）　幼儿园变更登记、许可事项或者终止的，应当向原审批部门办理变更或者终止手续。
条件义务
-/
def check_c9f258317277_14 : Clause := .duty "幼儿园变更登记、许可事项或者终止的" "" "向原审批部门办理变更或者终止手续"
theorem rule_c9f258317277_14 (f : Key → Fact) :
    evaluate check_c9f258317277_14 f = .opposed ↔ Opposed check_c9f258317277_14 f :=
  opposed_iff _ _
example : probes check_c9f258317277_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第二十一条（节选）　省、市、县人民政府应当依法对幼儿园布局规划落实、普惠性幼儿园建设、幼儿园教师工资待遇、学前教育经费保障、幼儿园保育教育工作等情况进行督导，并将结果向社会公布。
并列义务
-/
def check_c9f258317277_21 : Clause := .both "省、市、县人民政府" "依法对幼儿园布局规划落实、普惠性幼儿园建设、幼儿园教师工资待遇、学前教育经费保障、幼儿园保育教育工作等情况进行督导" "将结果向社会公布"
theorem rule_c9f258317277_21 (f : Key → Fact) :
    evaluate check_c9f258317277_21 f = .opposed ↔ Opposed check_c9f258317277_21 f :=
  opposed_iff _ _
example : probes check_c9f258317277_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第五十九条（节选）　事故发生单位应当将对本单位负有事故责任的人员的处理结果以及落实防范措施情况向全体职工公开，并向所在地负有安全生产监督管理职责的部门报告。
并列义务
-/
def check_bc112a34703f_59 : Clause := .both "事故发生单位" "将对本单位负有事故责任的人员的处理结果以及落实防范措施情况向全体职工公开" "向所在地负有安全生产监督管理职责的部门报告"
theorem rule_bc112a34703f_59 (f : Key → Fact) :
    evaluate check_bc112a34703f_59 f = .opposed ↔ Opposed check_bc112a34703f_59 f :=
  opposed_iff _ _
example : probes check_bc112a34703f_59 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第十六条（节选）　宗教活动场所的名称、地址、负责人等登记内容发生变化的，应当到原登记管理机关办理相应的变更登记手续。
条件义务
-/
def check_882c7199b59d_16 : Clause := .duty "宗教活动场所的名称、地址、负责人等登记内容发生变化的" "" "到原登记管理机关办理相应的变更登记手续"
theorem rule_882c7199b59d_16 (f : Key → Fact) :
    evaluate check_882c7199b59d_16 f = .opposed ↔ Opposed check_882c7199b59d_16 f :=
  opposed_iff _ _
example : probes check_882c7199b59d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第十九条（节选）　宗教团体、寺观教堂拟在寺观教堂内修建大型露天宗教造像的，应当按照国家有关规定办理。
条件义务
-/
def check_882c7199b59d_19 : Clause := .duty "宗教团体、寺观教堂拟在寺观教堂内修建大型露天宗教造像的" "" "按照国家有关规定办理"
theorem rule_882c7199b59d_19 (f : Key → Fact) :
    evaluate check_882c7199b59d_19 f = .opposed ↔ Opposed check_882c7199b59d_19 f :=
  opposed_iff _ _
example : probes check_882c7199b59d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第三十五条（节选）　宗教团体、宗教院校、宗教活动场所注销或者终止的，应当依法进行财产清算。
条件义务
-/
def check_882c7199b59d_35 : Clause := .duty "宗教团体、宗教院校、宗教活动场所注销或者终止的" "" "依法进行财产清算"
theorem rule_882c7199b59d_35 (f : Key → Fact) :
    evaluate check_882c7199b59d_35 f = .opposed ↔ Opposed check_882c7199b59d_35 f :=
  opposed_iff _ _
example : probes check_882c7199b59d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第四条（节选）　民用地下工程建设与公用人民防空工程建设相结合的，县以上人民政府应当予以支持和补偿。
条件义务
-/
def check_20e410d2e192_4 : Clause := .duty "民用地下工程建设与公用人民防空工程建设相结合的" "县以上人民政府" "予以支持和补偿"
theorem rule_20e410d2e192_4 (f : Key → Fact) :
    evaluate check_20e410d2e192_4 f = .opposed ↔ Opposed check_20e410d2e192_4 f :=
  opposed_iff _ _
example : probes check_20e410d2e192_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第五条（节选）　国家机关、企业事业单位应当组织开展多种形式的体育健身活动，并为举办群众性体育竞赛创造条件。
并列义务
-/
def check_2b8f86fdb8d7_5 : Clause := .both "国家机关、企业事业单位" "组织开展多种形式的体育健身活动" "为举办群众性体育竞赛创造条件"
theorem rule_2b8f86fdb8d7_5 (f : Key → Fact) :
    evaluate check_2b8f86fdb8d7_5 f = .opposed ↔ Opposed check_2b8f86fdb8d7_5 f :=
  opposed_iff _ _
example : probes check_2b8f86fdb8d7_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第十一条（节选）　在专门委员会会议上答复的，有关专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_fb49ccef8641_11 : Clause := .duty "在专门委员会会议上答复的" "有关专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_fb49ccef8641_11 (f : Key → Fact) :
    evaluate check_fb49ccef8641_11 f = .opposed ↔ Opposed check_fb49ccef8641_11 f :=
  opposed_iff _ _
example : probes check_fb49ccef8641_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第十五条（节选）　因健康等特殊原因不能参加活动的，应当书面向组织活动的机关请假。
条件义务
-/
def check_fb49ccef8641_15 : Clause := .duty "因健康等特殊原因不能参加活动的" "" "书面向组织活动的机关请假"
theorem rule_fb49ccef8641_15 (f : Key → Fact) :
    evaluate check_fb49ccef8641_15 f = .opposed ↔ Opposed check_fb49ccef8641_15 f :=
  opposed_iff _ _
example : probes check_fb49ccef8641_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第三十二条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_fb49ccef8641_32 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_fb49ccef8641_32 (f : Key → Fact) :
    evaluate check_fb49ccef8641_32 f = .opposed ↔ Opposed check_fb49ccef8641_32 f :=
  opposed_iff _ _
example : probes check_fb49ccef8641_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第二十条（节选）　所占耕地不符合乡（镇）土地利用总体规划和土地利用年度计划的，有关部门不得办理农用地转用审批手续。
条件禁止
-/
def check_06a8b8388e5b_20 : Clause := .ban "所占耕地不符合乡（镇）土地利用总体规划和土地利用年度计划的" "有关部门" "办理农用地转用审批手续"
theorem rule_06a8b8388e5b_20 (f : Key → Fact) :
    evaluate check_06a8b8388e5b_20 f = .opposed ↔ Opposed check_06a8b8388e5b_20 f :=
  opposed_iff _ _
example : probes check_06a8b8388e5b_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第二十八条（节选）　市场监督管理部门应当与农业农村部门及时沟通登记情况，并将登记基本信息定期向社会公布。
并列义务
-/
def check_7ce4974ab7a9_28 : Clause := .both "市场监督管理部门" "与农业农村部门及时沟通登记情况" "将登记基本信息定期向社会公布"
theorem rule_7ce4974ab7a9_28 (f : Key → Fact) :
    evaluate check_7ce4974ab7a9_28 f = .opposed ↔ Opposed check_7ce4974ab7a9_28 f :=
  opposed_iff _ _
example : probes check_7ce4974ab7a9_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第十条（节选）　本级人民政府、监察委员会、人民法院或者人民检察院要求向常务委员会报告专项工作的，应当于每年十二月底前向常务委员会提出。
条件义务
-/
def check_2f9819b82902_10 : Clause := .duty "本级人民政府、监察委员会、人民法院或者人民检察院要求向常务委员会报告专项工作的" "" "于每年十二月底前向常务委员会提出"
theorem rule_2f9819b82902_10 (f : Key → Fact) :
    evaluate check_2f9819b82902_10 f = .opposed ↔ Opposed check_2f9819b82902_10 f :=
  opposed_iff _ _
example : probes check_2f9819b82902_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第十六条（节选）　主任会议决定将报告交有关专门委员会审议的，有关专门委员会应当提出审议意见并印发常务委员会会议。
条件义务
-/
def check_2f9819b82902_16 : Clause := .duty "主任会议决定将报告交有关专门委员会审议的" "有关专门委员会" "提出审议意见并印发常务委员会会议"
theorem rule_2f9819b82902_16 (f : Key → Fact) :
    evaluate check_2f9819b82902_16 f = .opposed ↔ Opposed check_2f9819b82902_16 f :=
  opposed_iff _ _
example : probes check_2f9819b82902_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第二十五条（节选）　规划纲要经中期评估需要调整的，人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件义务
-/
def check_2f9819b82902_25 : Clause := .duty "规划纲要经中期评估需要调整的" "人民政府" "将调整方案提请本级人民代表大会常务委员会审查和批准"
theorem rule_2f9819b82902_25 (f : Key → Fact) :
    evaluate check_2f9819b82902_25 f = .opposed ↔ Opposed check_2f9819b82902_25 f :=
  opposed_iff _ _
example : probes check_2f9819b82902_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第六十二条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_2f9819b82902_62 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_2f9819b82902_62 (f : Key → Fact) :
    evaluate check_2f9819b82902_62 f = .opposed ↔ Opposed check_2f9819b82902_62 f :=
  opposed_iff _ _
example : probes check_2f9819b82902_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第十二条（节选）　按照国家有关规定需要将耕地转为林地、草地、园地等其他农用地的，应当优先使用难以长期稳定利用的耕地。
条件义务
-/
def check_95eea9813571_12 : Clause := .duty "按照国家有关规定需要将耕地转为林地、草地、园地等其他农用地的" "" "优先使用难以长期稳定利用的耕地"
theorem rule_95eea9813571_12 (f : Key → Fact) :
    evaluate check_95eea9813571_12 f = .opposed ↔ Opposed check_95eea9813571_12 f :=
  opposed_iff _ _
example : probes check_95eea9813571_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第十四条（节选）　市、县城乡规划主管部门、镇人民政府应当依法组织编制城市、镇控制性详细规划，并经法定程序审批备案。
并列义务
-/
def check_13dc0411ae5a_14 : Clause := .both "市、县城乡规划主管部门、镇人民政府" "依法组织编制城市、镇控制性详细规划" "经法定程序审批备案"
theorem rule_13dc0411ae5a_14 (f : Key → Fact) :
    evaluate check_13dc0411ae5a_14 f = .opposed ↔ Opposed check_13dc0411ae5a_14 f :=
  opposed_iff _ _
example : probes check_13dc0411ae5a_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第二十条（节选）　因修改给利害关系人合法权益造成损失的，应当依法给予补偿。
条件义务
-/
def check_13dc0411ae5a_20 : Clause := .duty "因修改给利害关系人合法权益造成损失的" "" "依法给予补偿"
theorem rule_13dc0411ae5a_20 (f : Key → Fact) :
    evaluate check_13dc0411ae5a_20 f = .opposed ↔ Opposed check_13dc0411ae5a_20 f :=
  opposed_iff _ _
example : probes check_13dc0411ae5a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第二十五条（节选）　因依法修改城乡规划给被许可人合法权益造成损失的，应当依法给予补偿。
条件义务
-/
def check_13dc0411ae5a_25 : Clause := .duty "因依法修改城乡规划给被许可人合法权益造成损失的" "" "依法给予补偿"
theorem rule_13dc0411ae5a_25 (f : Key → Fact) :
    evaluate check_13dc0411ae5a_25 f = .opposed ↔ Opposed check_13dc0411ae5a_25 f :=
  opposed_iff _ _
example : probes check_13dc0411ae5a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第四十七条（节选）　城乡规划主管部门违法核发规划许可证的，上级人民政府城乡规划主管部门应当责令其撤销或者直接撤销该行政许可。
条件义务
-/
def check_13dc0411ae5a_47 : Clause := .duty "城乡规划主管部门违法核发规划许可证的" "上级人民政府城乡规划主管部门" "责令其撤销或者直接撤销该行政许可"
theorem rule_13dc0411ae5a_47 (f : Key → Fact) :
    evaluate check_13dc0411ae5a_47 f = .opposed ↔ Opposed check_13dc0411ae5a_47 f :=
  opposed_iff _ _
example : probes check_13dc0411ae5a_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第十七条（节选）　依法征收、征用、拆迁归侨、侨眷私有房屋的，建设单位应当按照国家有关规定给予合理补偿和妥善安置。
条件义务
-/
def check_81124c499603_17 : Clause := .duty "依法征收、征用、拆迁归侨、侨眷私有房屋的" "建设单位" "按照国家有关规定给予合理补偿和妥善安置"
theorem rule_81124c499603_17 (f : Key → Fact) :
    evaluate check_81124c499603_17 f = .opposed ↔ Opposed check_81124c499603_17 f :=
  opposed_iff _ _
example : probes check_81124c499603_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第二十二条（节选）　归侨、侨眷按照国家有关规定出境探亲、定居的，任何组织或者个人不得损害其合法权益。
条件禁止
-/
def check_81124c499603_22 : Clause := .ban "归侨、侨眷按照国家有关规定出境探亲、定居的" "任何组织或者个人" "损害其合法权益"
theorem rule_81124c499603_22 (f : Key → Fact) :
    evaluate check_81124c499603_22 f = .opposed ↔ Opposed check_81124c499603_22 f :=
  opposed_iff _ _
example : probes check_81124c499603_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第十七条（节选）　因城市建设确需占用未成年人活动场所的，应当就近新建不低于原标准的活动场所。
条件义务
-/
def check_af323d6bc0c2_17 : Clause := .duty "因城市建设确需占用未成年人活动场所的" "" "就近新建不低于原标准的活动场所"
theorem rule_af323d6bc0c2_17 (f : Key → Fact) :
    evaluate check_af323d6bc0c2_17 f = .opposed ↔ Opposed check_af323d6bc0c2_17 f :=
  opposed_iff _ _
example : probes check_af323d6bc0c2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第十八条（节选）　村民委员会应当保证所公布事项的真实性，并接受村民的查询。
并列义务
-/
def check_c28e43681fd5_18 : Clause := .both "村民委员会" "保证所公布事项的真实性" "接受村民的查询"
theorem rule_c28e43681fd5_18 (f : Key → Fact) :
    evaluate check_c28e43681fd5_18 f = .opposed ↔ Opposed check_c28e43681fd5_18 f :=
  opposed_iff _ _
example : probes check_c28e43681fd5_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第二十条（节选）　经查证确有违法行为的，有关人员应当依法承担责任。
条件义务
-/
def check_c28e43681fd5_20 : Clause := .duty "经查证确有违法行为的" "有关人员" "依法承担责任"
theorem rule_c28e43681fd5_20 (f : Key → Fact) :
    evaluate check_c28e43681fd5_20 f = .opposed ↔ Opposed check_c28e43681fd5_20 f :=
  opposed_iff _ _
example : probes check_c28e43681fd5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第十六条（节选）　政府有关部门所属的职业培训机构应当为残疾人提供职业培训，并减免培训费用。
并列义务
-/
def check_2bc7a145b9b5_16 : Clause := .both "政府有关部门所属的职业培训机构" "为残疾人提供职业培训" "减免培训费用"
theorem rule_2bc7a145b9b5_16 (f : Key → Fact) :
    evaluate check_2bc7a145b9b5_16 f = .opposed ↔ Opposed check_2bc7a145b9b5_16 f :=
  opposed_iff _ _
example : probes check_2bc7a145b9b5_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第二十七条（节选）　残疾人享受最低生活保障待遇的，应当按照当地最低生活保障标准上浮适当的比例。
条件义务
-/
def check_2bc7a145b9b5_27 : Clause := .duty "残疾人享受最低生活保障待遇的" "" "按照当地最低生活保障标准上浮适当的比例"
theorem rule_2bc7a145b9b5_27 (f : Key → Fact) :
    evaluate check_2bc7a145b9b5_27 f = .opposed ↔ Opposed check_2bc7a145b9b5_27 f :=
  opposed_iff _ _
example : probes check_2bc7a145b9b5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第六条（节选）　省、市人民政府及其有关部门应当加大自治县贫困地区的扶贫资金投入，并动员和组织社会力量参与自治县的扶贫开发。
并列义务
-/
def check_4d8ffbd0de34_6 : Clause := .both "省、市人民政府及其有关部门" "加大自治县贫困地区的扶贫资金投入" "动员和组织社会力量参与自治县的扶贫开发"
theorem rule_4d8ffbd0de34_6 (f : Key → Fact) :
    evaluate check_4d8ffbd0de34_6 f = .opposed ↔ Opposed check_4d8ffbd0de34_6 f :=
  opposed_iff _ _
example : probes check_4d8ffbd0de34_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第八条（节选）　确因城市规划或者国家重点工程建设需要迁移的，必须经过审批。
条件义务
-/
def check_65e28550e7d9_8 : Clause := .duty "确因城市规划或者国家重点工程建设需要迁移的" "" "经过审批"
theorem rule_65e28550e7d9_8 (f : Key → Fact) :
    evaluate check_65e28550e7d9_8 f = .opposed ↔ Opposed check_65e28550e7d9_8 f :=
  opposed_iff _ _
example : probes check_65e28550e7d9_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第九条（节选）　未经检定、检定不合格或者超过检定有效期限的，不得使用。
条件禁止
-/
def check_65e28550e7d9_9 : Clause := .ban "未经检定、检定不合格或者超过检定有效期限的" "" "使用"
theorem rule_65e28550e7d9_9 (f : Key → Fact) :
    evaluate check_65e28550e7d9_9 f = .opposed ↔ Opposed check_65e28550e7d9_9 f :=
  opposed_iff _ _
example : probes check_65e28550e7d9_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第十一条（节选）　未经有关水行政主管部门审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_4f3523a4c652_11 : Clause := .ban "未经有关水行政主管部门审查同意的" "建设单位" "开工建设"
theorem rule_4f3523a4c652_11 (f : Key → Fact) :
    evaluate check_4f3523a4c652_11 f = .opposed ↔ Opposed check_4f3523a4c652_11 f :=
  opposed_iff _ _
example : probes check_4f3523a4c652_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第二十三条（节选）　需要取用城市规划区内地下水的，应当经住房城乡建设主管部门审核同意并签署意见后由水行政主管部门审批。
条件义务
-/
def check_4f3523a4c652_23 : Clause := .duty "需要取用城市规划区内地下水的" "" "经住房城乡建设主管部门审核同意并签署意见后由水行政主管部门审批"
theorem rule_4f3523a4c652_23 (f : Key → Fact) :
    evaluate check_4f3523a4c652_23 f = .opposed ↔ Opposed check_4f3523a4c652_23 f :=
  opposed_iff _ _
example : probes check_4f3523a4c652_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第十三条（节选）　施工单位必须按照批准的设计施工，并对工程质量负责。
并列义务
-/
def check_8b7aaf407bf8_13 : Clause := .both "施工单位" "按照批准的设计施工" "对工程质量负责"
theorem rule_8b7aaf407bf8_13 (f : Key → Fact) :
    evaluate check_8b7aaf407bf8_13 f = .opposed ↔ Opposed check_8b7aaf407bf8_13 f :=
  opposed_iff _ _
example : probes check_8b7aaf407bf8_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第十四条（节选）　建设项目安全设施未经验收或者验收不合格的，不得投入生产和使用。
条件禁止
-/
def check_8b7aaf407bf8_14 : Clause := .ban "建设项目安全设施未经验收或者验收不合格的" "" "投入生产和使用"
theorem rule_8b7aaf407bf8_14 (f : Key → Fact) :
    evaluate check_8b7aaf407bf8_14 f = .opposed ↔ Opposed check_8b7aaf407bf8_14 f :=
  opposed_iff _ _
example : probes check_8b7aaf407bf8_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第九条（节选）　在自然保护区、禁猎区开发、利用自然资源或者修建工程设施的，必须征得省以上野生动物主管部门同意。
条件义务
-/
def check_031e4642103b_9 : Clause := .duty "在自然保护区、禁猎区开发、利用自然资源或者修建工程设施的" "" "征得省以上野生动物主管部门同意"
theorem rule_031e4642103b_9 (f : Key → Fact) :
    evaluate check_031e4642103b_9 f = .opposed ↔ Opposed check_031e4642103b_9 f :=
  opposed_iff _ _
example : probes check_031e4642103b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第二十二条（节选）　出售、收购、利用国家二级保护和省重点保护野生动物或者其产品的，必须经省野生动物主管部门批准。
条件义务
-/
def check_031e4642103b_22 : Clause := .duty "出售、收购、利用国家二级保护和省重点保护野生动物或者其产品的" "" "经省野生动物主管部门批准"
theorem rule_031e4642103b_22 (f : Key → Fact) :
    evaluate check_031e4642103b_22 f = .opposed ↔ Opposed check_031e4642103b_22 f :=
  opposed_iff _ _
example : probes check_031e4642103b_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第三十九条（节选）　汽车租赁服务经营者发现承租人利用租赁车辆从事违法活动的，应当及时向有关部门举报。
条件义务
-/
def check_88b55be550a7_39 : Clause := .duty "汽车租赁服务经营者发现承租人利用租赁车辆从事违法活动的" "" "及时向有关部门举报"
theorem rule_88b55be550a7_39 (f : Key → Fact) :
    evaluate check_88b55be550a7_39 f = .opposed ↔ Opposed check_88b55be550a7_39 f :=
  opposed_iff _ _
example : probes check_88b55be550a7_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第四十五条（节选）　对事实不清、证据不足的，不得实施行政处罚。
条件禁止
-/
def check_88b55be550a7_45 : Clause := .ban "对事实不清、证据不足的" "" "实施行政处罚"
theorem rule_88b55be550a7_45 (f : Key → Fact) :
    evaluate check_88b55be550a7_45 f = .opposed ↔ Opposed check_88b55be550a7_45 f :=
  opposed_iff _ _
example : probes check_88b55be550a7_45 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第十四条（节选）　中介服务收费项目属于政府定价或者政府指导价管理的，应当取得价格主管部门的审批手续后方可收费。
条件义务
-/
def check_08781e342b86_14 : Clause := .duty "中介服务收费项目属于政府定价或者政府指导价管理的" "" "取得价格主管部门的审批手续后方可收费"
theorem rule_08781e342b86_14 (f : Key → Fact) :
    evaluate check_08781e342b86_14 f = .opposed ↔ Opposed check_08781e342b86_14 f :=
  opposed_iff _ _
example : probes check_08781e342b86_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第十条（节选）　经批准临时占用道路的，不得擅自改变临时占用道路的使用性质、扩大使用范围和出租、转让使用权。
条件禁止
-/
def check_af4bfef039e4_10 : Clause := .ban "经批准临时占用道路的" "" "擅自改变临时占用道路的使用性质、扩大使用范围和出租、转让使用权"
theorem rule_af4bfef039e4_10 (f : Key → Fact) :
    evaluate check_af4bfef039e4_10 f = .opposed ↔ Opposed check_af4bfef039e4_10 f :=
  opposed_iff _ _
example : probes check_af4bfef039e4_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第十七条（节选）　造成设施损坏的，应当按照规定缴纳赔偿费。
条件义务
-/
def check_af4bfef039e4_17 : Clause := .duty "造成设施损坏的" "" "按照规定缴纳赔偿费"
theorem rule_af4bfef039e4_17 (f : Key → Fact) :
    evaluate check_af4bfef039e4_17 f = .opposed ↔ Opposed check_af4bfef039e4_17 f :=
  opposed_iff _ _
example : probes check_af4bfef039e4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第十九条（节选）　造成市政公用设施损坏的，应当按照规定缴纳赔偿费。
条件义务
-/
def check_af4bfef039e4_19 : Clause := .duty "造成市政公用设施损坏的" "" "按照规定缴纳赔偿费"
theorem rule_af4bfef039e4_19 (f : Key → Fact) :
    evaluate check_af4bfef039e4_19 f = .opposed ↔ Opposed check_af4bfef039e4_19 f :=
  opposed_iff _ _
example : probes check_af4bfef039e4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第四条（节选）　工会、共产主义青年团、妇女联合会等有关人民团体和其他组织应当鼓励和支持志愿者、志愿服务组织开展志愿服务，并在各自的工作范围内做好志愿服务工作。
并列义务
-/
def check_64cbf5323ab4_4 : Clause := .both "工会、共产主义青年团、妇女联合会等有关人民团体和其他组织" "鼓励和支持志愿者、志愿服务组织开展志愿服务" "在各自的工作范围内做好志愿服务工作"
theorem rule_64cbf5323ab4_4 (f : Key → Fact) :
    evaluate check_64cbf5323ab4_4 f = .opposed ↔ Opposed check_64cbf5323ab4_4 f :=
  opposed_iff _ _
example : probes check_64cbf5323ab4_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省惩戒严重失信行为规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c
原文节选
第十条（节选）　严重失信行为市场主体对认定结果有异议的，应当按照有关规定处理。
条件义务
-/
def check_57b5101e62f8_10 : Clause := .duty "严重失信行为市场主体对认定结果有异议的" "" "按照有关规定处理"
theorem rule_57b5101e62f8_10 (f : Key → Fact) :
    evaluate check_57b5101e62f8_10 f = .opposed ↔ Opposed check_57b5101e62f8_10 f :=
  opposed_iff _ _
example : probes check_57b5101e62f8_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第十九条（节选）　利用民族文化、历史建筑等人文资源开展旅游经营的，应当保持其民族特色、传统格局和历史风貌。
条件义务
-/
def check_590508e1bd80_19 : Clause := .duty "利用民族文化、历史建筑等人文资源开展旅游经营的" "" "保持其民族特色、传统格局和历史风貌"
theorem rule_590508e1bd80_19 (f : Key → Fact) :
    evaluate check_590508e1bd80_19 f = .opposed ↔ Opposed check_590508e1bd80_19 f :=
  opposed_iff _ _
example : probes check_590508e1bd80_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第十八条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_0d77b392756f_18 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_0d77b392756f_18 (f : Key → Fact) :
    evaluate check_0d77b392756f_18 f = .opposed ↔ Opposed check_0d77b392756f_18 f :=
  opposed_iff _ _
example : probes check_0d77b392756f_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第二十条（节选）　村民选举委员会成员被确定为候选人的，应当辞去其在村民选举委员会中的职务。
条件义务
-/
def check_444f7ceef8f3_20 : Clause := .duty "村民选举委员会成员被确定为候选人的" "" "辞去其在村民选举委员会中的职务"
theorem rule_444f7ceef8f3_20 (f : Key → Fact) :
    evaluate check_444f7ceef8f3_20 f = .opposed ↔ Opposed check_444f7ceef8f3_20 f :=
  opposed_iff _ _
example : probes check_444f7ceef8f3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第十六条（节选）　需要进行科学研究的，应当遵守有关法律、法规的规定和安全管理规范。
条件义务
-/
def check_a57b32c2d1d4_16 : Clause := .duty "需要进行科学研究的" "" "遵守有关法律、法规的规定和安全管理规范"
theorem rule_a57b32c2d1d4_16 (f : Key → Fact) :
    evaluate check_a57b32c2d1d4_16 f = .opposed ↔ Opposed check_a57b32c2d1d4_16 f :=
  opposed_iff _ _
example : probes check_a57b32c2d1d4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第三十一条（节选）　林业主管部门应当做好技术指导和服务，并对除治情况进行监督检查。
并列义务
-/
def check_a57b32c2d1d4_31 : Clause := .both "林业主管部门" "做好技术指导和服务" "对除治情况进行监督检查"
theorem rule_a57b32c2d1d4_31 (f : Key → Fact) :
    evaluate check_a57b32c2d1d4_31 f = .opposed ↔ Opposed check_a57b32c2d1d4_31 f :=
  opposed_iff _ _
example : probes check_a57b32c2d1d4_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第二十四条（节选）　广告中含有林木种子质量专业技术内容的，应当由林木种子质量检验机构出具证明。
条件义务
-/
def check_ad0f5e45c51b_24 : Clause := .duty "广告中含有林木种子质量专业技术内容的" "" "由林木种子质量检验机构出具证明"
theorem rule_ad0f5e45c51b_24 (f : Key → Fact) :
    evaluate check_ad0f5e45c51b_24 f = .opposed ↔ Opposed check_ad0f5e45c51b_24 f :=
  opposed_iff _ _
example : probes check_ad0f5e45c51b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第二十七条（节选）　林木种子使用者因林木种子质量问题遭受损失的，出售林木种子的经营者应当按照《种子法》第四十一条的规定予以赔偿。
条件义务
-/
def check_ad0f5e45c51b_27 : Clause := .duty "林木种子使用者因林木种子质量问题遭受损失的" "出售林木种子的经营者" "按照《种子法》第四十一条的规定予以赔偿"
theorem rule_ad0f5e45c51b_27 (f : Key → Fact) :
    evaluate check_ad0f5e45c51b_27 f = .opposed ↔ Opposed check_ad0f5e45c51b_27 f :=
  opposed_iff _ _
example : probes check_ad0f5e45c51b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第十九条（节选）　机关、团体、企业事业单位和其他组织应当收集保管本单位的志书、年鉴、大事记等资料，并送同级国家档案馆保存。
并列义务
-/
def check_d721387f8041_19 : Clause := .both "机关、团体、企业事业单位和其他组织" "收集保管本单位的志书、年鉴、大事记等资料" "送同级国家档案馆保存"
theorem rule_d721387f8041_19 (f : Key → Fact) :
    evaluate check_d721387f8041_19 f = .opposed ↔ Opposed check_d721387f8041_19 f :=
  opposed_iff _ _
example : probes check_d721387f8041_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第十六条（节选）　医学上确实需要对胎儿进行性别鉴定的，必须由省卫生行政部门指定的医疗保健机构按照国务院卫生行政部门的规定进行。
条件义务
-/
def check_e4c371b8f299_16 : Clause := .duty "医学上确实需要对胎儿进行性别鉴定的" "" "由省卫生行政部门指定的医疗保健机构按照国务院卫生行政部门的规定进行"
theorem rule_e4c371b8f299_16 (f : Key → Fact) :
    evaluate check_e4c371b8f299_16 f = .opposed ↔ Opposed check_e4c371b8f299_16 f :=
  opposed_iff _ _
example : probes check_e4c371b8f299_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第六条（节选）　对民办学校的举办者以实物、土地使用权、知识产权以及其他财产出资的，应当依法进行评估。
条件义务
-/
def check_91b213a26f54_6 : Clause := .duty "对民办学校的举办者以实物、土地使用权、知识产权以及其他财产出资的" "" "依法进行评估"
theorem rule_91b213a26f54_6 (f : Key → Fact) :
    evaluate check_91b213a26f54_6 f = .opposed ↔ Opposed check_91b213a26f54_6 f :=
  opposed_iff _ _
example : probes check_91b213a26f54_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得交付使用或者进行后续工程施工。
条件禁止
-/
def check_9e757a629462_13 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用或者进行后续工程施工"
theorem rule_9e757a629462_13 (f : Key → Fact) :
    evaluate check_9e757a629462_13 f = .opposed ↔ Opposed check_9e757a629462_13 f :=
  opposed_iff _ _
example : probes check_9e757a629462_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第二十三条（节选）　县人民政府应当向社会公布水文监测环境保护范围，并在保护范围边界设立明显地面标志。
并列义务
-/
def check_5448d1d67fce_23 : Clause := .both "县人民政府" "向社会公布水文监测环境保护范围" "在保护范围边界设立明显地面标志"
theorem rule_5448d1d67fce_23 (f : Key → Fact) :
    evaluate check_5448d1d67fce_23 f = .opposed ↔ Opposed check_5448d1d67fce_23 f :=
  opposed_iff _ _
example : probes check_5448d1d67fce_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第十八条（节选）　污染防治设施实施第三方运营的，排污单位应当对污染防治设施的正常运行进行监督检查。
条件义务
-/
def check_759fe2726129_18 : Clause := .duty "污染防治设施实施第三方运营的" "排污单位" "对污染防治设施的正常运行进行监督检查"
theorem rule_759fe2726129_18 (f : Key → Fact) :
    evaluate check_759fe2726129_18 f = .opposed ↔ Opposed check_759fe2726129_18 f :=
  opposed_iff _ _
example : probes check_759fe2726129_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第二十二条（节选）　排污单位对工业废水进行预处理后向污水集中处理设施排放的，应当符合集中处理设施的接纳标准。
条件义务
-/
def check_759fe2726129_22 : Clause := .duty "排污单位对工业废水进行预处理后向污水集中处理设施排放的" "" "符合集中处理设施的接纳标准"
theorem rule_759fe2726129_22 (f : Key → Fact) :
    evaluate check_759fe2726129_22 f = .opposed ↔ Opposed check_759fe2726129_22 f :=
  opposed_iff _ _
example : probes check_759fe2726129_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第二十五条（节选）　污水处理单位将产生的污泥委托其他单位处置的，应当与被委托单位约定双方的污染防治责任。
条件义务
-/
def check_759fe2726129_25 : Clause := .duty "污水处理单位将产生的污泥委托其他单位处置的" "" "与被委托单位约定双方的污染防治责任"
theorem rule_759fe2726129_25 (f : Key → Fact) :
    evaluate check_759fe2726129_25 f = .opposed ↔ Opposed check_759fe2726129_25 f :=
  opposed_iff _ _
example : probes check_759fe2726129_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第三十一条（节选）　水产养殖排水直接排入水体的，应当符合受纳水体水功能区的水环境质量标准。
条件义务
-/
def check_759fe2726129_31 : Clause := .duty "水产养殖排水直接排入水体的" "" "符合受纳水体水功能区的水环境质量标准"
theorem rule_759fe2726129_31 (f : Key → Fact) :
    evaluate check_759fe2726129_31 f = .opposed ↔ Opposed check_759fe2726129_31 f :=
  opposed_iff _ _
example : probes check_759fe2726129_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第二十一条（节选）　确需变更的，应当报原审查的水行政主管部门审查。
条件义务
-/
def check_5f86fcfe0080_21 : Clause := .duty "确需变更的" "" "报原审查的水行政主管部门审查"
theorem rule_5f86fcfe0080_21 (f : Key → Fact) :
    evaluate check_5f86fcfe0080_21 f = .opposed ↔ Opposed check_5f86fcfe0080_21 f :=
  opposed_iff _ _
example : probes check_5f86fcfe0080_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第二十三条（节选）　确需利用堤顶或者戗台兼做公路的，应当经水行政主管部门批准。
条件义务
-/
def check_5f86fcfe0080_23 : Clause := .duty "确需利用堤顶或者戗台兼做公路的" "" "经水行政主管部门批准"
theorem rule_5f86fcfe0080_23 (f : Key → Fact) :
    evaluate check_5f86fcfe0080_23 f = .opposed ↔ Opposed check_5f86fcfe0080_23 f :=
  opposed_iff _ _
example : probes check_5f86fcfe0080_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第三十五条（节选）　水行政主管部门和有关部门应当向社会公开投诉、举报的受理渠道，并依法及时处理。
并列义务
-/
def check_5f86fcfe0080_35 : Clause := .both "水行政主管部门和有关部门" "向社会公开投诉、举报的受理渠道" "依法及时处理"
theorem rule_5f86fcfe0080_35 (f : Key → Fact) :
    evaluate check_5f86fcfe0080_35 f = .opposed ↔ Opposed check_5f86fcfe0080_35 f :=
  opposed_iff _ _
example : probes check_5f86fcfe0080_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第十二条（节选）　犯罪嫌疑人、被告人未另行委托辩护人的，公安机关、人民检察院、人民法院应当依法通知法律援助机构另行指派法律援助人员为其提供辩护。
条件义务
-/
def check_0d78b7c20544_12 : Clause := .duty "犯罪嫌疑人、被告人未另行委托辩护人的" "公安机关、人民检察院、人民法院" "依法通知法律援助机构另行指派法律援助人员为其提供辩护"
theorem rule_0d78b7c20544_12 (f : Key → Fact) :
    evaluate check_0d78b7c20544_12 f = .opposed ↔ Opposed check_0d78b7c20544_12 f :=
  opposed_iff _ _
example : probes check_0d78b7c20544_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第三十三条（节选）　法律援助机构在人民法院、监狱、看守所、拘留所等单位派驻法律援助值班律师的，相关单位应当予以协助。
条件义务
-/
def check_0d78b7c20544_33 : Clause := .duty "法律援助机构在人民法院、监狱、看守所、拘留所等单位派驻法律援助值班律师的" "相关单位" "予以协助"
theorem rule_0d78b7c20544_33 (f : Key → Fact) :
    evaluate check_0d78b7c20544_33 f = .opposed ↔ Opposed check_0d78b7c20544_33 f :=
  opposed_iff _ _
example : probes check_0d78b7c20544_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第十七条（节选）　因测绘使用无人机进行摄影的，应当遵守国家航空飞行管制的有关规定。
条件义务
-/
def check_fa85c2912a87_17 : Clause := .duty "因测绘使用无人机进行摄影的" "" "遵守国家航空飞行管制的有关规定"
theorem rule_fa85c2912a87_17 (f : Key → Fact) :
    evaluate check_fa85c2912a87_17 f = .opposed ↔ Opposed check_fa85c2912a87_17 f :=
  opposed_iff _ _
example : probes check_fa85c2912a87_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第二十七条（节选）　省自然资源主管部门应当及时编制测绘成果目录，并向社会公布。
并列义务
-/
def check_fa85c2912a87_27 : Clause := .both "省自然资源主管部门" "及时编制测绘成果目录" "向社会公布"
theorem rule_fa85c2912a87_27 (f : Key → Fact) :
    evaluate check_fa85c2912a87_27 f = .opposed ↔ Opposed check_fa85c2912a87_27 f :=
  opposed_iff _ _
example : probes check_fa85c2912a87_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第二十八条（节选）　确需复制、转让、转借测绘成果的，应当经该测绘成果提供部门或者权利人同意。
条件义务
-/
def check_fa85c2912a87_28 : Clause := .duty "确需复制、转让、转借测绘成果的" "" "经该测绘成果提供部门或者权利人同意"
theorem rule_fa85c2912a87_28 (f : Key → Fact) :
    evaluate check_fa85c2912a87_28 f = .opposed ↔ Opposed check_fa85c2912a87_28 f :=
  opposed_iff _ _
example : probes check_fa85c2912a87_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第十八条（节选）　因维修等特殊原因不能回船籍港停靠的，应当按照规定经渔业渔政主管部门确认。
条件义务
-/
def check_5b40b9fb44f8_18 : Clause := .duty "因维修等特殊原因不能回船籍港停靠的" "" "按照规定经渔业渔政主管部门确认"
theorem rule_5b40b9fb44f8_18 (f : Key → Fact) :
    evaluate check_5b40b9fb44f8_18 f = .opposed ↔ Opposed check_5b40b9fb44f8_18 f :=
  opposed_iff _ _
example : probes check_5b40b9fb44f8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第三十一条（节选）　因经营者的责任达不到服务效果的，应当按照消费者的要求免费重作或者退还已收取的费用。
条件义务
-/
def check_7a9adcfda7c8_31 : Clause := .duty "因经营者的责任达不到服务效果的" "" "按照消费者的要求免费重作或者退还已收取的费用"
theorem rule_7a9adcfda7c8_31 (f : Key → Fact) :
    evaluate check_7a9adcfda7c8_31 f = .opposed ↔ Opposed check_7a9adcfda7c8_31 f :=
  opposed_iff _ _
example : probes check_7a9adcfda7c8_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
