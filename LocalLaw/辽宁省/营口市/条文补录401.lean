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

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第二十五条（节选）　各方面对重要问题有意见分歧的，应当就征求意见和协调处理情况予以说明。
条件义务
-/
def check_0bcc604ae9f4_25 : Clause := .duty "各方面对重要问题有意见分歧的" "" "就征求意见和协调处理情况予以说明"
theorem rule_0bcc604ae9f4_25 (f : Key → Fact) :
    evaluate check_0bcc604ae9f4_25 f = .opposed ↔ Opposed check_0bcc604ae9f4_25 f :=
  opposed_iff _ _
example : probes check_0bcc604ae9f4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第三十九条（节选）　不列入常务委员会会议议程的，应当由主任会议向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_0bcc604ae9f4_39 : Clause := .duty "不列入常务委员会会议议程的" "" "由主任会议向常务委员会会议报告或者向提案人说明"
theorem rule_0bcc604ae9f4_39 (f : Key → Fact) :
    evaluate check_0bcc604ae9f4_39 f = .opposed ↔ Opposed check_0bcc604ae9f4_39 f :=
  opposed_iff _ _
example : probes check_0bcc604ae9f4_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第四十八条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_0bcc604ae9f4_48 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_0bcc604ae9f4_48 (f : Key → Fact) :
    evaluate check_0bcc604ae9f4_48 f = .opposed ↔ Opposed check_0bcc604ae9f4_48 f :=
  opposed_iff _ _
example : probes check_0bcc604ae9f4_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第八十一条（节选）　地方性法规明确要求有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_0bcc604ae9f4_81 : Clause := .duty "地方性法规明确要求有关国家机关对专门事项作出配套的具体规定的" "有关国家机关" "自法规施行之日起一年内作出规定"
theorem rule_0bcc604ae9f4_81 (f : Key → Fact) :
    evaluate check_0bcc604ae9f4_81 f = .opposed ↔ Opposed check_0bcc604ae9f4_81 f :=
  opposed_iff _ _
example : probes check_0bcc604ae9f4_81 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第十二条（节选）　已有地热水取水工程未安装计量设施的，应当按照水行政主管部门规定的期限安装。
条件义务
-/
def check_0b88e91d8f22_12 : Clause := .duty "已有地热水取水工程未安装计量设施的" "" "按照水行政主管部门规定的期限安装"
theorem rule_0b88e91d8f22_12 (f : Key → Fact) :
    evaluate check_0b88e91d8f22_12 f = .opposed ↔ Opposed check_0b88e91d8f22_12 f :=
  opposed_iff _ _
example : probes check_0b88e91d8f22_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第十四条（节选）　新建、改建、扩建建设项目对供水压力的要求超过城市供水压力标准的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_32a51c9df1f8_14 : Clause := .duty "新建、改建、扩建建设项目对供水压力的要求超过城市供水压力标准的" "建设单位" "配套建设二次供水设施"
theorem rule_32a51c9df1f8_14 (f : Key → Fact) :
    evaluate check_32a51c9df1f8_14 f = .opposed ↔ Opposed check_32a51c9df1f8_14 f :=
  opposed_iff _ _
example : probes check_32a51c9df1f8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第十八条（节选）　供热工程未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_1c75d3640d9e_18 : Clause := .ban "供热工程未经验收或者验收不合格的" "" "投入使用"
theorem rule_1c75d3640d9e_18 (f : Key → Fact) :
    evaluate check_1c75d3640d9e_18 f = .opposed ↔ Opposed check_1c75d3640d9e_18 f :=
  opposed_iff _ _
example : probes check_1c75d3640d9e_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第十九条（节选）　城市供热管线产权或者管理单位废弃城市供热管线的，应当向供热行政主管部门备案。
条件义务
-/
def check_1c75d3640d9e_19 : Clause := .duty "城市供热管线产权或者管理单位废弃城市供热管线的" "" "向供热行政主管部门备案"
theorem rule_1c75d3640d9e_19 (f : Key → Fact) :
    evaluate check_1c75d3640d9e_19 f = .opposed ↔ Opposed check_1c75d3640d9e_19 f :=
  opposed_iff _ _
