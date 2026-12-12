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

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第三十三条（节选）　各级人民政府依据城乡规划进行城乡改造需要搬迁已建或者在建电力设施的，应当与电力设施所有人或者其委托的管理人协商确定搬迁费用。
条件义务
-/
def check_6609f2a8cf6b_33 : Clause := .duty "各级人民政府依据城乡规划进行城乡改造需要搬迁已建或者在建电力设施的" "" "与电力设施所有人或者其委托的管理人协商确定搬迁费用"
theorem rule_6609f2a8cf6b_33 (f : Key → Fact) :
    evaluate check_6609f2a8cf6b_33 f = .opposed ↔ Opposed check_6609f2a8cf6b_33 f :=
  opposed_iff _ _
example : probes check_6609f2a8cf6b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第三十六条（节选）　无法区分架空电力线路建设在先还是树木种植在先的，县级以上人民政府应当本着权衡利弊、有利于化解矛盾的原则协调相关方面妥善处理。
条件义务
-/
def check_6609f2a8cf6b_36 : Clause := .duty "无法区分架空电力线路建设在先还是树木种植在先的" "县级以上人民政府" "本着权衡利弊、有利于化解矛盾的原则协调相关方面妥善处理"
theorem rule_6609f2a8cf6b_36 (f : Key → Fact) :
    evaluate check_6609f2a8cf6b_36 f = .opposed ↔ Opposed check_6609f2a8cf6b_36 f :=
  opposed_iff _ _
example : probes check_6609f2a8cf6b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第十三条（节选）　电梯制造单位委托其他单位进行电梯安装、改造、修理的，受委托单位不得转委托或者变相转委托电梯安装、改造、修理业务。
条件禁止
-/
def check_d706d33accc0_13 : Clause := .ban "电梯制造单位委托其他单位进行电梯安装、改造、修理的" "受委托单位" "转委托或者变相转委托电梯安装、改造、修理业务"
theorem rule_d706d33accc0_13 (f : Key → Fact) :
    evaluate check_d706d33accc0_13 f = .opposed ↔ Opposed check_d706d33accc0_13 f :=
  opposed_iff _ _
example : probes check_d706d33accc0_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第十四条（节选）　移装电梯的，电梯使用单位应当委托电梯检验机构或者电梯制造单位进行安全评估。
条件义务
-/
def check_d706d33accc0_14 : Clause := .duty "移装电梯的" "电梯使用单位" "委托电梯检验机构或者电梯制造单位进行安全评估"
theorem rule_d706d33accc0_14 (f : Key → Fact) :
    evaluate check_d706d33accc0_14 f = .opposed ↔ Opposed check_d706d33accc0_14 f :=
  opposed_iff _ _
example : probes check_d706d33accc0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第二十条（节选）　电梯安全技术档案中出厂技术资料和文件丢失的，应当按照国家有关规定补齐。
条件义务
-/
def check_d706d33accc0_20 : Clause := .duty "电梯安全技术档案中出厂技术资料和文件丢失的" "" "按照国家有关规定补齐"
theorem rule_d706d33accc0_20 (f : Key → Fact) :
    evaluate check_d706d33accc0_20 f = .opposed ↔ Opposed check_d706d33accc0_20 f :=
  opposed_iff _ _
example : probes check_d706d33accc0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第三十三条（节选）　电梯安装、改造、修理或者使用单位提出电梯检验申请的，特种设备检验机构应当依法安排检验工作。
条件义务
-/
def check_d706d33accc0_33 : Clause := .duty "电梯安装、改造、修理或者使用单位提出电梯检验申请的" "特种设备检验机构" "依法安排检验工作"
theorem rule_d706d33accc0_33 (f : Key → Fact) :
    evaluate check_d706d33accc0_33 f = .opposed ↔ Opposed check_d706d33accc0_33 f :=
  opposed_iff _ _
example : probes check_d706d33accc0_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第二十七条（节选）　给消费者造成损害的，应当依法赔偿损失。
条件义务
-/
def check_3ad135230c5a_27 : Clause := .duty "给消费者造成损害的" "" "依法赔偿损失"
theorem rule_3ad135230c5a_27 (f : Key → Fact) :
    evaluate check_3ad135230c5a_27 f = .opposed ↔ Opposed check_3ad135230c5a_27 f :=
  opposed_iff _ _
example : probes check_3ad135230c5a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第二十八条（节选）　运输超过四小时的，应当采取冷链运输。
条件义务
-/
def check_3ad135230c5a_28 : Clause := .duty "运输超过四小时的" "" "采取冷链运输"
theorem rule_3ad135230c5a_28 (f : Key → Fact) :
    evaluate check_3ad135230c5a_28 f = .opposed ↔ Opposed check_3ad135230c5a_28 f :=
  opposed_iff _ _
