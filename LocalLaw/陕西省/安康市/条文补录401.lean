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

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第十八条（节选）　诉求工单涉及多个承办单位的，12345热线管理机构应当组织有关部门协商确定主办单位和协办单位。
条件义务
-/
def check_59eb8441898c_18 : Clause := .duty "诉求工单涉及多个承办单位的" "12345热线管理机构" "组织有关部门协商确定主办单位和协办单位"
theorem rule_59eb8441898c_18 (f : Key → Fact) :
    evaluate check_59eb8441898c_18 f = .opposed ↔ Opposed check_59eb8441898c_18 f :=
  opposed_iff _ _
example : probes check_59eb8441898c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第三十二条（节选）　劳动教育实践基地有调整的，应当及时更新和公布。
条件义务
-/
def check_5861900f2674_32 : Clause := .duty "劳动教育实践基地有调整的" "" "及时更新和公布"
theorem rule_5861900f2674_32 (f : Key → Fact) :
    evaluate check_5861900f2674_32 f = .opposed ↔ Opposed check_5861900f2674_32 f :=
  opposed_iff _ _
example : probes check_5861900f2674_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第二十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_3ecba978946f_23 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_3ecba978946f_23 (f : Key → Fact) :
    evaluate check_3ecba978946f_23 f = .opposed ↔ Opposed check_3ecba978946f_23 f :=
  opposed_iff _ _
example : probes check_3ecba978946f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第二十九条（节选）　对意见没有采纳的，应当向常务委员会组成人员和有关方面作出说明。
条件义务
-/
def check_3ecba978946f_29 : Clause := .duty "对意见没有采纳的" "" "向常务委员会组成人员和有关方面作出说明"
theorem rule_3ecba978946f_29 (f : Key → Fact) :
    evaluate check_3ecba978946f_29 f = .opposed ↔ Opposed check_3ecba978946f_29 f :=
  opposed_iff _ _
example : probes check_3ecba978946f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第四十条（节选）　市人民代表大会常务委员会报请批准的地方性法规与省人民政府规章相关规定不一致的，应当予以说明。
条件义务
-/
def check_3ecba978946f_40 : Clause := .duty "市人民代表大会常务委员会报请批准的地方性法规与省人民政府规章相关规定不一致的" "" "予以说明"
theorem rule_3ecba978946f_40 (f : Key → Fact) :
    evaluate check_3ecba978946f_40 f = .opposed ↔ Opposed check_3ecba978946f_40 f :=
  opposed_iff _ _
example : probes check_3ecba978946f_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第六十条（节选）　市人民政府或者有关部门未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_3ecba978946f_60 : Clause := .duty "市人民政府或者有关部门未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_3ecba978946f_60 (f : Key → Fact) :
    evaluate check_3ecba978946f_60 f = .opposed ↔ Opposed check_3ecba978946f_60 f :=
  opposed_iff _ _
example : probes check_3ecba978946f_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第十七条（节选）　特许经营合同、委托运营合同涉及污染物削减和污水处理运营服务费的，住房和城乡建设主管部门应当征求生态环境主管部门、价格主管部门的意见。
条件义务
-/
def check_9aef9bf942a0_17 : Clause := .duty "特许经营合同、委托运营合同涉及污染物削减和污水处理运营服务费的" "住房和城乡建设主管部门" "征求生态环境主管部门、价格主管部门的意见"
theorem rule_9aef9bf942a0_17 (f : Key → Fact) :
    evaluate check_9aef9bf942a0_17 f = .opposed ↔ Opposed check_9aef9bf942a0_17 f :=
  opposed_iff _ _
example : probes check_9aef9bf942a0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第三十八条（节选）　住房和城乡建设主管部门终止与城市污水处理设施维护运营单位签订的维护运营合同的，应当采取必要措施保障城市污水处理设施的安全运行。
条件义务
-/
def check_9aef9bf942a0_38 : Clause := .duty "住房和城乡建设主管部门终止与城市污水处理设施维护运营单位签订的维护运营合同的" "" "采取必要措施保障城市污水处理设施的安全运行"
theorem rule_9aef9bf942a0_38 (f : Key → Fact) :
    evaluate check_9aef9bf942a0_38 f = .opposed ↔ Opposed check_9aef9bf942a0_38 f :=
  opposed_iff _ _
