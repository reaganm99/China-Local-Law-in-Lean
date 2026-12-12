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

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第十八条（节选）　市人民政府法制机构应当加强协调指导，并对地方性法规草案必要性、可行性、合法性等进行重点审查。
并列义务
-/
def check_2b25cd94db11_18 : Clause := .both "市人民政府法制机构" "加强协调指导" "对地方性法规草案必要性、可行性、合法性等进行重点审查"
theorem rule_2b25cd94db11_18 (f : Key → Fact) :
    evaluate check_2b25cd94db11_18 f = .opposed ↔ Opposed check_2b25cd94db11_18 f :=
  opposed_iff _ _
example : probes check_2b25cd94db11_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第二十一条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_2b25cd94db11_21 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_2b25cd94db11_21 (f : Key → Fact) :
    evaluate check_2b25cd94db11_21 f = .opposed ↔ Opposed check_2b25cd94db11_21 f :=
  opposed_iff _ _
example : probes check_2b25cd94db11_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_2b25cd94db11_31 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_2b25cd94db11_31 (f : Key → Fact) :
    evaluate check_2b25cd94db11_31 f = .opposed ↔ Opposed check_2b25cd94db11_31 f :=
  opposed_iff _ _
example : probes check_2b25cd94db11_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第四十条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_2b25cd94db11_40 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_2b25cd94db11_40 (f : Key → Fact) :
    evaluate check_2b25cd94db11_40 f = .opposed ↔ Opposed check_2b25cd94db11_40 f :=
  opposed_iff _ _
example : probes check_2b25cd94db11_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第六十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自地方性法规施行之日起一年内作出规定。
条件义务
-/
def check_2b25cd94db11_64 : Clause := .duty "市人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自地方性法规施行之日起一年内作出规定"
theorem rule_2b25cd94db11_64 (f : Key → Fact) :
    evaluate check_2b25cd94db11_64 f = .opposed ↔ Opposed check_2b25cd94db11_64 f :=
  opposed_iff _ _
example : probes check_2b25cd94db11_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第六十五条（节选）　地方性法规实施满一年的，市人民政府及其有关地方性法规实施部门应当向常务委员会报告地方性法规实施情况。
条件义务
-/
def check_2b25cd94db11_65 : Clause := .duty "地方性法规实施满一年的" "市人民政府及其有关地方性法规实施部门" "向常务委员会报告地方性法规实施情况"
theorem rule_2b25cd94db11_65 (f : Key → Fact) :
    evaluate check_2b25cd94db11_65 f = .opposed ↔ Opposed check_2b25cd94db11_65 f :=
  opposed_iff _ _
example : probes check_2b25cd94db11_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第十条（节选）　未按照建设规范进行竣工验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_e89975e9bbcb_10 : Clause := .ban "未按照建设规范进行竣工验收或者验收不合格的" "" "投入使用"
theorem rule_e89975e9bbcb_10 (f : Key → Fact) :
    evaluate check_e89975e9bbcb_10 f = .opposed ↔ Opposed check_e89975e9bbcb_10 f :=
  opposed_iff _ _
example : probes check_e89975e9bbcb_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第二十七条（节选）　有关部门应当及时依法处理联合监督检查发现的问题，并督促整改。
并列义务
-/
def check_e89975e9bbcb_27 : Clause := .both "有关部门" "及时依法处理联合监督检查发现的问题" "督促整改"
theorem rule_e89975e9bbcb_27 (f : Key → Fact) :
    evaluate check_e89975e9bbcb_27 f = .opposed ↔ Opposed check_e89975e9bbcb_27 f :=
  opposed_iff _ _
example : probes check_e89975e9bbcb_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第十二条（节选）　已有的生活垃圾处理设施不符合有关标准和技术规范的，应当进行改造。
条件义务
-/
def check_b6a3b6533ec8_12 : Clause := .duty "已有的生活垃圾处理设施不符合有关标准和技术规范的" "" "进行改造"
theorem rule_b6a3b6533ec8_12 (f : Key → Fact) :
    evaluate check_b6a3b6533ec8_12 f = .opposed ↔ Opposed check_b6a3b6533ec8_12 f :=
  opposed_iff _ _
