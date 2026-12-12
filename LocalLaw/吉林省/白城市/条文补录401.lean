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

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第十二条（节选）　非旅游专线道路靠近景区（点）的，应当按照有关规定就近设置上下客站点或临时停车点。
条件义务
-/
def check_35e5170346a1_12 : Clause := .duty "非旅游专线道路靠近景区（点）的" "" "按照有关规定就近设置上下客站点或临时停车点"
theorem rule_35e5170346a1_12 (f : Key → Fact) :
    evaluate check_35e5170346a1_12 f = .opposed ↔ Opposed check_35e5170346a1_12 f :=
  opposed_iff _ _
example : probes check_35e5170346a1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第十三条（节选）　发现农村公路坍塌或者有坑槽、隆起、损坏等影响安全通行情形的，应当及时设置警示标志并组织修复。
条件义务
-/
def check_909a72c6ec99_13 : Clause := .duty "发现农村公路坍塌或者有坑槽、隆起、损坏等影响安全通行情形的" "" "及时设置警示标志并组织修复"
theorem rule_909a72c6ec99_13 (f : Key → Fact) :
    evaluate check_909a72c6ec99_13 f = .opposed ↔ Opposed check_909a72c6ec99_13 f :=
  opposed_iff _ _
example : probes check_909a72c6ec99_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第八条（节选）　区人民政府应当将城址保护经费纳入本级财政预算，并随着财政收入增加而增加。
并列义务
-/
def check_ad708deb756c_8 : Clause := .both "区人民政府" "将城址保护经费纳入本级财政预算" "随着财政收入增加而增加"
theorem rule_ad708deb756c_8 (f : Key → Fact) :
    evaluate check_ad708deb756c_8 f = .opposed ↔ Opposed check_ad708deb756c_8 f :=
  opposed_iff _ _
example : probes check_ad708deb756c_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第十三条（节选）　确需变更的，应当依法按照原审批程序报批。
条件义务
-/
def check_ad708deb756c_13 : Clause := .duty "确需变更的" "" "依法按照原审批程序报批"
theorem rule_ad708deb756c_13 (f : Key → Fact) :
    evaluate check_ad708deb756c_13 f = .opposed ↔ Opposed check_ad708deb756c_13 f :=
  opposed_iff _ _
example : probes check_ad708deb756c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第十九条（节选）　市、区人民政府文物主管部门应当对城址保护情况进行定期和不定期的巡查，并建立检查记录档案。
并列义务
-/
def check_ad708deb756c_19 : Clause := .both "市、区人民政府文物主管部门" "对城址保护情况进行定期和不定期的巡查" "建立检查记录档案"
theorem rule_ad708deb756c_19 (f : Key → Fact) :
    evaluate check_ad708deb756c_19 f = .opposed ↔ Opposed check_ad708deb756c_19 f :=
  opposed_iff _ _
example : probes check_ad708deb756c_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第八条（节选）　受理举报的部门应当依法处理，并将处理结果告知举报人。
并列义务
-/
def check_44e3bef40776_8 : Clause := .both "受理举报的部门" "依法处理" "将处理结果告知举报人"
theorem rule_44e3bef40776_8 (f : Key → Fact) :
    evaluate check_44e3bef40776_8 f = .opposed ↔ Opposed check_44e3bef40776_8 f :=
  opposed_iff _ _
example : probes check_44e3bef40776_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第九条（节选）　城市公园内新建、改建、扩建各类服务设施和公共设施的，应当按照相关法律、法规规定的程序及要求组织实施。
条件义务
-/
def check_44e3bef40776_9 : Clause := .duty "城市公园内新建、改建、扩建各类服务设施和公共设施的" "" "按照相关法律、法规规定的程序及要求组织实施"
theorem rule_44e3bef40776_9 (f : Key → Fact) :
    evaluate check_44e3bef40776_9 f = .opposed ↔ Opposed check_44e3bef40776_9 f :=
  opposed_iff _ _
example : probes check_44e3bef40776_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第十四条（节选）　因城市建设或者其他特殊原因确需临时占用城市公园用地施工的，应当保护公园景观和各类设施。
条件义务
-/
def check_44e3bef40776_14 : Clause := .duty "因城市建设或者其他特殊原因确需临时占用城市公园用地施工的" "" "保护公园景观和各类设施"
theorem rule_44e3bef40776_14 (f : Key → Fact) :
    evaluate check_44e3bef40776_14 f = .opposed ↔ Opposed check_44e3bef40776_14 f :=
  opposed_iff _ _
