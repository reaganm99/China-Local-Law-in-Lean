import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第二条（节选）　自治区行政区域内乡村振兴促进工作，适用本条例。
地域与主事项核对
-/
def check_6de1e1ec983d_2 : Rule := ⟨"自治区行政区域内", "乡村振兴促进工作", none⟩
theorem rule_6de1e1ec983d_2 (e : Evidence) :
    matched (review check_6de1e1ec983d_2 e) ↔ (e check_6de1e1ec983d_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_6de1e1ec983d_2).excluded = .no ∧
      ((e check_6de1e1ec983d_2).primary "乡村振兴促进工作" = .yes ∨ extensionFact check_6de1e1ec983d_2 (e check_6de1e1ec983d_2) = .yes) :=
  review_iff check_6de1e1ec983d_2 e
example : tests check_6de1e1ec983d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第二条（节选）　自治区行政区域内培育发展人力资源市场、开展人力资源服务和通过人力资源市场求职、招聘及其监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_be873c80843f_2 : Rule := ⟨"自治区行政区域内", "培育发展人力资源市场、开展人力资源服务和通过人力资源市场求职、招聘", (some "及其监督管理")⟩
theorem rule_be873c80843f_2 (e : Evidence) :
    matched (review check_be873c80843f_2 e) ↔ (e check_be873c80843f_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_be873c80843f_2).excluded = .no ∧
      ((e check_be873c80843f_2).primary "培育发展人力资源市场、开展人力资源服务和通过人力资源市场求职、招聘" = .yes ∨ extensionFact check_be873c80843f_2 (e check_be873c80843f_2) = .yes) :=
  review_iff check_be873c80843f_2 e
example : tests check_be873c80843f_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第二条（节选）　自治区行政区域内的人民调解工作适用本条例。
地域与主事项核对
-/
def check_396b79cd5006_2 : Rule := ⟨"自治区行政区域内", "的人民调解工作", none⟩
theorem rule_396b79cd5006_2 (e : Evidence) :
    matched (review check_396b79cd5006_2 e) ↔ (e check_396b79cd5006_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_396b79cd5006_2).excluded = .no ∧
      ((e check_396b79cd5006_2).primary "的人民调解工作" = .yes ∨ extensionFact check_396b79cd5006_2 (e check_396b79cd5006_2) = .yes) :=
  review_iff check_396b79cd5006_2 e
example : tests check_396b79cd5006_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第二条（节选）　自治区行政区域内优化营商环境工作，适用本条例。
地域与主事项核对
-/
def check_dcc6233eef38_2 : Rule := ⟨"自治区行政区域内", "优化营商环境工作", none⟩
theorem rule_dcc6233eef38_2 (e : Evidence) :
    matched (review check_dcc6233eef38_2 e) ↔ (e check_dcc6233eef38_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_dcc6233eef38_2).excluded = .no ∧
      ((e check_dcc6233eef38_2).primary "优化营商环境工作" = .yes ∨ extensionFact check_dcc6233eef38_2 (e check_dcc6233eef38_2) = .yes) :=
  review_iff check_dcc6233eef38_2 e
example : tests check_dcc6233eef38_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第二条（节选）　自治区行政区域内的冰川保护及其监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_3f3efb4dc3c9_2 : Rule := ⟨"自治区行政区域内", "的冰川保护及其监督管理等活动", none⟩
theorem rule_3f3efb4dc3c9_2 (e : Evidence) :
    matched (review check_3f3efb4dc3c9_2 e) ↔ (e check_3f3efb4dc3c9_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_3f3efb4dc3c9_2).excluded = .no ∧
      ((e check_3f3efb4dc3c9_2).primary "的冰川保护及其监督管理等活动" = .yes ∨ extensionFact check_3f3efb4dc3c9_2 (e check_3f3efb4dc3c9_2) = .yes) :=
  review_iff check_3f3efb4dc3c9_2 e
