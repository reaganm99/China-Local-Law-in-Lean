import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第十五条（节选）　依托全省重点冰雪旅游项目，加强区域合作，开发具有市场竞争力的跨区域冰雪旅游产品。
制度和政策行动的记录与成效分核
-/
def check_da4e42fac18c_15 : Rule :=
  ⟨"依托全省重点冰雪旅游项目，", ["加强"], "区域合作，开发具有市场竞争力的跨区域冰雪旅游产品"⟩
theorem rule_da4e42fac18c_15 (e : Evidence) (f : String → Fact) :
    ((review check_da4e42fac18c_15 e).1 = .recorded ↔
      check_da4e42fac18c_15.verbs ≠ [] ∧ e.scope check_da4e42fac18c_15.context = .yes ∧
      e.sameSubject check_da4e42fac18c_15.subject = .yes ∧
      ∀ v ∈ check_da4e42fac18c_15.verbs, e.measure v check_da4e42fac18c_15.subject = .yes) ∧
    review check_da4e42fac18c_15 {e with outcome := f} = ((review check_da4e42fac18c_15 e).1, f check_da4e42fac18c_15.subject) :=
  ⟨recorded_iff check_da4e42fac18c_15 e, outcome_independent check_da4e42fac18c_15 e f⟩
example : tests check_da4e42fac18c_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第十七条（节选）　普及全民冰雪运动，支持组织举办赛事及活动，推动机关、企业员工和社区、农村居民参与冰雪运动。
制度和政策行动的记录与成效分核
-/
def check_da4e42fac18c_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["普及"], "全民冰雪运动，支持组织举办赛事及活动，推动机关、企业员工和社区、农村居民参与冰雪运动"⟩
theorem rule_da4e42fac18c_17 (e : Evidence) (f : String → Fact) :
    ((review check_da4e42fac18c_17 e).1 = .recorded ↔
      check_da4e42fac18c_17.verbs ≠ [] ∧ e.scope check_da4e42fac18c_17.context = .yes ∧
      e.sameSubject check_da4e42fac18c_17.subject = .yes ∧
      ∀ v ∈ check_da4e42fac18c_17.verbs, e.measure v check_da4e42fac18c_17.subject = .yes) ∧
    review check_da4e42fac18c_17 {e with outcome := f} = ((review check_da4e42fac18c_17 e).1, f check_da4e42fac18c_17.subject) :=
  ⟨recorded_iff check_da4e42fac18c_17 e, outcome_independent check_da4e42fac18c_17 e f⟩
example : tests check_da4e42fac18c_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第二十四条（节选）　拓展冰雪文化传媒渠道，支持冰雪文化题材创作，推动冰雪文化传播和冰雪品牌塑造。
制度和政策行动的记录与成效分核
-/
def check_da4e42fac18c_24 : Rule :=
  ⟨"拓展冰雪文化传媒渠道，", ["支持"], "冰雪文化题材创作，推动冰雪文化传播和冰雪品牌塑造"⟩
theorem rule_da4e42fac18c_24 (e : Evidence) (f : String → Fact) :
    ((review check_da4e42fac18c_24 e).1 = .recorded ↔
      check_da4e42fac18c_24.verbs ≠ [] ∧ e.scope check_da4e42fac18c_24.context = .yes ∧
      e.sameSubject check_da4e42fac18c_24.subject = .yes ∧
      ∀ v ∈ check_da4e42fac18c_24.verbs, e.measure v check_da4e42fac18c_24.subject = .yes) ∧
    review check_da4e42fac18c_24 {e with outcome := f} = ((review check_da4e42fac18c_24 e).1, f check_da4e42fac18c_24.subject) :=
  ⟨recorded_iff check_da4e42fac18c_24 e, outcome_independent check_da4e42fac18c_24 e f⟩
example : tests check_da4e42fac18c_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第二十八条（节选）　发挥纺织、袜业、服装产业基础优势，支持企业利用新材料、新工艺、新技术，研发滑雪袜、滑雪滑冰服、专业训练服等专用服饰、专业冰雪运动护具产品和冰雪休闲运动产品。
制度和政策行动的记录与成效分核
-/
def check_da4e42fac18c_28 : Rule :=
  ⟨"发挥纺织、袜业、服装产业基础优势，", ["支持"], "企业利用新材料、新工艺、新技术，研发滑雪袜、滑雪滑冰服、专业训练服等专用服饰、专业冰雪运动护具产品和冰雪休闲运动产品"⟩
