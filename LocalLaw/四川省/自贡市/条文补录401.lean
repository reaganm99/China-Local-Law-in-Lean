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

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第二十一条（节选）　民间井盐历史文化资源有损毁危险、保护管理责任人不具备修缮能力的，当地人民政府应当给予帮助。
条件义务
-/
def check_15d61d2c412f_21 : Clause := .duty "民间井盐历史文化资源有损毁危险、保护管理责任人不具备修缮能力的" "当地人民政府" "给予帮助"
theorem rule_15d61d2c412f_21 (f : Key → Fact) :
    evaluate check_15d61d2c412f_21 f = .opposed ↔ Opposed check_15d61d2c412f_21 f :=
  opposed_iff _ _
example : probes check_15d61d2c412f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第十三条（节选）　提出审议项目的单位应当同时提交地方性法规建议稿，并明确拟提请市人民代表大会常务委员会审议的时间。
并列义务
-/
def check_ae10cae5e257_13 : Clause := .both "提出审议项目的单位" "同时提交地方性法规建议稿" "明确拟提请市人民代表大会常务委员会审议的时间"
theorem rule_ae10cae5e257_13 (f : Key → Fact) :
    evaluate check_ae10cae5e257_13 f = .opposed ↔ Opposed check_ae10cae5e257_13 f :=
  opposed_iff _ _
example : probes check_ae10cae5e257_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第十五条（节选）　涉及需要省人民代表大会常务委员会审查批准的立法项目的，应当报省人民代表大会常务委员会法制工作机构。
条件义务
-/
def check_ae10cae5e257_15 : Clause := .duty "涉及需要省人民代表大会常务委员会审查批准的立法项目的" "" "报省人民代表大会常务委员会法制工作机构"
theorem rule_ae10cae5e257_15 (f : Key → Fact) :
    evaluate check_ae10cae5e257_15 f = .opposed ↔ Opposed check_ae10cae5e257_15 f :=
  opposed_iff _ _
example : probes check_ae10cae5e257_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第二十三条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_ae10cae5e257_23 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_ae10cae5e257_23 (f : Key → Fact) :
    evaluate check_ae10cae5e257_23 f = .opposed ↔ Opposed check_ae10cae5e257_23 f :=
  opposed_iff _ _
example : probes check_ae10cae5e257_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第三十四条（节选）　主任会议决定不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ae10cae5e257_34 : Clause := .duty "主任会议决定不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_ae10cae5e257_34 (f : Key → Fact) :
    evaluate check_ae10cae5e257_34 f = .opposed ↔ Opposed check_ae10cae5e257_34 f :=
  opposed_iff _ _
example : probes check_ae10cae5e257_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第六十一条（节选）　本市地方性法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_ae10cae5e257_61 : Clause := .duty "本市地方性法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_ae10cae5e257_61 (f : Key → Fact) :
    evaluate check_ae10cae5e257_61 f = .opposed ↔ Opposed check_ae10cae5e257_61 f :=
  opposed_iff _ _
example : probes check_ae10cae5e257_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第六十二条（节选）　地方性法规实施满一年的，市人民政府及其有关部门应当向常务委员会报告法规实施情况。
条件义务
-/
def check_ae10cae5e257_62 : Clause := .duty "地方性法规实施满一年的" "市人民政府及其有关部门" "向常务委员会报告法规实施情况"
theorem rule_ae10cae5e257_62 (f : Key → Fact) :
    evaluate check_ae10cae5e257_62 f = .opposed ↔ Opposed check_ae10cae5e257_62 f :=
  opposed_iff _ _
example : probes check_ae10cae5e257_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第十八条（节选）　依法对涉案财物采取查封、扣押、冻结等强制措施的，不得超权限、超范围、超数额、超时限。
条件禁止
-/
def check_998a481e4706_18 : Clause := .ban "依法对涉案财物采取查封、扣押、冻结等强制措施的" "" "超权限、超范围、超数额、超时限"
theorem rule_998a481e4706_18 (f : Key → Fact) :
    evaluate check_998a481e4706_18 f = .opposed ↔ Opposed check_998a481e4706_18 f :=
  opposed_iff _ _
example : probes check_998a481e4706_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第二十三条（节选）　因建设施工需占用或者挖掘城市道路的，应当依法办理审批手续。
条件义务
-/
def check_873902405857_23 : Clause := .duty "因建设施工需占用或者挖掘城市道路的" "" "依法办理审批手续"
theorem rule_873902405857_23 (f : Key → Fact) :
    evaluate check_873902405857_23 f = .opposed ↔ Opposed check_873902405857_23 f :=
  opposed_iff _ _
