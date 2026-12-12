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

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第四十六条（节选）　特种设备安全监督管理部门在紧急情况下要求有关单位采取紧急处置措施的，应当随后补发特种设备安全监察指令。
条件义务
-/
def check_27101f8a98b3_46 : Clause := .duty "特种设备安全监督管理部门在紧急情况下要求有关单位采取紧急处置措施的" "" "随后补发特种设备安全监察指令"
theorem rule_27101f8a98b3_46 (f : Key → Fact) :
    evaluate check_27101f8a98b3_46 f = .opposed ↔ Opposed check_27101f8a98b3_46 f :=
  opposed_iff _ _
example : probes check_27101f8a98b3_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第四十七条（节选）　特种设备使用单位应当制定特种设备事故应急专项预案，并定期进行应急演练。
并列义务
-/
def check_27101f8a98b3_47 : Clause := .both "特种设备使用单位" "制定特种设备事故应急专项预案" "定期进行应急演练"
theorem rule_27101f8a98b3_47 (f : Key → Fact) :
    evaluate check_27101f8a98b3_47 f = .opposed ↔ Opposed check_27101f8a98b3_47 f :=
  opposed_iff _ _
example : probes check_27101f8a98b3_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第二十四条（节选）　建设项目实行排污许可管理的，建设单位应当在建设项目投入生产或者使用并进行实际排污前依法取得排污许可证。
条件义务
-/
def check_35b3ceb95a12_24 : Clause := .duty "建设项目实行排污许可管理的" "建设单位" "在建设项目投入生产或者使用并进行实际排污前依法取得排污许可证"
theorem rule_35b3ceb95a12_24 (f : Key → Fact) :
    evaluate check_35b3ceb95a12_24 f = .opposed ↔ Opposed check_35b3ceb95a12_24 f :=
  opposed_iff _ _
example : probes check_35b3ceb95a12_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第五十一条（节选）　未经批准的，不得转移。
条件禁止
-/
def check_35b3ceb95a12_51 : Clause := .ban "未经批准的" "" "转移"
theorem rule_35b3ceb95a12_51 (f : Key → Fact) :
    evaluate check_35b3ceb95a12_51 f = .opposed ↔ Opposed check_35b3ceb95a12_51 f :=
  opposed_iff _ _
example : probes check_35b3ceb95a12_51 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第六十四条（节选）　在高速公路、城市快速路和城市高架、轨道等交通项目两侧新建噪声敏感建筑物的，应当符合噪声防护要求。
条件义务
-/
def check_35b3ceb95a12_64 : Clause := .duty "在高速公路、城市快速路和城市高架、轨道等交通项目两侧新建噪声敏感建筑物的" "" "符合噪声防护要求"
theorem rule_35b3ceb95a12_64 (f : Key → Fact) :
    evaluate check_35b3ceb95a12_64 f = .opposed ↔ Opposed check_35b3ceb95a12_64 f :=
  opposed_iff _ _
example : probes check_35b3ceb95a12_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第七十四条（节选）　因特殊情况确需跨越的，应当符合国家电磁环境保护标准。
条件义务
-/
def check_35b3ceb95a12_74 : Clause := .duty "因特殊情况确需跨越的" "" "符合国家电磁环境保护标准"
theorem rule_35b3ceb95a12_74 (f : Key → Fact) :
    evaluate check_35b3ceb95a12_74 f = .opposed ↔ Opposed check_35b3ceb95a12_74 f :=
  opposed_iff _ _
example : probes check_35b3ceb95a12_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第七十六条（节选）　市、区县（自治县）生态环境主管部门应当会同有关部门开展生态环境质量调查和监测，并进行评价。
并列义务
-/
def check_35b3ceb95a12_76 : Clause := .both "市、区县（自治县）生态环境主管部门" "会同有关部门开展生态环境质量调查和监测" "进行评价"
theorem rule_35b3ceb95a12_76 (f : Key → Fact) :
    evaluate check_35b3ceb95a12_76 f = .opposed ↔ Opposed check_35b3ceb95a12_76 f :=
  opposed_iff _ _
example : probes check_35b3ceb95a12_76 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第十三条（节选）　涉及设施建设的，应当与所在地的详细规划相衔接。
条件义务
-/
def check_087a2ec4ec71_13 : Clause := .duty "涉及设施建设的" "" "与所在地的详细规划相衔接"
theorem rule_087a2ec4ec71_13 (f : Key → Fact) :
    evaluate check_087a2ec4ec71_13 f = .opposed ↔ Opposed check_087a2ec4ec71_13 f :=
  opposed_iff _ _
example : probes check_087a2ec4ec71_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第十六条（节选）　工程未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_087a2ec4ec71_16 : Clause := .ban "工程未经验收或者验收不合格的" "" "交付使用"
theorem rule_087a2ec4ec71_16 (f : Key → Fact) :
    evaluate check_087a2ec4ec71_16 f = .opposed ↔ Opposed check_087a2ec4ec71_16 f :=
  opposed_iff _ _
example : probes check_087a2ec4ec71_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第四十八条（节选）　市、区县（自治县）人民政府应当建立健全生活垃圾管理的考核评价制度，并将考核结果纳入绩效考评体系。
并列义务
-/
def check_087a2ec4ec71_48 : Clause := .both "市、区县（自治县）人民政府" "建立健全生活垃圾管理的考核评价制度" "将考核结果纳入绩效考评体系"
theorem rule_087a2ec4ec71_48 (f : Key → Fact) :
    evaluate check_087a2ec4ec71_48 f = .opposed ↔ Opposed check_087a2ec4ec71_48 f :=
  opposed_iff _ _
example : probes check_087a2ec4ec71_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第十五条（节选）　申请经营的电信业务依照法律、行政法规及国家有关规定须经有关主管部门事先审核同意的，应当提交有关主管部门审核同意的文件。
条件义务
-/
def check_e02e0e62e5fa_15 : Clause := .duty "申请经营的电信业务依照法律、行政法规及国家有关规定须经有关主管部门事先审核同意的" "" "提交有关主管部门审核同意的文件"
theorem rule_e02e0e62e5fa_15 (f : Key → Fact) :
    evaluate check_e02e0e62e5fa_15 f = .opposed ↔ Opposed check_e02e0e62e5fa_15 f :=
  opposed_iff _ _
