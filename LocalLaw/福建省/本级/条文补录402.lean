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

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第三十六条（节选）　房屋安全鉴定机构应当如实记录现场调查、检测过程情况，并将影像资料留存备查。
并列义务
-/
def check_acc8978a5a84_36 : Clause := .both "房屋安全鉴定机构" "如实记录现场调查、检测过程情况" "将影像资料留存备查"
theorem rule_acc8978a5a84_36 (f : Key → Fact) :
    evaluate check_acc8978a5a84_36 f = .opposed ↔ Opposed check_acc8978a5a84_36 f :=
  opposed_iff _ _
example : probes check_acc8978a5a84_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第四十五条（节选）　对危险房屋实施维修加固的，应当委托有相应资质的单位进行设计和施工。
条件义务
-/
def check_acc8978a5a84_45 : Clause := .duty "对危险房屋实施维修加固的" "" "委托有相应资质的单位进行设计和施工"
theorem rule_acc8978a5a84_45 (f : Key → Fact) :
    evaluate check_acc8978a5a84_45 f = .opposed ↔ Opposed check_acc8978a5a84_45 f :=
  opposed_iff _ _
example : probes check_acc8978a5a84_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第四十六条（节选）　对危险房屋实施拆除的，应当依法委托具有相应资质等级的施工单位实施。
条件义务
-/
def check_acc8978a5a84_46 : Clause := .duty "对危险房屋实施拆除的" "" "依法委托具有相应资质等级的施工单位实施"
theorem rule_acc8978a5a84_46 (f : Key → Fact) :
    evaluate check_acc8978a5a84_46 f = .opposed ↔ Opposed check_acc8978a5a84_46 f :=
  opposed_iff _ _
example : probes check_acc8978a5a84_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第七条（节选）　乡（镇）、街道、村民委员会、居民委员会和企业、事业单位应当负责聘请能胜任扫除文盲教育的教师，并给予适当的报酬。
并列义务
-/
def check_7db38cd1d778_7 : Clause := .both "乡（镇）、街道、村民委员会、居民委员会和企业、事业单位" "负责聘请能胜任扫除文盲教育的教师" "给予适当的报酬"
theorem rule_7db38cd1d778_7 (f : Key → Fact) :
    evaluate check_7db38cd1d778_7 f = .opposed ↔ Opposed check_7db38cd1d778_7 f :=
  opposed_iff _ _
example : probes check_7db38cd1d778_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第十二条（节选）　招标人具备自行招标条件的，任何单位和个人不得强制招标人委托招标代理机构办理招标事宜。
条件禁止
-/
def check_e6718b0a6d5c_12 : Clause := .ban "招标人具备自行招标条件的" "任何单位和个人" "强制招标人委托招标代理机构办理招标事宜"
theorem rule_e6718b0a6d5c_12 (f : Key → Fact) :
    evaluate check_e6718b0a6d5c_12 f = .opposed ↔ Opposed check_e6718b0a6d5c_12 f :=
  opposed_iff _ _
example : probes check_e6718b0a6d5c_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第二十一条（节选）　招标项目按照国家有关规定需要履行项目审批、核准或者备案手续的，应当先履行项目审批、核准或者备案手续。
条件义务
-/
def check_e6718b0a6d5c_21 : Clause := .duty "招标项目按照国家有关规定需要履行项目审批、核准或者备案手续的" "" "先履行项目审批、核准或者备案手续"
theorem rule_e6718b0a6d5c_21 (f : Key → Fact) :
    evaluate check_e6718b0a6d5c_21 f = .opposed ↔ Opposed check_e6718b0a6d5c_21 f :=
  opposed_iff _ _
example : probes check_e6718b0a6d5c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第二十三条（节选）　招标人在指定报刊或者其他媒体发布招标公告的，应当同时将招标公告如实抄送指定信息网络。
条件义务
-/
def check_e6718b0a6d5c_23 : Clause := .duty "招标人在指定报刊或者其他媒体发布招标公告的" "" "同时将招标公告如实抄送指定信息网络"
theorem rule_e6718b0a6d5c_23 (f : Key → Fact) :
    evaluate check_e6718b0a6d5c_23 f = .opposed ↔ Opposed check_e6718b0a6d5c_23 f :=
  opposed_iff _ _
example : probes check_e6718b0a6d5c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第三十条（节选）　有关行政监督部门发现招标文件有违反法律、法规内容的，应当及时以书面形式责令招标人改正。
条件义务
-/
def check_e6718b0a6d5c_30 : Clause := .duty "有关行政监督部门发现招标文件有违反法律、法规内容的" "" "及时以书面形式责令招标人改正"
theorem rule_e6718b0a6d5c_30 (f : Key → Fact) :
    evaluate check_e6718b0a6d5c_30 f = .opposed ↔ Opposed check_e6718b0a6d5c_30 f :=
  opposed_iff _ _
example : probes check_e6718b0a6d5c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第四十六条（节选）　评标委员会决定否决所有投标的，应当在评标报告中说明具体理由。
条件义务
-/
def check_e6718b0a6d5c_46 : Clause := .duty "评标委员会决定否决所有投标的" "" "在评标报告中说明具体理由"
theorem rule_e6718b0a6d5c_46 (f : Key → Fact) :
    evaluate check_e6718b0a6d5c_46 f = .opposed ↔ Opposed check_e6718b0a6d5c_46 f :=
  opposed_iff _ _
example : probes check_e6718b0a6d5c_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第二十三条（节选）　教育督导机构应当主动将督学的姓名、联系方式等基本信息通过政府网站向社会公布，并公示在责任区内学校的显著位置。
并列义务
-/
def check_96bc2f7f8a28_23 : Clause := .both "教育督导机构" "主动将督学的姓名、联系方式等基本信息通过政府网站向社会公布" "公示在责任区内学校的显著位置"
theorem rule_96bc2f7f8a28_23 (f : Key → Fact) :
    evaluate check_96bc2f7f8a28_23 f = .opposed ↔ Opposed check_96bc2f7f8a28_23 f :=
  opposed_iff _ _
example : probes check_96bc2f7f8a28_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第三十六条（节选）　将中央苏区革命文物开放参观游览的，应当保持和展示革命文物的历史原貌。
条件义务
-/
def check_a0463a945a8f_36 : Clause := .duty "将中央苏区革命文物开放参观游览的" "" "保持和展示革命文物的历史原貌"
theorem rule_a0463a945a8f_36 (f : Key → Fact) :
    evaluate check_a0463a945a8f_36 f = .opposed ↔ Opposed check_a0463a945a8f_36 f :=
  opposed_iff _ _
example : probes check_a0463a945a8f_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第十三条（节选）　利用人文资源进行旅游开发的，应当保护其特有的历史风貌、文化特质和民族特色。
条件义务
-/
def check_50df47bf24e8_13 : Clause := .duty "利用人文资源进行旅游开发的" "" "保护其特有的历史风貌、文化特质和民族特色"
theorem rule_50df47bf24e8_13 (f : Key → Fact) :
    evaluate check_50df47bf24e8_13 f = .opposed ↔ Opposed check_50df47bf24e8_13 f :=
  opposed_iff _ _
example : probes check_50df47bf24e8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第十条（节选）　确需变更项目的，必须办理变更手续。
条件义务
-/
def check_e46d7b36361b_10 : Clause := .duty "确需变更项目的" "" "办理变更手续"
theorem rule_e46d7b36361b_10 (f : Key → Fact) :
    evaluate check_e46d7b36361b_10 f = .opposed ↔ Opposed check_e46d7b36361b_10 f :=
  opposed_iff _ _
example : probes check_e46d7b36361b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第十八条（节选）　使用无线电频率的，必须按照国家规定缴纳频率占用费。
条件义务
-/
def check_e46d7b36361b_18 : Clause := .duty "使用无线电频率的" "" "按照国家规定缴纳频率占用费"
theorem rule_e46d7b36361b_18 (f : Key → Fact) :
    evaluate check_e46d7b36361b_18 f = .opposed ↔ Opposed check_e46d7b36361b_18 f :=
  opposed_iff _ _
example : probes check_e46d7b36361b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第三十七条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
条件义务
-/
def check_db4030f7699c_37 : Clause := .duty "通过查询或者其他方式发现其工作人员具有上述行为的" "" "及时解聘"
theorem rule_db4030f7699c_37 (f : Key → Fact) :
    evaluate check_db4030f7699c_37 f = .opposed ↔ Opposed check_db4030f7699c_37 f :=
  opposed_iff _ _
example : probes check_db4030f7699c_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第六十一条（节选）　询问女性未成年被害人、证人的，应当由女性工作人员进行。
条件义务
-/
def check_db4030f7699c_61 : Clause := .duty "询问女性未成年被害人、证人的" "" "由女性工作人员进行"
theorem rule_db4030f7699c_61 (f : Key → Fact) :
    evaluate check_db4030f7699c_61 f = .opposed ↔ Opposed check_db4030f7699c_61 f :=
  opposed_iff _ _
example : probes check_db4030f7699c_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第十九条（节选）　单位建住宅、生产建筑、公共建筑和基础设施工程项目的，必须接受建设工程质量监督站的质量监督。
条件义务
-/
def check_75a7ddc08d4e_19 : Clause := .duty "单位建住宅、生产建筑、公共建筑和基础设施工程项目的" "" "接受建设工程质量监督站的质量监督"
theorem rule_75a7ddc08d4e_19 (f : Key → Fact) :
    evaluate check_75a7ddc08d4e_19 f = .opposed ↔ Opposed check_75a7ddc08d4e_19 f :=
  opposed_iff _ _
example : probes check_75a7ddc08d4e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第四十四条（节选）　对村集体直接负责的主管人员或者其他责任人员处以罚款的，不得在村集体财务中列支或者变相列支。
条件禁止
-/
def check_a4e5b9f52cc8_44 : Clause := .ban "对村集体直接负责的主管人员或者其他责任人员处以罚款的" "" "在村集体财务中列支或者变相列支"
theorem rule_a4e5b9f52cc8_44 (f : Key → Fact) :
    evaluate check_a4e5b9f52cc8_44 f = .opposed ↔ Opposed check_a4e5b9f52cc8_44 f :=
  opposed_iff _ _