example : tests check_3f3efb4dc3c9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第二条（节选）　本条例适用于自治区行政区域内的司法鉴定机构、司法鉴定人、司法鉴定活动及其监督管理。
地域和管理活动扩展核对
-/
def check_81acc089d611_2 : Rule := ⟨"自治区行政区域内", "的司法鉴定机构、司法鉴定人、司法鉴定活动", (some "及其监督管理")⟩
theorem rule_81acc089d611_2 (e : Evidence) :
    matched (review check_81acc089d611_2 e) ↔ (e check_81acc089d611_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_81acc089d611_2).excluded = .no ∧
      ((e check_81acc089d611_2).primary "的司法鉴定机构、司法鉴定人、司法鉴定活动" = .yes ∨ extensionFact check_81acc089d611_2 (e check_81acc089d611_2) = .yes) :=
  review_iff check_81acc089d611_2 e
example : tests check_81acc089d611_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第二条（节选）　自治区行政区域内开展国家固边兴边富民行动示范区创建活动，适用本条例。
地域与主事项核对
-/
def check_a6a525d62e0b_2 : Rule := ⟨"自治区行政区域内", "开展国家固边兴边富民行动示范区创建活动", none⟩
theorem rule_a6a525d62e0b_2 (e : Evidence) :
    matched (review check_a6a525d62e0b_2 e) ↔ (e check_a6a525d62e0b_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_a6a525d62e0b_2).excluded = .no ∧
      ((e check_a6a525d62e0b_2).primary "开展国家固边兴边富民行动示范区创建活动" = .yes ∨ extensionFact check_a6a525d62e0b_2 (e check_a6a525d62e0b_2) = .yes) :=
  review_iff check_a6a525d62e0b_2 e
example : tests check_a6a525d62e0b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第二条（节选）　自治区行政区域内建设国家生态文明高地活动，适用本条例。
地域与主事项核对
-/
def check_a6481f2fc140_2 : Rule := ⟨"自治区行政区域内", "建设国家生态文明高地活动", none⟩
theorem rule_a6481f2fc140_2 (e : Evidence) :
    matched (review check_a6481f2fc140_2 e) ↔ (e check_a6481f2fc140_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_a6481f2fc140_2).excluded = .no ∧
      ((e check_a6481f2fc140_2).primary "建设国家生态文明高地活动" = .yes ∨ extensionFact check_a6481f2fc140_2 (e check_a6481f2fc140_2) = .yes) :=
  review_iff check_a6481f2fc140_2 e
example : tests check_a6481f2fc140_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第二条（节选）　本条例适用于自治区行政区域内城乡社区治理活动。
地域与主事项核对
-/
def check_c4abc0ad9c84_2 : Rule := ⟨"自治区行政区域内", "城乡社区治理活动", none⟩
theorem rule_c4abc0ad9c84_2 (e : Evidence) :
    matched (review check_c4abc0ad9c84_2 e) ↔ (e check_c4abc0ad9c84_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_c4abc0ad9c84_2).excluded = .no ∧
      ((e check_c4abc0ad9c84_2).primary "城乡社区治理活动" = .yes ∨ extensionFact check_c4abc0ad9c84_2 (e check_c4abc0ad9c84_2) = .yes) :=
  review_iff check_c4abc0ad9c84_2 e
example : tests check_c4abc0ad9c84_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第二条（节选）　本条例适用于自治区行政区域内的大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_1c5e40ec8ca9_2 : Rule := ⟨"自治区行政区域内", "的大气污染防治", (some "及其监督管理活动")⟩
theorem rule_1c5e40ec8ca9_2 (e : Evidence) :
    matched (review check_1c5e40ec8ca9_2 e) ↔ (e check_1c5e40ec8ca9_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_1c5e40ec8ca9_2).excluded = .no ∧
      ((e check_1c5e40ec8ca9_2).primary "的大气污染防治" = .yes ∨ extensionFact check_1c5e40ec8ca9_2 (e check_1c5e40ec8ca9_2) = .yes) :=
  review_iff check_1c5e40ec8ca9_2 e