example : probes check_e02e0e62e5fa_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第九条（节选）　不符合有关标准、技术规范和安全要求的，不得开展建设。
条件禁止
-/
def check_f728c9b64678_9 : Clause := .ban "不符合有关标准、技术规范和安全要求的" "" "开展建设"
theorem rule_f728c9b64678_9 (f : Key → Fact) :
    evaluate check_f728c9b64678_9 f = .opposed ↔ Opposed check_f728c9b64678_9 f :=
  opposed_iff _ _
example : probes check_f728c9b64678_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第二十四条（节选）　当事人一方明确拒绝调解的，不得调解。
条件禁止
-/
def check_1200e13e8daf_24 : Clause := .ban "当事人一方明确拒绝调解的" "" "调解"
theorem rule_1200e13e8daf_24 (f : Key → Fact) :
    evaluate check_1200e13e8daf_24 f = .opposed ↔ Opposed check_1200e13e8daf_24 f :=
  opposed_iff _ _
example : probes check_1200e13e8daf_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第二十九条（节选）　当事人拒绝调解或者调解不成的，行政机关应当及时作出裁决。
条件义务
-/
def check_1200e13e8daf_29 : Clause := .duty "当事人拒绝调解或者调解不成的" "行政机关" "及时作出裁决"
theorem rule_1200e13e8daf_29 (f : Key → Fact) :
    evaluate check_1200e13e8daf_29 f = .opposed ↔ Opposed check_1200e13e8daf_29 f :=
  opposed_iff _ _
example : probes check_1200e13e8daf_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第十一条（节选）　以招标、拍卖、挂牌方式出让探矿权的，市规划自然资源主管部门应当在招标、拍卖、挂牌公告和有关文件中明确探矿权申请人资格要求、勘查权利义务和违约责任等。
条件义务
-/
def check_6a8481b08d26_11 : Clause := .duty "以招标、拍卖、挂牌方式出让探矿权的" "市规划自然资源主管部门" "在招标、拍卖、挂牌公告和有关文件中明确探矿权申请人资格要求、勘查权利义务和违约责任等"
theorem rule_6a8481b08d26_11 (f : Key → Fact) :
    evaluate check_6a8481b08d26_11 f = .opposed ↔ Opposed check_6a8481b08d26_11 f :=
  opposed_iff _ _
example : probes check_6a8481b08d26_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第十四条（节选）　探矿权人需要延长勘查工作时间的，应当依法办理延期手续。
条件义务
-/
def check_6a8481b08d26_14 : Clause := .duty "探矿权人需要延长勘查工作时间的" "" "依法办理延期手续"
theorem rule_6a8481b08d26_14 (f : Key → Fact) :
    evaluate check_6a8481b08d26_14 f = .opposed ↔ Opposed check_6a8481b08d26_14 f :=
  opposed_iff _ _
example : probes check_6a8481b08d26_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第二十条（节选）　在河道范围内采砂的，应当经水行政主管部门颁发河道采砂许可证。
条件义务
-/
def check_6a8481b08d26_20 : Clause := .duty "在河道范围内采砂的" "" "经水行政主管部门颁发河道采砂许可证"
theorem rule_6a8481b08d26_20 (f : Key → Fact) :
    evaluate check_6a8481b08d26_20 f = .opposed ↔ Opposed check_6a8481b08d26_20 f :=
  opposed_iff _ _
example : probes check_6a8481b08d26_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第二十五条（节选）　以招标、拍卖、挂牌方式出让采矿权的，规划自然资源主管部门应当在招标、拍卖、挂牌公告和有关文件中明确采矿权申请人资格、开采矿产资源的权利义务和违约责任、矿产资源开发利用、矿山地质环境保护与土地复垦等要求。
条件义务
-/
def check_6a8481b08d26_25 : Clause := .duty "以招标、拍卖、挂牌方式出让采矿权的" "规划自然资源主管部门" "在招标、拍卖、挂牌公告和有关文件中明确采矿权申请人资格、开采矿产资源的权利义务和违约责任、矿产资源开发利用、矿山地质环境保护与土地复垦等要求"
theorem rule_6a8481b08d26_25 (f : Key → Fact) :
    evaluate check_6a8481b08d26_25 f = .opposed ↔ Opposed check_6a8481b08d26_25 f :=
  opposed_iff _ _
example : probes check_6a8481b08d26_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第三十三条（节选）　市、区县（自治县）有关部门和单位将法人、非法人组织等认定为严重失信主体的，应当依照国家有关规定将其法定代表人、主要负责人、实际控制人和其他负有直接责任的人员纳入失信记录。
条件义务
-/
def check_380fb232551f_33 : Clause := .duty "市、区县（自治县）有关部门和单位将法人、非法人组织等认定为严重失信主体的" "" "依照国家有关规定将其法定代表人、主要负责人、实际控制人和其他负有直接责任的人员纳入失信记录"
theorem rule_380fb232551f_33 (f : Key → Fact) :
    evaluate check_380fb232551f_33 f = .opposed ↔ Opposed check_380fb232551f_33 f :=
  opposed_iff _ _
example : probes check_380fb232551f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第四十三条（节选）　失信信息查询期限届满的，公共信用服务机构不得提供查询服务。
条件禁止
-/
def check_380fb232551f_43 : Clause := .ban "失信信息查询期限届满的" "公共信用服务机构" "提供查询服务"
theorem rule_380fb232551f_43 (f : Key → Fact) :
    evaluate check_380fb232551f_43 f = .opposed ↔ Opposed check_380fb232551f_43 f :=
  opposed_iff _ _
example : probes check_380fb232551f_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第二十八条（节选）　查处机关或复查机关发现本机关对投诉、举报案件的处理、复查确有错误的，应当重新处理。
条件义务
-/
def check_e2af3ded93f5_28 : Clause := .duty "查处机关或复查机关发现本机关对投诉、举报案件的处理、复查确有错误的" "" "重新处理"
theorem rule_e2af3ded93f5_28 (f : Key → Fact) :
    evaluate check_e2af3ded93f5_28 f = .opposed ↔ Opposed check_e2af3ded93f5_28 f :=
  opposed_iff _ _
example : probes check_e2af3ded93f5_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第十条（节选）　市、区县（自治县）人民政府应当对志愿人员和志愿服务组织给予指导、培训，并提供必要的工作条件。
并列义务
-/
def check_ed1e06f43f4a_10 : Clause := .both "市、区县（自治县）人民政府" "对志愿人员和志愿服务组织给予指导、培训" "提供必要的工作条件"
theorem rule_ed1e06f43f4a_10 (f : Key → Fact) :
    evaluate check_ed1e06f43f4a_10 f = .opposed ↔ Opposed check_ed1e06f43f4a_10 f :=
  opposed_iff _ _