example : probes check_3ad135230c5a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第十五条（节选）　油气勘探开发单位未达到污染物排放总量控制要求或者超标准排放污染物的，市级以上环保部门应当作出限期治理决定。
条件义务
-/
def check_e1b3c5ba3ab0_15 : Clause := .duty "油气勘探开发单位未达到污染物排放总量控制要求或者超标准排放污染物的" "市级以上环保部门" "作出限期治理决定"
theorem rule_e1b3c5ba3ab0_15 (f : Key → Fact) :
    evaluate check_e1b3c5ba3ab0_15 f = .opposed ↔ Opposed check_e1b3c5ba3ab0_15 f :=
  opposed_iff _ _
example : probes check_e1b3c5ba3ab0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第二十条（节选）　在江河、湖泊、渠道、水库等地表水体或者附近进行油气勘探开发活动的，应当采取有效措施防止污染水体和破坏水体功能。
条件义务
-/
def check_e1b3c5ba3ab0_20 : Clause := .duty "在江河、湖泊、渠道、水库等地表水体或者附近进行油气勘探开发活动的" "" "采取有效措施防止污染水体和破坏水体功能"
theorem rule_e1b3c5ba3ab0_20 (f : Key → Fact) :
    evaluate check_e1b3c5ba3ab0_20 f = .opposed ↔ Opposed check_e1b3c5ba3ab0_20 f :=
  opposed_iff _ _
example : probes check_e1b3c5ba3ab0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第二十三条（节选）　不具备回收利用条件需要向大气排放的，应当经过充分燃烧或者采取其他污染防治措施。
条件义务
-/
def check_e1b3c5ba3ab0_23 : Clause := .duty "不具备回收利用条件需要向大气排放的" "" "经过充分燃烧或者采取其他污染防治措施"
theorem rule_e1b3c5ba3ab0_23 (f : Key → Fact) :
    evaluate check_e1b3c5ba3ab0_23 f = .opposed ↔ Opposed check_e1b3c5ba3ab0_23 f :=
  opposed_iff _ _
example : probes check_e1b3c5ba3ab0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第三十二条（节选）　油气勘探开发单位在勘探开发中因挖损、钻孔、震裂、压占等造成土地破坏的，应当及时采取整治措施恢复原有地貌。
条件义务
-/
def check_e1b3c5ba3ab0_32 : Clause := .duty "油气勘探开发单位在勘探开发中因挖损、钻孔、震裂、压占等造成土地破坏的" "" "及时采取整治措施恢复原有地貌"
theorem rule_e1b3c5ba3ab0_32 (f : Key → Fact) :
    evaluate check_e1b3c5ba3ab0_32 f = .opposed ↔ Opposed check_e1b3c5ba3ab0_32 f :=
  opposed_iff _ _
example : probes check_e1b3c5ba3ab0_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第三十三条（节选）　对原有泡沼中已建成的道路未设置涵洞或者其他过水设施的，应当限期改造。
条件义务
-/
def check_e1b3c5ba3ab0_33 : Clause := .duty "对原有泡沼中已建成的道路未设置涵洞或者其他过水设施的" "" "限期改造"
theorem rule_e1b3c5ba3ab0_33 (f : Key → Fact) :
    evaluate check_e1b3c5ba3ab0_33 f = .opposed ↔ Opposed check_e1b3c5ba3ab0_33 f :=
  opposed_iff _ _
example : probes check_e1b3c5ba3ab0_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第三十二条（节选）　国家机关和国有企事业单位被列入严重失信主体名单的，认定单位应当通报其上一级人民政府或者主管部门以及审计机关。
条件义务
-/
def check_2d20dc786b57_32 : Clause := .duty "国家机关和国有企事业单位被列入严重失信主体名单的" "认定单位" "通报其上一级人民政府或者主管部门以及审计机关"
theorem rule_2d20dc786b57_32 (f : Key → Fact) :
    evaluate check_2d20dc786b57_32 f = .opposed ↔ Opposed check_2d20dc786b57_32 f :=
  opposed_iff _ _
example : probes check_2d20dc786b57_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第三十四条（节选）　行政机关和法律、法规授权的具有管理社会公共事务职能的组织依法调解民事纠纷不成的，应当引导当事人通过行政裁决、仲裁、诉讼等方式解决。
条件义务
-/
def check_982cf178c284_34 : Clause := .duty "行政机关和法律、法规授权的具有管理社会公共事务职能的组织依法调解民事纠纷不成的" "" "引导当事人通过行政裁决、仲裁、诉讼等方式解决"
theorem rule_982cf178c284_34 (f : Key → Fact) :
    evaluate check_982cf178c284_34 f = .opposed ↔ Opposed check_982cf178c284_34 f :=
  opposed_iff _ _
