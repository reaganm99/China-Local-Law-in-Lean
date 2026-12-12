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

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第十九条（节选）　涉及市人民政府及其有关部门、市监察委员会、市中级人民法院、市人民检察院时，有关的负责人应当到会汇报情况、回答问题。
分句条件义务
-/
def check_bbf407120c28_19 : Branch := ⟨.d, "涉及市人民政府及其有关部门、市监察委员会、市中级人民法院、市人民检察院时", "有关的负责人", "到会汇报情况、回答问题", ""⟩
theorem rule_bbf407120c28_19 (e) :
    evaluate check_bbf407120c28_19 e = .opposed ↔ Violated check_bbf407120c28_19 e :=
  conflict_iff _ _
example : tests check_bbf407120c28_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第五十三条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_bbf407120c28_53 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_bbf407120c28_53 (e) :
    evaluate check_bbf407120c28_53 e = .opposed ↔ Violated check_bbf407120c28_53 e :=
  conflict_iff _ _
example : tests check_bbf407120c28_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第十二条（节选）　出租人、承租人不得擅自改变房屋建筑主体和承重结构，不得擅自超过设计标准或者规范增加房屋楼面、屋面荷载。
两项禁止
-/
def check_f4fe4f2bf951_12 : Branch := ⟨.bb, "", "出租人、承租人", "擅自改变房屋建筑主体和承重结构", "擅自超过设计标准或者规范增加房屋楼面、屋面荷载"⟩
theorem rule_f4fe4f2bf951_12 (e) :
    evaluate check_f4fe4f2bf951_12 e = .opposed ↔ Violated check_f4fe4f2bf951_12 e :=
  conflict_iff _ _
example : tests check_f4fe4f2bf951_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第二十九条（节选）　出租人、承租人不予配合的，应当依法及时采取措施，消除隐患。
分句条件义务
-/
def check_f4fe4f2bf951_29 : Branch := ⟨.d, "出租人、承租人不予配合的", "", "依法及时采取措施，消除隐患", ""⟩
theorem rule_f4fe4f2bf951_29 (e) :
    evaluate check_f4fe4f2bf951_29 e = .opposed ↔ Violated check_f4fe4f2bf951_29 e :=
  conflict_iff _ _
example : tests check_f4fe4f2bf951_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第三十三条（节选）　有关部门和单位接到投诉、举报后，应当按照规定及时处理，并反馈处理情况。
条件下的两项义务
-/
def check_f4fe4f2bf951_33 : Branch := ⟨.dd, "有关部门和单位接到投诉、举报后", "", "按照规定及时处理", "反馈处理情况"⟩
theorem rule_f4fe4f2bf951_33 (e) :
    evaluate check_f4fe4f2bf951_33 e = .opposed ↔ Violated check_f4fe4f2bf951_33 e :=
  conflict_iff _ _
example : tests check_f4fe4f2bf951_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第十七条（节选）　涉及其他有关方面事项的，应当征求有关机关和部门的意见。
分句条件义务
-/
def check_50e926db5f3d_17 : Branch := ⟨.d, "涉及其他有关方面事项的", "", "征求有关机关和部门的意见", ""⟩
theorem rule_50e926db5f3d_17 (e) :
    evaluate check_50e926db5f3d_17 e = .opposed ↔ Violated check_50e926db5f3d_17 e :=
  conflict_iff _ _
example : tests check_50e926db5f3d_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第三十四条（节选）　市人民代表大会有关专门委员会审议法规草案时，应当召开全体会议；
分句条件义务
-/
def check_50e926db5f3d_34 : Branch := ⟨.d, "市人民代表大会有关专门委员会审议法规草案时", "", "召开全体会议", ""⟩
theorem rule_50e926db5f3d_34 (e) :
    evaluate check_50e926db5f3d_34 e = .opposed ↔ Violated check_50e926db5f3d_34 e :=
  conflict_iff _ _
example : tests check_50e926db5f3d_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第九条（节选）　任何单位和个人应当尊重市容和环境卫生作业单位及其人员的劳动，不得妨碍、阻挠市容和环境卫生作业人员履行职责。
义务与禁止
-/
def check_c6fdfacb15a4_9 : Branch := ⟨.db, "", "任何单位和个人", "尊重市容和环境卫生作业单位及其人员的劳动", "妨碍、阻挠市容和环境卫生作业人员履行职责"⟩
theorem rule_c6fdfacb15a4_9 (e) :
    evaluate check_c6fdfacb15a4_9 e = .opposed ↔ Violated check_c6fdfacb15a4_9 e :=
  conflict_iff _ _
example : tests check_c6fdfacb15a4_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第二十三条（节选）　因工程建设施工需要迁移、拆除照明亮化设施的，建设单位应当报本级市容和环境卫生主管部门批准，并承担拆迁、还建费用。
条件下的两项义务
-/
def check_c6fdfacb15a4_23 : Branch := ⟨.dd, "因工程建设施工需要迁移、拆除照明亮化设施的", "建设单位", "报本级市容和环境卫生主管部门批准", "承担拆迁、还建费用"⟩
theorem rule_c6fdfacb15a4_23 (e) :
    evaluate check_c6fdfacb15a4_23 e = .opposed ↔ Violated check_c6fdfacb15a4_23 e :=
  conflict_iff _ _
example : tests check_c6fdfacb15a4_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第十七条（节选）　劝阻无效的，应当立即向有关部门报告。
分句条件义务
-/
def check_1a0c1522651b_17 : Branch := ⟨.d, "劝阻无效的", "", "立即向有关部门报告", ""⟩
theorem rule_1a0c1522651b_17 (e) :
    evaluate check_1a0c1522651b_17 e = .opposed ↔ Violated check_1a0c1522651b_17 e :=
  conflict_iff _ _
example : tests check_1a0c1522651b_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第二十七条（节选）　因工作中有失职渎职、违法违纪情形的，林业和草原主管部门应当予以解聘。
分句条件义务
-/
def check_f5e18b26812c_27 : Branch := ⟨.d, "因工作中有失职渎职、违法违纪情形的", "林业和草原主管部门", "予以解聘", ""⟩
theorem rule_f5e18b26812c_27 (e) :
    evaluate check_f5e18b26812c_27 e = .opposed ↔ Violated check_f5e18b26812c_27 e :=
  conflict_iff _ _
example : tests check_f5e18b26812c_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