example : tests check_1c5e40ec8ca9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第二条（节选）　自治区行政区域内的宗教事务及其管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_72b689561d53_2 : Rule := ⟨"自治区行政区域内", "的宗教事务", (some "及其管理活动")⟩
theorem rule_72b689561d53_2 (e : Evidence) :
    matched (review check_72b689561d53_2 e) ↔ (e check_72b689561d53_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_72b689561d53_2).excluded = .no ∧
      ((e check_72b689561d53_2).primary "的宗教事务" = .yes ∨ extensionFact check_72b689561d53_2 (e check_72b689561d53_2) = .yes) :=
  review_iff check_72b689561d53_2 e
example : tests check_72b689561d53_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第二条（节选）　自治区行政区域内农牧民专业合作社的设立与运行、规范与管理、扶持与服务等活动，适用本办法。
地域与主事项核对
-/
def check_d65b11640eb8_2 : Rule := ⟨"自治区行政区域内", "农牧民专业合作社的设立与运行、规范与管理、扶持与服务等活动", none⟩
theorem rule_d65b11640eb8_2 (e : Evidence) :
    matched (review check_d65b11640eb8_2 e) ↔ (e check_d65b11640eb8_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_d65b11640eb8_2).excluded = .no ∧
      ((e check_d65b11640eb8_2).primary "农牧民专业合作社的设立与运行、规范与管理、扶持与服务等活动" = .yes ∨ extensionFact check_d65b11640eb8_2 (e check_d65b11640eb8_2) = .yes) :=
  review_iff check_d65b11640eb8_2 e
example : tests check_d65b11640eb8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第二条（节选）　自治区行政区域内的国家安全工作和涉及国家安全的活动，适用本办法。
地域与主事项核对
-/
def check_c64de994d8bc_2 : Rule := ⟨"自治区行政区域内", "的国家安全工作和涉及国家安全的活动", none⟩
theorem rule_c64de994d8bc_2 (e : Evidence) :
    matched (review check_c64de994d8bc_2 e) ↔ (e check_c64de994d8bc_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_c64de994d8bc_2).excluded = .no ∧
      ((e check_c64de994d8bc_2).primary "的国家安全工作和涉及国家安全的活动" = .yes ∨ extensionFact check_c64de994d8bc_2 (e check_c64de994d8bc_2) = .yes) :=
  review_iff check_c64de994d8bc_2 e
example : tests check_c64de994d8bc_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第二条（节选）　自治区行政区域内城乡土地的保护、开发、利用以及相关监督管理活动，适用本办法。
地域和管理活动扩展核对
-/
def check_b0e19c782bc7_2 : Rule := ⟨"自治区行政区域内", "城乡土地的保护、开发、利用", (some "以及相关监督管理活动")⟩
theorem rule_b0e19c782bc7_2 (e : Evidence) :
    matched (review check_b0e19c782bc7_2 e) ↔ (e check_b0e19c782bc7_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_b0e19c782bc7_2).excluded = .no ∧
      ((e check_b0e19c782bc7_2).primary "城乡土地的保护、开发、利用" = .yes ∨ extensionFact check_b0e19c782bc7_2 (e check_b0e19c782bc7_2) = .yes) :=
  review_iff check_b0e19c782bc7_2 e
example : tests check_b0e19c782bc7_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第二条（节选）　自治区行政区域内与促进就业有关的活动，适用本办法。
地域与主事项核对
-/
def check_c2c340bb3ca0_2 : Rule := ⟨"自治区行政区域内", "与促进就业有关的活动", none⟩
theorem rule_c2c340bb3ca0_2 (e : Evidence) :
    matched (review check_c2c340bb3ca0_2 e) ↔ (e check_c2c340bb3ca0_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_c2c340bb3ca0_2).excluded = .no ∧
      ((e check_c2c340bb3ca0_2).primary "与促进就业有关的活动" = .yes ∨ extensionFact check_c2c340bb3ca0_2 (e check_c2c340bb3ca0_2) = .yes) :=
  review_iff check_c2c340bb3ca0_2 e
