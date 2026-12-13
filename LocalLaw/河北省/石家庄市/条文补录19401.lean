import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第八条（节选）　全民健身设施包括公共体育设施和学校体育设施、居民住宅区的体育设施、经营性体育设施以及国家机关、企业事业单位和其他组织内部的体育设施等用于全民健身活动的建（构）筑物、场地和设备。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_538ab0144956_8 : Rule := ⟨"全民健身设施", "公共体育设施和学校体育设施、居民住宅区的体育设施、经营性体育设施以及国家机关、企业事业单位和其他组织内部的体育设施等用于全民健身活动的建（构）筑物、场地和设备"⟩
def included_538ab0144956_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_538ab0144956_8.term = .yes ∧
  r.description check_538ab0144956_8.meaning = .yes
theorem rule_538ab0144956_8 (r : Review) (h : included_538ab0144956_8 r) :
    assess check_538ab0144956_8 r = .conflict ↔ r.usage check_538ab0144956_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_538ab0144956_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_538ab0144956_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第三条（节选）　城市供水是指供水单位使用城市供水管道及其附属设施向城市居民和单位的生活、生产和其他各项建设提供用水。
条内完整释义与用语一致性
-/
def check_6b8c23510926_3 : Rule :=
  ⟨"城市供水", "供水单位使用城市供水管道及其附属设施向城市居民和单位的生活、生产和其他各项建设提供用水"⟩
theorem rule_6b8c23510926_3 (e : Review) :
    assess check_6b8c23510926_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6b8c23510926_3.term = .yes ∧
      ((e.description check_6b8c23510926_3.meaning = .yes ∧ e.usage check_6b8c23510926_3.term = .no) ∨
       (e.description check_6b8c23510926_3.meaning = .no ∧ e.usage check_6b8c23510926_3.term = .yes)) :=
  conflict_iff check_6b8c23510926_3 e
example : tests check_6b8c23510926_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第六十四条（节选）　本条例中城市绿线是指城市各类绿地范围的控制线。
条内完整释义与用语一致性
-/
def check_0e413a032353_64 : Rule :=
  ⟨"本条例中城市绿线", "城市各类绿地范围的控制线"⟩
theorem rule_0e413a032353_64 (e : Review) :
    assess check_0e413a032353_64 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0e413a032353_64.term = .yes ∧
      ((e.description check_0e413a032353_64.meaning = .yes ∧ e.usage check_0e413a032353_64.term = .no) ∨
       (e.description check_0e413a032353_64.meaning = .no ∧ e.usage check_0e413a032353_64.term = .yes)) :=
  conflict_iff check_0e413a032353_64 e
example : tests check_0e413a032353_64 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第六十一条（节选）　本条例中所称城市容貌标准包括国家、省、市公布的城市容貌标准、城市管理精细化标准等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8483990dde02_61 : Rule := ⟨"城市容貌标准", "国家、省、市公布的城市容貌标准、城市管理精细化标准等"⟩
def included_8483990dde02_61 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8483990dde02_61.term = .yes ∧
  r.description check_8483990dde02_61.meaning = .yes
theorem rule_8483990dde02_61 (r : Review) (h : included_8483990dde02_61 r) :
    assess check_8483990dde02_61 r = .conflict ↔ r.usage check_8483990dde02_61.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8483990dde02_61 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8483990dde02_61 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第八十六条（节选）　环境敏感区是指依法设立的各级各类自然、文化保护地，以及对建设项目的某类污染因子或者生态影响因子特别敏感的区域。
条内完整释义与用语一致性
-/
def check_685506ab50f3_86 : Rule :=
  ⟨"环境敏感区", "依法设立的各级各类自然、文化保护地，以及对建设项目的某类污染因子或者生态影响因子特别敏感的区域"⟩
theorem rule_685506ab50f3_86 (e : Review) :
    assess check_685506ab50f3_86 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_685506ab50f3_86.term = .yes ∧
      ((e.description check_685506ab50f3_86.meaning = .yes ∧ e.usage check_685506ab50f3_86.term = .no) ∨
       (e.description check_685506ab50f3_86.meaning = .no ∧ e.usage check_685506ab50f3_86.term = .yes)) :=
  conflict_iff check_685506ab50f3_86 e
example : tests check_685506ab50f3_86 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第六条（节选）　本市教育设施规划包括市区教育设施专项规划和县域教育设施专项规划。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_cf6832bcf45d_6 : Rule := ⟨"本市教育设施规划", "市区教育设施专项规划和县域教育设施专项规划"⟩
def included_cf6832bcf45d_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_cf6832bcf45d_6.term = .yes ∧
  r.description check_cf6832bcf45d_6.meaning = .yes
theorem rule_cf6832bcf45d_6 (r : Review) (h : included_cf6832bcf45d_6 r) :
    assess check_cf6832bcf45d_6 r = .conflict ↔ r.usage check_cf6832bcf45d_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_cf6832bcf45d_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_cf6832bcf45d_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第五十七条（节选）　本条例所称生活垃圾收集设施包括垃圾收集站、转运站、可回收垃圾房等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_675c1008128c_57 : Rule := ⟨"生活垃圾收集设施", "垃圾收集站、转运站、可回收垃圾房等"⟩
def included_675c1008128c_57 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_675c1008128c_57.term = .yes ∧
  r.description check_675c1008128c_57.meaning = .yes
theorem rule_675c1008128c_57 (r : Review) (h : included_675c1008128c_57 r) :
    assess check_675c1008128c_57 r = .conflict ↔ r.usage check_675c1008128c_57.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_675c1008128c_57 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_675c1008128c_57 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第三条（节选）　肉品管理，是指对用于肉品生产经营的畜禽的购销、运输、存留、屠宰及肉品的加工、贮藏、运输、购销等生产经营活动（以下简称生产经营）的管理。
条内完整释义与用语一致性
-/
def check_05399d7e0318_3 : Rule :=
  ⟨"肉品管理", "对用于肉品生产经营的畜禽的购销、运输、存留、屠宰及肉品的加工、贮藏、运输、购销等生产经营活动（以下简称生产经营）的管理"⟩
theorem rule_05399d7e0318_3 (e : Review) :
    assess check_05399d7e0318_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_05399d7e0318_3.term = .yes ∧
      ((e.description check_05399d7e0318_3.meaning = .yes ∧ e.usage check_05399d7e0318_3.term = .no) ∨
       (e.description check_05399d7e0318_3.meaning = .no ∧ e.usage check_05399d7e0318_3.term = .yes)) :=
  conflict_iff check_05399d7e0318_3 e
example : tests check_05399d7e0318_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