example : probes check_982cf178c284_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第三十六条（节选）　调解不成的，应当引导当事人通过其他非诉讼或者诉讼途径解决纠纷。
条件义务
-/
def check_982cf178c284_36 : Clause := .duty "调解不成的" "" "引导当事人通过其他非诉讼或者诉讼途径解决纠纷"
theorem rule_982cf178c284_36 (f : Key → Fact) :
    evaluate check_982cf178c284_36 f = .opposed ↔ Opposed check_982cf178c284_36 f :=
  opposed_iff _ _
example : probes check_982cf178c284_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第二十六条（节选）　工业用大麻丢失的，应当立即向公安机关报告。
条件义务
-/
def check_f2c9fc2b78f2_26 : Clause := .duty "工业用大麻丢失的" "" "立即向公安机关报告"
theorem rule_f2c9fc2b78f2_26 (f : Key → Fact) :
    evaluate check_f2c9fc2b78f2_26 f = .opposed ↔ Opposed check_f2c9fc2b78f2_26 f :=
  opposed_iff _ _
example : probes check_f2c9fc2b78f2_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第三十条（节选）　工会、共青团和妇联等社会团体应当根据科普工作规划和计划，并结合职工、青少年和妇女的特点开展科普活动。
并列义务
-/
def check_5fb3084b58f7_30 : Clause := .both "工会、共青团和妇联等社会团体" "根据科普工作规划和计划" "结合职工、青少年和妇女的特点开展科普活动"
theorem rule_5fb3084b58f7_30 (f : Key → Fact) :
    evaluate check_5fb3084b58f7_30 f = .opposed ↔ Opposed check_5fb3084b58f7_30 f :=
  opposed_iff _ _
example : probes check_5fb3084b58f7_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第七条（节选）　无法通过涉税信息交换平台提供涉税信息或者已在其他平台公布涉税信息的，有关部门和单位应当与同级税务机关和财政部门商定交换或者共享的方式。
条件义务
-/
def check_edb296c1ed6e_7 : Clause := .duty "无法通过涉税信息交换平台提供涉税信息或者已在其他平台公布涉税信息的" "有关部门和单位" "与同级税务机关和财政部门商定交换或者共享的方式"
theorem rule_edb296c1ed6e_7 (f : Key → Fact) :
    evaluate check_edb296c1ed6e_7 f = .opposed ↔ Opposed check_edb296c1ed6e_7 f :=
  opposed_iff _ _
example : probes check_edb296c1ed6e_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第十一条（节选）　税务机关因履行税收征收管理职责需要有关部门和单位协助的，有关部门和单位应当在职责范围内依法予以协助。
条件义务
-/
def check_edb296c1ed6e_11 : Clause := .duty "税务机关因履行税收征收管理职责需要有关部门和单位协助的" "有关部门和单位" "在职责范围内依法予以协助"
theorem rule_edb296c1ed6e_11 (f : Key → Fact) :
    evaluate check_edb296c1ed6e_11 f = .opposed ↔ Opposed check_edb296c1ed6e_11 f :=
  opposed_iff _ _
example : probes check_edb296c1ed6e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第十二条（节选）　不动产登记机构对税务机关依法查封不动产、需要其协助执行的，应当按照税务机关提供的生效法律文书和协助执行通知书办理协助执行事项。
条件义务
-/
def check_edb296c1ed6e_12 : Clause := .duty "不动产登记机构对税务机关依法查封不动产、需要其协助执行的" "" "按照税务机关提供的生效法律文书和协助执行通知书办理协助执行事项"
theorem rule_edb296c1ed6e_12 (f : Key → Fact) :
    evaluate check_edb296c1ed6e_12 f = .opposed ↔ Opposed check_edb296c1ed6e_12 f :=
  opposed_iff _ _
example : probes check_edb296c1ed6e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第二十六条（节选）　经税务机关查证属实的，应当按照规定对检举人给予奖励。
条件义务
-/
def check_edb296c1ed6e_26 : Clause := .duty "经税务机关查证属实的" "" "按照规定对检举人给予奖励"
theorem rule_edb296c1ed6e_26 (f : Key → Fact) :
    evaluate check_edb296c1ed6e_26 f = .opposed ↔ Opposed check_edb296c1ed6e_26 f :=
  opposed_iff _ _
example : probes check_edb296c1ed6e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第十二条（节选）　村民委员会、农村集体经济组织发现违反耕地种植用途管控要求行为的，应当及时向乡镇人民政府或者县级人民政府农业农村主管部门报告。
条件义务
-/
def check_7a7488f3677f_12 : Clause := .duty "村民委员会、农村集体经济组织发现违反耕地种植用途管控要求行为的" "" "及时向乡镇人民政府或者县级人民政府农业农村主管部门报告"
theorem rule_7a7488f3677f_12 (f : Key → Fact) :
    evaluate check_7a7488f3677f_12 f = .opposed ↔ Opposed check_7a7488f3677f_12 f :=
  opposed_iff _ _
