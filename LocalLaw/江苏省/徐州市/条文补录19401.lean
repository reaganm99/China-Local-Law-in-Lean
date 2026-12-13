import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第二条（节选）　本条例所称的堤坝，包括河道、湖泊的堤防和水库大坝，以及相关的涵、闸、站等工程。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_84b1cc281337_2 : Rule := ⟨"堤坝", "河道、湖泊的堤防和水库大坝，以及相关的涵、闸、站等工程"⟩
def included_84b1cc281337_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_84b1cc281337_2.term = .yes ∧
  r.description check_84b1cc281337_2.meaning = .yes
theorem rule_84b1cc281337_2 (r : Review) (h : included_84b1cc281337_2 r) :
    assess check_84b1cc281337_2 r = .conflict ↔ r.usage check_84b1cc281337_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_84b1cc281337_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_84b1cc281337_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第八条（节选）　轨道交通规划包括轨道交通线网规划、轨道交通建设规划、轨道交通用地控制规划、轨道交通与其他交通方式一体化换乘规划。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9394495c249c_8 : Rule := ⟨"轨道交通规划", "轨道交通线网规划、轨道交通建设规划、轨道交通用地控制规划、轨道交通与其他交通方式一体化换乘规划"⟩
def included_9394495c249c_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9394495c249c_8.term = .yes ∧
  r.description check_9394495c249c_8.meaning = .yes
theorem rule_9394495c249c_8 (r : Review) (h : included_9394495c249c_8 r) :
    assess check_9394495c249c_8 r = .conflict ↔ r.usage check_9394495c249c_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9394495c249c_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9394495c249c_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
