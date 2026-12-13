import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第二十九条（节选）　鼓励和支持红色展馆、景区等设立志愿服务站点、成立志愿队伍，鼓励和支持英雄模范、老战士、老党员、老干部、专家学者和青少年学生等通过担任志愿讲解员等方式，开展红色资源保护传承志愿服务，弘扬传播红色文化。
两项措施逐项核对
-/
def check_f9e301db3516_29 : Rule :=
  ⟨"", ["鼓励", "支持"], "红色展馆、景区等设立志愿服务站点、成立志愿队伍，鼓励和支持英雄模范、老战士、老党员、老干部、专家学者和青少年学生等通过担任志愿讲解员等方式，开展红色资源保护传承志愿服务，弘扬传播红色文化"⟩
theorem rule_f9e301db3516_29 (e : Evidence) (f : String → Fact) :
    ((review check_f9e301db3516_29 e).1 = .recorded ↔
      check_f9e301db3516_29.verbs ≠ [] ∧ e.scope check_f9e301db3516_29.context = .yes ∧
      e.sameSubject check_f9e301db3516_29.subject = .yes ∧
      ∀ v ∈ check_f9e301db3516_29.verbs, e.measure v check_f9e301db3516_29.subject = .yes) ∧
    review check_f9e301db3516_29 {e with outcome := f} = ((review check_f9e301db3516_29 e).1, f check_f9e301db3516_29.subject) :=
  ⟨recorded_iff check_f9e301db3516_29 e, outcome_independent check_f9e301db3516_29 e f⟩
example : tests check_f9e301db3516_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第十六条（节选）　鼓励和促进在西溪河岸线按照保护规划建设不影响行洪安全的滨河公园、文体广场、绿地湿地、人文景观、服务驿站、游船码头、步行道、骑游道、无障碍设施等。
两项措施逐项核对
-/
def check_35c5acb87b53_16 : Rule :=
  ⟨"", ["鼓励", "促进"], "在西溪河岸线按照保护规划建设不影响行洪安全的滨河公园、文体广场、绿地湿地、人文景观、服务驿站、游船码头、步行道、骑游道、无障碍设施等"⟩
theorem rule_35c5acb87b53_16 (e : Evidence) (f : String → Fact) :
    ((review check_35c5acb87b53_16 e).1 = .recorded ↔
      check_35c5acb87b53_16.verbs ≠ [] ∧ e.scope check_35c5acb87b53_16.context = .yes ∧
      e.sameSubject check_35c5acb87b53_16.subject = .yes ∧
      ∀ v ∈ check_35c5acb87b53_16.verbs, e.measure v check_35c5acb87b53_16.subject = .yes) ∧
    review check_35c5acb87b53_16 {e with outcome := f} = ((review check_35c5acb87b53_16 e).1, f check_35c5acb87b53_16.subject) :=
  ⟨recorded_iff check_35c5acb87b53_16 e, outcome_independent check_35c5acb87b53_16 e f⟩
example : tests check_35c5acb87b53_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第二十条（节选）　（二）保护管理责任单位应当组织专业机构进行定期安全检测，并将检测结果向邓小平故里管理局报告。
工作措施与目标分列核对
-/
def check_23d23624f703_20 : Rule :=
  ⟨"（二）保护管理责任单位应当", ["组织"], "专业机构进行定期安全检测，并将检测结果向邓小平故里管理局报告"⟩
theorem rule_23d23624f703_20 (e : Evidence) (f : String → Fact) :
    ((review check_23d23624f703_20 e).1 = .recorded ↔
      check_23d23624f703_20.verbs ≠ [] ∧ e.scope check_23d23624f703_20.context = .yes ∧
      e.sameSubject check_23d23624f703_20.subject = .yes ∧
      ∀ v ∈ check_23d23624f703_20.verbs, e.measure v check_23d23624f703_20.subject = .yes) ∧
    review check_23d23624f703_20 {e with outcome := f} = ((review check_23d23624f703_20 e).1, f check_23d23624f703_20.subject) :=
  ⟨recorded_iff check_23d23624f703_20 e, outcome_independent check_23d23624f703_20 e f⟩
example : tests check_23d23624f703_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
