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

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第七条（节选）　编制有关专项规划涉及风景区及外围保护地带的，应当征求风景区管理机构的意见。
条件义务
-/
def check_1cd05361d3a9_7 : Clause := .duty "编制有关专项规划涉及风景区及外围保护地带的" "" "征求风景区管理机构的意见"
theorem rule_1cd05361d3a9_7 (f : Key → Fact) :
    evaluate check_1cd05361d3a9_7 f = .opposed ↔ Opposed check_1cd05361d3a9_7 f :=
  opposed_iff _ _
example : probes check_1cd05361d3a9_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第三十七条（节选）　建设单位应当依照法律、法规规定的方式选聘前期物业服务企业，并与其签订前期物业服务合同。
并列义务
-/
def check_80715d826da0_37 : Clause := .both "建设单位" "依照法律、法规规定的方式选聘前期物业服务企业" "与其签订前期物业服务合同"
theorem rule_80715d826da0_37 (f : Key → Fact) :
    evaluate check_80715d826da0_37 f = .opposed ↔ Opposed check_80715d826da0_37 f :=
  opposed_iff _ _
example : probes check_80715d826da0_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第四十六条（节选）　业主对公布或者公示内容有异议的，物业服务企业应当及时予以答复。
条件义务
-/
def check_80715d826da0_46 : Clause := .duty "业主对公布或者公示内容有异议的" "物业服务企业" "及时予以答复"
theorem rule_80715d826da0_46 (f : Key → Fact) :
    evaluate check_80715d826da0_46 f = .opposed ↔ Opposed check_80715d826da0_46 f :=
  opposed_iff _ _
example : probes check_80715d826da0_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第五十一条（节选）　发展改革部门应当每三年内对物业服务等级标准以及相应的基准价与浮动幅度进行评估，并根据评估结果适时调整。
并列义务
-/
def check_80715d826da0_51 : Clause := .both "发展改革部门" "每三年内对物业服务等级标准以及相应的基准价与浮动幅度进行评估" "根据评估结果适时调整"
theorem rule_80715d826da0_51 (f : Key → Fact) :
    evaluate check_80715d826da0_51 f = .opposed ↔ Opposed check_80715d826da0_51 f :=
  opposed_iff _ _
example : probes check_80715d826da0_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第六十一条（节选）　业主或者物业使用人装饰装修物业的，应当事先告知物业服务企业。
条件义务
-/
def check_80715d826da0_61 : Clause := .duty "业主或者物业使用人装饰装修物业的" "" "事先告知物业服务企业"
theorem rule_80715d826da0_61 (f : Key → Fact) :
    evaluate check_80715d826da0_61 f = .opposed ↔ Opposed check_80715d826da0_61 f :=
  opposed_iff _ _
example : probes check_80715d826da0_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第八条（节选）　市、县（市）、区城市管理行政主管部门应当建立公共停车场经营管理者、机动车停放者的信用记录，并将信用记录纳入公共信用信息管理系统。
并列义务
-/
def check_afc6089e8fc8_8 : Clause := .both "市、县（市）、区城市管理行政主管部门" "建立公共停车场经营管理者、机动车停放者的信用记录" "将信用记录纳入公共信用信息管理系统"
theorem rule_afc6089e8fc8_8 (f : Key → Fact) :
    evaluate check_afc6089e8fc8_8 f = .opposed ↔ Opposed check_afc6089e8fc8_8 f :=
  opposed_iff _ _
example : probes check_afc6089e8fc8_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第十一条（节选）　利用地下空间资源单独选址建设公共停车场的，建设单位应当依法单独办理规划、土地等手续。
条件义务
-/
def check_afc6089e8fc8_11 : Clause := .duty "利用地下空间资源单独选址建设公共停车场的" "建设单位" "依法单独办理规划、土地等手续"
theorem rule_afc6089e8fc8_11 (f : Key → Fact) :
    evaluate check_afc6089e8fc8_11 f = .opposed ↔ Opposed check_afc6089e8fc8_11 f :=
  opposed_iff _ _
example : probes check_afc6089e8fc8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第十四条（节选）　新建、改建、扩建、大中修道路需要设置停车电子收费设施的，应当同步预留强弱电条件。
条件义务
-/
def check_afc6089e8fc8_14 : Clause := .duty "新建、改建、扩建、大中修道路需要设置停车电子收费设施的" "" "同步预留强弱电条件"
theorem rule_afc6089e8fc8_14 (f : Key → Fact) :
    evaluate check_afc6089e8fc8_14 f = .opposed ↔ Opposed check_afc6089e8fc8_14 f :=
  opposed_iff _ _
example : probes check_afc6089e8fc8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第十五条（节选）　因训练、赛事、保养、维修、气候和安全等因素需要暂停开放的，应当提前公告。
条件义务
-/
def check_92fbde378dae_15 : Clause := .duty "因训练、赛事、保养、维修、气候和安全等因素需要暂停开放的" "" "提前公告"
theorem rule_92fbde378dae_15 (f : Key → Fact) :
    evaluate check_92fbde378dae_15 f = .opposed ↔ Opposed check_92fbde378dae_15 f :=
  opposed_iff _ _
example : probes check_92fbde378dae_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第二十五条（节选）　公安、农业农村、城市管理等部门发现流浪犬、无主犬的，应当将其送至犬只留检场所。
条件义务
-/
def check_eec5fca10179_25 : Clause := .duty "公安、农业农村、城市管理等部门发现流浪犬、无主犬的" "" "将其送至犬只留检场所"
theorem rule_eec5fca10179_25 (f : Key → Fact) :
    evaluate check_eec5fca10179_25 f = .opposed ↔ Opposed check_eec5fca10179_25 f :=
  opposed_iff _ _
example : probes check_eec5fca10179_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第三条（节选）　市、县（市）、铜山区、贾汪区人民政府应当加强对农村公路保护工作的领导，并将其纳入对下一级人民政府的年度目标考核。
并列义务
-/
def check_80198ae73d36_3 : Clause := .both "市、县（市）、铜山区、贾汪区人民政府" "加强对农村公路保护工作的领导" "将其纳入对下一级人民政府的年度目标考核"
theorem rule_80198ae73d36_3 (f : Key → Fact) :
    evaluate check_80198ae73d36_3 f = .opposed ↔ Opposed check_80198ae73d36_3 f :=
  opposed_iff _ _