example : probes check_7a7488f3677f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第四十二条（节选）　因执行粮食应急处置措施给他人造成损失的，县级以上人民政府应当按照规定予以公平、合理补偿。
条件义务
-/
def check_7a7488f3677f_42 : Clause := .duty "因执行粮食应急处置措施给他人造成损失的" "县级以上人民政府" "按照规定予以公平、合理补偿"
theorem rule_7a7488f3677f_42 (f : Key → Fact) :
    evaluate check_7a7488f3677f_42 f = .opposed ↔ Opposed check_7a7488f3677f_42 f :=
  opposed_iff _ _
example : probes check_7a7488f3677f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第四十一条（节选）　县级以上人民政府有关部门应当支持养老服务企业依法通过股权交易、发行股票和债券等直接融资方式为养老服务项目进行融资，并为其融资提供综合协调和指导服务。
并列义务
-/
def check_73a0691bbe17_41 : Clause := .both "县级以上人民政府有关部门" "支持养老服务企业依法通过股权交易、发行股票和债券等直接融资方式为养老服务项目进行融资" "为其融资提供综合协调和指导服务"
theorem rule_73a0691bbe17_41 (f : Key → Fact) :
    evaluate check_73a0691bbe17_41 f = .opposed ↔ Opposed check_73a0691bbe17_41 f :=
  opposed_iff _ _
example : probes check_73a0691bbe17_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第五十四条（节选）　制定法规、规章和公共政策涉及老年人权益重大问题的，应当听取老年人和老年人组织的意见。
条件义务
-/
def check_73a0691bbe17_54 : Clause := .duty "制定法规、规章和公共政策涉及老年人权益重大问题的" "" "听取老年人和老年人组织的意见"
theorem rule_73a0691bbe17_54 (f : Key → Fact) :
    evaluate check_73a0691bbe17_54 f = .opposed ↔ Opposed check_73a0691bbe17_54 f :=
  opposed_iff _ _
example : probes check_73a0691bbe17_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第五条（节选）　村民委员会、农村集体经济组织应当对耕地保护利用情况实施巡查，并及时将巡查情况报乡（镇）人民政府、街道办事处。
并列义务
-/
def check_cb770fcd9e39_5 : Clause := .both "村民委员会、农村集体经济组织" "对耕地保护利用情况实施巡查" "及时将巡查情况报乡（镇）人民政府、街道办事处"
theorem rule_cb770fcd9e39_5 (f : Key → Fact) :
    evaluate check_cb770fcd9e39_5 f = .opposed ↔ Opposed check_cb770fcd9e39_5 f :=
  opposed_iff _ _
example : probes check_cb770fcd9e39_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第十三条（节选）　年度用水计划需要调整的，应当经水行政主管部门重新核定。
条件义务
-/
def check_98188cfec13d_13 : Clause := .duty "年度用水计划需要调整的" "" "经水行政主管部门重新核定"
theorem rule_98188cfec13d_13 (f : Key → Fact) :
    evaluate check_98188cfec13d_13 f = .opposed ↔ Opposed check_98188cfec13d_13 f :=
  opposed_iff _ _
example : probes check_98188cfec13d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第二十九条（节选）　对不符合建筑节能强制性标准的，不得出具审查合格书。
条件禁止
-/
def check_bfb2189f743e_29 : Clause := .ban "对不符合建筑节能强制性标准的" "" "出具审查合格书"
theorem rule_bfb2189f743e_29 (f : Key → Fact) :
    evaluate check_bfb2189f743e_29 f = .opposed ↔ Opposed check_bfb2189f743e_29 f :=
  opposed_iff _ _
example : probes check_bfb2189f743e_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第二十二条（节选）　需要向企业主要负责人反馈行政执法检查情况的，应当经行政执法部门负责人批准。
条件义务
-/
def check_ab04127999c6_22 : Clause := .duty "需要向企业主要负责人反馈行政执法检查情况的" "" "经行政执法部门负责人批准"
theorem rule_ab04127999c6_22 (f : Key → Fact) :
    evaluate check_ab04127999c6_22 f = .opposed ↔ Opposed check_ab04127999c6_22 f :=
  opposed_iff _ _
example : probes check_ab04127999c6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第二十三条（节选）　行政执法部门对企业作出责令停产停业、吊销企业营业执照等行政处罚和查封、扣押财产以及冻结银行存款等行政强制措施决定的，应当进行法制审核。
条件义务
-/
def check_ab04127999c6_23 : Clause := .duty "行政执法部门对企业作出责令停产停业、吊销企业营业执照等行政处罚和查封、扣押财产以及冻结银行存款等行政强制措施决定的" "" "进行法制审核"
theorem rule_ab04127999c6_23 (f : Key → Fact) :
    evaluate check_ab04127999c6_23 f = .opposed ↔ Opposed check_ab04127999c6_23 f :=
  opposed_iff _ _
