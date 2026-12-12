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

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第二十一条（节选）　造成消费者的财物损坏或者丢失的，应当依法承担赔偿责任。
条件义务
-/
def check_4b7ae1f89117_21 : Clause := .duty "造成消费者的财物损坏或者丢失的" "" "依法承担赔偿责任"
theorem rule_4b7ae1f89117_21 (f : Key → Fact) :
    evaluate check_4b7ae1f89117_21 f = .opposed ↔ Opposed check_4b7ae1f89117_21 f :=
  opposed_iff _ _
example : probes check_4b7ae1f89117_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第二十三条（节选）　违者给消费者造成损失的，应当依法承担赔偿责任。
条件义务
-/
def check_4b7ae1f89117_23 : Clause := .duty "违者给消费者造成损失的" "" "依法承担赔偿责任"
theorem rule_4b7ae1f89117_23 (f : Key → Fact) :
    evaluate check_4b7ae1f89117_23 f = .opposed ↔ Opposed check_4b7ae1f89117_23 f :=
  opposed_iff _ _
example : probes check_4b7ae1f89117_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第二十六条（节选）　因所供电、水、气的质量不合格而造成消费者财产损失和人身损害的，应当依法承担赔偿责任。
条件义务
-/
def check_4b7ae1f89117_26 : Clause := .duty "因所供电、水、气的质量不合格而造成消费者财产损失和人身损害的" "" "依法承担赔偿责任"
theorem rule_4b7ae1f89117_26 (f : Key → Fact) :
    evaluate check_4b7ae1f89117_26 f = .opposed ↔ Opposed check_4b7ae1f89117_26 f :=
  opposed_iff _ _
example : probes check_4b7ae1f89117_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第十一条（节选）　建筑物或者场所出租使用的，出租人应当确保出租的建筑物或者场所符合消防安全条件。
条件义务
-/
def check_376e2d9f083a_11 : Clause := .duty "建筑物或者场所出租使用的" "出租人" "确保出租的建筑物或者场所符合消防安全条件"
theorem rule_376e2d9f083a_11 (f : Key → Fact) :
    evaluate check_376e2d9f083a_11 f = .opposed ↔ Opposed check_376e2d9f083a_11 f :=
  opposed_iff _ _
example : probes check_376e2d9f083a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第十三条（节选）　经检测检验不符合要求的，矿山企业必须立即处理。
条件义务
-/
def check_0450a1482a92_13 : Clause := .duty "经检测检验不符合要求的" "矿山企业" "立即处理"
theorem rule_0450a1482a92_13 (f : Key → Fact) :
    evaluate check_0450a1482a92_13 f = .opposed ↔ Opposed check_0450a1482a92_13 f :=
  opposed_iff _ _
example : probes check_0450a1482a92_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第十八条（节选）　未经检定合格的，不得销售。
条件禁止
-/
def check_ee598fe0c04e_18 : Clause := .ban "未经检定合格的" "" "销售"
theorem rule_ee598fe0c04e_18 (f : Key → Fact) :
    evaluate check_ee598fe0c04e_18 f = .opposed ↔ Opposed check_ee598fe0c04e_18 f :=
  opposed_iff _ _
example : probes check_ee598fe0c04e_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第十九条（节选）　强制检定的工作计量器具检定合格的，法定计量检定机构应当在计量器具上加贴检定合格标志。
条件义务
-/
def check_ee598fe0c04e_19 : Clause := .duty "强制检定的工作计量器具检定合格的" "法定计量检定机构" "在计量器具上加贴检定合格标志"
theorem rule_ee598fe0c04e_19 (f : Key → Fact) :
    evaluate check_ee598fe0c04e_19 f = .opposed ↔ Opposed check_ee598fe0c04e_19 f :=
  opposed_iff _ _
example : probes check_ee598fe0c04e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第二十条（节选）　水表、电能表、燃气表、热量计未经检定或者检定不合格的，不得安装使用。
条件禁止
-/
def check_ee598fe0c04e_20 : Clause := .ban "水表、电能表、燃气表、热量计未经检定或者检定不合格的" "" "安装使用"
theorem rule_ee598fe0c04e_20 (f : Key → Fact) :
    evaluate check_ee598fe0c04e_20 f = .opposed ↔ Opposed check_ee598fe0c04e_20 f :=
  opposed_iff _ _
example : probes check_ee598fe0c04e_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第二十八条（节选）　实施规划纲要需要扩大县级人民政府和镇人民政府市场监管、社会管理、公共服务方面的行政管理职权的，应当坚持科学发展、权责统一、分类指导的原则。
条件义务
-/
def check_7ac62ae1d96d_28 : Clause := .duty "实施规划纲要需要扩大县级人民政府和镇人民政府市场监管、社会管理、公共服务方面的行政管理职权的" "" "坚持科学发展、权责统一、分类指导的原则"
theorem rule_7ac62ae1d96d_28 (f : Key → Fact) :
    evaluate check_7ac62ae1d96d_28 f = .opposed ↔ Opposed check_7ac62ae1d96d_28 f :=
  opposed_iff _ _
example : probes check_7ac62ae1d96d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第十七条（节选）　未成年人的父母因外出务工或者其他原因不能与未成年人在一起生活、依法委托他人代为照护未成年人的，应当将委托照护情况、外出地点及联系方式告知就读学校、幼儿园和未成年人住所地的居民委员会、村民委员会。
条件义务
-/
def check_b7f049e921a7_17 : Clause := .duty "未成年人的父母因外出务工或者其他原因不能与未成年人在一起生活、依法委托他人代为照护未成年人的" "" "将委托照护情况、外出地点及联系方式告知就读学校、幼儿园和未成年人住所地的居民委员会、村民委员会"
theorem rule_b7f049e921a7_17 (f : Key → Fact) :
    evaluate check_b7f049e921a7_17 f = .opposed ↔ Opposed check_b7f049e921a7_17 f :=
  opposed_iff _ _
example : probes check_b7f049e921a7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第二十四条（节选）　因封山育林给商品林地经营使用权人造成经济损失的，应当参照生态公益林效益补偿有关规定予以补偿。
条件义务
-/
def check_5507fd7bc510_24 : Clause := .duty "因封山育林给商品林地经营使用权人造成经济损失的" "" "参照生态公益林效益补偿有关规定予以补偿"
theorem rule_5507fd7bc510_24 (f : Key → Fact) :
    evaluate check_5507fd7bc510_24 f = .opposed ↔ Opposed check_5507fd7bc510_24 f :=
  opposed_iff _ _
example : probes check_5507fd7bc510_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第二十一条（节选）　不再作为岭南中药材良种繁育基地的，应当报省人民政府批准。
条件义务
-/
def check_9a527fc6e3f4_21 : Clause := .duty "不再作为岭南中药材良种繁育基地的" "" "报省人民政府批准"
theorem rule_9a527fc6e3f4_21 (f : Key → Fact) :
    evaluate check_9a527fc6e3f4_21 f = .opposed ↔ Opposed check_9a527fc6e3f4_21 f :=
  opposed_iff _ _
example : probes check_9a527fc6e3f4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第四十四条（节选）　向境外转让濒危野生的岭南中药材培育技术的，应当按照国家有关保密的规定办理。
条件义务
-/
def check_9a527fc6e3f4_44 : Clause := .duty "向境外转让濒危野生的岭南中药材培育技术的" "" "按照国家有关保密的规定办理"
theorem rule_9a527fc6e3f4_44 (f : Key → Fact) :
    evaluate check_9a527fc6e3f4_44 f = .opposed ↔ Opposed check_9a527fc6e3f4_44 f :=
  opposed_iff _ _
example : probes check_9a527fc6e3f4_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第三十六条（节选）　被宣告死亡后重新出现的，应当退还已发的供养亲属抚恤金和一次性工亡补助金。
条件义务
-/
def check_bc79c915c2e6_36 : Clause := .duty "被宣告死亡后重新出现的" "" "退还已发的供养亲属抚恤金和一次性工亡补助金"
theorem rule_bc79c915c2e6_36 (f : Key → Fact) :
    evaluate check_bc79c915c2e6_36 f = .opposed ↔ Opposed check_bc79c915c2e6_36 f :=
  opposed_iff _ _
example : probes check_bc79c915c2e6_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第十条（节选）　提出申请的，应当提交品种和技艺的形成历史、艺术风格、主要原材料、工艺流程、技术特点等材料。
条件义务
-/
def check_b2616f76cfd7_10 : Clause := .duty "提出申请的" "" "提交品种和技艺的形成历史、艺术风格、主要原材料、工艺流程、技术特点等材料"
theorem rule_b2616f76cfd7_10 (f : Key → Fact) :
    evaluate check_b2616f76cfd7_10 f = .opposed ↔ Opposed check_b2616f76cfd7_10 f :=
  opposed_iff _ _
example : probes check_b2616f76cfd7_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第二十一条（节选）　工艺美术研发、生产单位应当建立健全工艺美术技艺保密制度，并依法与有关人员签订保密协议。
并列义务
-/
def check_b2616f76cfd7_21 : Clause := .both "工艺美术研发、生产单位" "建立健全工艺美术技艺保密制度" "依法与有关人员签订保密协议"
theorem rule_b2616f76cfd7_21 (f : Key → Fact) :
    evaluate check_b2616f76cfd7_21 f = .opposed ↔ Opposed check_b2616f76cfd7_21 f :=
  opposed_iff _ _
example : probes check_b2616f76cfd7_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第二十四条（节选）　院校与工艺美术企业、工艺美术大师工作室、产业园区建立工艺美术人才培育基地、产学研合作基地的，工艺美术主管部门应当鼓励引导。
条件义务
-/
def check_b2616f76cfd7_24 : Clause := .duty "院校与工艺美术企业、工艺美术大师工作室、产业园区建立工艺美术人才培育基地、产学研合作基地的" "工艺美术主管部门" "鼓励引导"
theorem rule_b2616f76cfd7_24 (f : Key → Fact) :
    evaluate check_b2616f76cfd7_24 f = .opposed ↔ Opposed check_b2616f76cfd7_24 f :=
  opposed_iff _ _
example : probes check_b2616f76cfd7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第三条（节选）　县级以上人民政府应当定期公布劳动力市场工资指导价位和工资指导线，并为用人单位和劳动者提供指导和服务。
并列义务
-/
def check_f9550d03b971_3 : Clause := .both "县级以上人民政府" "定期公布劳动力市场工资指导价位和工资指导线" "为用人单位和劳动者提供指导和服务"
theorem rule_f9550d03b971_3 (f : Key → Fact) :
    evaluate check_f9550d03b971_3 f = .opposed ↔ Opposed check_f9550d03b971_3 f :=
  opposed_iff _ _