example : probes check_1c75d3640d9e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第三十八条（节选）　因工程建设确需改建、拆除、迁移供热设施的，施工单位应当与供热单位商定方案后方可实施。
条件义务
-/
def check_1c75d3640d9e_38 : Clause := .duty "因工程建设确需改建、拆除、迁移供热设施的" "施工单位" "与供热单位商定方案后方可实施"
theorem rule_1c75d3640d9e_38 (f : Key → Fact) :
    evaluate check_1c75d3640d9e_38 f = .opposed ↔ Opposed check_1c75d3640d9e_38 f :=
  opposed_iff _ _
example : probes check_1c75d3640d9e_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第二十条（节选）　相关部门应当按照国家、省、市有关规定保障信息安全，并对获取的商业秘密、个人隐私予以保密。
并列义务
-/
def check_fe5edb0236a4_20 : Clause := .both "相关部门" "按照国家、省、市有关规定保障信息安全" "对获取的商业秘密、个人隐私予以保密"
theorem rule_fe5edb0236a4_20 (f : Key → Fact) :
    evaluate check_fe5edb0236a4_20 f = .opposed ↔ Opposed check_fe5edb0236a4_20 f :=
  opposed_iff _ _
example : probes check_fe5edb0236a4_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第二十七条（节选）　市、县（市）区精神文明建设工作机构应当定期对文明行为促进工作情况进行督查和社会调查，并向社会公开督查、调查情况。
并列义务
-/
def check_1af973c245bb_27 : Clause := .both "市、县（市）区精神文明建设工作机构" "定期对文明行为促进工作情况进行督查和社会调查" "向社会公开督查、调查情况"
theorem rule_1af973c245bb_27 (f : Key → Fact) :
    evaluate check_1af973c245bb_27 f = .opposed ↔ Opposed check_1af973c245bb_27 f :=
  opposed_iff _ _
example : probes check_1af973c245bb_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第十六条（节选）　污染防治设施实施第三方运营的，排污单位应当对污染防治设施的正常运行进行监督检查。
条件义务
-/
def check_9fe317f3f6e9_16 : Clause := .duty "污染防治设施实施第三方运营的" "排污单位" "对污染防治设施的正常运行进行监督检查"
theorem rule_9fe317f3f6e9_16 (f : Key → Fact) :
    evaluate check_9fe317f3f6e9_16 f = .opposed ↔ Opposed check_9fe317f3f6e9_16 f :=
  opposed_iff _ _
example : probes check_9fe317f3f6e9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第三十三条（节选）　水生态环境遭到破坏等情形不宜采砂的，水行政主管部门应当确定临时禁采期。
条件义务
-/
def check_9fe317f3f6e9_33 : Clause := .duty "水生态环境遭到破坏等情形不宜采砂的" "水行政主管部门" "确定临时禁采期"
theorem rule_9fe317f3f6e9_33 (f : Key → Fact) :
    evaluate check_9fe317f3f6e9_33 f = .opposed ↔ Opposed check_9fe317f3f6e9_33 f :=
  opposed_iff _ _
example : probes check_9fe317f3f6e9_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第八条（节选）　业主买卖、租赁、继承、赠与、借用房屋的，应当采取书面报告、手机短信、电子邮件等有效方式告知业主委员会和物业服务人。
条件义务
-/
def check_c3e7ee6c0924_8 : Clause := .duty "业主买卖、租赁、继承、赠与、借用房屋的" "" "采取书面报告、手机短信、电子邮件等有效方式告知业主委员会和物业服务人"
theorem rule_c3e7ee6c0924_8 (f : Key → Fact) :
    evaluate check_c3e7ee6c0924_8 f = .opposed ↔ Opposed check_c3e7ee6c0924_8 f :=
  opposed_iff _ _