example : probes check_9aef9bf942a0_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第二十二条（节选）　其他单位和个人发现犬只染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_8bed1bcc9ebe_22 : Clause := .duty "其他单位和个人发现犬只染疫或者疑似染疫的" "" "及时报告"
theorem rule_8bed1bcc9ebe_22 (f : Key → Fact) :
    evaluate check_8bed1bcc9ebe_22 f = .opposed ↔ Opposed check_8bed1bcc9ebe_22 f :=
  opposed_iff _ _
example : probes check_8bed1bcc9ebe_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第十三条（节选）　转让大型户外广告设施的，转让人与受让人应当共同到县（市、区）城市管理行政主管部门办理变更审批手续。
条件义务
-/
def check_551502af1f56_13 : Clause := .duty "转让大型户外广告设施的" "转让人与受让人" "共同到县（市、区）城市管理行政主管部门办理变更审批手续"
theorem rule_551502af1f56_13 (f : Key → Fact) :
    evaluate check_551502af1f56_13 f = .opposed ↔ Opposed check_551502af1f56_13 f :=
  opposed_iff _ _
example : probes check_551502af1f56_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第十六条（节选）　利用市政设施、公共场地（所）、公共空间等市政公共资源设置商业户外广告设施的，应当通过招标、拍卖或者其他公开竞争方式取得使用权。
条件义务
-/
def check_551502af1f56_16 : Clause := .duty "利用市政设施、公共场地（所）、公共空间等市政公共资源设置商业户外广告设施的" "" "通过招标、拍卖或者其他公开竞争方式取得使用权"
theorem rule_551502af1f56_16 (f : Key → Fact) :
    evaluate check_551502af1f56_16 f = .opposed ↔ Opposed check_551502af1f56_16 f :=
  opposed_iff _ _
example : probes check_551502af1f56_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第二十条（节选）　向社会购买运营、维护和管理服务的，应当按照政府采购的程序、方式及其他要求选择停车场经营者。
条件义务
-/
def check_70263bde4585_20 : Clause := .duty "向社会购买运营、维护和管理服务的" "" "按照政府采购的程序、方式及其他要求选择停车场经营者"
theorem rule_70263bde4585_20 (f : Key → Fact) :
    evaluate check_70263bde4585_20 f = .opposed ↔ Opposed check_70263bde4585_20 f :=
  opposed_iff _ _
example : probes check_70263bde4585_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第十二条（节选）　市、县（市、区）生态环境主管部门应当将企业事业单位和其他生产经营者破坏水质的环境违法信息纳入环保诚信档案，并依法向社会公布违法者的名单。
并列义务
-/
def check_cd8b0bce80e4_12 : Clause := .both "市、县（市、区）生态环境主管部门" "将企业事业单位和其他生产经营者破坏水质的环境违法信息纳入环保诚信档案" "依法向社会公布违法者的名单"
theorem rule_cd8b0bce80e4_12 (f : Key → Fact) :
    evaluate check_cd8b0bce80e4_12 f = .opposed ↔ Opposed check_cd8b0bce80e4_12 f :=
  opposed_iff _ _
example : probes check_cd8b0bce80e4_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第十六条（节选）　市、县（市、区）林业行政主管部门应当将汉江干支流两岸直观坡面、湖库周边、饮用水水源保护区等重要生态区内的林地优先划入生态公益林保护范围，并向社会公布。
并列义务
-/
def check_cd8b0bce80e4_16 : Clause := .both "市、县（市、区）林业行政主管部门" "将汉江干支流两岸直观坡面、湖库周边、饮用水水源保护区等重要生态区内的林地优先划入生态公益林保护范围" "向社会公布"
theorem rule_cd8b0bce80e4_16 (f : Key → Fact) :
    evaluate check_cd8b0bce80e4_16 f = .opposed ↔ Opposed check_cd8b0bce80e4_16 f :=
  opposed_iff _ _
example : probes check_cd8b0bce80e4_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第二十条（节选）　对生物资源或者水域生态造成影响的，应当修建过鱼设施或者采取增殖放流等补救措施。
条件义务
-/
def check_cd8b0bce80e4_20 : Clause := .duty "对生物资源或者水域生态造成影响的" "" "修建过鱼设施或者采取增殖放流等补救措施"
theorem rule_cd8b0bce80e4_20 (f : Key → Fact) :
    evaluate check_cd8b0bce80e4_20 f = .opposed ↔ Opposed check_cd8b0bce80e4_20 f :=
  opposed_iff _ _
