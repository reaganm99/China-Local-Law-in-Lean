import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第二条（节选）　本规定所称代表建议、批评和意见，是指代表在省人民代表大会会议期间和闭会期间向省人民代表大会及其常务委员会提出的对各方面工作的建议、批评和意见。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_79caa0aa885c_2 : Rule := ⟨"本规定所称代表建议、批评和意见", "代表在省人民代表大会会议期间和闭会期间向省人民代表大会及其常务委员会提出的对各方面工作的建议、批评和意见"⟩
def included_79caa0aa885c_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_79caa0aa885c_2.term = .yes ∧
  r.description check_79caa0aa885c_2.meaning = .yes
theorem rule_79caa0aa885c_2 (r : Review) (h : included_79caa0aa885c_2 r) :
    assess check_79caa0aa885c_2 r = .conflict ↔ r.usage check_79caa0aa885c_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_79caa0aa885c_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_79caa0aa885c_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第二十四条（节选）　仲裁庭审理劳动人事争议案件所依据的证据包括当事人陈述、书证、物证、视听资料、电子数据、证人证言、鉴定意见、勘验笔录。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ab03911eb670_24 : Rule := ⟨"仲裁庭审理劳动人事争议案件所依据的证据", "当事人陈述、书证、物证、视听资料、电子数据、证人证言、鉴定意见、勘验笔录"⟩
def included_ab03911eb670_24 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ab03911eb670_24.term = .yes ∧
  r.description check_ab03911eb670_24.meaning = .yes
theorem rule_ab03911eb670_24 (r : Review) (h : included_ab03911eb670_24 r) :
    assess check_ab03911eb670_24 r = .conflict ↔ r.usage check_ab03911eb670_24.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ab03911eb670_24 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ab03911eb670_24 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第九条（节选）　基本医疗保险包括职工基本医疗保险和城乡居民基本医疗保险。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_52971fd3a364_9 : Rule := ⟨"基本医疗保险", "职工基本医疗保险和城乡居民基本医疗保险"⟩
def included_52971fd3a364_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_52971fd3a364_9.term = .yes ∧
  r.description check_52971fd3a364_9.meaning = .yes
theorem rule_52971fd3a364_9 (r : Review) (h : included_52971fd3a364_9 r) :
    assess check_52971fd3a364_9 r = .conflict ↔ r.usage check_52971fd3a364_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_52971fd3a364_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_52971fd3a364_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第六十二条（节选）　本条例所称采伐，包括采挖。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1c112990b7c6_62 : Rule := ⟨"本条例所称采伐", "采挖"⟩
def included_1c112990b7c6_62 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1c112990b7c6_62.term = .yes ∧
  r.description check_1c112990b7c6_62.meaning = .yes
theorem rule_1c112990b7c6_62 (r : Review) (h : included_1c112990b7c6_62 r) :
    assess check_1c112990b7c6_62 r = .conflict ↔ r.usage check_1c112990b7c6_62.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1c112990b7c6_62 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1c112990b7c6_62 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第三条（节选）　本条例所管辖的钱塘江河道包括平湖金丝娘桥与慈溪庵东的连线以上的钱塘江干流和支流。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8361e885f9b8_3 : Rule := ⟨"本条例所管辖的钱塘江河道", "平湖金丝娘桥与慈溪庵东的连线以上的钱塘江干流和支流"⟩
def included_8361e885f9b8_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8361e885f9b8_3.term = .yes ∧
  r.description check_8361e885f9b8_3.meaning = .yes
theorem rule_8361e885f9b8_3 (r : Review) (h : included_8361e885f9b8_3 r) :
    assess check_8361e885f9b8_3 r = .conflict ↔ r.usage check_8361e885f9b8_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8361e885f9b8_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8361e885f9b8_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
