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

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第三十条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_661ebb005e7d_30 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_661ebb005e7d_30 (f : Key → Fact) :
    evaluate check_661ebb005e7d_30 f = .opposed ↔ Opposed check_661ebb005e7d_30 f :=
  opposed_iff _ _
example : probes check_661ebb005e7d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第五十一条（节选）　法规部分条文被修改的，应当公布新的法规文本。
条件义务
-/
def check_661ebb005e7d_51 : Clause := .duty "法规部分条文被修改的" "" "公布新的法规文本"
theorem rule_661ebb005e7d_51 (f : Key → Fact) :
    evaluate check_661ebb005e7d_51 f = .opposed ↔ Opposed check_661ebb005e7d_51 f :=
  opposed_iff _ _
example : probes check_661ebb005e7d_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第五十二条（节选）　法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_661ebb005e7d_52 : Clause := .duty "法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_661ebb005e7d_52 (f : Key → Fact) :
    evaluate check_661ebb005e7d_52 f = .opposed ↔ Opposed check_661ebb005e7d_52 f :=
  opposed_iff _ _
example : probes check_661ebb005e7d_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第五十四条（节选）　制定和修改后的法规实施满一定期限的，法规实施机关应当向常务委员会报告法规实施情况。
条件义务
-/
def check_661ebb005e7d_54 : Clause := .duty "制定和修改后的法规实施满一定期限的" "法规实施机关" "向常务委员会报告法规实施情况"
theorem rule_661ebb005e7d_54 (f : Key → Fact) :
    evaluate check_661ebb005e7d_54 f = .opposed ↔ Opposed check_661ebb005e7d_54 f :=
  opposed_iff _ _
example : probes check_661ebb005e7d_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第七条（节选）　委托物业服务人承担物业服务合同以外公共服务事项的，应当支付合理费用。
条件义务
-/
def check_e2d60c21cc54_7 : Clause := .duty "委托物业服务人承担物业服务合同以外公共服务事项的" "" "支付合理费用"
theorem rule_e2d60c21cc54_7 (f : Key → Fact) :
    evaluate check_e2d60c21cc54_7 f = .opposed ↔ Opposed check_e2d60c21cc54_7 f :=
  opposed_iff _ _
example : probes check_e2d60c21cc54_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第三十四条（节选）　业主对公示内容有异议的，物业服务人应当予以答复。
条件义务
-/
def check_e2d60c21cc54_34 : Clause := .duty "业主对公示内容有异议的" "物业服务人" "予以答复"
theorem rule_e2d60c21cc54_34 (f : Key → Fact) :
    evaluate check_e2d60c21cc54_34 f = .opposed ↔ Opposed check_e2d60c21cc54_34 f :=
  opposed_iff _ _
example : probes check_e2d60c21cc54_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第四十一条（节选）　业主自行管理住宅小区物业的，应当在街道办事处、乡镇人民政府以及住房和城乡建设主管部门指导下制定自行管理方案。
条件义务
-/
def check_e2d60c21cc54_41 : Clause := .duty "业主自行管理住宅小区物业的" "" "在街道办事处、乡镇人民政府以及住房和城乡建设主管部门指导下制定自行管理方案"
theorem rule_e2d60c21cc54_41 (f : Key → Fact) :
    evaluate check_e2d60c21cc54_41 f = .opposed ↔ Opposed check_e2d60c21cc54_41 f :=
  opposed_iff _ _
example : probes check_e2d60c21cc54_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第二十三条（节选）　犬只伤人难以明确责任主体的，公安机关应当依法及时调查处理。
条件义务
-/
def check_6274aa828133_23 : Clause := .duty "犬只伤人难以明确责任主体的" "公安机关" "依法及时调查处理"
theorem rule_6274aa828133_23 (f : Key → Fact) :
    evaluate check_6274aa828133_23 f = .opposed ↔ Opposed check_6274aa828133_23 f :=
  opposed_iff _ _