example : probes check_873902405857_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第二十四条（节选）　因施工需要断道、停水、停电、停气和中断通讯的，相关单位应当按照法律、法规的规定予以公告。
条件义务
-/
def check_873902405857_24 : Clause := .duty "因施工需要断道、停水、停电、停气和中断通讯的" "相关单位" "按照法律、法规的规定予以公告"
theorem rule_873902405857_24 (f : Key → Fact) :
    evaluate check_873902405857_24 f = .opposed ↔ Opposed check_873902405857_24 f :=
  opposed_iff _ _
example : probes check_873902405857_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第四十一条（节选）　在施工现场装卸建筑材料的，应当采取减轻噪声的作业方式。
条件义务
-/
def check_873902405857_41 : Clause := .duty "在施工现场装卸建筑材料的" "" "采取减轻噪声的作业方式"
theorem rule_873902405857_41 (f : Key → Fact) :
    evaluate check_873902405857_41 f = .opposed ↔ Opposed check_873902405857_41 f :=
  opposed_iff _ _
example : probes check_873902405857_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第十四条（节选）　开展区域地质调查或者科研单位、高等院校等因科学研究、教学需要零星采集恐龙化石标本的，应当在采集活动开始前将采集时间、采集地点、采集数量等情况依法书面告知省人民政府自然资源主管部门。
条件义务
-/
def check_270f8c71081a_14 : Clause := .duty "开展区域地质调查或者科研单位、高等院校等因科学研究、教学需要零星采集恐龙化石标本的" "" "在采集活动开始前将采集时间、采集地点、采集数量等情况依法书面告知省人民政府自然资源主管部门"
theorem rule_270f8c71081a_14 (f : Key → Fact) :
    evaluate check_270f8c71081a_14 f = .opposed ↔ Opposed check_270f8c71081a_14 f :=
  opposed_iff _ _
example : probes check_270f8c71081a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第十七条（节选）　运送到境外的，应当依照国家有关规定办理相关手续。
条件义务
-/
def check_270f8c71081a_17 : Clause := .duty "运送到境外的" "" "依照国家有关规定办理相关手续"
theorem rule_270f8c71081a_17 (f : Key → Fact) :
    evaluate check_270f8c71081a_17 f = .opposed ↔ Opposed check_270f8c71081a_17 f :=
  opposed_iff _ _
example : probes check_270f8c71081a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第八条（节选）　确需调整的，应当按照原审批程序报批和公布。
条件义务
-/
def check_fc82d0858a7d_8 : Clause := .duty "确需调整的" "" "按照原审批程序报批和公布"
theorem rule_fc82d0858a7d_8 (f : Key → Fact) :
    evaluate check_fc82d0858a7d_8 f = .opposed ↔ Opposed check_fc82d0858a7d_8 f :=
  opposed_iff _ _
example : probes check_fc82d0858a7d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第二十条（节选）　因见义勇为致使其合法权益受到损害的，法律援助机构应当提供法律援助。
条件义务
-/
def check_268e43b731d9_20 : Clause := .duty "因见义勇为致使其合法权益受到损害的" "法律援助机构" "提供法律援助"
theorem rule_268e43b731d9_20 (f : Key → Fact) :
    evaluate check_268e43b731d9_20 f = .opposed ↔ Opposed check_268e43b731d9_20 f :=
  opposed_iff _ _
example : probes check_268e43b731d9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第二十二条（节选）　市、县级人民政府应当建立健全文明行为工作目标责任制和考评制度，并对目标任务责任落实情况进行检查、考评。
并列义务
-/
def check_268e43b731d9_22 : Clause := .both "市、县级人民政府" "建立健全文明行为工作目标责任制和考评制度" "对目标任务责任落实情况进行检查、考评"
theorem rule_268e43b731d9_22 (f : Key → Fact) :
    evaluate check_268e43b731d9_22 f = .opposed ↔ Opposed check_268e43b731d9_22 f :=
  opposed_iff _ _
example : probes check_268e43b731d9_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第十五条（节选）　道路临时停车泊位需要撤除的，应当及时恢复道路原状。
条件义务
-/
def check_dea53478dd04_15 : Clause := .duty "道路临时停车泊位需要撤除的" "" "及时恢复道路原状"
theorem rule_dea53478dd04_15 (f : Key → Fact) :
    evaluate check_dea53478dd04_15 f = .opposed ↔ Opposed check_dea53478dd04_15 f :=
  opposed_iff _ _
