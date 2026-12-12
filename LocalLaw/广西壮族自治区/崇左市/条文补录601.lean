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

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第十五条（节选）　负有行政检查职责的监管部门实施行政检查的，应当编制年度行政检查计划，并报同级司法行政部门；
条件下的两项义务
-/
def check_cca7a7a95ac1_15 : Branch := ⟨.dd, "负有行政检查职责的监管部门实施行政检查的", "", "编制年度行政检查计划", "报同级司法行政部门"⟩
theorem rule_cca7a7a95ac1_15 (e) :
    evaluate check_cca7a7a95ac1_15 e = .opposed ↔ Violated check_cca7a7a95ac1_15 e :=
  conflict_iff _ _
example : tests check_cca7a7a95ac1_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第十条（节选）　农村留守儿童的父母因外出务工不能完全履行监护职责的，应当依法委托具有照护能力的完全民事行为能力人代为照护，并及时将委托照护情况书面告知农村留守儿童所在学校、幼儿园和实际居住地的村（居）民委员会。
条件下的两项义务
-/
def check_7e40c4a6a930_10 : Branch := ⟨.dd, "农村留守儿童的父母因外出务工不能完全履行监护职责的", "", "依法委托具有照护能力的完全民事行为能力人代为照护", "及时将委托照护情况书面告知农村留守儿童所在学校、幼儿园和实际居住地的村（居）民委员会"⟩
theorem rule_7e40c4a6a930_10 (e) :
    evaluate check_7e40c4a6a930_10 e = .opposed ↔ Violated check_7e40c4a6a930_10 e :=
  conflict_iff _ _
example : tests check_7e40c4a6a930_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第三十一条（节选）　情节严重的，村（居）民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_7e40c4a6a930_31 : Branch := ⟨.d, "情节严重的", "村（居）民委员会", "及时向公安机关报告", ""⟩
theorem rule_7e40c4a6a930_31 (e) :
    evaluate check_7e40c4a6a930_31 e = .opposed ↔ Violated check_7e40c4a6a930_31 e :=
  conflict_iff _ _
example : tests check_7e40c4a6a930_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第十八条（节选）　任何单位和个人不得占用生态廊道，不得破坏生态廊道的地形地貌、水体、植被及相关设施。
两项禁止
-/
def check_719c4c6a3d9c_18 : Branch := ⟨.bb, "", "任何单位和个人", "占用生态廊道", "破坏生态廊道的地形地貌、水体、植被及相关设施"⟩
theorem rule_719c4c6a3d9c_18 (e) :
    evaluate check_719c4c6a3d9c_18 e = .opposed ↔ Violated check_719c4c6a3d9c_18 e :=
  conflict_iff _ _
example : tests check_719c4c6a3d9c_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第二十二条（节选）　已建成的电力、通信等设施对白头叶猴可能造成危害的，应当限期调整、改造、拆迁或者采取其他防范措施。
分句条件义务
-/
def check_719c4c6a3d9c_22 : Branch := ⟨.d, "已建成的电力、通信等设施对白头叶猴可能造成危害的", "", "限期调整、改造、拆迁或者采取其他防范措施", ""⟩
theorem rule_719c4c6a3d9c_22 (e) :
    evaluate check_719c4c6a3d9c_22 e = .opposed ↔ Violated check_719c4c6a3d9c_22 e :=
  conflict_iff _ _
example : tests check_719c4c6a3d9c_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《崇左市经营性露天烧烤管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3
原文节选
第七条（节选）　污染天气预警期间，市、县级人民政府应当依据污染天气的预警等级，根据应急需要采取停止所有露天烧烤活动的应急措施。
分句条件义务
-/
def check_f55dc3b3a093_7 : Branch := ⟨.d, "污染天气预警期间", "市、县级人民政府", "依据污染天气的预警等级，根据应急需要采取停止所有露天烧烤活动的应急措施", ""⟩
theorem rule_f55dc3b3a093_7 (e) :
    evaluate check_f55dc3b3a093_7 e = .opposed ↔ Violated check_f55dc3b3a093_7 e :=
  conflict_iff _ _
example : tests check_f55dc3b3a093_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第十三条（节选）　确因生态环境保护、公共基础设施配套和保护性维修需要进行建设的，应当符合龙峡山保护规划，并依法履行审批手续。
条件下的两项义务
-/
def check_775a4520fdea_13 : Branch := ⟨.dd, "确因生态环境保护、公共基础设施配套和保护性维修需要进行建设的", "", "符合龙峡山保护规划", "依法履行审批手续"⟩
theorem rule_775a4520fdea_13 (e) :
    evaluate check_775a4520fdea_13 e = .opposed ↔ Violated check_775a4520fdea_13 e :=
  conflict_iff _ _
example : tests check_775a4520fdea_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