example : probes check_6274aa828133_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第二十七条（节选）　能够查明养犬人信息的，应当通知养犬人在七日内领回。
条件义务
-/
def check_6274aa828133_27 : Clause := .duty "能够查明养犬人信息的" "" "通知养犬人在七日内领回"
theorem rule_6274aa828133_27 (f : Key → Fact) :
    evaluate check_6274aa828133_27 f = .opposed ↔ Opposed check_6274aa828133_27 f :=
  opposed_iff _ _
example : probes check_6274aa828133_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第八条（节选）　对本市城区建筑物外立面实施成片区统一改造的，组织实施单位应当向市人民政府规划主管部门提供符合本市相关城市规划和城市容貌标准的设计方案。
条件义务
-/
def check_7972b8d2b3c5_8 : Clause := .duty "对本市城区建筑物外立面实施成片区统一改造的" "组织实施单位" "向市人民政府规划主管部门提供符合本市相关城市规划和城市容貌标准的设计方案"
theorem rule_7972b8d2b3c5_8 (f : Key → Fact) :
    evaluate check_7972b8d2b3c5_8 f = .opposed ↔ Opposed check_7972b8d2b3c5_8 f :=
  opposed_iff _ _
example : probes check_7972b8d2b3c5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第九条（节选）　利用建筑物外立面设置用于表示单位名称、字号、商号的标牌、招牌、匾额等标识的，应当符合本市城市容貌标准。
条件义务
-/
def check_7972b8d2b3c5_9 : Clause := .duty "利用建筑物外立面设置用于表示单位名称、字号、商号的标牌、招牌、匾额等标识的" "" "符合本市城市容貌标准"
theorem rule_7972b8d2b3c5_9 (f : Key → Fact) :
    evaluate check_7972b8d2b3c5_9 f = .opposed ↔ Opposed check_7972b8d2b3c5_9 f :=
  opposed_iff _ _
example : probes check_7972b8d2b3c5_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第十三条（节选）　加工矿石、砂石等容易产生扬尘污染的物料的，应当密闭进行。
条件义务
-/
def check_31de57e66cc9_13 : Clause := .duty "加工矿石、砂石等容易产生扬尘污染的物料的" "" "密闭进行"
theorem rule_31de57e66cc9_13 (f : Key → Fact) :
    evaluate check_31de57e66cc9_13 f = .opposed ↔ Opposed check_31de57e66cc9_13 f :=
  opposed_iff _ _
example : probes check_31de57e66cc9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第十条（节选）　对不符合国土空间用途管制要求的，县级以上人民政府自然资源和城乡建设主管部门不得办理规划许可。
条件禁止
-/
def check_5322ac292f95_10 : Clause := .ban "对不符合国土空间用途管制要求的" "县级以上人民政府自然资源和城乡建设主管部门" "办理规划许可"
theorem rule_5322ac292f95_10 (f : Key → Fact) :
    evaluate check_5322ac292f95_10 f = .opposed ↔ Opposed check_5322ac292f95_10 f :=
  opposed_iff _ _
example : probes check_5322ac292f95_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第二十一条（节选）　因运行维护不当造成海绵城市设施损坏或者无法发挥正常功能的，运行维护责任人应当按照海绵城市建设标准予以恢复。
条件义务
-/
def check_1c53010df2f2_21 : Clause := .duty "因运行维护不当造成海绵城市设施损坏或者无法发挥正常功能的" "运行维护责任人" "按照海绵城市建设标准予以恢复"
theorem rule_1c53010df2f2_21 (f : Key → Fact) :
    evaluate check_1c53010df2f2_21 f = .opposed ↔ Opposed check_1c53010df2f2_21 f :=
  opposed_iff _ _
example : probes check_1c53010df2f2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第十四条（节选）　电动自行车灭失、不再使用或者因质量问题退车的，应当向公安机关交通管理部门申请办理注销登记。
条件义务
-/
def check_86e94c4effaf_14 : Clause := .duty "电动自行车灭失、不再使用或者因质量问题退车的" "" "向公安机关交通管理部门申请办理注销登记"
theorem rule_86e94c4effaf_14 (f : Key → Fact) :
    evaluate check_86e94c4effaf_14 f = .opposed ↔ Opposed check_86e94c4effaf_14 f :=
  opposed_iff _ _
example : probes check_86e94c4effaf_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
