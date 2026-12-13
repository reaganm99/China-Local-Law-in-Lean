import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第二条（节选）　本规定所称的代表建议、批评和意见，是指代表在省人民代表大会会议期间和闭会期间书面向省人民代表大会及其常务委员会提出的对本省各方面工作的建议、批评和意见。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_99fcf72dac5d_2 : Rule := ⟨"本规定所称的代表建议、批评和意见", "代表在省人民代表大会会议期间和闭会期间书面向省人民代表大会及其常务委员会提出的对本省各方面工作的建议、批评和意见"⟩
def included_99fcf72dac5d_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_99fcf72dac5d_2.term = .yes ∧
  r.description check_99fcf72dac5d_2.meaning = .yes
theorem rule_99fcf72dac5d_2 (r : Review) (h : included_99fcf72dac5d_2 r) :
    assess check_99fcf72dac5d_2 r = .conflict ↔ r.usage check_99fcf72dac5d_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_99fcf72dac5d_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_99fcf72dac5d_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第十一条（节选）　县级以上的地方各级人民代表大会常务委员会代表工作委员会是常务委员会的代表工作机构。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_79188b42c64e_11 : Rule := ⟨"常务委员会的代表工作机构", "县级以上的地方各级人民代表大会常务委员会代表工作委员会"⟩
def included_79188b42c64e_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_79188b42c64e_11.term = .yes ∧
  r.description check_79188b42c64e_11.meaning = .yes
theorem rule_79188b42c64e_11 (r : Review) (h : included_79188b42c64e_11 r) :
    assess check_79188b42c64e_11 r = .conflict ↔ r.usage check_79188b42c64e_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_79188b42c64e_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_79188b42c64e_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第六十八条（节选）　杂粮包括甘薯、马铃薯、绿豆、高粱、大麦等谷物杂粮、杂豆和薯类。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3eec6a90b5bc_68 : Rule := ⟨"杂粮", "甘薯、马铃薯、绿豆、高粱、大麦等谷物杂粮、杂豆和薯类"⟩
def included_3eec6a90b5bc_68 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3eec6a90b5bc_68.term = .yes ∧
  r.description check_3eec6a90b5bc_68.meaning = .yes
theorem rule_3eec6a90b5bc_68 (r : Review) (h : included_3eec6a90b5bc_68 r) :
    assess check_3eec6a90b5bc_68 r = .conflict ↔ r.usage check_3eec6a90b5bc_68.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3eec6a90b5bc_68 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3eec6a90b5bc_68 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福建省街道人大工作委员会工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef503c2f24
原文节选
第二条（节选）　街道人大工作委员会是所属行政区的人民代表大会常务委员会在街道设立的工作机构，对常务委员会负责并报告工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_aa408d0115d7_2 : Rule := ⟨"所属行政区的人民代表大会常务委员会在街道设立的工作机构", "街道人大工作委员会"⟩
def included_aa408d0115d7_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_aa408d0115d7_2.term = .yes ∧
  r.description check_aa408d0115d7_2.meaning = .yes
theorem rule_aa408d0115d7_2 (r : Review) (h : included_aa408d0115d7_2 r) :
    assess check_aa408d0115d7_2 r = .conflict ↔ r.usage check_aa408d0115d7_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_aa408d0115d7_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_aa408d0115d7_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