example : probes check_a4e5b9f52cc8_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第十五条（节选）　林业生产经营者发现林业植物生长情况异常的，应当及时向所在地人民政府林业主管部门报告。
条件义务
-/
def check_cdf282c000bd_15 : Clause := .duty "林业生产经营者发现林业植物生长情况异常的" "" "及时向所在地人民政府林业主管部门报告"
theorem rule_cdf282c000bd_15 (f : Key → Fact) :
    evaluate check_cdf282c000bd_15 f = .opposed ↔ Opposed check_cdf282c000bd_15 f :=
  opposed_iff _ _
example : probes check_cdf282c000bd_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第二十三条（节选）　单位或者个人从境外引进林木种子、苗木和其他繁殖材料的，应当向省林业防治检疫机构申请办理检疫审批手续。
条件义务
-/
def check_cdf282c000bd_23 : Clause := .duty "单位或者个人从境外引进林木种子、苗木和其他繁殖材料的" "" "向省林业防治检疫机构申请办理检疫审批手续"
theorem rule_cdf282c000bd_23 (f : Key → Fact) :
    evaluate check_cdf282c000bd_23 f = .opposed ↔ Opposed check_cdf282c000bd_23 f :=
  opposed_iff _ _
example : probes check_cdf282c000bd_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第二十七条（节选）　单位或者个人办理运输、邮寄应施检疫的林业植物及其产品的，应当提供《植物检疫证书》。
条件义务
-/
def check_cdf282c000bd_27 : Clause := .duty "单位或者个人办理运输、邮寄应施检疫的林业植物及其产品的" "" "提供《植物检疫证书》"
theorem rule_cdf282c000bd_27 (f : Key → Fact) :
    evaluate check_cdf282c000bd_27 f = .opposed ↔ Opposed check_cdf282c000bd_27 f :=
  opposed_iff _ _
example : probes check_cdf282c000bd_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第三十一条（节选）　县级以上地方人民政府林业主管部门应当做好技术指导和服务，并对除治情况进行监督检查。
并列义务
-/
def check_cdf282c000bd_31 : Clause := .both "县级以上地方人民政府林业主管部门" "做好技术指导和服务" "对除治情况进行监督检查"
theorem rule_cdf282c000bd_31 (f : Key → Fact) :
    evaluate check_cdf282c000bd_31 f = .opposed ↔ Opposed check_cdf282c000bd_31 f :=
  opposed_iff _ _
example : probes check_cdf282c000bd_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第二十四条（节选）　有管辖权的地方人民政府林权争议调处部门发现有利害关系第三人的，应当通知其参加争议处理。
条件义务
-/
def check_4d05489d519a_24 : Clause := .duty "有管辖权的地方人民政府林权争议调处部门发现有利害关系第三人的" "" "通知其参加争议处理"
theorem rule_4d05489d519a_24 (f : Key → Fact) :
    evaluate check_4d05489d519a_24 f = .opposed ↔ Opposed check_4d05489d519a_24 f :=
  opposed_iff _ _
example : probes check_4d05489d519a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第三十二条（节选）　给权利人造成损失的，应当依法承担赔偿责任。
条件义务
-/
def check_4d05489d519a_32 : Clause := .duty "给权利人造成损失的" "" "依法承担赔偿责任"
theorem rule_4d05489d519a_32 (f : Key → Fact) :
    evaluate check_4d05489d519a_32 f = .opposed ↔ Opposed check_4d05489d519a_32 f :=
  opposed_iff _ _
example : probes check_4d05489d519a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第二十条（节选）　因林权流转申请林权变更登记的，当事人应当共同提出变更登记申请。
条件义务
-/
def check_b1c0ba6a5e92_20 : Clause := .duty "因林权流转申请林权变更登记的" "当事人" "共同提出变更登记申请"
theorem rule_b1c0ba6a5e92_20 (f : Key → Fact) :
    evaluate check_b1c0ba6a5e92_20 f = .opposed ↔ Opposed check_b1c0ba6a5e92_20 f :=
  opposed_iff _ _
example : probes check_b1c0ba6a5e92_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第二十一条（节选）　农村集体经济组织成员之间互换家庭承包林地使用权要求办理变更登记的，应当提交双方属于同一集体经济组织成员的证明。
条件义务
-/
def check_b1c0ba6a5e92_21 : Clause := .duty "农村集体经济组织成员之间互换家庭承包林地使用权要求办理变更登记的" "" "提交双方属于同一集体经济组织成员的证明"
theorem rule_b1c0ba6a5e92_21 (f : Key → Fact) :
    evaluate check_b1c0ba6a5e92_21 f = .opposed ↔ Opposed check_b1c0ba6a5e92_21 f :=
  opposed_iff _ _
example : probes check_b1c0ba6a5e92_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第二十四条（节选）　县级以上地方人民政府林业主管部门发现《中华人民共和国林权证》或者林权登记簿记载的事项错误的，应当进行调查核实。
条件义务
-/
def check_b1c0ba6a5e92_24 : Clause := .duty "县级以上地方人民政府林业主管部门发现《中华人民共和国林权证》或者林权登记簿记载的事项错误的" "" "进行调查核实"
theorem rule_b1c0ba6a5e92_24 (f : Key → Fact) :
    evaluate check_b1c0ba6a5e92_24 f = .opposed ↔ Opposed check_b1c0ba6a5e92_24 f :=
  opposed_iff _ _
example : probes check_b1c0ba6a5e92_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第二十六条（节选）　依法改变林地用途或者林木、林地灭失的，应当申请注销登记。
条件义务
-/
def check_b1c0ba6a5e92_26 : Clause := .duty "依法改变林地用途或者林木、林地灭失的" "" "申请注销登记"
theorem rule_b1c0ba6a5e92_26 (f : Key → Fact) :
    evaluate check_b1c0ba6a5e92_26 f = .opposed ↔ Opposed check_b1c0ba6a5e92_26 f :=
  opposed_iff _ _
example : probes check_b1c0ba6a5e92_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第二十七条（节选）　原林权权利人提出异议的，应当进行调查核实。
条件义务
-/
def check_b1c0ba6a5e92_27 : Clause := .duty "原林权权利人提出异议的" "" "进行调查核实"
theorem rule_b1c0ba6a5e92_27 (f : Key → Fact) :
    evaluate check_b1c0ba6a5e92_27 f = .opposed ↔ Opposed check_b1c0ba6a5e92_27 f :=
  opposed_iff _ _
example : probes check_b1c0ba6a5e92_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第二十九条（节选）　依法将林权进行抵押的，应当向原办理林权登记的县级以上地方人民政府林业主管部门申请办理抵押登记。
条件义务
-/
def check_b1c0ba6a5e92_29 : Clause := .duty "依法将林权进行抵押的" "" "向原办理林权登记的县级以上地方人民政府林业主管部门申请办理抵押登记"
theorem rule_b1c0ba6a5e92_29 (f : Key → Fact) :
    evaluate check_b1c0ba6a5e92_29 f = .opposed ↔ Opposed check_b1c0ba6a5e92_29 f :=
  opposed_iff _ _
example : probes check_b1c0ba6a5e92_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第二十条（节选）　经批准进入保护区从事各项活动的，必须遵守国家有关保护区管理规定和本办法。
条件义务
-/
def check_8c2a5e439b99_20 : Clause := .duty "经批准进入保护区从事各项活动的" "" "遵守国家有关保护区管理规定和本办法"
theorem rule_8c2a5e439b99_20 (f : Key → Fact) :
    evaluate check_8c2a5e439b99_20 f = .opposed ↔ Opposed check_8c2a5e439b99_20 f :=
  opposed_iff _ _
example : probes check_8c2a5e439b99_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第六十六条（节选）　对违法行为依法需要实施行政处罚或者采取其他措施的，应当与违法行为的事实、性质、情节以及社会危害程度相当。
条件义务
-/
def check_7598e0f34fdd_66 : Clause := .duty "对违法行为依法需要实施行政处罚或者采取其他措施的" "" "与违法行为的事实、性质、情节以及社会危害程度相当"
theorem rule_7598e0f34fdd_66 (f : Key → Fact) :
    evaluate check_7598e0f34fdd_66 f = .opposed ↔ Opposed check_7598e0f34fdd_66 f :=
  opposed_iff _ _
example : probes check_7598e0f34fdd_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第十四条（节选）　气候资源探测中涉及大气环境质量监测、评价、发布以及有关监测数据、信息处理的，应当同时遵守有关生态环境法律、法规规定。
条件义务
-/
def check_2f2ccac6d2cf_14 : Clause := .duty "气候资源探测中涉及大气环境质量监测、评价、发布以及有关监测数据、信息处理的" "" "同时遵守有关生态环境法律、法规规定"
theorem rule_2f2ccac6d2cf_14 (f : Key → Fact) :
    evaluate check_2f2ccac6d2cf_14 f = .opposed ↔ Opposed check_2f2ccac6d2cf_14 f :=
  opposed_iff _ _
example : probes check_2f2ccac6d2cf_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第十一条（节选）　确因国土空间规划或者国家重点工程建设需迁移气象台站的，应当在工程项目审批前依法报经有审批权的气象主管机构批准。
条件义务
-/
def check_3ff2f7382de5_11 : Clause := .duty "确因国土空间规划或者国家重点工程建设需迁移气象台站的" "" "在工程项目审批前依法报经有审批权的气象主管机构批准"
theorem rule_3ff2f7382de5_11 (f : Key → Fact) :
    evaluate check_3ff2f7382de5_11 f = .opposed ↔ Opposed check_3ff2f7382de5_11 f :=
  opposed_iff _ _
example : probes check_3ff2f7382de5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第十六条（节选）　广播、电视、报刊、通信、互联网等媒体通过传播气象信息获得收益的，应当提取一部分支持气象事业的发展。
条件义务
-/
def check_3ff2f7382de5_16 : Clause := .duty "广播、电视、报刊、通信、互联网等媒体通过传播气象信息获得收益的" "" "提取一部分支持气象事业的发展"
theorem rule_3ff2f7382de5_16 (f : Key → Fact) :
    evaluate check_3ff2f7382de5_16 f = .opposed ↔ Opposed check_3ff2f7382de5_16 f :=
  opposed_iff _ _
