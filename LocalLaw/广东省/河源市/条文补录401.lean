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

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第六条（节选）　市、县（区）人民政府有关主管部门应当在各自职责范围内定期对人才政策进行评估，并根据评估情况提出调整建议报同级人才工作综合主管部门。
并列义务
-/
def check_f33efc3ecf96_6 : Clause := .both "市、县（区）人民政府有关主管部门" "在各自职责范围内定期对人才政策进行评估" "根据评估情况提出调整建议报同级人才工作综合主管部门"
theorem rule_f33efc3ecf96_6 (f : Key → Fact) :
    evaluate check_f33efc3ecf96_6 f = .opposed ↔ Opposed check_f33efc3ecf96_6 f :=
  opposed_iff _ _
example : probes check_f33efc3ecf96_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第二十八条（节选）　县（区）农村环境卫生主管部门应当加强对企业服务质量、安全生产及环保达标的监管和绩效考核，并向社会公开监管考核情况。
并列义务
-/
def check_c1ef0ed3419a_28 : Clause := .both "县（区）农村环境卫生主管部门" "加强对企业服务质量、安全生产及环保达标的监管和绩效考核" "向社会公开监管考核情况"
theorem rule_c1ef0ed3419a_28 (f : Key → Fact) :
    evaluate check_c1ef0ed3419a_28 f = .opposed ↔ Opposed check_c1ef0ed3419a_28 f :=
  opposed_iff _ _
example : probes check_c1ef0ed3419a_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_e7f25b64f67b_37 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_e7f25b64f67b_37 (f : Key → Fact) :
    evaluate check_e7f25b64f67b_37 f = .opposed ↔ Opposed check_e7f25b64f67b_37 f :=
  opposed_iff _ _
example : probes check_e7f25b64f67b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第四十六条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_e7f25b64f67b_46 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_e7f25b64f67b_46 (f : Key → Fact) :
    evaluate check_e7f25b64f67b_46 f = .opposed ↔ Opposed check_e7f25b64f67b_46 f :=
  opposed_iff _ _
example : probes check_e7f25b64f67b_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第六十八条（节选）　有关国家机关未能在期限内作出配套规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_e7f25b64f67b_68 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_e7f25b64f67b_68 (f : Key → Fact) :
    evaluate check_e7f25b64f67b_68 f = .opposed ↔ Opposed check_e7f25b64f67b_68 f :=
  opposed_iff _ _
example : probes check_e7f25b64f67b_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第二十六条（节选）　需要利用恐龙化石到境外进行科学研究、科学普及、文化交流和宣传教育等活动的，应当按照国家有关规定办理相关手续。
条件义务
-/
def check_ba3344b437b2_26 : Clause := .duty "需要利用恐龙化石到境外进行科学研究、科学普及、文化交流和宣传教育等活动的" "" "按照国家有关规定办理相关手续"
theorem rule_ba3344b437b2_26 (f : Key → Fact) :
    evaluate check_ba3344b437b2_26 f = .opposed ↔ Opposed check_ba3344b437b2_26 f :=
  opposed_iff _ _
example : probes check_ba3344b437b2_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第二十七条（节选）　有关部门应当及时受理，并对投诉人、举报人的个人信息予以保密。
并列义务
-/
def check_d4e6b0b673cf_27 : Clause := .both "有关部门" "及时受理" "对投诉人、举报人的个人信息予以保密"
theorem rule_d4e6b0b673cf_27 (f : Key → Fact) :
    evaluate check_d4e6b0b673cf_27 f = .opposed ↔ Opposed check_d4e6b0b673cf_27 f :=
  opposed_iff _ _
example : probes check_d4e6b0b673cf_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第十三条（节选）　电网建设需要征收房屋、临时用地的，供电企业应当依法申请办理相关手续。
条件义务
-/
def check_b7c49c099cb0_13 : Clause := .duty "电网建设需要征收房屋、临时用地的" "供电企业" "依法申请办理相关手续"
theorem rule_b7c49c099cb0_13 (f : Key → Fact) :
    evaluate check_b7c49c099cb0_13 f = .opposed ↔ Opposed check_b7c49c099cb0_13 f :=
  opposed_iff _ _
example : probes check_b7c49c099cb0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第二十一条（节选）　充电设施建设运营企业应当确保充电设施符合用电、消防、防雷等安全标准，并按照规定配备消防设施器材、雷电防护装置。
并列义务
-/
def check_b7c49c099cb0_21 : Clause := .both "充电设施建设运营企业" "确保充电设施符合用电、消防、防雷等安全标准" "按照规定配备消防设施器材、雷电防护装置"
theorem rule_b7c49c099cb0_21 (f : Key → Fact) :
    evaluate check_b7c49c099cb0_21 f = .opposed ↔ Opposed check_b7c49c099cb0_21 f :=
  opposed_iff _ _
example : probes check_b7c49c099cb0_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第二十三条（节选）　因事故造成重要电力用户供电中断并且启动自备应急电源无效的，供电企业应当提供必要的支援。
条件义务
-/
def check_b7c49c099cb0_23 : Clause := .duty "因事故造成重要电力用户供电中断并且启动自备应急电源无效的" "供电企业" "提供必要的支援"
theorem rule_b7c49c099cb0_23 (f : Key → Fact) :
    evaluate check_b7c49c099cb0_23 f = .opposed ↔ Opposed check_b7c49c099cb0_23 f :=
  opposed_iff _ _
example : probes check_b7c49c099cb0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第二十九条（节选）　供电企业发现施工作业、山火、树障、异物悬挂等安全隐患可能危及供电设施安全的，应当采取必要的临时防护措施。
条件义务
-/
def check_b7c49c099cb0_29 : Clause := .duty "供电企业发现施工作业、山火、树障、异物悬挂等安全隐患可能危及供电设施安全的" "" "采取必要的临时防护措施"
theorem rule_b7c49c099cb0_29 (f : Key → Fact) :
    evaluate check_b7c49c099cb0_29 f = .opposed ↔ Opposed check_b7c49c099cb0_29 f :=
  opposed_iff _ _
example : probes check_b7c49c099cb0_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第二十八条（节选）　对革命旧址实施维护、抢险加固、修缮、保护性设施建设等保护工程的，应当遵循不改变原状、不破坏历史风貌、最小干预的原则。
条件义务
-/
def check_3639ae57cd04_28 : Clause := .duty "对革命旧址实施维护、抢险加固、修缮、保护性设施建设等保护工程的" "" "遵循不改变原状、不破坏历史风貌、最小干预的原则"
theorem rule_3639ae57cd04_28 (f : Key → Fact) :
    evaluate check_3639ae57cd04_28 f = .opposed ↔ Opposed check_3639ae57cd04_28 f :=
  opposed_iff _ _
example : probes check_3639ae57cd04_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第二十九条（节选）　革命旧址全部损毁或者灭失的，应当实施遗址保护。
条件义务
-/
def check_3639ae57cd04_29 : Clause := .duty "革命旧址全部损毁或者灭失的" "" "实施遗址保护"
theorem rule_3639ae57cd04_29 (f : Key → Fact) :
    evaluate check_3639ae57cd04_29 f = .opposed ↔ Opposed check_3639ae57cd04_29 f :=
  opposed_iff _ _
example : probes check_3639ae57cd04_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
