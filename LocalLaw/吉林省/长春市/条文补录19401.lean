import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第三条（节选）　本条例所称市政设施包括城市道路及其设施、城市桥涵及其设施、城市照明设施和城市排水设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_232aed0c9b24_3 : Rule := ⟨"市政设施", "城市道路及其设施、城市桥涵及其设施、城市照明设施和城市排水设施"⟩
def included_232aed0c9b24_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_232aed0c9b24_3.term = .yes ∧
  r.description check_232aed0c9b24_3.meaning = .yes
theorem rule_232aed0c9b24_3 (r : Review) (h : included_232aed0c9b24_3 r) :
    assess check_232aed0c9b24_3 r = .conflict ↔ r.usage check_232aed0c9b24_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_232aed0c9b24_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_232aed0c9b24_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第三十九条（节选）　城市照明是指在城市规划区内城市道路、隧道、广场、公园、公共绿地、名胜古迹以及其他建筑物、构筑物的功能照明或者景观照明。
条内完整释义与用语一致性
-/
def check_232aed0c9b24_39 : Rule :=
  ⟨"城市照明", "在城市规划区内城市道路、隧道、广场、公园、公共绿地、名胜古迹以及其他建筑物、构筑物的功能照明或者景观照明"⟩
theorem rule_232aed0c9b24_39 (e : Review) :
    assess check_232aed0c9b24_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_232aed0c9b24_39.term = .yes ∧
      ((e.description check_232aed0c9b24_39.meaning = .yes ∧ e.usage check_232aed0c9b24_39.term = .no) ∨
       (e.description check_232aed0c9b24_39.meaning = .no ∧ e.usage check_232aed0c9b24_39.term = .yes)) :=
  conflict_iff check_232aed0c9b24_39 e
example : tests check_232aed0c9b24_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第五十一条（节选）　城市排水设施包括城市雨水管渠、污水管渠、雨水污水合流管渠、排水河道及明沟、水塘、排水泵站、调蓄池和闸门、各类排水窨井、污水处理厂及其他附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_232aed0c9b24_51 : Rule := ⟨"城市排水设施", "城市雨水管渠、污水管渠、雨水污水合流管渠、排水河道及明沟、水塘、排水泵站、调蓄池和闸门、各类排水窨井、污水处理厂及其他附属设施"⟩
def included_232aed0c9b24_51 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_232aed0c9b24_51.term = .yes ∧
  r.description check_232aed0c9b24_51.meaning = .yes
theorem rule_232aed0c9b24_51 (r : Review) (h : included_232aed0c9b24_51 r) :
    assess check_232aed0c9b24_51 r = .conflict ↔ r.usage check_232aed0c9b24_51.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_232aed0c9b24_51 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_232aed0c9b24_51 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第三条（节选）　本条例所称森林资源系指森林、林木、林地及林区内野生的植物和动物。
条内完整释义与用语一致性
-/
def check_08b28a7c83e7_3 : Rule :=
  ⟨"森林资源", "森林、林木、林地及林区内野生的植物和动物"⟩
theorem rule_08b28a7c83e7_3 (e : Review) :
    assess check_08b28a7c83e7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_08b28a7c83e7_3.term = .yes ∧
      ((e.description check_08b28a7c83e7_3.meaning = .yes ∧ e.usage check_08b28a7c83e7_3.term = .no) ∨
       (e.description check_08b28a7c83e7_3.meaning = .no ∧ e.usage check_08b28a7c83e7_3.term = .yes)) :=
  conflict_iff check_08b28a7c83e7_3 e
example : tests check_08b28a7c83e7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