example : probes check_cd8b0bce80e4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第二十四条（节选）　未取得排污许可证的，不得排放污染物。
条件禁止
-/
def check_cd8b0bce80e4_24 : Clause := .ban "未取得排污许可证的" "" "排放污染物"
theorem rule_cd8b0bce80e4_24 (f : Key → Fact) :
    evaluate check_cd8b0bce80e4_24 f = .opposed ↔ Opposed check_cd8b0bce80e4_24 f :=
  opposed_iff _ _
example : probes check_cd8b0bce80e4_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第二十条（节选）　确实无法避免降低行洪和调蓄能力、缩小水域面积的，应当同时建设等效替代工程或者采取其他功能补救措施。
条件义务
-/
def check_37668a2b39dc_20 : Clause := .duty "确实无法避免降低行洪和调蓄能力、缩小水域面积的" "" "同时建设等效替代工程或者采取其他功能补救措施"
theorem rule_37668a2b39dc_20 (f : Key → Fact) :
    evaluate check_37668a2b39dc_20 f = .opposed ↔ Opposed check_37668a2b39dc_20 f :=
  opposed_iff _ _
example : probes check_37668a2b39dc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第三十条（节选）　河道采砂规划涉及航道、海事的，应当事先征求交通运输主管部门的意见。
条件义务
-/
def check_37668a2b39dc_30 : Clause := .duty "河道采砂规划涉及航道、海事的" "" "事先征求交通运输主管部门的意见"
theorem rule_37668a2b39dc_30 (f : Key → Fact) :
    evaluate check_37668a2b39dc_30 f = .opposed ↔ Opposed check_37668a2b39dc_30 f :=
  opposed_iff _ _
example : probes check_37668a2b39dc_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第十五条（节选）　建设单位应当在房屋销售时将临时管理规约向房屋买受人明示，并予以说明。
并列义务
-/
def check_653562bb8a03_15 : Clause := .both "建设单位" "在房屋销售时将临时管理规约向房屋买受人明示" "予以说明"
theorem rule_653562bb8a03_15 (f : Key → Fact) :
    evaluate check_653562bb8a03_15 f = .opposed ↔ Opposed check_653562bb8a03_15 f :=
  opposed_iff _ _
example : probes check_653562bb8a03_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第五十六条（节选）　业主对公示内容有异议的，物业服务人应当及时答复。
条件义务
-/
def check_653562bb8a03_56 : Clause := .duty "业主对公示内容有异议的" "物业服务人" "及时答复"
theorem rule_653562bb8a03_56 (f : Key → Fact) :
    evaluate check_653562bb8a03_56 f = .opposed ↔ Opposed check_653562bb8a03_56 f :=
  opposed_iff _ _
example : probes check_653562bb8a03_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第六十九条（节选）　业主违反房屋装饰装修规定、管理规约（临时管理规约）的，物业服务人应当予以制止。
条件义务
-/
def check_653562bb8a03_69 : Clause := .duty "业主违反房屋装饰装修规定、管理规约（临时管理规约）的" "物业服务人" "予以制止"
theorem rule_653562bb8a03_69 (f : Key → Fact) :
    evaluate check_653562bb8a03_69 f = .opposed ↔ Opposed check_653562bb8a03_69 f :=
  opposed_iff _ _
example : probes check_653562bb8a03_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第七十二条（节选）　执行公务的军队、武警、公安、消防、抢险、救护、环卫等特种车辆临时进入物业服务区域内停放的，不得收取费用。
条件禁止
-/
def check_653562bb8a03_72 : Clause := .ban "执行公务的军队、武警、公安、消防、抢险、救护、环卫等特种车辆临时进入物业服务区域内停放的" "" "收取费用"
theorem rule_653562bb8a03_72 (f : Key → Fact) :
    evaluate check_653562bb8a03_72 f = .opposed ↔ Opposed check_653562bb8a03_72 f :=
  opposed_iff _ _
example : probes check_653562bb8a03_72 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
