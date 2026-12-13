import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第十二条（节选）　苏州园林的保护管理区域分为保护范围和建设控制地带。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_86ca08137400_12 : Rule := ⟨"苏州园林的保护管理区域", "保护范围和建设控制地带"⟩
def included_86ca08137400_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_86ca08137400_12.term = .yes ∧
  r.description check_86ca08137400_12.meaning = .yes
theorem rule_86ca08137400_12 (r : Review) (h : included_86ca08137400_12 r) :
    assess check_86ca08137400_12 r = .conflict ↔ r.usage check_86ca08137400_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_86ca08137400_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_86ca08137400_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第二十三条（节选）　本条例所称各级各类学校和其他教育机构，是指本行政区域管辖的公办和民办的托儿所、幼儿园、普通中小学、中等专业学校、职业高中、技工学校、特殊学校、高等学校，青少年宫（青少年活动中心）和从事教育科学研究、电化教育、教育装备、招生考试等相关工作的教育机构以及其他非学历教育机构。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_841d0bc83b42_23 : Rule := ⟨"本条例所称各级各类学校和其他教育机构", "本行政区域管辖的公办和民办的托儿所、幼儿园、普通中小学、中等专业学校、职业高中、技工学校、特殊学校、高等学校，青少年宫（青少年活动中心）和从事教育科学研究、电化教育、教育装备、招生考试等相关工作的教育机构以及其他非学历教育机构"⟩
def included_841d0bc83b42_23 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_841d0bc83b42_23.term = .yes ∧
  r.description check_841d0bc83b42_23.meaning = .yes
theorem rule_841d0bc83b42_23 (r : Review) (h : included_841d0bc83b42_23 r) :
    assess check_841d0bc83b42_23 r = .conflict ↔ r.usage check_841d0bc83b42_23.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_841d0bc83b42_23 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_841d0bc83b42_23 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
