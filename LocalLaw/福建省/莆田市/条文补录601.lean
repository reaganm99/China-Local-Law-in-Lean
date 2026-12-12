import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第十一条（节选）　任何单位和个人不得损毁、涂改、擅自移动警示标志、地理界标，不得侵占、破坏隔离防护、视频监控、监测预警等设施。
两项禁止
-/
def check_e06f906e2bcf_11 : Branch := ⟨.bb, "", "任何单位和个人", "损毁、涂改、擅自移动警示标志、地理界标", "侵占、破坏隔离防护、视频监控、监测预警等设施"⟩
theorem rule_e06f906e2bcf_11 (e) :
    evaluate check_e06f906e2bcf_11 e = .opposed ↔ Violated check_e06f906e2bcf_11 e :=
  conflict_iff _ _
example : tests check_e06f906e2bcf_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第三十四条（节选）　市生态环境、水行政等主管部门发现一级保护区水质未达到规定标准的，应当及时向库长报告；
分句条件义务
-/
def check_e06f906e2bcf_34 : Branch := ⟨.d, "市生态环境、水行政等主管部门发现一级保护区水质未达到规定标准的", "", "及时向库长报告", ""⟩
theorem rule_e06f906e2bcf_34 (e) :
    evaluate check_e06f906e2bcf_34 e = .opposed ↔ Violated check_e06f906e2bcf_34 e :=
  conflict_iff _ _
example : tests check_e06f906e2bcf_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第三十九条（节选）　对不属于本部门职责范围的，应当及时移交有关部门。
分句条件义务
-/
def check_e06f906e2bcf_39 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交有关部门", ""⟩
theorem rule_e06f906e2bcf_39 (e) :
    evaluate check_e06f906e2bcf_39 e = .opposed ↔ Violated check_e06f906e2bcf_39 e :=
  conflict_iff _ _
example : tests check_e06f906e2bcf_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第四十二条（节选）　不能恢复原状的，应当赔偿损失。
分句条件义务
-/
def check_e06f906e2bcf_42 : Branch := ⟨.d, "不能恢复原状的", "", "赔偿损失", ""⟩
theorem rule_e06f906e2bcf_42 (e) :
    evaluate check_e06f906e2bcf_42 e = .opposed ↔ Violated check_e06f906e2bcf_42 e :=
  conflict_iff _ _
example : tests check_e06f906e2bcf_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第二十三条（节选）　委托开发建设单位配建中小学校、幼儿园的，市、县（区）城乡规划主管部门应当将配建中小学校、幼儿园的用地面积、建筑面积等指标纳入建设用地规划条件，作为国有土地使用权出让公告内容。
分句条件义务
-/
def check_cd641ea89486_23 : Branch := ⟨.d, "委托开发建设单位配建中小学校、幼儿园的", "市、县（区）城乡规划主管部门", "将配建中小学校、幼儿园的用地面积、建筑面积等指标纳入建设用地规划条件，作为国有土地使用权出让公告内容", ""⟩
theorem rule_cd641ea89486_23 (e) :
    evaluate check_cd641ea89486_23 e = .opposed ↔ Violated check_cd641ea89486_23 e :=
  conflict_iff _ _
example : tests check_cd641ea89486_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第二十八条（节选）　捐资兴建的学校确需拆除或者改变用途的，应当按照有关规定征求捐赠人的意见，并保留捐赠人的捐赠名誉。
条件下的两项义务
-/
def check_cd641ea89486_28 : Branch := ⟨.dd, "捐资兴建的学校确需拆除或者改变用途的", "", "按照有关规定征求捐赠人的意见", "保留捐赠人的捐赠名誉"⟩
theorem rule_cd641ea89486_28 (e) :
    evaluate check_cd641ea89486_28 e = .opposed ↔ Violated check_cd641ea89486_28 e :=
  conflict_iff _ _
example : tests check_cd641ea89486_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第三十条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议；
分句条件义务
-/
def check_2653133ec44d_30 : Branch := ⟨.d, "常务委员会会议审议法规案时", "", "邀请有关的市人民代表大会代表列席会议", ""⟩
theorem rule_2653133ec44d_30 (e) :
    evaluate check_2653133ec44d_30 e = .opposed ↔ Violated check_2653133ec44d_30 e :=
  conflict_iff _ _
example : tests check_2653133ec44d_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第六十二条（节选）　审议意见建议修改、废止地方性法规的，专门委员会、常务委员会有关工作机构应当会同市人民政府有关部门研究；
分句条件义务
-/
def check_2653133ec44d_62 : Branch := ⟨.d, "审议意见建议修改、废止地方性法规的", "专门委员会、常务委员会有关工作机构", "会同市人民政府有关部门研究", ""⟩
theorem rule_2653133ec44d_62 (e) :
    evaluate check_2653133ec44d_62 e = .opposed ↔ Violated check_2653133ec44d_62 e :=
  conflict_iff _ _
example : tests check_2653133ec44d_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市分级诊疗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783
原文节选
第二十一条（节选）　有关部门接到投诉、举报后，应当依法核实、处理、答复。
分句条件义务
-/
def check_ead69f0e87cd_21 : Branch := ⟨.d, "有关部门接到投诉、举报后", "", "依法核实、处理、答复", ""⟩
theorem rule_ead69f0e87cd_21 (e) :
    evaluate check_ead69f0e87cd_21 e = .opposed ↔ Violated check_ead69f0e87cd_21 e :=
  conflict_iff _ _