example : probes check_ab04127999c6_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第二十六条（节选）　申请人、利害关系人依法提出听证申请的，行政机关应当组织听证。
条件义务
-/
def check_5c0b07f7e66c_26 : Clause := .duty "申请人、利害关系人依法提出听证申请的" "行政机关" "组织听证"
theorem rule_5c0b07f7e66c_26 (f : Key → Fact) :
    evaluate check_5c0b07f7e66c_26 f = .opposed ↔ Opposed check_5c0b07f7e66c_26 f :=
  opposed_iff _ _
example : probes check_5c0b07f7e66c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第二十七条（节选）　申请人的申请符合法定条件、标准的，行政机关应当依法作出准予行政许可的书面决定。
条件义务
-/
def check_5c0b07f7e66c_27 : Clause := .duty "申请人的申请符合法定条件、标准的" "行政机关" "依法作出准予行政许可的书面决定"
theorem rule_5c0b07f7e66c_27 (f : Key → Fact) :
    evaluate check_5c0b07f7e66c_27 f = .opposed ↔ Opposed check_5c0b07f7e66c_27 f :=
  opposed_iff _ _
example : probes check_5c0b07f7e66c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第二十八条（节选）　行政机关承诺在法定期限内缩短办理期限的，应当在承诺期限内作出行政许可决定。
条件义务
-/
def check_5c0b07f7e66c_28 : Clause := .duty "行政机关承诺在法定期限内缩短办理期限的" "" "在承诺期限内作出行政许可决定"
theorem rule_5c0b07f7e66c_28 (f : Key → Fact) :
    evaluate check_5c0b07f7e66c_28 f = .opposed ↔ Opposed check_5c0b07f7e66c_28 f :=
  opposed_iff _ _
example : probes check_5c0b07f7e66c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第三十六条（节选）　县级以上人民政府应当编制本级行政许可中介服务事项目录，并向社会公布。
并列义务
-/
def check_5c0b07f7e66c_36 : Clause := .both "县级以上人民政府" "编制本级行政许可中介服务事项目录" "向社会公布"
theorem rule_5c0b07f7e66c_36 (f : Key → Fact) :
    evaluate check_5c0b07f7e66c_36 f = .opposed ↔ Opposed check_5c0b07f7e66c_36 f :=
  opposed_iff _ _
example : probes check_5c0b07f7e66c_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第五十三条（节选）　被监督机关应当严格执行监督决定，并在规定的期限内反馈结果。
并列义务
-/
def check_5c0b07f7e66c_53 : Clause := .both "被监督机关" "严格执行监督决定" "在规定的期限内反馈结果"
theorem rule_5c0b07f7e66c_53 (f : Key → Fact) :
    evaluate check_5c0b07f7e66c_53 f = .opposed ↔ Opposed check_5c0b07f7e66c_53 f :=
  opposed_iff _ _
example : probes check_5c0b07f7e66c_53 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第十条（节选）　当事人一方明确拒绝调解的，不得调解。
条件禁止
-/
def check_018ffe94b876_10 : Clause := .ban "当事人一方明确拒绝调解的" "" "调解"
theorem rule_018ffe94b876_10 (f : Key → Fact) :
    evaluate check_018ffe94b876_10 f = .opposed ↔ Opposed check_018ffe94b876_10 f :=
  opposed_iff _ _
example : probes check_018ffe94b876_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第三十三条（节选）　当事人同意调解的，应当及时调解。
条件义务
-/
def check_018ffe94b876_33 : Clause := .duty "当事人同意调解的" "" "及时调解"
theorem rule_018ffe94b876_33 (f : Key → Fact) :
    evaluate check_018ffe94b876_33 f = .opposed ↔ Opposed check_018ffe94b876_33 f :=
  opposed_iff _ _
example : probes check_018ffe94b876_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第四十六条（节选）　二名以上调解员调解的，当事人应当共同选定或者通过调解组织指定其中一人为调解主持人。
条件义务
-/
def check_018ffe94b876_46 : Clause := .duty "二名以上调解员调解的" "当事人" "共同选定或者通过调解组织指定其中一人为调解主持人"
theorem rule_018ffe94b876_46 (f : Key → Fact) :
    evaluate check_018ffe94b876_46 f = .opposed ↔ Opposed check_018ffe94b876_46 f :=
  opposed_iff _ _