example : probes check_f9550d03b971_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第十三条（节选）　用人单位与劳动者依法终止或者解除劳动关系的，应当在终止或者解除劳动关系当日结清并一次性支付劳动者工资。
条件义务
-/
def check_f9550d03b971_13 : Clause := .duty "用人单位与劳动者依法终止或者解除劳动关系的" "" "在终止或者解除劳动关系当日结清并一次性支付劳动者工资"
theorem rule_f9550d03b971_13 (f : Key → Fact) :
    evaluate check_f9550d03b971_13 f = .opposed ↔ Opposed check_f9550d03b971_13 f :=
  opposed_iff _ _
example : probes check_f9550d03b971_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第五十条（节选）　有关行为涉嫌犯罪的，人力资源社会保障部门应当依法向公安机关移送案件。
条件义务
-/
def check_f9550d03b971_50 : Clause := .duty "有关行为涉嫌犯罪的" "人力资源社会保障部门" "依法向公安机关移送案件"
theorem rule_f9550d03b971_50 (f : Key → Fact) :
    evaluate check_f9550d03b971_50 f = .opposed ↔ Opposed check_f9550d03b971_50 f :=
  opposed_iff _ _
example : probes check_f9550d03b971_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第五十三条（节选）　用人单位连续拖欠或者克扣劳动者工资二个月以上或者情节特别严重的，人力资源社会保障部门应当责令其改正并作出行政处理决定。
条件义务
-/
def check_f9550d03b971_53 : Clause := .duty "用人单位连续拖欠或者克扣劳动者工资二个月以上或者情节特别严重的" "人力资源社会保障部门" "责令其改正并作出行政处理决定"
theorem rule_f9550d03b971_53 (f : Key → Fact) :
    evaluate check_f9550d03b971_53 f = .opposed ↔ Opposed check_f9550d03b971_53 f :=
  opposed_iff _ _
example : probes check_f9550d03b971_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第六十三条（节选）　劳动者与用人单位因工资支付数额发生争议的，应当按照劳动争议处理规定处理。
条件义务
-/
def check_f9550d03b971_63 : Clause := .duty "劳动者与用人单位因工资支付数额发生争议的" "" "按照劳动争议处理规定处理"
theorem rule_f9550d03b971_63 (f : Key → Fact) :
    evaluate check_f9550d03b971_63 f = .opposed ↔ Opposed check_f9550d03b971_63 f :=
  opposed_iff _ _
example : probes check_f9550d03b971_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第十八条（节选）　行政许可前置环节确需技术审查、评估、鉴证、公证、信用评级、咨询等有偿中介服务的，应当有法律、法规或者国务院决定依据。
条件义务
-/
def check_4dc9ee201108_18 : Clause := .duty "行政许可前置环节确需技术审查、评估、鉴证、公证、信用评级、咨询等有偿中介服务的" "" "有法律、法规或者国务院决定依据"
theorem rule_4dc9ee201108_18 (f : Key → Fact) :
    evaluate check_4dc9ee201108_18 f = .opposed ↔ Opposed check_4dc9ee201108_18 f :=
  opposed_iff _ _
example : probes check_4dc9ee201108_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第三十四条（节选）　监管部门应当采取必要措施保护网络交易经营者提供的数据信息的安全，并对其中的个人信息、隐私和商业秘密严格保密。
并列义务
-/
def check_4dc9ee201108_34 : Clause := .both "监管部门" "采取必要措施保护网络交易经营者提供的数据信息的安全" "对其中的个人信息、隐私和商业秘密严格保密"
theorem rule_4dc9ee201108_34 (f : Key → Fact) :
    evaluate check_4dc9ee201108_34 f = .opposed ↔ Opposed check_4dc9ee201108_34 f :=
  opposed_iff _ _
example : probes check_4dc9ee201108_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文节选
第十二条（节选）　施工现场不具备条件的，应当采用罐装器具密闭运输至依法设置的建筑垃圾处置场所进行处置。
条件义务
-/
def check_c9fd52e585b6_12 : Clause := .duty "施工现场不具备条件的" "" "采用罐装器具密闭运输至依法设置的建筑垃圾处置场所进行处置"
theorem rule_c9fd52e585b6_12 (f : Key → Fact) :
    evaluate check_c9fd52e585b6_12 f = .opposed ↔ Opposed check_c9fd52e585b6_12 f :=
  opposed_iff _ _
example : probes check_c9fd52e585b6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文节选
第十八条（节选）　建筑垃圾消纳场达到设计容量或者因其他原因无法继续消纳的，运营单位应当在停止消纳三十日前书面报告所在地县级人民政府建筑垃圾主管部门。
条件义务
-/
def check_c9fd52e585b6_18 : Clause := .duty "建筑垃圾消纳场达到设计容量或者因其他原因无法继续消纳的" "运营单位" "在停止消纳三十日前书面报告所在地县级人民政府建筑垃圾主管部门"
theorem rule_c9fd52e585b6_18 (f : Key → Fact) :
    evaluate check_c9fd52e585b6_18 f = .opposed ↔ Opposed check_c9fd52e585b6_18 f :=
  opposed_iff _ _
example : probes check_c9fd52e585b6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第八条（节选）　建设工程勘察、设计单位应当按照国家规定申领相应等级的资质证书，并在其资质等级和业务范围内从事建设工程勘察、设计活动。
并列义务
-/
def check_7dc95508f848_8 : Clause := .both "建设工程勘察、设计单位" "按照国家规定申领相应等级的资质证书" "在其资质等级和业务范围内从事建设工程勘察、设计活动"
theorem rule_7dc95508f848_8 (f : Key → Fact) :
    evaluate check_7dc95508f848_8 f = .opposed ↔ Opposed check_7dc95508f848_8 f :=
  opposed_iff _ _
example : probes check_7dc95508f848_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第二十五条（节选）　在施工、监理过程中发现施工图设计文件有错漏的，应当及时向建设、设计单位提出。
条件义务
-/
def check_7dc95508f848_25 : Clause := .duty "在施工、监理过程中发现施工图设计文件有错漏的" "" "及时向建设、设计单位提出"
theorem rule_7dc95508f848_25 (f : Key → Fact) :
    evaluate check_7dc95508f848_25 f = .opposed ↔ Opposed check_7dc95508f848_25 f :=
  opposed_iff _ _
example : probes check_7dc95508f848_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第十九条（节选）　对技术标准规定进行抽样复试的，应当进行抽样复试。
条件义务
-/
def check_fd2496bc8ea2_19 : Clause := .duty "对技术标准规定进行抽样复试的" "" "进行抽样复试"
theorem rule_fd2496bc8ea2_19 (f : Key → Fact) :
    evaluate check_fd2496bc8ea2_19 f = .opposed ↔ Opposed check_fd2496bc8ea2_19 f :=
  opposed_iff _ _
example : probes check_fd2496bc8ea2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第三十九条（节选）　县级以上人民政府住房城乡建设、交通运输、水行政等主管部门应当建立工程质量信用档案，并向社会公布相关信息。
并列义务
-/
def check_fd2496bc8ea2_39 : Clause := .both "县级以上人民政府住房城乡建设、交通运输、水行政等主管部门" "建立工程质量信用档案" "向社会公布相关信息"
theorem rule_fd2496bc8ea2_39 (f : Key → Fact) :
    evaluate check_fd2496bc8ea2_39 f = .opposed ↔ Opposed check_fd2496bc8ea2_39 f :=
  opposed_iff _ _
example : probes check_fd2496bc8ea2_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第四十一条（节选）　建设工程质量责任主体和有关单位注册所在地不在本省行政区域的，省住房城乡建设、交通运输、水行政等主管部门应当将该单位的违法记录通知其注册所在地省、自治区、直辖市住房城乡建设、交通运输、水行政等主管部门。
条件义务
-/
def check_fd2496bc8ea2_41 : Clause := .duty "建设工程质量责任主体和有关单位注册所在地不在本省行政区域的" "省住房城乡建设、交通运输、水行政等主管部门" "将该单位的违法记录通知其注册所在地省、自治区、直辖市住房城乡建设、交通运输、水行政等主管部门"
theorem rule_fd2496bc8ea2_41 (f : Key → Fact) :
    evaluate check_fd2496bc8ea2_41 f = .opposed ↔ Opposed check_fd2496bc8ea2_41 f :=
  opposed_iff _ _
example : probes check_fd2496bc8ea2_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省建设工程项目使用袋装水泥和现场搅拌混凝土行政许可规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d83e775d
原文节选
第七条（节选）　因第五条许可的情形之一发生变化的，主管机构应当终止许可。
条件义务
-/
def check_5213b25b3178_7 : Clause := .duty "因第五条许可的情形之一发生变化的" "主管机构" "终止许可"
theorem rule_5213b25b3178_7 (f : Key → Fact) :
    evaluate check_5213b25b3178_7 f = .opposed ↔ Opposed check_5213b25b3178_7 f :=
  opposed_iff _ _
example : probes check_5213b25b3178_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第十八条（节选）　本人自愿应征并且符合优先征集条件的，应当按照国家和省的规定优先批准服现役。
条件义务
-/
def check_6d95c28e5955_18 : Clause := .duty "本人自愿应征并且符合优先征集条件的" "" "按照国家和省的规定优先批准服现役"
theorem rule_6d95c28e5955_18 (f : Key → Fact) :
    evaluate check_6d95c28e5955_18 f = .opposed ↔ Opposed check_6d95c28e5955_18 f :=
  opposed_iff _ _
example : probes check_6d95c28e5955_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第十七条（节选）　成品油仓储经营企业应当验证所储存的成品油的合法来源和质量检验报告，并留存有关证明材料。
并列义务
-/
def check_c1cb9277218b_17 : Clause := .both "成品油仓储经营企业" "验证所储存的成品油的合法来源和质量检验报告" "留存有关证明材料"
theorem rule_c1cb9277218b_17 (f : Key → Fact) :
    evaluate check_c1cb9277218b_17 f = .opposed ↔ Opposed check_c1cb9277218b_17 f :=
  opposed_iff _ _
