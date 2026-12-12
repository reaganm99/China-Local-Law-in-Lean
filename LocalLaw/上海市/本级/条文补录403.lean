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

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第四十一条（节选）　经营者以上门方式推销商品的，应当征得被访问消费者的同意。
条件义务
-/
def check_f4f5dee5a30b_41 : Clause := .duty "经营者以上门方式推销商品的" "" "征得被访问消费者的同意"
theorem rule_f4f5dee5a30b_41 (f : Key → Fact) :
    evaluate check_f4f5dee5a30b_41 f = .opposed ↔ Opposed check_f4f5dee5a30b_41 f :=
  opposed_iff _ _
example : probes check_f4f5dee5a30b_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第四十三条（节选）　直播间运营者、直播营销人员发布的直播内容构成商业广告的，应当依法履行广告发布者、广告经营者或者广告代言人的义务并承担相应的责任。
条件义务
-/
def check_f4f5dee5a30b_43 : Clause := .duty "直播间运营者、直播营销人员发布的直播内容构成商业广告的" "" "依法履行广告发布者、广告经营者或者广告代言人的义务并承担相应的责任"
theorem rule_f4f5dee5a30b_43 (f : Key → Fact) :
    evaluate check_f4f5dee5a30b_43 f = .opposed ↔ Opposed check_f4f5dee5a30b_43 f :=
  opposed_iff _ _
example : probes check_f4f5dee5a30b_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第五十三条（节选）　各级人民政府应当对消保委依法履行职责予以指导、支持和帮助，并给予必要的经费保障。
并列义务
-/
def check_f4f5dee5a30b_53 : Clause := .both "各级人民政府" "对消保委依法履行职责予以指导、支持和帮助" "给予必要的经费保障"
theorem rule_f4f5dee5a30b_53 (f : Key → Fact) :
    evaluate check_f4f5dee5a30b_53 f = .opposed ↔ Opposed check_f4f5dee5a30b_53 f :=
  opposed_iff _ _
example : probes check_f4f5dee5a30b_53 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第六十三条（节选）　消保委或者有关行政管理部门进行调解的，消费者应当提供身份证明以及商品实物、购货凭证、服务单据等能够证明消费关系存在的证据。
条件义务
-/
def check_f4f5dee5a30b_63 : Clause := .duty "消保委或者有关行政管理部门进行调解的" "消费者" "提供身份证明以及商品实物、购货凭证、服务单据等能够证明消费关系存在的证据"
theorem rule_f4f5dee5a30b_63 (f : Key → Fact) :
    evaluate check_f4f5dee5a30b_63 f = .opposed ↔ Opposed check_f4f5dee5a30b_63 f :=
  opposed_iff _ _
example : probes check_f4f5dee5a30b_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第二十一条（节选）　城乡消防安全布局不符合消防安全要求的，应当及时调整、完善。
条件义务
-/
def check_7fa2c991aff9_21 : Clause := .duty "城乡消防安全布局不符合消防安全要求的" "" "及时调整、完善"
theorem rule_7fa2c991aff9_21 (f : Key → Fact) :
    evaluate check_7fa2c991aff9_21 f = .opposed ↔ Opposed check_7fa2c991aff9_21 f :=
  opposed_iff _ _
example : probes check_7fa2c991aff9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第二十三条（节选）　公共消防设施、消防装备不足或者不适应实际需要的，应急管理部门应当书面报告本级人民政府。
条件义务
-/
def check_7fa2c991aff9_23 : Clause := .duty "公共消防设施、消防装备不足或者不适应实际需要的" "应急管理部门" "书面报告本级人民政府"
theorem rule_7fa2c991aff9_23 (f : Key → Fact) :
    evaluate check_7fa2c991aff9_23 f = .opposed ↔ Opposed check_7fa2c991aff9_23 f :=
  opposed_iff _ _
example : probes check_7fa2c991aff9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第二十六条（节选）　没有国家标准的，应当符合本市消防技术标准。
条件义务
-/
def check_7fa2c991aff9_26 : Clause := .duty "没有国家标准的" "" "符合本市消防技术标准"
theorem rule_7fa2c991aff9_26 (f : Key → Fact) :
    evaluate check_7fa2c991aff9_26 f = .opposed ↔ Opposed check_7fa2c991aff9_26 f :=
  opposed_iff _ _
example : probes check_7fa2c991aff9_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第三十七条（节选）　生产、储存、销售、运输、携带、使用或者销毁易燃易爆危险物品的，应当遵守国家和本市有关易燃易爆危险物品的安全管理规定。
条件义务
-/
def check_7fa2c991aff9_37 : Clause := .duty "生产、储存、销售、运输、携带、使用或者销毁易燃易爆危险物品的" "" "遵守国家和本市有关易燃易爆危险物品的安全管理规定"
theorem rule_7fa2c991aff9_37 (f : Key → Fact) :
    evaluate check_7fa2c991aff9_37 f = .opposed ↔ Opposed check_7fa2c991aff9_37 f :=
  opposed_iff _ _
example : probes check_7fa2c991aff9_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第四十二条（节选）　生产、储存、经营其他物品的场所与居住场所设置在同一建筑物内的，应当符合国家和本市有关消防安全规定。
条件义务
-/
def check_7fa2c991aff9_42 : Clause := .duty "生产、储存、经营其他物品的场所与居住场所设置在同一建筑物内的" "" "符合国家和本市有关消防安全规定"
theorem rule_7fa2c991aff9_42 (f : Key → Fact) :
    evaluate check_7fa2c991aff9_42 f = .opposed ↔ Opposed check_7fa2c991aff9_42 f :=
  opposed_iff _ _
example : probes check_7fa2c991aff9_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第四十八条（节选）　消防救援机构在消防监督检查中发现有火灾隐患的，应当通知有关单位或者个人立即采取措施消除隐患。
条件义务
-/
def check_7fa2c991aff9_48 : Clause := .duty "消防救援机构在消防监督检查中发现有火灾隐患的" "" "通知有关单位或者个人立即采取措施消除隐患"
theorem rule_7fa2c991aff9_48 (f : Key → Fact) :
    evaluate check_7fa2c991aff9_48 f = .opposed ↔ Opposed check_7fa2c991aff9_48 f :=
  opposed_iff _ _
example : probes check_7fa2c991aff9_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第五十八条（节选）　考核不合格的，不得上岗。
条件禁止
-/
def check_7fa2c991aff9_58 : Clause := .ban "考核不合格的" "" "上岗"
theorem rule_7fa2c991aff9_58 (f : Key → Fact) :
    evaluate check_7fa2c991aff9_58 f = .opposed ↔ Opposed check_7fa2c991aff9_58 f :=
  opposed_iff _ _
example : probes check_7fa2c991aff9_58 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第九条（节选）　未取得清真标志牌的，不得生产、经营清真食品。
条件禁止
-/
def check_75d74e810280_9 : Clause := .ban "未取得清真标志牌的" "" "生产、经营清真食品"
theorem rule_75d74e810280_9 (f : Key → Fact) :
    evaluate check_75d74e810280_9 f = .opposed ↔ Opposed check_75d74e810280_9 f :=
  opposed_iff _ _
example : probes check_75d74e810280_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第十五条（节选）　生产、经营清真食品的，应当按照食用清真食品少数民族的饮食习惯屠宰、加工、制作。
条件义务
-/
def check_75d74e810280_15 : Clause := .duty "生产、经营清真食品的" "" "按照食用清真食品少数民族的饮食习惯屠宰、加工、制作"
theorem rule_75d74e810280_15 (f : Key → Fact) :
    evaluate check_75d74e810280_15 f = .opposed ↔ Opposed check_75d74e810280_15 f :=
  opposed_iff _ _
example : probes check_75d74e810280_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第二十一条（节选）　不具备条件的，应当按照规定发给食用清真食品少数民族职工清真伙食补贴。
条件义务
-/
def check_75d74e810280_21 : Clause := .duty "不具备条件的" "" "按照规定发给食用清真食品少数民族职工清真伙食补贴"
theorem rule_75d74e810280_21 (f : Key → Fact) :
    evaluate check_75d74e810280_21 f = .opposed ↔ Opposed check_75d74e810280_21 f :=
  opposed_iff _ _
example : probes check_75d74e810280_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第九条（节选）　对查证属实的，有关行政管理部门应当按照规定对举报人给予奖励。
条件义务
-/
def check_0ff6f9b14ffd_9 : Clause := .duty "对查证属实的" "有关行政管理部门" "按照规定对举报人给予奖励"
theorem rule_0ff6f9b14ffd_9 (f : Key → Fact) :
    evaluate check_0ff6f9b14ffd_9 f = .opposed ↔ Opposed check_0ff6f9b14ffd_9 f :=
  opposed_iff _ _
example : probes check_0ff6f9b14ffd_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第二十一条（节选）　对燃气用户身份不明或者拒绝身份查验的，不得进行配送。
条件禁止
-/
def check_177d5a71248a_21 : Clause := .ban "对燃气用户身份不明或者拒绝身份查验的" "" "进行配送"
theorem rule_177d5a71248a_21 (f : Key → Fact) :
    evaluate check_177d5a71248a_21 f = .opposed ↔ Opposed check_177d5a71248a_21 f :=
  opposed_iff _ _
