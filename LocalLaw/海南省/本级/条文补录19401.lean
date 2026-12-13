import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第二十八条（节选）　本条例所称城市桥涵设施包括各种桥梁、涵洞、地道，以及桥上和地道内的照明灯具、桥名牌、吨位牌等桥涵附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_814bb514de71_28 : Rule := ⟨"城市桥涵设施", "各种桥梁、涵洞、地道，以及桥上和地道内的照明灯具、桥名牌、吨位牌等桥涵附属设施"⟩
def included_814bb514de71_28 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_814bb514de71_28.term = .yes ∧
  r.description check_814bb514de71_28.meaning = .yes
theorem rule_814bb514de71_28 (r : Review) (h : included_814bb514de71_28 r) :
    assess check_814bb514de71_28 r = .conflict ↔ r.usage check_814bb514de71_28.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_814bb514de71_28 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_814bb514de71_28 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第三十二条（节选）　本条例所称城市排水设施包括雨水管道、污水管道、雨水污水合流管道、明沟、暗渠、泵站、污水处理厂及其附属设施等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_814bb514de71_32 : Rule := ⟨"城市排水设施", "雨水管道、污水管道、雨水污水合流管道、明沟、暗渠、泵站、污水处理厂及其附属设施等"⟩
def included_814bb514de71_32 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_814bb514de71_32.term = .yes ∧
  r.description check_814bb514de71_32.meaning = .yes
theorem rule_814bb514de71_32 (r : Review) (h : included_814bb514de71_32 r) :
    assess check_814bb514de71_32 r = .conflict ↔ r.usage check_814bb514de71_32.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_814bb514de71_32 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_814bb514de71_32 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第三十七条（节选）　本条例所称城市防洪设施包括城市防洪堤坝、河道、防洪墙、防潮堤岸、排涝泵站、排洪道及其附属设施等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_814bb514de71_37 : Rule := ⟨"城市防洪设施", "城市防洪堤坝、河道、防洪墙、防潮堤岸、排涝泵站、排洪道及其附属设施等"⟩
def included_814bb514de71_37 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_814bb514de71_37.term = .yes ∧
  r.description check_814bb514de71_37.meaning = .yes
theorem rule_814bb514de71_37 (r : Review) (h : included_814bb514de71_37 r) :
    assess check_814bb514de71_37 r = .conflict ↔ r.usage check_814bb514de71_37.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_814bb514de71_37 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_814bb514de71_37 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第四十一条（节选）　本条例所称城市道路照明设施包括城市道路、桥梁、广场、公共绿地等处的照明设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_814bb514de71_41 : Rule := ⟨"城市道路照明设施", "城市道路、桥梁、广场、公共绿地等处的照明设施"⟩
def included_814bb514de71_41 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_814bb514de71_41.term = .yes ∧
  r.description check_814bb514de71_41.meaning = .yes
theorem rule_814bb514de71_41 (r : Review) (h : included_814bb514de71_41 r) :
    assess check_814bb514de71_41 r = .conflict ↔ r.usage check_814bb514de71_41.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_814bb514de71_41 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_814bb514de71_41 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第六条（节选）　本条例规定的缴费年限包括实际缴费年限和视同缴费年限。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_42f4603e0bfc_6 : Rule := ⟨"本条例规定的缴费年限", "实际缴费年限和视同缴费年限"⟩
def included_42f4603e0bfc_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_42f4603e0bfc_6.term = .yes ∧
  r.description check_42f4603e0bfc_6.meaning = .yes
theorem rule_42f4603e0bfc_6 (r : Review) (h : included_42f4603e0bfc_6 r) :
    assess check_42f4603e0bfc_6 r = .conflict ↔ r.usage check_42f4603e0bfc_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_42f4603e0bfc_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_42f4603e0bfc_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第六十四条（节选）　本条例所称审计人员，包括审计机关的审计人员，审计机关依法聘请的具有专业技术资格的人员和委托的法定专业鉴定机构、中介机构的工作人员。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c1ad6430e66b_64 : Rule := ⟨"审计人员", "审计机关的审计人员，审计机关依法聘请的具有专业技术资格的人员和委托的法定专业鉴定机构、中介机构的工作人员"⟩
def included_c1ad6430e66b_64 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c1ad6430e66b_64.term = .yes ∧
  r.description check_c1ad6430e66b_64.meaning = .yes
theorem rule_c1ad6430e66b_64 (r : Review) (h : included_c1ad6430e66b_64 r) :
    assess check_c1ad6430e66b_64 r = .conflict ↔ r.usage check_c1ad6430e66b_64.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c1ad6430e66b_64 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c1ad6430e66b_64 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第二条（节选）　旅游景区是指为旅游者提供游览服务、有明确的管理界限的场所或者区域。
条内完整释义与用语一致性
-/
def check_1b2cdf90fd3b_2 : Rule :=
  ⟨"旅游景区", "为旅游者提供游览服务、有明确的管理界限的场所或者区域"⟩
theorem rule_1b2cdf90fd3b_2 (e : Review) :
    assess check_1b2cdf90fd3b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1b2cdf90fd3b_2.term = .yes ∧
      ((e.description check_1b2cdf90fd3b_2.meaning = .yes ∧ e.usage check_1b2cdf90fd3b_2.term = .no) ∨
       (e.description check_1b2cdf90fd3b_2.meaning = .no ∧ e.usage check_1b2cdf90fd3b_2.term = .yes)) :=
  conflict_iff check_1b2cdf90fd3b_2 e
example : tests check_1b2cdf90fd3b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第三条（节选）　本规定所称河湖，包括江河、湖泊、水库、山塘、渠道等水体。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_74a952cfd2f9_3 : Rule := ⟨"河湖", "江河、湖泊、水库、山塘、渠道等水体"⟩
def included_74a952cfd2f9_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_74a952cfd2f9_3.term = .yes ∧
  r.description check_74a952cfd2f9_3.meaning = .yes
theorem rule_74a952cfd2f9_3 (r : Review) (h : included_74a952cfd2f9_3 r) :
    assess check_74a952cfd2f9_3 r = .conflict ↔ r.usage check_74a952cfd2f9_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_74a952cfd2f9_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_74a952cfd2f9_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