example : probes check_c3e7ee6c0924_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第十九条（节选）　实行业主自行管理的，应当将管理负责人、管理方案、收费标准、管理期限和法律责任等内容提交业主大会作出决定。
条件义务
-/
def check_c3e7ee6c0924_19 : Clause := .duty "实行业主自行管理的" "" "将管理负责人、管理方案、收费标准、管理期限和法律责任等内容提交业主大会作出决定"
theorem rule_c3e7ee6c0924_19 (f : Key → Fact) :
    evaluate check_c3e7ee6c0924_19 f = .opposed ↔ Opposed check_c3e7ee6c0924_19 f :=
  opposed_iff _ _
example : probes check_c3e7ee6c0924_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第二十三条（节选）　未经查验或者查验不合格的，物业服务人不得承接物业。
条件禁止
-/
def check_c3e7ee6c0924_23 : Clause := .ban "未经查验或者查验不合格的" "物业服务人" "承接物业"
theorem rule_c3e7ee6c0924_23 (f : Key → Fact) :
    evaluate check_c3e7ee6c0924_23 f = .opposed ↔ Opposed check_c3e7ee6c0924_23 f :=
  opposed_iff _ _
example : probes check_c3e7ee6c0924_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第二十七条（节选）　物业服务人已经依照物业服务合同约定履行义务的，业主应当根据物业服务合同约定交纳物业服务费。
条件义务
-/
def check_c3e7ee6c0924_27 : Clause := .duty "物业服务人已经依照物业服务合同约定履行义务的" "业主" "根据物业服务合同约定交纳物业服务费"
theorem rule_c3e7ee6c0924_27 (f : Key → Fact) :
    evaluate check_c3e7ee6c0924_27 f = .opposed ↔ Opposed check_c3e7ee6c0924_27 f :=
  opposed_iff _ _
example : probes check_c3e7ee6c0924_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第三十七条（节选）　业主对机动车辆有保管要求的，应当与物业服务人另行约定。
条件义务
-/
def check_c3e7ee6c0924_37 : Clause := .duty "业主对机动车辆有保管要求的" "" "与物业服务人另行约定"
theorem rule_c3e7ee6c0924_37 (f : Key → Fact) :
    evaluate check_c3e7ee6c0924_37 f = .opposed ↔ Opposed check_c3e7ee6c0924_37 f :=
  opposed_iff _ _
example : probes check_c3e7ee6c0924_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第五十六条（节选）　物业服务人不履行法律、法规规定的义务或者受到行政处罚的，应当录入信用档案。
条件义务
-/
def check_c3e7ee6c0924_56 : Clause := .duty "物业服务人不履行法律、法规规定的义务或者受到行政处罚的" "" "录入信用档案"
theorem rule_c3e7ee6c0924_56 (f : Key → Fact) :
    evaluate check_c3e7ee6c0924_56 f = .opposed ↔ Opposed check_c3e7ee6c0924_56 f :=
  opposed_iff _ _
example : probes check_c3e7ee6c0924_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第三十二条（节选）　对转让、出租或者委托代管其他建筑的，转让人、出租人、委托人应当将辽河老街历史文化街区的有关保护要求告知受让人、承租人或者受委托代管人。
条件义务
-/
def check_02d0249ae2b0_32 : Clause := .duty "对转让、出租或者委托代管其他建筑的" "转让人、出租人、委托人" "将辽河老街历史文化街区的有关保护要求告知受让人、承租人或者受委托代管人"
theorem rule_02d0249ae2b0_32 (f : Key → Fact) :
    evaluate check_02d0249ae2b0_32 f = .opposed ↔ Opposed check_02d0249ae2b0_32 f :=
  opposed_iff _ _
example : probes check_02d0249ae2b0_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