example : probes check_b6a3b6533ec8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第八条（节选）　市政公用设施管理单位应当确定养护管理责任人，并向社会公示。
并列义务
-/
def check_7a4e2b8569ae_8 : Clause := .both "市政公用设施管理单位" "确定养护管理责任人" "向社会公示"
theorem rule_7a4e2b8569ae_8 (f : Key → Fact) :
    evaluate check_7a4e2b8569ae_8 f = .opposed ↔ Opposed check_7a4e2b8569ae_8 f :=
  opposed_iff _ _
example : probes check_7a4e2b8569ae_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第三十七条（节选）　为治理屋顶渗漏需搭建建（构）筑物的，应当征得城乡规划主管部门的同意。
条件义务
-/
def check_7a4e2b8569ae_37 : Clause := .duty "为治理屋顶渗漏需搭建建（构）筑物的" "" "征得城乡规划主管部门的同意"
theorem rule_7a4e2b8569ae_37 (f : Key → Fact) :
    evaluate check_7a4e2b8569ae_37 f = .opposed ↔ Opposed check_7a4e2b8569ae_37 f :=
  opposed_iff _ _
example : probes check_7a4e2b8569ae_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第五十一条（节选）　未经登记的，不得上道路行驶。
条件禁止
-/
def check_7a4e2b8569ae_51 : Clause := .ban "未经登记的" "" "上道路行驶"
theorem rule_7a4e2b8569ae_51 (f : Key → Fact) :
    evaluate check_7a4e2b8569ae_51 f = .opposed ↔ Opposed check_7a4e2b8569ae_51 f :=
  opposed_iff _ _
example : probes check_7a4e2b8569ae_51 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第六十一条（节选）　财产被征用或者征用后毁损、灭失的，应当给予补偿。
条件义务
-/
def check_7a4e2b8569ae_61 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "" "给予补偿"
theorem rule_7a4e2b8569ae_61 (f : Key → Fact) :
    evaluate check_7a4e2b8569ae_61 f = .opposed ↔ Opposed check_7a4e2b8569ae_61 f :=
  opposed_iff _ _
example : probes check_7a4e2b8569ae_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第二十一条（节选）　档案不齐全的，应当限期补充。
条件义务
-/
def check_e854c666f069_21 : Clause := .duty "档案不齐全的" "" "限期补充"
theorem rule_e854c666f069_21 (f : Key → Fact) :
    evaluate check_e854c666f069_21 f = .opposed ↔ Opposed check_e854c666f069_21 f :=
  opposed_iff _ _
example : probes check_e854c666f069_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第四条（节选）　县（市、区）人民政府应当明确街道办事处（乡镇人民政府）承担指导和监督物业管理活动的工作机构和人员，并保障工作经费。
并列义务
-/
def check_8fcc0df56b5b_4 : Clause := .both "县（市、区）人民政府" "明确街道办事处（乡镇人民政府）承担指导和监督物业管理活动的工作机构和人员" "保障工作经费"
theorem rule_8fcc0df56b5b_4 (f : Key → Fact) :
    evaluate check_8fcc0df56b5b_4 f = .opposed ↔ Opposed check_8fcc0df56b5b_4 f :=
  opposed_iff _ _
example : probes check_8fcc0df56b5b_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第十条（节选）　业主和物业使用人联系方式发生变动的，应当及时告知业主委员会、物业服务人。
条件义务
-/
def check_8fcc0df56b5b_10 : Clause := .duty "业主和物业使用人联系方式发生变动的" "" "及时告知业主委员会、物业服务人"
theorem rule_8fcc0df56b5b_10 (f : Key → Fact) :
    evaluate check_8fcc0df56b5b_10 f = .opposed ↔ Opposed check_8fcc0df56b5b_10 f :=
  opposed_iff _ _
