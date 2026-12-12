import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第九条（节选）　建设单位应当遵守下列扬尘污染防治规定：（一）将扬尘污染防治费用列入工程造价，并及时足额拨付；（二）在施工承包合同、工程监理合同中明确施工单位、监理单位的扬尘污染防治和监督责任，督促施工单位编制建设工程施工扬尘污染防治专项方案、落实各项扬尘污染防治措施；
列举前两项分别核对
-/
def check_87d2ab12bcb9_9 : Rule :=
  ⟨"建设单位应当遵守下列扬尘污染防治规定", .must, "将扬尘污染防治费用列入工程造价，并及时足额拨付", "在施工承包合同、工程监理合同中明确施工单位、监理单位的扬尘污染防治和监督责任，督促施工单位编制建设工程施工扬尘污染防治专项方案、落实各项扬尘污染防治措施"⟩
theorem rule_87d2ab12bcb9_9 (e : Evidence) (i : Position) :
    review check_87d2ab12bcb9_9 e i = .fulfilled ↔
    e.applies check_87d2ab12bcb9_9 i (words check_87d2ab12bcb9_9 i) = .yes ∧
    e.fact check_87d2ab12bcb9_9 i (words check_87d2ab12bcb9_9 i) = .yes :=
  positive_iff check_87d2ab12bcb9_9 e i
example : tests check_87d2ab12bcb9_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第十条（节选）　建设项目监理单位应当遵守下列扬尘污染防治规定：（一）将施工扬尘污染防治纳入监理范围；（二）建立监管台账，记录监管情况；
列举前两项分别核对
-/
def check_87d2ab12bcb9_10 : Rule :=
  ⟨"建设项目监理单位应当遵守下列扬尘污染防治规定", .must, "将施工扬尘污染防治纳入监理范围", "建立监管台账，记录监管情况"⟩
theorem rule_87d2ab12bcb9_10 (e : Evidence) (i : Position) :
    review check_87d2ab12bcb9_10 e i = .fulfilled ↔
    e.applies check_87d2ab12bcb9_10 i (words check_87d2ab12bcb9_10 i) = .yes ∧
    e.fact check_87d2ab12bcb9_10 i (words check_87d2ab12bcb9_10 i) = .yes :=
  positive_iff check_87d2ab12bcb9_10 e i
example : tests check_87d2ab12bcb9_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第二十五条（节选）　使用电动自行车从事快递、物流、外卖等经营活动的企业应当履行电动自行车有关管理责任：（一）使用的电动自行车已依法办理登记；（二）建立电动自行车和驾驶人管理台账；
列举前两项分别核对
-/
def check_0d4b833aeb67_25 : Rule :=
  ⟨"使用电动自行车从事快递、物流、外卖等经营活动的企业应当履行电动自行车有关管理责任", .must, "使用的电动自行车已依法办理登记", "建立电动自行车和驾驶人管理台账"⟩
theorem rule_0d4b833aeb67_25 (e : Evidence) (i : Position) :
    review check_0d4b833aeb67_25 e i = .fulfilled ↔
    e.applies check_0d4b833aeb67_25 i (words check_0d4b833aeb67_25 i) = .yes ∧
    e.fact check_0d4b833aeb67_25 i (words check_0d4b833aeb67_25 i) = .yes :=
  positive_iff check_0d4b833aeb67_25 e i
example : tests check_0d4b833aeb67_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
