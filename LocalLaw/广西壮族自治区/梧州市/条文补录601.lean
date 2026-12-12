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

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第十条（节选）　选用外来植物种类的，应当对其适应性、安全性等进行专项论证并明确相应的技术措施。
分句条件义务
-/
def check_2f3a3e84ee96_10 : Branch := ⟨.d, "选用外来植物种类的", "", "对其适应性、安全性等进行专项论证并明确相应的技术措施", ""⟩
theorem rule_2f3a3e84ee96_10 (e) :
    evaluate check_2f3a3e84ee96_10 e = .opposed ↔ Violated check_2f3a3e84ee96_10 e :=
  conflict_iff _ _
example : tests check_2f3a3e84ee96_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第二十一条（节选）　设计方案和施工图需作重大修改的，应当按照原审批程序报批，并不得减少绿地率指标和降低绿化工程品质。
条件下的义务与禁止
-/
def check_2f3a3e84ee96_21 : Branch := ⟨.db, "设计方案和施工图需作重大修改的", "", "按照原审批程序报批", "减少绿地率指标和降低绿化工程品质"⟩
theorem rule_2f3a3e84ee96_21 (e) :
    evaluate check_2f3a3e84ee96_21 e = .opposed ↔ Violated check_2f3a3e84ee96_21 e :=
  conflict_iff _ _
example : tests check_2f3a3e84ee96_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第二十二条（节选）　影响城市绿化的，建设单位应当在设计、施工前，会同城市绿化行政主管部门或者管理养护责任人确定保护措施。
分句条件义务
-/
def check_2f3a3e84ee96_22 : Branch := ⟨.d, "影响城市绿化的", "建设单位", "在设计、施工前，会同城市绿化行政主管部门或者管理养护责任人确定保护措施", ""⟩
theorem rule_2f3a3e84ee96_22 (e) :
    evaluate check_2f3a3e84ee96_22 e = .opposed ↔ Violated check_2f3a3e84ee96_22 e :=
  conflict_iff _ _
example : tests check_2f3a3e84ee96_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第二十六条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_2f3a3e84ee96_26 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_2f3a3e84ee96_26 (e) :
    evaluate check_2f3a3e84ee96_26 e = .opposed ↔ Violated check_2f3a3e84ee96_26 e :=
  conflict_iff _ _
example : tests check_2f3a3e84ee96_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第二十九条（节选）　需要进行截断树木主枝、主干等重度修剪的，管理养护责任人应当制定修剪方案报城市绿化行政主管部门，并在城市绿化行政主管部门的指导下实施修剪。
条件下的两项义务
-/
def check_2f3a3e84ee96_29 : Branch := ⟨.dd, "需要进行截断树木主枝、主干等重度修剪的", "管理养护责任人", "制定修剪方案报城市绿化行政主管部门", "在城市绿化行政主管部门的指导下实施修剪"⟩
theorem rule_2f3a3e84ee96_29 (e) :
    evaluate check_2f3a3e84ee96_29 e = .opposed ↔ Violated check_2f3a3e84ee96_29 e :=
  conflict_iff _ _
example : tests check_2f3a3e84ee96_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第十二条（节选）　停车场建设单位应当按照停车场的设计方案组织施工，不得擅自变更；
义务与禁止
-/
def check_7425016024ba_12 : Branch := ⟨.db, "", "停车场建设单位", "按照停车场的设计方案组织施工", "擅自变更"⟩
theorem rule_7425016024ba_12 (e) :
    evaluate check_7425016024ba_12 e = .opposed ↔ Violated check_7425016024ba_12 e :=
  conflict_iff _ _
example : tests check_7425016024ba_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第二十六条（节选）　举行重大活动或者发生突发性公共事件时，道路停车泊位经营者应当按照市公安机关交通管理部门的要求，暂停道路停车泊位的经营。
分句条件义务
-/
def check_7425016024ba_26 : Branch := ⟨.d, "举行重大活动或者发生突发性公共事件时", "道路停车泊位经营者", "按照市公安机关交通管理部门的要求，暂停道路停车泊位的经营", ""⟩
theorem rule_7425016024ba_26 (e) :
    evaluate check_7425016024ba_26 e = .opposed ↔ Violated check_7425016024ba_26 e :=
  conflict_iff _ _