example : probes check_80198ae73d36_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第八条（节选）　县（市）、铜山区、贾汪区人民政府应当依法确定农村公路用地和建筑控制区，并依法管理。
并列义务
-/
def check_80198ae73d36_8 : Clause := .both "县（市）、铜山区、贾汪区人民政府" "依法确定农村公路用地和建筑控制区" "依法管理"
theorem rule_80198ae73d36_8 (f : Key → Fact) :
    evaluate check_80198ae73d36_8 f = .opposed ↔ Opposed check_80198ae73d36_8 f :=
  opposed_iff _ _
example : probes check_80198ae73d36_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第十五条（节选）　公安机关交通管理部门、交通运输主管部门应当建立超载、违法超限数据库，并逐步实现数据库的全市联网。
并列义务
-/
def check_80198ae73d36_15 : Clause := .both "公安机关交通管理部门、交通运输主管部门" "建立超载、违法超限数据库" "逐步实现数据库的全市联网"
theorem rule_80198ae73d36_15 (f : Key → Fact) :
    evaluate check_80198ae73d36_15 f = .opposed ↔ Opposed check_80198ae73d36_15 f :=
  opposed_iff _ _
example : probes check_80198ae73d36_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第十七条（节选）　因工程建设将农村公路作为主要运输通道的，建设单位应当与有关交通运输主管部门或者镇人民政府签订公路保护协议。
条件义务
-/
def check_80198ae73d36_17 : Clause := .duty "因工程建设将农村公路作为主要运输通道的" "建设单位" "与有关交通运输主管部门或者镇人民政府签订公路保护协议"
theorem rule_80198ae73d36_17 (f : Key → Fact) :
    evaluate check_80198ae73d36_17 f = .opposed ↔ Opposed check_80198ae73d36_17 f :=
  opposed_iff _ _
example : probes check_80198ae73d36_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第四条（节选）　市、县（市）、铜山区、贾汪区人民政府应当将出租汽车客运管理经费纳入本级财政预算，并对应急运输所需支出予以保障。
并列义务
-/
def check_c6581baf50d3_4 : Clause := .both "市、县（市）、铜山区、贾汪区人民政府" "将出租汽车客运管理经费纳入本级财政预算" "对应急运输所需支出予以保障"
theorem rule_c6581baf50d3_4 (f : Key → Fact) :
    evaluate check_c6581baf50d3_4 f = .opposed ↔ Opposed check_c6581baf50d3_4 f :=
  opposed_iff _ _
example : probes check_c6581baf50d3_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第十条（节选）　出租汽车客运经营者合并、分立或者变更经营主体名称、住所的，应当到原许可机关依法办理变更手续。
条件义务
-/
def check_c6581baf50d3_10 : Clause := .duty "出租汽车客运经营者合并、分立或者变更经营主体名称、住所的" "" "到原许可机关依法办理变更手续"
theorem rule_c6581baf50d3_10 (f : Key → Fact) :
    evaluate check_c6581baf50d3_10 f = .opposed ↔ Opposed check_c6581baf50d3_10 f :=
  opposed_iff _ _
example : probes check_c6581baf50d3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第二十六条（节选）　巡游车经营者按照网约车计价规则收取车费的，应当按照网约车相关规定从事经营活动。
条件义务
-/
def check_c6581baf50d3_26 : Clause := .duty "巡游车经营者按照网约车计价规则收取车费的" "" "按照网约车相关规定从事经营活动"
theorem rule_c6581baf50d3_26 (f : Key → Fact) :
    evaluate check_c6581baf50d3_26 f = .opposed ↔ Opposed check_c6581baf50d3_26 f :=
  opposed_iff _ _
example : probes check_c6581baf50d3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当在两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_c2deb917b3d7_37 : Clause := .duty "不列入常务委员会会议议程的" "" "在两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_c2deb917b3d7_37 (f : Key → Fact) :
    evaluate check_c2deb917b3d7_37 f = .opposed ↔ Opposed check_c2deb917b3d7_37 f :=
  opposed_iff _ _
example : probes check_c2deb917b3d7_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第四十五条（节选）　对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_c2deb917b3d7_45 : Clause := .duty "对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会工作机构反馈"
theorem rule_c2deb917b3d7_45 (f : Key → Fact) :
    evaluate check_c2deb917b3d7_45 f = .opposed ↔ Opposed check_c2deb917b3d7_45 f :=
  opposed_iff _ _
example : probes check_c2deb917b3d7_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第六十七条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_c2deb917b3d7_67 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_c2deb917b3d7_67 (f : Key → Fact) :
    evaluate check_c2deb917b3d7_67 f = .opposed ↔ Opposed check_c2deb917b3d7_67 f :=
  opposed_iff _ _
example : probes check_c2deb917b3d7_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第二十七条（节选）　历史建筑所在地县（市、区）人民政府及其住房和城乡建设部门应当支持保护责任人履行保护责任，并给予技术指导。
并列义务
-/
def check_ce53811ab09c_27 : Clause := .both "历史建筑所在地县（市、区）人民政府及其住房和城乡建设部门" "支持保护责任人履行保护责任" "给予技术指导"
theorem rule_ce53811ab09c_27 (f : Key → Fact) :
    evaluate check_ce53811ab09c_27 f = .opposed ↔ Opposed check_ce53811ab09c_27 f :=
  opposed_iff _ _
example : probes check_ce53811ab09c_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第三十一条（节选）　考古调查、勘探中发现有文物的，应当依法采取保护措施。
条件义务
-/
def check_ce53811ab09c_31 : Clause := .duty "考古调查、勘探中发现有文物的" "" "依法采取保护措施"
theorem rule_ce53811ab09c_31 (f : Key → Fact) :
    evaluate check_ce53811ab09c_31 f = .opposed ↔ Opposed check_ce53811ab09c_31 f :=
  opposed_iff _ _
example : probes check_ce53811ab09c_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第十条（节选）　取水单位和个人要求变更取水许可证登记事项的，应当向水行政主管部门申请办理变更手续。
条件义务
-/
def check_72edbd6f5322_10 : Clause := .duty "取水单位和个人要求变更取水许可证登记事项的" "" "向水行政主管部门申请办理变更手续"
theorem rule_72edbd6f5322_10 (f : Key → Fact) :
    evaluate check_72edbd6f5322_10 f = .opposed ↔ Opposed check_72edbd6f5322_10 f :=
  opposed_iff _ _
