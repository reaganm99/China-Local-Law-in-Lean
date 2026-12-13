import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第三十九条（节选）　本条例所称供热用热设施，包括热电厂、锅炉房、换热站、泵站、供热管网、阀门室（进户井）、热计量器具（热量表）、锁闭阀、温控装置、室内管道、散热器及附件等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_374104cb7bb5_39 : Rule := ⟨"供热用热设施", "热电厂、锅炉房、换热站、泵站、供热管网、阀门室（进户井）、热计量器具（热量表）、锁闭阀、温控装置、室内管道、散热器及附件等"⟩
def included_374104cb7bb5_39 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_374104cb7bb5_39.term = .yes ∧
  r.description check_374104cb7bb5_39.meaning = .yes
theorem rule_374104cb7bb5_39 (r : Review) (h : included_374104cb7bb5_39 r) :
    assess check_374104cb7bb5_39 r = .conflict ↔ r.usage check_374104cb7bb5_39.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_374104cb7bb5_39 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_374104cb7bb5_39 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第三条（节选）　本条例所称城市市容管理，包括城市道路及公共设施、建筑物和构筑物、施工场地、广告设施与标识、机动车与机动车停车场的容貌管理。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9298c057eda6_3 : Rule := ⟨"城市市容管理", "城市道路及公共设施、建筑物和构筑物、施工场地、广告设施与标识、机动车与机动车停车场的容貌管理"⟩
def included_9298c057eda6_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9298c057eda6_3.term = .yes ∧
  r.description check_9298c057eda6_3.meaning = .yes
theorem rule_9298c057eda6_3 (r : Review) (h : included_9298c057eda6_3 r) :
    assess check_9298c057eda6_3 r = .conflict ↔ r.usage check_9298c057eda6_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9298c057eda6_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9298c057eda6_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第三条（节选）　本条例所称城市市政设施包括城市道路、排水和城市照明设施及其附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ab2ca66d99b5_3 : Rule := ⟨"城市市政设施", "城市道路、排水和城市照明设施及其附属设施"⟩
def included_ab2ca66d99b5_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ab2ca66d99b5_3.term = .yes ∧
  r.description check_ab2ca66d99b5_3.meaning = .yes
theorem rule_ab2ca66d99b5_3 (r : Review) (h : included_ab2ca66d99b5_3 r) :
    assess check_ab2ca66d99b5_3 r = .conflict ↔ r.usage check_ab2ca66d99b5_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ab2ca66d99b5_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ab2ca66d99b5_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第四十六条（节选）　封建迷信殡葬用品，是指殡葬活动中使用的纸（绢）牛、纸（绢）马、纸（绢）人、纸钱、黄寿纸（黄裱纸）、冥纸、冥币、纸制金银锭以及各种仿制的房、车、家电、家具等。
条内完整释义与用语一致性
-/
def check_e2dbbb55ca39_46 : Rule :=
  ⟨"封建迷信殡葬用品", "殡葬活动中使用的纸（绢）牛、纸（绢）马、纸（绢）人、纸钱、黄寿纸（黄裱纸）、冥纸、冥币、纸制金银锭以及各种仿制的房、车、家电、家具等"⟩
theorem rule_e2dbbb55ca39_46 (e : Review) :
    assess check_e2dbbb55ca39_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e2dbbb55ca39_46.term = .yes ∧
      ((e.description check_e2dbbb55ca39_46.meaning = .yes ∧ e.usage check_e2dbbb55ca39_46.term = .no) ∨
       (e.description check_e2dbbb55ca39_46.meaning = .no ∧ e.usage check_e2dbbb55ca39_46.term = .yes)) :=
  conflict_iff check_e2dbbb55ca39_46 e
example : tests check_e2dbbb55ca39_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第三条（节选）　本条例所称水资源，包括地表水和地下水（含地热水、矿泉水）。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0e48293ea89e_3 : Rule := ⟨"水资源", "地表水和地下水（含地热水、矿泉水）"⟩
def included_0e48293ea89e_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0e48293ea89e_3.term = .yes ∧
  r.description check_0e48293ea89e_3.meaning = .yes
theorem rule_0e48293ea89e_3 (r : Review) (h : included_0e48293ea89e_3 r) :
    assess check_0e48293ea89e_3 r = .conflict ↔ r.usage check_0e48293ea89e_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0e48293ea89e_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0e48293ea89e_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
