import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第六十七条（节选）　市人民代表大会专门委员会、常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_41f2a22450c3_67 : Rule :=
  ⟨"市人民代表大会专门委员会、常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_41f2a22450c3_67 (e : Evidence) (f : String → Fact) :
    ((review check_41f2a22450c3_67 e).1 = .recorded ↔
      check_41f2a22450c3_67.verbs ≠ [] ∧ e.scope check_41f2a22450c3_67.context = .yes ∧
      e.sameSubject check_41f2a22450c3_67.subject = .yes ∧
      ∀ v ∈ check_41f2a22450c3_67.verbs, e.measure v check_41f2a22450c3_67.subject = .yes) ∧
    review check_41f2a22450c3_67 {e with outcome := f} = ((review check_41f2a22450c3_67 e).1, f check_41f2a22450c3_67.subject) :=
  ⟨recorded_iff check_41f2a22450c3_67 e, outcome_independent check_41f2a22450c3_67 e f⟩
example : tests check_41f2a22450c3_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第四条（节选）　市人民政府建立促进可降解材料产业发展协调联动制度，统筹推进可降解材料产业发展重大政策、重大项目实施，定期调度指导和督促检查可降解材料产业发展各项工作目标落实，健全实行产业链链长制工作机制。
工作措施与目标分列核对
-/
def check_e23b1d2ad508_4 : Rule :=
  ⟨"市人民政府", ["建立"], "促进可降解材料产业发展协调联动制度，统筹推进可降解材料产业发展重大政策、重大项目实施，定期调度指导和督促检查可降解材料产业发展各项工作目标落实，健全实行产业链链长制工作机制"⟩
theorem rule_e23b1d2ad508_4 (e : Evidence) (f : String → Fact) :
    ((review check_e23b1d2ad508_4 e).1 = .recorded ↔
      check_e23b1d2ad508_4.verbs ≠ [] ∧ e.scope check_e23b1d2ad508_4.context = .yes ∧
      e.sameSubject check_e23b1d2ad508_4.subject = .yes ∧
      ∀ v ∈ check_e23b1d2ad508_4.verbs, e.measure v check_e23b1d2ad508_4.subject = .yes) ∧
    review check_e23b1d2ad508_4 {e with outcome := f} = ((review check_e23b1d2ad508_4 e).1, f check_e23b1d2ad508_4.subject) :=
  ⟨recorded_iff check_e23b1d2ad508_4 e, outcome_independent check_e23b1d2ad508_4 e f⟩
example : tests check_e23b1d2ad508_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第二十九条（节选）　鼓励和支持社会资本和力量参与水土保持生态建设项目的投资、建设、管护等全过程，享受产业开发用地、金融、产权、投资、生态产品价值实现等政策支持。
两项措施逐项核对
-/
def check_c28a15f0abe8_29 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会资本和力量参与水土保持生态建设项目的投资、建设、管护等全过程，享受产业开发用地、金融、产权、投资、生态产品价值实现等政策支持"⟩
theorem rule_c28a15f0abe8_29 (e : Evidence) (f : String → Fact) :
    ((review check_c28a15f0abe8_29 e).1 = .recorded ↔
      check_c28a15f0abe8_29.verbs ≠ [] ∧ e.scope check_c28a15f0abe8_29.context = .yes ∧
      e.sameSubject check_c28a15f0abe8_29.subject = .yes ∧
      ∀ v ∈ check_c28a15f0abe8_29.verbs, e.measure v check_c28a15f0abe8_29.subject = .yes) ∧
    review check_c28a15f0abe8_29 {e with outcome := f} = ((review check_c28a15f0abe8_29 e).1, f check_c28a15f0abe8_29.subject) :=
  ⟨recorded_iff check_c28a15f0abe8_29 e, outcome_independent check_c28a15f0abe8_29 e f⟩
example : tests check_c28a15f0abe8_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第三十四条（节选）　市、区人民政府及其相关部门应当鼓励和提倡闭坑、废弃矿山的综合利用，保护人文地质遗迹，弘扬矿业文化，因地制宜建设矿山公园、休闲观光、旅游开发场所、光伏生态产业等多元化主题项目，推动矿业开发与文化、旅游、体育、健康等产业融合发展。
两项措施逐项核对
-/
def check_57ba10c74ad3_34 : Rule :=
  ⟨"市、区人民政府及其相关部门应当", ["鼓励", "提倡"], "闭坑、废弃矿山的综合利用，保护人文地质遗迹，弘扬矿业文化，因地制宜建设矿山公园、休闲观光、旅游开发场所、光伏生态产业等多元化主题项目，推动矿业开发与文化、旅游、体育、健康等产业融合发展"⟩
theorem rule_57ba10c74ad3_34 (e : Evidence) (f : String → Fact) :
    ((review check_57ba10c74ad3_34 e).1 = .recorded ↔
      check_57ba10c74ad3_34.verbs ≠ [] ∧ e.scope check_57ba10c74ad3_34.context = .yes ∧
      e.sameSubject check_57ba10c74ad3_34.subject = .yes ∧
      ∀ v ∈ check_57ba10c74ad3_34.verbs, e.measure v check_57ba10c74ad3_34.subject = .yes) ∧
    review check_57ba10c74ad3_34 {e with outcome := f} = ((review check_57ba10c74ad3_34 e).1, f check_57ba10c74ad3_34.subject) :=
  ⟨recorded_iff check_57ba10c74ad3_34 e, outcome_independent check_57ba10c74ad3_34 e f⟩
example : tests check_57ba10c74ad3_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
