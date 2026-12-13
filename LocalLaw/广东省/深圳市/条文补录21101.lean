import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第十九条（节选）　常务委员会定期召开代表工作经验交流会和代表联组、小组、专业小组组长座谈会，听取建议和意见，推动代表工作。
地方治理明确措施的记录
-/
def check_a6ad4f9b4303_19 : Rule :=
  ⟨"常务委员会定期召开代表工作经验交流会和代表联组、小组、专业小组组长座谈会，听取建议和意见，", ["推动"], "代表工作"⟩
theorem rule_a6ad4f9b4303_19 (e : Evidence) (f : String → Fact) :
    ((review check_a6ad4f9b4303_19 e).1 = .recorded ↔
      check_a6ad4f9b4303_19.verbs ≠ [] ∧ e.scope check_a6ad4f9b4303_19.context = .yes ∧
      e.sameSubject check_a6ad4f9b4303_19.subject = .yes ∧
      ∀ v ∈ check_a6ad4f9b4303_19.verbs, e.measure v check_a6ad4f9b4303_19.subject = .yes) ∧
    review check_a6ad4f9b4303_19 {e with outcome := f} = ((review check_a6ad4f9b4303_19 e).1, f check_a6ad4f9b4303_19.subject) :=
  ⟨recorded_iff check_a6ad4f9b4303_19 e, outcome_independent check_a6ad4f9b4303_19 e f⟩
example : tests check_a6ad4f9b4303_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第十条（节选）　工会依法组织职工参加安全生产工作的民主管理，对生产经营单位执行安全生产法律、法规等情况进行民主监督，依法参加因工伤亡事故和其他职业病危害事故的调查处理，维护职工在安全生产方面的合法权益。
地方治理明确措施的记录
-/
def check_622b7411ad0a_10 : Rule :=
  ⟨"工会依法组织职工参加安全生产工作的民主管理，对生产经营单位执行安全生产法律、法规等情况进行民主监督，依法参加因工伤亡事故和其他职业病危害事故的调查处理，", ["维护"], "职工在安全生产方面的合法权益"⟩
theorem rule_622b7411ad0a_10 (e : Evidence) (f : String → Fact) :
    ((review check_622b7411ad0a_10 e).1 = .recorded ↔
      check_622b7411ad0a_10.verbs ≠ [] ∧ e.scope check_622b7411ad0a_10.context = .yes ∧
      e.sameSubject check_622b7411ad0a_10.subject = .yes ∧
      ∀ v ∈ check_622b7411ad0a_10.verbs, e.measure v check_622b7411ad0a_10.subject = .yes) ∧
    review check_622b7411ad0a_10 {e with outcome := f} = ((review check_622b7411ad0a_10 e).1, f check_622b7411ad0a_10.subject) :=
  ⟨recorded_iff check_622b7411ad0a_10 e, outcome_independent check_622b7411ad0a_10 e f⟩
example : tests check_622b7411ad0a_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第十九条（节选）　对电视机、洗衣机、电冰箱、空调等家用电器，推行由制造商或者制造商委托的机构有偿回收、拆解及再生利用的制度。
地方治理明确措施的记录
-/
def check_b8df6aa54308_19 : Rule :=
  ⟨"对电视机、洗衣机、电冰箱、空调等家用电器，", ["推行"], "由制造商或者制造商委托的机构有偿回收、拆解及再生利用的制度"⟩
theorem rule_b8df6aa54308_19 (e : Evidence) (f : String → Fact) :
    ((review check_b8df6aa54308_19 e).1 = .recorded ↔
      check_b8df6aa54308_19.verbs ≠ [] ∧ e.scope check_b8df6aa54308_19.context = .yes ∧
      e.sameSubject check_b8df6aa54308_19.subject = .yes ∧
      ∀ v ∈ check_b8df6aa54308_19.verbs, e.measure v check_b8df6aa54308_19.subject = .yes) ∧
    review check_b8df6aa54308_19 {e with outcome := f} = ((review check_b8df6aa54308_19 e).1, f check_b8df6aa54308_19.subject) :=
  ⟨recorded_iff check_b8df6aa54308_19 e, outcome_independent check_b8df6aa54308_19 e f⟩
example : tests check_b8df6aa54308_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