example : tests check_ead69f0e87cd_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第十条（节选）　历史文化名城、街区、名镇、名村等保护规划涉及空间管控要求的，应当纳入同级国土空间规划，并入国土空间基础信息平台统一管理。
条件下的两项义务
-/
def check_13d559671429_10 : Branch := ⟨.dd, "历史文化名城、街区、名镇、名村等保护规划涉及空间管控要求的", "", "纳入同级国土空间规划", "入国土空间基础信息平台统一管理"⟩
theorem rule_13d559671429_10 (e) :
    evaluate check_13d559671429_10 e = .opposed ↔ Violated check_13d559671429_10 e :=
  conflict_iff _ _
example : tests check_13d559671429_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第十七条（节选）　单位和个人应当将装饰装修房屋产生的建筑垃圾单独运送、投放到指定场所，不得随意倾倒、抛撒、堆放或者混入生活垃圾。
义务与禁止
-/
def check_eed03bb2e2ef_17 : Branch := ⟨.db, "", "单位和个人", "将装饰装修房屋产生的建筑垃圾单独运送、投放到指定场所", "随意倾倒、抛撒、堆放或者混入生活垃圾"⟩
theorem rule_eed03bb2e2ef_17 (e) :
    evaluate check_eed03bb2e2ef_17 e = .opposed ↔ Violated check_eed03bb2e2ef_17 e :=
  conflict_iff _ _
example : tests check_eed03bb2e2ef_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第二十二条（节选）　责任人没有能力疏通、清理的，应当委托环境卫生作业单位疏通、清理，并依照公布的合法收费标准支付费用。
条件下的两项义务
-/
def check_eed03bb2e2ef_22 : Branch := ⟨.dd, "责任人没有能力疏通、清理的", "", "委托环境卫生作业单位疏通、清理", "依照公布的合法收费标准支付费用"⟩
theorem rule_eed03bb2e2ef_22 (e) :
    evaluate check_eed03bb2e2ef_22 e = .opposed ↔ Violated check_eed03bb2e2ef_22 e :=
  conflict_iff _ _
example : tests check_eed03bb2e2ef_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第二十七条（节选）　确需改变的，应当按照原审批程序修改专项规划，并安排符合周边环境要求和服务半径范围的有效面积土地予以调整。
条件下的两项义务
-/
def check_eed03bb2e2ef_27 : Branch := ⟨.dd, "确需改变的", "", "按照原审批程序修改专项规划", "安排符合周边环境要求和服务半径范围的有效面积土地予以调整"⟩
theorem rule_eed03bb2e2ef_27 (e) :
    evaluate check_eed03bb2e2ef_27 e = .opposed ↔ Violated check_eed03bb2e2ef_27 e :=
  conflict_iff _ _
example : tests check_eed03bb2e2ef_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第八条（节选）　确需调整城市绿线或者变更用地性质的，自然资源主管部门应当征求园林绿化主管部门的意见，并按照法定的条件和程序调整详细规划。
条件下的两项义务
-/
def check_11ff289ebeb2_8 : Branch := ⟨.dd, "确需调整城市绿线或者变更用地性质的", "自然资源主管部门", "征求园林绿化主管部门的意见", "按照法定的条件和程序调整详细规划"⟩
theorem rule_11ff289ebeb2_8 (e) :
    evaluate check_11ff289ebeb2_8 e = .opposed ↔ Violated check_11ff289ebeb2_8 e :=
  conflict_iff _ _
example : tests check_11ff289ebeb2_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第十五条（节选）　未达到要求的，不得核发建设工程规划许可证。
分句条件禁止
-/
def check_11ff289ebeb2_15 : Branch := ⟨.b, "未达到要求的", "", "核发建设工程规划许可证", ""⟩
theorem rule_11ff289ebeb2_15 (e) :
    evaluate check_11ff289ebeb2_15 e = .opposed ↔ Violated check_11ff289ebeb2_15 e :=
  conflict_iff _ _
example : tests check_11ff289ebeb2_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第十六条（节选）　园林绿化工程竣工验收合格后，建设单位应当在约定的施工养护期届满前，向管护责任单位（人）申请办理移交手续。
分句条件义务
-/
def check_11ff289ebeb2_16 : Branch := ⟨.d, "园林绿化工程竣工验收合格后", "建设单位", "在约定的施工养护期届满前，向管护责任单位（人）申请办理移交手续", ""⟩
theorem rule_11ff289ebeb2_16 (e) :
    evaluate check_11ff289ebeb2_16 e = .opposed ↔ Violated check_11ff289ebeb2_16 e :=
  conflict_iff _ _
example : tests check_11ff289ebeb2_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第十六条（节选）　需要改变山体原貌的，应当经市人民政府同意，并报市人民代表大会常务委员会备案。
条件下的两项义务
-/
def check_d4e72af1d765_16 : Branch := ⟨.dd, "需要改变山体原貌的", "", "经市人民政府同意", "报市人民代表大会常务委员会备案"⟩
theorem rule_d4e72af1d765_16 (e) :
    evaluate check_d4e72af1d765_16 e = .opposed ↔ Violated check_d4e72af1d765_16 e :=
  conflict_iff _ _
example : tests check_d4e72af1d765_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第三十九条（节选）　投诉、举报内容明确具体的，有关部门应当依法及时处理，告知投诉人、举报人处理结果；
分句条件义务
-/
def check_cbbd90c03a4a_39 : Branch := ⟨.d, "投诉、举报内容明确具体的", "有关部门", "依法及时处理，告知投诉人、举报人处理结果", ""⟩
theorem rule_cbbd90c03a4a_39 (e) :
    evaluate check_cbbd90c03a4a_39 e = .opposed ↔ Violated check_cbbd90c03a4a_39 e :=
  conflict_iff _ _
example : tests check_cbbd90c03a4a_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