example : probes check_ed1e06f43f4a_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第四十四条（节选）　戒毒康复场所组织戒毒人员参加生产劳动的，应当参照国家劳动用工制度的规定支付劳动报酬。
条件义务
-/
def check_ed1e06f43f4a_44 : Clause := .duty "戒毒康复场所组织戒毒人员参加生产劳动的" "" "参照国家劳动用工制度的规定支付劳动报酬"
theorem rule_ed1e06f43f4a_44 (f : Key → Fact) :
    evaluate check_ed1e06f43f4a_44 f = .opposed ↔ Opposed check_ed1e06f43f4a_44 f :=
  opposed_iff _ _
example : probes check_ed1e06f43f4a_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第七条（节选）　因工程建设、自然灾害、环境变化等情况使种质资源受到威胁的，市、区县（自治县）农业农村、林业主管部门应当及时组织抢救性收集、保护。
条件义务
-/
def check_a6e075c21a58_7 : Clause := .duty "因工程建设、自然灾害、环境变化等情况使种质资源受到威胁的" "市、区县（自治县）农业农村、林业主管部门" "及时组织抢救性收集、保护"
theorem rule_a6e075c21a58_7 (f : Key → Fact) :
    evaluate check_a6e075c21a58_7 f = .opposed ↔ Opposed check_a6e075c21a58_7 f :=
  opposed_iff _ _
example : probes check_a6e075c21a58_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第十八条（节选）　种子生产经营者委托生产、销售种子的，应当就委托生产或者销售的农作物和林木种类、品种名称、委托期限以及双方的权利义务、违约责任、纠纷处理方式等事项进行约定。
条件义务
-/
def check_a6e075c21a58_18 : Clause := .duty "种子生产经营者委托生产、销售种子的" "" "就委托生产或者销售的农作物和林木种类、品种名称、委托期限以及双方的权利义务、违约责任、纠纷处理方式等事项进行约定"
theorem rule_a6e075c21a58_18 (f : Key → Fact) :
    evaluate check_a6e075c21a58_18 f = .opposed ↔ Opposed check_a6e075c21a58_18 f :=
  opposed_iff _ _
example : probes check_a6e075c21a58_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第十条（节选）　有关人民政府和部门发现影响或者可能影响社会稳定、扰乱社会和经济管理秩序的虚假或者不完整信息的，应当及时发布准确的信息予以澄清。
条件义务
-/
def check_423c1931157d_10 : Clause := .duty "有关人民政府和部门发现影响或者可能影响社会稳定、扰乱社会和经济管理秩序的虚假或者不完整信息的" "" "及时发布准确的信息予以澄清"
theorem rule_423c1931157d_10 (f : Key → Fact) :
    evaluate check_423c1931157d_10 f = .opposed ↔ Opposed check_423c1931157d_10 f :=
  opposed_iff _ _
example : probes check_423c1931157d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第十五条（节选）　区县（自治县）人民政府不能消除或者不能有效控制突发事件引起的严重社会危害的，应当及时向上级人民政府报告。
条件义务
-/
def check_423c1931157d_15 : Clause := .duty "区县（自治县）人民政府不能消除或者不能有效控制突发事件引起的严重社会危害的" "" "及时向上级人民政府报告"
theorem rule_423c1931157d_15 (f : Key → Fact) :
    evaluate check_423c1931157d_15 f = .opposed ↔ Opposed check_423c1931157d_15 f :=
  opposed_iff _ _
example : probes check_423c1931157d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第五十九条（节选）　财产被征用或者征用后毁损、灭失的，应当依法给予公平、合理、及时的补偿。
条件义务
-/
def check_423c1931157d_59 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "" "依法给予公平、合理、及时的补偿"
theorem rule_423c1931157d_59 (f : Key → Fact) :
    evaluate check_423c1931157d_59 f = .opposed ↔ Opposed check_423c1931157d_59 f :=
  opposed_iff _ _
example : probes check_423c1931157d_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第六十三条（节选）　市、区县（自治县）人民政府及有关部门调度社会力量参与突发事件应急处置和救援的，应当按照国家和本市有关规定对参与应急处置和救援所发生的物资、装备损耗等费用给予补偿。
条件义务
-/
def check_423c1931157d_63 : Clause := .duty "市、区县（自治县）人民政府及有关部门调度社会力量参与突发事件应急处置和救援的" "" "按照国家和本市有关规定对参与应急处置和救援所发生的物资、装备损耗等费用给予补偿"
theorem rule_423c1931157d_63 (f : Key → Fact) :
    evaluate check_423c1931157d_63 f = .opposed ↔ Opposed check_423c1931157d_63 f :=
  opposed_iff _ _
example : probes check_423c1931157d_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第三十条（节选）　住院治疗的精神障碍患者经治疗达到出院标准的，应当及时办理出院手续。
条件义务
-/
def check_a2c7177e9fd0_30 : Clause := .duty "住院治疗的精神障碍患者经治疗达到出院标准的" "" "及时办理出院手续"
theorem rule_a2c7177e9fd0_30 (f : Key → Fact) :
    evaluate check_a2c7177e9fd0_30 f = .opposed ↔ Opposed check_a2c7177e9fd0_30 f :=
  opposed_iff _ _
example : probes check_a2c7177e9fd0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第十二条（节选）　可移动红色资源保护责任人应当对各类可移动红色资源进行电子信息采集存储，并纳入全市统筹建立的红色资源数据库实现永续保护。
并列义务
-/
def check_460a103c8bc2_12 : Clause := .both "可移动红色资源保护责任人" "对各类可移动红色资源进行电子信息采集存储" "纳入全市统筹建立的红色资源数据库实现永续保护"
theorem rule_460a103c8bc2_12 (f : Key → Fact) :
    evaluate check_460a103c8bc2_12 f = .opposed ↔ Opposed check_460a103c8bc2_12 f :=
  opposed_iff _ _
example : probes check_460a103c8bc2_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第二十三条（节选）　因勘察设计、架设线路、铺设管道、修渠筑路等工程建设需要移植、砍伐林木的，应当依法向有关主管部门办理审批手续。
条件义务
-/
def check_6a51f6bb66ea_23 : Clause := .duty "因勘察设计、架设线路、铺设管道、修渠筑路等工程建设需要移植、砍伐林木的" "" "依法向有关主管部门办理审批手续"
theorem rule_6a51f6bb66ea_23 (f : Key → Fact) :
    evaluate check_6a51f6bb66ea_23 f = .opposed ↔ Opposed check_6a51f6bb66ea_23 f :=
  opposed_iff _ _