example : probes check_018ffe94b876_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第十六条（节选）　在边境地带从事生产经营活动的，应当遵守我国与邻国签订的有关协定。
条件义务
-/
def check_745591c921d2_16 : Clause := .duty "在边境地带从事生产经营活动的" "" "遵守我国与邻国签订的有关协定"
theorem rule_745591c921d2_16 (f : Key → Fact) :
    evaluate check_745591c921d2_16 f = .opposed ↔ Opposed check_745591c921d2_16 f :=
  opposed_iff _ _
example : probes check_745591c921d2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第三十三条（节选）　损毁界标、边防基础设施的，应当责令行为人赔偿损失。
条件义务
-/
def check_745591c921d2_33 : Clause := .duty "损毁界标、边防基础设施的" "" "责令行为人赔偿损失"
theorem rule_745591c921d2_33 (f : Key → Fact) :
    evaluate check_745591c921d2_33 f = .opposed ↔ Opposed check_745591c921d2_33 f :=
  opposed_iff _ _
example : probes check_745591c921d2_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第九条（节选）　公安机关交通管理部门应当对农机安全监理人员进行道路交通安全法律法规和执勤执法规范的培训考核，并加强监督管理。
并列义务
-/
def check_d3f68cd1e21b_9 : Clause := .both "公安机关交通管理部门" "对农机安全监理人员进行道路交通安全法律法规和执勤执法规范的培训考核" "加强监督管理"
theorem rule_d3f68cd1e21b_9 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_9 f = .opposed ↔ Opposed check_d3f68cd1e21b_9 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第三十五条（节选）　校车服务提供者同时从事其他道路运输经营的，应当依法取得道路运输经营许可。
条件义务
-/
def check_d3f68cd1e21b_35 : Clause := .duty "校车服务提供者同时从事其他道路运输经营的" "" "依法取得道路运输经营许可"
theorem rule_d3f68cd1e21b_35 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_35 f = .opposed ↔ Opposed check_d3f68cd1e21b_35 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第四十六条（节选）　改建和扩建道路后通行条件发生变化的，应当及时增设、调换、更新交通标志、标线、信号灯等交通安全设施。
条件义务
-/
def check_d3f68cd1e21b_46 : Clause := .duty "改建和扩建道路后通行条件发生变化的" "" "及时增设、调换、更新交通标志、标线、信号灯等交通安全设施"
theorem rule_d3f68cd1e21b_46 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_46 f = .opposed ↔ Opposed check_d3f68cd1e21b_46 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第四十九条（节选）　公安机关交通管理部门增设限制性的交通标志、标线、信号灯等设施的，应当在十五日前通过新闻媒体向社会公告。
条件义务
-/
def check_d3f68cd1e21b_49 : Clause := .duty "公安机关交通管理部门增设限制性的交通标志、标线、信号灯等设施的" "" "在十五日前通过新闻媒体向社会公告"
theorem rule_d3f68cd1e21b_49 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_49 f = .opposed ↔ Opposed check_d3f68cd1e21b_49 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第五十条（节选）　对道路交通有影响的，审批部门应当在批准前征求公安机关交通管理部门的改善意见。
条件义务
-/
def check_d3f68cd1e21b_50 : Clause := .duty "对道路交通有影响的" "审批部门" "在批准前征求公安机关交通管理部门的改善意见"
theorem rule_d3f68cd1e21b_50 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_50 f = .opposed ↔ Opposed check_d3f68cd1e21b_50 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第八十三条（节选）　多辆公共汽车同时进入同一个站点停靠的，应当依次单排靠边进站。
条件义务
-/
def check_d3f68cd1e21b_83 : Clause := .duty "多辆公共汽车同时进入同一个站点停靠的" "" "依次单排靠边进站"
theorem rule_d3f68cd1e21b_83 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_83 f = .opposed ↔ Opposed check_d3f68cd1e21b_83 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_83 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第九十条（节选）　乘车人未按照规定使用安全带的，机动车驾驶人应当督促、指导其使用安全带。
条件义务
-/
def check_d3f68cd1e21b_90 : Clause := .duty "乘车人未按照规定使用安全带的" "机动车驾驶人" "督促、指导其使用安全带"
theorem rule_d3f68cd1e21b_90 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_90 f = .opposed ↔ Opposed check_d3f68cd1e21b_90 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_90 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第五十九条（节选）　班线、旅游等客运车辆未按照有关规定配备安全带的，不得运营。
条件禁止
-/
def check_12453068b92d_59 : Clause := .ban "班线、旅游等客运车辆未按照有关规定配备安全带的" "" "运营"
theorem rule_12453068b92d_59 (f : Key → Fact) :
    evaluate check_12453068b92d_59 f = .opposed ↔ Opposed check_12453068b92d_59 f :=
  opposed_iff _ _
