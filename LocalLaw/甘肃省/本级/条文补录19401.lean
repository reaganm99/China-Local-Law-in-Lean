import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第二条（节选）　本条例所称价格，包括商品价格和服务价格。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1773282985a8_2 : Rule := ⟨"价格", "商品价格和服务价格"⟩
def included_1773282985a8_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1773282985a8_2.term = .yes ∧
  r.description check_1773282985a8_2.meaning = .yes
theorem rule_1773282985a8_2 (r : Review) (h : included_1773282985a8_2 r) :
    assess check_1773282985a8_2 r = .conflict ↔ r.usage check_1773282985a8_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1773282985a8_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1773282985a8_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第三条（节选）　价格形成和管理的基本形式包括经营者定价、政府定价和政府指导价。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1773282985a8_3 : Rule := ⟨"价格形成和管理的基本形式", "经营者定价、政府定价和政府指导价"⟩
def included_1773282985a8_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1773282985a8_3.term = .yes ∧
  r.description check_1773282985a8_3.meaning = .yes
theorem rule_1773282985a8_3 (r : Review) (h : included_1773282985a8_3 r) :
    assess check_1773282985a8_3 r = .conflict ↔ r.usage check_1773282985a8_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1773282985a8_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1773282985a8_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第十条（节选）　农村扶贫对象是指符合国家扶贫标准的农村贫困人口。
条内完整释义与用语一致性
-/
def check_d2f1038df957_10 : Rule :=
  ⟨"农村扶贫对象", "符合国家扶贫标准的农村贫困人口"⟩
theorem rule_d2f1038df957_10 (e : Review) :
    assess check_d2f1038df957_10 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d2f1038df957_10.term = .yes ∧
      ((e.description check_d2f1038df957_10.meaning = .yes ∧ e.usage check_d2f1038df957_10.term = .no) ∨
       (e.description check_d2f1038df957_10.meaning = .no ∧ e.usage check_d2f1038df957_10.term = .yes)) :=
  conflict_iff check_d2f1038df957_10 e
example : tests check_d2f1038df957_10 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第十三条（节选）　技术合同认定登记是指技术合同登记机构对自然人、法人和非法人组织依法订立的技术开发合同、技术转让合同、技术许可合同、技术咨询合同和技术服务合同当事人申请认定登记的合同进行形式审查，并予以认定登记的专项管理工作。
条内完整释义与用语一致性
-/
def check_ee87960ac23f_13 : Rule :=
  ⟨"技术合同认定登记", "技术合同登记机构对自然人、法人和非法人组织依法订立的技术开发合同、技术转让合同、技术许可合同、技术咨询合同和技术服务合同当事人申请认定登记的合同进行形式审查，并予以认定登记的专项管理工作"⟩
theorem rule_ee87960ac23f_13 (e : Review) :
    assess check_ee87960ac23f_13 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ee87960ac23f_13.term = .yes ∧
      ((e.description check_ee87960ac23f_13.meaning = .yes ∧ e.usage check_ee87960ac23f_13.term = .no) ∨
       (e.description check_ee87960ac23f_13.meaning = .no ∧ e.usage check_ee87960ac23f_13.term = .yes)) :=
  conflict_iff check_ee87960ac23f_13 e
example : tests check_ee87960ac23f_13 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