example : probes check_44e3bef40776_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第十五条（节选）　对公园环境、设施造成损害的，应当依法予以赔偿。
条件义务
-/
def check_44e3bef40776_15 : Clause := .duty "对公园环境、设施造成损害的" "" "依法予以赔偿"
theorem rule_44e3bef40776_15 (f : Key → Fact) :
    evaluate check_44e3bef40776_15 f = .opposed ↔ Opposed check_44e3bef40776_15 f :=
  opposed_iff _ _
example : probes check_44e3bef40776_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第十条（节选）　确需调整的，应当按照法定审批程序报批。
条件义务
-/
def check_4759872cec30_10 : Clause := .duty "确需调整的" "" "按照法定审批程序报批"
theorem rule_4759872cec30_10 (f : Key → Fact) :
    evaluate check_4759872cec30_10 f = .opposed ↔ Opposed check_4759872cec30_10 f :=
  opposed_iff _ _
example : probes check_4759872cec30_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第二十条（节选）　为保证管线安全使用需要修剪树木的，应当兼顾管线安全使用、树木生长和绿化景观。
条件义务
-/
def check_4759872cec30_20 : Clause := .duty "为保证管线安全使用需要修剪树木的" "" "兼顾管线安全使用、树木生长和绿化景观"
theorem rule_4759872cec30_20 (f : Key → Fact) :
    evaluate check_4759872cec30_20 f = .opposed ↔ Opposed check_4759872cec30_20 f :=
  opposed_iff _ _
example : probes check_4759872cec30_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第二十四条（节选）　经批准砍伐树木的，申请人应当按照国家和省有关规定补植树木或者采取其他补救措施。
条件义务
-/
def check_4759872cec30_24 : Clause := .duty "经批准砍伐树木的" "申请人" "按照国家和省有关规定补植树木或者采取其他补救措施"
theorem rule_4759872cec30_24 (f : Key → Fact) :
    evaluate check_4759872cec30_24 f = .opposed ↔ Opposed check_4759872cec30_24 f :=
  opposed_iff _ _
example : probes check_4759872cec30_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第十条（节选）　在旅游区内进行建设活动的，应当依据有关法律、法规办理审批手续。
条件义务
-/
def check_84e558ed9ea2_10 : Clause := .duty "在旅游区内进行建设活动的" "" "依据有关法律、法规办理审批手续"
theorem rule_84e558ed9ea2_10 (f : Key → Fact) :
    evaluate check_84e558ed9ea2_10 f = .opposed ↔ Opposed check_84e558ed9ea2_10 f :=
  opposed_iff _ _
example : probes check_84e558ed9ea2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第十三条（节选）　对旅游区环境、设施造成损坏的，应当依法予以赔偿。
条件义务
-/
def check_84e558ed9ea2_13 : Clause := .duty "对旅游区环境、设施造成损坏的" "" "依法予以赔偿"
theorem rule_84e558ed9ea2_13 (f : Key → Fact) :
    evaluate check_84e558ed9ea2_13 f = .opposed ↔ Opposed check_84e558ed9ea2_13 f :=
  opposed_iff _ _
example : probes check_84e558ed9ea2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第十二条（节选）　造成损失的，应当依法承担赔偿责任。
条件义务
-/
def check_6e6f0c4a01d3_12 : Clause := .duty "造成损失的" "" "依法承担赔偿责任"
theorem rule_6e6f0c4a01d3_12 (f : Key → Fact) :
    evaluate check_6e6f0c4a01d3_12 f = .opposed ↔ Opposed check_6e6f0c4a01d3_12 f :=
  opposed_iff _ _
example : probes check_6e6f0c4a01d3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第十五条（节选）　经批准占用、挖掘城市道路的，不得擅自改变使用性质、扩大使用范围和出租、转让使用权。
条件禁止
-/
def check_6e6f0c4a01d3_15 : Clause := .ban "经批准占用、挖掘城市道路的" "" "擅自改变使用性质、扩大使用范围和出租、转让使用权"
theorem rule_6e6f0c4a01d3_15 (f : Key → Fact) :
    evaluate check_6e6f0c4a01d3_15 f = .opposed ↔ Opposed check_6e6f0c4a01d3_15 f :=
  opposed_iff _ _
