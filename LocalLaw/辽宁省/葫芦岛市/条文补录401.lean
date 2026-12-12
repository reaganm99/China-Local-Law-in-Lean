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

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第十一条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_5d22049e413e_11 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_5d22049e413e_11 (f : Key → Fact) :
    evaluate check_5d22049e413e_11 f = .opposed ↔ Opposed check_5d22049e413e_11 f :=
  opposed_iff _ _
example : probes check_5d22049e413e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第二十七条（节选）　不附法规草案的，应当说明需要规范的主要内容和法律依据。
条件义务
-/
def check_5d22049e413e_27 : Clause := .duty "不附法规草案的" "" "说明需要规范的主要内容和法律依据"
theorem rule_5d22049e413e_27 (f : Key → Fact) :
    evaluate check_5d22049e413e_27 f = .opposed ↔ Opposed check_5d22049e413e_27 f :=
  opposed_iff _ _
example : probes check_5d22049e413e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第三十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_5d22049e413e_38 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_5d22049e413e_38 (f : Key → Fact) :
    evaluate check_5d22049e413e_38 f = .opposed ↔ Opposed check_5d22049e413e_38 f :=
  opposed_iff _ _
example : probes check_5d22049e413e_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第八十三条（节选）　有关单位未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_5d22049e413e_83 : Clause := .duty "有关单位未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_5d22049e413e_83 (f : Key → Fact) :
    evaluate check_5d22049e413e_83 f = .opposed ↔ Opposed check_5d22049e413e_83 f :=
  opposed_iff _ _
example : probes check_5d22049e413e_83 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第十条（节选）　未按照规定安装的，不得进行工程竣工验收备案。
条件禁止
-/
def check_f36863c622a0_10 : Clause := .ban "未按照规定安装的" "" "进行工程竣工验收备案"
theorem rule_f36863c622a0_10 (f : Key → Fact) :
    evaluate check_f36863c622a0_10 f = .opposed ↔ Opposed check_f36863c622a0_10 f :=
  opposed_iff _ _
example : probes check_f36863c622a0_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第十二条（节选）　新建、扩建、改建建筑增加供热面积的，建设单位应当按照国家有关规定交纳城市基础设施配套费。
条件义务
-/
def check_f36863c622a0_12 : Clause := .duty "新建、扩建、改建建筑增加供热面积的" "建设单位" "按照国家有关规定交纳城市基础设施配套费"
theorem rule_f36863c622a0_12 (f : Key → Fact) :
    evaluate check_f36863c622a0_12 f = .opposed ↔ Opposed check_f36863c622a0_12 f :=
  opposed_iff _ _
example : probes check_f36863c622a0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第十八条（节选）　因工程建设确需改建、拆除、迁移供热设施的，施工单位应当与供热单位协商确定方案后方可实施。
条件义务
-/
def check_f36863c622a0_18 : Clause := .duty "因工程建设确需改建、拆除、迁移供热设施的" "施工单位" "与供热单位协商确定方案后方可实施"
theorem rule_f36863c622a0_18 (f : Key → Fact) :
    evaluate check_f36863c622a0_18 f = .opposed ↔ Opposed check_f36863c622a0_18 f :=
  opposed_iff _ _
example : probes check_f36863c622a0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第二十一条（节选）　用户发生变更的，应当与供热单位办理合同变更手续。
条件义务
-/
def check_f36863c622a0_21 : Clause := .duty "用户发生变更的" "" "与供热单位办理合同变更手续"
theorem rule_f36863c622a0_21 (f : Key → Fact) :
    evaluate check_f36863c622a0_21 f = .opposed ↔ Opposed check_f36863c622a0_21 f :=
  opposed_iff _ _
example : probes check_f36863c622a0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第十七条（节选）　利用城市市政公用设施、公共用地设置大型户外广告的，应当通过招标或者拍卖的方式确定经营权。
条件义务
-/
def check_91534527b6ac_17 : Clause := .duty "利用城市市政公用设施、公共用地设置大型户外广告的" "" "通过招标或者拍卖的方式确定经营权"
theorem rule_91534527b6ac_17 (f : Key → Fact) :
    evaluate check_91534527b6ac_17 f = .opposed ↔ Opposed check_91534527b6ac_17 f :=
  opposed_iff _ _
example : probes check_91534527b6ac_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第十八条（节选）　广告设施临时空置的，应当及时装饰或者以公益广告填充。
条件义务
-/
def check_91534527b6ac_18 : Clause := .duty "广告设施临时空置的" "" "及时装饰或者以公益广告填充"
theorem rule_91534527b6ac_18 (f : Key → Fact) :
    evaluate check_91534527b6ac_18 f = .opposed ↔ Opposed check_91534527b6ac_18 f :=
  opposed_iff _ _
example : probes check_91534527b6ac_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第二十条（节选）　施工单位应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。
并列义务
-/
def check_91534527b6ac_20 : Clause := .both "施工单位" "在施工工地设置硬质围挡" "采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施"
theorem rule_91534527b6ac_20 (f : Key → Fact) :
    evaluate check_91534527b6ac_20 f = .opposed ↔ Opposed check_91534527b6ac_20 f :=
  opposed_iff _ _
