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

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第二十二条（节选）　各方面对重要问题有意见分歧的，应当就征求意见和协调处理情况予以说明。
条件义务
-/
def check_ceb1fe453721_22 : Clause := .duty "各方面对重要问题有意见分歧的" "" "就征求意见和协调处理情况予以说明"
theorem rule_ceb1fe453721_22 (f : Key → Fact) :
    evaluate check_ceb1fe453721_22 f = .opposed ↔ Opposed check_ceb1fe453721_22 f :=
  opposed_iff _ _
example : probes check_ceb1fe453721_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第三十六条（节选）　不列入常务委员会会议议程的，应当由主任会议向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ceb1fe453721_36 : Clause := .duty "不列入常务委员会会议议程的" "" "由主任会议向常务委员会会议报告或者向提案人说明"
theorem rule_ceb1fe453721_36 (f : Key → Fact) :
    evaluate check_ceb1fe453721_36 f = .opposed ↔ Opposed check_ceb1fe453721_36 f :=
  opposed_iff _ _
example : probes check_ceb1fe453721_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第四十五条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_ceb1fe453721_45 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_ceb1fe453721_45 (f : Key → Fact) :
    evaluate check_ceb1fe453721_45 f = .opposed ↔ Opposed check_ceb1fe453721_45 f :=
  opposed_iff _ _
example : probes check_ceb1fe453721_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第五十六条（节选）　在专门委员会会议上答复的，有关专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_62d3c5eccecc_56 : Clause := .duty "在专门委员会会议上答复的" "有关专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_62d3c5eccecc_56 (f : Key → Fact) :
    evaluate check_62d3c5eccecc_56 f = .opposed ↔ Opposed check_62d3c5eccecc_56 f :=
  opposed_iff _ _
example : probes check_62d3c5eccecc_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第五十九条（节选）　提供材料者要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_62d3c5eccecc_59 : Clause := .duty "提供材料者要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_62d3c5eccecc_59 (f : Key → Fact) :
    evaluate check_62d3c5eccecc_59 f = .opposed ↔ Opposed check_62d3c5eccecc_59 f :=
  opposed_iff _ _
example : probes check_62d3c5eccecc_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第十三条（节选）　因公共利益需要改变养老服务设施建设用地用途、养老服务设施用途或者拆除养老服务设施的，应当按照不低于原有规模和标准就近补建或者置换。
条件义务
-/
def check_76b65bc62918_13 : Clause := .duty "因公共利益需要改变养老服务设施建设用地用途、养老服务设施用途或者拆除养老服务设施的" "" "按照不低于原有规模和标准就近补建或者置换"
theorem rule_76b65bc62918_13 (f : Key → Fact) :
    evaluate check_76b65bc62918_13 f = .opposed ↔ Opposed check_76b65bc62918_13 f :=
  opposed_iff _ _
example : probes check_76b65bc62918_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第三十六条（节选）　老年人需要安置的，养老机构应当根据服务合同约定与老年人或者其代理人协商确定安置事宜。
条件义务
-/
def check_76b65bc62918_36 : Clause := .duty "老年人需要安置的" "养老机构" "根据服务合同约定与老年人或者其代理人协商确定安置事宜"
theorem rule_76b65bc62918_36 (f : Key → Fact) :
    evaluate check_76b65bc62918_36 f = .opposed ↔ Opposed check_76b65bc62918_36 f :=
  opposed_iff _ _
example : probes check_76b65bc62918_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第二十三条（节选）　受送部门应当在接到移送后十五日内作出处理决定，并将处理结果反馈举报人。
并列义务
-/
def check_78f27b9850b9_23 : Clause := .both "受送部门" "在接到移送后十五日内作出处理决定" "将处理结果反馈举报人"
theorem rule_78f27b9850b9_23 (f : Key → Fact) :
    evaluate check_78f27b9850b9_23 f = .opposed ↔ Opposed check_78f27b9850b9_23 f :=
  opposed_iff _ _
example : probes check_78f27b9850b9_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第二十六条（节选）　符合审定的修建性详细规划或者建设工程设计方案总平面图的，市、县（市）城乡规划主管部门应当对变更内容进行公示。
条件义务
-/
def check_afed4ad3c930_26 : Clause := .duty "符合审定的修建性详细规划或者建设工程设计方案总平面图的" "市、县（市）城乡规划主管部门" "对变更内容进行公示"
theorem rule_afed4ad3c930_26 (f : Key → Fact) :
    evaluate check_afed4ad3c930_26 f = .opposed ↔ Opposed check_afed4ad3c930_26 f :=
  opposed_iff _ _
example : probes check_afed4ad3c930_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第三十二条（节选）　涉及建筑立面更新的，建设单位或者个人应当将建筑立面更新设计方案报市、县（市）城乡规划主管部门审定。
条件义务
-/
def check_afed4ad3c930_32 : Clause := .duty "涉及建筑立面更新的" "建设单位或者个人" "将建筑立面更新设计方案报市、县（市）城乡规划主管部门审定"
theorem rule_afed4ad3c930_32 (f : Key → Fact) :
    evaluate check_afed4ad3c930_32 f = .opposed ↔ Opposed check_afed4ad3c930_32 f :=
  opposed_iff _ _
