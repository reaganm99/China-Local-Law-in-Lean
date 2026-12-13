import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第二十一条（节选）　市、县级人民政府商务主管部门牵头组织市场监督管理、卫生健康、工业和信息化、公安、城市管理、统计等有关部门，建设桂林米粉产业管理信息公共服务平台，建立桂林米粉食品安全、消费者权益保护、知识产权使用、品牌宣传推广、产业发展数据等信息共享和联动机制，依法开展桂林米粉产业统计调查，分析桂林米粉产业数据、发展态势和市场运行情况，定期发布桂林米粉产业发展报告，引导桂林米粉产业高质量发展。
制度和政策行动的记录与成效分核
-/
def check_5b2b4ccb410b_21 : Rule :=
  ⟨"市、县级人民政府商务主管部门牵头组织市场监督管理、卫生健康、工业和信息化、公安、城市管理、统计等有关部门，建设桂林米粉产业管理信息公共服务平台，", ["建立"], "桂林米粉食品安全、消费者权益保护、知识产权使用、品牌宣传推广、产业发展数据等信息共享和联动机制，依法开展桂林米粉产业统计调查，分析桂林米粉产业数据、发展态势和市场运行情况，定期发布桂林米粉产业发展报告，引导桂林米粉产业高质量发展"⟩
theorem rule_5b2b4ccb410b_21 (e : Evidence) (f : String → Fact) :
    ((review check_5b2b4ccb410b_21 e).1 = .recorded ↔
      check_5b2b4ccb410b_21.verbs ≠ [] ∧ e.scope check_5b2b4ccb410b_21.context = .yes ∧
      e.sameSubject check_5b2b4ccb410b_21.subject = .yes ∧
      ∀ v ∈ check_5b2b4ccb410b_21.verbs, e.measure v check_5b2b4ccb410b_21.subject = .yes) ∧
    review check_5b2b4ccb410b_21 {e with outcome := f} = ((review check_5b2b4ccb410b_21 e).1, f check_5b2b4ccb410b_21.subject) :=
  ⟨recorded_iff check_5b2b4ccb410b_21 e, outcome_independent check_5b2b4ccb410b_21 e f⟩
example : tests check_5b2b4ccb410b_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
