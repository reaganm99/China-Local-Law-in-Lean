import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第二条（节选）　本省行政区域内土地的保护、开发、利用、修复及相关管理活动，适用本办法。
地域和管理活动扩展核对
-/
def check_a99591739121_2 : Rule := ⟨"本省行政区域内", "土地的保护、开发、利用、修复", (some "及相关管理活动")⟩
theorem rule_a99591739121_2 (e : Evidence) :
    matched (review check_a99591739121_2 e) ↔ (e check_a99591739121_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a99591739121_2).excluded = .no ∧
      ((e check_a99591739121_2).primary "土地的保护、开发、利用、修复" = .yes ∨ extensionFact check_a99591739121_2 (e check_a99591739121_2) = .yes) :=
  review_iff check_a99591739121_2 e
example : tests check_a99591739121_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第二条（节选）　在本省行政区域内从事防洪以及与防洪有关的活动适用本办法。
地域与主事项核对
-/
def check_b5d1a5ca8b9e_2 : Rule := ⟨"本省行政区域内", "从事防洪以及与防洪有关的活动", none⟩
theorem rule_b5d1a5ca8b9e_2 (e : Evidence) :
    matched (review check_b5d1a5ca8b9e_2 e) ↔ (e check_b5d1a5ca8b9e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b5d1a5ca8b9e_2).excluded = .no ∧
      ((e check_b5d1a5ca8b9e_2).primary "从事防洪以及与防洪有关的活动" = .yes ∨ extensionFact check_b5d1a5ca8b9e_2 (e check_b5d1a5ca8b9e_2) = .yes) :=
  review_iff check_b5d1a5ca8b9e_2 e
example : tests check_b5d1a5ca8b9e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第二条（节选）　在本省行政区域内实施河长制湖长制适用本条例。
地域与主事项核对
-/
def check_87b30ca91a15_2 : Rule := ⟨"本省行政区域内", "实施河长制湖长制", none⟩
theorem rule_87b30ca91a15_2 (e : Evidence) :
    matched (review check_87b30ca91a15_2 e) ↔ (e check_87b30ca91a15_2).withinArea "本省行政区域内" = .yes ∧
      (e check_87b30ca91a15_2).excluded = .no ∧
      ((e check_87b30ca91a15_2).primary "实施河长制湖长制" = .yes ∨ extensionFact check_87b30ca91a15_2 (e check_87b30ca91a15_2) = .yes) :=
  review_iff check_87b30ca91a15_2 e
example : tests check_87b30ca91a15_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第二条（节选）　本省行政区域内家庭教育的实施、指导和服务适用本条例。
地域与主事项核对
-/
def check_54b4d3be4eb1_2 : Rule := ⟨"本省行政区域内", "家庭教育的实施、指导和服务", none⟩
theorem rule_54b4d3be4eb1_2 (e : Evidence) :
    matched (review check_54b4d3be4eb1_2 e) ↔ (e check_54b4d3be4eb1_2).withinArea "本省行政区域内" = .yes ∧
      (e check_54b4d3be4eb1_2).excluded = .no ∧
      ((e check_54b4d3be4eb1_2).primary "家庭教育的实施、指导和服务" = .yes ∨ extensionFact check_54b4d3be4eb1_2 (e check_54b4d3be4eb1_2) = .yes) :=
  review_iff check_54b4d3be4eb1_2 e
example : tests check_54b4d3be4eb1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第二条（节选）　本省行政区域内开发区的规划与建设、设立与整合、管理与服务以及相关活动，适用本条例。
地域与主事项核对
-/
def check_6acfc96cd556_2 : Rule := ⟨"本省行政区域内", "开发区的规划与建设、设立与整合、管理与服务以及相关活动", none⟩
theorem rule_6acfc96cd556_2 (e : Evidence) :
    matched (review check_6acfc96cd556_2 e) ↔ (e check_6acfc96cd556_2).withinArea "本省行政区域内" = .yes ∧
      (e check_6acfc96cd556_2).excluded = .no ∧
      ((e check_6acfc96cd556_2).primary "开发区的规划与建设、设立与整合、管理与服务以及相关活动" = .yes ∨ extensionFact check_6acfc96cd556_2 (e check_6acfc96cd556_2) = .yes) :=
  review_iff check_6acfc96cd556_2 e