example : probes check_72edbd6f5322_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第十五条（节选）　已建或者已设置的，应当限期治理、转产或者搬迁。
条件义务
-/
def check_72edbd6f5322_15 : Clause := .duty "已建或者已设置的" "" "限期治理、转产或者搬迁"
theorem rule_72edbd6f5322_15 (f : Key → Fact) :
    evaluate check_72edbd6f5322_15 f = .opposed ↔ Opposed check_72edbd6f5322_15 f :=
  opposed_iff _ _
example : probes check_72edbd6f5322_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第六条（节选）　因行政区划变更、城乡建设、自然变化或者村民委员会、居民委员会调整等原因导致地名名实不符的，应当及时更名。
条件义务
-/
def check_9d4a8e95732d_6 : Clause := .duty "因行政区划变更、城乡建设、自然变化或者村民委员会、居民委员会调整等原因导致地名名实不符的" "" "及时更名"
theorem rule_9d4a8e95732d_6 (f : Key → Fact) :
    evaluate check_9d4a8e95732d_6 f = .opposed ↔ Opposed check_9d4a8e95732d_6 f :=
  opposed_iff _ _
example : probes check_9d4a8e95732d_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第十四条（节选）　新建、改建、扩建的建筑物对水压要求超过城乡供水管网正常服务压力的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_150bbff7aa16_14 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城乡供水管网正常服务压力的" "建设单位" "配套建设二次供水设施"
theorem rule_150bbff7aa16_14 (f : Key → Fact) :
    evaluate check_150bbff7aa16_14 f = .opposed ↔ Opposed check_150bbff7aa16_14 f :=
  opposed_iff _ _
example : probes check_150bbff7aa16_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第二十条（节选）　城乡供水主管部门和环保、卫生等部门应当建立健全水质监测及信息发布制度，并实现水质监测信息共享。
并列义务
-/
def check_150bbff7aa16_20 : Clause := .both "城乡供水主管部门和环保、卫生等部门" "建立健全水质监测及信息发布制度" "实现水质监测信息共享"
theorem rule_150bbff7aa16_20 (f : Key → Fact) :
    evaluate check_150bbff7aa16_20 f = .opposed ↔ Opposed check_150bbff7aa16_20 f :=
  opposed_iff _ _
example : probes check_150bbff7aa16_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第二十一条（节选）　与地面建设工程一并开发利用地下空间的，应当与地面建设工程一并办理规划许可手续。
条件义务
-/
def check_759c76a728db_21 : Clause := .duty "与地面建设工程一并开发利用地下空间的" "" "与地面建设工程一并办理规划许可手续"
theorem rule_759c76a728db_21 (f : Key → Fact) :
    evaluate check_759c76a728db_21 f = .opposed ↔ Opposed check_759c76a728db_21 f :=
  opposed_iff _ _
example : probes check_759c76a728db_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第二十四条（节选）　需要建设单位或者个人编制修建性详细规划的，应当在规划条件中予以明确。
条件义务
-/
def check_759c76a728db_24 : Clause := .duty "需要建设单位或者个人编制修建性详细规划的" "" "在规划条件中予以明确"
theorem rule_759c76a728db_24 (f : Key → Fact) :
    evaluate check_759c76a728db_24 f = .opposed ↔ Opposed check_759c76a728db_24 f :=
  opposed_iff _ _
example : probes check_759c76a728db_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第四十条（节选）　对申请利用违法建筑或者申请利用非经营性用房从事经营活动的，市场监管、生态环境以及其他相关部门不得批准。
条件禁止
-/
def check_759c76a728db_40 : Clause := .ban "对申请利用违法建筑或者申请利用非经营性用房从事经营活动的" "市场监管、生态环境以及其他相关部门" "批准"
theorem rule_759c76a728db_40 (f : Key → Fact) :
    evaluate check_759c76a728db_40 f = .opposed ↔ Opposed check_759c76a728db_40 f :=
  opposed_iff _ _
example : probes check_759c76a728db_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第二十三条（节选）　因城市地下空间开发利用施工需要临时使用地表土地的，应当依法办理临时用地手续。
条件义务
-/
def check_54790fd5b64a_23 : Clause := .duty "因城市地下空间开发利用施工需要临时使用地表土地的" "" "依法办理临时用地手续"
theorem rule_54790fd5b64a_23 (f : Key → Fact) :
    evaluate check_54790fd5b64a_23 f = .opposed ↔ Opposed check_54790fd5b64a_23 f :=
  opposed_iff _ _
example : probes check_54790fd5b64a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第二十六条（节选）　相邻地块地下空间具备整体开发条件的，自然资源和规划主管部门应当按照统筹开发的原则提出相邻地块规划要求和连通要求。
条件义务
-/
def check_54790fd5b64a_26 : Clause := .duty "相邻地块地下空间具备整体开发条件的" "自然资源和规划主管部门" "按照统筹开发的原则提出相邻地块规划要求和连通要求"
theorem rule_54790fd5b64a_26 (f : Key → Fact) :
    evaluate check_54790fd5b64a_26 f = .opposed ↔ Opposed check_54790fd5b64a_26 f :=
  opposed_iff _ _
example : probes check_54790fd5b64a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第二十八条（节选）　建设单位开发利用地下空间的，应当依法申请办理建设项目用地预审与选址意见书、建设用地规划许可证、建设工程规划许可证。
条件义务
-/
def check_54790fd5b64a_28 : Clause := .duty "建设单位开发利用地下空间的" "" "依法申请办理建设项目用地预审与选址意见书、建设用地规划许可证、建设工程规划许可证"
theorem rule_54790fd5b64a_28 (f : Key → Fact) :
    evaluate check_54790fd5b64a_28 f = .opposed ↔ Opposed check_54790fd5b64a_28 f :=
  opposed_iff _ _
example : probes check_54790fd5b64a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第三十条（节选）　未依法取得施工许可证的，任何单位和个人不得擅自开挖建筑底层地面。
条件禁止
-/
def check_54790fd5b64a_30 : Clause := .ban "未依法取得施工许可证的" "任何单位和个人" "擅自开挖建筑底层地面"
theorem rule_54790fd5b64a_30 (f : Key → Fact) :
    evaluate check_54790fd5b64a_30 f = .opposed ↔ Opposed check_54790fd5b64a_30 f :=
  opposed_iff _ _
