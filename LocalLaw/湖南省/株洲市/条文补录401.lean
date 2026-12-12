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

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第十九条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ed2baa808c77_19 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_ed2baa808c77_19 (f : Key → Fact) :
    evaluate check_ed2baa808c77_19 f = .opposed ↔ Opposed check_ed2baa808c77_19 f :=
  opposed_iff _ _
example : probes check_ed2baa808c77_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第二十六条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_ed2baa808c77_26 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_ed2baa808c77_26 (f : Key → Fact) :
    evaluate check_ed2baa808c77_26 f = .opposed ↔ Opposed check_ed2baa808c77_26 f :=
  opposed_iff _ _
example : probes check_ed2baa808c77_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第三十三条（节选）　地方性法规起草中涉及执法主体之间职责界限或者对一些主要内容存在较大分歧意见的，应当在地方性法规草案中对相关问题作出明确规定。
条件义务
-/
def check_ed2baa808c77_33 : Clause := .duty "地方性法规起草中涉及执法主体之间职责界限或者对一些主要内容存在较大分歧意见的" "" "在地方性法规草案中对相关问题作出明确规定"
theorem rule_ed2baa808c77_33 (f : Key → Fact) :
    evaluate check_ed2baa808c77_33 f = .opposed ↔ Opposed check_ed2baa808c77_33 f :=
  opposed_iff _ _
example : probes check_ed2baa808c77_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第四十条（节选）　有关国家机关未能在期限内作出配套规定的，应当及时向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_ed2baa808c77_40 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "及时向市人民代表大会常务委员会说明情况"
theorem rule_ed2baa808c77_40 (f : Key → Fact) :
    evaluate check_ed2baa808c77_40 f = .opposed ↔ Opposed check_ed2baa808c77_40 f :=
  opposed_iff _ _
example : probes check_ed2baa808c77_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文节选
第九条（节选）　新建、改建、扩建的建设项目需要配套建设公共安全视频图像信息系统的，应当将公共安全视频图像信息系统与项目主体工程同步设计、同步施工、同步验收、同步使用。
条件义务
-/
def check_47f443314003_9 : Clause := .duty "新建、改建、扩建的建设项目需要配套建设公共安全视频图像信息系统的" "" "将公共安全视频图像信息系统与项目主体工程同步设计、同步施工、同步验收、同步使用"
theorem rule_47f443314003_9 (f : Key → Fact) :
    evaluate check_47f443314003_9 f = .opposed ↔ Opposed check_47f443314003_9 f :=
  opposed_iff _ _
example : probes check_47f443314003_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第十四条（节选）　有旧宅基地的村民申请移址新建住宅的，应当退出旧宅基地。
条件义务
-/
def check_ae0edef0af31_14 : Clause := .duty "有旧宅基地的村民申请移址新建住宅的" "" "退出旧宅基地"
theorem rule_ae0edef0af31_14 (f : Key → Fact) :
    evaluate check_ae0edef0af31_14 f = .opposed ↔ Opposed check_ae0edef0af31_14 f :=
  opposed_iff _ _
example : probes check_ae0edef0af31_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第七条（节选）　确需修改的，应当依照原编制批准程序进行。
条件义务
-/
def check_28ac0bec9152_7 : Clause := .duty "确需修改的" "" "依照原编制批准程序进行"
theorem rule_28ac0bec9152_7 (f : Key → Fact) :
    evaluate check_28ac0bec9152_7 f = .opposed ↔ Opposed check_28ac0bec9152_7 f :=
  opposed_iff _ _
example : probes check_28ac0bec9152_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第二十二条（节选）　建设项目影响古树名木正常生长的，建设单位应当采取避让措施。
条件义务
-/
def check_28ac0bec9152_22 : Clause := .duty "建设项目影响古树名木正常生长的" "建设单位" "采取避让措施"
theorem rule_28ac0bec9152_22 (f : Key → Fact) :
    evaluate check_28ac0bec9152_22 f = .opposed ↔ Opposed check_28ac0bec9152_22 f :=
  opposed_iff _ _
