import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第二条（节选）　本条例所称出租汽车包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ad6801cd932a_2 : Rule := ⟨"出租汽车", "巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）"⟩
def included_ad6801cd932a_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ad6801cd932a_2.term = .yes ∧
  r.description check_ad6801cd932a_2.meaning = .yes
theorem rule_ad6801cd932a_2 (r : Review) (h : included_ad6801cd932a_2 r) :
    assess check_ad6801cd932a_2 r = .conflict ↔ r.usage check_ad6801cd932a_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ad6801cd932a_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ad6801cd932a_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第三条（节选）　浮山森林公园的范围为浮山绿线的围合区域，包括浮山、徐家东山、凯旋山庄北山、麦岛小北山。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a10912f5ae98_3 : Rule := ⟨"浮山森林公园的范围为浮山绿线的围合区域", "浮山、徐家东山、凯旋山庄北山、麦岛小北山"⟩
def included_a10912f5ae98_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a10912f5ae98_3.term = .yes ∧
  r.description check_a10912f5ae98_3.meaning = .yes
theorem rule_a10912f5ae98_3 (r : Review) (h : included_a10912f5ae98_3 r) :
    assess check_a10912f5ae98_3 r = .conflict ↔ r.usage check_a10912f5ae98_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a10912f5ae98_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a10912f5ae98_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第三十三条（节选）　控制保护区、特别保护区范围包括地上和地下。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b80a31a8a63a_33 : Rule := ⟨"控制保护区、特别保护区范围", "地上和地下"⟩
def included_b80a31a8a63a_33 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b80a31a8a63a_33.term = .yes ∧
  r.description check_b80a31a8a63a_33.meaning = .yes
theorem rule_b80a31a8a63a_33 (r : Review) (h : included_b80a31a8a63a_33 r) :
    assess check_b80a31a8a63a_33 r = .conflict ↔ r.usage check_b80a31a8a63a_33.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b80a31a8a63a_33 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b80a31a8a63a_33 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