example : probes check_54790fd5b64a_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第三十六条（节选）　建设地下管线工程的，建设单位应当委托具有相应资质的测绘单位开展地下管线测量。
条件义务
-/
def check_54790fd5b64a_36 : Clause := .duty "建设地下管线工程的" "建设单位" "委托具有相应资质的测绘单位开展地下管线测量"
theorem rule_54790fd5b64a_36 (f : Key → Fact) :
    evaluate check_54790fd5b64a_36 f = .opposed ↔ Opposed check_54790fd5b64a_36 f :=
  opposed_iff _ _
example : probes check_54790fd5b64a_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第十九条（节选）　因建设需要拆除、迁移、封闭环境卫生设施或者改作他用的，建设单位应当报城市市容环境卫生行政主管部门批准。
条件义务
-/
def check_17f102269b67_19 : Clause := .duty "因建设需要拆除、迁移、封闭环境卫生设施或者改作他用的" "建设单位" "报城市市容环境卫生行政主管部门批准"
theorem rule_17f102269b67_19 (f : Key → Fact) :
    evaluate check_17f102269b67_19 f = .opposed ↔ Opposed check_17f102269b67_19 f :=
  opposed_iff _ _
example : probes check_17f102269b67_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第三十三条（节选）　饲养犬类的，必须经公安机关批准。
条件义务
-/
def check_17f102269b67_33 : Clause := .duty "饲养犬类的" "" "经公安机关批准"
theorem rule_17f102269b67_33 (f : Key → Fact) :
    evaluate check_17f102269b67_33 f = .opposed ↔ Opposed check_17f102269b67_33 f :=
  opposed_iff _ _
example : probes check_17f102269b67_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第十二条（节选）　准予城市建筑外立面装饰装修的，建设单位或者个人应当在施工现场显著位置设立公示牌。
条件义务
-/
def check_c7341430f932_12 : Clause := .duty "准予城市建筑外立面装饰装修的" "建设单位或者个人" "在施工现场显著位置设立公示牌"
theorem rule_c7341430f932_12 (f : Key → Fact) :
    evaluate check_c7341430f932_12 f = .opposed ↔ Opposed check_c7341430f932_12 f :=
  opposed_iff _ _
example : probes check_c7341430f932_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第十四条（节选）　利用城市建筑外立面设置广告、标牌、标识、画廊、橱窗、电子显示屏和公告栏等户外广告设施的，应当符合市城市建筑外立面容貌标准。
条件义务
-/
def check_c7341430f932_14 : Clause := .duty "利用城市建筑外立面设置广告、标牌、标识、画廊、橱窗、电子显示屏和公告栏等户外广告设施的" "" "符合市城市建筑外立面容貌标准"
theorem rule_c7341430f932_14 (f : Key → Fact) :
    evaluate check_c7341430f932_14 f = .opposed ↔ Opposed check_c7341430f932_14 f :=
  opposed_iff _ _
example : probes check_c7341430f932_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第十条（节选）　法律、法规对设计、监理等有资质要求的，应当由具有相应资质的单位承担。
条件义务
-/
def check_8d4a2f4ec2d1_10 : Clause := .duty "法律、法规对设计、监理等有资质要求的" "" "由具有相应资质的单位承担"
theorem rule_8d4a2f4ec2d1_10 (f : Key → Fact) :
    evaluate check_8d4a2f4ec2d1_10 f = .opposed ↔ Opposed check_8d4a2f4ec2d1_10 f :=
  opposed_iff _ _
example : probes check_8d4a2f4ec2d1_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第二十三条（节选）　需要大修剪、移植树木的，应当向园林绿化主管部门提出申请。
条件义务
-/
def check_8d4a2f4ec2d1_23 : Clause := .duty "需要大修剪、移植树木的" "" "向园林绿化主管部门提出申请"
theorem rule_8d4a2f4ec2d1_23 (f : Key → Fact) :
    evaluate check_8d4a2f4ec2d1_23 f = .opposed ↔ Opposed check_8d4a2f4ec2d1_23 f :=
  opposed_iff _ _
example : probes check_8d4a2f4ec2d1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第二十四条（节选）　经批准移植树木的，申请人应当将树木移植到实施方案确定的地点。
条件义务
-/
def check_8d4a2f4ec2d1_24 : Clause := .duty "经批准移植树木的" "申请人" "将树木移植到实施方案确定的地点"
theorem rule_8d4a2f4ec2d1_24 (f : Key → Fact) :
    evaluate check_8d4a2f4ec2d1_24 f = .opposed ↔ Opposed check_8d4a2f4ec2d1_24 f :=
  opposed_iff _ _
example : probes check_8d4a2f4ec2d1_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第二十六条（节选）　建设工程项目用地范围内有树木的，自然资源和规划主管部门应当在土地使用权出让或者划拨前会同园林绿化主管部门制定和落实对树木的处置、保护措施。
条件义务
-/
def check_8d4a2f4ec2d1_26 : Clause := .duty "建设工程项目用地范围内有树木的" "自然资源和规划主管部门" "在土地使用权出让或者划拨前会同园林绿化主管部门制定和落实对树木的处置、保护措施"
theorem rule_8d4a2f4ec2d1_26 (f : Key → Fact) :
    evaluate check_8d4a2f4ec2d1_26 f = .opposed ↔ Opposed check_8d4a2f4ec2d1_26 f :=
  opposed_iff _ _
example : probes check_8d4a2f4ec2d1_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第四条（节选）　新增绿地属于重点绿地范围的，应当列入重点绿地名录。
条件义务
-/
def check_5cc5a206a9e2_4 : Clause := .duty "新增绿地属于重点绿地范围的" "" "列入重点绿地名录"
theorem rule_5cc5a206a9e2_4 (f : Key → Fact) :
    evaluate check_5cc5a206a9e2_4 f = .opposed ↔ Opposed check_5cc5a206a9e2_4 f :=
  opposed_iff _ _
example : probes check_5cc5a206a9e2_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第八条（节选）　属于人民政府投资的，应当在竣工验收后一个月内移交县（市、区）教育行政部门。
条件义务
-/
def check_1c57a82d2139_8 : Clause := .duty "属于人民政府投资的" "" "在竣工验收后一个月内移交县（市、区）教育行政部门"
theorem rule_1c57a82d2139_8 (f : Key → Fact) :
    evaluate check_1c57a82d2139_8 f = .opposed ↔ Opposed check_1c57a82d2139_8 f :=
  opposed_iff _ _