example : probes check_177d5a71248a_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第二十三条（节选）　新建建筑使用管道燃气的，应当按照规定安装具有异常情况下切断供气等智能管理功能的燃气计量装置。
条件义务
-/
def check_177d5a71248a_23 : Clause := .duty "新建建筑使用管道燃气的" "" "按照规定安装具有异常情况下切断供气等智能管理功能的燃气计量装置"
theorem rule_177d5a71248a_23 (f : Key → Fact) :
    evaluate check_177d5a71248a_23 f = .opposed ↔ Opposed check_177d5a71248a_23 f :=
  opposed_iff _ _
example : probes check_177d5a71248a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第三十条（节选）　燃气企业应当按照燃气价格和服务收费标准向燃气用户收取燃气费用、相关服务费用，并为燃气用户提供费用查询服务。
并列义务
-/
def check_177d5a71248a_30 : Clause := .both "燃气企业" "按照燃气价格和服务收费标准向燃气用户收取燃气费用、相关服务费用" "为燃气用户提供费用查询服务"
theorem rule_177d5a71248a_30 (f : Key → Fact) :
    evaluate check_177d5a71248a_30 f = .opposed ↔ Opposed check_177d5a71248a_30 f :=
  opposed_iff _ _
example : probes check_177d5a71248a_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第三十三条（节选）　燃气用户需要更换、迁移或者拆除燃气计量装置的，应当向燃气企业办理相应手续。
条件义务
-/
def check_177d5a71248a_33 : Clause := .duty "燃气用户需要更换、迁移或者拆除燃气计量装置的" "" "向燃气企业办理相应手续"
theorem rule_177d5a71248a_33 (f : Key → Fact) :
    evaluate check_177d5a71248a_33 f = .opposed ↔ Opposed check_177d5a71248a_33 f :=
  opposed_iff _ _
example : probes check_177d5a71248a_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第十一条（节选）　特种行业和公共场所经营者及其从业人员发现有违法犯罪活动、违法犯罪嫌疑人、违禁物品或者可疑物品的，应当立即报告公安机关。
条件义务
-/
def check_645beb1a974f_11 : Clause := .duty "特种行业和公共场所经营者及其从业人员发现有违法犯罪活动、违法犯罪嫌疑人、违禁物品或者可疑物品的" "" "立即报告公安机关"
theorem rule_645beb1a974f_11 (f : Key → Fact) :
    evaluate check_645beb1a974f_11 f = .opposed ↔ Opposed check_645beb1a974f_11 f :=
  opposed_iff _ _
example : probes check_645beb1a974f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第六十条（节选）　不能再利用的，应当按照国家和本市有关规定进行安全处置。
条件义务
-/
def check_5065a928fc91_60 : Clause := .duty "不能再利用的" "" "按照国家和本市有关规定进行安全处置"
theorem rule_5065a928fc91_60 (f : Key → Fact) :
    evaluate check_5065a928fc91_60 f = .opposed ↔ Opposed check_5065a928fc91_60 f :=
  opposed_iff _ _
example : probes check_5065a928fc91_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第六十四条（节选）　户外设置照明光源、建筑物外墙采用反光材料的，应当符合国家和本市有关规定、标准规范。
条件义务
-/
def check_5065a928fc91_64 : Clause := .duty "户外设置照明光源、建筑物外墙采用反光材料的" "" "符合国家和本市有关规定、标准规范"
theorem rule_5065a928fc91_64 (f : Key → Fact) :
    evaluate check_5065a928fc91_64 f = .opposed ↔ Opposed check_5065a928fc91_64 f :=
  opposed_iff _ _
example : probes check_5065a928fc91_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第六十六条（节选）　在居民住宅区及其周边设置照明光源的，应当采取合理措施控制光照射向住宅居室窗户外表面的亮度、照度等。
条件义务
-/
def check_5065a928fc91_66 : Clause := .duty "在居民住宅区及其周边设置照明光源的" "" "采取合理措施控制光照射向住宅居室窗户外表面的亮度、照度等"
theorem rule_5065a928fc91_66 (f : Key → Fact) :
    evaluate check_5065a928fc91_66 f = .opposed ↔ Opposed check_5065a928fc91_66 f :=
  opposed_iff _ _
example : probes check_5065a928fc91_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第七十条（节选）　市和区生态环境部门应当按照规定采集、记录排污单位、第三方机构等企业及相关负责人环境信用信息，并定期进行信用评价。
并列义务
-/
def check_5065a928fc91_70 : Clause := .both "市和区生态环境部门" "按照规定采集、记录排污单位、第三方机构等企业及相关负责人环境信用信息" "定期进行信用评价"
theorem rule_5065a928fc91_70 (f : Key → Fact) :
    evaluate check_5065a928fc91_70 f = .opposed ↔ Opposed check_5065a928fc91_70 f :=
  opposed_iff _ _
example : probes check_5065a928fc91_70 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第十四条（节选）　已有的生活垃圾收集设施不符合生活垃圾分类标准的，应当予以改造。
条件义务
-/
def check_247de5fb2342_14 : Clause := .duty "已有的生活垃圾收集设施不符合生活垃圾分类标准的" "" "予以改造"
theorem rule_247de5fb2342_14 (f : Key → Fact) :
    evaluate check_247de5fb2342_14 f = .opposed ↔ Opposed check_247de5fb2342_14 f :=
  opposed_iff _ _
example : probes check_247de5fb2342_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第十九条（节选）　快递企业在本市开展经营活动的，应当使用电子运单和环保箱（袋）、环保胶带等环保包装。
条件义务
-/
def check_247de5fb2342_19 : Clause := .duty "快递企业在本市开展经营活动的" "" "使用电子运单和环保箱（袋）、环保胶带等环保包装"
theorem rule_247de5fb2342_19 (f : Key → Fact) :
    evaluate check_247de5fb2342_19 f = .opposed ↔ Opposed check_247de5fb2342_19 f :=
  opposed_iff _ _
example : probes check_247de5fb2342_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第二十条（节选）　新建农贸市场、标准化菜场的，应当按照标准同步配置湿垃圾就地处理设施。
条件义务
-/
def check_247de5fb2342_20 : Clause := .duty "新建农贸市场、标准化菜场的" "" "按照标准同步配置湿垃圾就地处理设施"
theorem rule_247de5fb2342_20 (f : Key → Fact) :
    evaluate check_247de5fb2342_20 f = .opposed ↔ Opposed check_247de5fb2342_20 f :=
  opposed_iff _ _
example : probes check_247de5fb2342_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第二十六条（节选）　市绿化市容部门应当制定分类收集容器设置规范，并向社会公布。
并列义务
-/
def check_247de5fb2342_26 : Clause := .both "市绿化市容部门" "制定分类收集容器设置规范" "向社会公布"
theorem rule_247de5fb2342_26 (f : Key → Fact) :
    evaluate check_247de5fb2342_26 f = .opposed ↔ Opposed check_247de5fb2342_26 f :=
  opposed_iff _ _
example : probes check_247de5fb2342_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第二十七条（节选）　管理责任人按照规定履行管理职责的，有关单位和个人应当予以配合。
条件义务
-/
def check_247de5fb2342_27 : Clause := .duty "管理责任人按照规定履行管理职责的" "有关单位和个人" "予以配合"
theorem rule_247de5fb2342_27 (f : Key → Fact) :
    evaluate check_247de5fb2342_27 f = .opposed ↔ Opposed check_247de5fb2342_27 f :=
  opposed_iff _ _
example : probes check_247de5fb2342_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第二十四条（节选）　公安机关依法不予立案的，应当将案件予以退回。
条件义务
-/
def check_e20ebd3c05f8_24 : Clause := .duty "公安机关依法不予立案的" "" "将案件予以退回"
theorem rule_e20ebd3c05f8_24 (f : Key → Fact) :
    evaluate check_e20ebd3c05f8_24 f = .opposed ↔ Opposed check_e20ebd3c05f8_24 f :=
  opposed_iff _ _
example : probes check_e20ebd3c05f8_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第二十五条（节选）　当事人不愿调解或者调解不成的，应当依法作出处理。
条件义务
-/
def check_e20ebd3c05f8_25 : Clause := .duty "当事人不愿调解或者调解不成的" "" "依法作出处理"
theorem rule_e20ebd3c05f8_25 (f : Key → Fact) :
    evaluate check_e20ebd3c05f8_25 f = .opposed ↔ Opposed check_e20ebd3c05f8_25 f :=
  opposed_iff _ _
example : probes check_e20ebd3c05f8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第三十九条（节选）　未按照要求提交的，会展举办单位不得允许其参加会展相关活动。
条件禁止
-/
def check_e20ebd3c05f8_39 : Clause := .ban "未按照要求提交的" "会展举办单位" "允许其参加会展相关活动"
theorem rule_e20ebd3c05f8_39 (f : Key → Fact) :
    evaluate check_e20ebd3c05f8_39 f = .opposed ↔ Opposed check_e20ebd3c05f8_39 f :=
  opposed_iff _ _