example : probes check_6a51f6bb66ea_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第二十五条（节选）　确需采集的，应当按照国家规定申请采集证。
条件义务
-/
def check_6a51f6bb66ea_25 : Clause := .duty "确需采集的" "" "按照国家规定申请采集证"
theorem rule_6a51f6bb66ea_25 (f : Key → Fact) :
    evaluate check_6a51f6bb66ea_25 f = .opposed ↔ Opposed check_6a51f6bb66ea_25 f :=
  opposed_iff _ _
example : probes check_6a51f6bb66ea_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第十七条（节选）　老年人提出探望要求的，受委托的照料人或者养老机构应当协助联系赡养人以及其他家庭成员。
条件义务
-/
def check_829fc067c267_17 : Clause := .duty "老年人提出探望要求的" "受委托的照料人或者养老机构" "协助联系赡养人以及其他家庭成员"
theorem rule_829fc067c267_17 (f : Key → Fact) :
    evaluate check_829fc067c267_17 f = .opposed ↔ Opposed check_829fc067c267_17 f :=
  opposed_iff _ _
example : probes check_829fc067c267_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第十五条（节选）　签订有集体合同的，不得低于集体合同约定的工资标准。
条件禁止
-/
def check_a8a6f7291199_15 : Clause := .ban "签订有集体合同的" "" "低于集体合同约定的工资标准"
theorem rule_a8a6f7291199_15 (f : Key → Fact) :
    evaluate check_a8a6f7291199_15 f = .opposed ↔ Opposed check_a8a6f7291199_15 f :=
  opposed_iff _ _
example : probes check_a8a6f7291199_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第二十四条（节选）　当地区县（自治县）人民政府应当研究处理，并采取必要安全保障措施。
并列义务
-/
def check_01b1d183b832_24 : Clause := .both "当地区县（自治县）人民政府" "研究处理" "采取必要安全保障措施"
theorem rule_01b1d183b832_24 (f : Key → Fact) :
    evaluate check_01b1d183b832_24 f = .opposed ↔ Opposed check_01b1d183b832_24 f :=
  opposed_iff _ _
example : probes check_01b1d183b832_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第三十条（节选）　因航道发展规划技术等级提升需要对通航建筑物扩能改造的，通航建筑物建设单位或者运行单位应当配合实施。
条件义务
-/
def check_01b1d183b832_30 : Clause := .duty "因航道发展规划技术等级提升需要对通航建筑物扩能改造的" "通航建筑物建设单位或者运行单位" "配合实施"
theorem rule_01b1d183b832_30 (f : Key → Fact) :
    evaluate check_01b1d183b832_30 f = .opposed ↔ Opposed check_01b1d183b832_30 f :=
  opposed_iff _ _
example : probes check_01b1d183b832_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第三十二条（节选）　市、区县（自治县）交通主管部门应当加强对通航建筑物运行单位的信用管理，并定期公示信用评价结果。
并列义务
-/
def check_01b1d183b832_32 : Clause := .both "市、区县（自治县）交通主管部门" "加强对通航建筑物运行单位的信用管理" "定期公示信用评价结果"
theorem rule_01b1d183b832_32 (f : Key → Fact) :
    evaluate check_01b1d183b832_32 f = .opposed ↔ Opposed check_01b1d183b832_32 f :=
  opposed_iff _ _
example : probes check_01b1d183b832_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第三十四条（节选）　市交通主管部门编制航道规划涉及与毗邻省航道连通的，应当征求毗邻省交通主管部门的意见。
条件义务
-/
def check_01b1d183b832_34 : Clause := .duty "市交通主管部门编制航道规划涉及与毗邻省航道连通的" "" "征求毗邻省交通主管部门的意见"
theorem rule_01b1d183b832_34 (f : Key → Fact) :
    evaluate check_01b1d183b832_34 f = .opposed ↔ Opposed check_01b1d183b832_34 f :=
  opposed_iff _ _
example : probes check_01b1d183b832_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第三十六条（节选）　编制航道养护计划涉及与毗邻省航道连通的，市、区县（自治县）交通主管部门应当在航道养护周期、养护标准等方面与毗邻省、市（自治州）、县（自治县）交通主管部门进行协商。
条件义务
-/
def check_01b1d183b832_36 : Clause := .duty "编制航道养护计划涉及与毗邻省航道连通的" "市、区县（自治县）交通主管部门" "在航道养护周期、养护标准等方面与毗邻省、市（自治州）、县（自治县）交通主管部门进行协商"
theorem rule_01b1d183b832_36 (f : Key → Fact) :
    evaluate check_01b1d183b832_36 f = .opposed ↔ Opposed check_01b1d183b832_36 f :=
  opposed_iff _ _
example : probes check_01b1d183b832_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第七条（节选）　海事管理机构、交通运输主管部门和有关部门应当依法对举报进行调查处理，并对举报人信息保密。
并列义务
-/
def check_f2ca92bce3e8_7 : Clause := .both "海事管理机构、交通运输主管部门和有关部门" "依法对举报进行调查处理" "对举报人信息保密"
theorem rule_f2ca92bce3e8_7 (f : Key → Fact) :
    evaluate check_f2ca92bce3e8_7 f = .opposed ↔ Opposed check_f2ca92bce3e8_7 f :=
  opposed_iff _ _
example : probes check_f2ca92bce3e8_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第十条（节选）　市、区县（自治县）人民政府应当统筹规划建设船舶水污染物接收、转运和处置设施，并定期评估。
并列义务
-/
def check_f2ca92bce3e8_10 : Clause := .both "市、区县（自治县）人民政府" "统筹规划建设船舶水污染物接收、转运和处置设施" "定期评估"
theorem rule_f2ca92bce3e8_10 (f : Key → Fact) :
    evaluate check_f2ca92bce3e8_10 f = .opposed ↔ Opposed check_f2ca92bce3e8_10 f :=
  opposed_iff _ _
example : probes check_f2ca92bce3e8_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第二十五条（节选）　财产被征用或者征用后毁损、灭失的，应当给予补偿。
条件义务
-/
def check_f2ca92bce3e8_25 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "" "给予补偿"
theorem rule_f2ca92bce3e8_25 (f : Key → Fact) :
    evaluate check_f2ca92bce3e8_25 f = .opposed ↔ Opposed check_f2ca92bce3e8_25 f :=
  opposed_iff _ _