example : probes check_12453068b92d_59 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第二十七条（节选）　邮政企业、快递企业造成邮件、快件丢失、毁损的，应当依据法律、法规和国家有关规定予以赔偿。
条件义务
-/
def check_1189bf0ba1b8_27 : Clause := .duty "邮政企业、快递企业造成邮件、快件丢失、毁损的" "" "依据法律、法规和国家有关规定予以赔偿"
theorem rule_1189bf0ba1b8_27 (f : Key → Fact) :
    evaluate check_1189bf0ba1b8_27 f = .opposed ↔ Opposed check_1189bf0ba1b8_27 f :=
  opposed_iff _ _
example : probes check_1189bf0ba1b8_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第二十一条（节选）　县级以上野生动物保护主管部门、市场监督管理部门、公安机关、城市管理综合执法部门应当对野生动物经营场所进行联合执法检查，并加强放归期、放流期、禁猎期、禁渔期的监督检查。
并列义务
-/
def check_1ee7c0d77968_21 : Clause := .both "县级以上野生动物保护主管部门、市场监督管理部门、公安机关、城市管理综合执法部门" "对野生动物经营场所进行联合执法检查" "加强放归期、放流期、禁猎期、禁渔期的监督检查"
theorem rule_1ee7c0d77968_21 (f : Key → Fact) :
    evaluate check_1ee7c0d77968_21 f = .opposed ↔ Opposed check_1ee7c0d77968_21 f :=
  opposed_iff _ _
example : probes check_1ee7c0d77968_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第二十二条（节选）　无法辨别适合放生物种或者无法确定适宜野外放生地的，应当在县级以上野生动物保护主管部门指导下进行。
条件义务
-/
def check_1ee7c0d77968_22 : Clause := .duty "无法辨别适合放生物种或者无法确定适宜野外放生地的" "" "在县级以上野生动物保护主管部门指导下进行"
theorem rule_1ee7c0d77968_22 (f : Key → Fact) :
    evaluate check_1ee7c0d77968_22 f = .opposed ↔ Opposed check_1ee7c0d77968_22 f :=
  opposed_iff _ _
example : probes check_1ee7c0d77968_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第十二条（节选）　采集、猎捕、收购国家二、三级保护野生药材物种的，必须按照批准的计划执行。
条件义务
-/
def check_37a3203e9b91_12 : Clause := .duty "采集、猎捕、收购国家二、三级保护野生药材物种的" "" "按照批准的计划执行"
theorem rule_37a3203e9b91_12 (f : Key → Fact) :
    evaluate check_37a3203e9b91_12 f = .opposed ↔ Opposed check_37a3203e9b91_12 f :=
  opposed_iff _ _
example : probes check_37a3203e9b91_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第十七条（节选）　进入野生药材资源保护区从事科研、教学、旅游等活动的，应当经该保护区管理部门批准。
条件义务
-/
def check_37a3203e9b91_17 : Clause := .duty "进入野生药材资源保护区从事科研、教学、旅游等活动的" "" "经该保护区管理部门批准"
theorem rule_37a3203e9b91_17 (f : Key → Fact) :
    evaluate check_37a3203e9b91_17 f = .opposed ↔ Opposed check_37a3203e9b91_17 f :=
  opposed_iff _ _
example : probes check_37a3203e9b91_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第十五条（节选）　医疗机构和疾病预防控制机构等发现食源性疾病病例或者疑似食源性疾病病例的，应当按照规定及时将相关信息向所在地县级人民政府卫生健康行政部门报告。
条件义务
-/
def check_0060519ef94d_15 : Clause := .duty "医疗机构和疾病预防控制机构等发现食源性疾病病例或者疑似食源性疾病病例的" "" "按照规定及时将相关信息向所在地县级人民政府卫生健康行政部门报告"
theorem rule_0060519ef94d_15 (f : Key → Fact) :
    evaluate check_0060519ef94d_15 f = .opposed ↔ Opposed check_0060519ef94d_15 f :=
  opposed_iff _ _
example : probes check_0060519ef94d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第五十一条（节选）　平台提供者接到投诉举报的，应当及时处理。
条件义务
-/
def check_0060519ef94d_51 : Clause := .duty "平台提供者接到投诉举报的" "" "及时处理"
theorem rule_0060519ef94d_51 (f : Key → Fact) :
    evaluate check_0060519ef94d_51 f = .opposed ↔ Opposed check_0060519ef94d_51 f :=
  opposed_iff _ _
example : probes check_0060519ef94d_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第五十三条（节选）　省外食品经营者利用自动设备在本省经营的，应当在开展经营活动前十五个工作日向省人民政府市场监督管理部门书面报告。
条件义务
-/
def check_0060519ef94d_53 : Clause := .duty "省外食品经营者利用自动设备在本省经营的" "" "在开展经营活动前十五个工作日向省人民政府市场监督管理部门书面报告"
theorem rule_0060519ef94d_53 (f : Key → Fact) :
    evaluate check_0060519ef94d_53 f = .opposed ↔ Opposed check_0060519ef94d_53 f :=
  opposed_iff _ _