example : probes check_1c57a82d2139_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第十八条（节选）　学前教育机构应当依法保障教师及其他工作人员的工资、福利待遇，并按规定为其缴纳社会保险费。
并列义务
-/
def check_1c57a82d2139_18 : Clause := .both "学前教育机构" "依法保障教师及其他工作人员的工资、福利待遇" "按规定为其缴纳社会保险费"
theorem rule_1c57a82d2139_18 (f : Key → Fact) :
    evaluate check_1c57a82d2139_18 f = .opposed ↔ Opposed check_1c57a82d2139_18 f :=
  opposed_iff _ _
example : probes check_1c57a82d2139_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第十四条（节选）　生产经营单位使用被派遣劳动者从事作业活动的，应当计入该生产经营单位的从业人员人数。
条件义务
-/
def check_5de143724a26_14 : Clause := .duty "生产经营单位使用被派遣劳动者从事作业活动的" "" "计入该生产经营单位的从业人员人数"
theorem rule_5de143724a26_14 (f : Key → Fact) :
    evaluate check_5de143724a26_14 f = .opposed ↔ Opposed check_5de143724a26_14 f :=
  opposed_iff _ _
example : probes check_5de143724a26_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第二十三条（节选）　生产经营单位应当保障安全出口和疏散通道畅通，并按照规定设置明显标志。
并列义务
-/
def check_5de143724a26_23 : Clause := .both "生产经营单位" "保障安全出口和疏散通道畅通" "按照规定设置明显标志"
theorem rule_5de143724a26_23 (f : Key → Fact) :
    evaluate check_5de143724a26_23 f = .opposed ↔ Opposed check_5de143724a26_23 f :=
  opposed_iff _ _
example : probes check_5de143724a26_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第二十八条（节选）　道路危险货物运输企业异地经营累计三个月以上的，应当向市交通运输管理部门备案并接受其监督。
条件义务
-/
def check_5de143724a26_28 : Clause := .duty "道路危险货物运输企业异地经营累计三个月以上的" "" "向市交通运输管理部门备案并接受其监督"
theorem rule_5de143724a26_28 (f : Key → Fact) :
    evaluate check_5de143724a26_28 f = .opposed ↔ Opposed check_5de143724a26_28 f :=
  opposed_iff _ _
example : probes check_5de143724a26_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第六条（节选）　市、县（市、区）人民政府应当将山林的培育、保护和管理所需经费列入政府财政预算，并逐年增加。
并列义务
-/
def check_3c4888a1fbf9_6 : Clause := .both "市、县（市、区）人民政府" "将山林的培育、保护和管理所需经费列入政府财政预算" "逐年增加"
theorem rule_3c4888a1fbf9_6 (f : Key → Fact) :
    evaluate check_3c4888a1fbf9_6 f = .opposed ↔ Opposed check_3c4888a1fbf9_6 f :=
  opposed_iff _ _
example : probes check_3c4888a1fbf9_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第十条（节选）　确需变更的，应当由原批准机关批准。
条件义务
-/
def check_3c4888a1fbf9_10 : Clause := .duty "确需变更的" "" "由原批准机关批准"
theorem rule_3c4888a1fbf9_10 (f : Key → Fact) :
    evaluate check_3c4888a1fbf9_10 f = .opposed ↔ Opposed check_3c4888a1fbf9_10 f :=
  opposed_iff _ _
example : probes check_3c4888a1fbf9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第十一条（节选）　现有农贸市场不符合建设标准的，应当按照建设标准进行改造。
条件义务
-/
def check_43566d1db24d_11 : Clause := .duty "现有农贸市场不符合建设标准的" "" "按照建设标准进行改造"
theorem rule_43566d1db24d_11 (f : Key → Fact) :
    evaluate check_43566d1db24d_11 f = .opposed ↔ Opposed check_43566d1db24d_11 f :=
  opposed_iff _ _
example : probes check_43566d1db24d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第十六条（节选）　临时停车场、临时停车泊位实行收费的，应当符合收费的相关规定。
条件义务
-/
def check_8f2932b79cb1_16 : Clause := .duty "临时停车场、临时停车泊位实行收费的" "" "符合收费的相关规定"
theorem rule_8f2932b79cb1_16 (f : Key → Fact) :
    evaluate check_8f2932b79cb1_16 f = .opposed ↔ Opposed check_8f2932b79cb1_16 f :=
  opposed_iff _ _
example : probes check_8f2932b79cb1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第十条（节选）　建筑物外立面装饰装修设置户外广告设施的，应当到城市管理部门办理许可手续。
条件义务
-/
def check_b363c780c26b_10 : Clause := .duty "建筑物外立面装饰装修设置户外广告设施的" "" "到城市管理部门办理许可手续"
theorem rule_b363c780c26b_10 (f : Key → Fact) :
    evaluate check_b363c780c26b_10 f = .opposed ↔ Opposed check_b363c780c26b_10 f :=
  opposed_iff _ _
example : probes check_b363c780c26b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第二十一条（节选）　经房屋安全行政主管部门许可变动房屋结构的，应当按照许可内容施工。
条件义务
-/
def check_63d14417e4a3_21 : Clause := .duty "经房屋安全行政主管部门许可变动房屋结构的" "" "按照许可内容施工"
theorem rule_63d14417e4a3_21 (f : Key → Fact) :
    evaluate check_63d14417e4a3_21 f = .opposed ↔ Opposed check_63d14417e4a3_21 f :=
  opposed_iff _ _
example : probes check_63d14417e4a3_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第二十九条（节选）　因自然灾害造成一定区域内房屋受损的，市、县（市）、区人民政府应当及时组织房屋安全鉴定单位对受损房屋进行鉴定。
条件义务
-/
def check_63d14417e4a3_29 : Clause := .duty "因自然灾害造成一定区域内房屋受损的" "市、县（市）、区人民政府" "及时组织房屋安全鉴定单位对受损房屋进行鉴定"
theorem rule_63d14417e4a3_29 (f : Key → Fact) :
    evaluate check_63d14417e4a3_29 f = .opposed ↔ Opposed check_63d14417e4a3_29 f :=
  opposed_iff _ _
