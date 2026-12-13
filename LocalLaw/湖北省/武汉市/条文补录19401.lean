import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第六十二条（节选）　公共供水，是指供水企业以公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水。
条内完整释义与用语一致性
-/
def check_91bbf04d9f30_62 : Rule :=
  ⟨"公共供水", "供水企业以公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水"⟩
theorem rule_91bbf04d9f30_62 (e : Review) :
    assess check_91bbf04d9f30_62 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_91bbf04d9f30_62.term = .yes ∧
      ((e.description check_91bbf04d9f30_62.meaning = .yes ∧ e.usage check_91bbf04d9f30_62.term = .no) ∨
       (e.description check_91bbf04d9f30_62.meaning = .no ∧ e.usage check_91bbf04d9f30_62.term = .yes)) :=
  conflict_iff check_91bbf04d9f30_62 e
example : tests check_91bbf04d9f30_62 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第二十二条（节选）　专项资金包括工会拨付、政府财政（行政）补助、社会捐赠等用于困难职工帮扶、劳模困难补助、助学帮扶等方面的资金。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c6bac84f89d1_22 : Rule := ⟨"专项资金", "工会拨付、政府财政（行政）补助、社会捐赠等用于困难职工帮扶、劳模困难补助、助学帮扶等方面的资金"⟩
def included_c6bac84f89d1_22 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c6bac84f89d1_22.term = .yes ∧
  r.description check_c6bac84f89d1_22.meaning = .yes
theorem rule_c6bac84f89d1_22 (r : Review) (h : included_c6bac84f89d1_22 r) :
    assess check_c6bac84f89d1_22 r = .conflict ↔ r.usage check_c6bac84f89d1_22.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c6bac84f89d1_22 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c6bac84f89d1_22 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第十八条（节选）　志愿服务的范围包括扶贫、济困、扶老、助残、恤幼、赈灾以及促进教育、科学、文化、卫生、体育、法治、环境保护等事业发展的活动。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_365b5dc7a592_18 : Rule := ⟨"志愿服务的范围", "扶贫、济困、扶老、助残、恤幼、赈灾以及促进教育、科学、文化、卫生、体育、法治、环境保护等事业发展的活动"⟩
def included_365b5dc7a592_18 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_365b5dc7a592_18.term = .yes ∧
  r.description check_365b5dc7a592_18.meaning = .yes
theorem rule_365b5dc7a592_18 (r : Review) (h : included_365b5dc7a592_18 r) :
    assess check_365b5dc7a592_18 r = .conflict ↔ r.usage check_365b5dc7a592_18.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_365b5dc7a592_18 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_365b5dc7a592_18 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第三十一条（节选）　志愿服务经费来源包括政府财政支持、基金会资助、社会捐助以及其他合法收入。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_365b5dc7a592_31 : Rule := ⟨"志愿服务经费来源", "政府财政支持、基金会资助、社会捐助以及其他合法收入"⟩
def included_365b5dc7a592_31 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_365b5dc7a592_31.term = .yes ∧
  r.description check_365b5dc7a592_31.meaning = .yes
theorem rule_365b5dc7a592_31 (r : Review) (h : included_365b5dc7a592_31 r) :
    assess check_365b5dc7a592_31 r = .conflict ↔ r.usage check_365b5dc7a592_31.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_365b5dc7a592_31 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_365b5dc7a592_31 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第五十七条（节选）　燃气设施，是指燃气管道设施和燃气场站。
条内完整释义与用语一致性
-/
def check_6d4f35d209c5_57 : Rule :=
  ⟨"燃气设施", "燃气管道设施和燃气场站"⟩
theorem rule_6d4f35d209c5_57 (e : Review) :
    assess check_6d4f35d209c5_57 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6d4f35d209c5_57.term = .yes ∧
      ((e.description check_6d4f35d209c5_57.meaning = .yes ∧ e.usage check_6d4f35d209c5_57.term = .no) ∨
       (e.description check_6d4f35d209c5_57.meaning = .no ∧ e.usage check_6d4f35d209c5_57.term = .yes)) :=
  conflict_iff check_6d4f35d209c5_57 e
example : tests check_6d4f35d209c5_57 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第十六条（节选）　风景区，是指武汉市东湖生态旅游风景区。
条内完整释义与用语一致性
-/
def check_4ed78de65167_16 : Rule :=
  ⟨"风景区", "武汉市东湖生态旅游风景区"⟩
theorem rule_4ed78de65167_16 (e : Review) :
    assess check_4ed78de65167_16 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4ed78de65167_16.term = .yes ∧
      ((e.description check_4ed78de65167_16.meaning = .yes ∧ e.usage check_4ed78de65167_16.term = .no) ∨
       (e.description check_4ed78de65167_16.meaning = .no ∧ e.usage check_4ed78de65167_16.term = .yes)) :=
  conflict_iff check_4ed78de65167_16 e
example : tests check_4ed78de65167_16 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第七十一条（节选）　轨道交通设施，包括轨道交通的路基、轨道、隧道、桥梁、车站、出入口、通道、通风亭、车辆段及控制中心、站场、车辆、机电设备、供电系统、通信信号系统、消防系统、供排水系统及其附属设施等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_172e9ad8f38b_71 : Rule := ⟨"轨道交通设施", "轨道交通的路基、轨道、隧道、桥梁、车站、出入口、通道、通风亭、车辆段及控制中心、站场、车辆、机电设备、供电系统、通信信号系统、消防系统、供排水系统及其附属设施等"⟩
def included_172e9ad8f38b_71 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_172e9ad8f38b_71.term = .yes ∧
  r.description check_172e9ad8f38b_71.meaning = .yes
theorem rule_172e9ad8f38b_71 (r : Review) (h : included_172e9ad8f38b_71 r) :
    assess check_172e9ad8f38b_71 r = .conflict ↔ r.usage check_172e9ad8f38b_71.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_172e9ad8f38b_71 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_172e9ad8f38b_71 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
