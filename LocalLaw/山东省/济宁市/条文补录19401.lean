import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第六十六条（节选）　城市家具，是指城市中为公众生活、出行等提供公共服务的指路标志、垃圾容器、站点、座椅等配套设施，一般设置在街道、广场、绿地或者其他公共部位，是城市生活、环境和景观的重要组成部分。
条内完整释义与用语一致性
-/
def check_4142b0dcd456_66 : Rule :=
  ⟨"城市家具", "城市中为公众生活、出行等提供公共服务的指路标志、垃圾容器、站点、座椅等配套设施，一般设置在街道、广场、绿地或者其他公共部位，是城市生活、环境和景观的重要组成部分"⟩
theorem rule_4142b0dcd456_66 (e : Review) :
    assess check_4142b0dcd456_66 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4142b0dcd456_66.term = .yes ∧
      ((e.description check_4142b0dcd456_66.meaning = .yes ∧ e.usage check_4142b0dcd456_66.term = .no) ∨
       (e.description check_4142b0dcd456_66.meaning = .no ∧ e.usage check_4142b0dcd456_66.term = .yes)) :=
  conflict_iff check_4142b0dcd456_66 e
example : tests check_4142b0dcd456_66 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第七条（节选）　本条例所称智慧城市发展规划，包括市智慧城市发展总体规划和部门、领域、区域智慧城市发展专项规划。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9749cb09df81_7 : Rule := ⟨"智慧城市发展规划", "市智慧城市发展总体规划和部门、领域、区域智慧城市发展专项规划"⟩
def included_9749cb09df81_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9749cb09df81_7.term = .yes ∧
  r.description check_9749cb09df81_7.meaning = .yes
theorem rule_9749cb09df81_7 (r : Review) (h : included_9749cb09df81_7 r) :
    assess check_9749cb09df81_7 r = .conflict ↔ r.usage check_9749cb09df81_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9749cb09df81_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9749cb09df81_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
