import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第二条（节选）　本条例适用于本市行政区域内城市建成区的市容和环境卫生的管理。
地域与主事项核对
-/
def check_4a0e015fb313_2 : Rule := ⟨"本市行政区域内", "城市建成区的市容和环境卫生的管理", none⟩
theorem rule_4a0e015fb313_2 (e : Evidence) :
    matched (review check_4a0e015fb313_2 e) ↔ (e check_4a0e015fb313_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4a0e015fb313_2).excluded = .no ∧
      ((e check_4a0e015fb313_2).primary "城市建成区的市容和环境卫生的管理" = .yes ∨ extensionFact check_4a0e015fb313_2 (e check_4a0e015fb313_2) = .yes) :=
  review_iff check_4a0e015fb313_2 e
example : tests check_4a0e015fb313_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第二条（节选）　本市行政区域内小微企业普惠金融服务促进的相关活动，适用本条例。
地域与主事项核对
-/
def check_bc11b548a2a2_2 : Rule := ⟨"本市行政区域内", "小微企业普惠金融服务促进的相关活动", none⟩
theorem rule_bc11b548a2a2_2 (e : Evidence) :
    matched (review check_bc11b548a2a2_2 e) ↔ (e check_bc11b548a2a2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bc11b548a2a2_2).excluded = .no ∧
      ((e check_bc11b548a2a2_2).primary "小微企业普惠金融服务促进的相关活动" = .yes ∨ extensionFact check_bc11b548a2a2_2 (e check_bc11b548a2a2_2) = .yes) :=
  review_iff check_bc11b548a2a2_2 e
example : tests check_bc11b548a2a2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第二条（节选）　本市行政区域内提高技术工人待遇相关活动适用本规定。
地域与主事项核对
-/
def check_027ae7662446_2 : Rule := ⟨"本市行政区域内", "提高技术工人待遇相关活动", none⟩
theorem rule_027ae7662446_2 (e : Evidence) :
    matched (review check_027ae7662446_2 e) ↔ (e check_027ae7662446_2).withinArea "本市行政区域内" = .yes ∧
      (e check_027ae7662446_2).excluded = .no ∧
      ((e check_027ae7662446_2).primary "提高技术工人待遇相关活动" = .yes ∨ extensionFact check_027ae7662446_2 (e check_027ae7662446_2) = .yes) :=
  review_iff check_027ae7662446_2 e
example : tests check_027ae7662446_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第二条（节选）　本市行政区域内的物业管理、使用及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_2a6797460486_2 : Rule := ⟨"本市行政区域内", "的物业管理、使用", (some "及其监督管理")⟩
theorem rule_2a6797460486_2 (e : Evidence) :
    matched (review check_2a6797460486_2 e) ↔ (e check_2a6797460486_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2a6797460486_2).excluded = .no ∧
      ((e check_2a6797460486_2).primary "的物业管理、使用" = .yes ∨ extensionFact check_2a6797460486_2 (e check_2a6797460486_2) = .yes) :=
  review_iff check_2a6797460486_2 e
example : tests check_2a6797460486_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