example : probes check_e20ebd3c05f8_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第十一条（节选）　公共信用信息提供单位应当按照本市公共信用信息目录要求及时、准确、完整地提供公共信用信息，并提供该单位认定信息主体遵守法定义务、履行约定义务情况的判决书、裁定书、行政处罚决定书等生效法律文书。
并列义务
-/
def check_a75a1106ebe2_11 : Clause := .both "公共信用信息提供单位" "按照本市公共信用信息目录要求及时、准确、完整地提供公共信用信息" "提供该单位认定信息主体遵守法定义务、履行约定义务情况的判决书、裁定书、行政处罚决定书等生效法律文书"
theorem rule_a75a1106ebe2_11 (f : Key → Fact) :
    evaluate check_a75a1106ebe2_11 f = .opposed ↔ Opposed check_a75a1106ebe2_11 f :=
  opposed_iff _ _
example : probes check_a75a1106ebe2_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第二十五条（节选）　行政机关公布严重失信主体名单的，应当同时公开名单的列入、移出条件和救济途径。
条件义务
-/
def check_a75a1106ebe2_25 : Clause := .duty "行政机关公布严重失信主体名单的" "" "同时公开名单的列入、移出条件和救济途径"
theorem rule_a75a1106ebe2_25 (f : Key → Fact) :
    evaluate check_a75a1106ebe2_25 f = .opposed ↔ Opposed check_a75a1106ebe2_25 f :=
  opposed_iff _ _
example : probes check_a75a1106ebe2_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第十五条（节选）　物业服务企业应当协助公安机关维护其服务区域的治安秩序，并依照物业服务合同履行维护公共秩序的职责。
并列义务
-/
def check_b665fd80fd95_15 : Clause := .both "物业服务企业" "协助公安机关维护其服务区域的治安秩序" "依照物业服务合同履行维护公共秩序的职责"
theorem rule_b665fd80fd95_15 (f : Key → Fact) :
    evaluate check_b665fd80fd95_15 f = .opposed ↔ Opposed check_b665fd80fd95_15 f :=
  opposed_iff _ _
example : probes check_b665fd80fd95_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第二十一条（节选）　经批准拆除社区公共文化设施或者改变其功能、用途的，应当坚持先建设后拆除或者建设拆除同时进行的原则。
条件义务
-/
def check_4634fbdddd88_21 : Clause := .duty "经批准拆除社区公共文化设施或者改变其功能、用途的" "" "坚持先建设后拆除或者建设拆除同时进行的原则"
theorem rule_4634fbdddd88_21 (f : Key → Fact) :
    evaluate check_4634fbdddd88_21 f = .opposed ↔ Opposed check_4634fbdddd88_21 f :=
  opposed_iff _ _
example : probes check_4634fbdddd88_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第八条（节选）　各级人民政府应当对禁毒社会工作者和志愿者进行指导、培训，并提供必要的工作条件。
并列义务
-/
def check_65323869b786_8 : Clause := .both "各级人民政府" "对禁毒社会工作者和志愿者进行指导、培训" "提供必要的工作条件"
theorem rule_65323869b786_8 (f : Key → Fact) :
    evaluate check_65323869b786_8 f = .opposed ↔ Opposed check_65323869b786_8 f :=
  opposed_iff _ _
example : probes check_65323869b786_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第十五条（节选）　因自然灾害、环境变化等情况致使种质资源受到威胁或者破坏的，农业农村、林业部门应当及时组织抢救性收集、保护。
条件义务
-/
def check_9e25e61ea8fc_15 : Clause := .duty "因自然灾害、环境变化等情况致使种质资源受到威胁或者破坏的" "农业农村、林业部门" "及时组织抢救性收集、保护"
theorem rule_9e25e61ea8fc_15 (f : Key → Fact) :
    evaluate check_9e25e61ea8fc_15 f = .opposed ↔ Opposed check_9e25e61ea8fc_15 f :=
  opposed_iff _ _
example : probes check_9e25e61ea8fc_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第十九条（节选）　种质资源保护单位向申请人提供种质资源的，应当与申请人就提供种质资源的品种、数量、费用、用途以及利用情况反馈等事项进行约定。
条件义务
-/
def check_9e25e61ea8fc_19 : Clause := .duty "种质资源保护单位向申请人提供种质资源的" "" "与申请人就提供种质资源的品种、数量、费用、用途以及利用情况反馈等事项进行约定"
theorem rule_9e25e61ea8fc_19 (f : Key → Fact) :
    evaluate check_9e25e61ea8fc_19 f = .opposed ↔ Opposed check_9e25e61ea8fc_19 f :=
  opposed_iff _ _
example : probes check_9e25e61ea8fc_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第三十一条（节选）　种子生产经营者委托生产、销售种子的，应当就委托生产或者销售的农作物和林木种类、品种名称、委托期限以及双方的权利义务、违约责任、纠纷处理方式等事项进行约定。
条件义务
-/
def check_9e25e61ea8fc_31 : Clause := .duty "种子生产经营者委托生产、销售种子的" "" "就委托生产或者销售的农作物和林木种类、品种名称、委托期限以及双方的权利义务、违约责任、纠纷处理方式等事项进行约定"
theorem rule_9e25e61ea8fc_31 (f : Key → Fact) :
    evaluate check_9e25e61ea8fc_31 f = .opposed ↔ Opposed check_9e25e61ea8fc_31 f :=
  opposed_iff _ _
example : probes check_9e25e61ea8fc_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第二十六条（节选）　项目管理机构应当在项目合同中明确科普工作任务，并将完成情况纳入综合绩效评价。
并列义务
-/
def check_0001d21d3106_26 : Clause := .both "项目管理机构" "在项目合同中明确科普工作任务" "将完成情况纳入综合绩效评价"
theorem rule_0001d21d3106_26 (f : Key → Fact) :
    evaluate check_0001d21d3106_26 f = .opposed ↔ Opposed check_0001d21d3106_26 f :=
  opposed_iff _ _
example : probes check_0001d21d3106_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第二十一条（节选）　确因储备数量增加、仓储设施建设改造等特殊情况需要临时在本市行政区域内跨区储存的，区粮食物资储备部门应当事先将相关情况报告市粮食物资储备部门。
条件义务
-/
def check_184b7bdb6999_21 : Clause := .duty "确因储备数量增加、仓储设施建设改造等特殊情况需要临时在本市行政区域内跨区储存的" "区粮食物资储备部门" "事先将相关情况报告市粮食物资储备部门"
theorem rule_184b7bdb6999_21 (f : Key → Fact) :
    evaluate check_184b7bdb6999_21 f = .opposed ↔ Opposed check_184b7bdb6999_21 f :=
  opposed_iff _ _
example : probes check_184b7bdb6999_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第二十三条（节选）　不符合要求的，不得入库。
条件禁止
-/
def check_184b7bdb6999_23 : Clause := .ban "不符合要求的" "" "入库"
theorem rule_184b7bdb6999_23 (f : Key → Fact) :
    evaluate check_184b7bdb6999_23 f = .opposed ↔ Opposed check_184b7bdb6999_23 f :=
  opposed_iff _ _
example : probes check_184b7bdb6999_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第四十七条（节选）　因执行粮食应急处置措施给有关单位和个人造成损失的，市、区人民政府应当按照规定予以公平、合理补偿。
条件义务
-/
def check_184b7bdb6999_47 : Clause := .duty "因执行粮食应急处置措施给有关单位和个人造成损失的" "市、区人民政府" "按照规定予以公平、合理补偿"
theorem rule_184b7bdb6999_47 (f : Key → Fact) :
    evaluate check_184b7bdb6999_47 f = .opposed ↔ Opposed check_184b7bdb6999_47 f :=
  opposed_iff _ _
example : probes check_184b7bdb6999_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第三十一条（节选）　学校或者单位、当地公安机关送诊的，应当以书面形式通知其近亲属。
条件义务
-/
def check_fa1fa3a5574d_31 : Clause := .duty "学校或者单位、当地公安机关送诊的" "" "以书面形式通知其近亲属"
theorem rule_fa1fa3a5574d_31 (f : Key → Fact) :
    evaluate check_fa1fa3a5574d_31 f = .opposed ↔ Opposed check_fa1fa3a5574d_31 f :=
  opposed_iff _ _
example : probes check_fa1fa3a5574d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第三十五条（节选）　诊断结论、病情评估表明就诊者为严重精神障碍患者并已经发生危害他人安全的行为或者有危害他人安全的危险的，应当对其实施住院治疗。
条件义务
-/
def check_fa1fa3a5574d_35 : Clause := .duty "诊断结论、病情评估表明就诊者为严重精神障碍患者并已经发生危害他人安全的行为或者有危害他人安全的危险的" "" "对其实施住院治疗"
theorem rule_fa1fa3a5574d_35 (f : Key → Fact) :
    evaluate check_fa1fa3a5574d_35 f = .opposed ↔ Opposed check_fa1fa3a5574d_35 f :=
  opposed_iff _ _
example : probes check_fa1fa3a5574d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第三十八条（节选）　诊断结论表明精神障碍患者需要住院治疗的，精神卫生医疗机构应当出具书面通知。
条件义务
-/
def check_fa1fa3a5574d_38 : Clause := .duty "诊断结论表明精神障碍患者需要住院治疗的" "精神卫生医疗机构" "出具书面通知"
theorem rule_fa1fa3a5574d_38 (f : Key → Fact) :
    evaluate check_fa1fa3a5574d_38 f = .opposed ↔ Opposed check_fa1fa3a5574d_38 f :=
  opposed_iff _ _