example : probes check_f2ca92bce3e8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将节能工作纳入国民经济和社会发展规划、年度计划，并组织编制和实施节能中长期专项规划、年度节能计划。
并列义务
-/
def check_e23e4cd68bef_4 : Clause := .both "市、区县（自治县）人民政府" "将节能工作纳入国民经济和社会发展规划、年度计划" "组织编制和实施节能中长期专项规划、年度节能计划"
theorem rule_e23e4cd68bef_4 (f : Key → Fact) :
    evaluate check_e23e4cd68bef_4 f = .opposed ↔ Opposed check_e23e4cd68bef_4 f :=
  opposed_iff _ _
example : probes check_e23e4cd68bef_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第五条（节选）　市人民政府应当将本市节能目标分解下达给区县（自治县）人民政府，并将节能目标完成情况作为对区县（自治县）人民政府及其负责人考核评价的内容。
并列义务
-/
def check_e23e4cd68bef_5 : Clause := .both "市人民政府" "将本市节能目标分解下达给区县（自治县）人民政府" "将节能目标完成情况作为对区县（自治县）人民政府及其负责人考核评价的内容"
theorem rule_e23e4cd68bef_5 (f : Key → Fact) :
    evaluate check_e23e4cd68bef_5 f = .opposed ↔ Opposed check_e23e4cd68bef_5 f :=
  opposed_iff _ _
example : probes check_e23e4cd68bef_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第十四条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
条件禁止
-/
def check_e23e4cd68bef_14 : Clause := .ban "政府投资项目不符合强制性节能标准的" "依法负责项目审批的机关" "批准建设"
theorem rule_e23e4cd68bef_14 (f : Key → Fact) :
    evaluate check_e23e4cd68bef_14 f = .opposed ↔ Opposed check_e23e4cd68bef_14 f :=
  opposed_iff _ _
example : probes check_e23e4cd68bef_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第八条（节选）　涉及行政审批、许可、登记的，应当公布办理的条件、程序、期限。
条件义务
-/
def check_a1cf67ed8b99_8 : Clause := .duty "涉及行政审批、许可、登记的" "" "公布办理的条件、程序、期限"
theorem rule_a1cf67ed8b99_8 (f : Key → Fact) :
    evaluate check_a1cf67ed8b99_8 f = .opposed ↔ Opposed check_a1cf67ed8b99_8 f :=
  opposed_iff _ _
example : probes check_a1cf67ed8b99_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第十八条（节选）　对依法定职权跨行政区域或管理区域执法的，应当协助配合。
条件义务
-/
def check_a1cf67ed8b99_18 : Clause := .duty "对依法定职权跨行政区域或管理区域执法的" "" "协助配合"
theorem rule_a1cf67ed8b99_18 (f : Key → Fact) :
    evaluate check_a1cf67ed8b99_18 f = .opposed ↔ Opposed check_a1cf67ed8b99_18 f :=
  opposed_iff _ _
example : probes check_a1cf67ed8b99_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第二十三条（节选）　存在加害人或者其他责任人的，见义勇为基金管理机构应当向加害人或者其他责任人追偿。
条件义务
-/
def check_96d0ed89e8f3_23 : Clause := .duty "存在加害人或者其他责任人的" "见义勇为基金管理机构" "向加害人或者其他责任人追偿"
theorem rule_96d0ed89e8f3_23 (f : Key → Fact) :
    evaluate check_96d0ed89e8f3_23 f = .opposed ↔ Opposed check_96d0ed89e8f3_23 f :=
  opposed_iff _ _
example : probes check_96d0ed89e8f3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第二十八条（节选）　见义勇为负伤人员不够评定伤残等级而又生活困难或者已享受见义勇为伤亡人员抚恤补助待遇仍有特殊生活困难的，当地区县（自治县）人民政府应当采取措施给予帮扶。
条件义务
-/
def check_96d0ed89e8f3_28 : Clause := .duty "见义勇为负伤人员不够评定伤残等级而又生活困难或者已享受见义勇为伤亡人员抚恤补助待遇仍有特殊生活困难的" "当地区县（自治县）人民政府" "采取措施给予帮扶"
theorem rule_96d0ed89e8f3_28 (f : Key → Fact) :
    evaluate check_96d0ed89e8f3_28 f = .opposed ↔ Opposed check_96d0ed89e8f3_28 f :=
  opposed_iff _ _
example : probes check_96d0ed89e8f3_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第三十一条（节选）　因主张见义勇为产生的民事权益申请法律援助的，法律援助机构应当依法及时提供援助。
条件义务
-/
def check_96d0ed89e8f3_31 : Clause := .duty "因主张见义勇为产生的民事权益申请法律援助的" "法律援助机构" "依法及时提供援助"
theorem rule_96d0ed89e8f3_31 (f : Key → Fact) :
    evaluate check_96d0ed89e8f3_31 f = .opposed ↔ Opposed check_96d0ed89e8f3_31 f :=
  opposed_iff _ _
example : probes check_96d0ed89e8f3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第三十二条（节选）　见义勇为人员及其近亲属因见义勇为导致人身、财产安全受到威胁、侵害请求保护的，公安等有关部门和单位应当采取有效措施予以保护。
条件义务
-/
def check_96d0ed89e8f3_32 : Clause := .duty "见义勇为人员及其近亲属因见义勇为导致人身、财产安全受到威胁、侵害请求保护的" "公安等有关部门和单位" "采取有效措施予以保护"
theorem rule_96d0ed89e8f3_32 (f : Key → Fact) :
    evaluate check_96d0ed89e8f3_32 f = .opposed ↔ Opposed check_96d0ed89e8f3_32 f :=
  opposed_iff _ _
example : probes check_96d0ed89e8f3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第十五条（节选）　确需在计划以外制定、修改和废止规范性文件的，应当经制定机关有关负责人同意。
条件义务
-/
def check_4b078fa4f571_15 : Clause := .duty "确需在计划以外制定、修改和废止规范性文件的" "" "经制定机关有关负责人同意"
theorem rule_4b078fa4f571_15 (f : Key → Fact) :
    evaluate check_4b078fa4f571_15 f = .opposed ↔ Opposed check_4b078fa4f571_15 f :=
  opposed_iff _ _
example : probes check_4b078fa4f571_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第十七条（节选）　两个以上制定机关联合制定规范性文件的，应当确定牵头的制定机关。
条件义务
-/
def check_4b078fa4f571_17 : Clause := .duty "两个以上制定机关联合制定规范性文件的" "" "确定牵头的制定机关"
theorem rule_4b078fa4f571_17 (f : Key → Fact) :
    evaluate check_4b078fa4f571_17 f = .opposed ↔ Opposed check_4b078fa4f571_17 f :=
  opposed_iff _ _