example : probes check_63d14417e4a3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第三十九条（节选）　有关部门、单位应当依法支持扬尘污染公益诉讼，并提供便利。
并列义务
-/
def check_daf7360b461e_39 : Clause := .both "有关部门、单位" "依法支持扬尘污染公益诉讼" "提供便利"
theorem rule_daf7360b461e_39 (f : Key → Fact) :
    evaluate check_daf7360b461e_39 f = .opposed ↔ Opposed check_daf7360b461e_39 f :=
  opposed_iff _ _
example : probes check_daf7360b461e_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第十条（节选）　企业事业单位内部区域未实行雨污分流的，应当制定雨污分流改造计划并予以实施。
条件义务
-/
def check_a5a38bfea25f_10 : Clause := .duty "企业事业单位内部区域未实行雨污分流的" "" "制定雨污分流改造计划并予以实施"
theorem rule_a5a38bfea25f_10 (f : Key → Fact) :
    evaluate check_a5a38bfea25f_10 f = .opposed ↔ Opposed check_a5a38bfea25f_10 f :=
  opposed_iff _ _
example : probes check_a5a38bfea25f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第十四条（节选）　排水行政主管部门应当建立排水设施信息系统，并将排水设施信息及时报送城建档案管理机构。
并列义务
-/
def check_a5a38bfea25f_14 : Clause := .both "排水行政主管部门" "建立排水设施信息系统" "将排水设施信息及时报送城建档案管理机构"
theorem rule_a5a38bfea25f_14 (f : Key → Fact) :
    evaluate check_a5a38bfea25f_14 f = .opposed ↔ Opposed check_a5a38bfea25f_14 f :=
  opposed_iff _ _
example : probes check_a5a38bfea25f_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第二十七条（节选）　数据作为非货币财产出资的，应当委托具有相应资质的资产评估机构进行评估作价。
条件义务
-/
def check_bbd1aecc70a7_27 : Clause := .duty "数据作为非货币财产出资的" "" "委托具有相应资质的资产评估机构进行评估作价"
theorem rule_bbd1aecc70a7_27 (f : Key → Fact) :
    evaluate check_bbd1aecc70a7_27 f = .opposed ↔ Opposed check_bbd1aecc70a7_27 f :=
  opposed_iff _ _
example : probes check_bbd1aecc70a7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第二十三条（节选）　市、县（市）、区人民政府及其有关部门应当依照法律、法规和国家规定对见义勇为人员予以奖励，并为见义勇为人员及其近亲属提供法律援助和生活保障。
并列义务
-/
def check_ff3fe3fcde9a_23 : Clause := .both "市、县（市）、区人民政府及其有关部门" "依照法律、法规和国家规定对见义勇为人员予以奖励" "为见义勇为人员及其近亲属提供法律援助和生活保障"
theorem rule_ff3fe3fcde9a_23 (f : Key → Fact) :
    evaluate check_ff3fe3fcde9a_23 f = .opposed ↔ Opposed check_ff3fe3fcde9a_23 f :=
  opposed_iff _ _
example : probes check_ff3fe3fcde9a_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第二十六条（节选）　通过网络经营旅行社业务的，应当在其网站首页醒目位置公开营业执照、旅行社经营许可证登载的信息。
条件义务
-/
def check_fd78f67ece92_26 : Clause := .duty "通过网络经营旅行社业务的" "" "在其网站首页醒目位置公开营业执照、旅行社经营许可证登载的信息"
theorem rule_fd78f67ece92_26 (f : Key → Fact) :
    evaluate check_fd78f67ece92_26 f = .opposed ↔ Opposed check_fd78f67ece92_26 f :=
  opposed_iff _ _
example : probes check_fd78f67ece92_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第二十七条（节选）　俱乐部、车友会、媒体以及其他召集旅游者的单位和个人未取得旅行社经营许可的，不得从事旅行社业务。
条件禁止
-/
def check_fd78f67ece92_27 : Clause := .ban "俱乐部、车友会、媒体以及其他召集旅游者的单位和个人未取得旅行社经营许可的" "" "从事旅行社业务"
theorem rule_fd78f67ece92_27 (f : Key → Fact) :
    evaluate check_fd78f67ece92_27 f = .opposed ↔ Opposed check_fd78f67ece92_27 f :=
  opposed_iff _ _
example : probes check_fd78f67ece92_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第十一条（节选）　对不符合献血条件的，应当向本人说明情况。
条件义务
-/
def check_5990905d99be_11 : Clause := .duty "对不符合献血条件的" "" "向本人说明情况"
theorem rule_5990905d99be_11 (f : Key → Fact) :
    evaluate check_5990905d99be_11 f = .opposed ↔ Opposed check_5990905d99be_11 f :=
  opposed_iff _ _
example : probes check_5990905d99be_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第十五条（节选）　对献血后经检测血液不合格的，采供血机构应当及时向献血者告知检测情况并提示就医。
条件义务
-/
def check_5990905d99be_15 : Clause := .duty "对献血后经检测血液不合格的" "采供血机构" "及时向献血者告知检测情况并提示就医"
theorem rule_5990905d99be_15 (f : Key → Fact) :
    evaluate check_5990905d99be_15 f = .opposed ↔ Opposed check_5990905d99be_15 f :=
  opposed_iff _ _
example : probes check_5990905d99be_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第四条（节选）　景区管理机构应当建立健全景区土地和建筑物管理的各项制度，并向社会公开。
并列义务
-/
def check_60a15d8de365_4 : Clause := .both "景区管理机构" "建立健全景区土地和建筑物管理的各项制度" "向社会公开"
theorem rule_60a15d8de365_4 (f : Key → Fact) :
    evaluate check_60a15d8de365_4 f = .opposed ↔ Opposed check_60a15d8de365_4 f :=
  opposed_iff _ _
example : probes check_60a15d8de365_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第十四条（节选）　对于举报属实的，景区所在地人民政府应当对举报人给予奖励。
条件义务
-/
def check_60a15d8de365_14 : Clause := .duty "对于举报属实的" "景区所在地人民政府" "对举报人给予奖励"
theorem rule_60a15d8de365_14 (f : Key → Fact) :
    evaluate check_60a15d8de365_14 f = .opposed ↔ Opposed check_60a15d8de365_14 f :=
  opposed_iff _ _