example : probes check_fa1fa3a5574d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第四十一条（节选）　住院精神障碍患者符合出院条件的，应当及时办理出院手续。
条件义务
-/
def check_fa1fa3a5574d_41 : Clause := .duty "住院精神障碍患者符合出院条件的" "" "及时办理出院手续"
theorem rule_fa1fa3a5574d_41 (f : Key → Fact) :
    evaluate check_fa1fa3a5574d_41 f = .opposed ↔ Opposed check_fa1fa3a5574d_41 f :=
  opposed_iff _ _
example : probes check_fa1fa3a5574d_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第四十二条（节选）　精神障碍患者或者其监护人对医学诊断证明中的结论提出异议的，出具医学诊断证明的精神卫生医疗机构应当组织两名以上精神科执业医师（其中至少有一名具有副主任医师以上职称）进行医学诊断证明的复核。
条件义务
-/
def check_fa1fa3a5574d_42 : Clause := .duty "精神障碍患者或者其监护人对医学诊断证明中的结论提出异议的" "出具医学诊断证明的精神卫生医疗机构" "组织两名以上精神科执业医师（其中至少有一名具有副主任医师以上职称）进行医学诊断证明的复核"
theorem rule_fa1fa3a5574d_42 (f : Key → Fact) :
    evaluate check_fa1fa3a5574d_42 f = .opposed ↔ Opposed check_fa1fa3a5574d_42 f :=
  opposed_iff _ _
example : probes check_fa1fa3a5574d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第四十九条（节选）　因医学教学、学术交流、宣传教育等需要在公开场合介绍精神障碍患者的病情资料的，应当隐去能够识别该精神障碍患者身份的资料。
条件义务
-/
def check_fa1fa3a5574d_49 : Clause := .duty "因医学教学、学术交流、宣传教育等需要在公开场合介绍精神障碍患者的病情资料的" "" "隐去能够识别该精神障碍患者身份的资料"
theorem rule_fa1fa3a5574d_49 (f : Key → Fact) :
    evaluate check_fa1fa3a5574d_49 f = .opposed ↔ Opposed check_fa1fa3a5574d_49 f :=
  opposed_iff _ _
example : probes check_fa1fa3a5574d_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第五十八条（节选）　民政部门应当会同相关部门确定精神障碍患者医疗救助的内容和标准，并依法给予医疗救助和适当的生活救助。
并列义务
-/
def check_fa1fa3a5574d_58 : Clause := .both "民政部门" "会同相关部门确定精神障碍患者医疗救助的内容和标准" "依法给予医疗救助和适当的生活救助"
theorem rule_fa1fa3a5574d_58 (f : Key → Fact) :
    evaluate check_fa1fa3a5574d_58 f = .opposed ↔ Opposed check_fa1fa3a5574d_58 f :=
  opposed_iff _ _
example : probes check_fa1fa3a5574d_58 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第六十三条（节选）　接到投诉举报的部门应当按照规定及时处理，并将处理结果反馈投诉举报人。
并列义务
-/
def check_fa1fa3a5574d_63 : Clause := .both "接到投诉举报的部门" "按照规定及时处理" "将处理结果反馈投诉举报人"
theorem rule_fa1fa3a5574d_63 (f : Key → Fact) :
    evaluate check_fa1fa3a5574d_63 f = .opposed ↔ Opposed check_fa1fa3a5574d_63 f :=
  opposed_iff _ _
example : probes check_fa1fa3a5574d_63 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第三十三条（节选）　红十字会开展定向募捐的，应当及时向捐赠人告知募捐情况、募得款物的管理使用情况。
条件义务
-/
def check_ed8919f13dc8_33 : Clause := .duty "红十字会开展定向募捐的" "" "及时向捐赠人告知募捐情况、募得款物的管理使用情况"
theorem rule_ed8919f13dc8_33 (f : Key → Fact) :
    evaluate check_ed8919f13dc8_33 f = .opposed ↔ Opposed check_ed8919f13dc8_33 f :=
  opposed_iff _ _
example : probes check_ed8919f13dc8_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第三十八条（节选）　受理投诉、举报的部门应当及时调查处理，并将调查处理结果反馈投诉人、举报人。
并列义务
-/
def check_ed8919f13dc8_38 : Clause := .both "受理投诉、举报的部门" "及时调查处理" "将调查处理结果反馈投诉人、举报人"
theorem rule_ed8919f13dc8_38 (f : Key → Fact) :
    evaluate check_ed8919f13dc8_38 f = .opposed ↔ Opposed check_ed8919f13dc8_38 f :=
  opposed_iff _ _
example : probes check_ed8919f13dc8_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第二十五条（节选）　红色旧址、遗址、纪念设施或者场所开放或者服务项目收取费用的，应当对未成年人、成年学生、教师、老年人、残疾人、军人和消防救援人员等实施免费或者其他优惠。
条件义务
-/
def check_37432314a98e_25 : Clause := .duty "红色旧址、遗址、纪念设施或者场所开放或者服务项目收取费用的" "" "对未成年人、成年学生、教师、老年人、残疾人、军人和消防救援人员等实施免费或者其他优惠"
theorem rule_37432314a98e_25 (f : Key → Fact) :
    evaluate check_37432314a98e_25 f = .opposed ↔ Opposed check_37432314a98e_25 f :=
  opposed_iff _ _
example : probes check_37432314a98e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第三十六条（节选）　市和区人民政府统计机构接到有关违反统计工作规定的举报的，应当依法及时核实处理。
条件义务
-/
def check_09241ef1afe9_36 : Clause := .duty "市和区人民政府统计机构接到有关违反统计工作规定的举报的" "" "依法及时核实处理"
theorem rule_09241ef1afe9_36 (f : Key → Fact) :
    evaluate check_09241ef1afe9_36 f = .opposed ↔ Opposed check_09241ef1afe9_36 f :=
  opposed_iff _ _
example : probes check_09241ef1afe9_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第二十四条（节选）　公共绿地和行道树全部或者部分使用国有资金进行养护的，应当通过招标方式确定养护单位。
条件义务
-/
def check_56ed3d6c96c9_24 : Clause := .duty "公共绿地和行道树全部或者部分使用国有资金进行养护的" "" "通过招标方式确定养护单位"
theorem rule_56ed3d6c96c9_24 (f : Key → Fact) :
    evaluate check_56ed3d6c96c9_24 f = .opposed ↔ Opposed check_56ed3d6c96c9_24 f :=
  opposed_iff _ _
example : probes check_56ed3d6c96c9_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第十五条（节选）　委托实施职业学校教育的，应当签订委托合同。
条件义务
-/
def check_e2b9ecad8a81_15 : Clause := .duty "委托实施职业学校教育的" "" "签订委托合同"
theorem rule_e2b9ecad8a81_15 (f : Key → Fact) :
    evaluate check_e2b9ecad8a81_15 f = .opposed ↔ Opposed check_e2b9ecad8a81_15 f :=
  opposed_iff _ _
example : probes check_e2b9ecad8a81_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第二十条（节选）　职业学校变更举办者或者分立、合并、终止的，应当依法进行清算。
条件义务
-/
def check_e2b9ecad8a81_20 : Clause := .duty "职业学校变更举办者或者分立、合并、终止的" "" "依法进行清算"
theorem rule_e2b9ecad8a81_20 (f : Key → Fact) :
    evaluate check_e2b9ecad8a81_20 f = .opposed ↔ Opposed check_e2b9ecad8a81_20 f :=
  opposed_iff _ _
example : probes check_e2b9ecad8a81_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第三十条（节选）　高等职业学校学生获得金融机构助学贷款的，政府应当给予其与普通高等学校学生同等的贴息待遇。
条件义务
-/
def check_e2b9ecad8a81_30 : Clause := .duty "高等职业学校学生获得金融机构助学贷款的" "政府" "给予其与普通高等学校学生同等的贴息待遇"
theorem rule_e2b9ecad8a81_30 (f : Key → Fact) :
    evaluate check_e2b9ecad8a81_30 f = .opposed ↔ Opposed check_e2b9ecad8a81_30 f :=
  opposed_iff _ _
example : probes check_e2b9ecad8a81_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第三十二条（节选）　委托实施职业培训的，应当签订委托合同。
条件义务
-/
def check_e2b9ecad8a81_32 : Clause := .duty "委托实施职业培训的" "" "签订委托合同"
theorem rule_e2b9ecad8a81_32 (f : Key → Fact) :
    evaluate check_e2b9ecad8a81_32 f = .opposed ↔ Opposed check_e2b9ecad8a81_32 f :=
  opposed_iff _ _
example : probes check_e2b9ecad8a81_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第三十五条（节选）　举办者联合办学的，应当签订联合办学合同。
条件义务
-/
def check_e2b9ecad8a81_35 : Clause := .duty "举办者联合办学的" "" "签订联合办学合同"
theorem rule_e2b9ecad8a81_35 (f : Key → Fact) :
    evaluate check_e2b9ecad8a81_35 f = .opposed ↔ Opposed check_e2b9ecad8a81_35 f :=
  opposed_iff _ _