example : probes check_6e6f0c4a01d3_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第二十三条（节选）　造成损失的，应当依法承担赔偿责任。
条件义务
-/
def check_6e6f0c4a01d3_23 : Clause := .duty "造成损失的" "" "依法承担赔偿责任"
theorem rule_6e6f0c4a01d3_23 (f : Key → Fact) :
    evaluate check_6e6f0c4a01d3_23 f = .opposed ↔ Opposed check_6e6f0c4a01d3_23 f :=
  opposed_iff _ _
example : probes check_6e6f0c4a01d3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第二十七条（节选）　造成城市照明设施损坏的，应当依法承担赔偿责任。
条件义务
-/
def check_6e6f0c4a01d3_27 : Clause := .duty "造成城市照明设施损坏的" "" "依法承担赔偿责任"
theorem rule_6e6f0c4a01d3_27 (f : Key → Fact) :
    evaluate check_6e6f0c4a01d3_27 f = .opposed ↔ Opposed check_6e6f0c4a01d3_27 f :=
  opposed_iff _ _
example : probes check_6e6f0c4a01d3_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第三十四条（节选）　国家机关、企事业单位、社会团体应当将文明行为规范纳入本单位职业规范要求，并纳入本单位入职培训、岗位培训内容。
并列义务
-/
def check_54c40e0d3ebe_34 : Clause := .both "国家机关、企事业单位、社会团体" "将文明行为规范纳入本单位职业规范要求" "纳入本单位入职培训、岗位培训内容"
theorem rule_54c40e0d3ebe_34 (f : Key → Fact) :
    evaluate check_54c40e0d3ebe_34 f = .opposed ↔ Opposed check_54c40e0d3ebe_34 f :=
  opposed_iff _ _
example : probes check_54c40e0d3ebe_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第十九条（节选）　确需使用药物的，应当在国家允许的药品和用量范围内使用。
条件义务
-/
def check_d2b66277f2e8_19 : Clause := .duty "确需使用药物的" "" "在国家允许的药品和用量范围内使用"
theorem rule_d2b66277f2e8_19 (f : Key → Fact) :
    evaluate check_d2b66277f2e8_19 f = .opposed ↔ Opposed check_d2b66277f2e8_19 f :=
  opposed_iff _ _
example : probes check_d2b66277f2e8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第八条（节选）　建筑物外立面有锈蚀、变色、污浊的，应当及时修复、清洗、粉刷。
条件义务
-/
def check_6a85c3729ed7_8 : Clause := .duty "建筑物外立面有锈蚀、变色、污浊的" "" "及时修复、清洗、粉刷"
theorem rule_6a85c3729ed7_8 (f : Key → Fact) :
    evaluate check_6a85c3729ed7_8 f = .opposed ↔ Opposed check_6a85c3729ed7_8 f :=
  opposed_iff _ _
example : probes check_6a85c3729ed7_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第九条（节选）　责任人应当与城市管理主管部门签订门前责任区管理责任书，并在醒目位置进行标示。
并列义务
-/
def check_6a85c3729ed7_9 : Clause := .both "责任人" "与城市管理主管部门签订门前责任区管理责任书" "在醒目位置进行标示"
theorem rule_6a85c3729ed7_9 (f : Key → Fact) :
    evaluate check_6a85c3729ed7_9 f = .opposed ↔ Opposed check_6a85c3729ed7_9 f :=
  opposed_iff _ _
example : probes check_6a85c3729ed7_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第十二条（节选）　有关部门对管理责任落实不力的，应当及时督促改正。
条件义务
-/
def check_6a85c3729ed7_12 : Clause := .duty "有关部门对管理责任落实不力的" "" "及时督促改正"
theorem rule_6a85c3729ed7_12 (f : Key → Fact) :
    evaluate check_6a85c3729ed7_12 f = .opposed ↔ Opposed check_6a85c3729ed7_12 f :=
  opposed_iff _ _
example : probes check_6a85c3729ed7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
