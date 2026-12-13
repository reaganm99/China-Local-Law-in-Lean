import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第三十三条（节选）　本条例所称各级财政预算内农业资金是指：农业基本建设投资，支援农村生产支出和农业综合开发及各项农业事业费，农业企业挖潜改造资金，农业科技三项费用，农业科学教育事业费，支农周转金，以及支援不发达地区资金等直接用于农业的财政资金。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f9c95c2d7e41_33 : Rule := ⟨"各级财政预算内农业资金", "：农业基本建设投资，支援农村生产支出和农业综合开发及各项农业事业费，农业企业挖潜改造资金，农业科技三项费用，农业科学教育事业费，支农周转金，以及支援不发达地区资金等直接用于农业的财政资金"⟩
def included_f9c95c2d7e41_33 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f9c95c2d7e41_33.term = .yes ∧
  r.description check_f9c95c2d7e41_33.meaning = .yes
theorem rule_f9c95c2d7e41_33 (r : Review) (h : included_f9c95c2d7e41_33 r) :
    assess check_f9c95c2d7e41_33 r = .conflict ↔ r.usage check_f9c95c2d7e41_33.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f9c95c2d7e41_33 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f9c95c2d7e41_33 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第二条（节选）　本办法所称的国家通用语言文字是普通话和规范汉字。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7c0a4edf3beb_2 : Rule := ⟨"国家通用语言文字", "普通话和规范汉字"⟩
def included_7c0a4edf3beb_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7c0a4edf3beb_2.term = .yes ∧
  r.description check_7c0a4edf3beb_2.meaning = .yes
theorem rule_7c0a4edf3beb_2 (r : Review) (h : included_7c0a4edf3beb_2 r) :
    assess check_7c0a4edf3beb_2 r = .conflict ↔ r.usage check_7c0a4edf3beb_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7c0a4edf3beb_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7c0a4edf3beb_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第四十九条（节选）　本条例所称木材包括:原木、锯材、竹材、木片、胶合板、商品薪材、木炭、大宗木竹半成品。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_16e65e9f344c_49 : Rule := ⟨"木材", ":原木、锯材、竹材、木片、胶合板、商品薪材、木炭、大宗木竹半成品"⟩
def included_16e65e9f344c_49 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_16e65e9f344c_49.term = .yes ∧
  r.description check_16e65e9f344c_49.meaning = .yes
theorem rule_16e65e9f344c_49 (r : Review) (h : included_16e65e9f344c_49 r) :
    assess check_16e65e9f344c_49 r = .conflict ↔ r.usage check_16e65e9f344c_49.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_16e65e9f344c_49 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_16e65e9f344c_49 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