example : probes check_e2b9ecad8a81_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第十三条（节选）　单位使用新化学品作为生产原材料的，应当在使用前向市卫生行政管理部门登记备案并提供其毒性评审资料。
条件义务
-/
def check_7e65e32e17f3_13 : Clause := .duty "单位使用新化学品作为生产原材料的" "" "在使用前向市卫生行政管理部门登记备案并提供其毒性评审资料"
theorem rule_7e65e32e17f3_13 (f : Key → Fact) :
    evaluate check_7e65e32e17f3_13 f = .opposed ↔ Opposed check_7e65e32e17f3_13 f :=
  opposed_iff _ _
example : probes check_7e65e32e17f3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第二十条（节选）　作业场所职业危害因素的浓度或者强度超过国家和本市卫生标准的，单位应当及时采取有效的治理措施。
条件义务
-/
def check_7e65e32e17f3_20 : Clause := .duty "作业场所职业危害因素的浓度或者强度超过国家和本市卫生标准的" "单位" "及时采取有效的治理措施"
theorem rule_7e65e32e17f3_20 (f : Key → Fact) :
    evaluate check_7e65e32e17f3_20 f = .opposed ↔ Opposed check_7e65e32e17f3_20 f :=
  opposed_iff _ _
example : probes check_7e65e32e17f3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第二十条（节选）　码头前沿水域发生淤浅造成航道淤积的，有关责任人应当在市、区交通行政管理部门规定的期限内疏浚。
条件义务
-/
def check_3b2b686147cd_20 : Clause := .duty "码头前沿水域发生淤浅造成航道淤积的" "有关责任人" "在市、区交通行政管理部门规定的期限内疏浚"
theorem rule_3b2b686147cd_20 (f : Key → Fact) :
    evaluate check_3b2b686147cd_20 f = .opposed ↔ Opposed check_3b2b686147cd_20 f :=
  opposed_iff _ _
example : probes check_3b2b686147cd_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第二十一条（节选）　种植植物、修建或者设置建筑物、构筑物或者其他与通航有关的设施的，不得影响航标的正常效能。
条件禁止
-/
def check_3b2b686147cd_21 : Clause := .ban "种植植物、修建或者设置建筑物、构筑物或者其他与通航有关的设施的" "" "影响航标的正常效能"
theorem rule_3b2b686147cd_21 (f : Key → Fact) :
    evaluate check_3b2b686147cd_21 f = .opposed ↔ Opposed check_3b2b686147cd_21 f :=
  opposed_iff _ _
example : probes check_3b2b686147cd_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第二十五条（节选）　未进行航道通航条件影响评价或者经审核认为建设项目不符合规定的，建设单位不得建设。
条件禁止
-/
def check_3b2b686147cd_25 : Clause := .ban "未进行航道通航条件影响评价或者经审核认为建设项目不符合规定的" "建设单位" "建设"
theorem rule_3b2b686147cd_25 (f : Key → Fact) :
    evaluate check_3b2b686147cd_25 f = .opposed ↔ Opposed check_3b2b686147cd_25 f :=
  opposed_iff _ _
example : probes check_3b2b686147cd_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第三十条（节选）　调水、泄水影响航道通航条件的，水行政管理部门应当在四十八小时之前通知市、区交通行政管理部门和国家海事管理机构。
条件义务
-/
def check_3b2b686147cd_30 : Clause := .duty "调水、泄水影响航道通航条件的" "水行政管理部门" "在四十八小时之前通知市、区交通行政管理部门和国家海事管理机构"
theorem rule_3b2b686147cd_30 (f : Key → Fact) :
    evaluate check_3b2b686147cd_30 f = .opposed ↔ Opposed check_3b2b686147cd_30 f :=
  opposed_iff _ _
example : probes check_3b2b686147cd_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第三十四条（节选）　航道养护计划中涉及与长江三角洲区域其他省连通的高等级航道的，市、区交通行政管理部门应当在航道养护周期、养护标准等方面与相关省、市进行协商。
条件义务
-/
def check_3b2b686147cd_34 : Clause := .duty "航道养护计划中涉及与长江三角洲区域其他省连通的高等级航道的" "市、区交通行政管理部门" "在航道养护周期、养护标准等方面与相关省、市进行协商"
theorem rule_3b2b686147cd_34 (f : Key → Fact) :
    evaluate check_3b2b686147cd_34 f = .opposed ↔ Opposed check_3b2b686147cd_34 f :=
  opposed_iff _ _
example : probes check_3b2b686147cd_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第十四条（节选）　船舶使用生活污水处理装置、油水分离器等防污染设施的，应当做好维护保养和记录。
条件义务
-/
def check_9a97b3fe4cc8_14 : Clause := .duty "船舶使用生活污水处理装置、油水分离器等防污染设施的" "" "做好维护保养和记录"
theorem rule_9a97b3fe4cc8_14 (f : Key → Fact) :
    evaluate check_9a97b3fe4cc8_14 f = .opposed ↔ Opposed check_9a97b3fe4cc8_14 f :=
  opposed_iff _ _
example : probes check_9a97b3fe4cc8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第十五条（节选）　港口、码头、装卸站、船舶修造厂、水上服务区和其他船舶污染物接收单位应当按照规定接收船舶水污染物，并向船方出具符合船舶污染防治主管部门要求的接收单证。
并列义务
-/
def check_9a97b3fe4cc8_15 : Clause := .both "港口、码头、装卸站、船舶修造厂、水上服务区和其他船舶污染物接收单位" "按照规定接收船舶水污染物" "向船方出具符合船舶污染防治主管部门要求的接收单证"
theorem rule_9a97b3fe4cc8_15 (f : Key → Fact) :
    evaluate check_9a97b3fe4cc8_15 f = .opposed ↔ Opposed check_9a97b3fe4cc8_15 f :=
  opposed_iff _ _
example : probes check_9a97b3fe4cc8_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第二十八条（节选）　岸电未覆盖所有泊位的，港口经营人应当为具备受电设施的靠港船舶优先安排岸电泊位进行港口作业。
条件义务
-/
def check_9a97b3fe4cc8_28 : Clause := .duty "岸电未覆盖所有泊位的" "港口经营人" "为具备受电设施的靠港船舶优先安排岸电泊位进行港口作业"
theorem rule_9a97b3fe4cc8_28 (f : Key → Fact) :
    evaluate check_9a97b3fe4cc8_28 f = .opposed ↔ Opposed check_9a97b3fe4cc8_28 f :=
  opposed_iff _ _
example : probes check_9a97b3fe4cc8_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第三十四条（节选）　船舶运输散发有毒有害气体或者粉尘物质等货物的，应当采取封闭或者其他防护措施。
条件义务
-/
def check_9a97b3fe4cc8_34 : Clause := .duty "船舶运输散发有毒有害气体或者粉尘物质等货物的" "" "采取封闭或者其他防护措施"
theorem rule_9a97b3fe4cc8_34 (f : Key → Fact) :
    evaluate check_9a97b3fe4cc8_34 f = .opposed ↔ Opposed check_9a97b3fe4cc8_34 f :=
  opposed_iff _ _
example : probes check_9a97b3fe4cc8_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第二十四条（节选）　高耗水工业企业用水水平超过用水定额的，应当限期进行节水改造。
条件义务
-/
def check_00e95d6e8d64_24 : Clause := .duty "高耗水工业企业用水水平超过用水定额的" "" "限期进行节水改造"
theorem rule_00e95d6e8d64_24 (f : Key → Fact) :
    evaluate check_00e95d6e8d64_24 f = .opposed ↔ Opposed check_00e95d6e8d64_24 f :=
  opposed_iff _ _
example : probes check_00e95d6e8d64_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第十六条（节选）　市和区人民政府应当对各自监控的用能单位的节能降碳目标完成和节能降碳措施落实情况进行年度评价，并将评价结果向社会公布。
并列义务
-/
def check_0ed908e1adff_16 : Clause := .both "市和区人民政府" "对各自监控的用能单位的节能降碳目标完成和节能降碳措施落实情况进行年度评价" "将评价结果向社会公布"
theorem rule_0ed908e1adff_16 (f : Key → Fact) :
    evaluate check_0ed908e1adff_16 f = .opposed ↔ Opposed check_0ed908e1adff_16 f :=
  opposed_iff _ _
example : probes check_0ed908e1adff_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第二十一条（节选）　高耗能特种设备在安装、改造和重大维修后对能源效率有影响的，应当进行能源效率检测。
条件义务
-/
def check_0ed908e1adff_21 : Clause := .duty "高耗能特种设备在安装、改造和重大维修后对能源效率有影响的" "" "进行能源效率检测"
theorem rule_0ed908e1adff_21 (f : Key → Fact) :
    evaluate check_0ed908e1adff_21 f = .opposed ↔ Opposed check_0ed908e1adff_21 f :=
  opposed_iff _ _