example : probes check_3ff2f7382de5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第十二条（节选）　确需变更的，应当按照规划编制程序报原批准机关批准。
条件义务
-/
def check_2b2492101078_12 : Clause := .duty "确需变更的" "" "按照规划编制程序报原批准机关批准"
theorem rule_2b2492101078_12 (f : Key → Fact) :
    evaluate check_2b2492101078_12 f = .opposed ↔ Opposed check_2b2492101078_12 f :=
  opposed_iff _ _
example : probes check_2b2492101078_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第十八条（节选）　对营造植物保护带的，县级以上地方人民政府应当给予扶持。
条件义务
-/
def check_2b2492101078_18 : Clause := .duty "对营造植物保护带的" "县级以上地方人民政府" "给予扶持"
theorem rule_2b2492101078_18 (f : Key → Fact) :
    evaluate check_2b2492101078_18 f = .opposed ↔ Opposed check_2b2492101078_18 f :=
  opposed_iff _ _
example : probes check_2b2492101078_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第二十九条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当进行治理。
条件义务
-/
def check_2b2492101078_29 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "进行治理"
theorem rule_2b2492101078_29 (f : Key → Fact) :
    evaluate check_2b2492101078_29 f = .opposed ↔ Opposed check_2b2492101078_29 f :=
  opposed_iff _ _
example : probes check_2b2492101078_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第三十七条（节选）　在监督检查中发现单位或者个人有违反水土保持法律法规行为的，应当责令立即停止违法行为。
条件义务
-/
def check_2b2492101078_37 : Clause := .duty "在监督检查中发现单位或者个人有违反水土保持法律法规行为的" "" "责令立即停止违法行为"
theorem rule_2b2492101078_37 (f : Key → Fact) :
    evaluate check_2b2492101078_37 f = .opposed ↔ Opposed check_2b2492101078_37 f :=
  opposed_iff _ _
example : probes check_2b2492101078_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第五十五条（节选）　饮用水水源受到污染的，县级以上地方人民政府应当按照规定及时向社会发布饮用水水源污染状况、应急措施和恢复供水等信息。
条件义务
-/
def check_b68f96ee18c7_55 : Clause := .duty "饮用水水源受到污染的" "县级以上地方人民政府" "按照规定及时向社会发布饮用水水源污染状况、应急措施和恢复供水等信息"
theorem rule_b68f96ee18c7_55 (f : Key → Fact) :
    evaluate check_b68f96ee18c7_55 f = .opposed ↔ Opposed check_b68f96ee18c7_55 f :=
  opposed_iff _ _
example : probes check_b68f96ee18c7_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第十一条（节选）　水功能区划确需调整的，应当按照法定程序进行。
条件义务
-/
def check_2cd644869775_11 : Clause := .duty "水功能区划确需调整的" "" "按照法定程序进行"
theorem rule_2cd644869775_11 (f : Key → Fact) :
    evaluate check_2cd644869775_11 f = .opposed ↔ Opposed check_2cd644869775_11 f :=
  opposed_iff _ _
example : probes check_2cd644869775_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第二十六条（节选）　有两个以上不同水源或者两类以上不同用途用水的，应当分别安装取用水计量设施。
条件义务
-/
def check_2cd644869775_26 : Clause := .duty "有两个以上不同水源或者两类以上不同用途用水的" "" "分别安装取用水计量设施"
theorem rule_2cd644869775_26 (f : Key → Fact) :
    evaluate check_2cd644869775_26 f = .opposed ↔ Opposed check_2cd644869775_26 f :=
  opposed_iff _ _
example : probes check_2cd644869775_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第三十五条（节选）　施工单位应当编制施工度汛方案，并承担施工范围内河道的防汛安全责任。
并列义务
-/
def check_798fa7fb70fa_35 : Clause := .both "施工单位" "编制施工度汛方案" "承担施工范围内河道的防汛安全责任"
theorem rule_798fa7fb70fa_35 (f : Key → Fact) :
    evaluate check_798fa7fb70fa_35 f = .opposed ↔ Opposed check_798fa7fb70fa_35 f :=
  opposed_iff _ _
example : probes check_798fa7fb70fa_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第十二条（节选）　县级以上地方人民政府公安机关、交通运输主管部门发现货物运输车辆存在非法生产、销售、拼装、改装情形的，应当移交有关主管部门依法查处。
条件义务
-/
def check_a068e8f87dec_12 : Clause := .duty "县级以上地方人民政府公安机关、交通运输主管部门发现货物运输车辆存在非法生产、销售、拼装、改装情形的" "" "移交有关主管部门依法查处"
theorem rule_a068e8f87dec_12 (f : Key → Fact) :
    evaluate check_a068e8f87dec_12 f = .opposed ↔ Opposed check_a068e8f87dec_12 f :=
  opposed_iff _ _
example : probes check_a068e8f87dec_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第十五条（节选）　水产养殖使用权依法转让的，应当向县级人民政府渔业行政主管部门申请办理变更登记手续。
条件义务
-/
def check_c9b5488f0aca_15 : Clause := .duty "水产养殖使用权依法转让的" "" "向县级人民政府渔业行政主管部门申请办理变更登记手续"
theorem rule_c9b5488f0aca_15 (f : Key → Fact) :
    evaluate check_c9b5488f0aca_15 f = .opposed ↔ Opposed check_c9b5488f0aca_15 f :=
  opposed_iff _ _
example : probes check_c9b5488f0aca_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第二十七条（节选）　未取得行政执法证书的，不得从事渔业行政执法活动。
条件禁止
-/
def check_c9b5488f0aca_27 : Clause := .ban "未取得行政执法证书的" "" "从事渔业行政执法活动"
theorem rule_c9b5488f0aca_27 (f : Key → Fact) :
    evaluate check_c9b5488f0aca_27 f = .opposed ↔ Opposed check_c9b5488f0aca_27 f :=
  opposed_iff _ _
example : probes check_c9b5488f0aca_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第十二条（节选）　建设卫星导航定位基准站的，建设单位应当按照国家有关规定报省级以上人民政府测绘地理信息主管部门备案。
条件义务
-/
def check_5ca802163610_12 : Clause := .duty "建设卫星导航定位基准站的" "建设单位" "按照国家有关规定报省级以上人民政府测绘地理信息主管部门备案"
theorem rule_5ca802163610_12 (f : Key → Fact) :
    evaluate check_5ca802163610_12 f = .opposed ↔ Opposed check_5ca802163610_12 f :=
  opposed_iff _ _
example : probes check_5ca802163610_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第三十五条（节选）　使用无人驾驶航空器进行测绘航空摄影的，应当遵守国家和省无人驾驶航空器管理和航空飞行管制的有关规定。
条件义务
-/
def check_5ca802163610_35 : Clause := .duty "使用无人驾驶航空器进行测绘航空摄影的" "" "遵守国家和省无人驾驶航空器管理和航空飞行管制的有关规定"
theorem rule_5ca802163610_35 (f : Key → Fact) :
    evaluate check_5ca802163610_35 f = .opposed ↔ Opposed check_5ca802163610_35 f :=
  opposed_iff _ _
example : probes check_5ca802163610_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第十四条（节选）　海上险情涉及台湾同胞的，有关部门应当在办理出入境手续、医疗救助、生活保障等方面提供便利。
条件义务
-/
def check_f310a655a25c_14 : Clause := .duty "海上险情涉及台湾同胞的" "有关部门" "在办理出入境手续、医疗救助、生活保障等方面提供便利"
theorem rule_f310a655a25c_14 (f : Key → Fact) :
    evaluate check_f310a655a25c_14 f = .opposed ↔ Opposed check_f310a655a25c_14 f :=
  opposed_iff _ _
example : probes check_f310a655a25c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第十八条（节选）　险情发生变化的，应当及时补充报告。
条件义务
-/
def check_f310a655a25c_18 : Clause := .duty "险情发生变化的" "" "及时补充报告"
theorem rule_f310a655a25c_18 (f : Key → Fact) :
    evaluate check_f310a655a25c_18 f = .opposed ↔ Opposed check_f310a655a25c_18 f :=
  opposed_iff _ _
example : probes check_f310a655a25c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第十九条（节选）　经自救脱险的，应当立即向海上搜救中心报告。
条件义务
-/
def check_f310a655a25c_19 : Clause := .duty "经自救脱险的" "" "立即向海上搜救中心报告"
theorem rule_f310a655a25c_19 (f : Key → Fact) :
    evaluate check_f310a655a25c_19 f = .opposed ↔ Opposed check_f310a655a25c_19 f :=
  opposed_iff _ _
example : probes check_f310a655a25c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第二十一条（节选）　有正当理由不能立即执行的，应当及时报告海上搜救中心。
条件义务
-/
def check_f310a655a25c_21 : Clause := .duty "有正当理由不能立即执行的" "" "及时报告海上搜救中心"
theorem rule_f310a655a25c_21 (f : Key → Fact) :
    evaluate check_f310a655a25c_21 f = .opposed ↔ Opposed check_f310a655a25c_21 f :=
  opposed_iff _ _
example : probes check_f310a655a25c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第二十九条（节选）　省海上搜救中心获悉本省籍船舶、海上设施及人员在本省负责的海上搜寻救助责任区域外发生险情的，应当跟踪搜寻救助情况。
条件义务
-/
def check_f310a655a25c_29 : Clause := .duty "省海上搜救中心获悉本省籍船舶、海上设施及人员在本省负责的海上搜寻救助责任区域外发生险情的" "" "跟踪搜寻救助情况"
theorem rule_f310a655a25c_29 (f : Key → Fact) :
    evaluate check_f310a655a25c_29 f = .opposed ↔ Opposed check_f310a655a25c_29 f :=
  opposed_iff _ _
example : probes check_f310a655a25c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第三十二条（节选）　沿海县级以上地方人民政府应当对评估发现的本行政区域内容易引发特别重大、重大险情的危险源、危险区域进行检查，并责令有关单位采取安全防范措施。
并列义务
-/
def check_f310a655a25c_32 : Clause := .both "沿海县级以上地方人民政府" "对评估发现的本行政区域内容易引发特别重大、重大险情的危险源、危险区域进行检查" "责令有关单位采取安全防范措施"
theorem rule_f310a655a25c_32 (f : Key → Fact) :
    evaluate check_f310a655a25c_32 f = .opposed ↔ Opposed check_f310a655a25c_32 f :=
  opposed_iff _ _