example : tests check_c2c340bb3ca0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第二条（节选）　在自治区行政区域内从事森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动，适用本办法。
地域与主事项核对
-/
def check_e48b5233847f_2 : Rule := ⟨"自治区行政区域内", "从事森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动", none⟩
theorem rule_e48b5233847f_2 (e : Evidence) :
    matched (review check_e48b5233847f_2 e) ↔ (e check_e48b5233847f_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_e48b5233847f_2).excluded = .no ∧
      ((e check_e48b5233847f_2).primary "从事森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动" = .yes ∨ extensionFact check_e48b5233847f_2 (e check_e48b5233847f_2) = .yes) :=
  review_iff check_e48b5233847f_2 e
example : tests check_e48b5233847f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第二条（节选）　在自治区行政区域内的残疾人保障工作，适用本办法。
地域与主事项核对
-/
def check_1dfd55235607_2 : Rule := ⟨"自治区行政区域内", "的残疾人保障工作", none⟩
theorem rule_1dfd55235607_2 (e : Evidence) :
    matched (review check_1dfd55235607_2 e) ↔ (e check_1dfd55235607_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_1dfd55235607_2).excluded = .no ∧
      ((e check_1dfd55235607_2).primary "的残疾人保障工作" = .yes ∨ extensionFact check_1dfd55235607_2 (e check_1dfd55235607_2) = .yes) :=
  review_iff check_1dfd55235607_2 e
example : tests check_1dfd55235607_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第二条（节选）　在自治区行政区域内开发、利用、节约、保护、管理水资源和防治水害，适用本办法。
地域与主事项核对
-/
def check_2a384ddce6c1_2 : Rule := ⟨"自治区行政区域内", "开发、利用、节约、保护、管理水资源和防治水害", none⟩
theorem rule_2a384ddce6c1_2 (e : Evidence) :
    matched (review check_2a384ddce6c1_2 e) ↔ (e check_2a384ddce6c1_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_2a384ddce6c1_2).excluded = .no ∧
      ((e check_2a384ddce6c1_2).primary "开发、利用、节约、保护、管理水资源和防治水害" = .yes ∨ extensionFact check_2a384ddce6c1_2 (e check_2a384ddce6c1_2) = .yes) :=
  review_iff check_2a384ddce6c1_2 e
example : tests check_2a384ddce6c1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第二条（节选）　本办法适用于自治区行政区域内开展科学技术进步以及相关服务和管理等活动。
地域与主事项核对
-/
def check_54079843570b_2 : Rule := ⟨"自治区行政区域内", "开展科学技术进步以及相关服务和管理等活动", none⟩
theorem rule_54079843570b_2 (e : Evidence) :
    matched (review check_54079843570b_2 e) ↔ (e check_54079843570b_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_54079843570b_2).excluded = .no ∧
      ((e check_54079843570b_2).primary "开展科学技术进步以及相关服务和管理等活动" = .yes ∨ extensionFact check_54079843570b_2 (e check_54079843570b_2) = .yes) :=
  review_iff check_54079843570b_2 e
example : tests check_54079843570b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第二条（节选）　自治区行政区域内的红十字工作及其相关活动，适用本办法。
地域与主事项核对
-/
def check_6a78d5be8e88_2 : Rule := ⟨"自治区行政区域内", "的红十字工作及其相关活动", none⟩
theorem rule_6a78d5be8e88_2 (e : Evidence) :
    matched (review check_6a78d5be8e88_2 e) ↔ (e check_6a78d5be8e88_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_6a78d5be8e88_2).excluded = .no ∧
      ((e check_6a78d5be8e88_2).primary "的红十字工作及其相关活动" = .yes ∨ extensionFact check_6a78d5be8e88_2 (e check_6a78d5be8e88_2) = .yes) :=
  review_iff check_6a78d5be8e88_2 e