example : probes check_0ed908e1adff_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第二十三条（节选）　医疗器械注册申请人申报已取得进口或者境内医疗器械产品注册证的医疗器械转入本市生产的，应当按照规定办理产品注册、生产许可。
条件义务
-/
def check_0b9a2e7e1cb4_23 : Clause := .duty "医疗器械注册申请人申报已取得进口或者境内医疗器械产品注册证的医疗器械转入本市生产的" "" "按照规定办理产品注册、生产许可"
theorem rule_0b9a2e7e1cb4_23 (f : Key → Fact) :
    evaluate check_0b9a2e7e1cb4_23 f = .opposed ↔ Opposed check_0b9a2e7e1cb4_23 f :=
  opposed_iff _ _
example : probes check_0b9a2e7e1cb4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第四十三条（节选）　行业协会商会召开重要会议、举办重要活动、开展涉外活动、发生重大变化或者存在其他重大事项的，应当按照规定程序、时限等要求向登记管理机关、行业管理部门、业务主管单位报告。
条件义务
-/
def check_3795c534d58a_43 : Clause := .duty "行业协会商会召开重要会议、举办重要活动、开展涉外活动、发生重大变化或者存在其他重大事项的" "" "按照规定程序、时限等要求向登记管理机关、行业管理部门、业务主管单位报告"
theorem rule_3795c534d58a_43 (f : Key → Fact) :
    evaluate check_3795c534d58a_43 f = .opposed ↔ Opposed check_3795c534d58a_43 f :=
  opposed_iff _ _
example : probes check_3795c534d58a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第十一条（节选）　区人民政府应当建立区级职能部门将职责范围内的行政事务交由街道办事处承担的审核机制，并在审核过程中听取街道办事处的意见。
并列义务
-/
def check_bc3d8a37042e_11 : Clause := .both "区人民政府" "建立区级职能部门将职责范围内的行政事务交由街道办事处承担的审核机制" "在审核过程中听取街道办事处的意见"
theorem rule_bc3d8a37042e_11 (f : Key → Fact) :
    evaluate check_bc3d8a37042e_11 f = .opposed ↔ Opposed check_bc3d8a37042e_11 f :=
  opposed_iff _ _
example : probes check_bc3d8a37042e_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第八条（节选）　市规划资源行政管理部门应当会同市发展改革、建设、交通等相关行政管理部门和轨道交通企业组织编制网络系统规划、选线专项规划，并划定轨道交通规划控制区。
并列义务
-/
def check_a0188ff8101d_8 : Clause := .both "市规划资源行政管理部门" "会同市发展改革、建设、交通等相关行政管理部门和轨道交通企业组织编制网络系统规划、选线专项规划" "划定轨道交通规划控制区"
theorem rule_a0188ff8101d_8 (f : Key → Fact) :
    evaluate check_a0188ff8101d_8 f = .opposed ↔ Opposed check_a0188ff8101d_8 f :=
  opposed_iff _ _
example : probes check_a0188ff8101d_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第四十条（节选）　发现道路交通拥堵的，公安机关应当及时派员进行指挥疏导。
条件义务
-/
def check_6554fedcb342_40 : Clause := .duty "发现道路交通拥堵的" "公安机关" "及时派员进行指挥疏导"
theorem rule_6554fedcb342_40 (f : Key → Fact) :
    evaluate check_6554fedcb342_40 f = .opposed ↔ Opposed check_6554fedcb342_40 f :=
  opposed_iff _ _
example : probes check_6554fedcb342_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第六十八条（节选）　城管执法部门在执法过程中发现道路交通违法行为的，应当将相关信息通知公安机关或者交通行政管理部门。
条件义务
-/
def check_6554fedcb342_68 : Clause := .duty "城管执法部门在执法过程中发现道路交通违法行为的" "" "将相关信息通知公安机关或者交通行政管理部门"
theorem rule_6554fedcb342_68 (f : Key → Fact) :
    evaluate check_6554fedcb342_68 f = .opposed ↔ Opposed check_6554fedcb342_68 f :=
  opposed_iff _ _
example : probes check_6554fedcb342_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第七十一条（节选）　考核不合格的，不得上岗。
条件禁止
-/
def check_6554fedcb342_71 : Clause := .ban "考核不合格的" "" "上岗"
theorem rule_6554fedcb342_71 (f : Key → Fact) :
    evaluate check_6554fedcb342_71 f = .opposed ↔ Opposed check_6554fedcb342_71 f :=
  opposed_iff _ _
example : probes check_6554fedcb342_71 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第五条（节选）　从事客运经营、货运经营、客运站经营、货运站经营、机动车维修经营、机动车驾驶员培训的，应当具备国家规定的与其经营业务相适应的条件。
条件义务
-/
def check_2306ce51d710_5 : Clause := .duty "从事客运经营、货运经营、客运站经营、货运站经营、机动车维修经营、机动车驾驶员培训的" "" "具备国家规定的与其经营业务相适应的条件"
theorem rule_2306ce51d710_5 (f : Key → Fact) :
    evaluate check_2306ce51d710_5 f = .opposed ↔ Opposed check_2306ce51d710_5 f :=
  opposed_iff _ _
example : probes check_2306ce51d710_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第九条（节选）　道路运输经营者应当遵守国家和本市价格规定，并按照规定明码标价。
并列义务
-/
def check_2306ce51d710_9 : Clause := .both "道路运输经营者" "遵守国家和本市价格规定" "按照规定明码标价"
theorem rule_2306ce51d710_9 (f : Key → Fact) :
    evaluate check_2306ce51d710_9 f = .opposed ↔ Opposed check_2306ce51d710_9 f :=
  opposed_iff _ _
example : probes check_2306ce51d710_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第十二条（节选）　市其他行政管理部门需要委托市交通执法总队对车辆运输的货物依法进行检查、控制的，应当经市人民政府批准。
条件义务
-/
def check_2306ce51d710_12 : Clause := .duty "市其他行政管理部门需要委托市交通执法总队对车辆运输的货物依法进行检查、控制的" "" "经市人民政府批准"
theorem rule_2306ce51d710_12 (f : Key → Fact) :
    evaluate check_2306ce51d710_12 f = .opposed ↔ Opposed check_2306ce51d710_12 f :=
  opposed_iff _ _
example : probes check_2306ce51d710_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第二十一条（节选）　在外省市注册的货运经营者从事起讫地均在本市的货运经营活动的，应当到市运输管理处或者区道路运输管理机构备案。
条件义务
-/
def check_2306ce51d710_21 : Clause := .duty "在外省市注册的货运经营者从事起讫地均在本市的货运经营活动的" "" "到市运输管理处或者区道路运输管理机构备案"
theorem rule_2306ce51d710_21 (f : Key → Fact) :
    evaluate check_2306ce51d710_21 f = .opposed ↔ Opposed check_2306ce51d710_21 f :=
  opposed_iff _ _
example : probes check_2306ce51d710_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第二十六条（节选）　机动车维修经营者承接机动车二级维护、总成修理、整车修理的，应当进行维修前诊断检验、维修过程检验和维修竣工质量检验。
条件义务
-/
def check_2306ce51d710_26 : Clause := .duty "机动车维修经营者承接机动车二级维护、总成修理、整车修理的" "" "进行维修前诊断检验、维修过程检验和维修竣工质量检验"
theorem rule_2306ce51d710_26 (f : Key → Fact) :
    evaluate check_2306ce51d710_26 f = .opposed ↔ Opposed check_2306ce51d710_26 f :=
  opposed_iff _ _
example : probes check_2306ce51d710_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第十二条（节选）　死者配偶、成年子女和父母之间意见不一致的，登记机构不得办理遗体捐献登记手续。
条件禁止
-/
def check_ab8a3b0368e8_12 : Clause := .ban "死者配偶、成年子女和父母之间意见不一致的" "登记机构" "办理遗体捐献登记手续"
theorem rule_ab8a3b0368e8_12 (f : Key → Fact) :
    evaluate check_ab8a3b0368e8_12 f = .opposed ↔ Opposed check_ab8a3b0368e8_12 f :=
  opposed_iff _ _
example : probes check_ab8a3b0368e8_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第十九条（节选）　建设项目可能对市野生动物栖息地产生影响的，规划资源部门应当就建设工程设计方案征求市野生动物保护主管部门的意见。
条件义务
-/
def check_60f84f94d5f0_19 : Clause := .duty "建设项目可能对市野生动物栖息地产生影响的" "规划资源部门" "就建设工程设计方案征求市野生动物保护主管部门的意见"
theorem rule_60f84f94d5f0_19 (f : Key → Fact) :
    evaluate check_60f84f94d5f0_19 f = .opposed ↔ Opposed check_60f84f94d5f0_19 f :=
  opposed_iff _ _
example : probes check_60f84f94d5f0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第二十三条（节选）　因科学研究、种群调控、疫源疫病监测或者其他特殊情况需要猎捕国家重点保护野生动物的，应当依法申请办理特许猎捕证。
条件义务
-/
def check_60f84f94d5f0_23 : Clause := .duty "因科学研究、种群调控、疫源疫病监测或者其他特殊情况需要猎捕国家重点保护野生动物的" "" "依法申请办理特许猎捕证"
theorem rule_60f84f94d5f0_23 (f : Key → Fact) :
    evaluate check_60f84f94d5f0_23 f = .opposed ↔ Opposed check_60f84f94d5f0_23 f :=
  opposed_iff _ _