example : probes check_f310a655a25c_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第二十三条（节选）　继承、转让、抵押、出租海域使用权的，应当按规定办理登记手续。
条件义务
-/
def check_5d90097a694d_23 : Clause := .duty "继承、转让、抵押、出租海域使用权的" "" "按规定办理登记手续"
theorem rule_5d90097a694d_23 (f : Key → Fact) :
    evaluate check_5d90097a694d_23 f = .opposed ↔ Opposed check_5d90097a694d_23 f :=
  opposed_iff _ _
example : probes check_5d90097a694d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第三十二条（节选）　对未经批准擅自进行围海、填海等改变海域自然属性活动的，沿海县级以上地方人民政府海洋行政主管部门或者海洋监察机构应当责令其停止违法活动。
条件义务
-/
def check_5d90097a694d_32 : Clause := .duty "对未经批准擅自进行围海、填海等改变海域自然属性活动的" "沿海县级以上地方人民政府海洋行政主管部门或者海洋监察机构" "责令其停止违法活动"
theorem rule_5d90097a694d_32 (f : Key → Fact) :
    evaluate check_5d90097a694d_32 f = .opposed ↔ Opposed check_5d90097a694d_32 f :=
  opposed_iff _ _
example : probes check_5d90097a694d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第三十四条（节选）　确需在海岸带范围内建设产业园区的，省人民政府及沿海设区的市、县（市、区）人民政府应当进行规划。
条件义务
-/
def check_f2574a4b8563_34 : Clause := .duty "确需在海岸带范围内建设产业园区的" "省人民政府及沿海设区的市、县（市、区）人民政府" "进行规划"
theorem rule_f2574a4b8563_34 (f : Key → Fact) :
    evaluate check_f2574a4b8563_34 f = .opposed ↔ Opposed check_f2574a4b8563_34 f :=
  opposed_iff _ _
example : probes check_f2574a4b8563_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第四十二条（节选）　省人民政府海洋与渔业行政主管部门应当会同环境保护行政主管部门以及其他有关部门定期向社会公布主要海水养殖区环境质量状况和主要海滨浴场海水环境质量状况，并会同有关部门定期向社会公布沿海和海湾污染物排放容量。
并列义务
-/
def check_f2574a4b8563_42 : Clause := .both "省人民政府海洋与渔业行政主管部门" "会同环境保护行政主管部门以及其他有关部门定期向社会公布主要海水养殖区环境质量状况和主要海滨浴场海水环境质量状况" "会同有关部门定期向社会公布沿海和海湾污染物排放容量"
theorem rule_f2574a4b8563_42 (f : Key → Fact) :
    evaluate check_f2574a4b8563_42 f = .opposed ↔ Opposed check_f2574a4b8563_42 f :=
  opposed_iff _ _
example : probes check_f2574a4b8563_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第四十三条（节选）　因海岸带开发利用项目对相关权利人造成损害的，项目单位应当给予赔偿。
条件义务
-/
def check_f2574a4b8563_43 : Clause := .duty "因海岸带开发利用项目对相关权利人造成损害的" "项目单位" "给予赔偿"
theorem rule_f2574a4b8563_43 (f : Key → Fact) :
    evaluate check_f2574a4b8563_43 f = .opposed ↔ Opposed check_f2574a4b8563_43 f :=
  opposed_iff _ _
example : probes check_f2574a4b8563_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第十九条（节选）　出海船舶改造、租赁、转让、报废、灭失的，船舶所有人应当按照规定及时办理船舶信息变更。
条件义务
-/
def check_2a297d8fe7c6_19 : Clause := .duty "出海船舶改造、租赁、转让、报废、灭失的" "船舶所有人" "按照规定及时办理船舶信息变更"
theorem rule_2a297d8fe7c6_19 (f : Key → Fact) :
    evaluate check_2a297d8fe7c6_19 f = .opposed ↔ Opposed check_2a297d8fe7c6_19 f :=
  opposed_iff _ _
example : probes check_2a297d8fe7c6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第二十条（节选）　乡镇船舶出海作业人员发生变动的，应当在出海前向乡镇人民政府、街道办事处报告。
条件义务
-/
def check_2a297d8fe7c6_20 : Clause := .duty "乡镇船舶出海作业人员发生变动的" "" "在出海前向乡镇人民政府、街道办事处报告"
theorem rule_2a297d8fe7c6_20 (f : Key → Fact) :
    evaluate check_2a297d8fe7c6_20 f = .opposed ↔ Opposed check_2a297d8fe7c6_20 f :=
  opposed_iff _ _
example : probes check_2a297d8fe7c6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第三条（节选）　船舶污染事故给渔业造成损害的，应当吸收渔业行政主管部门参与调查处理。
条件义务
-/
def check_827a225daf50_3 : Clause := .duty "船舶污染事故给渔业造成损害的" "" "吸收渔业行政主管部门参与调查处理"
theorem rule_827a225daf50_3 (f : Key → Fact) :
    evaluate check_827a225daf50_3 f = .opposed ↔ Opposed check_827a225daf50_3 f :=
  opposed_iff _ _
example : probes check_827a225daf50_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第十五条（节选）　采挖海砂、开发海岛及周围海域资源的，应当按照国家和地方的有关规定采取严格的生态保护措施。
条件义务
-/
def check_827a225daf50_15 : Clause := .duty "采挖海砂、开发海岛及周围海域资源的" "" "按照国家和地方的有关规定采取严格的生态保护措施"
theorem rule_827a225daf50_15 (f : Key → Fact) :
    evaluate check_827a225daf50_15 f = .opposed ↔ Opposed check_827a225daf50_15 f :=
  opposed_iff _ _
example : probes check_827a225daf50_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第十九条（节选）　向海域排放陆源污染物的，必须严格执行国家或者地方的标准和有关规定。
条件义务
-/
def check_827a225daf50_19 : Clause := .duty "向海域排放陆源污染物的" "" "严格执行国家或者地方的标准和有关规定"
theorem rule_827a225daf50_19 (f : Key → Fact) :
    evaluate check_827a225daf50_19 f = .opposed ↔ Opposed check_827a225daf50_19 f :=
  opposed_iff _ _
example : probes check_827a225daf50_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第五十五条（节选）　省、设区的市人民政府应当定期对海洋经济促进工作情况进行评估，并组织开展对下一级人民政府海洋经济促进工作情况的监督检查。
并列义务
-/
def check_94ce44fbded7_55 : Clause := .both "省、设区的市人民政府" "定期对海洋经济促进工作情况进行评估" "组织开展对下一级人民政府海洋经济促进工作情况的监督检查"
theorem rule_94ce44fbded7_55 (f : Key → Fact) :
    evaluate check_94ce44fbded7_55 f = .opposed ↔ Opposed check_94ce44fbded7_55 f :=
  opposed_iff _ _
example : probes check_94ce44fbded7_55 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第二十三条（节选）　公共消防设施的建设、维护管理单位应当为消防水源、消防车通道、消防车登高操作场地等设置醒目的消防安全标志、标线以及投诉举报电话，并保持完好。
并列义务
-/
def check_ef8e53219b83_23 : Clause := .both "公共消防设施的建设、维护管理单位" "为消防水源、消防车通道、消防车登高操作场地等设置醒目的消防安全标志、标线以及投诉举报电话" "保持完好"
theorem rule_ef8e53219b83_23 (f : Key → Fact) :
    evaluate check_ef8e53219b83_23 f = .opposed ↔ Opposed check_ef8e53219b83_23 f :=
  opposed_iff _ _
example : probes check_ef8e53219b83_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第十七条（节选）　在渔港内明火作业的，必须经渔港所在地的渔政渔港监督机构批准。
条件义务
-/
def check_e15f6fdb746a_17 : Clause := .duty "在渔港内明火作业的" "" "经渔港所在地的渔政渔港监督机构批准"
theorem rule_e15f6fdb746a_17 (f : Key → Fact) :
    evaluate check_e15f6fdb746a_17 f = .opposed ↔ Opposed check_e15f6fdb746a_17 f :=
  opposed_iff _ _
example : probes check_e15f6fdb746a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第二十一条（节选）　设计、制造、改造渔业船舶的单位应当符合国家规定的条件，并遵守国家渔业船舶技术规则。
并列义务
-/
def check_e15f6fdb746a_21 : Clause := .both "设计、制造、改造渔业船舶的单位" "符合国家规定的条件" "遵守国家渔业船舶技术规则"
theorem rule_e15f6fdb746a_21 (f : Key → Fact) :
    evaluate check_e15f6fdb746a_21 f = .opposed ↔ Opposed check_e15f6fdb746a_21 f :=
  opposed_iff _ _
example : probes check_e15f6fdb746a_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第三十条（节选）　非职务船员从事渔业生产作业的，应当按照国家规定取得相应专业训练合格证书。
条件义务
-/
def check_e15f6fdb746a_30 : Clause := .duty "非职务船员从事渔业生产作业的" "" "按照国家规定取得相应专业训练合格证书"
theorem rule_e15f6fdb746a_30 (f : Key → Fact) :
    evaluate check_e15f6fdb746a_30 f = .opposed ↔ Opposed check_e15f6fdb746a_30 f :=
  opposed_iff _ _
example : probes check_e15f6fdb746a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第十二条（节选）　在港口规划区内使用港口岸线的，应当向所在地港口行政管理部门提出申请。
条件义务
-/
def check_5ab1fd097ab2_12 : Clause := .duty "在港口规划区内使用港口岸线的" "" "向所在地港口行政管理部门提出申请"
theorem rule_5ab1fd097ab2_12 (f : Key → Fact) :
    evaluate check_5ab1fd097ab2_12 f = .opposed ↔ Opposed check_5ab1fd097ab2_12 f :=
  opposed_iff _ _
