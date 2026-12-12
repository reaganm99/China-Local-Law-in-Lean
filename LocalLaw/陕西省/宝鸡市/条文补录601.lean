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

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第二十一条（节选）　需要征求其意见的，有关单位应当及时回复。
分句条件义务
-/
def check_f87f02e04862_21 : Branch := ⟨.d, "需要征求其意见的", "有关单位", "及时回复", ""⟩
theorem rule_f87f02e04862_21 (e) :
    evaluate check_f87f02e04862_21 e = .opposed ↔ Violated check_f87f02e04862_21 e :=
  conflict_iff _ _
example : tests check_f87f02e04862_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第二十七条（节选）　每年一月底前，制定机关应当将上一年度制定、修改和废止的规范性文件目录，报送市人大常委会办公室。
分句条件义务
-/
def check_f87f02e04862_27 : Branch := ⟨.d, "每年一月底前", "制定机关", "将上一年度制定、修改和废止的规范性文件目录，报送市人大常委会办公室", ""⟩
theorem rule_f87f02e04862_27 (e) :
    evaluate check_f87f02e04862_27 e = .opposed ↔ Violated check_f87f02e04862_27 e :=
  conflict_iff _ _
example : tests check_f87f02e04862_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第十七条（节选）　在周原遗址建设控制地带内进行工程建设前，应当进行考古勘探、环境影响评价和文物影响评估，并依法履行报批手续。
条件下的两项义务
-/
def check_9abb529e6cd5_17 : Branch := ⟨.dd, "在周原遗址建设控制地带内进行工程建设前", "", "进行考古勘探、环境影响评价和文物影响评估", "依法履行报批手续"⟩
theorem rule_9abb529e6cd5_17 (e) :
    evaluate check_9abb529e6cd5_17 e = .opposed ↔ Violated check_9abb529e6cd5_17 e :=
  conflict_iff _ _
example : tests check_9abb529e6cd5_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第三十五条（节选）　利用城市公共交通车辆或者设施设备设置广告的，应当遵守有关广告管理的法律法规，不得影响城市公共交通运营安全。
条件下的义务与禁止
-/
def check_9eb9a0c108b6_35 : Branch := ⟨.db, "利用城市公共交通车辆或者设施设备设置广告的", "", "遵守有关广告管理的法律法规", "影响城市公共交通运营安全"⟩
theorem rule_9eb9a0c108b6_35 (e) :
    evaluate check_9eb9a0c108b6_35 e = .opposed ↔ Violated check_9eb9a0c108b6_35 e :=
  conflict_iff _ _
example : tests check_9eb9a0c108b6_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第十八条（节选）　市、县（区）人民政府每年在向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告大气环境质量限期达标规划执行情况，并向社会公开。
条件下的两项义务
-/
def check_0af3265117b0_18 : Branch := ⟨.dd, "市、县（区）人民政府每年在向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "报告大气环境质量限期达标规划执行情况", "向社会公开"⟩
theorem rule_0af3265117b0_18 (e) :
    evaluate check_0af3265117b0_18 e = .opposed ↔ Violated check_0af3265117b0_18 e :=
  conflict_iff _ _
example : tests check_0af3265117b0_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第二十三条（节选）　不符合大气污染防治标准或者要求的，不得生产、进口、销售或者使用。
分句条件禁止
-/
def check_0af3265117b0_23 : Branch := ⟨.b, "不符合大气污染防治标准或者要求的", "", "生产、进口、销售或者使用", ""⟩
theorem rule_0af3265117b0_23 (e) :
    evaluate check_0af3265117b0_23 e = .opposed ↔ Violated check_0af3265117b0_23 e :=
  conflict_iff _ _
example : tests check_0af3265117b0_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第三十条（节选）　在用机动车、非道路移动机械等排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_0af3265117b0_30 : Branch := ⟨.d, "在用机动车、非道路移动机械等排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_0af3265117b0_30 (e) :
    evaluate check_0af3265117b0_30 e = .opposed ↔ Violated check_0af3265117b0_30 e :=
  conflict_iff _ _
example : tests check_0af3265117b0_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第十四条（节选）　涉及历史文化名城、名镇、名村、街区的，应当执行有关法律、法规的规定，并协调好物质文化遗产保护与非物质文化遗产保护的关系。
条件下的两项义务
-/
def check_9ccd462ab41d_14 : Branch := ⟨.dd, "涉及历史文化名城、名镇、名村、街区的", "", "执行有关法律、法规的规定", "协调好物质文化遗产保护与非物质文化遗产保护的关系"⟩
theorem rule_9ccd462ab41d_14 (e) :
    evaluate check_9ccd462ab41d_14 e = .opposed ↔ Violated check_9ccd462ab41d_14 e :=
  conflict_iff _ _
example : tests check_9ccd462ab41d_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第二十一条（节选）　在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_5fac70c1f092_21 : Branch := ⟨.d, "在饮用水水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_5fac70c1f092_21 (e) :
    evaluate check_5fac70c1f092_21 e = .opposed ↔ Violated check_5fac70c1f092_21 e :=
  conflict_iff _ _
example : tests check_5fac70c1f092_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
