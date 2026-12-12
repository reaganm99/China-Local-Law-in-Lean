import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第十五条（节选）　餐饮服务提供者应当设置节俭消费标识，提示消费者适量点餐，并主动提供公筷公勺和打包用品。公民应当理性点餐，文明用餐，不酗酒，不浪费。
两项义务分句核对
-/
def check_f5baf8e9b95c_15 : Rule :=
  ⟨⟨"餐饮服务提供者", .must, "设置节俭消费标识，提示消费者适量点餐，并主动提供公筷公勺和打包用品"⟩, ⟨"公民", .must, "理性点餐，文明用餐，不酗酒，不浪费"⟩⟩
theorem rule_f5baf8e9b95c_15 (e : Evidence) :
    review check_f5baf8e9b95c_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f5baf8e9b95c_15.first = .yes ∧ e.happened true check_f5baf8e9b95c_15.first = desired .must) ∧
      (e.applies false check_f5baf8e9b95c_15.second = .yes ∧ e.happened false check_f5baf8e9b95c_15.second = desired .must) :=
  both_iff check_f5baf8e9b95c_15 e
example : tests check_f5baf8e9b95c_15 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第二十三条（节选）　国家机关、企业事业单位、居民委员会、村民委员会和其他组织应当在其工作场所、营业场所或者服务区域设置文明行为宣传栏，积极宣传文明行为先进典型，传播文明行为，监督不文明行为。报刊、广播、电视、网络媒体、移动端媒体和户外广告设施经营管理单位应当刊登、播出公益广告，褒扬和宣传文明行为，曝光和批评不文明行为。
两项义务分句核对
-/
def check_f5baf8e9b95c_23 : Rule :=
  ⟨⟨"国家机关、企业事业单位、居民委员会、村民委员会和其他组织", .must, "在其工作场所、营业场所或者服务区域设置文明行为宣传栏，积极宣传文明行为先进典型，传播文明行为，监督不文明行为"⟩, ⟨"报刊、广播、电视、网络媒体、移动端媒体和户外广告设施经营管理单位", .must, "刊登、播出公益广告，褒扬和宣传文明行为，曝光和批评不文明行为"⟩⟩
theorem rule_f5baf8e9b95c_23 (e : Evidence) :
    review check_f5baf8e9b95c_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f5baf8e9b95c_23.first = .yes ∧ e.happened true check_f5baf8e9b95c_23.first = desired .must) ∧
      (e.applies false check_f5baf8e9b95c_23.second = .yes ∧ e.happened false check_f5baf8e9b95c_23.second = desired .must) :=
  both_iff check_f5baf8e9b95c_23 e
example : tests check_f5baf8e9b95c_23 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第十条（节选）　餐饮服务经营者应当在餐饮场所的醒目位置张贴或者摆放反食品浪费标识，或者由服务人员提示说明，引导用餐人员按照实际需要适量点餐、取餐和餐后打包，不得诱导、误导超量点餐；
先义务后禁止分句核对
-/
def check_00fb21695229_10 : Rule :=
  ⟨⟨"餐饮服务经营者", .must, "在餐饮场所的醒目位置张贴或者摆放反食品浪费标识，或者由服务人员提示说明，引导用餐人员按照实际需要适量点餐、取餐和餐后打包"⟩, ⟨"餐饮服务经营者", .mustNot, "诱导、误导超量点餐"⟩⟩
theorem rule_00fb21695229_10 (e : Evidence) :
    review check_00fb21695229_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_00fb21695229_10.first = .yes ∧ e.happened true check_00fb21695229_10.first = desired .must) ∧
      (e.applies false check_00fb21695229_10.second = .yes ∧ e.happened false check_00fb21695229_10.second = desired .mustNot) :=
  both_iff check_00fb21695229_10 e
example : tests check_00fb21695229_10 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