example : tests check_6a78d5be8e88_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第二条（节选）　在自治区行政区域内从事草原规划、保护、修复、利用和管理活动，适用本办法。
地域和管理活动扩展核对
-/
def check_8d22e6f31869_2 : Rule := ⟨"自治区行政区域内", "从事草原规划、保护、修复、利用", (some "和管理活动")⟩
theorem rule_8d22e6f31869_2 (e : Evidence) :
    matched (review check_8d22e6f31869_2 e) ↔ (e check_8d22e6f31869_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_8d22e6f31869_2).excluded = .no ∧
      ((e check_8d22e6f31869_2).primary "从事草原规划、保护、修复、利用" = .yes ∨ extensionFact check_8d22e6f31869_2 (e check_8d22e6f31869_2) = .yes) :=
  review_iff check_8d22e6f31869_2 e
example : tests check_8d22e6f31869_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第二条（节选）　在自治区行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，适用本办法。
地域与主事项核对
-/
def check_c8a4fd7ea7a5_2 : Rule := ⟨"自治区行政区域内", "从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动", none⟩
theorem rule_c8a4fd7ea7a5_2 (e : Evidence) :
    matched (review check_c8a4fd7ea7a5_2 e) ↔ (e check_c8a4fd7ea7a5_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_c8a4fd7ea7a5_2).excluded = .no ∧
      ((e check_c8a4fd7ea7a5_2).primary "从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动" = .yes ∨ extensionFact check_c8a4fd7ea7a5_2 (e check_c8a4fd7ea7a5_2) = .yes) :=
  review_iff check_c8a4fd7ea7a5_2 e
example : tests check_c8a4fd7ea7a5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第二条（节选）　自治区行政区域内非物质文化遗产的保护、保存和管理适用本办法。
地域和管理活动扩展核对
-/
def check_2f78473c90f6_2 : Rule := ⟨"自治区行政区域内", "非物质文化遗产的保护、保存", (some "和管理")⟩
theorem rule_2f78473c90f6_2 (e : Evidence) :
    matched (review check_2f78473c90f6_2 e) ↔ (e check_2f78473c90f6_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_2f78473c90f6_2).excluded = .no ∧
      ((e check_2f78473c90f6_2).primary "非物质文化遗产的保护、保存" = .yes ∨ extensionFact check_2f78473c90f6_2 (e check_2f78473c90f6_2) = .yes) :=
  review_iff check_2f78473c90f6_2 e
example : tests check_2f78473c90f6_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第二条（节选）　自治区行政区域内预防未成年人犯罪及其相关活动，适用本办法。
地域与主事项核对
-/
def check_b7d1c1323c52_2 : Rule := ⟨"自治区行政区域内", "预防未成年人犯罪及其相关活动", none⟩
theorem rule_b7d1c1323c52_2 (e : Evidence) :
    matched (review check_b7d1c1323c52_2 e) ↔ (e check_b7d1c1323c52_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_b7d1c1323c52_2).excluded = .no ∧
      ((e check_b7d1c1323c52_2).primary "预防未成年人犯罪及其相关活动" = .yes ∨ extensionFact check_b7d1c1323c52_2 (e check_b7d1c1323c52_2) = .yes) :=
  review_iff check_b7d1c1323c52_2 e
