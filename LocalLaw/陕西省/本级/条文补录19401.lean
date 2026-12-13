import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第二十三条（节选）　道路停车泊位是指依法在城市道路上设置的停放机动车的场所。
条内完整释义与用语一致性
-/
def check_36bb073df22f_23 : Rule :=
  ⟨"道路停车泊位", "依法在城市道路上设置的停放机动车的场所"⟩
theorem rule_36bb073df22f_23 (e : Review) :
    assess check_36bb073df22f_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_36bb073df22f_23.term = .yes ∧
      ((e.description check_36bb073df22f_23.meaning = .yes ∧ e.usage check_36bb073df22f_23.term = .no) ∨
       (e.description check_36bb073df22f_23.meaning = .no ∧ e.usage check_36bb073df22f_23.term = .yes)) :=
  conflict_iff check_36bb073df22f_23 e
example : tests check_36bb073df22f_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第三条（节选）　本条例所称果品包括水果、干果。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b0d0a0fc89a5_3 : Rule := ⟨"果品", "水果、干果"⟩
def included_b0d0a0fc89a5_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b0d0a0fc89a5_3.term = .yes ∧
  r.description check_b0d0a0fc89a5_3.meaning = .yes
theorem rule_b0d0a0fc89a5_3 (r : Review) (h : included_b0d0a0fc89a5_3 r) :
    assess check_b0d0a0fc89a5_3 r = .conflict ↔ r.usage check_b0d0a0fc89a5_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b0d0a0fc89a5_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b0d0a0fc89a5_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第二条（节选）　本条例所称煤炭、石油、天然气开发，包括煤炭、石油、天然气的勘探、开采、储存、运输和净化加工。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_92a292533651_2 : Rule := ⟨"煤炭、石油、天然气开发", "煤炭、石油、天然气的勘探、开采、储存、运输和净化加工"⟩
def included_92a292533651_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_92a292533651_2.term = .yes ∧
  r.description check_92a292533651_2.meaning = .yes
theorem rule_92a292533651_2 (r : Review) (h : included_92a292533651_2 r) :
    assess check_92a292533651_2 r = .conflict ↔ r.usage check_92a292533651_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_92a292533651_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_92a292533651_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第十七条（节选）　科普工作者包括专业科普工作者和非专业科普工作者。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e3264b2340ff_17 : Rule := ⟨"科普工作者", "专业科普工作者和非专业科普工作者"⟩
def included_e3264b2340ff_17 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e3264b2340ff_17.term = .yes ∧
  r.description check_e3264b2340ff_17.meaning = .yes
theorem rule_e3264b2340ff_17 (r : Review) (h : included_e3264b2340ff_17 r) :
    assess check_e3264b2340ff_17 r = .conflict ↔ r.usage check_e3264b2340ff_17.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e3264b2340ff_17 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e3264b2340ff_17 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第三条（节选）　本条例所保护的野生植物，是指原生地天然生长的珍贵植物和原生地天然生长并具有重要经济、科学、文化价值的濒危、稀有植物。
条内完整释义与用语一致性
-/
def check_dfa9e110d150_3 : Rule :=
  ⟨"本条例所保护的野生植物", "原生地天然生长的珍贵植物和原生地天然生长并具有重要经济、科学、文化价值的濒危、稀有植物"⟩
theorem rule_dfa9e110d150_3 (e : Review) :
    assess check_dfa9e110d150_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dfa9e110d150_3.term = .yes ∧
      ((e.description check_dfa9e110d150_3.meaning = .yes ∧ e.usage check_dfa9e110d150_3.term = .no) ∨
       (e.description check_dfa9e110d150_3.meaning = .no ∧ e.usage check_dfa9e110d150_3.term = .yes)) :=
  conflict_iff check_dfa9e110d150_3 e
example : tests check_dfa9e110d150_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