example : probes check_c1cb9277218b_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第十条（节选）　政务服务机构应当按照规定动态更新政务服务事项相关信息，并通过广东政务服务网及时向社会公开政务服务事项办事指南。
并列义务
-/
def check_dfc53b17879f_10 : Clause := .both "政务服务机构" "按照规定动态更新政务服务事项相关信息" "通过广东政务服务网及时向社会公开政务服务事项办事指南"
theorem rule_dfc53b17879f_10 (f : Key → Fact) :
    evaluate check_dfc53b17879f_10 f = .opposed ↔ Opposed check_dfc53b17879f_10 f :=
  opposed_iff _ _
example : probes check_dfc53b17879f_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第二十条（节选）　不能当场办结的，应当在政务服务事项办事指南载明的承诺办结时限内办结。
条件义务
-/
def check_dfc53b17879f_20 : Clause := .duty "不能当场办结的" "" "在政务服务事项办事指南载明的承诺办结时限内办结"
theorem rule_dfc53b17879f_20 (f : Key → Fact) :
    evaluate check_dfc53b17879f_20 f = .opposed ↔ Opposed check_dfc53b17879f_20 f :=
  opposed_iff _ _
example : probes check_dfc53b17879f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第二十四条（节选）　旅游主管部门、网信部门发现网络信息搜索结果含有虚假旅游经营信息的，应当依法处理。
条件义务
-/
def check_42272f657f0e_24 : Clause := .duty "旅游主管部门、网信部门发现网络信息搜索结果含有虚假旅游经营信息的" "" "依法处理"
theorem rule_42272f657f0e_24 (f : Key → Fact) :
    evaluate check_42272f657f0e_24 f = .opposed ↔ Opposed check_42272f657f0e_24 f :=
  opposed_iff _ _
example : probes check_42272f657f0e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第二十五条（节选）　县级以上人民政府应当依法组织编制旅游发展规划、旅游专项规划、跨区域规划以及与旅游业发展有关的规划，并做好旅游发展规划的实施性评估工作。
并列义务
-/
def check_42272f657f0e_25 : Clause := .both "县级以上人民政府" "依法组织编制旅游发展规划、旅游专项规划、跨区域规划以及与旅游业发展有关的规划" "做好旅游发展规划的实施性评估工作"
theorem rule_42272f657f0e_25 (f : Key → Fact) :
    evaluate check_42272f657f0e_25 f = .opposed ↔ Opposed check_42272f657f0e_25 f :=
  opposed_iff _ _
example : probes check_42272f657f0e_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第四十二条（节选）　高风险旅游项目经营者应当依法投保相关责任保险，并且提示旅游者投保人身意外伤害保险。
并列义务
-/
def check_42272f657f0e_42 : Clause := .both "高风险旅游项目经营者" "依法投保相关责任保险" "提示旅游者投保人身意外伤害保险"
theorem rule_42272f657f0e_42 (f : Key → Fact) :
    evaluate check_42272f657f0e_42 f = .opposed ↔ Opposed check_42272f657f0e_42 f :=
  opposed_iff _ _
example : probes check_42272f657f0e_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第二十六条（节选）　无线电主管部门应当设置无线电管理技术设施保护标识，并公布保护电话。
并列义务
-/
def check_ef99b9ac4dbb_26 : Clause := .both "无线电主管部门" "设置无线电管理技术设施保护标识" "公布保护电话"
theorem rule_ef99b9ac4dbb_26 (f : Key → Fact) :
    evaluate check_ef99b9ac4dbb_26 f = .opposed ↔ Opposed check_ef99b9ac4dbb_26 f :=
  opposed_iff _ _
example : probes check_ef99b9ac4dbb_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第三十一条（节选）　需要标明注意事项的，应当在显著位置标明。
条件义务
-/
def check_a2efe1393b67_31 : Clause := .duty "需要标明注意事项的" "" "在显著位置标明"
theorem rule_a2efe1393b67_31 (f : Key → Fact) :
    evaluate check_a2efe1393b67_31 f = .opposed ↔ Opposed check_a2efe1393b67_31 f :=
  opposed_iff _ _
example : probes check_a2efe1393b67_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第五十三条（节选）　学校应当明确接受和处理学生申诉的部门和程序，并予以公布。
并列义务
-/
def check_a2efe1393b67_53 : Clause := .both "学校" "明确接受和处理学生申诉的部门和程序" "予以公布"
theorem rule_a2efe1393b67_53 (f : Key → Fact) :
    evaluate check_a2efe1393b67_53 f = .opposed ↔ Opposed check_a2efe1393b67_53 f :=
  opposed_iff _ _
example : probes check_a2efe1393b67_53 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第四条（节选）　生态环境主管部门及有关主管部门应当向社会公布投诉举报电话、通讯地址，并按照规定对投诉和举报予以处理和答复。
并列义务
-/
def check_648788fd1c7e_4 : Clause := .both "生态环境主管部门及有关主管部门" "向社会公布投诉举报电话、通讯地址" "按照规定对投诉和举报予以处理和答复"
theorem rule_648788fd1c7e_4 (f : Key → Fact) :
    evaluate check_648788fd1c7e_4 f = .opposed ↔ Opposed check_648788fd1c7e_4 f :=
  opposed_iff _ _
example : probes check_648788fd1c7e_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第十二条（节选）　出缺后无妇女成员的，应当递补或者另行推选妇女成员。
条件义务
-/
def check_d7af62f10d57_12 : Clause := .duty "出缺后无妇女成员的" "" "递补或者另行推选妇女成员"
theorem rule_d7af62f10d57_12 (f : Key → Fact) :
    evaluate check_d7af62f10d57_12 f = .opposed ↔ Opposed check_d7af62f10d57_12 f :=
  opposed_iff _ _
example : probes check_d7af62f10d57_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第十一条（节选）　当事人对同一林权争议提供的权属凭证有矛盾的，应当追溯权属来源。
条件义务
-/
def check_49b213a3db02_11 : Clause := .duty "当事人对同一林权争议提供的权属凭证有矛盾的" "" "追溯权属来源"
theorem rule_49b213a3db02_11 (f : Key → Fact) :
    evaluate check_49b213a3db02_11 f = .opposed ↔ Opposed check_49b213a3db02_11 f :=
  opposed_iff _ _
example : probes check_49b213a3db02_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第三十条（节选）　调处机构发现当事人以外的个人或者单位与林权争议有利害关系的，应当通知其作为第三人参加调处。
条件义务
-/
def check_49b213a3db02_30 : Clause := .duty "调处机构发现当事人以外的个人或者单位与林权争议有利害关系的" "" "通知其作为第三人参加调处"
theorem rule_49b213a3db02_30 (f : Key → Fact) :
    evaluate check_49b213a3db02_30 f = .opposed ↔ Opposed check_49b213a3db02_30 f :=
  opposed_iff _ _
example : probes check_49b213a3db02_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第三十九条（节选）　经行政调解达成协议的，应当签订《林木林地权属争议调解协议书》。
条件义务
-/
def check_49b213a3db02_39 : Clause := .duty "经行政调解达成协议的" "" "签订《林木林地权属争议调解协议书》"
theorem rule_49b213a3db02_39 (f : Key → Fact) :
    evaluate check_49b213a3db02_39 f = .opposed ↔ Opposed check_49b213a3db02_39 f :=
  opposed_iff _ _
example : probes check_49b213a3db02_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第二十八条（节选）　发生严重危及生产、人体健康、生命财产安全的假冒伪劣商品事件的，县级以上人民政府应当将其列为重点案件。
条件义务
-/
def check_cc1bc7fc310f_28 : Clause := .duty "发生严重危及生产、人体健康、生命财产安全的假冒伪劣商品事件的" "县级以上人民政府" "将其列为重点案件"
theorem rule_cc1bc7fc310f_28 (f : Key → Fact) :
    evaluate check_cc1bc7fc310f_28 f = .opposed ↔ Opposed check_cc1bc7fc310f_28 f :=
  opposed_iff _ _
example : probes check_cc1bc7fc310f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第三十六条（节选）　生产者、销售者多次违法或者违法行为情节恶劣的，监督管理部门应当将其列入重点监管对象名单。
条件义务
-/
def check_cc1bc7fc310f_36 : Clause := .duty "生产者、销售者多次违法或者违法行为情节恶劣的" "监督管理部门" "将其列入重点监管对象名单"
theorem rule_cc1bc7fc310f_36 (f : Key → Fact) :
    evaluate check_cc1bc7fc310f_36 f = .opposed ↔ Opposed check_cc1bc7fc310f_36 f :=
  opposed_iff _ _
example : probes check_cc1bc7fc310f_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第四十条（节选）　因情势变更不适宜继续开展地方标准起草任务的，标准化行政主管部门应当终止该地方标准项目制定计划。
条件义务
-/
def check_847b7b9ab5dc_40 : Clause := .duty "因情势变更不适宜继续开展地方标准起草任务的" "标准化行政主管部门" "终止该地方标准项目制定计划"
theorem rule_847b7b9ab5dc_40 (f : Key → Fact) :
    evaluate check_847b7b9ab5dc_40 f = .opposed ↔ Opposed check_847b7b9ab5dc_40 f :=
  opposed_iff _ _
example : probes check_847b7b9ab5dc_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第十八条（节选）　县级以上人民政府自然资源、林业主管部门应当开展森林资源现状及变化情况调查、监测和评价，并定期向社会公布。
并列义务
-/
def check_3dc273cf44ae_18 : Clause := .both "县级以上人民政府自然资源、林业主管部门" "开展森林资源现状及变化情况调查、监测和评价" "定期向社会公布"
theorem rule_3dc273cf44ae_18 (f : Key → Fact) :
    evaluate check_3dc273cf44ae_18 f = .opposed ↔ Opposed check_3dc273cf44ae_18 f :=
  opposed_iff _ _
example : probes check_3dc273cf44ae_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第十八条（节选）　森林、林木、林地的经营单位和个人应当设置森林防火警示宣传标志，并对进入其经营范围的人员进行森林防火安全宣传教育。
并列义务
-/
def check_c93d9065b1c4_18 : Clause := .both "森林、林木、林地的经营单位和个人" "设置森林防火警示宣传标志" "对进入其经营范围的人员进行森林防火安全宣传教育"
theorem rule_c93d9065b1c4_18 (f : Key → Fact) :
    evaluate check_c93d9065b1c4_18 f = .opposed ↔ Opposed check_c93d9065b1c4_18 f :=
  opposed_iff _ _