example : tests check_b7d1c1323c52_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第二条（节选）　自治区行政区域内平安建设工作，适用本条例。
地域与主事项核对
-/
def check_80f33d97f99c_2 : Rule := ⟨"自治区行政区域内", "平安建设工作", none⟩
theorem rule_80f33d97f99c_2 (e : Evidence) :
    matched (review check_80f33d97f99c_2 e) ↔ (e check_80f33d97f99c_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_80f33d97f99c_2).excluded = .no ∧
      ((e check_80f33d97f99c_2).primary "平安建设工作" = .yes ∨ extensionFact check_80f33d97f99c_2 (e check_80f33d97f99c_2) = .yes) :=
  review_iff check_80f33d97f99c_2 e
example : tests check_80f33d97f99c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第二条（节选）　本条例适用于自治区行政区域内有组织的志愿服务活动。
地域与主事项核对
-/
def check_4981980315b6_2 : Rule := ⟨"自治区行政区域内", "有组织的志愿服务活动", none⟩
theorem rule_4981980315b6_2 (e : Evidence) :
    matched (review check_4981980315b6_2 e) ↔ (e check_4981980315b6_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_4981980315b6_2).excluded = .no ∧
      ((e check_4981980315b6_2).primary "有组织的志愿服务活动" = .yes ∨ extensionFact check_4981980315b6_2 (e check_4981980315b6_2) = .yes) :=
  review_iff check_4981980315b6_2 e
example : tests check_4981980315b6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第二条（节选）　自治区行政区域内文物保护及其监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_51bd77633b37_2 : Rule := ⟨"自治区行政区域内", "文物保护及其监督管理等活动", none⟩
theorem rule_51bd77633b37_2 (e : Evidence) :
    matched (review check_51bd77633b37_2 e) ↔ (e check_51bd77633b37_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_51bd77633b37_2).excluded = .no ∧
      ((e check_51bd77633b37_2).primary "文物保护及其监督管理等活动" = .yes ∨ extensionFact check_51bd77633b37_2 (e check_51bd77633b37_2) = .yes) :=
  review_iff check_51bd77633b37_2 e
example : tests check_51bd77633b37_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第二条（节选）　自治区行政区域内的旅游活动和旅游资源保护开发、规划编制、产业促进、公共服务、经营服务以及相关的监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_88912db05c36_2 : Rule := ⟨"自治区行政区域内", "的旅游活动和旅游资源保护开发、规划编制、产业促进、公共服务、经营服务", (some "以及相关的监督管理")⟩
theorem rule_88912db05c36_2 (e : Evidence) :
    matched (review check_88912db05c36_2 e) ↔ (e check_88912db05c36_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_88912db05c36_2).excluded = .no ∧
      ((e check_88912db05c36_2).primary "的旅游活动和旅游资源保护开发、规划编制、产业促进、公共服务、经营服务" = .yes ∨ extensionFact check_88912db05c36_2 (e check_88912db05c36_2) = .yes) :=
  review_iff check_88912db05c36_2 e
example : tests check_88912db05c36_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第二条（节选）　自治区行政区域内开展民族团结进步模范区创建工作，适用本条例。
地域与主事项核对
-/
def check_a8e2555458c8_2 : Rule := ⟨"自治区行政区域内", "开展民族团结进步模范区创建工作", none⟩
theorem rule_a8e2555458c8_2 (e : Evidence) :
    matched (review check_a8e2555458c8_2 e) ↔ (e check_a8e2555458c8_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_a8e2555458c8_2).excluded = .no ∧
      ((e check_a8e2555458c8_2).primary "开展民族团结进步模范区创建工作" = .yes ∨ extensionFact check_a8e2555458c8_2 (e check_a8e2555458c8_2) = .yes) :=
  review_iff check_a8e2555458c8_2 e
