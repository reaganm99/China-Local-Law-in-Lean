import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《太原市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405
原文节选
第二条（节选）　街道工作委员会是区（市）人民代表大会常务委员会的工作机构，在区（市）人民代表大会常务委员会的领导下开展工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_88cca4dc22a5_2 : Rule := ⟨"区（市）人民代表大会常务委员会的工作机构", "街道工作委员会"⟩
def included_88cca4dc22a5_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_88cca4dc22a5_2.term = .yes ∧
  r.description check_88cca4dc22a5_2.meaning = .yes
theorem rule_88cca4dc22a5_2 (r : Review) (h : included_88cca4dc22a5_2 r) :
    assess check_88cca4dc22a5_2 r = .conflict ↔ r.usage check_88cca4dc22a5_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_88cca4dc22a5_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_88cca4dc22a5_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第二十三条（节选）　本办法第二条所称“城市”，是指国家按行政建制设立的市、镇。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8a78364c442b_23 : Rule := ⟨"本办法第二条所称“城市”", "国家按行政建制设立的市、镇"⟩
def included_8a78364c442b_23 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8a78364c442b_23.term = .yes ∧
  r.description check_8a78364c442b_23.meaning = .yes
theorem rule_8a78364c442b_23 (r : Review) (h : included_8a78364c442b_23 r) :
    assess check_8a78364c442b_23 r = .conflict ↔ r.usage check_8a78364c442b_23.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8a78364c442b_23 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8a78364c442b_23 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第三十一条（节选）　房地产抵押包括一般抵押、最高额抵押、在建工程抵押、预购商品房抵押。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e25811167d23_31 : Rule := ⟨"房地产抵押", "一般抵押、最高额抵押、在建工程抵押、预购商品房抵押"⟩
def included_e25811167d23_31 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e25811167d23_31.term = .yes ∧
  r.description check_e25811167d23_31.meaning = .yes
theorem rule_e25811167d23_31 (r : Review) (h : included_e25811167d23_31 r) :
    assess check_e25811167d23_31 r = .conflict ↔ r.usage check_e25811167d23_31.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e25811167d23_31 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e25811167d23_31 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
