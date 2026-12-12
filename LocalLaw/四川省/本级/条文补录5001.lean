import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第二条（节选）　在本省行政区域内从事土地沙化的预防、沙化土地的治理和开发利用活动，适用本实施办法。
地域与主事项核对
-/
def check_5b0557a60770_2 : Rule := ⟨"本省行政区域内", "从事土地沙化的预防、沙化土地的治理和开发利用活动", none⟩
theorem rule_5b0557a60770_2 (e : Evidence) :
    matched (review check_5b0557a60770_2 e) ↔ (e check_5b0557a60770_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5b0557a60770_2).excluded = .no ∧
      ((e check_5b0557a60770_2).primary "从事土地沙化的预防、沙化土地的治理和开发利用活动" = .yes ∨ extensionFact check_5b0557a60770_2 (e check_5b0557a60770_2) = .yes) :=
  review_iff check_5b0557a60770_2 e
example : tests check_5b0557a60770_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第二条（节选）　在本省行政区域内从事防洪以及与防洪有关的活动，适用本实施办法。
地域与主事项核对
-/
def check_45377f78dd0a_2 : Rule := ⟨"本省行政区域内", "从事防洪以及与防洪有关的活动", none⟩
theorem rule_45377f78dd0a_2 (e : Evidence) :
    matched (review check_45377f78dd0a_2 e) ↔ (e check_45377f78dd0a_2).withinArea "本省行政区域内" = .yes ∧
      (e check_45377f78dd0a_2).excluded = .no ∧
      ((e check_45377f78dd0a_2).primary "从事防洪以及与防洪有关的活动" = .yes ∨ extensionFact check_45377f78dd0a_2 (e check_45377f78dd0a_2) = .yes) :=
  review_iff check_45377f78dd0a_2 e
example : tests check_45377f78dd0a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第二条（节选）　本省行政区域内川剧的保护传承以及相关工作适用本条例。
地域与主事项核对
-/
def check_4f733ee067d6_2 : Rule := ⟨"本省行政区域内", "川剧的保护传承以及相关工作", none⟩
theorem rule_4f733ee067d6_2 (e : Evidence) :
    matched (review check_4f733ee067d6_2 e) ↔ (e check_4f733ee067d6_2).withinArea "本省行政区域内" = .yes ∧
      (e check_4f733ee067d6_2).excluded = .no ∧
      ((e check_4f733ee067d6_2).primary "川剧的保护传承以及相关工作" = .yes ∨ extensionFact check_4f733ee067d6_2 (e check_4f733ee067d6_2) = .yes) :=
  review_iff check_4f733ee067d6_2 e
example : tests check_4f733ee067d6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第二条（节选）　在本省行政区域内泸沽湖保护范围（以下简称泸沽湖）开展生态环境保护和修复以及各类生产生活、开发建设等活动，适用本条例。
地域与主事项核对
-/
def check_1c156a77d699_2 : Rule := ⟨"本省行政区域内", "泸沽湖保护范围（以下简称泸沽湖）开展生态环境保护和修复以及各类生产生活、开发建设等活动", none⟩
theorem rule_1c156a77d699_2 (e : Evidence) :
    matched (review check_1c156a77d699_2 e) ↔ (e check_1c156a77d699_2).withinArea "本省行政区域内" = .yes ∧
      (e check_1c156a77d699_2).excluded = .no ∧
      ((e check_1c156a77d699_2).primary "泸沽湖保护范围（以下简称泸沽湖）开展生态环境保护和修复以及各类生产生活、开发建设等活动" = .yes ∨ extensionFact check_1c156a77d699_2 (e check_1c156a77d699_2) = .yes) :=
  review_iff check_1c156a77d699_2 e
example : tests check_1c156a77d699_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第二条（节选）　本省行政区域内开展纠纷多元化解工作及有关活动适用本条例。
地域与主事项核对
-/
def check_626c251a338b_2 : Rule := ⟨"本省行政区域内", "开展纠纷多元化解工作及有关活动", none⟩
theorem rule_626c251a338b_2 (e : Evidence) :
    matched (review check_626c251a338b_2 e) ↔ (e check_626c251a338b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_626c251a338b_2).excluded = .no ∧
      ((e check_626c251a338b_2).primary "开展纠纷多元化解工作及有关活动" = .yes ∨ extensionFact check_626c251a338b_2 (e check_626c251a338b_2) = .yes) :=
  review_iff check_626c251a338b_2 e
example : tests check_626c251a338b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第三条（节选）　本条例适用于本省行政区域内的各类企业。
地域与主事项核对
-/
def check_88b13df21348_3 : Rule := ⟨"本省行政区域内", "的各类企业", none⟩
theorem rule_88b13df21348_3 (e : Evidence) :
    matched (review check_88b13df21348_3 e) ↔ (e check_88b13df21348_3).withinArea "本省行政区域内" = .yes ∧
      (e check_88b13df21348_3).excluded = .no ∧
      ((e check_88b13df21348_3).primary "的各类企业" = .yes ∨ extensionFact check_88b13df21348_3 (e check_88b13df21348_3) = .yes) :=
  review_iff check_88b13df21348_3 e
example : tests check_88b13df21348_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
