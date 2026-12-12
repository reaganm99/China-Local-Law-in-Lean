import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第二条（节选）　本省行政区域内全面实施乡村振兴战略的相关活动，适用本条例。
地域与主事项核对
-/
def check_2774f6746c99_2 : Rule := ⟨"本省行政区域内", "全面实施乡村振兴战略的相关活动", none⟩
theorem rule_2774f6746c99_2 (e : Evidence) :
    matched (review check_2774f6746c99_2 e) ↔ (e check_2774f6746c99_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2774f6746c99_2).excluded = .no ∧
      ((e check_2774f6746c99_2).primary "全面实施乡村振兴战略的相关活动" = .yes ∨ extensionFact check_2774f6746c99_2 (e check_2774f6746c99_2) = .yes) :=
  review_iff check_2774f6746c99_2 e
example : tests check_2774f6746c99_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第三条（节选）　本省行政区域内的企业、事业单位的公开管理适用本条例。
地域与主事项核对
-/
def check_ee18577bbcff_3 : Rule := ⟨"本省行政区域内", "的企业、事业单位的公开管理", none⟩
theorem rule_ee18577bbcff_3 (e : Evidence) :
    matched (review check_ee18577bbcff_3 e) ↔ (e check_ee18577bbcff_3).withinArea "本省行政区域内" = .yes ∧
      (e check_ee18577bbcff_3).excluded = .no ∧
      ((e check_ee18577bbcff_3).primary "的企业、事业单位的公开管理" = .yes ∨ extensionFact check_ee18577bbcff_3 (e check_ee18577bbcff_3) = .yes) :=
  review_iff check_ee18577bbcff_3 e
example : tests check_ee18577bbcff_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第二条（节选）　本省行政区域内促进中小企业发展的活动，适用本条例。
地域与主事项核对
-/
def check_579466a734db_2 : Rule := ⟨"本省行政区域内", "促进中小企业发展的活动", none⟩
theorem rule_579466a734db_2 (e : Evidence) :
    matched (review check_579466a734db_2 e) ↔ (e check_579466a734db_2).withinArea "本省行政区域内" = .yes ∧
      (e check_579466a734db_2).excluded = .no ∧
      ((e check_579466a734db_2).primary "促进中小企业发展的活动" = .yes ∨ extensionFact check_579466a734db_2 (e check_579466a734db_2) = .yes) :=
  review_iff check_579466a734db_2 e
example : tests check_579466a734db_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第二条（节选）　本省行政区域内大数据管理应用、促进发展、安全保护以及相关活动，适用本条例。
地域与主事项核对
-/
def check_c60da1b0126d_2 : Rule := ⟨"本省行政区域内", "大数据管理应用、促进发展、安全保护以及相关活动", none⟩
theorem rule_c60da1b0126d_2 (e : Evidence) :
    matched (review check_c60da1b0126d_2 e) ↔ (e check_c60da1b0126d_2).withinArea "本省行政区域内" = .yes ∧
      (e check_c60da1b0126d_2).excluded = .no ∧
      ((e check_c60da1b0126d_2).primary "大数据管理应用、促进发展、安全保护以及相关活动" = .yes ∨ extensionFact check_c60da1b0126d_2 (e check_c60da1b0126d_2) = .yes) :=
  review_iff check_c60da1b0126d_2 e
example : tests check_c60da1b0126d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第二条（节选）　在本省行政区域内从事公路的规划、建设、养护、经营、使用和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_847340ced319_2 : Rule := ⟨"本省行政区域内", "从事公路的规划、建设、养护、经营、使用", (some "和管理")⟩
theorem rule_847340ced319_2 (e : Evidence) :
    matched (review check_847340ced319_2 e) ↔ (e check_847340ced319_2).withinArea "本省行政区域内" = .yes ∧
      (e check_847340ced319_2).excluded = .no ∧
      ((e check_847340ced319_2).primary "从事公路的规划、建设、养护、经营、使用" = .yes ∨ extensionFact check_847340ced319_2 (e check_847340ced319_2) = .yes) :=
  review_iff check_847340ced319_2 e
example : tests check_847340ced319_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第二条（节选）　本省行政区域内农民专业合作社的组建、经营、管理、扶持等活动，适用本条例。
地域与主事项核对
-/
def check_6d6745983cbc_2 : Rule := ⟨"本省行政区域内", "农民专业合作社的组建、经营、管理、扶持等活动", none⟩
theorem rule_6d6745983cbc_2 (e : Evidence) :
    matched (review check_6d6745983cbc_2 e) ↔ (e check_6d6745983cbc_2).withinArea "本省行政区域内" = .yes ∧
      (e check_6d6745983cbc_2).excluded = .no ∧
      ((e check_6d6745983cbc_2).primary "农民专业合作社的组建、经营、管理、扶持等活动" = .yes ∨ extensionFact check_6d6745983cbc_2 (e check_6d6745983cbc_2) = .yes) :=
  review_iff check_6d6745983cbc_2 e
example : tests check_6d6745983cbc_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第二条（节选）　本省行政区域内司法鉴定机构、司法鉴定人从事司法鉴定业务适用本条例。
地域与主事项核对
-/
def check_a7757cac9279_2 : Rule := ⟨"本省行政区域内", "司法鉴定机构、司法鉴定人从事司法鉴定业务", none⟩
theorem rule_a7757cac9279_2 (e : Evidence) :
    matched (review check_a7757cac9279_2 e) ↔ (e check_a7757cac9279_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a7757cac9279_2).excluded = .no ∧
      ((e check_a7757cac9279_2).primary "司法鉴定机构、司法鉴定人从事司法鉴定业务" = .yes ∨ extensionFact check_a7757cac9279_2 (e check_a7757cac9279_2) = .yes) :=
  review_iff check_a7757cac9279_2 e