example : probes check_c93d9065b1c4_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第三十一条（节选）　事故发生单位非气瓶充装单位的，应当通知气瓶充装单位。
条件义务
-/
def check_77abbe477540_31 : Clause := .duty "事故发生单位非气瓶充装单位的" "" "通知气瓶充装单位"
theorem rule_77abbe477540_31 (f : Key → Fact) :
    evaluate check_77abbe477540_31 f = .opposed ↔ Opposed check_77abbe477540_31 f :=
  opposed_iff _ _
example : probes check_77abbe477540_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第六条（节选）　需要搬迁气象台站的，必须依照《中华人民共和国气象条例》的规定报经批准。
条件义务
-/
def check_0a929c6257c0_6 : Clause := .duty "需要搬迁气象台站的" "" "依照《中华人民共和国气象条例》的规定报经批准"
theorem rule_0a929c6257c0_6 (f : Key → Fact) :
    evaluate check_0a929c6257c0_6 f = .opposed ↔ Opposed check_0a929c6257c0_6 f :=
  opposed_iff _ _
example : probes check_0a929c6257c0_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第二十一条（节选）　在通航水域的，应当征得交通行政主管部门同意。
条件义务
-/
def check_986893156eb5_21 : Clause := .duty "在通航水域的" "" "征得交通行政主管部门同意"
theorem rule_986893156eb5_21 (f : Key → Fact) :
    evaluate check_986893156eb5_21 f = .opposed ↔ Opposed check_986893156eb5_21 f :=
  opposed_iff _ _
example : probes check_986893156eb5_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第三十条（节选）　因建设工程不合格或有缺陷而造成人身或财产损害的，原建设单位应当承担赔偿责任。
条件义务
-/
def check_986893156eb5_30 : Clause := .duty "因建设工程不合格或有缺陷而造成人身或财产损害的" "原建设单位" "承担赔偿责任"
theorem rule_986893156eb5_30 (f : Key → Fact) :
    evaluate check_986893156eb5_30 f = .opposed ↔ Opposed check_986893156eb5_30 f :=
  opposed_iff _ _
example : probes check_986893156eb5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第八条（节选）　尚未设立或者配备的，工程管理单位应当按要求及时组织设立、配备。
条件义务
-/
def check_a1b48d54ba55_8 : Clause := .duty "尚未设立或者配备的" "工程管理单位" "按要求及时组织设立、配备"
theorem rule_a1b48d54ba55_8 (f : Key → Fact) :
    evaluate check_a1b48d54ba55_8 f = .opposed ↔ Opposed check_a1b48d54ba55_8 f :=
  opposed_iff _ _
example : probes check_a1b48d54ba55_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第十条（节选）　因水文管理需要设立、调整有关观测站（点）开展海洋咸潮、海洋风暴潮观测的，应当事先征求海洋主管部门的意见。
条件义务
-/
def check_a1b48d54ba55_10 : Clause := .duty "因水文管理需要设立、调整有关观测站（点）开展海洋咸潮、海洋风暴潮观测的" "" "事先征求海洋主管部门的意见"
theorem rule_a1b48d54ba55_10 (f : Key → Fact) :
    evaluate check_a1b48d54ba55_10 f = .opposed ↔ Opposed check_a1b48d54ba55_10 f :=
  opposed_iff _ _
example : probes check_a1b48d54ba55_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第十九条（节选）　排污单位执行更加严格的水污染物排放浓度限值或者重点水污染物排放总量控制指标的，应当在排污许可证副本中规定。
条件义务
-/
def check_fa0ffd2b5a0f_19 : Clause := .duty "排污单位执行更加严格的水污染物排放浓度限值或者重点水污染物排放总量控制指标的" "" "在排污许可证副本中规定"
theorem rule_fa0ffd2b5a0f_19 (f : Key → Fact) :
    evaluate check_fa0ffd2b5a0f_19 f = .opposed ↔ Opposed check_fa0ffd2b5a0f_19 f :=
  opposed_iff _ _
example : probes check_fa0ffd2b5a0f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第二十条（节选）　新设、改设、扩大入河排污口的，应当按照规定报经有管辖权的生态环境主管部门或者国务院生态环境主管部门流域生态环境监督管理机构同意。
条件义务
-/
def check_fa0ffd2b5a0f_20 : Clause := .duty "新设、改设、扩大入河排污口的" "" "按照规定报经有管辖权的生态环境主管部门或者国务院生态环境主管部门流域生态环境监督管理机构同意"
theorem rule_fa0ffd2b5a0f_20 (f : Key → Fact) :
    evaluate check_fa0ffd2b5a0f_20 f = .opposed ↔ Opposed check_fa0ffd2b5a0f_20 f :=
  opposed_iff _ _
example : probes check_fa0ffd2b5a0f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第五十九条（节选）　对可能造成跨行政区域水体污染的，事件发生地人民政府及其生态环境主管部门应当及时通报可能受到污染区域的同级人民政府及其生态环境主管部门。
条件义务
-/
def check_fa0ffd2b5a0f_59 : Clause := .duty "对可能造成跨行政区域水体污染的" "事件发生地人民政府及其生态环境主管部门" "及时通报可能受到污染区域的同级人民政府及其生态环境主管部门"
theorem rule_fa0ffd2b5a0f_59 (f : Key → Fact) :
    evaluate check_fa0ffd2b5a0f_59 f = .opposed ↔ Opposed check_fa0ffd2b5a0f_59 f :=
  opposed_iff _ _
example : probes check_fa0ffd2b5a0f_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第十二条（节选）　开发利用珠江河口滩涂按规定需由水利部珠江水利委员会出具防洪规划同意书的，应当经省水行政主管部门审查同意。
条件义务
-/
def check_1097b28602ee_12 : Clause := .duty "开发利用珠江河口滩涂按规定需由水利部珠江水利委员会出具防洪规划同意书的" "" "经省水行政主管部门审查同意"
theorem rule_1097b28602ee_12 (f : Key → Fact) :
    evaluate check_1097b28602ee_12 f = .opposed ↔ Opposed check_1097b28602ee_12 f :=
  opposed_iff _ _
example : probes check_1097b28602ee_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第十四条（节选）　工程不符合设计标准或规定要求的，开发利用单位或个人必须返工重建并承担费用。
条件义务
-/
def check_1097b28602ee_14 : Clause := .duty "工程不符合设计标准或规定要求的" "开发利用单位或个人" "返工重建并承担费用"
theorem rule_1097b28602ee_14 (f : Key → Fact) :
    evaluate check_1097b28602ee_14 f = .opposed ↔ Opposed check_1097b28602ee_14 f :=
  opposed_iff _ _
example : probes check_1097b28602ee_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第十八条（节选）　对未按批准的位置和界限进行施工的，水行政主管部门应当责令其限期改正。
条件义务
-/
def check_1097b28602ee_18 : Clause := .duty "对未按批准的位置和界限进行施工的" "水行政主管部门" "责令其限期改正"
theorem rule_1097b28602ee_18 (f : Key → Fact) :
    evaluate check_1097b28602ee_18 f = .opposed ↔ Opposed check_1097b28602ee_18 f :=
  opposed_iff _ _
example : probes check_1097b28602ee_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第十九条（节选）　确需改变的，应当经原批准机关批准。
条件义务
-/
def check_1097b28602ee_19 : Clause := .duty "确需改变的" "" "经原批准机关批准"
theorem rule_1097b28602ee_19 (f : Key → Fact) :
    evaluate check_1097b28602ee_19 f = .opposed ↔ Opposed check_1097b28602ee_19 f :=
  opposed_iff _ _
example : probes check_1097b28602ee_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第二十二条（节选）　确需围垦的，应当先征求渔业、林业行政主管部门的意见。
条件义务
-/
def check_1097b28602ee_22 : Clause := .duty "确需围垦的" "" "先征求渔业、林业行政主管部门的意见"
theorem rule_1097b28602ee_22 (f : Key → Fact) :
    evaluate check_1097b28602ee_22 f = .opposed ↔ Opposed check_1097b28602ee_22 f :=
  opposed_iff _ _
example : probes check_1097b28602ee_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第二十三条（节选）　因河道冲淤或防汛等确实需要围垦的，应当先征求交通行政主管部门的意见。
条件义务
-/
def check_1097b28602ee_23 : Clause := .duty "因河道冲淤或防汛等确实需要围垦的" "" "先征求交通行政主管部门的意见"
theorem rule_1097b28602ee_23 (f : Key → Fact) :
    evaluate check_1097b28602ee_23 f = .opposed ↔ Opposed check_1097b28602ee_23 f :=
  opposed_iff _ _
example : probes check_1097b28602ee_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第二十条（节选）　公开信息发生变化的，应当及时更新。
条件义务
-/
def check_acca8ae37184_20 : Clause := .duty "公开信息发生变化的" "" "及时更新"
theorem rule_acca8ae37184_20 (f : Key → Fact) :
    evaluate check_acca8ae37184_20 f = .opposed ↔ Opposed check_acca8ae37184_20 f :=
  opposed_iff _ _
example : probes check_acca8ae37184_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第十三条（节选）　经批准的河道专业规划需要调整的，应当按照原编制程序批准、公布和备案。
条件义务
-/
def check_0a4d2fb00dff_13 : Clause := .duty "经批准的河道专业规划需要调整的" "" "按照原编制程序批准、公布和备案"
theorem rule_0a4d2fb00dff_13 (f : Key → Fact) :
    evaluate check_0a4d2fb00dff_13 f = .opposed ↔ Opposed check_0a4d2fb00dff_13 f :=
  opposed_iff _ _
example : probes check_0a4d2fb00dff_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第十四条（节选）　需要调整河道管理范围的，应当经原批准机关批准后公布。
条件义务
-/
def check_0a4d2fb00dff_14 : Clause := .duty "需要调整河道管理范围的" "" "经原批准机关批准后公布"
theorem rule_0a4d2fb00dff_14 (f : Key → Fact) :
    evaluate check_0a4d2fb00dff_14 f = .opposed ↔ Opposed check_0a4d2fb00dff_14 f :=
  opposed_iff _ _
example : probes check_0a4d2fb00dff_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第二十条（节选）　确有需要的，应当经县级以上人民政府批准。
条件义务
-/
def check_0a4d2fb00dff_20 : Clause := .duty "确有需要的" "" "经县级以上人民政府批准"
theorem rule_0a4d2fb00dff_20 (f : Key → Fact) :
    evaluate check_0a4d2fb00dff_20 f = .opposed ↔ Opposed check_0a4d2fb00dff_20 f :=
  opposed_iff _ _