example : probes check_4b078fa4f571_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第二十条（节选）　对相对集中的意见和建议未予采纳的，应当通过适当的方式将有关情况予以反馈。
条件义务
-/
def check_4b078fa4f571_20 : Clause := .duty "对相对集中的意见和建议未予采纳的" "" "通过适当的方式将有关情况予以反馈"
theorem rule_4b078fa4f571_20 (f : Key → Fact) :
    evaluate check_4b078fa4f571_20 f = .opposed ↔ Opposed check_4b078fa4f571_20 f :=
  opposed_iff _ _
example : probes check_4b078fa4f571_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第十条（节选）　制造计量器具新产品的，应当向质量技术监督行政管理部门申请定型鉴定、型式批准或者样机试验。
条件义务
-/
def check_450c84cac489_10 : Clause := .duty "制造计量器具新产品的" "" "向质量技术监督行政管理部门申请定型鉴定、型式批准或者样机试验"
theorem rule_450c84cac489_10 (f : Key → Fact) :
    evaluate check_450c84cac489_10 f = .opposed ↔ Opposed check_450c84cac489_10 f :=
  opposed_iff _ _
example : probes check_450c84cac489_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第二十五条（节选）　生产定量包装商品的，应当在其产品的包装上按照规定的标注方式和项目标明净含量。
条件义务
-/
def check_450c84cac489_25 : Clause := .duty "生产定量包装商品的" "" "在其产品的包装上按照规定的标注方式和项目标明净含量"
theorem rule_450c84cac489_25 (f : Key → Fact) :
    evaluate check_450c84cac489_25 f = .opposed ↔ Opposed check_450c84cac489_25 f :=
  opposed_iff _ _
example : probes check_450c84cac489_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第二十二条（节选）　轨道交通建设需要使用建（构）筑物、人防工程以及管线等档案资料的，有关主管部门、档案管理机构和产权单位应当予以配合。
条件义务
-/
def check_ffbbccced29c_22 : Clause := .duty "轨道交通建设需要使用建（构）筑物、人防工程以及管线等档案资料的" "有关主管部门、档案管理机构和产权单位" "予以配合"
theorem rule_ffbbccced29c_22 (f : Key → Fact) :
    evaluate check_ffbbccced29c_22 f = .opposed ↔ Opposed check_ffbbccced29c_22 f :=
  opposed_iff _ _
example : probes check_ffbbccced29c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第四十七条（节选）　沿线建（构）筑物、植物可能妨碍行车瞭望或者侵入线路限界的，相关责任单位和个人应当及时采取措施消除影响。
条件义务
-/
def check_ffbbccced29c_47 : Clause := .duty "沿线建（构）筑物、植物可能妨碍行车瞭望或者侵入线路限界的" "相关责任单位和个人" "及时采取措施消除影响"
theorem rule_ffbbccced29c_47 (f : Key → Fact) :
    evaluate check_ffbbccced29c_47 f = .opposed ↔ Opposed check_ffbbccced29c_47 f :=
  opposed_iff _ _
example : probes check_ffbbccced29c_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第二十条（节选）　非机动车牌证损毁或者遗失的，应当到公安机关交通管理部门补领。
条件义务
-/
def check_01e10a361e8c_20 : Clause := .duty "非机动车牌证损毁或者遗失的" "" "到公安机关交通管理部门补领"
theorem rule_01e10a361e8c_20 (f : Key → Fact) :
    evaluate check_01e10a361e8c_20 f = .opposed ↔ Opposed check_01e10a361e8c_20 f :=
  opposed_iff _ _
example : probes check_01e10a361e8c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第三十二条（节选）　调整区域交通通行线路的，应当公开征求意见。
条件义务
-/
def check_01e10a361e8c_32 : Clause := .duty "调整区域交通通行线路的" "" "公开征求意见"
theorem rule_01e10a361e8c_32 (f : Key → Fact) :
    evaluate check_01e10a361e8c_32 f = .opposed ↔ Opposed check_01e10a361e8c_32 f :=
  opposed_iff _ _
example : probes check_01e10a361e8c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第七十二条（节选）　对申请材料不齐全或者不符合法定形式的，应当当场一次性告知申请人需要补正的全部内容。
条件义务
-/
def check_01e10a361e8c_72 : Clause := .duty "对申请材料不齐全或者不符合法定形式的" "" "当场一次性告知申请人需要补正的全部内容"
theorem rule_01e10a361e8c_72 (f : Key → Fact) :
    evaluate check_01e10a361e8c_72 f = .opposed ↔ Opposed check_01e10a361e8c_72 f :=
  opposed_iff _ _
example : probes check_01e10a361e8c_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第八条（节选）　经营期满需要继续经营的，应当在期限届满前三十日内重新提出申请。
条件义务
-/
def check_054a00526d21_8 : Clause := .duty "经营期满需要继续经营的" "" "在期限届满前三十日内重新提出申请"
theorem rule_054a00526d21_8 (f : Key → Fact) :
    evaluate check_054a00526d21_8 f = .opposed ↔ Opposed check_054a00526d21_8 f :=
  opposed_iff _ _
example : probes check_054a00526d21_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第二十七条（节选）　私人小客车提供合乘服务的，应当符合国家和本市的有关规定。
条件义务
-/
def check_054a00526d21_27 : Clause := .duty "私人小客车提供合乘服务的" "" "符合国家和本市的有关规定"
theorem rule_054a00526d21_27 (f : Key → Fact) :
    evaluate check_054a00526d21_27 f = .opposed ↔ Opposed check_054a00526d21_27 f :=
  opposed_iff _ _
example : probes check_054a00526d21_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第四十七条（节选）　利用租赁汽车从事道路运输经营的，汽车租赁经营者应当变更汽车使用性质。
条件义务
-/
def check_054a00526d21_47 : Clause := .duty "利用租赁汽车从事道路运输经营的" "汽车租赁经营者" "变更汽车使用性质"
theorem rule_054a00526d21_47 (f : Key → Fact) :
    evaluate check_054a00526d21_47 f = .opposed ↔ Opposed check_054a00526d21_47 f :=
  opposed_iff _ _
example : probes check_054a00526d21_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第四十八条（节选）　从事道路运输或者道路运输相关业务经营的，应当符合国家规定的条件。
条件义务
-/
def check_054a00526d21_48 : Clause := .duty "从事道路运输或者道路运输相关业务经营的" "" "符合国家规定的条件"
theorem rule_054a00526d21_48 (f : Key → Fact) :
    evaluate check_054a00526d21_48 f = .opposed ↔ Opposed check_054a00526d21_48 f :=
  opposed_iff _ _
