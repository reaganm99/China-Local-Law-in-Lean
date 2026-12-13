import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第四十四条（节选）　本条例所称完成、转化职务科技成果做出重要贡献的人员，包括职务科技成果完成人和为科技成果转化做出重要贡献的科技人员、技术转移机构工作人员。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e048484a5eee_44 : Rule := ⟨"完成、转化职务科技成果做出重要贡献的人员", "职务科技成果完成人和为科技成果转化做出重要贡献的科技人员、技术转移机构工作人员"⟩
def included_e048484a5eee_44 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e048484a5eee_44.term = .yes ∧
  r.description check_e048484a5eee_44.meaning = .yes
theorem rule_e048484a5eee_44 (r : Review) (h : included_e048484a5eee_44 r) :
    assess check_e048484a5eee_44 r = .conflict ↔ r.usage check_e048484a5eee_44.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e048484a5eee_44 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e048484a5eee_44 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第七十三条（节选）　农产品质量安全，指农产品质量达到农产品质量安全标准，符合保障人的健康、安全的要求。
条内完整释义与用语一致性
-/
def check_f1aa2e44d4e4_73 : Rule :=
  ⟨"农产品质量安全", "农产品质量达到农产品质量安全标准，符合保障人的健康、安全的要求"⟩
theorem rule_f1aa2e44d4e4_73 (e : Review) :
    assess check_f1aa2e44d4e4_73 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f1aa2e44d4e4_73.term = .yes ∧
      ((e.description check_f1aa2e44d4e4_73.meaning = .yes ∧ e.usage check_f1aa2e44d4e4_73.term = .no) ∨
       (e.description check_f1aa2e44d4e4_73.meaning = .no ∧ e.usage check_f1aa2e44d4e4_73.term = .yes)) :=
  conflict_iff check_f1aa2e44d4e4_73 e
example : tests check_f1aa2e44d4e4_73 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第二条（节选）　本条例所称气象灾害，包括天气、气候灾害和气象次生、衍生灾害。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_be091daf549b_2 : Rule := ⟨"气象灾害", "天气、气候灾害和气象次生、衍生灾害"⟩
def included_be091daf549b_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_be091daf549b_2.term = .yes ∧
  r.description check_be091daf549b_2.meaning = .yes
theorem rule_be091daf549b_2 (r : Review) (h : included_be091daf549b_2 r) :
    assess check_be091daf549b_2 r = .conflict ↔ r.usage check_be091daf549b_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_be091daf549b_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_be091daf549b_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第三条（节选）　本条例所称管道包括管道以及管道附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f8adb0b432aa_3 : Rule := ⟨"管道", "管道以及管道附属设施"⟩
def included_f8adb0b432aa_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f8adb0b432aa_3.term = .yes ∧
  r.description check_f8adb0b432aa_3.meaning = .yes
theorem rule_f8adb0b432aa_3 (r : Review) (h : included_f8adb0b432aa_3 r) :
    assess check_f8adb0b432aa_3 r = .conflict ↔ r.usage check_f8adb0b432aa_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f8adb0b432aa_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f8adb0b432aa_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第六条（节选）　作品登记是指著作权人自愿到著作权行政管理部门对其著作权进行形式上的确认。
条内完整释义与用语一致性
-/
def check_db26ec271489_6 : Rule :=
  ⟨"作品登记", "著作权人自愿到著作权行政管理部门对其著作权进行形式上的确认"⟩
theorem rule_db26ec271489_6 (e : Review) :
    assess check_db26ec271489_6 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_db26ec271489_6.term = .yes ∧
      ((e.description check_db26ec271489_6.meaning = .yes ∧ e.usage check_db26ec271489_6.term = .no) ∨
       (e.description check_db26ec271489_6.meaning = .no ∧ e.usage check_db26ec271489_6.term = .yes)) :=
  conflict_iff check_db26ec271489_6 e
example : tests check_db26ec271489_6 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