example : probes check_60f84f94d5f0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第二十四条（节选）　人工繁育国家重点保护野生动物的，应当依法取得人工繁育许可证。
条件义务
-/
def check_60f84f94d5f0_24 : Clause := .duty "人工繁育国家重点保护野生动物的" "" "依法取得人工繁育许可证"
theorem rule_60f84f94d5f0_24 (f : Key → Fact) :
    evaluate check_60f84f94d5f0_24 f = .opposed ↔ Opposed check_60f84f94d5f0_24 f :=
  opposed_iff _ _
example : probes check_60f84f94d5f0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第七条（节选）　接到报告的铁路运输企业、接到举报的部门应当根据各自职责及时处理，并反馈相关处理情况。
并列义务
-/
def check_3e5067337c17_7 : Clause := .both "接到报告的铁路运输企业、接到举报的部门" "根据各自职责及时处理" "反馈相关处理情况"
theorem rule_3e5067337c17_7 (f : Key → Fact) :
    evaluate check_3e5067337c17_7 f = .opposed ↔ Opposed check_3e5067337c17_7 f :=
  opposed_iff _ _
example : probes check_3e5067337c17_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第十四条（节选）　有关单位拒绝接收或者无法确定接收单位的，市交通管理部门应当协调落实接收单位。
条件义务
-/
def check_3e5067337c17_14 : Clause := .duty "有关单位拒绝接收或者无法确定接收单位的" "市交通管理部门" "协调落实接收单位"
theorem rule_3e5067337c17_14 (f : Key → Fact) :
    evaluate check_3e5067337c17_14 f = .opposed ↔ Opposed check_3e5067337c17_14 f :=
  opposed_iff _ _
example : probes check_3e5067337c17_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第三十一条（节选）　铁路车站设置公共卫生检疫站点的，铁路运输企业应当予以配合。
条件义务
-/
def check_3e5067337c17_31 : Clause := .duty "铁路车站设置公共卫生检疫站点的" "铁路运输企业" "予以配合"
theorem rule_3e5067337c17_31 (f : Key → Fact) :
    evaluate check_3e5067337c17_31 f = .opposed ↔ Opposed check_3e5067337c17_31 f :=
  opposed_iff _ _
example : probes check_3e5067337c17_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第二十一条（节选）　确因建设需要填堵河道的，建设单位应当按照《上海市河道管理条例》的规定办理审批手续。
条件义务
-/
def check_80cb2a349fed_21 : Clause := .duty "确因建设需要填堵河道的" "建设单位" "按照《上海市河道管理条例》的规定办理审批手续"
theorem rule_80cb2a349fed_21 (f : Key → Fact) :
    evaluate check_80cb2a349fed_21 f = .opposed ↔ Opposed check_80cb2a349fed_21 f :=
  opposed_iff _ _
example : probes check_80cb2a349fed_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第二十四条（节选）　确因施工需要临时封堵排水管道的，建设单位应当按照国家和本市排水与污水处理的规定办理审批手续。
条件义务
-/
def check_80cb2a349fed_24 : Clause := .duty "确因施工需要临时封堵排水管道的" "建设单位" "按照国家和本市排水与污水处理的规定办理审批手续"
theorem rule_80cb2a349fed_24 (f : Key → Fact) :
    evaluate check_80cb2a349fed_24 f = .opposed ↔ Opposed check_80cb2a349fed_24 f :=
  opposed_iff _ _
example : probes check_80cb2a349fed_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第十六条（节选）　专用号牌电动自行车自登记之日起每满五年的，应当进行安全技术检查。
条件义务
-/
def check_6ce655c35f24_16 : Clause := .duty "专用号牌电动自行车自登记之日起每满五年的" "" "进行安全技术检查"
theorem rule_6ce655c35f24_16 (f : Key → Fact) :
    evaluate check_6ce655c35f24_16 f = .opposed ↔ Opposed check_6ce655c35f24_16 f :=
  opposed_iff _ _
example : probes check_6ce655c35f24_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第十八条（节选）　农村道路具备条件的，应当在路基外侧设置非机动车道。
条件义务
-/
def check_6ce655c35f24_18 : Clause := .duty "农村道路具备条件的" "" "在路基外侧设置非机动车道"
theorem rule_6ce655c35f24_18 (f : Key → Fact) :
    evaluate check_6ce655c35f24_18 f = .opposed ↔ Opposed check_6ce655c35f24_18 f :=
  opposed_iff _ _
example : probes check_6ce655c35f24_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第二十条（节选）　使用电动自行车从事快递、外卖等网约配送活动的，应当驾驶悬挂专用号牌的车辆。
条件义务
-/
def check_6ce655c35f24_20 : Clause := .duty "使用电动自行车从事快递、外卖等网约配送活动的" "" "驾驶悬挂专用号牌的车辆"
theorem rule_6ce655c35f24_20 (f : Key → Fact) :
    evaluate check_6ce655c35f24_20 f = .opposed ↔ Opposed check_6ce655c35f24_20 f :=
  opposed_iff _ _
example : probes check_6ce655c35f24_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第二十五条（节选）　携带电动自行车搭乘客渡船的，应当遵守客渡船营运单位制定的相关管理要求。
条件义务
-/
def check_6ce655c35f24_25 : Clause := .duty "携带电动自行车搭乘客渡船的" "" "遵守客渡船营运单位制定的相关管理要求"
theorem rule_6ce655c35f24_25 (f : Key → Fact) :
    evaluate check_6ce655c35f24_25 f = .opposed ↔ Opposed check_6ce655c35f24_25 f :=
  opposed_iff _ _
example : probes check_6ce655c35f24_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第十条（节选）　市文化行政管理部门应当加强指导、协调，并对区、县文化行政管理部门调查难以覆盖的非物质文化遗产进行调查。
并列义务
-/
def check_866ab8169fa6_10 : Clause := .both "市文化行政管理部门" "加强指导、协调" "对区、县文化行政管理部门调查难以覆盖的非物质文化遗产进行调查"
theorem rule_866ab8169fa6_10 (f : Key → Fact) :
    evaluate check_866ab8169fa6_10 f = .opposed ↔ Opposed check_866ab8169fa6_10 f :=
  opposed_iff _ _
example : probes check_866ab8169fa6_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第四十四条（节选）　市和区、县文化行政管理部门应当每三年对本级非物质文化遗产代表性项目的保护情况进行评估，并向社会公开评估结果。
并列义务
-/
def check_866ab8169fa6_44 : Clause := .both "市和区、县文化行政管理部门" "每三年对本级非物质文化遗产代表性项目的保护情况进行评估" "向社会公开评估结果"
theorem rule_866ab8169fa6_44 (f : Key → Fact) :
    evaluate check_866ab8169fa6_44 f = .opposed ↔ Opposed check_866ab8169fa6_44 f :=
  opposed_iff _ _
example : probes check_866ab8169fa6_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第十一条（节选）　音像制品经营者变更名称、地址、业务范围、法定代表人或者主要负责人等的，应当按照国家有关规定办理审批或者备案。
条件义务
-/
def check_1b77d9107148_11 : Clause := .duty "音像制品经营者变更名称、地址、业务范围、法定代表人或者主要负责人等的" "" "按照国家有关规定办理审批或者备案"
theorem rule_1b77d9107148_11 (f : Key → Fact) :
    evaluate check_1b77d9107148_11 f = .opposed ↔ Opposed check_1b77d9107148_11 f :=
  opposed_iff _ _
example : probes check_1b77d9107148_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第二十条（节选）　音像出版单位与香港特别行政区、澳门特别行政区和台湾地区或者外国的组织、个人合作制作音像制品的，应当按照国家有关规定办理相关手续。
条件义务
-/
def check_1b77d9107148_20 : Clause := .duty "音像出版单位与香港特别行政区、澳门特别行政区和台湾地区或者外国的组织、个人合作制作音像制品的" "" "按照国家有关规定办理相关手续"
theorem rule_1b77d9107148_20 (f : Key → Fact) :
    evaluate check_1b77d9107148_20 f = .opposed ↔ Opposed check_1b77d9107148_20 f :=
  opposed_iff _ _
example : probes check_1b77d9107148_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第二十一条（节选）　音像复制单位应当与委托方签订书面合同，并按照合同的约定复制音像制品。
并列义务
-/
def check_1b77d9107148_21 : Clause := .both "音像复制单位" "与委托方签订书面合同" "按照合同的约定复制音像制品"
theorem rule_1b77d9107148_21 (f : Key → Fact) :
    evaluate check_1b77d9107148_21 f = .opposed ↔ Opposed check_1b77d9107148_21 f :=
  opposed_iff _ _
example : probes check_1b77d9107148_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第十五条（节选）　市、区政府相关部门在预算执行中对重大投资项目资金安排进行调整的，应当及时向本级人大财经委、人大常委会预算工委报告。
条件义务
-/
def check_9b22b1f1488f_15 : Clause := .duty "市、区政府相关部门在预算执行中对重大投资项目资金安排进行调整的" "" "及时向本级人大财经委、人大常委会预算工委报告"
theorem rule_9b22b1f1488f_15 (f : Key → Fact) :
    evaluate check_9b22b1f1488f_15 f = .opposed ↔ Opposed check_9b22b1f1488f_15 f :=
  opposed_iff _ _