example : tests check_a7757cac9279_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第二条（节选）　本省行政区域内的投资促进、服务保障等活动，适用本条例。
地域与主事项核对
-/
def check_bd7007b3b854_2 : Rule := ⟨"本省行政区域内", "的投资促进、服务保障等活动", none⟩
theorem rule_bd7007b3b854_2 (e : Evidence) :
    matched (review check_bd7007b3b854_2 e) ↔ (e check_bd7007b3b854_2).withinArea "本省行政区域内" = .yes ∧
      (e check_bd7007b3b854_2).excluded = .no ∧
      ((e check_bd7007b3b854_2).primary "的投资促进、服务保障等活动" = .yes ∨ extensionFact check_bd7007b3b854_2 (e check_bd7007b3b854_2) = .yes) :=
  review_iff check_bd7007b3b854_2 e
example : tests check_bd7007b3b854_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第二条（节选）　本省行政区域内的教育督导以及相关活动，适用本条例。
地域与主事项核对
-/
def check_48947e66ee34_2 : Rule := ⟨"本省行政区域内", "的教育督导以及相关活动", none⟩
theorem rule_48947e66ee34_2 (e : Evidence) :
    matched (review check_48947e66ee34_2 e) ↔ (e check_48947e66ee34_2).withinArea "本省行政区域内" = .yes ∧
      (e check_48947e66ee34_2).excluded = .no ∧
      ((e check_48947e66ee34_2).primary "的教育督导以及相关活动" = .yes ∨ extensionFact check_48947e66ee34_2 (e check_48947e66ee34_2) = .yes) :=
  review_iff check_48947e66ee34_2 e
example : tests check_48947e66ee34_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第二条（节选）　本省行政区域内河道（包括湖泊、人工水道、行洪区、蓄洪区、滞洪区）的保护、治理、利用及其监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_e30c4a30459d_2 : Rule := ⟨"本省行政区域内", "河道（包括湖泊、人工水道、行洪区、蓄洪区、滞洪区）的保护、治理、利用", (some "及其监督管理活动")⟩
theorem rule_e30c4a30459d_2 (e : Evidence) :
    matched (review check_e30c4a30459d_2 e) ↔ (e check_e30c4a30459d_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e30c4a30459d_2).excluded = .no ∧
      ((e check_e30c4a30459d_2).primary "河道（包括湖泊、人工水道、行洪区、蓄洪区、滞洪区）的保护、治理、利用" = .yes ∨ extensionFact check_e30c4a30459d_2 (e check_e30c4a30459d_2) = .yes) :=
  review_iff check_e30c4a30459d_2 e
example : tests check_e30c4a30459d_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第二条（节选）　本省行政区域内保障老年人合法权益的活动适用本条例。
地域与主事项核对
-/
def check_73a0691bbe17_2 : Rule := ⟨"本省行政区域内", "保障老年人合法权益的活动", none⟩
theorem rule_73a0691bbe17_2 (e : Evidence) :
    matched (review check_73a0691bbe17_2 e) ↔ (e check_73a0691bbe17_2).withinArea "本省行政区域内" = .yes ∧
      (e check_73a0691bbe17_2).excluded = .no ∧
      ((e check_73a0691bbe17_2).primary "保障老年人合法权益的活动" = .yes ∨ extensionFact check_73a0691bbe17_2 (e check_73a0691bbe17_2) = .yes) :=
  review_iff check_73a0691bbe17_2 e
example : tests check_73a0691bbe17_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第二条（节选）　本省行政区域内的能源利用、监督管理及其相关活动适用本条例。
地域与主事项核对
-/
def check_bfb2189f743e_2 : Rule := ⟨"本省行政区域内", "的能源利用、监督管理及其相关活动", none⟩
theorem rule_bfb2189f743e_2 (e : Evidence) :
    matched (review check_bfb2189f743e_2 e) ↔ (e check_bfb2189f743e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_bfb2189f743e_2).excluded = .no ∧
      ((e check_bfb2189f743e_2).primary "的能源利用、监督管理及其相关活动" = .yes ∨ extensionFact check_bfb2189f743e_2 (e check_bfb2189f743e_2) = .yes) :=
  review_iff check_bfb2189f743e_2 e
example : tests check_bfb2189f743e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第二条（节选）　本省行政区域内促进革命老区振兴发展的相关活动，适用本条例。
地域与主事项核对
-/
def check_1c689c164d0a_2 : Rule := ⟨"本省行政区域内", "促进革命老区振兴发展的相关活动", none⟩
theorem rule_1c689c164d0a_2 (e : Evidence) :
    matched (review check_1c689c164d0a_2 e) ↔ (e check_1c689c164d0a_2).withinArea "本省行政区域内" = .yes ∧
      (e check_1c689c164d0a_2).excluded = .no ∧
      ((e check_1c689c164d0a_2).primary "促进革命老区振兴发展的相关活动" = .yes ∨ extensionFact check_1c689c164d0a_2 (e check_1c689c164d0a_2) = .yes) :=
  review_iff check_1c689c164d0a_2 e
example : tests check_1c689c164d0a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