theorem rule_da4e42fac18c_28 (e : Evidence) (f : String → Fact) :
    ((review check_da4e42fac18c_28 e).1 = .recorded ↔
      check_da4e42fac18c_28.verbs ≠ [] ∧ e.scope check_da4e42fac18c_28.context = .yes ∧
      e.sameSubject check_da4e42fac18c_28.subject = .yes ∧
      ∀ v ∈ check_da4e42fac18c_28.verbs, e.measure v check_da4e42fac18c_28.subject = .yes) ∧
    review check_da4e42fac18c_28 {e with outcome := f} = ((review check_da4e42fac18c_28 e).1, f check_da4e42fac18c_28.subject) :=
  ⟨recorded_iff check_da4e42fac18c_28 e, outcome_independent check_da4e42fac18c_28 e f⟩
example : tests check_da4e42fac18c_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第三十五条（节选）　完善景点、景区的通信基础设施建设，根据需要增设常态化或者临时性通信基站设备，实现景点、景区网络服务畅通稳定。
制度和政策行动的记录与成效分核
-/
def check_da4e42fac18c_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "景点、景区的通信基础设施建设，根据需要增设常态化或者临时性通信基站设备，实现景点、景区网络服务畅通稳定"⟩
theorem rule_da4e42fac18c_35 (e : Evidence) (f : String → Fact) :
    ((review check_da4e42fac18c_35 e).1 = .recorded ↔
      check_da4e42fac18c_35.verbs ≠ [] ∧ e.scope check_da4e42fac18c_35.context = .yes ∧
      e.sameSubject check_da4e42fac18c_35.subject = .yes ∧
      ∀ v ∈ check_da4e42fac18c_35.verbs, e.measure v check_da4e42fac18c_35.subject = .yes) ∧
    review check_da4e42fac18c_35 {e with outcome := f} = ((review check_da4e42fac18c_35 e).1, f check_da4e42fac18c_35.subject) :=
  ⟨recorded_iff check_da4e42fac18c_35 e, outcome_independent check_da4e42fac18c_35 e f⟩
example : tests check_da4e42fac18c_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第三条（节选）　水源保护坚持保护第一，开发利用服从保护的原则，确保饮用水安全。
制度和政策行动的记录与成效分核
-/
def check_84ac870ae1df_3 : Rule :=
  ⟨"水源保护", ["坚持"], "保护第一，开发利用服从保护的原则，确保饮用水安全"⟩
theorem rule_84ac870ae1df_3 (e : Evidence) (f : String → Fact) :
    ((review check_84ac870ae1df_3 e).1 = .recorded ↔
      check_84ac870ae1df_3.verbs ≠ [] ∧ e.scope check_84ac870ae1df_3.context = .yes ∧
      e.sameSubject check_84ac870ae1df_3.subject = .yes ∧
      ∀ v ∈ check_84ac870ae1df_3.verbs, e.measure v check_84ac870ae1df_3.subject = .yes) ∧
    review check_84ac870ae1df_3 {e with outcome := f} = ((review check_84ac870ae1df_3 e).1, f check_84ac870ae1df_3.subject) :=
  ⟨recorded_iff check_84ac870ae1df_3 e, outcome_independent check_84ac870ae1df_3 e f⟩
example : tests check_84ac870ae1df_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
原文节选
第八条（节选）　共同建立全流域司法工作协作机制，推进跨行政区域司法协作和多元联动，加强行政执法与刑事司法衔接工作，完善落实生态环境损害赔偿机制，共同预防和依法惩治破坏辽河流域水环境的各类违法犯罪活动。
制度和政策行动的记录与成效分核
-/
def check_a357b84ef0d0_8 : Rule :=
  ⟨"共同", ["建立"], "全流域司法工作协作机制，推进跨行政区域司法协作和多元联动，加强行政执法与刑事司法衔接工作，完善落实生态环境损害赔偿机制，共同预防和依法惩治破坏辽河流域水环境的各类违法犯罪活动"⟩
theorem rule_a357b84ef0d0_8 (e : Evidence) (f : String → Fact) :
    ((review check_a357b84ef0d0_8 e).1 = .recorded ↔
      check_a357b84ef0d0_8.verbs ≠ [] ∧ e.scope check_a357b84ef0d0_8.context = .yes ∧
      e.sameSubject check_a357b84ef0d0_8.subject = .yes ∧
      ∀ v ∈ check_a357b84ef0d0_8.verbs, e.measure v check_a357b84ef0d0_8.subject = .yes) ∧
    review check_a357b84ef0d0_8 {e with outcome := f} = ((review check_a357b84ef0d0_8 e).1, f check_a357b84ef0d0_8.subject) :=
  ⟨recorded_iff check_a357b84ef0d0_8 e, outcome_independent check_a357b84ef0d0_8 e f⟩
example : tests check_a357b84ef0d0_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