example : probes check_0a4d2fb00dff_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第二十四条（节选）　因堤防维护需要采取限制通行等措施的，交通运输等有关部门应当配合。
条件义务
-/
def check_0a4d2fb00dff_24 : Clause := .duty "因堤防维护需要采取限制通行等措施的" "交通运输等有关部门" "配合"
theorem rule_0a4d2fb00dff_24 (f : Key → Fact) :
    evaluate check_0a4d2fb00dff_24 f = .opposed ↔ Opposed check_0a4d2fb00dff_24 f :=
  opposed_iff _ _
example : probes check_0a4d2fb00dff_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第三十二条（节选）　涉河建设项目涉及航道和航道保护范围的，应当事先征求交通运输主管部门意见。
条件义务
-/
def check_0a4d2fb00dff_32 : Clause := .duty "涉河建设项目涉及航道和航道保护范围的" "" "事先征求交通运输主管部门意见"
theorem rule_0a4d2fb00dff_32 (f : Key → Fact) :
    evaluate check_0a4d2fb00dff_32 f = .opposed ↔ Opposed check_0a4d2fb00dff_32 f :=
  opposed_iff _ _
example : probes check_0a4d2fb00dff_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第三十五条（节选）　因工程建设确需迁建、改建、拆除原有水利设施的，建设单位应当承担所需费用并补偿损失。
条件义务
-/
def check_0a4d2fb00dff_35 : Clause := .duty "因工程建设确需迁建、改建、拆除原有水利设施的" "建设单位" "承担所需费用并补偿损失"
theorem rule_0a4d2fb00dff_35 (f : Key → Fact) :
    evaluate check_0a4d2fb00dff_35 f = .opposed ↔ Opposed check_0a4d2fb00dff_35 f :=
  opposed_iff _ _
example : probes check_0a4d2fb00dff_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第十一条（节选）　规定禁采期、划定或者解除临时禁采区的，应当及时公告。
条件义务
-/
def check_bdb86caab565_11 : Clause := .duty "规定禁采期、划定或者解除临时禁采区的" "" "及时公告"
theorem rule_bdb86caab565_11 (f : Key → Fact) :
    evaluate check_bdb86caab565_11 f = .opposed ↔ Opposed check_bdb86caab565_11 f :=
  opposed_iff _ _
example : probes check_bdb86caab565_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第十五条（节选）　犯罪嫌疑人、被告人未另行委托辩护人的，人民法院、人民检察院、公安机关应当依法通知法律援助机构另行指派律师为其提供辩护。
条件义务
-/
def check_722b769ff7dd_15 : Clause := .duty "犯罪嫌疑人、被告人未另行委托辩护人的" "人民法院、人民检察院、公安机关" "依法通知法律援助机构另行指派律师为其提供辩护"
theorem rule_722b769ff7dd_15 (f : Key → Fact) :
    evaluate check_722b769ff7dd_15 f = .opposed ↔ Opposed check_722b769ff7dd_15 f :=
  opposed_iff _ _
example : probes check_722b769ff7dd_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第二十条（节选）　法律援助机构对不属于本机构受理范围的，应当及时转交有受理权的法律援助机构。
条件义务
-/
def check_722b769ff7dd_20 : Clause := .duty "法律援助机构对不属于本机构受理范围的" "" "及时转交有受理权的法律援助机构"
theorem rule_722b769ff7dd_20 (f : Key → Fact) :
    evaluate check_722b769ff7dd_20 f = .opposed ↔ Opposed check_722b769ff7dd_20 f :=
  opposed_iff _ _
example : probes check_722b769ff7dd_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第三十二条（节选）　法律援助机构审查后认定符合法律援助条件的，应当作出给予法律援助决定并书面通知申请人。
条件义务
-/
def check_722b769ff7dd_32 : Clause := .duty "法律援助机构审查后认定符合法律援助条件的" "" "作出给予法律援助决定并书面通知申请人"
theorem rule_722b769ff7dd_32 (f : Key → Fact) :
    evaluate check_722b769ff7dd_32 f = .opposed ↔ Opposed check_722b769ff7dd_32 f :=
  opposed_iff _ _
example : probes check_722b769ff7dd_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第十三条（节选）　用人单位招用流动人口的，应当督促其按照规定申报居住登记或者居住变更登记。
条件义务
-/
def check_a6d1dc385501_13 : Clause := .duty "用人单位招用流动人口的" "" "督促其按照规定申报居住登记或者居住变更登记"
theorem rule_a6d1dc385501_13 (f : Key → Fact) :
    evaluate check_a6d1dc385501_13 f = .opposed ↔ Opposed check_a6d1dc385501_13 f :=
  opposed_iff _ _
example : probes check_a6d1dc385501_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第二十条（节选）　补领、换领居住证的，应当按照有关规定缴纳证件工本费。
条件义务
-/
def check_a6d1dc385501_20 : Clause := .duty "补领、换领居住证的" "" "按照有关规定缴纳证件工本费"
theorem rule_a6d1dc385501_20 (f : Key → Fact) :
    evaluate check_a6d1dc385501_20 f = .opposed ↔ Opposed check_a6d1dc385501_20 f :=
  opposed_iff _ _
example : probes check_a6d1dc385501_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第二十一条（节选）　测绘单位合并、分立、需要变更资质等级或者变更业务范围的，应当重新申请办理资质审查手续。
条件义务
-/
def check_ba3a17fc959b_21 : Clause := .duty "测绘单位合并、分立、需要变更资质等级或者变更业务范围的" "" "重新申请办理资质审查手续"
theorem rule_ba3a17fc959b_21 (f : Key → Fact) :
    evaluate check_ba3a17fc959b_21 f = .opposed ↔ Opposed check_ba3a17fc959b_21 f :=
  opposed_iff _ _
example : probes check_ba3a17fc959b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第三十一条（节选）　规划、行政管理、决策、信息化建设、资源调查等需要使用基础测绘成果的，应当使用已有适宜的基础测绘成果。
条件义务
-/
def check_ba3a17fc959b_31 : Clause := .duty "规划、行政管理、决策、信息化建设、资源调查等需要使用基础测绘成果的" "" "使用已有适宜的基础测绘成果"
theorem rule_ba3a17fc959b_31 (f : Key → Fact) :
    evaluate check_ba3a17fc959b_31 f = .opposed ↔ Opposed check_ba3a17fc959b_31 f :=
  opposed_iff _ _
example : probes check_ba3a17fc959b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第九条（节选）　沿海土地利用总体规划、城乡规划、港口规划、防洪规划、海洋环境保护规划涉及海域使用的，应当与海洋功能区划相衔接。
条件义务
-/
def check_fc170a2f30e4_9 : Clause := .duty "沿海土地利用总体规划、城乡规划、港口规划、防洪规划、海洋环境保护规划涉及海域使用的" "" "与海洋功能区划相衔接"
theorem rule_fc170a2f30e4_9 (f : Key → Fact) :
    evaluate check_fc170a2f30e4_9 f = .opposed ↔ Opposed check_fc170a2f30e4_9 f :=
  opposed_iff _ _
example : probes check_fc170a2f30e4_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第二十五条（节选）　依法继承海域使用权的，应当向海域所在地的不动产登记机构申请办理海域使用权转移登记。
条件义务
-/
def check_fc170a2f30e4_25 : Clause := .duty "依法继承海域使用权的" "" "向海域所在地的不动产登记机构申请办理海域使用权转移登记"
theorem rule_fc170a2f30e4_25 (f : Key → Fact) :
    evaluate check_fc170a2f30e4_25 f = .opposed ↔ Opposed check_fc170a2f30e4_25 f :=
  opposed_iff _ _
example : probes check_fc170a2f30e4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第四十五条（节选）　深圳市人民政府应当将合作区产业发展统筹纳入深圳市重大产业空间布局，并争取国家支持将合作区纳入深圳高新技术产业开发区和国家自主创新示范区的拓展区。
并列义务
-/
def check_4b047e1ff6a9_45 : Clause := .both "深圳市人民政府" "将合作区产业发展统筹纳入深圳市重大产业空间布局" "争取国家支持将合作区纳入深圳高新技术产业开发区和国家自主创新示范区的拓展区"
theorem rule_4b047e1ff6a9_45 (f : Key → Fact) :
    evaluate check_4b047e1ff6a9_45 f = .opposed ↔ Opposed check_4b047e1ff6a9_45 f :=
  opposed_iff _ _
example : probes check_4b047e1ff6a9_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第三十六条（节选）　造成渔业污染事故的，应当接受县级以上人民政府渔业行政主管部门或者渔政监督管理机构的调查处理。
条件义务
-/
def check_47305c5ca850_36 : Clause := .duty "造成渔业污染事故的" "" "接受县级以上人民政府渔业行政主管部门或者渔政监督管理机构的调查处理"
theorem rule_47305c5ca850_36 (f : Key → Fact) :
    evaluate check_47305c5ca850_36 f = .opposed ↔ Opposed check_47305c5ca850_36 f :=
  opposed_iff _ _
example : probes check_47305c5ca850_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第三十八条（节选）　未经检验登记的，不得从事休闲渔业经营活动。
条件禁止
-/
def check_47305c5ca850_38 : Clause := .ban "未经检验登记的" "" "从事休闲渔业经营活动"
theorem rule_47305c5ca850_38 (f : Key → Fact) :
    evaluate check_47305c5ca850_38 f = .opposed ↔ Opposed check_47305c5ca850_38 f :=
  opposed_iff _ _
example : probes check_47305c5ca850_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第十九条（节选）　在渔港区域范围外从事工程建设等活动可能导致港区淤积、水文变化或者危及渔港安全的，施工单位应当采取有效的防护措施。
条件义务
-/
def check_1f04223f90c3_19 : Clause := .duty "在渔港区域范围外从事工程建设等活动可能导致港区淤积、水文变化或者危及渔港安全的" "施工单位" "采取有效的防护措施"
theorem rule_1f04223f90c3_19 (f : Key → Fact) :
    evaluate check_1f04223f90c3_19 f = .opposed ↔ Opposed check_1f04223f90c3_19 f :=
  opposed_iff _ _