example : probes check_5ab1fd097ab2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第三十三条（节选）　港口经营人从事危险货物港口作业的，应当具备危险货物港口作业资质。
条件义务
-/
def check_5ab1fd097ab2_33 : Clause := .duty "港口经营人从事危险货物港口作业的" "" "具备危险货物港口作业资质"
theorem rule_5ab1fd097ab2_33 (f : Key → Fact) :
    evaluate check_5ab1fd097ab2_33 f = .opposed ↔ Opposed check_5ab1fd097ab2_33 f :=
  opposed_iff _ _
example : probes check_5ab1fd097ab2_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第三十二条（节选）　湿地管护责任单位应当加强对所管辖湿地内的建设项目、生产经营项目以及其他利用湿地资源活动的管理和监督，并配合做好湿地保护执法工作。
并列义务
-/
def check_34bc449f8e32_32 : Clause := .both "湿地管护责任单位" "加强对所管辖湿地内的建设项目、生产经营项目以及其他利用湿地资源活动的管理和监督" "配合做好湿地保护执法工作"
theorem rule_34bc449f8e32_32 (f : Key → Fact) :
    evaluate check_34bc449f8e32_32 f = .opposed ↔ Opposed check_34bc449f8e32_32 f :=
  opposed_iff _ _
example : probes check_34bc449f8e32_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第三十七条（节选）　餐饮等行业的生产经营单位使用燃气的，应当安装并确保燃气泄漏报警和切断等安全装置正常使用。
条件义务
-/
def check_1289ae3a3fe4_37 : Clause := .duty "餐饮等行业的生产经营单位使用燃气的" "" "安装并确保燃气泄漏报警和切断等安全装置正常使用"
theorem rule_1289ae3a3fe4_37 (f : Key → Fact) :
    evaluate check_1289ae3a3fe4_37 f = .opposed ↔ Opposed check_1289ae3a3fe4_37 f :=
  opposed_iff _ _
example : probes check_1289ae3a3fe4_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第四十六条（节选）　用户拒不整改的，燃气经营者应当按照供用气合同的约定暂停供气。
条件义务
-/
def check_1289ae3a3fe4_46 : Clause := .duty "用户拒不整改的" "燃气经营者" "按照供用气合同的约定暂停供气"
theorem rule_1289ae3a3fe4_46 (f : Key → Fact) :
    evaluate check_1289ae3a3fe4_46 f = .opposed ↔ Opposed check_1289ae3a3fe4_46 f :=
  opposed_iff _ _
example : probes check_1289ae3a3fe4_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第四十八条（节选）　通过道路或者水路运输燃气的，应当依法取得危险货物道路运输许可或者危险货物水路运输许可。
条件义务
-/
def check_1289ae3a3fe4_48 : Clause := .duty "通过道路或者水路运输燃气的" "" "依法取得危险货物道路运输许可或者危险货物水路运输许可"
theorem rule_1289ae3a3fe4_48 (f : Key → Fact) :
    evaluate check_1289ae3a3fe4_48 f = .opposed ↔ Opposed check_1289ae3a3fe4_48 f :=
  opposed_iff _ _
example : probes check_1289ae3a3fe4_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第五十一条（节选）　建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位或者个人应当会同施工单位、作业者与管道燃气经营者共同制定燃气设施保护方案。
条件义务
-/
def check_1289ae3a3fe4_51 : Clause := .duty "建设工程施工范围内有地下燃气管线等重要燃气设施的" "建设单位或者个人" "会同施工单位、作业者与管道燃气经营者共同制定燃气设施保护方案"
theorem rule_1289ae3a3fe4_51 (f : Key → Fact) :
    evaluate check_1289ae3a3fe4_51 f = .opposed ↔ Opposed check_1289ae3a3fe4_51 f :=
  opposed_iff _ _
example : probes check_1289ae3a3fe4_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第三十一条（节选）　业主大会或者业主委员会不做处理决定的，乡（镇）人民政府或者街道办事处、村（居）民委员会应当予以督促。
条件义务
-/
def check_52156570acf2_31 : Clause := .duty "业主大会或者业主委员会不做处理决定的" "乡（镇）人民政府或者街道办事处、村（居）民委员会" "予以督促"
theorem rule_52156570acf2_31 (f : Key → Fact) :
    evaluate check_52156570acf2_31 f = .opposed ↔ Opposed check_52156570acf2_31 f :=
  opposed_iff _ _
example : probes check_52156570acf2_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第五十五条（节选）　一个物业服务区域内有两个以上独立产权单位的，应当设立专项维修资金。
条件义务
-/
def check_52156570acf2_55 : Clause := .duty "一个物业服务区域内有两个以上独立产权单位的" "" "设立专项维修资金"
theorem rule_52156570acf2_55 (f : Key → Fact) :
    evaluate check_52156570acf2_55 f = .opposed ↔ Opposed check_52156570acf2_55 f :=
  opposed_iff _ _
example : probes check_52156570acf2_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第十四条（节选）　牲畜定点屠宰厂（场）歇业、停业的，应当提前向所在地县级人民政府农业农村主管部门书面报告。
条件义务
-/
def check_f61940fa982d_14 : Clause := .duty "牲畜定点屠宰厂（场）歇业、停业的" "" "提前向所在地县级人民政府农业农村主管部门书面报告"
theorem rule_f61940fa982d_14 (f : Key → Fact) :
    evaluate check_f61940fa982d_14 f = .opposed ↔ Opposed check_f61940fa982d_14 f :=
  opposed_iff _ _
example : probes check_f61940fa982d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第二十六条（节选）　改变林地用途的，应当经依法批准。
条件义务
-/
def check_f4396bc09c9d_26 : Clause := .duty "改变林地用途的" "" "经依法批准"
theorem rule_f4396bc09c9d_26 (f : Key → Fact) :
    evaluate check_f4396bc09c9d_26 f = .opposed ↔ Opposed check_f4396bc09c9d_26 f :=
  opposed_iff _ _
example : probes check_f4396bc09c9d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第四十条（节选）　向城镇污水集中处理设施排放水污染物的，应当达到国家和本省规定的水污染物排放标准后方可排放。
条件义务
-/
def check_476cf185ee3b_40 : Clause := .duty "向城镇污水集中处理设施排放水污染物的" "" "达到国家和本省规定的水污染物排放标准后方可排放"
theorem rule_476cf185ee3b_40 (f : Key → Fact) :
    evaluate check_476cf185ee3b_40 f = .opposed ↔ Opposed check_476cf185ee3b_40 f :=
  opposed_iff _ _
example : probes check_476cf185ee3b_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第五十四条（节选）　因第三方机构原因造成环境污染或者生态破坏的，排污单位和第三方机构应当依法对损害承担连带赔偿责任。
条件义务
-/
def check_476cf185ee3b_54 : Clause := .duty "因第三方机构原因造成环境污染或者生态破坏的" "排污单位和第三方机构" "依法对损害承担连带赔偿责任"
theorem rule_476cf185ee3b_54 (f : Key → Fact) :
    evaluate check_476cf185ee3b_54 f = .opposed ↔ Opposed check_476cf185ee3b_54 f :=
  opposed_iff _ _
example : probes check_476cf185ee3b_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第三十五条（节选）　供电企业不能按照规定时限恢复供电的，应当向用户说明原因。
条件义务
-/
def check_e3195043a382_35 : Clause := .duty "供电企业不能按照规定时限恢复供电的" "" "向用户说明原因"
theorem rule_e3195043a382_35 (f : Key → Fact) :
    evaluate check_e3195043a382_35 f = .opposed ↔ Opposed check_e3195043a382_35 f :=
  opposed_iff _ _
example : probes check_e3195043a382_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第四十七条（节选）　用户建设受电设施需在供电企业维护或者管理的电力设施范围内进行施工作业的，应当经供电企业同意。
条件义务
-/
def check_e3195043a382_47 : Clause := .duty "用户建设受电设施需在供电企业维护或者管理的电力设施范围内进行施工作业的" "" "经供电企业同意"
theorem rule_e3195043a382_47 (f : Key → Fact) :
    evaluate check_e3195043a382_47 f = .opposed ↔ Opposed check_e3195043a382_47 f :=
  opposed_iff _ _
example : probes check_e3195043a382_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第三十四条（节选）　特种设备检验、检测机构应当按照安全技术规范要求进行检验、检测，并及时向负责使用登记的特种设备安全监督管理部门提交电梯检验、检测信息。
并列义务
-/
def check_28cf3d04b0e9_34 : Clause := .both "特种设备检验、检测机构" "按照安全技术规范要求进行检验、检测" "及时向负责使用登记的特种设备安全监督管理部门提交电梯检验、检测信息"
theorem rule_28cf3d04b0e9_34 (f : Key → Fact) :
    evaluate check_28cf3d04b0e9_34 f = .opposed ↔ Opposed check_28cf3d04b0e9_34 f :=
  opposed_iff _ _
example : probes check_28cf3d04b0e9_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第十二条（节选）　探矿权人需要变更勘查作业区块范围、勘查对象、名称、勘查期限等内容的，应当在变更四十日前向原颁发勘查许可证的地质矿产主管部门申请办理变更登记手续。
条件义务
-/
def check_db10386e0afb_12 : Clause := .duty "探矿权人需要变更勘查作业区块范围、勘查对象、名称、勘查期限等内容的" "" "在变更四十日前向原颁发勘查许可证的地质矿产主管部门申请办理变更登记手续"
theorem rule_db10386e0afb_12 (f : Key → Fact) :
    evaluate check_db10386e0afb_12 f = .opposed ↔ Opposed check_db10386e0afb_12 f :=
  opposed_iff _ _
example : probes check_db10386e0afb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第三十四条（节选）　县级地质矿产主管部门应当对矿产资源丰富的乡（镇）和重点矿区加强监督管理，并指定矿产资源管理人员进行现场检查指导。
并列义务
-/
def check_db10386e0afb_34 : Clause := .both "县级地质矿产主管部门" "对矿产资源丰富的乡（镇）和重点矿区加强监督管理" "指定矿产资源管理人员进行现场检查指导"
theorem rule_db10386e0afb_34 (f : Key → Fact) :
    evaluate check_db10386e0afb_34 f = .opposed ↔ Opposed check_db10386e0afb_34 f :=
  opposed_iff _ _