example : probes check_0060519ef94d_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第五十七条（节选）　餐饮服务提供者使用转基因食品作为食品原料加工食品的，应当在经营场所显著位置进行明示。
条件义务
-/
def check_0060519ef94d_57 : Clause := .duty "餐饮服务提供者使用转基因食品作为食品原料加工食品的" "" "在经营场所显著位置进行明示"
theorem rule_0060519ef94d_57 (f : Key → Fact) :
    evaluate check_0060519ef94d_57 f = .opposed ↔ Opposed check_0060519ef94d_57 f :=
  opposed_iff _ _
example : probes check_0060519ef94d_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第十九条（节选）　已建高速公路收费道口数量不能满足车辆安全、快速通行的，应当采取措施增设收费车道或者采取调整进出收费车道、启用便携式收费机等应急措施对车辆进行疏导。
条件义务
-/
def check_41a05fc83c29_19 : Clause := .duty "已建高速公路收费道口数量不能满足车辆安全、快速通行的" "" "采取措施增设收费车道或者采取调整进出收费车道、启用便携式收费机等应急措施对车辆进行疏导"
theorem rule_41a05fc83c29_19 (f : Key → Fact) :
    evaluate check_41a05fc83c29_19 f = .opposed ↔ Opposed check_41a05fc83c29_19 f :=
  opposed_iff _ _
example : probes check_41a05fc83c29_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第四十五条（节选）　逃交车辆通行费无法确定收费里程的，应当按照待交收费站与高速公路网内最远站点收费里程补交并加付车辆通行费。
条件义务
-/
def check_41a05fc83c29_45 : Clause := .duty "逃交车辆通行费无法确定收费里程的" "" "按照待交收费站与高速公路网内最远站点收费里程补交并加付车辆通行费"
theorem rule_41a05fc83c29_45 (f : Key → Fact) :
    evaluate check_41a05fc83c29_45 f = .opposed ↔ Opposed check_41a05fc83c29_45 f :=
  opposed_iff _ _
example : probes check_41a05fc83c29_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第四十八条（节选）　侮辱、威胁、殴打高速公路收费人员或者有其他妨碍高速公路交费通行秩序的，高速公路管理机构、高速公路经营企业应当及时移交公安机关处理。
条件义务
-/
def check_41a05fc83c29_48 : Clause := .duty "侮辱、威胁、殴打高速公路收费人员或者有其他妨碍高速公路交费通行秩序的" "高速公路管理机构、高速公路经营企业" "及时移交公安机关处理"
theorem rule_41a05fc83c29_48 (f : Key → Fact) :
    evaluate check_41a05fc83c29_48 f = .opposed ↔ Opposed check_41a05fc83c29_48 f :=
  opposed_iff _ _
example : probes check_41a05fc83c29_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第四十五条（节选）　建设项目占用黑土地的，应当按照规定的标准对耕作层的土壤进行剥离。
条件义务
-/
def check_66727f392d76_45 : Clause := .duty "建设项目占用黑土地的" "" "按照规定的标准对耕作层的土壤进行剥离"
theorem rule_66727f392d76_45 (f : Key → Fact) :
    evaluate check_66727f392d76_45 f = .opposed ↔ Opposed check_66727f392d76_45 f :=
  opposed_iff _ _
example : probes check_66727f392d76_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第四十八条（节选）　新开垦耕地和低质耕地改良、被污染耕地的治理、高标准农田建设、土地复垦等利用黑土的，应当向黑土提供者索要备案凭证等黑土来源合法证明。
条件义务
-/
def check_66727f392d76_48 : Clause := .duty "新开垦耕地和低质耕地改良、被污染耕地的治理、高标准农田建设、土地复垦等利用黑土的" "" "向黑土提供者索要备案凭证等黑土来源合法证明"
theorem rule_66727f392d76_48 (f : Key → Fact) :
    evaluate check_66727f392d76_48 f = .opposed ↔ Opposed check_66727f392d76_48 f :=
  opposed_iff _ _
example : probes check_66727f392d76_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第六十七条（节选）　黑土地承包权人、经营权人或者有关管理单位对黑土地造成损害的，应当依法承担责任。
条件义务
-/
def check_66727f392d76_67 : Clause := .duty "黑土地承包权人、经营权人或者有关管理单位对黑土地造成损害的" "" "依法承担责任"
theorem rule_66727f392d76_67 (f : Key → Fact) :
    evaluate check_66727f392d76_67 f = .opposed ↔ Opposed check_66727f392d76_67 f :=
  opposed_iff _ _
example : probes check_66727f392d76_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