example : probes check_1f04223f90c3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第三十二条（节选）　所在地人民政府及有关部门启动安全生产应急救助预案的，渔港、渔业船舶经营者及其从业人员应当予以配合。
条件义务
-/
def check_1f04223f90c3_32 : Clause := .duty "所在地人民政府及有关部门启动安全生产应急救助预案的" "渔港、渔业船舶经营者及其从业人员" "予以配合"
theorem rule_1f04223f90c3_32 (f : Key → Fact) :
    evaluate check_1f04223f90c3_32 f = .opposed ↔ Opposed check_1f04223f90c3_32 f :=
  opposed_iff _ _
example : probes check_1f04223f90c3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第八条（节选）　确需改变用途的，应当按照港口规划制定程序办理。
条件义务
-/
def check_5cb5fa1f73a2_8 : Clause := .duty "确需改变用途的" "" "按照港口规划制定程序办理"
theorem rule_5cb5fa1f73a2_8 (f : Key → Fact) :
    evaluate check_5cb5fa1f73a2_8 f = .opposed ↔ Opposed check_5cb5fa1f73a2_8 f :=
  opposed_iff _ _
example : probes check_5cb5fa1f73a2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第九条（节选）　港口总体规划区内新建、改建、扩建港口设施或者其他工程需要使用港口岸线的，应当在立项前向地级以上市人民政府港口行政管理部门提出书面申请。
条件义务
-/
def check_5cb5fa1f73a2_9 : Clause := .duty "港口总体规划区内新建、改建、扩建港口设施或者其他工程需要使用港口岸线的" "" "在立项前向地级以上市人民政府港口行政管理部门提出书面申请"
theorem rule_5cb5fa1f73a2_9 (f : Key → Fact) :
    evaluate check_5cb5fa1f73a2_9 f = .opposed ↔ Opposed check_5cb5fa1f73a2_9 f :=
  opposed_iff _ _
example : probes check_5cb5fa1f73a2_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第十九条（节选）　接到投诉、举报的部门应当及时处理，并依法保护投诉、举报人的合法权益。
并列义务
-/
def check_282842e0aa2d_19 : Clause := .both "接到投诉、举报的部门" "及时处理" "依法保护投诉、举报人的合法权益"
theorem rule_282842e0aa2d_19 (f : Key → Fact) :
    evaluate check_282842e0aa2d_19 f = .opposed ↔ Opposed check_282842e0aa2d_19 f :=
  opposed_iff _ _
example : probes check_282842e0aa2d_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第二十五条（节选）　因湿地保护需要造成湿地资源所有者、使用者的合法权益受到损害的，应当依法给予补偿。
条件义务
-/
def check_282842e0aa2d_25 : Clause := .duty "因湿地保护需要造成湿地资源所有者、使用者的合法权益受到损害的" "" "依法给予补偿"
theorem rule_282842e0aa2d_25 (f : Key → Fact) :
    evaluate check_282842e0aa2d_25 f = .opposed ↔ Opposed check_282842e0aa2d_25 f :=
  opposed_iff _ _
example : probes check_282842e0aa2d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第十六条（节选）　涉及活禽经营等行为的，应当做好清洁消毒和废弃物、病死禽只的无害化处理。
条件义务
-/
def check_27e71cb82a11_16 : Clause := .duty "涉及活禽经营等行为的" "" "做好清洁消毒和废弃物、病死禽只的无害化处理"
theorem rule_27e71cb82a11_16 (f : Key → Fact) :
    evaluate check_27e71cb82a11_16 f = .opposed ↔ Opposed check_27e71cb82a11_16 f :=
  opposed_iff _ _
example : probes check_27e71cb82a11_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第二十四条（节选）　被伤害人是未成年人、老年人或者残疾人的，应当立即告知被伤害人的监护人或者家属。
条件义务
-/
def check_27e71cb82a11_24 : Clause := .duty "被伤害人是未成年人、老年人或者残疾人的" "" "立即告知被伤害人的监护人或者家属"
theorem rule_27e71cb82a11_24 (f : Key → Fact) :
    evaluate check_27e71cb82a11_24 f = .opposed ↔ Opposed check_27e71cb82a11_24 f :=
  opposed_iff _ _
example : probes check_27e71cb82a11_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第二十五条（节选）　劝阻、制止无效的，应当及时报告有关行政主管部门。
条件义务
-/
def check_27e71cb82a11_25 : Clause := .duty "劝阻、制止无效的" "" "及时报告有关行政主管部门"
theorem rule_27e71cb82a11_25 (f : Key → Fact) :
    evaluate check_27e71cb82a11_25 f = .opposed ↔ Opposed check_27e71cb82a11_25 f :=
  opposed_iff _ _
example : probes check_27e71cb82a11_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第七条（节选）　对物业管理区域划定有争议的，物业所在地的区、县人民政府住房城乡建设主管部门应当征求物业所在地街道办事处、乡镇人民政府、相关业主、居民委员会的意见后确定。
条件义务
-/
def check_ed8512bba398_7 : Clause := .duty "对物业管理区域划定有争议的" "物业所在地的区、县人民政府住房城乡建设主管部门" "征求物业所在地街道办事处、乡镇人民政府、相关业主、居民委员会的意见后确定"
theorem rule_ed8512bba398_7 (f : Key → Fact) :
    evaluate check_ed8512bba398_7 f = .opposed ↔ Opposed check_ed8512bba398_7 f :=
  opposed_iff _ _
example : probes check_ed8512bba398_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第三十三条（节选）　业主委员会委员集体辞职的，应当召开业主大会会议重新选举业主委员会。
条件义务
-/
def check_ed8512bba398_33 : Clause := .duty "业主委员会委员集体辞职的" "" "召开业主大会会议重新选举业主委员会"
theorem rule_ed8512bba398_33 (f : Key → Fact) :
    evaluate check_ed8512bba398_33 f = .opposed ↔ Opposed check_ed8512bba398_33 f :=
  opposed_iff _ _
example : probes check_ed8512bba398_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第二十八条（节选）　停用半年以上的，应当向原负责登记的特种设备安全监督管理部门办理停用手续。
条件义务
-/
def check_ecbb29321be5_28 : Clause := .duty "停用半年以上的" "" "向原负责登记的特种设备安全监督管理部门办理停用手续"
theorem rule_ecbb29321be5_28 (f : Key → Fact) :
    evaluate check_ecbb29321be5_28 f = .opposed ↔ Opposed check_ecbb29321be5_28 f :=
  opposed_iff _ _
example : probes check_ecbb29321be5_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第三十二条（节选）　移动式压力容器、气瓶充装单位应当按照安全技术规范和标准的要求实施充装，并对充装活动的安全负责。
并列义务
-/
def check_ecbb29321be5_32 : Clause := .both "移动式压力容器、气瓶充装单位" "按照安全技术规范和标准的要求实施充装" "对充装活动的安全负责"
theorem rule_ecbb29321be5_32 (f : Key → Fact) :
    evaluate check_ecbb29321be5_32 f = .opposed ↔ Opposed check_ecbb29321be5_32 f :=
  opposed_iff _ _
example : probes check_ecbb29321be5_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第四十二条（节选）　查封、扣押期间因整改需要启封或者解除扣押的，应当报特种设备安全监督管理部门同意。
条件义务
-/
def check_ecbb29321be5_42 : Clause := .duty "查封、扣押期间因整改需要启封或者解除扣押的" "" "报特种设备安全监督管理部门同意"
theorem rule_ecbb29321be5_42 (f : Key → Fact) :
    evaluate check_ecbb29321be5_42 f = .opposed ↔ Opposed check_ecbb29321be5_42 f :=
  opposed_iff _ _
example : probes check_ecbb29321be5_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第四十五条（节选）　特种设备安全监督管理部门的工作人员与许可申请人或者被监督检查的相对人存在利害关系的，应当回避。
条件义务
-/
def check_ecbb29321be5_45 : Clause := .duty "特种设备安全监督管理部门的工作人员与许可申请人或者被监督检查的相对人存在利害关系的" "" "回避"
theorem rule_ecbb29321be5_45 (f : Key → Fact) :
    evaluate check_ecbb29321be5_45 f = .opposed ↔ Opposed check_ecbb29321be5_45 f :=
  opposed_iff _ _
example : probes check_ecbb29321be5_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第十四条（节选）　移装电梯的，电梯使用管理人应当委托电梯制造单位或者电梯检验检测等专业服务机构进行安全评估。
条件义务
-/
def check_14da31b3fd67_14 : Clause := .duty "移装电梯的" "电梯使用管理人" "委托电梯制造单位或者电梯检验检测等专业服务机构进行安全评估"
theorem rule_14da31b3fd67_14 (f : Key → Fact) :
    evaluate check_14da31b3fd67_14 f = .opposed ↔ Opposed check_14da31b3fd67_14 f :=
  opposed_iff _ _
example : probes check_14da31b3fd67_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第三十二条（节选）　因电梯事故造成人身伤害的，电梯使用管理人应当做好受伤人员的救助、安置工作。
条件义务
-/
def check_14da31b3fd67_32 : Clause := .duty "因电梯事故造成人身伤害的" "电梯使用管理人" "做好受伤人员的救助、安置工作"
theorem rule_14da31b3fd67_32 (f : Key → Fact) :
    evaluate check_14da31b3fd67_32 f = .opposed ↔ Opposed check_14da31b3fd67_32 f :=
  opposed_iff _ _
example : probes check_14da31b3fd67_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第十七条（节选）　在食盐中添加调味品、营养强化剂、药物等并以食盐产品销售的，必须经省卫生行政部门、省盐业行政主管部门批准并明确销售范围后方可生产。
条件义务
-/
def check_c7a0b5ac66f3_17 : Clause := .duty "在食盐中添加调味品、营养强化剂、药物等并以食盐产品销售的" "" "经省卫生行政部门、省盐业行政主管部门批准并明确销售范围后方可生产"
theorem rule_c7a0b5ac66f3_17 (f : Key → Fact) :
    evaluate check_c7a0b5ac66f3_17 f = .opposed ↔ Opposed check_c7a0b5ac66f3_17 f :=
  opposed_iff _ _
example : probes check_c7a0b5ac66f3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第二十四条（节选）　省外的盐产品经本省口岸出口到国（境）外或者经本省中转调运的，应当接受当地盐业行政主管部门的监督管理。
条件义务
-/
def check_c7a0b5ac66f3_24 : Clause := .duty "省外的盐产品经本省口岸出口到国（境）外或者经本省中转调运的" "" "接受当地盐业行政主管部门的监督管理"
theorem rule_c7a0b5ac66f3_24 (f : Key → Fact) :
    evaluate check_c7a0b5ac66f3_24 f = .opposed ↔ Opposed check_c7a0b5ac66f3_24 f :=
  opposed_iff _ _