example : tests check_7425016024ba_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第三十八条（节选）　未经验收或者验收不合格的，不得交付使用。
分句条件禁止
-/
def check_51a243f639ad_38 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_51a243f639ad_38 (e) :
    evaluate check_51a243f639ad_38 e = .opposed ↔ Violated check_51a243f639ad_38 e :=
  conflict_iff _ _
example : tests check_51a243f639ad_38 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第十七条（节选）　产生或者贮存宝石加工固体废物的单位、个人以及收集运输单位应当采取防扬散、防流失、防渗漏或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物。
义务与禁止
-/
def check_eced47e0f1b6_17 : Branch := ⟨.db, "", "产生或者贮存宝石加工固体废物的单位、个人以及收集运输单位", "采取防扬散、防流失、防渗漏或者其他防止污染环境的措施", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物"⟩
theorem rule_eced47e0f1b6_17 (e) :
    evaluate check_eced47e0f1b6_17 e = .opposed ↔ Violated check_eced47e0f1b6_17 e :=
  conflict_iff _ _
example : tests check_eced47e0f1b6_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文节选
第十条（节选）　不听劝阻的，应当及时向公安机关报告。
分句条件义务
-/
def check_01eec95bb12e_10 : Branch := ⟨.d, "不听劝阻的", "", "及时向公安机关报告", ""⟩
theorem rule_01eec95bb12e_10 (e) :
    evaluate check_01eec95bb12e_10 e = .opposed ↔ Violated check_01eec95bb12e_10 e :=
  conflict_iff _ _
example : tests check_01eec95bb12e_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文节选
第十二条（节选）　重大节庆活动需要举办焰火晚会或者焰火燃放活动的，主办单位应当按照分级管理的规定，依法向公安机关提出申请。
分句条件义务
-/
def check_01eec95bb12e_12 : Branch := ⟨.d, "重大节庆活动需要举办焰火晚会或者焰火燃放活动的", "主办单位", "按照分级管理的规定，依法向公安机关提出申请", ""⟩
theorem rule_01eec95bb12e_12 (e) :
    evaluate check_01eec95bb12e_12 e = .opposed ↔ Violated check_01eec95bb12e_12 e :=
  conflict_iff _ _
example : tests check_01eec95bb12e_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第十七条（节选）　不能按时提出的，应当书面向主任会议说明理由。
分句条件义务
-/
def check_611093d40eb6_17 : Branch := ⟨.d, "不能按时提出的", "", "书面向主任会议说明理由", ""⟩
theorem rule_611093d40eb6_17 (e) :
    evaluate check_611093d40eb6_17 e = .opposed ↔ Violated check_611093d40eb6_17 e :=
  conflict_iff _ _
example : tests check_611093d40eb6_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第十七条（节选）　发生突发事件造成或者可能造成红色文化遗存重大损失时，保护责任人应当立即采取保护措施，并及时向所在地人民政府报告。
条件下的两项义务
-/
def check_63389f3fca5b_17 : Branch := ⟨.dd, "发生突发事件造成或者可能造成红色文化遗存重大损失时", "保护责任人", "立即采取保护措施", "及时向所在地人民政府报告"⟩
theorem rule_63389f3fca5b_17 (e) :
    evaluate check_63389f3fca5b_17 e = .opposed ↔ Violated check_63389f3fca5b_17 e :=
  conflict_iff _ _
example : tests check_63389f3fca5b_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文节选
第六条（节选）　市人民政府市容和环境卫生行政主管部门会同有关部门编制环境卫生专项规划时，应当将餐厨垃圾管理内容纳入其中，统筹安排餐厨垃圾收集、运输、处置设施的布局、用地和规模。
分句条件义务
-/
def check_5656dd855527_6 : Branch := ⟨.d, "市人民政府市容和环境卫生行政主管部门会同有关部门编制环境卫生专项规划时", "", "将餐厨垃圾管理内容纳入其中，统筹安排餐厨垃圾收集、运输、处置设施的布局、用地和规模", ""⟩
theorem rule_5656dd855527_6 (e) :
    evaluate check_5656dd855527_6 e = .opposed ↔ Violated check_5656dd855527_6 e :=
  conflict_iff _ _
example : tests check_5656dd855527_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
