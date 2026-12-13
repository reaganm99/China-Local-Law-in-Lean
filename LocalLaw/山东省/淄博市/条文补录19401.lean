import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第十四条（节选）　文物古迹保护工程档案包括历代重要遗址、古建筑、纪念性建筑、宗教建筑、名人故居、特色民居、历史文化名镇名村保护工程的历史照片、图纸、历史记载、修缮记录以及其他有保存价值的档案材料。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_acc2d22a4989_14 : Rule := ⟨"文物古迹保护工程档案", "历代重要遗址、古建筑、纪念性建筑、宗教建筑、名人故居、特色民居、历史文化名镇名村保护工程的历史照片、图纸、历史记载、修缮记录以及其他有保存价值的档案材料"⟩
def included_acc2d22a4989_14 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_acc2d22a4989_14.term = .yes ∧
  r.description check_acc2d22a4989_14.meaning = .yes
theorem rule_acc2d22a4989_14 (r : Review) (h : included_acc2d22a4989_14 r) :
    assess check_acc2d22a4989_14 r = .conflict ↔ r.usage check_acc2d22a4989_14.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_acc2d22a4989_14 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_acc2d22a4989_14 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第四十二条（节选）　大型广告设施，是指边长四米以上，或者单面面积十平方米以上的广告设施。
条内完整释义与用语一致性
-/
def check_1c37f3c31ecf_42 : Rule :=
  ⟨"大型广告设施", "边长四米以上，或者单面面积十平方米以上的广告设施"⟩
theorem rule_1c37f3c31ecf_42 (e : Review) :
    assess check_1c37f3c31ecf_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1c37f3c31ecf_42.term = .yes ∧
      ((e.description check_1c37f3c31ecf_42.meaning = .yes ∧ e.usage check_1c37f3c31ecf_42.term = .no) ∨
       (e.description check_1c37f3c31ecf_42.meaning = .no ∧ e.usage check_1c37f3c31ecf_42.term = .yes)) :=
  conflict_iff check_1c37f3c31ecf_42 e
example : tests check_1c37f3c31ecf_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