example : probes check_db10386e0afb_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第二十二条（节选）　信用主体自主申报信用信息的，应当作出信用承诺。
条件义务
-/
def check_57dff31da651_22 : Clause := .duty "信用主体自主申报信用信息的" "" "作出信用承诺"
theorem rule_57dff31da651_22 (f : Key → Fact) :
    evaluate check_57dff31da651_22 f = .opposed ↔ Opposed check_57dff31da651_22 f :=
  opposed_iff _ _
example : probes check_57dff31da651_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第三十条（节选）　信用主体提出异议的，应当予以核实并在规定时限内反馈结果。
条件义务
-/
def check_57dff31da651_30 : Clause := .duty "信用主体提出异议的" "" "予以核实并在规定时限内反馈结果"
theorem rule_57dff31da651_30 (f : Key → Fact) :
    evaluate check_57dff31da651_30 f = .opposed ↔ Opposed check_57dff31da651_30 f :=
  opposed_iff _ _
example : probes check_57dff31da651_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第四十四条（节选）　公共信用信息工作机构应当按照国家规定的期限及时受理异议申请，并推送给认定部门办理修复。
并列义务
-/
def check_57dff31da651_44 : Clause := .both "公共信用信息工作机构" "按照国家规定的期限及时受理异议申请" "推送给认定部门办理修复"
theorem rule_57dff31da651_44 (f : Key → Fact) :
    evaluate check_57dff31da651_44 f = .opposed ↔ Opposed check_57dff31da651_44 f :=
  opposed_iff _ _
example : probes check_57dff31da651_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第三十九条（节选）　被责令接受社区康复的人员拒绝接受社区康复或者严重违反社区康复协议的，公安机关应当责令其接受社区戒毒。
条件义务
-/
def check_573f0acfc483_39 : Clause := .duty "被责令接受社区康复的人员拒绝接受社区康复或者严重违反社区康复协议的" "公安机关" "责令其接受社区戒毒"
theorem rule_573f0acfc483_39 (f : Key → Fact) :
    evaluate check_573f0acfc483_39 f = .opposed ↔ Opposed check_573f0acfc483_39 f :=
  opposed_iff _ _
example : probes check_573f0acfc483_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第九条（节选）　因工程建设、自然灾害、环境变化等特殊情况使种质资源受到威胁的，县级以上地方人民政府农业农村、林业主管部门应当及时组织抢救性收集。
条件义务
-/
def check_8bdf4ba8a836_9 : Clause := .duty "因工程建设、自然灾害、环境变化等特殊情况使种质资源受到威胁的" "县级以上地方人民政府农业农村、林业主管部门" "及时组织抢救性收集"
theorem rule_8bdf4ba8a836_9 (f : Key → Fact) :
    evaluate check_8bdf4ba8a836_9 f = .opposed ↔ Opposed check_8bdf4ba8a836_9 f :=
  opposed_iff _ _
example : probes check_8bdf4ba8a836_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第十二条（节选）　对加计扣除有异议需要出具意见的，同级科学技术行政部门或者其他有关部门、机构应当及时办理。
条件义务
-/
def check_4463078aba46_12 : Clause := .duty "对加计扣除有异议需要出具意见的" "同级科学技术行政部门或者其他有关部门、机构" "及时办理"
theorem rule_4463078aba46_12 (f : Key → Fact) :
    evaluate check_4463078aba46_12 f = .opposed ↔ Opposed check_4463078aba46_12 f :=
  opposed_iff _ _
example : probes check_4463078aba46_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第十三条（节选）　企业申请财政性资金支持的，应当向提供资金资助的部门或者机构提交相关的消化、吸收方案。
条件义务
-/
def check_4463078aba46_13 : Clause := .duty "企业申请财政性资金支持的" "" "向提供资金资助的部门或者机构提交相关的消化、吸收方案"
theorem rule_4463078aba46_13 (f : Key → Fact) :
    evaluate check_4463078aba46_13 f = .opposed ↔ Opposed check_4463078aba46_13 f :=
  opposed_iff _ _
example : probes check_4463078aba46_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第十四条（节选）　企业进行核心技术专利化的，县级以上地方人民政府及其有关部门应当在项目和资金安排上给予优先支持。
条件义务
-/
def check_4463078aba46_14 : Clause := .duty "企业进行核心技术专利化的" "县级以上地方人民政府及其有关部门" "在项目和资金安排上给予优先支持"
theorem rule_4463078aba46_14 (f : Key → Fact) :
    evaluate check_4463078aba46_14 f = .opposed ↔ Opposed check_4463078aba46_14 f :=
  opposed_iff _ _
example : probes check_4463078aba46_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第十八条（节选）　企业为主或者参与制定、修订地方标准、行业标准、国家标准、国际标准的，县级以上地方人民政府应当给予奖励。
条件义务
-/
def check_4463078aba46_18 : Clause := .duty "企业为主或者参与制定、修订地方标准、行业标准、国家标准、国际标准的" "县级以上地方人民政府" "给予奖励"
theorem rule_4463078aba46_18 (f : Key → Fact) :
    evaluate check_4463078aba46_18 f = .opposed ↔ Opposed check_4463078aba46_18 f :=
  opposed_iff _ _
example : probes check_4463078aba46_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省第九届人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc51df3d50
原文节选
第十二条（节选）　常务委员会组成人员严重违反本守则的，应当向常务委员会主任会议作出检查。
条件义务
-/
def check_8230a356aaac_12 : Clause := .duty "常务委员会组成人员严重违反本守则的" "" "向常务委员会主任会议作出检查"
theorem rule_8230a356aaac_12 (f : Key → Fact) :
    evaluate check_8230a356aaac_12 f = .opposed ↔ Opposed check_8230a356aaac_12 f :=
  opposed_iff _ _
example : probes check_8230a356aaac_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第十一条（节选）　省人民政府应当组织本级人民政府自然资源、农业农村主管部门按照有关规定对补充耕地进行数量认定和质量验收，并加强耕地质量跟踪评价。
并列义务
-/
def check_3eec6a90b5bc_11 : Clause := .both "省人民政府" "组织本级人民政府自然资源、农业农村主管部门按照有关规定对补充耕地进行数量认定和质量验收" "加强耕地质量跟踪评价"
theorem rule_3eec6a90b5bc_11 (f : Key → Fact) :
    evaluate check_3eec6a90b5bc_11 f = .opposed ↔ Opposed check_3eec6a90b5bc_11 f :=
  opposed_iff _ _
example : probes check_3eec6a90b5bc_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第十七条（节选）　确需改变捐赠财产用途的，应当征得捐赠人的书面同意。
条件义务
-/
def check_73a95ddf73e6_17 : Clause := .duty "确需改变捐赠财产用途的" "" "征得捐赠人的书面同意"
theorem rule_73a95ddf73e6_17 (f : Key → Fact) :
    evaluate check_73a95ddf73e6_17 f = .opposed ↔ Opposed check_73a95ddf73e6_17 f :=
  opposed_iff _ _
example : probes check_73a95ddf73e6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第二十二条（节选）　接到投诉、举报的单位应当依法开展调查处理，并将调查处理结果反馈给举报人。
并列义务
-/
def check_73a95ddf73e6_22 : Clause := .both "接到投诉、举报的单位" "依法开展调查处理" "将调查处理结果反馈给举报人"
theorem rule_73a95ddf73e6_22 (f : Key → Fact) :
    evaluate check_73a95ddf73e6_22 f = .opposed ↔ Opposed check_73a95ddf73e6_22 f :=
  opposed_iff _ _
example : probes check_73a95ddf73e6_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第十八条（节选）　审核发现统计资料不完整或者存在错误的，应当由统计调查对象依法予以补充或者改正。
条件义务
-/
def check_94ec5413429e_18 : Clause := .duty "审核发现统计资料不完整或者存在错误的" "" "由统计调查对象依法予以补充或者改正"
theorem rule_94ec5413429e_18 (f : Key → Fact) :
    evaluate check_94ec5413429e_18 f = .opposed ↔ Opposed check_94ec5413429e_18 f :=
  opposed_iff _ _
example : probes check_94ec5413429e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第三十一条（节选）　供水、供电、燃气、通信和邮政等公共服务单位应当为老年人提供优先服务，并在服务场所设置明显的优待标识。
并列义务
-/
def check_852b3b54a213_31 : Clause := .both "供水、供电、燃气、通信和邮政等公共服务单位" "为老年人提供优先服务" "在服务场所设置明显的优待标识"
theorem rule_852b3b54a213_31 (f : Key → Fact) :
    evaluate check_852b3b54a213_31 f = .opposed ↔ Opposed check_852b3b54a213_31 f :=
  opposed_iff _ _
example : probes check_852b3b54a213_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第三十二条（节选）　老年人主张合法权益有困难的，其所在的乡（镇）人民政府、街道办事处和村（居）民委员会应当提供帮助。
条件义务
-/
def check_852b3b54a213_32 : Clause := .duty "老年人主张合法权益有困难的" "其所在的乡（镇）人民政府、街道办事处和村（居）民委员会" "提供帮助"
theorem rule_852b3b54a213_32 (f : Key → Fact) :
    evaluate check_852b3b54a213_32 f = .opposed ↔ Opposed check_852b3b54a213_32 f :=
  opposed_iff _ _
example : probes check_852b3b54a213_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第六十条（节选）　制定法规、规章和公共政策涉及老年人权益重大问题的，应当听取老年人和老年人组织的意见。
条件义务
-/
def check_852b3b54a213_60 : Clause := .duty "制定法规、规章和公共政策涉及老年人权益重大问题的" "" "听取老年人和老年人组织的意见"
theorem rule_852b3b54a213_60 (f : Key → Fact) :
    evaluate check_852b3b54a213_60 f = .opposed ↔ Opposed check_852b3b54a213_60 f :=
  opposed_iff _ _
example : probes check_852b3b54a213_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省职务科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43be0afc6c64
原文节选
第二条（节选）　事业单位对其持有的职务科技成果进行转让、许可、作价投资的，应当通过协议定价、在技术交易市场挂牌交易、拍卖等市场化方式确定交易价格。
条件义务
-/
def check_0b7806a00ffb_2 : Clause := .duty "事业单位对其持有的职务科技成果进行转让、许可、作价投资的" "" "通过协议定价、在技术交易市场挂牌交易、拍卖等市场化方式确定交易价格"
theorem rule_0b7806a00ffb_2 (f : Key → Fact) :
    evaluate check_0b7806a00ffb_2 f = .opposed ↔ Opposed check_0b7806a00ffb_2 f :=
  opposed_iff _ _