example : probes check_8fcc0df56b5b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第二十九条（节选）　县（市、区）住房城乡建设主管部门应当会同街道办事处（乡镇人民政府）定期组织开展物业服务质量评价，并将评价结果及时公示。
并列义务
-/
def check_8fcc0df56b5b_29 : Clause := .both "县（市、区）住房城乡建设主管部门" "会同街道办事处（乡镇人民政府）定期组织开展物业服务质量评价" "将评价结果及时公示"
theorem rule_8fcc0df56b5b_29 (f : Key → Fact) :
    evaluate check_8fcc0df56b5b_29 f = .opposed ↔ Opposed check_8fcc0df56b5b_29 f :=
  opposed_iff _ _
example : probes check_8fcc0df56b5b_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第三十条（节选）　业主对公示内容有异议的，物业服务人应当及时答复。
条件义务
-/
def check_8fcc0df56b5b_30 : Clause := .duty "业主对公示内容有异议的" "物业服务人" "及时答复"
theorem rule_8fcc0df56b5b_30 (f : Key → Fact) :
    evaluate check_8fcc0df56b5b_30 f = .opposed ↔ Opposed check_8fcc0df56b5b_30 f :=
  opposed_iff _ _
example : probes check_8fcc0df56b5b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第三十六条（节选）　物业服务人发现存在高空坠物安全隐患的，应当立即通知业主、物业使用人及时处理。
条件义务
-/
def check_8fcc0df56b5b_36 : Clause := .duty "物业服务人发现存在高空坠物安全隐患的" "" "立即通知业主、物业使用人及时处理"
theorem rule_8fcc0df56b5b_36 (f : Key → Fact) :
    evaluate check_8fcc0df56b5b_36 f = .opposed ↔ Opposed check_8fcc0df56b5b_36 f :=
  opposed_iff _ _
example : probes check_8fcc0df56b5b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第三十七条（节选）　物业服务人应当制定物业服务区域有限空间安全管理制度和应急处置方案，并在有限空间出入口等位置设置明显、规范的安全警示标志。
并列义务
-/
def check_8fcc0df56b5b_37 : Clause := .both "物业服务人" "制定物业服务区域有限空间安全管理制度和应急处置方案" "在有限空间出入口等位置设置明显、规范的安全警示标志"
theorem rule_8fcc0df56b5b_37 (f : Key → Fact) :
    evaluate check_8fcc0df56b5b_37 f = .opposed ↔ Opposed check_8fcc0df56b5b_37 f :=
  opposed_iff _ _
example : probes check_8fcc0df56b5b_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第四十二条（节选）　物业服务区域内安装车辆充电设施的，供电专业经营单位应当确认电力容量、安装条件和用电安全。
条件义务
-/
def check_8fcc0df56b5b_42 : Clause := .duty "物业服务区域内安装车辆充电设施的" "供电专业经营单位" "确认电力容量、安装条件和用电安全"
theorem rule_8fcc0df56b5b_42 (f : Key → Fact) :
    evaluate check_8fcc0df56b5b_42 f = .opposed ↔ Opposed check_8fcc0df56b5b_42 f :=
  opposed_iff _ _
example : probes check_8fcc0df56b5b_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第十二条（节选）　雨污合流的，应当进行雨污分流改造。
条件义务
-/
def check_9e0923b58264_12 : Clause := .duty "雨污合流的" "" "进行雨污分流改造"
theorem rule_9e0923b58264_12 (f : Key → Fact) :
    evaluate check_9e0923b58264_12 f = .opposed ↔ Opposed check_9e0923b58264_12 f :=
  opposed_iff _ _
example : probes check_9e0923b58264_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第十八条（节选）　确需非正常泄水的，应当报市人民政府批准。
条件义务
-/
def check_9e0923b58264_18 : Clause := .duty "确需非正常泄水的" "" "报市人民政府批准"
theorem rule_9e0923b58264_18 (f : Key → Fact) :
    evaluate check_9e0923b58264_18 f = .opposed ↔ Opposed check_9e0923b58264_18 f :=
  opposed_iff _ _
example : probes check_9e0923b58264_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