example : probes check_afed4ad3c930_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第十条（节选）　未按照规定安装的，不得进行工程竣工验收备案。
条件禁止
-/
def check_428261599381_10 : Clause := .ban "未按照规定安装的" "" "进行工程竣工验收备案"
theorem rule_428261599381_10 (f : Key → Fact) :
    evaluate check_428261599381_10 f = .opposed ↔ Opposed check_428261599381_10 f :=
  opposed_iff _ _
example : probes check_428261599381_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第二十三条（节选）　用户发生变更的，应当与供热单位办理合同变更手续。
条件义务
-/
def check_428261599381_23 : Clause := .duty "用户发生变更的" "" "与供热单位办理合同变更手续"
theorem rule_428261599381_23 (f : Key → Fact) :
    evaluate check_428261599381_23 f = .opposed ↔ Opposed check_428261599381_23 f :=
  opposed_iff _ _
example : probes check_428261599381_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第二十七条（节选）　供热单位对未达标温度没有异议的，应当及时采取改进措施。
条件义务
-/
def check_428261599381_27 : Clause := .duty "供热单位对未达标温度没有异议的" "" "及时采取改进措施"
theorem rule_428261599381_27 (f : Key → Fact) :
    evaluate check_428261599381_27 f = .opposed ↔ Opposed check_428261599381_27 f :=
  opposed_iff _ _
example : probes check_428261599381_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第九条（节选）　新建停车设施项目涉及使用新增建设用地的，应当在土地利用年度计划指标中优先予以安排。
条件义务
-/
def check_29cafb5215a4_9 : Clause := .duty "新建停车设施项目涉及使用新增建设用地的" "" "在土地利用年度计划指标中优先予以安排"
theorem rule_29cafb5215a4_9 (f : Key → Fact) :
    evaluate check_29cafb5215a4_9 f = .opposed ↔ Opposed check_29cafb5215a4_9 f :=
  opposed_iff _ _
example : probes check_29cafb5215a4_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第十一条（节选）　因客观条件限制无法补建停车设施的，应当择地另建或者采取其他措施予以解决。
条件义务
-/
def check_29cafb5215a4_11 : Clause := .duty "因客观条件限制无法补建停车设施的" "" "择地另建或者采取其他措施予以解决"
theorem rule_29cafb5215a4_11 (f : Key → Fact) :
    evaluate check_29cafb5215a4_11 f = .opposed ↔ Opposed check_29cafb5215a4_11 f :=
  opposed_iff _ _
example : probes check_29cafb5215a4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第二十六条（节选）　新建、改建、扩建、大中修道路将要设置电子收费设施的，应当同步预留强弱电条件。
条件义务
-/
def check_29cafb5215a4_26 : Clause := .duty "新建、改建、扩建、大中修道路将要设置电子收费设施的" "" "同步预留强弱电条件"
theorem rule_29cafb5215a4_26 (f : Key → Fact) :
    evaluate check_29cafb5215a4_26 f = .opposed ↔ Opposed check_29cafb5215a4_26 f :=
  opposed_iff _ _
example : probes check_29cafb5215a4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第二十八条（节选）　因采取不正确的方法拖车造成机动车损坏的，应当依法承担补偿责任。
条件义务
-/
def check_29cafb5215a4_28 : Clause := .duty "因采取不正确的方法拖车造成机动车损坏的" "" "依法承担补偿责任"
theorem rule_29cafb5215a4_28 (f : Key → Fact) :
    evaluate check_29cafb5215a4_28 f = .opposed ↔ Opposed check_29cafb5215a4_28 f :=
  opposed_iff _ _
example : probes check_29cafb5215a4_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第二十五条（节选）　城镇和村庄建设规划涉及河道管理范围的，应当事先征求水行政主管部门的意见。
条件义务
-/
def check_094012389146_25 : Clause := .duty "城镇和村庄建设规划涉及河道管理范围的" "" "事先征求水行政主管部门的意见"
theorem rule_094012389146_25 (f : Key → Fact) :
    evaluate check_094012389146_25 f = .opposed ↔ Opposed check_094012389146_25 f :=
  opposed_iff _ _
example : probes check_094012389146_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第十六条（节选）　列入红色资源名录的不可移动红色资源存在坍塌、损毁、灭失等重大安全隐患的，市、县（市、区）人民政府应当及时开展抢救性保护和修缮、修复。
条件义务
-/
def check_c4f8dae6f95c_16 : Clause := .duty "列入红色资源名录的不可移动红色资源存在坍塌、损毁、灭失等重大安全隐患的" "市、县（市、区）人民政府" "及时开展抢救性保护和修缮、修复"
theorem rule_c4f8dae6f95c_16 (f : Key → Fact) :
    evaluate check_c4f8dae6f95c_16 f = .opposed ↔ Opposed check_c4f8dae6f95c_16 f :=
  opposed_iff _ _
example : probes check_c4f8dae6f95c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
