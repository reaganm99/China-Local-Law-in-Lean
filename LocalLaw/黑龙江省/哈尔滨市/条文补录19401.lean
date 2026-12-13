import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第三十八条（节选）　本条例所称污水处理设施，包括污水处理厂及其他附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_36aa82c3d685_38 : Rule := ⟨"污水处理设施", "污水处理厂及其他附属设施"⟩
def included_36aa82c3d685_38 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_36aa82c3d685_38.term = .yes ∧
  r.description check_36aa82c3d685_38.meaning = .yes
theorem rule_36aa82c3d685_38 (r : Review) (h : included_36aa82c3d685_38 r) :
    assess check_36aa82c3d685_38 r = .conflict ↔ r.usage check_36aa82c3d685_38.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_36aa82c3d685_38 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_36aa82c3d685_38 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第五十四条（节选）　本条例所称城市轨道交通设施，包括城市轨道交通的轨道、隧道、高架、车站（含出入口、通道）、车辆、机电设备、通信信号系统和其他附属设施，以及为保障轨道交通运营而设置的相关设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8bb90a4ad258_54 : Rule := ⟨"城市轨道交通设施", "城市轨道交通的轨道、隧道、高架、车站（含出入口、通道）、车辆、机电设备、通信信号系统和其他附属设施，以及为保障轨道交通运营而设置的相关设施"⟩
def included_8bb90a4ad258_54 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8bb90a4ad258_54.term = .yes ∧
  r.description check_8bb90a4ad258_54.meaning = .yes
theorem rule_8bb90a4ad258_54 (r : Review) (h : included_8bb90a4ad258_54 r) :
    assess check_8bb90a4ad258_54 r = .conflict ↔ r.usage check_8bb90a4ad258_54.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8bb90a4ad258_54 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8bb90a4ad258_54 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第三条（节选）　本条例所称的电梯，包括载人电梯、载货电梯、自动扶梯、自动人行道。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7772e4cc1411_3 : Rule := ⟨"电梯", "载人电梯、载货电梯、自动扶梯、自动人行道"⟩
def included_7772e4cc1411_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7772e4cc1411_3.term = .yes ∧
  r.description check_7772e4cc1411_3.meaning = .yes
theorem rule_7772e4cc1411_3 (r : Review) (h : included_7772e4cc1411_3 r) :
    assess check_7772e4cc1411_3 r = .conflict ↔ r.usage check_7772e4cc1411_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7772e4cc1411_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7772e4cc1411_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