example : probes check_0b7806a00ffb_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第十六条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
条件禁止
-/
def check_d3d7983851b4_16 : Clause := .ban "政府投资项目不符合强制性节能标准的" "依法负责项目审批的机关" "批准建设"
theorem rule_d3d7983851b4_16 (f : Key → Fact) :
    evaluate check_d3d7983851b4_16 f = .opposed ↔ Opposed check_d3d7983851b4_16 f :=
  opposed_iff _ _
example : probes check_d3d7983851b4_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第十五条（节选）　县级以上地方人民政府应当根据法律、法规、规章的规定合理界定和划分所属各行政执法机关的职权，并以权责事项清单等形式予以公布。
并列义务
-/
def check_10af3cef6da8_15 : Clause := .both "县级以上地方人民政府" "根据法律、法规、规章的规定合理界定和划分所属各行政执法机关的职权" "以权责事项清单等形式予以公布"
theorem rule_10af3cef6da8_15 (f : Key → Fact) :
    evaluate check_10af3cef6da8_15 f = .opposed ↔ Opposed check_10af3cef6da8_15 f :=
  opposed_iff _ _
example : probes check_10af3cef6da8_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第十六条（节选）　法律、法规、规章对上下级行政执法机关之间的行政职责分工未作明确规定的，应当按照有利于发挥行政效能、财权与事权相匹配、权力与责任相一致等原则确定。
条件义务
-/
def check_10af3cef6da8_16 : Clause := .duty "法律、法规、规章对上下级行政执法机关之间的行政职责分工未作明确规定的" "" "按照有利于发挥行政效能、财权与事权相匹配、权力与责任相一致等原则确定"
theorem rule_10af3cef6da8_16 (f : Key → Fact) :
    evaluate check_10af3cef6da8_16 f = .opposed ↔ Opposed check_10af3cef6da8_16 f :=
  opposed_iff _ _
example : probes check_10af3cef6da8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第十八条（节选）　综合行政执法涉及行政强制、行政许可和相对集中行政处罚等的，应当依法履行报批手续。
条件义务
-/
def check_10af3cef6da8_18 : Clause := .duty "综合行政执法涉及行政强制、行政许可和相对集中行政处罚等的" "" "依法履行报批手续"
theorem rule_10af3cef6da8_18 (f : Key → Fact) :
    evaluate check_10af3cef6da8_18 f = .opposed ↔ Opposed check_10af3cef6da8_18 f :=
  opposed_iff _ _
example : probes check_10af3cef6da8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第二十九条（节选）　当事人提出的事实、理由或者证据成立的，行政执法机关应当采纳。
条件义务
-/
def check_10af3cef6da8_29 : Clause := .duty "当事人提出的事实、理由或者证据成立的" "行政执法机关" "采纳"
theorem rule_10af3cef6da8_29 (f : Key → Fact) :
    evaluate check_10af3cef6da8_29 f = .opposed ↔ Opposed check_10af3cef6da8_29 f :=
  opposed_iff _ _
example : probes check_10af3cef6da8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第三十二条（节选）　行政执法决定附条件或者附期限生效的，应当载明生效的条件或者期限。
条件义务
-/
def check_10af3cef6da8_32 : Clause := .duty "行政执法决定附条件或者附期限生效的" "" "载明生效的条件或者期限"
theorem rule_10af3cef6da8_32 (f : Key → Fact) :
    evaluate check_10af3cef6da8_32 f = .opposed ↔ Opposed check_10af3cef6da8_32 f :=
  opposed_iff _ _
example : probes check_10af3cef6da8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第三十四条（节选）　行政执法机关认为本机关作出的行政执法决定确有错误需要撤回、撤销或者变更的，应当自行依据法定程序纠正。
条件义务
-/
def check_10af3cef6da8_34 : Clause := .duty "行政执法机关认为本机关作出的行政执法决定确有错误需要撤回、撤销或者变更的" "" "自行依据法定程序纠正"
theorem rule_10af3cef6da8_34 (f : Key → Fact) :
    evaluate check_10af3cef6da8_34 f = .opposed ↔ Opposed check_10af3cef6da8_34 f :=
  opposed_iff _ _
example : probes check_10af3cef6da8_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第三十五条（节选）　省人民政府所属行政执法机关应当制作本系统全省统一的行政执法格式文书，并报省人民政府负责综合协调行政执法的部门备案。
并列义务
-/
def check_10af3cef6da8_35 : Clause := .both "省人民政府所属行政执法机关" "制作本系统全省统一的行政执法格式文书" "报省人民政府负责综合协调行政执法的部门备案"
theorem rule_10af3cef6da8_35 (f : Key → Fact) :
    evaluate check_10af3cef6da8_35 f = .opposed ↔ Opposed check_10af3cef6da8_35 f :=
  opposed_iff _ _
example : probes check_10af3cef6da8_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第六十六条（节选）　行政执法监督机关在监督检查或者在受理公民、法人和其他组织的举报中发现行政执法行为违法或者不当的，应当发出《行政执法监督意见书》。
条件义务
-/
def check_10af3cef6da8_66 : Clause := .duty "行政执法监督机关在监督检查或者在受理公民、法人和其他组织的举报中发现行政执法行为违法或者不当的" "" "发出《行政执法监督意见书》"
theorem rule_10af3cef6da8_66 (f : Key → Fact) :
    evaluate check_10af3cef6da8_66 f = .opposed ↔ Opposed check_10af3cef6da8_66 f :=
  opposed_iff _ _
example : probes check_10af3cef6da8_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第二条（节选）　县级以上地方人民政府及其财政部门应当向同级人民代表大会及其常务委员会报告预算、决算和财政监督情况，并接受其监督。
并列义务
-/
def check_69957600e75c_2 : Clause := .both "县级以上地方人民政府及其财政部门" "向同级人民代表大会及其常务委员会报告预算、决算和财政监督情况" "接受其监督"
theorem rule_69957600e75c_2 (f : Key → Fact) :
    evaluate check_69957600e75c_2 f = .opposed ↔ Opposed check_69957600e75c_2 f :=
  opposed_iff _ _
example : probes check_69957600e75c_2 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第二十条（节选）　被监督检查单位应当如实提供会计凭证、会计账簿、财务会计报告等财务会计资料和其他有关资料，并就监督检查事项涉及的问题作出说明。
并列义务
-/
def check_69957600e75c_20 : Clause := .both "被监督检查单位" "如实提供会计凭证、会计账簿、财务会计报告等财务会计资料和其他有关资料" "就监督检查事项涉及的问题作出说明"
theorem rule_69957600e75c_20 (f : Key → Fact) :
    evaluate check_69957600e75c_20 f = .opposed ↔ Opposed check_69957600e75c_20 f :=
  opposed_iff _ _
example : probes check_69957600e75c_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第二十三条（节选）　财政监督检查人员与被监督检查单位或者事项有利害关系的，应当回避。
条件义务
-/
def check_69957600e75c_23 : Clause := .duty "财政监督检查人员与被监督检查单位或者事项有利害关系的" "" "回避"
theorem rule_69957600e75c_23 (f : Key → Fact) :
    evaluate check_69957600e75c_23 f = .opposed ↔ Opposed check_69957600e75c_23 f :=
  opposed_iff _ _
example : probes check_69957600e75c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第八条（节选）　对于符合城乡规划要求申请办理建设工程规划许可和乡村建设规划许可的，应当依法予以审批。
条件义务
-/
def check_bb9214469b24_8 : Clause := .duty "对于符合城乡规划要求申请办理建设工程规划许可和乡村建设规划许可的" "" "依法予以审批"
theorem rule_bb9214469b24_8 (f : Key → Fact) :
    evaluate check_bb9214469b24_8 f = .opposed ↔ Opposed check_bb9214469b24_8 f :=
  opposed_iff _ _
example : probes check_bb9214469b24_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第九条（节选）　对于农村无房户、危房户或者现有宅基地面积明显低于法定标准的，市、县人民政府应当优先安排住宅建设用地。
条件义务
-/
def check_bb9214469b24_9 : Clause := .duty "对于农村无房户、危房户或者现有宅基地面积明显低于法定标准的" "市、县人民政府" "优先安排住宅建设用地"
theorem rule_bb9214469b24_9 (f : Key → Fact) :
    evaluate check_bb9214469b24_9 f = .opposed ↔ Opposed check_bb9214469b24_9 f :=
  opposed_iff _ _
example : probes check_bb9214469b24_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第七条（节选）　从事道路运输经营的，应当依法取得道路运输经营许可。
条件义务
-/
def check_5a4237eca946_7 : Clause := .duty "从事道路运输经营的" "" "依法取得道路运输经营许可"
theorem rule_5a4237eca946_7 (f : Key → Fact) :
    evaluate check_5a4237eca946_7 f = .opposed ↔ Opposed check_5a4237eca946_7 f :=
  opposed_iff _ _
example : probes check_5a4237eca946_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第八条（节选）　限制民事行为能力的自然人愿意捐献遗体的，应当征得其监护人的书面同意。
条件义务
-/
def check_4c08378a8bc7_8 : Clause := .duty "限制民事行为能力的自然人愿意捐献遗体的" "" "征得其监护人的书面同意"
theorem rule_4c08378a8bc7_8 (f : Key → Fact) :
    evaluate check_4c08378a8bc7_8 f = .opposed ↔ Opposed check_4c08378a8bc7_8 f :=
  opposed_iff _ _
example : probes check_4c08378a8bc7_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第二十二条（节选）　捐献人遗体需要进行司法鉴定或者经鉴定认为需要继续查验的，不得摘取遗体的器官。
条件禁止
-/
def check_4c08378a8bc7_22 : Clause := .ban "捐献人遗体需要进行司法鉴定或者经鉴定认为需要继续查验的" "" "摘取遗体的器官"
theorem rule_4c08378a8bc7_22 (f : Key → Fact) :
    evaluate check_4c08378a8bc7_22 f = .opposed ↔ Opposed check_4c08378a8bc7_22 f :=
  opposed_iff _ _