example : probes check_60a15d8de365_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第二十五条（节选）　村集体经济组织实行会计委托代理的，应当配备一名主办会计。
条件义务
-/
def check_430f518651dd_25 : Clause := .duty "村集体经济组织实行会计委托代理的" "" "配备一名主办会计"
theorem rule_430f518651dd_25 (f : Key → Fact) :
    evaluate check_430f518651dd_25 f = .opposed ↔ Opposed check_430f518651dd_25 f :=
  opposed_iff _ _
example : probes check_430f518651dd_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第七条（节选）　卫生健康部门应当及时将相关信息与残疾人联合会共享，并组织开展早期干预。
并列义务
-/
def check_77dfcd2e29d2_7 : Clause := .both "卫生健康部门" "及时将相关信息与残疾人联合会共享" "组织开展早期干预"
theorem rule_77dfcd2e29d2_7 (f : Key → Fact) :
    evaluate check_77dfcd2e29d2_7 f = .opposed ↔ Opposed check_77dfcd2e29d2_7 f :=
  opposed_iff _ _
example : probes check_77dfcd2e29d2_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第十四条（节选）　安排残疾人就业未达到规定比例的，应当按照规定缴纳残疾人就业保障金。
条件义务
-/
def check_77dfcd2e29d2_14 : Clause := .duty "安排残疾人就业未达到规定比例的" "" "按照规定缴纳残疾人就业保障金"
theorem rule_77dfcd2e29d2_14 (f : Key → Fact) :
    evaluate check_77dfcd2e29d2_14 f = .opposed ↔ Opposed check_77dfcd2e29d2_14 f :=
  opposed_iff _ _
example : probes check_77dfcd2e29d2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第二十六条（节选）　船舶需要护航的，应当向交通运输综合行政执法机构申请护航。
条件义务
-/
def check_ce61188afabf_26 : Clause := .duty "船舶需要护航的" "" "向交通运输综合行政执法机构申请护航"
theorem rule_ce61188afabf_26 (f : Key → Fact) :
    evaluate check_ce61188afabf_26 f = .opposed ↔ Opposed check_ce61188afabf_26 f :=
  opposed_iff _ _
example : probes check_ce61188afabf_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第三十条（节选）　实施技术监控的，应当设立标识。
条件义务
-/
def check_ce61188afabf_30 : Clause := .duty "实施技术监控的" "" "设立标识"
theorem rule_ce61188afabf_30 (f : Key → Fact) :
    evaluate check_ce61188afabf_30 f = .opposed ↔ Opposed check_ce61188afabf_30 f :=
  opposed_iff _ _
example : probes check_ce61188afabf_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第六条（节选）　河道采砂规划涉及交通、电力、通信、铁路等部门和单位的，编制部门应当征求上述部门和单位的意见。
条件义务
-/
def check_0080b88d8c11_6 : Clause := .duty "河道采砂规划涉及交通、电力、通信、铁路等部门和单位的" "编制部门" "征求上述部门和单位的意见"
theorem rule_0080b88d8c11_6 (f : Key → Fact) :
    evaluate check_0080b88d8c11_6 f = .opposed ↔ Opposed check_0080b88d8c11_6 f :=
  opposed_iff _ _
example : probes check_0080b88d8c11_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第十九条（节选）　机关、团体、企业、事业等单位应当制定本单位灭火和应急疏散预案，并定期组织演练。
并列义务
-/
def check_352ab8a51149_19 : Clause := .both "机关、团体、企业、事业等单位" "制定本单位灭火和应急疏散预案" "定期组织演练"
theorem rule_352ab8a51149_19 (f : Key → Fact) :
    evaluate check_352ab8a51149_19 f = .opposed ↔ Opposed check_352ab8a51149_19 f :=
  opposed_iff _ _
example : probes check_352ab8a51149_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第六条（节选）　市、县（市）、铜山区、贾汪区人民政府应当组织有关部门编制覆盖城乡的消防专项规划，并统筹纳入国土空间规划。
并列义务
-/
def check_87418de26d2b_6 : Clause := .both "市、县（市）、铜山区、贾汪区人民政府" "组织有关部门编制覆盖城乡的消防专项规划" "统筹纳入国土空间规划"
theorem rule_87418de26d2b_6 (f : Key → Fact) :
    evaluate check_87418de26d2b_6 f = .opposed ↔ Opposed check_87418de26d2b_6 f :=
  opposed_iff _ _
example : probes check_87418de26d2b_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当按照国家和省有关规定建立消防救援队，并按照相关标准配备消防装备和相关设施。
并列义务
-/
def check_87418de26d2b_31 : Clause := .both "市、县（市）、区人民政府" "按照国家和省有关规定建立消防救援队" "按照相关标准配备消防装备和相关设施"
theorem rule_87418de26d2b_31 (f : Key → Fact) :
    evaluate check_87418de26d2b_31 f = .opposed ↔ Opposed check_87418de26d2b_31 f :=
  opposed_iff _ _
example : probes check_87418de26d2b_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第十二条（节选）　自然资源和规划部门应当将配套的生活垃圾分类收集设施建设要求纳入规划条件，并监督实施。
并列义务
-/
def check_ccf36245318f_12 : Clause := .both "自然资源和规划部门" "将配套的生活垃圾分类收集设施建设要求纳入规划条件" "监督实施"
theorem rule_ccf36245318f_12 (f : Key → Fact) :
    evaluate check_ccf36245318f_12 f = .opposed ↔ Opposed check_ccf36245318f_12 f :=
  opposed_iff _ _
example : probes check_ccf36245318f_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第十三条（节选）　已有的生活垃圾收集设施、场所不符合环境卫生设施、场所设置标准的，应当予以改造。
条件义务
-/
def check_ccf36245318f_13 : Clause := .duty "已有的生活垃圾收集设施、场所不符合环境卫生设施、场所设置标准的" "" "予以改造"
theorem rule_ccf36245318f_13 (f : Key → Fact) :
    evaluate check_ccf36245318f_13 f = .opposed ↔ Opposed check_ccf36245318f_13 f :=
  opposed_iff _ _
example : probes check_ccf36245318f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第二十八条（节选）　分类并集中收集的有害垃圾属于危险废物的，应当按照危险废物管理。
条件义务
-/
def check_ccf36245318f_28 : Clause := .duty "分类并集中收集的有害垃圾属于危险废物的" "" "按照危险废物管理"
theorem rule_ccf36245318f_28 (f : Key → Fact) :
    evaluate check_ccf36245318f_28 f = .opposed ↔ Opposed check_ccf36245318f_28 f :=
  opposed_iff _ _
