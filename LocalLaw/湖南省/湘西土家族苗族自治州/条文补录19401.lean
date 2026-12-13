import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第十三条（节选）　浦市历史文化名镇保护对象包括核心区和建设控制地带的文物保护单位、历史建筑、非物质文化遗产以及与浦市历史文化名镇密切相关的自然地貌、水系及法律法规规定的其他保护对象。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e88c8f675ce4_13 : Rule := ⟨"浦市历史文化名镇保护对象", "核心区和建设控制地带的文物保护单位、历史建筑、非物质文化遗产以及与浦市历史文化名镇密切相关的自然地貌、水系及法律法规规定的其他保护对象"⟩
def included_e88c8f675ce4_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e88c8f675ce4_13.term = .yes ∧
  r.description check_e88c8f675ce4_13.meaning = .yes
theorem rule_e88c8f675ce4_13 (r : Review) (h : included_e88c8f675ce4_13 r) :
    assess check_e88c8f675ce4_13 r = .conflict ↔ r.usage check_e88c8f675ce4_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e88c8f675ce4_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e88c8f675ce4_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第十二条（节选）　边城历史文化名镇保护对象包括保护范围内的文物保护单位、历史建筑，非物质文化遗产，以及与边城历史文化名镇密切相关的自然地貌、水系等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_175780ba3bc3_12 : Rule := ⟨"边城历史文化名镇保护对象", "保护范围内的文物保护单位、历史建筑，非物质文化遗产，以及与边城历史文化名镇密切相关的自然地貌、水系等"⟩
def included_175780ba3bc3_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_175780ba3bc3_12.term = .yes ∧
  r.description check_175780ba3bc3_12.meaning = .yes
theorem rule_175780ba3bc3_12 (r : Review) (h : included_175780ba3bc3_12 r) :
    assess check_175780ba3bc3_12 r = .conflict ↔ r.usage check_175780ba3bc3_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_175780ba3bc3_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_175780ba3bc3_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