example : probes check_dea53478dd04_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第十条（节选）　新建物业的，建设单位应当按照标准分别配置具备通水、通电、通信、卫生、采光、通风等基本使用功能和办公条件的物业服务用房、业主委员会用房。
条件义务
-/
def check_7e556fc8ed1b_10 : Clause := .duty "新建物业的" "建设单位" "按照标准分别配置具备通水、通电、通信、卫生、采光、通风等基本使用功能和办公条件的物业服务用房、业主委员会用房"
theorem rule_7e556fc8ed1b_10 (f : Key → Fact) :
    evaluate check_7e556fc8ed1b_10 f = .opposed ↔ Opposed check_7e556fc8ed1b_10 f :=
  opposed_iff _ _
example : probes check_7e556fc8ed1b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第三十六条（节选）　违法建设情形消除的，有关行政执法部门应当及时书面告知不动产登记机构解除限制。
条件义务
-/
def check_7e556fc8ed1b_36 : Clause := .duty "违法建设情形消除的" "有关行政执法部门" "及时书面告知不动产登记机构解除限制"
theorem rule_7e556fc8ed1b_36 (f : Key → Fact) :
    evaluate check_7e556fc8ed1b_36 f = .opposed ↔ Opposed check_7e556fc8ed1b_36 f :=
  opposed_iff _ _
example : probes check_7e556fc8ed1b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第三十八条（节选）　物业服务区域具备充电设施安装条件的，应当按照相关规范、标准安装。
条件义务
-/
def check_7e556fc8ed1b_38 : Clause := .duty "物业服务区域具备充电设施安装条件的" "" "按照相关规范、标准安装"
theorem rule_7e556fc8ed1b_38 (f : Key → Fact) :
    evaluate check_7e556fc8ed1b_38 f = .opposed ↔ Opposed check_7e556fc8ed1b_38 f :=
  opposed_iff _ _
example : probes check_7e556fc8ed1b_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第十四条（节选）　采取企业、农户合作模式进行畜禽养殖的，企业应当指导农户采取措施做好畜禽养殖污染防治工作。
条件义务
-/
def check_a80637c54d00_14 : Clause := .duty "采取企业、农户合作模式进行畜禽养殖的" "企业" "指导农户采取措施做好畜禽养殖污染防治工作"
theorem rule_a80637c54d00_14 (f : Key → Fact) :
    evaluate check_a80637c54d00_14 f = .opposed ↔ Opposed check_a80637c54d00_14 f :=
  opposed_iff _ _
example : probes check_a80637c54d00_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第十七条（节选）　采取企业、农户合作模式进行畜禽养殖的，企业应当协助农户采取有效措施对畜禽养殖废弃物进行综合利用和无害化处理。
条件义务
-/
def check_a80637c54d00_17 : Clause := .duty "采取企业、农户合作模式进行畜禽养殖的" "企业" "协助农户采取有效措施对畜禽养殖废弃物进行综合利用和无害化处理"
theorem rule_a80637c54d00_17 (f : Key → Fact) :
    evaluate check_a80637c54d00_17 f = .opposed ↔ Opposed check_a80637c54d00_17 f :=
  opposed_iff _ _
example : probes check_a80637c54d00_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第七条（节选）　市、区县、乡镇人民政府和有关部门应当设立、公布举报电话，并建立社会举报投诉的快速回应机制。
并列义务
-/
def check_82603b88909e_7 : Clause := .both "市、区县、乡镇人民政府和有关部门" "设立、公布举报电话" "建立社会举报投诉的快速回应机制"
theorem rule_82603b88909e_7 (f : Key → Fact) :
    evaluate check_82603b88909e_7 f = .opposed ↔ Opposed check_82603b88909e_7 f :=
  opposed_iff _ _
example : probes check_82603b88909e_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第二十七条（节选）　集中式饮用水水源地内的有关单位应当制定相应的突发事件应急预案，并报市、区县人民政府备案。
并列义务
-/
def check_82603b88909e_27 : Clause := .both "集中式饮用水水源地内的有关单位" "制定相应的突发事件应急预案" "报市、区县人民政府备案"
theorem rule_82603b88909e_27 (f : Key → Fact) :
    evaluate check_82603b88909e_27 f = .opposed ↔ Opposed check_82603b88909e_27 f :=
  opposed_iff _ _
example : probes check_82603b88909e_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