example : probes check_054a00526d21_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第五十条（节选）　道路运输或者道路运输相关业务的经营者停业、歇业、分立、合并、迁移或者转让客、货运经营车辆的，应当依法向道路运输机构办理相关手续。
条件义务
-/
def check_054a00526d21_50 : Clause := .duty "道路运输或者道路运输相关业务的经营者停业、歇业、分立、合并、迁移或者转让客、货运经营车辆的" "" "依法向道路运输机构办理相关手续"
theorem rule_054a00526d21_50 (f : Key → Fact) :
    evaluate check_054a00526d21_50 f = .opposed ↔ Opposed check_054a00526d21_50 f :=
  opposed_iff _ _
example : probes check_054a00526d21_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第十八条（节选）　建设单位应当将信报箱工程纳入建设工程统一规划、设计、施工和验收，并与建设工程同时投入使用。
并列义务
-/
def check_579a902cfc87_18 : Clause := .both "建设单位" "将信报箱工程纳入建设工程统一规划、设计、施工和验收" "与建设工程同时投入使用"
theorem rule_579a902cfc87_18 (f : Key → Fact) :
    evaluate check_579a902cfc87_18 f = .opposed ↔ Opposed check_579a902cfc87_18 f :=
  opposed_iff _ _
example : probes check_579a902cfc87_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第二十条（节选）　未作出妥善安排的，不得征收。
条件禁止
-/
def check_579a902cfc87_20 : Clause := .ban "未作出妥善安排的" "" "征收"
theorem rule_579a902cfc87_20 (f : Key → Fact) :
    evaluate check_579a902cfc87_20 f = .opposed ↔ Opposed check_579a902cfc87_20 f :=
  opposed_iff _ _
example : probes check_579a902cfc87_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第三十八条（节选）　快递企业设立分支机构或者合并、分立的，应当依法向邮政管理部门备案。
条件义务
-/
def check_579a902cfc87_38 : Clause := .duty "快递企业设立分支机构或者合并、分立的" "" "依法向邮政管理部门备案"
theorem rule_579a902cfc87_38 (f : Key → Fact) :
    evaluate check_579a902cfc87_38 f = .opposed ↔ Opposed check_579a902cfc87_38 f :=
  opposed_iff _ _
example : probes check_579a902cfc87_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第十条（节选）　对不属于本部门职责的，应当及时移送有关部门处理。
条件义务
-/
def check_a86ce9b2de09_10 : Clause := .duty "对不属于本部门职责的" "" "及时移送有关部门处理"
theorem rule_a86ce9b2de09_10 (f : Key → Fact) :
    evaluate check_a86ce9b2de09_10 f = .opposed ↔ Opposed check_a86ce9b2de09_10 f :=
  opposed_iff _ _
example : probes check_a86ce9b2de09_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第二十七条（节选）　驾驶机动车通过铁路道口、上跨铁路桥梁、公铁并行路段或者下穿铁路桥梁、涵洞的，应当遵守限载、限速、限高、限宽、限长等规定。
条件义务
-/
def check_a86ce9b2de09_27 : Clause := .duty "驾驶机动车通过铁路道口、上跨铁路桥梁、公铁并行路段或者下穿铁路桥梁、涵洞的" "" "遵守限载、限速、限高、限宽、限长等规定"
theorem rule_a86ce9b2de09_27 (f : Key → Fact) :
    evaluate check_a86ce9b2de09_27 f = .opposed ↔ Opposed check_a86ce9b2de09_27 f :=
  opposed_iff _ _
example : probes check_a86ce9b2de09_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第十八条（节选）　监督检查中发现问题的，应当及时处理或者责成有关部门和单位限期处理。
条件义务
-/
def check_fc6ab9ce9327_18 : Clause := .duty "监督检查中发现问题的" "" "及时处理或者责成有关部门和单位限期处理"
theorem rule_fc6ab9ce9327_18 (f : Key → Fact) :
    evaluate check_fc6ab9ce9327_18 f = .opposed ↔ Opposed check_fc6ab9ce9327_18 f :=
  opposed_iff _ _
example : probes check_fc6ab9ce9327_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第三十五条（节选）　取土、占地、砍伐林木的，应当依法向有关部门补办手续。
条件义务
-/
def check_fc6ab9ce9327_35 : Clause := .duty "取土、占地、砍伐林木的" "" "依法向有关部门补办手续"
theorem rule_fc6ab9ce9327_35 (f : Key → Fact) :
    evaluate check_fc6ab9ce9327_35 f = .opposed ↔ Opposed check_fc6ab9ce9327_35 f :=
  opposed_iff _ _
example : probes check_fc6ab9ce9327_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第四十条（节选）　气象、水文等部门应当加强对当地灾害性天气的监测和预报，并将结果及时报送有关防汛抗旱指挥机构。
并列义务
-/
def check_fc6ab9ce9327_40 : Clause := .both "气象、水文等部门" "加强对当地灾害性天气的监测和预报" "将结果及时报送有关防汛抗旱指挥机构"
theorem rule_fc6ab9ce9327_40 (f : Key → Fact) :
    evaluate check_fc6ab9ce9327_40 f = .opposed ↔ Opposed check_fc6ab9ce9327_40 f :=
  opposed_iff _ _
example : probes check_fc6ab9ce9327_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第十条（节选）　工会主要负责人因故不能担任首席代表的，应当书面委托本方其他协商代表担任。
条件义务
-/
def check_eb6d09f35f2d_10 : Clause := .duty "工会主要负责人因故不能担任首席代表的" "" "书面委托本方其他协商代表担任"
theorem rule_eb6d09f35f2d_10 (f : Key → Fact) :
    evaluate check_eb6d09f35f2d_10 f = .opposed ↔ Opposed check_eb6d09f35f2d_10 f :=
  opposed_iff _ _
example : probes check_eb6d09f35f2d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第三十条（节选）　人力资源和社会保障行政部门应当将用人单位建立集体协商制度和履行集体合同的情况列入用人单位劳动保障守法诚信档案，并定期公布。
并列义务
-/
def check_eb6d09f35f2d_30 : Clause := .both "人力资源和社会保障行政部门" "将用人单位建立集体协商制度和履行集体合同的情况列入用人单位劳动保障守法诚信档案" "定期公布"
theorem rule_eb6d09f35f2d_30 (f : Key → Fact) :
    evaluate check_eb6d09f35f2d_30 f = .opposed ↔ Opposed check_eb6d09f35f2d_30 f :=
  opposed_iff _ _