example : tests check_a8e2555458c8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第二条（节选）　本条例适用于自治区行政区域内防洪、灌溉、治涝、供水、发电等水利工程及其附属设施的管理。
地域与主事项核对
-/
def check_f40b13485c62_2 : Rule := ⟨"自治区行政区域内", "防洪、灌溉、治涝、供水、发电等水利工程及其附属设施的管理", none⟩
theorem rule_f40b13485c62_2 (e : Evidence) :
    matched (review check_f40b13485c62_2 e) ↔ (e check_f40b13485c62_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_f40b13485c62_2).excluded = .no ∧
      ((e check_f40b13485c62_2).primary "防洪、灌溉、治涝、供水、发电等水利工程及其附属设施的管理" = .yes ∨ extensionFact check_f40b13485c62_2 (e check_f40b13485c62_2) = .yes) :=
  review_iff check_f40b13485c62_2 e
example : tests check_f40b13485c62_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第二条（节选）　本条例适用于自治区行政区域内的江河、湖泊、渠道、水库等地表水体以及地下水体的污染防治。
地域与主事项核对
-/
def check_1b3607fc53e0_2 : Rule := ⟨"自治区行政区域内", "的江河、湖泊、渠道、水库等地表水体以及地下水体的污染防治", none⟩
theorem rule_1b3607fc53e0_2 (e : Evidence) :
    matched (review check_1b3607fc53e0_2 e) ↔ (e check_1b3607fc53e0_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_1b3607fc53e0_2).excluded = .no ∧
      ((e check_1b3607fc53e0_2).primary "的江河、湖泊、渠道、水库等地表水体以及地下水体的污染防治" = .yes ∨ extensionFact check_1b3607fc53e0_2 (e check_1b3607fc53e0_2) = .yes) :=
  review_iff check_1b3607fc53e0_2 e
example : tests check_1b3607fc53e0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第二条（节选）　自治区行政区域内的法治宣传教育适用本条例。
地域与主事项核对
-/
def check_ea614c42eb4b_2 : Rule := ⟨"自治区行政区域内", "的法治宣传教育", none⟩
theorem rule_ea614c42eb4b_2 (e : Evidence) :
    matched (review check_ea614c42eb4b_2 e) ↔ (e check_ea614c42eb4b_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_ea614c42eb4b_2).excluded = .no ∧
      ((e check_ea614c42eb4b_2).primary "的法治宣传教育" = .yes ∨ extensionFact check_ea614c42eb4b_2 (e check_ea614c42eb4b_2) = .yes) :=
  review_iff check_ea614c42eb4b_2 e
example : tests check_ea614c42eb4b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第二条（节选）　在自治区行政区域内从事测绘以及相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_b60c080c7ac0_2 : Rule := ⟨"自治区行政区域内", "从事测绘", (some "以及相关管理活动")⟩
theorem rule_b60c080c7ac0_2 (e : Evidence) :
    matched (review check_b60c080c7ac0_2 e) ↔ (e check_b60c080c7ac0_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_b60c080c7ac0_2).excluded = .no ∧
      ((e check_b60c080c7ac0_2).primary "从事测绘" = .yes ∨ extensionFact check_b60c080c7ac0_2 (e check_b60c080c7ac0_2) = .yes) :=
  review_iff check_b60c080c7ac0_2 e
example : tests check_b60c080c7ac0_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第二条（节选）　自治区行政区域内涉案财物价格认定工作，适用本条例。
地域与主事项核对
-/
def check_d7f4c34d8333_2 : Rule := ⟨"自治区行政区域内", "涉案财物价格认定工作", none⟩
theorem rule_d7f4c34d8333_2 (e : Evidence) :
    matched (review check_d7f4c34d8333_2 e) ↔ (e check_d7f4c34d8333_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_d7f4c34d8333_2).excluded = .no ∧
      ((e check_d7f4c34d8333_2).primary "涉案财物价格认定工作" = .yes ∨ extensionFact check_d7f4c34d8333_2 (e check_d7f4c34d8333_2) = .yes) :=
  review_iff check_d7f4c34d8333_2 e
