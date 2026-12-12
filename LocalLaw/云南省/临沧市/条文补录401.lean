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

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第三十六条（节选）　法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_fa6f03e0910b_36 : Clause := .duty "法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_fa6f03e0910b_36 (f : Key → Fact) :
    evaluate check_fa6f03e0910b_36 f = .opposed ↔ Opposed check_fa6f03e0910b_36 f :=
  opposed_iff _ _
example : probes check_fa6f03e0910b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第四十九条（节选）　地方性法规明确要求有关机关对专门事项作出配套具体规定的，有关机关应当自地方性法规施行之日起1年内作出规定。
条件义务
-/
def check_fa6f03e0910b_49 : Clause := .duty "地方性法规明确要求有关机关对专门事项作出配套具体规定的" "有关机关" "自地方性法规施行之日起1年内作出规定"
theorem rule_fa6f03e0910b_49 (f : Key → Fact) :
    evaluate check_fa6f03e0910b_49 f = .opposed ↔ Opposed check_fa6f03e0910b_49 f :=
  opposed_iff _ _
example : probes check_fa6f03e0910b_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第十六条（节选）　国家、省、市审批、核准的重大公共基础设施建设工程确需在以上范围内采石、挖砂、取土的，应当依法办理审批手续。
条件义务
-/
def check_48c4a5102875_16 : Clause := .duty "国家、省、市审批、核准的重大公共基础设施建设工程确需在以上范围内采石、挖砂、取土的" "" "依法办理审批手续"
theorem rule_48c4a5102875_16 (f : Key → Fact) :
    evaluate check_48c4a5102875_16 f = .opposed ↔ Opposed check_48c4a5102875_16 f :=
  opposed_iff _ _
example : probes check_48c4a5102875_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第二十条（节选）　因公益事业项目建设确需占用或者征收、征用的，应当依法办理审批手续。
条件义务
-/
def check_48c4a5102875_20 : Clause := .duty "因公益事业项目建设确需占用或者征收、征用的" "" "依法办理审批手续"
theorem rule_48c4a5102875_20 (f : Key → Fact) :
    evaluate check_48c4a5102875_20 f = .opposed ↔ Opposed check_48c4a5102875_20 f :=
  opposed_iff _ _
example : probes check_48c4a5102875_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第三十条（节选）　单位和个人确需临时占用河道管理范围的，有关审批机构应当征得水行政部门同意后再依法办理审批手续。
条件义务
-/
def check_48c4a5102875_30 : Clause := .duty "单位和个人确需临时占用河道管理范围的" "有关审批机构" "征得水行政部门同意后再依法办理审批手续"
theorem rule_48c4a5102875_30 (f : Key → Fact) :
    evaluate check_48c4a5102875_30 f = .opposed ↔ Opposed check_48c4a5102875_30 f :=
  opposed_iff _ _
example : probes check_48c4a5102875_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第十三条（节选）　市、县（区）人民政府应当按照国家规定规划建设城市垃圾和污水转运（收集）处理设施，并保持正常运行。
并列义务
-/
def check_8ddda9670c42_13 : Clause := .both "市、县（区）人民政府" "按照国家规定规划建设城市垃圾和污水转运（收集）处理设施" "保持正常运行"
theorem rule_8ddda9670c42_13 (f : Key → Fact) :
    evaluate check_8ddda9670c42_13 f = .opposed ↔ Opposed check_8ddda9670c42_13 f :=
  opposed_iff _ _
example : probes check_8ddda9670c42_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第八条（节选）　确因城市建设或者城市规划需要调整的，应当由自然资源规划行政主管部门会同城市绿化行政主管部门组织论证并按照规定报批。
条件义务
-/
def check_977cd93c1be2_8 : Clause := .duty "确因城市建设或者城市规划需要调整的" "" "由自然资源规划行政主管部门会同城市绿化行政主管部门组织论证并按照规定报批"
theorem rule_977cd93c1be2_8 (f : Key → Fact) :
    evaluate check_977cd93c1be2_8 f = .opposed ↔ Opposed check_977cd93c1be2_8 f :=
  opposed_iff _ _
example : probes check_977cd93c1be2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第十七条（节选）　新建公共建筑及高架桥、人行天桥、大型市政设施和挡墙、棚架、边坡、围栏等具备立体绿化条件的，应当按照相关标准和技术规范实施立体绿化。
条件义务
-/
def check_977cd93c1be2_17 : Clause := .duty "新建公共建筑及高架桥、人行天桥、大型市政设施和挡墙、棚架、边坡、围栏等具备立体绿化条件的" "" "按照相关标准和技术规范实施立体绿化"
theorem rule_977cd93c1be2_17 (f : Key → Fact) :
    evaluate check_977cd93c1be2_17 f = .opposed ↔ Opposed check_977cd93c1be2_17 f :=
  opposed_iff _ _
example : probes check_977cd93c1be2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第三十四条（节选）　因交通或者生产事故损坏城市树木、花草和城市绿化设施的，事故责任人应当依法承担赔偿责任。
条件义务
-/
def check_977cd93c1be2_34 : Clause := .duty "因交通或者生产事故损坏城市树木、花草和城市绿化设施的" "事故责任人" "依法承担赔偿责任"
theorem rule_977cd93c1be2_34 (f : Key → Fact) :
    evaluate check_977cd93c1be2_34 f = .opposed ↔ Opposed check_977cd93c1be2_34 f :=
  opposed_iff _ _
example : probes check_977cd93c1be2_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第九条（节选）　市、县（区）人民政府水行政主管部门应当依法向社会公开河道采砂规划确定的禁采区、禁采期等事项，并设立标识。
并列义务
-/
def check_6d735a5fd9fc_9 : Clause := .both "市、县（区）人民政府水行政主管部门" "依法向社会公开河道采砂规划确定的禁采区、禁采期等事项" "设立标识"
theorem rule_6d735a5fd9fc_9 (f : Key → Fact) :
    evaluate check_6d735a5fd9fc_9 f = .opposed ↔ Opposed check_6d735a5fd9fc_9 f :=
  opposed_iff _ _
example : probes check_6d735a5fd9fc_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第二十四条（节选）　市、县（区）人民政府应当组织有关部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况，并至少每季度向社会公开一次饮用水安全状况信息。
并列义务
-/
def check_4911e91e39dc_24 : Clause := .both "市、县（区）人民政府" "组织有关部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况" "至少每季度向社会公开一次饮用水安全状况信息"
theorem rule_4911e91e39dc_24 (f : Key → Fact) :
    evaluate check_4911e91e39dc_24 f = .opposed ↔ Opposed check_4911e91e39dc_24 f :=
  opposed_iff _ _
example : probes check_4911e91e39dc_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
