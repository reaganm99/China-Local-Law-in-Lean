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

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第十七条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_ba7e7447f6be_17 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_ba7e7447f6be_17 (f : Key → Fact) :
    evaluate check_ba7e7447f6be_17 f = .opposed ↔ Opposed check_ba7e7447f6be_17 f :=
  opposed_iff _ _
example : probes check_ba7e7447f6be_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第十四条（节选）　不符合设立条件的，市场监督管理部门不得办理登记手续。
条件禁止
-/
def check_70c63090629f_14 : Clause := .ban "不符合设立条件的" "市场监督管理部门" "办理登记手续"
theorem rule_70c63090629f_14 (f : Key → Fact) :
    evaluate check_70c63090629f_14 f = .opposed ↔ Opposed check_70c63090629f_14 f :=
  opposed_iff _ _
example : probes check_70c63090629f_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第二十六条（节选）　由市、县（区）人民政府组织实施示范性整治改造的，保护责任人应当予以配合。
条件义务
-/
def check_cea88217bc4f_26 : Clause := .duty "由市、县（区）人民政府组织实施示范性整治改造的" "保护责任人" "予以配合"
theorem rule_cea88217bc4f_26 (f : Key → Fact) :
    evaluate check_cea88217bc4f_26 f = .opposed ↔ Opposed check_cea88217bc4f_26 f :=
  opposed_iff _ _
example : probes check_cea88217bc4f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第二十七条（节选）　在历史文化街区内开展经营活动的，应当符合历史文化街区保护规划确定的业态布局要求。
条件义务
-/
def check_cea88217bc4f_27 : Clause := .duty "在历史文化街区内开展经营活动的" "" "符合历史文化街区保护规划确定的业态布局要求"
theorem rule_cea88217bc4f_27 (f : Key → Fact) :
    evaluate check_cea88217bc4f_27 f = .opposed ↔ Opposed check_cea88217bc4f_27 f :=
  opposed_iff _ _
example : probes check_cea88217bc4f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第十四条（节选）　无资料或者资料不符现状的，建设单位应当及时告知城市管理主管部门。
条件义务
-/
def check_aff1c7d77bbf_14 : Clause := .duty "无资料或者资料不符现状的" "建设单位" "及时告知城市管理主管部门"
theorem rule_aff1c7d77bbf_14 (f : Key → Fact) :
    evaluate check_aff1c7d77bbf_14 f = .opposed ↔ Opposed check_aff1c7d77bbf_14 f :=
  opposed_iff _ _
example : probes check_aff1c7d77bbf_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第二十四条（节选）　地下管线工程需要占用、挖掘城市道路的，地下管线工程建设单位应当依法向城市管理主管部门、公安交通管理部门申请办理审批手续。
条件义务
-/
def check_aff1c7d77bbf_24 : Clause := .duty "地下管线工程需要占用、挖掘城市道路的" "地下管线工程建设单位" "依法向城市管理主管部门、公安交通管理部门申请办理审批手续"
theorem rule_aff1c7d77bbf_24 (f : Key → Fact) :
    evaluate check_aff1c7d77bbf_24 f = .opposed ↔ Opposed check_aff1c7d77bbf_24 f :=
  opposed_iff _ _
example : probes check_aff1c7d77bbf_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第十五条（节选）　市规划行政主管部门未采纳审查意见的，应当书面说明理由。
条件义务
-/
def check_0905b5692c5c_15 : Clause := .duty "市规划行政主管部门未采纳审查意见的" "" "书面说明理由"
theorem rule_0905b5692c5c_15 (f : Key → Fact) :
    evaluate check_0905b5692c5c_15 f = .opposed ↔ Opposed check_0905b5692c5c_15 f :=
  opposed_iff _ _
example : probes check_0905b5692c5c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第二十七条（节选）　因建设项目施工造成城市绿化以及绿化设施损坏的，施工单位应当依法承担赔偿责任。
条件义务
-/
def check_0905b5692c5c_27 : Clause := .duty "因建设项目施工造成城市绿化以及绿化设施损坏的" "施工单位" "依法承担赔偿责任"
theorem rule_0905b5692c5c_27 (f : Key → Fact) :
    evaluate check_0905b5692c5c_27 f = .opposed ↔ Opposed check_0905b5692c5c_27 f :=
  opposed_iff _ _
example : probes check_0905b5692c5c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第七条（节选）　确需调整的，应当按照原审批程序报批。
条件义务
-/
def check_dbce7bd39cdd_7 : Clause := .duty "确需调整的" "" "按照原审批程序报批"
theorem rule_dbce7bd39cdd_7 (f : Key → Fact) :
    evaluate check_dbce7bd39cdd_7 f = .opposed ↔ Opposed check_dbce7bd39cdd_7 f :=
  opposed_iff _ _