example : probes check_ccf36245318f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第三十四条（节选）　管理责任人发现收集、运输单位不符合分类收集、运输要求的，应当报告环境卫生主管部门处理。
条件义务
-/
def check_ccf36245318f_34 : Clause := .duty "管理责任人发现收集、运输单位不符合分类收集、运输要求的" "" "报告环境卫生主管部门处理"
theorem rule_ccf36245318f_34 (f : Key → Fact) :
    evaluate check_ccf36245318f_34 f = .opposed ↔ Opposed check_ccf36245318f_34 f :=
  opposed_iff _ _
example : probes check_ccf36245318f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第十一条（节选）　既有住宅申请使用共有部分加装电梯且符合相关法律、法规规定的，相关部门应当依法予以办理批准手续。
条件义务
-/
def check_5df0436db855_11 : Clause := .duty "既有住宅申请使用共有部分加装电梯且符合相关法律、法规规定的" "相关部门" "依法予以办理批准手续"
theorem rule_5df0436db855_11 (f : Key → Fact) :
    evaluate check_5df0436db855_11 f = .opposed ↔ Opposed check_5df0436db855_11 f :=
  opposed_iff _ _
example : probes check_5df0436db855_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第十八条（节选）　电梯使用单位发生变更的，原电梯使用单位和变更后的电梯使用单位应当在变更后三十日内向原登记部门办理变更手续。
条件义务
-/
def check_5df0436db855_18 : Clause := .duty "电梯使用单位发生变更的" "原电梯使用单位和变更后的电梯使用单位" "在变更后三十日内向原登记部门办理变更手续"
theorem rule_5df0436db855_18 (f : Key → Fact) :
    evaluate check_5df0436db855_18 f = .opposed ↔ Opposed check_5df0436db855_18 f :=
  opposed_iff _ _
example : probes check_5df0436db855_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第十八条（节选）　相关单位通过排查走访发现有需要法律咨询、代理等法律援助服务的，应当告知或者协助当事人向法律援助机构依法申请。
条件义务
-/
def check_a94ebaa7eec6_18 : Clause := .duty "相关单位通过排查走访发现有需要法律咨询、代理等法律援助服务的" "" "告知或者协助当事人向法律援助机构依法申请"
theorem rule_a94ebaa7eec6_18 (f : Key → Fact) :
    evaluate check_a94ebaa7eec6_18 f = .opposed ↔ Opposed check_a94ebaa7eec6_18 f :=
  opposed_iff _ _
example : probes check_a94ebaa7eec6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第三十一条（节选）　行政机关发现作出的行政行为确有错误应予纠正的，应当主动纠正。
条件义务
-/
def check_a94ebaa7eec6_31 : Clause := .duty "行政机关发现作出的行政行为确有错误应予纠正的" "" "主动纠正"
theorem rule_a94ebaa7eec6_31 (f : Key → Fact) :
    evaluate check_a94ebaa7eec6_31 f = .opposed ↔ Opposed check_a94ebaa7eec6_31 f :=
  opposed_iff _ _
example : probes check_a94ebaa7eec6_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第十二条（节选）　老年教育机构变更、终止的，应当依法办理变更、注销登记。
条件义务
-/
def check_b254fc823888_12 : Clause := .duty "老年教育机构变更、终止的" "" "依法办理变更、注销登记"
theorem rule_b254fc823888_12 (f : Key → Fact) :
    evaluate check_b254fc823888_12 f = .opposed ↔ Opposed check_b254fc823888_12 f :=
  opposed_iff _ _
example : probes check_b254fc823888_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第二十二条（节选）　节约用水设施未建成或者未达到国家规定要求的，不得投入使用。
条件禁止
-/
def check_0ff0dd7d5023_22 : Clause := .ban "节约用水设施未建成或者未达到国家规定要求的" "" "投入使用"
theorem rule_0ff0dd7d5023_22 (f : Key → Fact) :
    evaluate check_0ff0dd7d5023_22 f = .opposed ↔ Opposed check_0ff0dd7d5023_22 f :=
  opposed_iff _ _
example : probes check_0ff0dd7d5023_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第四十条（节选）　沿线建（构）筑物、植物可能妨碍行车瞭望或者侵入线路限界的，责任人应当及时采取措施消除影响。
条件义务
-/
def check_9394495c249c_40 : Clause := .duty "沿线建（构）筑物、植物可能妨碍行车瞭望或者侵入线路限界的" "责任人" "及时采取措施消除影响"
theorem rule_9394495c249c_40 (f : Key → Fact) :
    evaluate check_9394495c249c_40 f = .opposed ↔ Opposed check_9394495c249c_40 f :=
  opposed_iff _ _
example : probes check_9394495c249c_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第四十三条（节选）　轨道交通跨城市运营的，市人民政府应当建立跨区域运营突发事件应急合作机制。
条件义务
-/
def check_9394495c249c_43 : Clause := .duty "轨道交通跨城市运营的" "市人民政府" "建立跨区域运营突发事件应急合作机制"
theorem rule_9394495c249c_43 (f : Key → Fact) :
    evaluate check_9394495c249c_43 f = .opposed ↔ Opposed check_9394495c249c_43 f :=
  opposed_iff _ _
example : probes check_9394495c249c_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第四十七条（节选）　发生突发事件严重影响轨道交通安全的，应当及时启动轨道交通应急预案。
条件义务
-/
def check_9394495c249c_47 : Clause := .duty "发生突发事件严重影响轨道交通安全的" "" "及时启动轨道交通应急预案"
theorem rule_9394495c249c_47 (f : Key → Fact) :
    evaluate check_9394495c249c_47 f = .opposed ↔ Opposed check_9394495c249c_47 f :=
  opposed_iff _ _
example : probes check_9394495c249c_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第十四条（节选）　机场管理机构应当定期收集观音机场净空关注区域内高大建筑物、构筑物的信息，并复核其对飞行安全的影响。
并列义务
-/
def check_7d45c635e10f_14 : Clause := .both "机场管理机构" "定期收集观音机场净空关注区域内高大建筑物、构筑物的信息" "复核其对飞行安全的影响"
theorem rule_7d45c635e10f_14 (f : Key → Fact) :
    evaluate check_7d45c635e10f_14 f = .opposed ↔ Opposed check_7d45c635e10f_14 f :=
  opposed_iff _ _
example : probes check_7d45c635e10f_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