example : tests check_d7f4c34d8333_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第二条（节选）　在自治区行政区域内从事登山活动和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_f134837770a5_2 : Rule := ⟨"自治区行政区域内", "从事登山活动", (some "和管理")⟩
theorem rule_f134837770a5_2 (e : Evidence) :
    matched (review check_f134837770a5_2 e) ↔ (e check_f134837770a5_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_f134837770a5_2).excluded = .no ∧
      ((e check_f134837770a5_2).primary "从事登山活动" = .yes ∨ extensionFact check_f134837770a5_2 (e check_f134837770a5_2) = .yes) :=
  review_iff check_f134837770a5_2 e
example : tests check_f134837770a5_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第二条（节选）　自治区行政区域内利用计算机网络制作、复制、发布、传播信息等活动及其监督管理工作，适用本条例。
地域和管理活动扩展核对
-/
def check_40f5add89353_2 : Rule := ⟨"自治区行政区域内", "利用计算机网络制作、复制、发布、传播信息等活动", (some "及其监督管理工作")⟩
theorem rule_40f5add89353_2 (e : Evidence) :
    matched (review check_40f5add89353_2 e) ↔ (e check_40f5add89353_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_40f5add89353_2).excluded = .no ∧
      ((e check_40f5add89353_2).primary "利用计算机网络制作、复制、发布、传播信息等活动" = .yes ∨ extensionFact check_40f5add89353_2 (e check_40f5add89353_2) = .yes) :=
  review_iff check_40f5add89353_2 e
example : tests check_40f5add89353_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第二条（节选）　自治区行政区域内通信设施的规划、建设、保护及其监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_6c815ebee569_2 : Rule := ⟨"自治区行政区域内", "通信设施的规划、建设、保护及其监督管理等活动", none⟩
theorem rule_6c815ebee569_2 (e : Evidence) :
    matched (review check_6c815ebee569_2 e) ↔ (e check_6c815ebee569_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_6c815ebee569_2).excluded = .no ∧
      ((e check_6c815ebee569_2).primary "通信设施的规划、建设、保护及其监督管理等活动" = .yes ∨ extensionFact check_6c815ebee569_2 (e check_6c815ebee569_2) = .yes) :=
  review_iff check_6c815ebee569_2 e
example : tests check_6c815ebee569_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第二条（节选）　自治区行政区域内从事道路运输经营、道路运输相关业务和道路运输管理活动，适用本条例。
地域与主事项核对
-/
def check_0ee86020247a_2 : Rule := ⟨"自治区行政区域内", "从事道路运输经营、道路运输相关业务和道路运输管理活动", none⟩
theorem rule_0ee86020247a_2 (e : Evidence) :
    matched (review check_0ee86020247a_2 e) ↔ (e check_0ee86020247a_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_0ee86020247a_2).excluded = .no ∧
      ((e check_0ee86020247a_2).primary "从事道路运输经营、道路运输相关业务和道路运输管理活动" = .yes ∨ extensionFact check_0ee86020247a_2 (e check_0ee86020247a_2) = .yes) :=
  review_iff check_0ee86020247a_2 e
example : tests check_0ee86020247a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第二条（节选）　自治区行政区域内的邮政业规划、建设、服务与监督管理等相关活动，适用本条例。
地域与主事项核对
-/
def check_0d2d1d5d9e34_2 : Rule := ⟨"自治区行政区域内", "的邮政业规划、建设、服务与监督管理等相关活动", none⟩
theorem rule_0d2d1d5d9e34_2 (e : Evidence) :
    matched (review check_0d2d1d5d9e34_2 e) ↔ (e check_0d2d1d5d9e34_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_0d2d1d5d9e34_2).excluded = .no ∧
      ((e check_0d2d1d5d9e34_2).primary "的邮政业规划、建设、服务与监督管理等相关活动" = .yes ∨ extensionFact check_0d2d1d5d9e34_2 (e check_0d2d1d5d9e34_2) = .yes) :=
  review_iff check_0d2d1d5d9e34_2 e
example : tests check_0d2d1d5d9e34_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