example : probes check_9b22b1f1488f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第三十一条（节选）　未成年人的父母或者其他监护人发现未成年人实施不良行为的，应当及时制止并加强管教。
条件义务
-/
def check_861079669184_31 : Clause := .duty "未成年人的父母或者其他监护人发现未成年人实施不良行为的" "" "及时制止并加强管教"
theorem rule_861079669184_31 (f : Key → Fact) :
    evaluate check_861079669184_31 f = .opposed ↔ Opposed check_861079669184_31 f :=
  opposed_iff _ _
example : probes check_861079669184_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第三十九条（节选）　未成年人的父母或者其他监护人、学校、居民委员会、村民委员会等发现有人教唆、胁迫、引诱未成年人实施严重不良行为的，应当及时向公安机关报告。
条件义务
-/
def check_861079669184_39 : Clause := .duty "未成年人的父母或者其他监护人、学校、居民委员会、村民委员会等发现有人教唆、胁迫、引诱未成年人实施严重不良行为的" "" "及时向公安机关报告"
theorem rule_861079669184_39 (f : Key → Fact) :
    evaluate check_861079669184_39 f = .opposed ↔ Opposed check_861079669184_39 f :=
  opposed_iff _ _
example : probes check_861079669184_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第十九条（节选）　从事生猪产品及牛羊等其他家畜的产品批发、零售的，应当依法取得食品经营许可。
条件义务
-/
def check_aabc3adf7d85_19 : Clause := .duty "从事生猪产品及牛羊等其他家畜的产品批发、零售的" "" "依法取得食品经营许可"
theorem rule_aabc3adf7d85_19 (f : Key → Fact) :
    evaluate check_aabc3adf7d85_19 f = .opposed ↔ Opposed check_aabc3adf7d85_19 f :=
  opposed_iff _ _
example : probes check_aabc3adf7d85_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第三十三条（节选）　食品生产经营者委托生产食品的，应当委托取得食品生产许可并具有相应生产条件和能力的企业。
条件义务
-/
def check_aabc3adf7d85_33 : Clause := .duty "食品生产经营者委托生产食品的" "" "委托取得食品生产许可并具有相应生产条件和能力的企业"
theorem rule_aabc3adf7d85_33 (f : Key → Fact) :
    evaluate check_aabc3adf7d85_33 f = .opposed ↔ Opposed check_aabc3adf7d85_33 f :=
  opposed_iff _ _
example : probes check_aabc3adf7d85_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第四十二条（节选）　食品展销会的举办者发现入场食品经营者有违反食品安全管理规定的，应当及时制止并立即报告举办地的区市场监督管理部门。
条件义务
-/
def check_aabc3adf7d85_42 : Clause := .duty "食品展销会的举办者发现入场食品经营者有违反食品安全管理规定的" "" "及时制止并立即报告举办地的区市场监督管理部门"
theorem rule_aabc3adf7d85_42 (f : Key → Fact) :
    evaluate check_aabc3adf7d85_42 f = .opposed ↔ Opposed check_aabc3adf7d85_42 f :=
  opposed_iff _ _
example : probes check_aabc3adf7d85_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第四十九条（节选）　在本市从事畜禽、畜禽产品生产经营活动的，应当遵守国家和本市有关法律、法规、规章的规定。
条件义务
-/
def check_aabc3adf7d85_49 : Clause := .duty "在本市从事畜禽、畜禽产品生产经营活动的" "" "遵守国家和本市有关法律、法规、规章的规定"
theorem rule_aabc3adf7d85_49 (f : Key → Fact) :
    evaluate check_aabc3adf7d85_49 f = .opposed ↔ Opposed check_aabc3adf7d85_49 f :=
  opposed_iff _ _
example : probes check_aabc3adf7d85_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第七十八条（节选）　市场监督管理、农业农村等部门应当如实记录监督检查情况，并向社会公布监督检查结果。
并列义务
-/
def check_aabc3adf7d85_78 : Clause := .both "市场监督管理、农业农村等部门" "如实记录监督检查情况" "向社会公布监督检查结果"
theorem rule_aabc3adf7d85_78 (f : Key → Fact) :
    evaluate check_aabc3adf7d85_78 f = .opposed ↔ Opposed check_aabc3adf7d85_78 f :=
  opposed_iff _ _
example : probes check_aabc3adf7d85_78 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第八十九条（节选）　对涉嫌构成食品安全犯罪的，市场监督管理、农业农村等部门应当按照有关规定及时将案件移送同级公安机关。
条件义务
-/
def check_aabc3adf7d85_89 : Clause := .duty "对涉嫌构成食品安全犯罪的" "市场监督管理、农业农村等部门" "按照有关规定及时将案件移送同级公安机关"
theorem rule_aabc3adf7d85_89 (f : Key → Fact) :
    evaluate check_aabc3adf7d85_89 f = .opposed ↔ Opposed check_aabc3adf7d85_89 f :=
  opposed_iff _ _
example : probes check_aabc3adf7d85_89 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第四十二条（节选）　在滨水公共空间内进行活动的，应当自觉维护公共秩序和安全。
条件义务
-/
def check_4eb9d9312d05_42 : Clause := .duty "在滨水公共空间内进行活动的" "" "自觉维护公共秩序和安全"
theorem rule_4eb9d9312d05_42 (f : Key → Fact) :
    evaluate check_4eb9d9312d05_42 f = .opposed ↔ Opposed check_4eb9d9312d05_42 f :=
  opposed_iff _ _
example : probes check_4eb9d9312d05_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第四十七条（节选）　在滨水公共空间内吸烟的，应当在指定的吸烟点进行。
条件义务
-/
def check_4eb9d9312d05_47 : Clause := .duty "在滨水公共空间内吸烟的" "" "在指定的吸烟点进行"
theorem rule_4eb9d9312d05_47 (f : Key → Fact) :
    evaluate check_4eb9d9312d05_47 f = .opposed ↔ Opposed check_4eb9d9312d05_47 f :=
  opposed_iff _ _
example : probes check_4eb9d9312d05_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第十六条（节选）　港口设施未经竣工验收合格的，不得投入使用。
条件禁止
-/
def check_f3a39d0f87f2_16 : Clause := .ban "港口设施未经竣工验收合格的" "" "投入使用"
theorem rule_f3a39d0f87f2_16 (f : Key → Fact) :
    evaluate check_f3a39d0f87f2_16 f = .opposed ↔ Opposed check_f3a39d0f87f2_16 f :=
  opposed_iff _ _
example : probes check_f3a39d0f87f2_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第二十三条（节选）　港口经营人为客运船舶提供码头服务的，应当维护客运候船秩序。
条件义务
-/
def check_f3a39d0f87f2_23 : Clause := .duty "港口经营人为客运船舶提供码头服务的" "" "维护客运候船秩序"
theorem rule_f3a39d0f87f2_23 (f : Key → Fact) :
    evaluate check_f3a39d0f87f2_23 f = .opposed ↔ Opposed check_f3a39d0f87f2_23 f :=
  opposed_iff _ _
example : probes check_f3a39d0f87f2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第二十四条（节选）　客运船舶不能按时运输旅客的，港口经营人应当及时发布公告。
条件义务
-/
def check_f3a39d0f87f2_24 : Clause := .duty "客运船舶不能按时运输旅客的" "港口经营人" "及时发布公告"
theorem rule_f3a39d0f87f2_24 (f : Key → Fact) :
    evaluate check_f3a39d0f87f2_24 f = .opposed ↔ Opposed check_f3a39d0f87f2_24 f :=
  opposed_iff _ _
example : probes check_f3a39d0f87f2_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第三十三条（节选）　港口行政管理部门应当在接到报告后二十四小时内作出是否同意的决定，并书面通知报告人。
并列义务
-/
def check_f3a39d0f87f2_33 : Clause := .both "港口行政管理部门" "在接到报告后二十四小时内作出是否同意的决定" "书面通知报告人"
theorem rule_f3a39d0f87f2_33 (f : Key → Fact) :
    evaluate check_f3a39d0f87f2_33 f = .opposed ↔ Opposed check_f3a39d0f87f2_33 f :=
  opposed_iff _ _
example : probes check_f3a39d0f87f2_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第三条（节选）　浦东新区、奉贤区、闵行区等区人民政府应当与管委会加强协作，并按照各自职责承担相关行政事务。
并列义务
-/
def check_cfdad18b2283_3 : Clause := .both "浦东新区、奉贤区、闵行区等区人民政府" "与管委会加强协作" "按照各自职责承担相关行政事务"
theorem rule_cfdad18b2283_3 (f : Key → Fact) :
    evaluate check_cfdad18b2283_3 f = .opposed ↔ Opposed check_cfdad18b2283_3 f :=
  opposed_iff _ _
example : probes check_cfdad18b2283_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第六十五条（节选）　自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章部分规定的，有关机关应当及时提出建议并依照法定程序办理。
条件义务
-/
def check_61edc11408c6_65 : Clause := .duty "自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章部分规定的" "有关机关" "及时提出建议并依照法定程序办理"
theorem rule_61edc11408c6_65 (f : Key → Fact) :
    evaluate check_61edc11408c6_65 f = .opposed ↔ Opposed check_61edc11408c6_65 f :=
  opposed_iff _ _
example : probes check_61edc11408c6_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