example : probes check_c7a0b5ac66f3_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第二十六条（节选）　食盐批发、食盐零售单位和个人应当按照许可证规定的范围购销盐产品，并按照政府确定的价格销售。
并列义务
-/
def check_c7a0b5ac66f3_26 : Clause := .both "食盐批发、食盐零售单位和个人" "按照许可证规定的范围购销盐产品" "按照政府确定的价格销售"
theorem rule_c7a0b5ac66f3_26 (f : Key → Fact) :
    evaluate check_c7a0b5ac66f3_26 f = .opposed ↔ Opposed check_c7a0b5ac66f3_26 f :=
  opposed_iff _ _
example : probes check_c7a0b5ac66f3_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第二十二条（节选）　负责知识产权保护的主管部门和相关部门在处理知识产权案件中发现犯罪线索的，应当及时向司法机关移送。
条件义务
-/
def check_8e1f04055e97_22 : Clause := .duty "负责知识产权保护的主管部门和相关部门在处理知识产权案件中发现犯罪线索的" "" "及时向司法机关移送"
theorem rule_8e1f04055e97_22 (f : Key → Fact) :
    evaluate check_8e1f04055e97_22 f = .opposed ↔ Opposed check_8e1f04055e97_22 f :=
  opposed_iff _ _
example : probes check_8e1f04055e97_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第十八条（节选）　乡镇、街道社会保障公共服务机构应当完整、准确登记参保人缴费信息，并在规定的社会保险费缴费时限内将代收的社会保险费足额存入社会保障基金财政专户。
并列义务
-/
def check_1f31acfacfe0_18 : Clause := .both "乡镇、街道社会保障公共服务机构" "完整、准确登记参保人缴费信息" "在规定的社会保险费缴费时限内将代收的社会保险费足额存入社会保障基金财政专户"
theorem rule_1f31acfacfe0_18 (f : Key → Fact) :
    evaluate check_1f31acfacfe0_18 f = .opposed ↔ Opposed check_1f31acfacfe0_18 f :=
  opposed_iff _ _
example : probes check_1f31acfacfe0_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第三十八条（节选）　社会保险行政部门在办理案件时发现单位和个人涉嫌社会保险欺诈犯罪的，应当依法向同级公安机关移送案件。
条件义务
-/
def check_1f31acfacfe0_38 : Clause := .duty "社会保险行政部门在办理案件时发现单位和个人涉嫌社会保险欺诈犯罪的" "" "依法向同级公安机关移送案件"
theorem rule_1f31acfacfe0_38 (f : Key → Fact) :
    evaluate check_1f31acfacfe0_38 f = .opposed ↔ Opposed check_1f31acfacfe0_38 f :=
  opposed_iff _ _
example : probes check_1f31acfacfe0_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第五十一条（节选）　确因特殊情况需要调整的，应当按照国家有关预算管理规定执行。
条件义务
-/
def check_1f31acfacfe0_51 : Clause := .duty "确因特殊情况需要调整的" "" "按照国家有关预算管理规定执行"
theorem rule_1f31acfacfe0_51 (f : Key → Fact) :
    evaluate check_1f31acfacfe0_51 f = .opposed ↔ Opposed check_1f31acfacfe0_51 f :=
  opposed_iff _ _
example : probes check_1f31acfacfe0_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第五十三条（节选）　失信行为情节严重的，社会保险行政部门应当将失信记录依法向社会公布。
条件义务
-/
def check_1f31acfacfe0_53 : Clause := .duty "失信行为情节严重的" "社会保险行政部门" "将失信记录依法向社会公布"
theorem rule_1f31acfacfe0_53 (f : Key → Fact) :
    evaluate check_1f31acfacfe0_53 f = .opposed ↔ Opposed check_1f31acfacfe0_53 f :=
  opposed_iff _ _
example : probes check_1f31acfacfe0_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第六条（节选）　列入一卡通应用目录的，不得新发放功能重复的卡、证或者电子二维码。
条件禁止
-/
def check_c0f52610da60_6 : Clause := .ban "列入一卡通应用目录的" "" "新发放功能重复的卡、证或者电子二维码"
theorem rule_c0f52610da60_6 (f : Key → Fact) :
    evaluate check_c0f52610da60_6 f = .opposed ↔ Opposed check_c0f52610da60_6 f :=
  opposed_iff _ _
example : probes check_c0f52610da60_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第二十六条（节选）　单位和个人的财产因救灾需要被征用或者征用后毁损、灭失的，实施征用的人民政府应当及时归还或者按照国家和省的有关规定给予补偿。
条件义务
-/
def check_2602c837660d_26 : Clause := .duty "单位和个人的财产因救灾需要被征用或者征用后毁损、灭失的" "实施征用的人民政府" "及时归还或者按照国家和省的有关规定给予补偿"
theorem rule_2602c837660d_26 (f : Key → Fact) :
    evaluate check_2602c837660d_26 f = .opposed ↔ Opposed check_2602c837660d_26 f :=
  opposed_iff _ _
example : probes check_2602c837660d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第六十条（节选）　公安机关、城市管理行政执法部门和其他有关行政机关的工作人员在执行公务时发现流浪、乞讨及其走失人员的，应当告知其向救助管理机构求助。
条件义务
-/
def check_8df9b92c80c1_60 : Clause := .duty "公安机关、城市管理行政执法部门和其他有关行政机关的工作人员在执行公务时发现流浪、乞讨及其走失人员的" "" "告知其向救助管理机构求助"
theorem rule_8df9b92c80c1_60 (f : Key → Fact) :
    evaluate check_8df9b92c80c1_60 f = .opposed ↔ Opposed check_8df9b92c80c1_60 f :=
  opposed_iff _ _
example : probes check_8df9b92c80c1_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第九条（节选）　突发事件发生地县级人民政府不能消除或者不能有效控制突发事件引起的严重社会危害的，应当及时向上级人民政府报告。
条件义务
-/
def check_200647ffa78f_9 : Clause := .duty "突发事件发生地县级人民政府不能消除或者不能有效控制突发事件引起的严重社会危害的" "" "及时向上级人民政府报告"
theorem rule_200647ffa78f_9 (f : Key → Fact) :
    evaluate check_200647ffa78f_9 f = .opposed ↔ Opposed check_200647ffa78f_9 f :=
  opposed_iff _ _
example : probes check_200647ffa78f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第十一条（节选）　县级以上人民政府应急管理部门和卫生健康、公安以及其他有关部门应当在各自职责范围内做好有关突发事件应对管理工作，并指导、协助下级人民政府及其相应部门做好有关突发事件的应对管理工作。
并列义务
-/
def check_200647ffa78f_11 : Clause := .both "县级以上人民政府应急管理部门和卫生健康、公安以及其他有关部门" "在各自职责范围内做好有关突发事件应对管理工作" "指导、协助下级人民政府及其相应部门做好有关突发事件的应对管理工作"
theorem rule_200647ffa78f_11 (f : Key → Fact) :
    evaluate check_200647ffa78f_11 f = .opposed ↔ Opposed check_200647ffa78f_11 f :=
  opposed_iff _ _
example : probes check_200647ffa78f_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第四十一条（节选）　县级以上人民政府有关部门应当及时向本级人民政府和上级人民政府主管部门报送突发事件信息，并通报同级应急管理等有关部门。
并列义务
-/
def check_200647ffa78f_41 : Clause := .both "县级以上人民政府有关部门" "及时向本级人民政府和上级人民政府主管部门报送突发事件信息" "通报同级应急管理等有关部门"
theorem rule_200647ffa78f_41 (f : Key → Fact) :
    evaluate check_200647ffa78f_41 f = .opposed ↔ Opposed check_200647ffa78f_41 f :=
  opposed_iff _ _
example : probes check_200647ffa78f_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第五十条（节选）　应急避难场所管理单位应当立即开放应急避难场所，并配合做好安置工作。
并列义务
-/
def check_200647ffa78f_50 : Clause := .both "应急避难场所管理单位" "立即开放应急避难场所" "配合做好安置工作"
theorem rule_200647ffa78f_50 (f : Key → Fact) :
    evaluate check_200647ffa78f_50 f = .opposed ↔ Opposed check_200647ffa78f_50 f :=
  opposed_iff _ _
example : probes check_200647ffa78f_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第五十二条（节选）　单位、个人的财产被征用或者征用后毁损、灭失的，实施征用的人民政府及其部门应当按照国家和省的有关规定给予公平、合理的补偿。
条件义务
-/
def check_200647ffa78f_52 : Clause := .duty "单位、个人的财产被征用或者征用后毁损、灭失的" "实施征用的人民政府及其部门" "按照国家和省的有关规定给予公平、合理的补偿"
theorem rule_200647ffa78f_52 (f : Key → Fact) :
    evaluate check_200647ffa78f_52 f = .opposed ↔ Opposed check_200647ffa78f_52 f :=
  opposed_iff _ _
example : probes check_200647ffa78f_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第三十八条（节选）　县级以上人民政府发展改革、农业农村、粮食和储备等主管部门应当会同有关部门对本行政区域粮食市场形势进行监测、分析和预警，并健全粮食安全信息发布机制。
并列义务
-/
def check_456221371312_38 : Clause := .both "县级以上人民政府发展改革、农业农村、粮食和储备等主管部门" "会同有关部门对本行政区域粮食市场形势进行监测、分析和预警" "健全粮食安全信息发布机制"
theorem rule_456221371312_38 (f : Key → Fact) :
    evaluate check_456221371312_38 f = .opposed ↔ Opposed check_456221371312_38 f :=
  opposed_iff _ _
example : probes check_456221371312_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第十九条（节选）　各级人民政府应当支持红十字会依法开展遗体与人体器官捐献工作，并保障相关工作经费。
并列义务
-/
def check_fc2036c8f60a_19 : Clause := .both "各级人民政府" "支持红十字会依法开展遗体与人体器官捐献工作" "保障相关工作经费"
theorem rule_fc2036c8f60a_19 (f : Key → Fact) :
    evaluate check_fc2036c8f60a_19 f = .opposed ↔ Opposed check_fc2036c8f60a_19 f :=
  opposed_iff _ _
