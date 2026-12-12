import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第二条（节选）　本市行政区域内建设绿色发展样板城市的相关活动，适用本条例。
地域与主事项核对
-/
def check_1445905ad4fa_2 : Rule := ⟨"本市行政区域内", "建设绿色发展样板城市的相关活动", none⟩
theorem rule_1445905ad4fa_2 (e : Evidence) :
    matched (review check_1445905ad4fa_2 e) ↔ (e check_1445905ad4fa_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1445905ad4fa_2).excluded = .no ∧
      ((e check_1445905ad4fa_2).primary "建设绿色发展样板城市的相关活动" = .yes ∨ extensionFact check_1445905ad4fa_2 (e check_1445905ad4fa_2) = .yes) :=
  review_iff check_1445905ad4fa_2 e
example : tests check_1445905ad4fa_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第二条（节选）　本市行政区域内的控制吸烟工作适用本条例。
地域与主事项核对
-/
def check_6468c4915423_2 : Rule := ⟨"本市行政区域内", "的控制吸烟工作", none⟩
theorem rule_6468c4915423_2 (e : Evidence) :
    matched (review check_6468c4915423_2 e) ↔ (e check_6468c4915423_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6468c4915423_2).excluded = .no ∧
      ((e check_6468c4915423_2).primary "的控制吸烟工作" = .yes ∨ extensionFact check_6468c4915423_2 (e check_6468c4915423_2) = .yes) :=
  review_iff check_6468c4915423_2 e
example : tests check_6468c4915423_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