example : tests check_6acfc96cd556_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第二条（节选）　本省行政区域内文物的保护、利用和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_bd47c9e6c64a_2 : Rule := ⟨"本省行政区域内", "文物的保护、利用", (some "和管理")⟩
theorem rule_bd47c9e6c64a_2 (e : Evidence) :
    matched (review check_bd47c9e6c64a_2 e) ↔ (e check_bd47c9e6c64a_2).withinArea "本省行政区域内" = .yes ∧
      (e check_bd47c9e6c64a_2).excluded = .no ∧
      ((e check_bd47c9e6c64a_2).primary "文物的保护、利用" = .yes ∨ extensionFact check_bd47c9e6c64a_2 (e check_bd47c9e6c64a_2) = .yes) :=
  review_iff check_bd47c9e6c64a_2 e
example : tests check_bd47c9e6c64a_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第二条（节选）　在本省行政区域内从事河道采砂及其管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_7414f8ad09ff_2 : Rule := ⟨"本省行政区域内", "从事河道采砂", (some "及其管理活动")⟩
theorem rule_7414f8ad09ff_2 (e : Evidence) :
    matched (review check_7414f8ad09ff_2 e) ↔ (e check_7414f8ad09ff_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7414f8ad09ff_2).excluded = .no ∧
      ((e check_7414f8ad09ff_2).primary "从事河道采砂" = .yes ∨ extensionFact check_7414f8ad09ff_2 (e check_7414f8ad09ff_2) = .yes) :=
  review_iff check_7414f8ad09ff_2 e
example : tests check_7414f8ad09ff_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第二条（节选）　本省行政区域内的物业管理活动及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_6f620ce6e5e2_2 : Rule := ⟨"本省行政区域内", "的物业管理活动", (some "及其监督管理")⟩
theorem rule_6f620ce6e5e2_2 (e : Evidence) :
    matched (review check_6f620ce6e5e2_2 e) ↔ (e check_6f620ce6e5e2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_6f620ce6e5e2_2).excluded = .no ∧
      ((e check_6f620ce6e5e2_2).primary "的物业管理活动" = .yes ∨ extensionFact check_6f620ce6e5e2_2 (e check_6f620ce6e5e2_2) = .yes) :=
  review_iff check_6f620ce6e5e2_2 e
example : tests check_6f620ce6e5e2_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第二条（节选）　本省行政区域内开展矛盾纠纷多元化解工作和有关活动适用本条例。
地域与主事项核对
-/
def check_0c592052d1b8_2 : Rule := ⟨"本省行政区域内", "开展矛盾纠纷多元化解工作和有关活动", none⟩
theorem rule_0c592052d1b8_2 (e : Evidence) :
    matched (review check_0c592052d1b8_2 e) ↔ (e check_0c592052d1b8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0c592052d1b8_2).excluded = .no ∧
      ((e check_0c592052d1b8_2).primary "开展矛盾纠纷多元化解工作和有关活动" = .yes ∨ extensionFact check_0c592052d1b8_2 (e check_0c592052d1b8_2) = .yes) :=
  review_iff check_0c592052d1b8_2 e
example : tests check_0c592052d1b8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第二条（节选）　本省行政区域内的禁毒工作适用本条例。
地域与主事项核对
-/
def check_e7b1b9dea823_2 : Rule := ⟨"本省行政区域内", "的禁毒工作", none⟩
theorem rule_e7b1b9dea823_2 (e : Evidence) :
    matched (review check_e7b1b9dea823_2 e) ↔ (e check_e7b1b9dea823_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e7b1b9dea823_2).excluded = .no ∧
      ((e check_e7b1b9dea823_2).primary "的禁毒工作" = .yes ∨ extensionFact check_e7b1b9dea823_2 (e check_e7b1b9dea823_2) = .yes) :=
  review_iff check_e7b1b9dea823_2 e
example : tests check_e7b1b9dea823_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