example : probes check_eb6d09f35f2d_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第十七条（节选）　确需申报的，应当简化申报材料、压缩审核时限。
条件义务
-/
def check_ea51b41c1ea1_17 : Clause := .duty "确需申报的" "" "简化申报材料、压缩审核时限"
theorem rule_ea51b41c1ea1_17 (f : Key → Fact) :
    evaluate check_ea51b41c1ea1_17 f = .opposed ↔ Opposed check_ea51b41c1ea1_17 f :=
  opposed_iff _ _
example : probes check_ea51b41c1ea1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第十二条（节选）　申请主体为非申请项目传承人的，应当获得申请项目传承人的授权。
条件义务
-/
def check_004e049e1fa0_12 : Clause := .duty "申请主体为非申请项目传承人的" "" "获得申请项目传承人的授权"
theorem rule_004e049e1fa0_12 (f : Key → Fact) :
    evaluate check_004e049e1fa0_12 f = .opposed ↔ Opposed check_004e049e1fa0_12 f :=
  opposed_iff _ _
example : probes check_004e049e1fa0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第十九条（节选）　携带非物质文化遗产珍贵资料文献、实物出境的，应当遵守国家有关规定。
条件义务
-/
def check_004e049e1fa0_19 : Clause := .duty "携带非物质文化遗产珍贵资料文献、实物出境的" "" "遵守国家有关规定"
theorem rule_004e049e1fa0_19 (f : Key → Fact) :
    evaluate check_004e049e1fa0_19 f = .opposed ↔ Opposed check_004e049e1fa0_19 f :=
  opposed_iff _ _
example : probes check_004e049e1fa0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第二十二条（节选）　推荐代表性传承人的，应当征得被推荐人的书面同意。
条件义务
-/
def check_004e049e1fa0_22 : Clause := .duty "推荐代表性传承人的" "" "征得被推荐人的书面同意"
theorem rule_004e049e1fa0_22 (f : Key → Fact) :
    evaluate check_004e049e1fa0_22 f = .opposed ↔ Opposed check_004e049e1fa0_22 f :=
  opposed_iff _ _
example : probes check_004e049e1fa0_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第十一条（节选）　市、区县（自治县）政府应当遵循统筹兼顾、勤俭节约、量入为出、收支平衡和讲求绩效的原则编制预算，并建立跨年度预算平衡机制。
并列义务
-/
def check_cba3fcc5f6a4_11 : Clause := .both "市、区县（自治县）政府" "遵循统筹兼顾、勤俭节约、量入为出、收支平衡和讲求绩效的原则编制预算" "建立跨年度预算平衡机制"
theorem rule_cba3fcc5f6a4_11 (f : Key → Fact) :
    evaluate check_cba3fcc5f6a4_11 f = .opposed ↔ Opposed check_cba3fcc5f6a4_11 f :=
  opposed_iff _ _
example : probes check_cba3fcc5f6a4_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第十四条（节选）　市、区县（自治县）政府财政部门应当认真研究，并将采纳情况反馈本级人大财经委、人大常委会预算工委。
并列义务
-/
def check_cba3fcc5f6a4_14 : Clause := .both "市、区县（自治县）政府财政部门" "认真研究" "将采纳情况反馈本级人大财经委、人大常委会预算工委"
theorem rule_cba3fcc5f6a4_14 (f : Key → Fact) :
    evaluate check_cba3fcc5f6a4_14 f = .opposed ↔ Opposed check_cba3fcc5f6a4_14 f :=
  opposed_iff _ _
example : probes check_cba3fcc5f6a4_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第二十条（节选）　经营者对难以判明是否是未成年人的，应当要求其出示身份证件。
条件义务
-/
def check_da9d7d22325c_20 : Clause := .duty "经营者对难以判明是否是未成年人的" "" "要求其出示身份证件"
theorem rule_da9d7d22325c_20 (f : Key → Fact) :
    evaluate check_da9d7d22325c_20 f = .opposed ↔ Opposed check_da9d7d22325c_20 f :=
  opposed_iff _ _
example : probes check_da9d7d22325c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第二十四条（节选）　父母或者其他监护人发现未成年人有不良行为的，应当及时制止并加强管教。
条件义务
-/
def check_da9d7d22325c_24 : Clause := .duty "父母或者其他监护人发现未成年人有不良行为的" "" "及时制止并加强管教"
theorem rule_da9d7d22325c_24 (f : Key → Fact) :
    evaluate check_da9d7d22325c_24 f = .opposed ↔ Opposed check_da9d7d22325c_24 f :=
  opposed_iff _ _
example : probes check_da9d7d22325c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第十四条（节选）　因设立风景名胜区对有关单位或个人生产生活造成影响的，当地区县（自治县）人民政府应当妥善处置。
条件义务
-/
def check_582f013a7e63_14 : Clause := .duty "因设立风景名胜区对有关单位或个人生产生活造成影响的" "当地区县（自治县）人民政府" "妥善处置"
theorem rule_582f013a7e63_14 (f : Key → Fact) :
    evaluate check_582f013a7e63_14 f = .opposed ↔ Opposed check_582f013a7e63_14 f :=
  opposed_iff _ _
example : probes check_582f013a7e63_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第二十一条（节选）　确需修改的，应当依法进行。
条件义务
-/
def check_582f013a7e63_21 : Clause := .duty "确需修改的" "" "依法进行"
theorem rule_582f013a7e63_21 (f : Key → Fact) :
    evaluate check_582f013a7e63_21 f = .opposed ↔ Opposed check_582f013a7e63_21 f :=
  opposed_iff _ _
example : probes check_582f013a7e63_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第三十三条（节选）　家庭集体宴席服务活动经营者承接一百人以上家庭集体宴席服务的，应当在宴席举办前向宴席举办地区县（自治县）食品药品监督管理部门报告。
条件义务
-/
def check_979be1d2888f_33 : Clause := .duty "家庭集体宴席服务活动经营者承接一百人以上家庭集体宴席服务的" "" "在宴席举办前向宴席举办地区县（自治县）食品药品监督管理部门报告"
theorem rule_979be1d2888f_33 (f : Key → Fact) :
    evaluate check_979be1d2888f_33 f = .opposed ↔ Opposed check_979be1d2888f_33 f :=
  opposed_iff _ _
example : probes check_979be1d2888f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
