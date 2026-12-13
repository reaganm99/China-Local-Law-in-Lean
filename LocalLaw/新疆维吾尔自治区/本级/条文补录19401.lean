import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第二十一条（节选）　养护工程包括预防养护工程、修复养护工程和应急养护工程。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2cee74f49287_21 : Rule := ⟨"养护工程", "预防养护工程、修复养护工程和应急养护工程"⟩
def included_2cee74f49287_21 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2cee74f49287_21.term = .yes ∧
  r.description check_2cee74f49287_21.meaning = .yes
theorem rule_2cee74f49287_21 (r : Review) (h : included_2cee74f49287_21 r) :
    assess check_2cee74f49287_21 r = .conflict ↔ r.usage check_2cee74f49287_21.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2cee74f49287_21 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2cee74f49287_21 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第三条（节选）　本条例所称坎儿井包括坎儿井水源和竖井、暗渠、龙口（出水口）、明渠、蓄水池等构成的地下水利工程以及坎儿井文化遗产。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b4af8d981ad3_3 : Rule := ⟨"坎儿井", "坎儿井水源和竖井、暗渠、龙口（出水口）、明渠、蓄水池等构成的地下水利工程以及坎儿井文化遗产"⟩
def included_b4af8d981ad3_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b4af8d981ad3_3.term = .yes ∧
  r.description check_b4af8d981ad3_3.meaning = .yes
theorem rule_b4af8d981ad3_3 (r : Review) (h : included_b4af8d981ad3_3 r) :
    assess check_b4af8d981ad3_3 r = .conflict ↔ r.usage check_b4af8d981ad3_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b4af8d981ad3_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b4af8d981ad3_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第十九条（节选）　宗教活动场所包括寺观教堂和其他固定宗教活动处所。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bffa01816302_19 : Rule := ⟨"宗教活动场所", "寺观教堂和其他固定宗教活动处所"⟩
def included_bffa01816302_19 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bffa01816302_19.term = .yes ∧
  r.description check_bffa01816302_19.meaning = .yes
theorem rule_bffa01816302_19 (r : Review) (h : included_bffa01816302_19 r) :
    assess check_bffa01816302_19 r = .conflict ↔ r.usage check_bffa01816302_19.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bffa01816302_19 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bffa01816302_19 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
