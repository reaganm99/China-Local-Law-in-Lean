import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第四条（节选）　本条例所称养犬人，是指饲养犬只的个人或者单位。
本法规术语与完整定义的双向比对
-/
def check_0785eb40962d_4 : Rule :=
  ⟨"养犬人", "饲养犬只的个人或者单位"⟩
theorem rule_0785eb40962d_4 (e : Review) :
    assess check_0785eb40962d_4 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0785eb40962d_4.term = .yes ∧
      ((e.description check_0785eb40962d_4.meaning = .yes ∧ e.usage check_0785eb40962d_4.term = .no) ∨
       (e.description check_0785eb40962d_4.meaning = .no ∧ e.usage check_0785eb40962d_4.term = .yes)) :=
  conflict_iff check_0785eb40962d_4 e
example : tests check_0785eb40962d_4 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第三条（节选）　本条例所称民宿，是指经营者利用乡村民居、闲置资源开办的，为消费者提供体验当地自然、文化与生产生活方式的小型住宿设施，是新兴的旅游业态。
本法规术语与完整定义的双向比对
-/
def check_ceaa559ef4f6_3 : Rule :=
  ⟨"民宿", "经营者利用乡村民居、闲置资源开办的，为消费者提供体验当地自然、文化与生产生活方式的小型住宿设施，是新兴的旅游业态"⟩
theorem rule_ceaa559ef4f6_3 (e : Review) :
    assess check_ceaa559ef4f6_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ceaa559ef4f6_3.term = .yes ∧
      ((e.description check_ceaa559ef4f6_3.meaning = .yes ∧ e.usage check_ceaa559ef4f6_3.term = .no) ∨
       (e.description check_ceaa559ef4f6_3.meaning = .no ∧ e.usage check_ceaa559ef4f6_3.term = .yes)) :=
  conflict_iff check_ceaa559ef4f6_3 e
example : tests check_ceaa559ef4f6_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
