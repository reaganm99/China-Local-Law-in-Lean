import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第五条（节选）　鼓励和扶持利用清洁能源和可再生能源发展供热事业，推广使用安全、高效、节能、环保的供热新技术、新工艺、新材料和新设备。
两项措施逐项核对
-/
def check_f36863c622a0_5 : Rule :=
  ⟨"", ["鼓励", "扶持"], "利用清洁能源和可再生能源发展供热事业，推广使用安全、高效、节能、环保的供热新技术、新工艺、新材料和新设备"⟩
theorem rule_f36863c622a0_5 (e : Evidence) (f : String → Fact) :
    ((review check_f36863c622a0_5 e).1 = .recorded ↔
      check_f36863c622a0_5.verbs ≠ [] ∧ e.scope check_f36863c622a0_5.context = .yes ∧
      e.sameSubject check_f36863c622a0_5.subject = .yes ∧
      ∀ v ∈ check_f36863c622a0_5.verbs, e.measure v check_f36863c622a0_5.subject = .yes) ∧
    review check_f36863c622a0_5 {e with outcome := f} = ((review check_f36863c622a0_5 e).1, f check_f36863c622a0_5.subject) :=
  ⟨recorded_iff check_f36863c622a0_5 e, outcome_independent check_f36863c622a0_5 e f⟩
example : tests check_f36863c622a0_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第二十三条（节选）　本市实行生活垃圾分类管理责任人制度。
工作措施与目标分列核对
-/
def check_9309fe406a6e_23 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类管理责任人制度"⟩
theorem rule_9309fe406a6e_23 (e : Evidence) (f : String → Fact) :
    ((review check_9309fe406a6e_23 e).1 = .recorded ↔
      check_9309fe406a6e_23.verbs ≠ [] ∧ e.scope check_9309fe406a6e_23.context = .yes ∧
      e.sameSubject check_9309fe406a6e_23.subject = .yes ∧
      ∀ v ∈ check_9309fe406a6e_23.verbs, e.measure v check_9309fe406a6e_23.subject = .yes) ∧
    review check_9309fe406a6e_23 {e with outcome := f} = ((review check_9309fe406a6e_23 e).1, f check_9309fe406a6e_23.subject) :=
  ⟨recorded_iff check_9309fe406a6e_23 e, outcome_independent check_9309fe406a6e_23 e f⟩
example : tests check_9309fe406a6e_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