example : probes check_28ac0bec9152_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第三十二条（节选）　临时停车的，不得妨碍其他车辆和行人通行。
条件禁止
-/
def check_28ac0bec9152_32 : Clause := .ban "临时停车的" "" "妨碍其他车辆和行人通行"
theorem rule_28ac0bec9152_32 (f : Key → Fact) :
    evaluate check_28ac0bec9152_32 f = .opposed ↔ Opposed check_28ac0bec9152_32 f :=
  opposed_iff _ _
example : probes check_28ac0bec9152_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第三十三条（节选）　使用道路临时停车收费泊位停放的，应当及时、足额缴纳停车费。
条件义务
-/
def check_28ac0bec9152_33 : Clause := .duty "使用道路临时停车收费泊位停放的" "" "及时、足额缴纳停车费"
theorem rule_28ac0bec9152_33 (f : Key → Fact) :
    evaluate check_28ac0bec9152_33 f = .opposed ↔ Opposed check_28ac0bec9152_33 f :=
  opposed_iff _ _
example : probes check_28ac0bec9152_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第二十八条（节选）　价值特别突出的，应当申报省级或者全国重点文物保护单位。
条件义务
-/
def check_3914d4ff0e53_28 : Clause := .duty "价值特别突出的" "" "申报省级或者全国重点文物保护单位"
theorem rule_3914d4ff0e53_28 (f : Key → Fact) :
    evaluate check_3914d4ff0e53_28 f = .opposed ↔ Opposed check_3914d4ff0e53_28 f :=
  opposed_iff _ _
example : probes check_3914d4ff0e53_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第十二条（节选）　因劝阻、制止不文明行为导致其本人或者家庭生活困难的，应当给予帮扶。
条件义务
-/
def check_f4e8343e0238_12 : Clause := .duty "因劝阻、制止不文明行为导致其本人或者家庭生活困难的" "" "给予帮扶"
theorem rule_f4e8343e0238_12 (f : Key → Fact) :
    evaluate check_f4e8343e0238_12 f = .opposed ↔ Opposed check_f4e8343e0238_12 f :=
  opposed_iff _ _
example : probes check_f4e8343e0238_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第十二条（节选）　建设项目竣工验收合格的，建设单位应当将海绵城市设施以及相关资料移交运行维护主体。
条件义务
-/
def check_7d8ce92a3769_12 : Clause := .duty "建设项目竣工验收合格的" "建设单位" "将海绵城市设施以及相关资料移交运行维护主体"
theorem rule_7d8ce92a3769_12 (f : Key → Fact) :
    evaluate check_7d8ce92a3769_12 f = .opposed ↔ Opposed check_7d8ce92a3769_12 f :=
  opposed_iff _ _
example : probes check_7d8ce92a3769_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第十一条（节选）　新建、扩建畜禽养殖场所需要使用林地的，应当依法办理林地使用审核、审批许可。
条件义务
-/
def check_824367abfa9d_11 : Clause := .duty "新建、扩建畜禽养殖场所需要使用林地的" "" "依法办理林地使用审核、审批许可"
theorem rule_824367abfa9d_11 (f : Key → Fact) :
    evaluate check_824367abfa9d_11 f = .opposed ↔ Opposed check_824367abfa9d_11 f :=
  opposed_iff _ _
example : probes check_824367abfa9d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第十三条（节选）　未取得排污许可证的，不得排放污染物。
条件禁止
-/
def check_824367abfa9d_13 : Clause := .ban "未取得排污许可证的" "" "排放污染物"
theorem rule_824367abfa9d_13 (f : Key → Fact) :
    evaluate check_824367abfa9d_13 f = .opposed ↔ Opposed check_824367abfa9d_13 f :=
  opposed_iff _ _
example : probes check_824367abfa9d_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第十五条（节选）　市生态环境主管部门应当提供环保台账的格式文本，并对乡镇人民政府、街道办事处和村（居）民委员会建立环保台账进行指导。
并列义务
-/
def check_824367abfa9d_15 : Clause := .both "市生态环境主管部门" "提供环保台账的格式文本" "对乡镇人民政府、街道办事处和村（居）民委员会建立环保台账进行指导"
theorem rule_824367abfa9d_15 (f : Key → Fact) :
    evaluate check_824367abfa9d_15 f = .opposed ↔ Opposed check_824367abfa9d_15 f :=
  opposed_iff _ _
example : probes check_824367abfa9d_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