example : probes check_fc2036c8f60a_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第二十九条（节选）　确需改变捐赠财产用途的，应当征得捐赠人的书面同意。
条件义务
-/
def check_fc2036c8f60a_29 : Clause := .duty "确需改变捐赠财产用途的" "" "征得捐赠人的书面同意"
theorem rule_fc2036c8f60a_29 (f : Key → Fact) :
    evaluate check_fc2036c8f60a_29 f = .opposed ↔ Opposed check_fc2036c8f60a_29 f :=
  opposed_iff _ _
example : probes check_fc2036c8f60a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第四十四条（节选）　分立各方无法达成协议的，不得分立。
条件禁止
-/
def check_6cddcc966663_44 : Clause := .ban "分立各方无法达成协议的" "" "分立"
theorem rule_6cddcc966663_44 (f : Key → Fact) :
    evaluate check_6cddcc966663_44 f = .opposed ↔ Opposed check_6cddcc966663_44 f :=
  opposed_iff _ _
example : probes check_6cddcc966663_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第四十五条（节选）　企业解散的，应当依法办理注销登记。
条件义务
-/
def check_6cddcc966663_45 : Clause := .duty "企业解散的" "" "依法办理注销登记"
theorem rule_6cddcc966663_45 (f : Key → Fact) :
    evaluate check_6cddcc966663_45 f = .opposed ↔ Opposed check_6cddcc966663_45 f :=
  opposed_iff _ _
example : probes check_6cddcc966663_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第十六条（节选）　拦河闸坝工程施工期间确需中断通航的，必须征得航道部门和其他有关部门同意。
条件义务
-/
def check_07285a1726b2_16 : Clause := .duty "拦河闸坝工程施工期间确需中断通航的" "" "征得航道部门和其他有关部门同意"
theorem rule_07285a1726b2_16 (f : Key → Fact) :
    evaluate check_07285a1726b2_16 f = .opposed ↔ Opposed check_07285a1726b2_16 f :=
  opposed_iff _ _
example : probes check_07285a1726b2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第二十一条（节选）　在通航河流非主航道上设置渔网、渔栅或进行水产养殖的，不得妨碍航行安全。
条件禁止
-/
def check_07285a1726b2_21 : Clause := .ban "在通航河流非主航道上设置渔网、渔栅或进行水产养殖的" "" "妨碍航行安全"
theorem rule_07285a1726b2_21 (f : Key → Fact) :
    evaluate check_07285a1726b2_21 f = .opposed ↔ Opposed check_07285a1726b2_21 f :=
  opposed_iff _ _
example : probes check_07285a1726b2_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第二十三条（节选）　窑炉、锅炉、变压器、压缩机、风机、泵类等用能设备的用能效率不符合国家、省节能规定的，应当依法进行更新改造。
条件义务
-/
def check_50409fafc431_23 : Clause := .duty "窑炉、锅炉、变压器、压缩机、风机、泵类等用能设备的用能效率不符合国家、省节能规定的" "" "依法进行更新改造"
theorem rule_50409fafc431_23 (f : Key → Fact) :
    evaluate check_50409fafc431_23 f = .opposed ↔ Opposed check_50409fafc431_23 f :=
  opposed_iff _ _
example : probes check_50409fafc431_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第十二条（节选）　符合条件的，种质资源库（圃）管理单位应当及时免费提供种质资源材料。
条件义务
-/
def check_d7155a6f3d66_12 : Clause := .duty "符合条件的" "种质资源库（圃）管理单位" "及时免费提供种质资源材料"
theorem rule_d7155a6f3d66_12 (f : Key → Fact) :
    evaluate check_d7155a6f3d66_12 f = .opposed ↔ Opposed check_d7155a6f3d66_12 f :=
  opposed_iff _ _
example : probes check_d7155a6f3d66_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第二十九条（节选）　政府及其有关部门委托行业协会承担公共事务的，应当向受委托的行业协会支付费用。
条件义务
-/
def check_1ed78d4841c5_29 : Clause := .duty "政府及其有关部门委托行业协会承担公共事务的" "" "向受委托的行业协会支付费用"
theorem rule_1ed78d4841c5_29 (f : Key → Fact) :
    evaluate check_1ed78d4841c5_29 f = .opposed ↔ Opposed check_1ed78d4841c5_29 f :=
  opposed_iff _ _
example : probes check_1ed78d4841c5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第十四条（节选）　收费单位应当在收费场所、门户网站的显著位置公示收费项目、收费标准、收费主体、计费单位、收费依据、收费范围、收费对象、减免规定、监督举报电话，并及时更新。
并列义务
-/
def check_89d8cbfbea7f_14 : Clause := .both "收费单位" "在收费场所、门户网站的显著位置公示收费项目、收费标准、收费主体、计费单位、收费依据、收费范围、收费对象、减免规定、监督举报电话" "及时更新"
theorem rule_89d8cbfbea7f_14 (f : Key → Fact) :
    evaluate check_89d8cbfbea7f_14 f = .opposed ↔ Opposed check_89d8cbfbea7f_14 f :=
  opposed_iff _ _
example : probes check_89d8cbfbea7f_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第三十九条（节选）　行政执法主体及其行政执法人员不依法行使职权或者不履行法定义务的，应当追究行政执法责任。
条件义务
-/
def check_42a641fe546f_39 : Clause := .duty "行政执法主体及其行政执法人员不依法行使职权或者不履行法定义务的" "" "追究行政执法责任"
theorem rule_42a641fe546f_39 (f : Key → Fact) :
    evaluate check_42a641fe546f_39 f = .opposed ↔ Opposed check_42a641fe546f_39 f :=
  opposed_iff _ _
example : probes check_42a641fe546f_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第六条（节选）　对擅自设置机构和增加编制的，不得核拨财政资金或者挪用其他资金安排其经费。
条件禁止
-/
def check_1606ed57b61b_6 : Clause := .ban "对擅自设置机构和增加编制的" "" "核拨财政资金或者挪用其他资金安排其经费"
theorem rule_1606ed57b61b_6 (f : Key → Fact) :
    evaluate check_1606ed57b61b_6 f = .opposed ↔ Opposed check_1606ed57b61b_6 f :=
  opposed_iff _ _
example : probes check_1606ed57b61b_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第十四条（节选）　行政机构之间对职责划分有异议的，应当主动协商解决。
条件义务
-/
def check_1606ed57b61b_14 : Clause := .duty "行政机构之间对职责划分有异议的" "" "主动协商解决"
theorem rule_1606ed57b61b_14 (f : Key → Fact) :
    evaluate check_1606ed57b61b_14 f = .opposed ↔ Opposed check_1606ed57b61b_14 f :=
  opposed_iff _ _
example : probes check_1606ed57b61b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第十九条（节选）　行政机关应当听取申请人、利害关系人的陈述和申辩意见，并就意见采纳情况作出书面反馈。
并列义务
-/
def check_dcb392ab084b_19 : Clause := .both "行政机关" "听取申请人、利害关系人的陈述和申辩意见" "就意见采纳情况作出书面反馈"
theorem rule_dcb392ab084b_19 (f : Key → Fact) :
    evaluate check_dcb392ab084b_19 f = .opposed ↔ Opposed check_dcb392ab084b_19 f :=
  opposed_iff _ _
example : probes check_dcb392ab084b_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第二十三条（节选）　依照法律、行政法规规定收取费用的，行政机关应当按照公布的法定项目和标准执行。
条件义务
-/
def check_dcb392ab084b_23 : Clause := .duty "依照法律、行政法规规定收取费用的" "行政机关" "按照公布的法定项目和标准执行"
theorem rule_dcb392ab084b_23 (f : Key → Fact) :
    evaluate check_dcb392ab084b_23 f = .opposed ↔ Opposed check_dcb392ab084b_23 f :=
  opposed_iff _ _
example : probes check_dcb392ab084b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第二十条（节选）　县级以上人民政府认为事迹突出、社会影响重大的见义勇为人员需要提请上级人民政府授予其见义勇为称号的，应当逐级申报。
条件义务
-/
def check_7bee37c14c0c_20 : Clause := .duty "县级以上人民政府认为事迹突出、社会影响重大的见义勇为人员需要提请上级人民政府授予其见义勇为称号的" "" "逐级申报"
theorem rule_7bee37c14c0c_20 (f : Key → Fact) :
    evaluate check_7bee37c14c0c_20 f = .opposed ↔ Opposed check_7bee37c14c0c_20 f :=
  opposed_iff _ _
example : probes check_7bee37c14c0c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第三十条（节选）　见义勇为人员或者其配偶、子女在见义勇为行为发生地申请常住户口的，见义勇为行为发生地人民政府应当给予优先安排。
条件义务
-/
def check_7bee37c14c0c_30 : Clause := .duty "见义勇为人员或者其配偶、子女在见义勇为行为发生地申请常住户口的" "见义勇为行为发生地人民政府" "给予优先安排"
theorem rule_7bee37c14c0c_30 (f : Key → Fact) :
    evaluate check_7bee37c14c0c_30 f = .opposed ↔ Opposed check_7bee37c14c0c_30 f :=
  opposed_iff _ _
example : probes check_7bee37c14c0c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第十一条（节选）　第二级以上计算机信息系统的运营、使用单位应当建立安全保护组织，并报地级以上市人民政府公安机关备案。
并列义务
-/
def check_ff0f08617738_11 : Clause := .both "第二级以上计算机信息系统的运营、使用单位" "建立安全保护组织" "报地级以上市人民政府公安机关备案"
theorem rule_ff0f08617738_11 (f : Key → Fact) :
    evaluate check_ff0f08617738_11 f = .opposed ↔ Opposed check_ff0f08617738_11 f :=
  opposed_iff _ _
example : probes check_ff0f08617738_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第十三条（节选）　计算机信息系统的运营、使用单位及其主管部门应当按照国家规定定期对计算机信息系统开展安全等级测评，并对计算机信息系统安全状况、安全管理制度及措施的落实情况进行自查。
并列义务
-/
def check_ff0f08617738_13 : Clause := .both "计算机信息系统的运营、使用单位及其主管部门" "按照国家规定定期对计算机信息系统开展安全等级测评" "对计算机信息系统安全状况、安全管理制度及措施的落实情况进行自查"
theorem rule_ff0f08617738_13 (f : Key → Fact) :
    evaluate check_ff0f08617738_13 f = .opposed ↔ Opposed check_ff0f08617738_13 f :=
  opposed_iff _ _
example : probes check_ff0f08617738_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