example : probes check_91534527b6ac_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第十七条（节选）　居住区业主大会或者业主大会授权的业主委员会向城市管理部门提出施划指导申请的，城市管理部门应当会同公安机关交通管理部门、消防救援机构给予施划指导。
条件义务
-/
def check_5ddcb8b48d9d_17 : Clause := .duty "居住区业主大会或者业主大会授权的业主委员会向城市管理部门提出施划指导申请的" "城市管理部门" "会同公安机关交通管理部门、消防救援机构给予施划指导"
theorem rule_5ddcb8b48d9d_17 (f : Key → Fact) :
    evaluate check_5ddcb8b48d9d_17 f = .opposed ↔ Opposed check_5ddcb8b48d9d_17 f :=
  opposed_iff _ _
example : probes check_5ddcb8b48d9d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第二十条（节选）　市、县（市）区人民政府应当定期组织相关部门开展停车资源普查，并将普查结果纳入城市停车管理信息平台。
并列义务
-/
def check_5ddcb8b48d9d_20 : Clause := .both "市、县（市）区人民政府" "定期组织相关部门开展停车资源普查" "将普查结果纳入城市停车管理信息平台"
theorem rule_5ddcb8b48d9d_20 (f : Key → Fact) :
    evaluate check_5ddcb8b48d9d_20 f = .opposed ↔ Opposed check_5ddcb8b48d9d_20 f :=
  opposed_iff _ _
example : probes check_5ddcb8b48d9d_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第十三条（节选）　已建成的生活垃圾收集设施不符合分类标准的，应当进行改造。
条件义务
-/
def check_9309fe406a6e_13 : Clause := .duty "已建成的生活垃圾收集设施不符合分类标准的" "" "进行改造"
theorem rule_9309fe406a6e_13 (f : Key → Fact) :
    evaluate check_9309fe406a6e_13 f = .opposed ↔ Opposed check_9309fe406a6e_13 f :=
  opposed_iff _ _
example : probes check_9309fe406a6e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第十九条（节选）　集中用餐的，不得提供一次性餐具。
条件禁止
-/
def check_9309fe406a6e_19 : Clause := .ban "集中用餐的" "" "提供一次性餐具"
theorem rule_9309fe406a6e_19 (f : Key → Fact) :
    evaluate check_9309fe406a6e_19 f = .opposed ↔ Opposed check_9309fe406a6e_19 f :=
  opposed_iff _ _
example : probes check_9309fe406a6e_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第二十九条（节选）　有害垃圾中属于危险废物的，应当遵守国家有关危险废物转移和危险废物运输管理的相关规定运输。
条件义务
-/
def check_9309fe406a6e_29 : Clause := .duty "有害垃圾中属于危险废物的" "" "遵守国家有关危险废物转移和危险废物运输管理的相关规定运输"
theorem rule_9309fe406a6e_29 (f : Key → Fact) :
    evaluate check_9309fe406a6e_29 f = .opposed ↔ Opposed check_9309fe406a6e_29 f :=
  opposed_iff _ _
example : probes check_9309fe406a6e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第十八条（节选）　号牌、行驶证丢失或者损毁的，电动自行车所有人应当在三十日内持车辆所有人身份证明向原登记机关申请补领或者换领。
条件义务
-/
def check_0e10219e9434_18 : Clause := .duty "号牌、行驶证丢失或者损毁的" "电动自行车所有人" "在三十日内持车辆所有人身份证明向原登记机关申请补领或者换领"
theorem rule_0e10219e9434_18 (f : Key → Fact) :
    evaluate check_0e10219e9434_18 f = .opposed ↔ Opposed check_0e10219e9434_18 f :=
  opposed_iff _ _
example : probes check_0e10219e9434_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第二十五条（节选）　因抢救伤员需变动现场的，应当标明位置。
条件义务
-/
def check_0e10219e9434_25 : Clause := .duty "因抢救伤员需变动现场的" "" "标明位置"
theorem rule_0e10219e9434_25 (f : Key → Fact) :
    evaluate check_0e10219e9434_25 f = .opposed ↔ Opposed check_0e10219e9434_25 f :=
  opposed_iff _ _
example : probes check_0e10219e9434_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第三十条（节选）　农村地区确需在庭院等位置充电的，应当确保安全。
条件义务
-/
def check_0e10219e9434_30 : Clause := .duty "农村地区确需在庭院等位置充电的" "" "确保安全"
theorem rule_0e10219e9434_30 (f : Key → Fact) :
    evaluate check_0e10219e9434_30 f = .opposed ↔ Opposed check_0e10219e9434_30 f :=
  opposed_iff _ _
example : probes check_0e10219e9434_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第六条（节选）　发现本区域内畜禽养殖污染行为的，应当予以制止并向生态环境、农业农村等主管部门或者乡镇人民政府、街道办事处报告。
条件义务
-/
def check_52fbd9d273eb_6 : Clause := .duty "发现本区域内畜禽养殖污染行为的" "" "予以制止并向生态环境、农业农村等主管部门或者乡镇人民政府、街道办事处报告"
theorem rule_52fbd9d273eb_6 (f : Key → Fact) :
    evaluate check_52fbd9d273eb_6 f = .opposed ↔ Opposed check_52fbd9d273eb_6 f :=
  opposed_iff _ _
example : probes check_52fbd9d273eb_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第十六条（节选）　畜禽养殖场自行建设污染防治配套设施的，应当保证其正常运行。
条件义务
-/
def check_52fbd9d273eb_16 : Clause := .duty "畜禽养殖场自行建设污染防治配套设施的" "" "保证其正常运行"
theorem rule_52fbd9d273eb_16 (f : Key → Fact) :
    evaluate check_52fbd9d273eb_16 f = .opposed ↔ Opposed check_52fbd9d273eb_16 f :=
  opposed_iff _ _
example : probes check_52fbd9d273eb_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