example : probes check_4c08378a8bc7_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第五条（节选）　长乐市人民政府海洋与渔业行政主管部门应当根据海蚌资源调查评估结果确定年度海蚌采捕总量，并向社会公布。
并列义务
-/
def check_fe853cffe6c2_5 : Clause := .both "长乐市人民政府海洋与渔业行政主管部门" "根据海蚌资源调查评估结果确定年度海蚌采捕总量" "向社会公布"
theorem rule_fe853cffe6c2_5 (f : Key → Fact) :
    evaluate check_fe853cffe6c2_5 f = .opposed ↔ Opposed check_fe853cffe6c2_5 f :=
  opposed_iff _ _
example : probes check_fe853cffe6c2_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第六条（节选）　未取得海蚌采捕许可证的，不得采捕海蚌。
条件禁止
-/
def check_fe853cffe6c2_6 : Clause := .ban "未取得海蚌采捕许可证的" "" "采捕海蚌"
theorem rule_fe853cffe6c2_6 (f : Key → Fact) :
    evaluate check_fe853cffe6c2_6 f = .opposed ↔ Opposed check_fe853cffe6c2_6 f :=
  opposed_iff _ _
example : probes check_fe853cffe6c2_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第九条（节选）　因科学研究和增殖需要采捕海蚌的，应当经长乐市人民政府海洋与渔业行政主管部门批准。
条件义务
-/
def check_fe853cffe6c2_9 : Clause := .duty "因科学研究和增殖需要采捕海蚌的" "" "经长乐市人民政府海洋与渔业行政主管部门批准"
theorem rule_fe853cffe6c2_9 (f : Key → Fact) :
    evaluate check_fe853cffe6c2_9 f = .opposed ↔ Opposed check_fe853cffe6c2_9 f :=
  opposed_iff _ _
example : probes check_fe853cffe6c2_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第三十七条（节选）　闽江、九龙江流域县级以上地方人民政府应当因地制宜开展对历史遗留矿山的生态修复工作，并加强对在建和运行中矿山的监督管理。
并列义务
-/
def check_c69bb6a47609_37 : Clause := .both "闽江、九龙江流域县级以上地方人民政府" "因地制宜开展对历史遗留矿山的生态修复工作" "加强对在建和运行中矿山的监督管理"
theorem rule_c69bb6a47609_37 (f : Key → Fact) :
    evaluate check_c69bb6a47609_37 f = .opposed ↔ Opposed check_c69bb6a47609_37 f :=
  opposed_iff _ _
example : probes check_c69bb6a47609_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第十三条（节选）　江河入海河口的整治规划涉及海域的，应当符合海洋功能区划。
条件义务
-/
def check_f0948cd3f72e_13 : Clause := .duty "江河入海河口的整治规划涉及海域的" "" "符合海洋功能区划"
theorem rule_f0948cd3f72e_13 (f : Key → Fact) :
    evaluate check_f0948cd3f72e_13 f = .opposed ↔ Opposed check_f0948cd3f72e_13 f :=
  opposed_iff _ _
example : probes check_f0948cd3f72e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第十五条（节选）　属于大中型建设项目的，应当附具省人民政府水行政主管部门签署的防洪规划同意书。
条件义务
-/
def check_f0948cd3f72e_15 : Clause := .duty "属于大中型建设项目的" "" "附具省人民政府水行政主管部门签署的防洪规划同意书"
theorem rule_f0948cd3f72e_15 (f : Key → Fact) :
    evaluate check_f0948cd3f72e_15 f = .opposed ↔ Opposed check_f0948cd3f72e_15 f :=
  opposed_iff _ _
example : probes check_f0948cd3f72e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第三十五条（节选）　确需调整水库防洪库容的，应当按照大型、中型、小型分别报省、设区的市、县级人民政府批准。
条件义务
-/
def check_f0948cd3f72e_35 : Clause := .duty "确需调整水库防洪库容的" "" "按照大型、中型、小型分别报省、设区的市、县级人民政府批准"
theorem rule_f0948cd3f72e_35 (f : Key → Fact) :
    evaluate check_f0948cd3f72e_35 f = .opposed ↔ Opposed check_f0948cd3f72e_35 f :=
  opposed_iff _ _
example : probes check_f0948cd3f72e_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第三十五条（节选）　县级以上地方人民政府应当对与非物质文化遗产相关的建（构）筑物、场所建立专门档案，并采取相关措施予以保护。
并列义务
-/
def check_a7b32e078eb1_35 : Clause := .both "县级以上地方人民政府" "对与非物质文化遗产相关的建（构）筑物、场所建立专门档案" "采取相关措施予以保护"
theorem rule_a7b32e078eb1_35 (f : Key → Fact) :
    evaluate check_a7b32e078eb1_35 f = .opposed ↔ Opposed check_a7b32e078eb1_35 f :=
  opposed_iff _ _
example : probes check_a7b32e078eb1_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第十二条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
条件义务
-/
def check_9e5c80193a1b_12 : Clause := .duty "对难以判明是否是未成年人的" "" "要求其出示身份证件"
theorem rule_9e5c80193a1b_12 (f : Key → Fact) :
    evaluate check_9e5c80193a1b_12 f = .opposed ↔ Opposed check_9e5c80193a1b_12 f :=
  opposed_iff _ _
example : probes check_9e5c80193a1b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第十五条（节选）　县级以上地方人民政府专门教育指导委员会应当参照评估基准确定入学期限，并在入学评估报告中说明理由。
并列义务
-/
def check_9e5c80193a1b_15 : Clause := .both "县级以上地方人民政府专门教育指导委员会" "参照评估基准确定入学期限" "在入学评估报告中说明理由"
theorem rule_9e5c80193a1b_15 (f : Key → Fact) :
    evaluate check_9e5c80193a1b_15 f = .opposed ↔ Opposed check_9e5c80193a1b_15 f :=
  opposed_iff _ _
example : probes check_9e5c80193a1b_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第十八条（节选）　风景名胜区规划未经批准的，不得在风景名胜区内进行各类建设活动。
条件禁止
-/
def check_73e408255b19_18 : Clause := .ban "风景名胜区规划未经批准的" "" "在风景名胜区内进行各类建设活动"
theorem rule_73e408255b19_18 (f : Key → Fact) :
    evaluate check_73e408255b19_18 f = .opposed ↔ Opposed check_73e408255b19_18 f :=
  opposed_iff _ _
example : probes check_73e408255b19_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第二十三条（节选）　食品生产经营者委托生产食品的，应当委托取得食品生产许可证并具有相应生产条件和能力的企业。
条件义务
-/
def check_13c31f72871c_23 : Clause := .duty "食品生产经营者委托生产食品的" "" "委托取得食品生产许可证并具有相应生产条件和能力的企业"
theorem rule_13c31f72871c_23 (f : Key → Fact) :
    evaluate check_13c31f72871c_23 f = .opposed ↔ Opposed check_13c31f72871c_23 f :=
  opposed_iff _ _
example : probes check_13c31f72871c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第二十五条（节选）　食品生产经营者委托贮存、运输食品的，应当加强对受托从事食品贮存、运输服务的经营者的监督。
条件义务
-/
def check_13c31f72871c_25 : Clause := .duty "食品生产经营者委托贮存、运输食品的" "" "加强对受托从事食品贮存、运输服务的经营者的监督"
theorem rule_13c31f72871c_25 (f : Key → Fact) :
    evaluate check_13c31f72871c_25 f = .opposed ↔ Opposed check_13c31f72871c_25 f :=
  opposed_iff _ _
example : probes check_13c31f72871c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第二十八条（节选）　生产经营转基因食品的，应当按照规定在其标识上予以标示。
条件义务
-/
def check_13c31f72871c_28 : Clause := .duty "生产经营转基因食品的" "" "按照规定在其标识上予以标示"
theorem rule_13c31f72871c_28 (f : Key → Fact) :
    evaluate check_13c31f72871c_28 f = .opposed ↔ Opposed check_13c31f72871c_28 f :=
  opposed_iff _ _
example : probes check_13c31f72871c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第五十四条（节选）　食品生产加工小作坊登记事项发生变化的，相关生产经营者应当在十日内向原发证部门申请办理变更手续。
条件义务
-/
def check_13c31f72871c_54 : Clause := .duty "食品生产加工小作坊登记事项发生变化的" "相关生产经营者" "在十日内向原发证部门申请办理变更手续"
theorem rule_13c31f72871c_54 (f : Key → Fact) :
    evaluate check_13c31f72871c_54 f = .opposed ↔ Opposed check_13c31f72871c_54 f :=
  opposed_iff _ _
example : probes check_13c31f72871c_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第七十四条（节选）　县级以上地方人民政府食品安全监督管理部门对情况紧急、可能引发突发事件的，应当采取责令暂停生产、销售、购进相关食品和原料等控制措施。
条件义务
-/
def check_13c31f72871c_74 : Clause := .duty "县级以上地方人民政府食品安全监督管理部门对情况紧急、可能引发突发事件的" "" "采取责令暂停生产、销售、购进相关食品和原料等控制措施"
theorem rule_13c31f72871c_74 (f : Key → Fact) :
    evaluate check_13c31f72871c_74 f = .opposed ↔ Opposed check_13c31f72871c_74 f :=
  opposed_iff _ _
example : probes check_13c31f72871c_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第七十五条（节选）　县级以上地方人民政府农业农村、海洋与渔业、卫生、公安等行政部门发现食品安全事故信息的，应当及时向同级食品安全监督管理部门通报。
条件义务
-/
def check_13c31f72871c_75 : Clause := .duty "县级以上地方人民政府农业农村、海洋与渔业、卫生、公安等行政部门发现食品安全事故信息的" "" "及时向同级食品安全监督管理部门通报"
theorem rule_13c31f72871c_75 (f : Key → Fact) :
    evaluate check_13c31f72871c_75 f = .opposed ↔ Opposed check_13c31f72871c_75 f :=
  opposed_iff _ _
example : probes check_13c31f72871c_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
