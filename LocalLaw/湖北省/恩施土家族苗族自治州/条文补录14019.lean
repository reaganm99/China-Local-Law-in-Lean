import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第十九条（节选）　鼓励社会团体制定团体标准，鼓励企业制定或与其他企业联合制定企业标准。
工作措施与目标分列核对
-/
def check_8aceb647e993_19 : Rule :=
  ⟨"", ["鼓励"], "社会团体制定团体标准，鼓励企业制定或与其他企业联合制定企业标准"⟩
theorem rule_8aceb647e993_19 (e : Evidence) (f : String → Fact) :
    ((review check_8aceb647e993_19 e).1 = .recorded ↔
      check_8aceb647e993_19.verbs ≠ [] ∧ e.scope check_8aceb647e993_19.context = .yes ∧
      e.sameSubject check_8aceb647e993_19.subject = .yes ∧
      ∀ v ∈ check_8aceb647e993_19.verbs, e.measure v check_8aceb647e993_19.subject = .yes) ∧
    review check_8aceb647e993_19 {e with outcome := f} = ((review check_8aceb647e993_19 e).1, f check_8aceb647e993_19.subject) :=
  ⟨recorded_iff check_8aceb647e993_19 e, outcome_independent check_8aceb647e993_19 e f⟩
example : tests check_8aceb647e993_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第四条（节选）　酉水河流域的县级以上人民政府建立跨行政区域保护协调制度。
工作措施与目标分列核对
-/
def check_7d43e321c21c_4 : Rule :=
  ⟨"酉水河流域的县级以上人民政府", ["建立"], "跨行政区域保护协调制度"⟩
theorem rule_7d43e321c21c_4 (e : Evidence) (f : String → Fact) :
    ((review check_7d43e321c21c_4 e).1 = .recorded ↔
      check_7d43e321c21c_4.verbs ≠ [] ∧ e.scope check_7d43e321c21c_4.context = .yes ∧
      e.sameSubject check_7d43e321c21c_4.subject = .yes ∧
      ∀ v ∈ check_7d43e321c21c_4.verbs, e.measure v check_7d43e321c21c_4.subject = .yes) ∧
    review check_7d43e321c21c_4 {e with outcome := f} = ((review check_7d43e321c21c_4 e).1, f check_7d43e321c21c_4.subject) :=
  ⟨recorded_iff check_7d43e321c21c_4 e, outcome_independent check_7d43e321c21c_4 e f⟩
example : tests check_7d43e321c21c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第十三条（节选）　酉水河流域的县级以上人民政府建立跨行政区域联席会议制度，协调解决跨行政区域的酉水河保护重大事项。
工作措施与目标分列核对
-/
def check_7d43e321c21c_13 : Rule :=
  ⟨"酉水河流域的县级以上人民政府", ["建立"], "跨行政区域联席会议制度，协调解决跨行政区域的酉水河保护重大事项"⟩
theorem rule_7d43e321c21c_13 (e : Evidence) (f : String → Fact) :
    ((review check_7d43e321c21c_13 e).1 = .recorded ↔
      check_7d43e321c21c_13.verbs ≠ [] ∧ e.scope check_7d43e321c21c_13.context = .yes ∧
      e.sameSubject check_7d43e321c21c_13.subject = .yes ∧
      ∀ v ∈ check_7d43e321c21c_13.verbs, e.measure v check_7d43e321c21c_13.subject = .yes) ∧
    review check_7d43e321c21c_13 {e with outcome := f} = ((review check_7d43e321c21c_13 e).1, f check_7d43e321c21c_13.subject) :=
  ⟨recorded_iff check_7d43e321c21c_13 e, outcome_independent check_7d43e321c21c_13 e f⟩
example : tests check_7d43e321c21c_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第十七条（节选）　鼓励村（居）民委员会、村（居）民对服务人口五百人以下的分散式饮用水水源地进行保护，防止水井、山泉、塘堰等饮用水水源地受到污染、破坏。
工作措施与目标分列核对
-/
def check_ed6b243ef825_17 : Rule :=
  ⟨"", ["鼓励"], "村（居）民委员会、村（居）民对服务人口五百人以下的分散式饮用水水源地进行保护，防止水井、山泉、塘堰等饮用水水源地受到污染、破坏"⟩
theorem rule_ed6b243ef825_17 (e : Evidence) (f : String → Fact) :
    ((review check_ed6b243ef825_17 e).1 = .recorded ↔
      check_ed6b243ef825_17.verbs ≠ [] ∧ e.scope check_ed6b243ef825_17.context = .yes ∧
      e.sameSubject check_ed6b243ef825_17.subject = .yes ∧
      ∀ v ∈ check_ed6b243ef825_17.verbs, e.measure v check_ed6b243ef825_17.subject = .yes) ∧
    review check_ed6b243ef825_17 {e with outcome := f} = ((review check_ed6b243ef825_17 e).1, f check_ed6b243ef825_17.subject) :=
  ⟨recorded_iff check_ed6b243ef825_17 e, outcome_independent check_ed6b243ef825_17 e f⟩
example : tests check_ed6b243ef825_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
