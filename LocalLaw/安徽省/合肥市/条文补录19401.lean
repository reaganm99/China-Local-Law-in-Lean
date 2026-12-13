import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第三条（节选）　全民健身场地设施是指由市、县（市）区、乡镇人民政府或者社会力量建设的向公众开放用于开展体育健身活动的体育健身场馆、中心、场地、设备等。
条内完整释义与用语一致性
-/
def check_f42f52b7c44c_3 : Rule :=
  ⟨"全民健身场地设施", "由市、县（市）区、乡镇人民政府或者社会力量建设的向公众开放用于开展体育健身活动的体育健身场馆、中心、场地、设备等"⟩
theorem rule_f42f52b7c44c_3 (e : Review) :
    assess check_f42f52b7c44c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f42f52b7c44c_3.term = .yes ∧
      ((e.description check_f42f52b7c44c_3.meaning = .yes ∧ e.usage check_f42f52b7c44c_3.term = .no) ∨
       (e.description check_f42f52b7c44c_3.meaning = .no ∧ e.usage check_f42f52b7c44c_3.term = .yes)) :=
  conflict_iff check_f42f52b7c44c_3 e
example : tests check_f42f52b7c44c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第五十一条（节选）　本条例所称管线单位，包括地下管线的所有、管理、使用单位。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7e4dea7042cf_51 : Rule := ⟨"管线单位", "地下管线的所有、管理、使用单位"⟩
def included_7e4dea7042cf_51 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7e4dea7042cf_51.term = .yes ∧
  r.description check_7e4dea7042cf_51.meaning = .yes
theorem rule_7e4dea7042cf_51 (r : Review) (h : included_7e4dea7042cf_51 r) :
    assess check_7e4dea7042cf_51 r = .conflict ↔ r.usage check_7e4dea7042cf_51.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7e4dea7042cf_51 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7e4dea7042cf_51 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