example : probes check_dbce7bd39cdd_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第十五条（节选）　设定行政处罚、行政许可和行政强制措施的，应当阐明设立的必要性、论证听证情况以及对经济和社会可能产生的影响。
条件义务
-/
def check_89df44f09412_15 : Clause := .duty "设定行政处罚、行政许可和行政强制措施的" "" "阐明设立的必要性、论证听证情况以及对经济和社会可能产生的影响"
theorem rule_89df44f09412_15 (f : Key → Fact) :
    evaluate check_89df44f09412_15 f = .opposed ↔ Opposed check_89df44f09412_15 f :=
  opposed_iff _ _
example : probes check_89df44f09412_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第三十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_89df44f09412_34 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_89df44f09412_34 (f : Key → Fact) :
    evaluate check_89df44f09412_34 f = .opposed ↔ Opposed check_89df44f09412_34 f :=
  opposed_iff _ _
example : probes check_89df44f09412_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第四十二条（节选）　有关的专门委员会之间对法规草案的重要问题不能取得一致意见的，应当向主任会议报告。
条件义务
-/
def check_89df44f09412_42 : Clause := .duty "有关的专门委员会之间对法规草案的重要问题不能取得一致意见的" "" "向主任会议报告"
theorem rule_89df44f09412_42 (f : Key → Fact) :
    evaluate check_89df44f09412_42 f = .opposed ↔ Opposed check_89df44f09412_42 f :=
  opposed_iff _ _
example : probes check_89df44f09412_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第五十四条（节选）　决定对市人民代表大会通过的法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_89df44f09412_54 : Clause := .duty "决定对市人民代表大会通过的法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_89df44f09412_54 (f : Key → Fact) :
    evaluate check_89df44f09412_54 f = .opposed ↔ Opposed check_89df44f09412_54 f :=
  opposed_iff _ _
example : probes check_89df44f09412_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第六十三条（节选）　地方性法规所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的，应当及时予以修改或者废止。
条件义务
-/
def check_89df44f09412_63 : Clause := .duty "地方性法规所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的" "" "及时予以修改或者废止"
theorem rule_89df44f09412_63 (f : Key → Fact) :
    evaluate check_89df44f09412_63 f = .opposed ↔ Opposed check_89df44f09412_63 f :=
  opposed_iff _ _
example : probes check_89df44f09412_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第九条（节选）　需要利用与违法建设查处工作有关的规划、土地、房屋等档案的，相关档案机构应当提供。
条件义务
-/
def check_feb7e2f8412a_9 : Clause := .duty "需要利用与违法建设查处工作有关的规划、土地、房屋等档案的" "相关档案机构" "提供"
theorem rule_feb7e2f8412a_9 (f : Key → Fact) :
    evaluate check_feb7e2f8412a_9 f = .opposed ↔ Opposed check_feb7e2f8412a_9 f :=
  opposed_iff _ _
example : probes check_feb7e2f8412a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第十七条（节选）　对违法建设实施强制拆除的，防控查处机关应当通知违法建设当事人限期自行清理违法建设内的物品。
条件义务
-/
def check_feb7e2f8412a_17 : Clause := .duty "对违法建设实施强制拆除的" "防控查处机关" "通知违法建设当事人限期自行清理违法建设内的物品"
theorem rule_feb7e2f8412a_17 (f : Key → Fact) :
    evaluate check_feb7e2f8412a_17 f = .opposed ↔ Opposed check_feb7e2f8412a_17 f :=
  opposed_iff _ _
example : probes check_feb7e2f8412a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文节选
第十九条（节选）　无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当有监护人或者其他成年人陪同。
条件义务
-/
def check_e6f6df3e5137_19 : Clause := .duty "无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的" "" "有监护人或者其他成年人陪同"
theorem rule_e6f6df3e5137_19 (f : Key → Fact) :
    evaluate check_e6f6df3e5137_19 f = .opposed ↔ Opposed check_e6f6df3e5137_19 f :=
  opposed_iff _ _
example : probes check_e6f6df3e5137_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第十三条（节选）　古镇管理机构应当配合有关部门对古镇内的文物古迹、历史建筑物、历史构筑物、古树名木等进行全面普查，并协助做好确定公布工作。
并列义务
-/
def check_ce885d2d1320_13 : Clause := .both "古镇管理机构" "配合有关部门对古镇内的文物古迹、历史建筑物、历史构筑物、古树名木等进行全面普查" "协助做好确定公布工作"
theorem rule_ce885d2d1320_13 (f : Key → Fact) :
    evaluate check_ce885d2d1320_13 f = .opposed ↔ Opposed check_ce885d2d1320_13 f :=
  opposed_iff _ _
example : probes check_ce885d2d1320_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
