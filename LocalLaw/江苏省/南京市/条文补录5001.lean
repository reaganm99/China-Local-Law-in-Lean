import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文节选
第二条（节选）　本市行政区域内体育经营活动及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_74cb355ed501_2 : Rule := ⟨"本市行政区域内", "体育经营活动", (some "及其监督管理")⟩
theorem rule_74cb355ed501_2 (e : Evidence) :
    matched (review check_74cb355ed501_2 e) ↔ (e check_74cb355ed501_2).withinArea "本市行政区域内" = .yes ∧
      (e check_74cb355ed501_2).excluded = .no ∧
      ((e check_74cb355ed501_2).primary "体育经营活动" = .yes ∨ extensionFact check_74cb355ed501_2 (e check_74cb355ed501_2) = .yes) :=
  review_iff check_74cb355ed501_2 e
example : tests check_74cb355ed501_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第二条（节选）　本市行政区域内的技术转移及其相关活动适用本条例。
地域与主事项核对
-/
def check_69fd8b4c0f87_2 : Rule := ⟨"本市行政区域内", "的技术转移及其相关活动", none⟩
theorem rule_69fd8b4c0f87_2 (e : Evidence) :
    matched (review check_69fd8b4c0f87_2 e) ↔ (e check_69fd8b4c0f87_2).withinArea "本市行政区域内" = .yes ∧
      (e check_69fd8b4c0f87_2).excluded = .no ∧
      ((e check_69fd8b4c0f87_2).primary "的技术转移及其相关活动" = .yes ∨ extensionFact check_69fd8b4c0f87_2 (e check_69fd8b4c0f87_2) = .yes) :=
  review_iff check_69fd8b4c0f87_2 e
example : tests check_69fd8b4c0f87_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第二条（节选）　本市行政区域内固体废物污染环境的防治及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_121b064c85d5_2 : Rule := ⟨"本市行政区域内", "固体废物污染环境的防治", (some "及其监督管理")⟩
theorem rule_121b064c85d5_2 (e : Evidence) :
    matched (review check_121b064c85d5_2 e) ↔ (e check_121b064c85d5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_121b064c85d5_2).excluded = .no ∧
      ((e check_121b064c85d5_2).primary "固体废物污染环境的防治" = .yes ∨ extensionFact check_121b064c85d5_2 (e check_121b064c85d5_2) = .yes) :=
  review_iff check_121b064c85d5_2 e
example : tests check_121b064c85d5_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第二条（节选）　本市行政区域内地下文物的保护、利用和管理适用本条例。
地域和管理活动扩展核对
-/
def check_e5fb432bb24b_2 : Rule := ⟨"本市行政区域内", "地下文物的保护、利用", (some "和管理")⟩
theorem rule_e5fb432bb24b_2 (e : Evidence) :
    matched (review check_e5fb432bb24b_2 e) ↔ (e check_e5fb432bb24b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e5fb432bb24b_2).excluded = .no ∧
      ((e check_e5fb432bb24b_2).primary "地下文物的保护、利用" = .yes ∨ extensionFact check_e5fb432bb24b_2 (e check_e5fb432bb24b_2) = .yes) :=
  review_iff check_e5fb432bb24b_2 e
example : tests check_e5fb432bb24b_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第二条（节选）　本条例适用于本市行政区域内城市绿化的规划、建设、保护和管理。
地域和管理活动扩展核对
-/
def check_6b6011b9f5ed_2 : Rule := ⟨"本市行政区域内", "城市绿化的规划、建设、保护", (some "和管理")⟩
theorem rule_6b6011b9f5ed_2 (e : Evidence) :
    matched (review check_6b6011b9f5ed_2 e) ↔ (e check_6b6011b9f5ed_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6b6011b9f5ed_2).excluded = .no ∧
      ((e check_6b6011b9f5ed_2).primary "城市绿化的规划、建设、保护" = .yes ∨ extensionFact check_6b6011b9f5ed_2 (e check_6b6011b9f5ed_2) = .yes) :=
  review_iff check_6b6011b9f5ed_2 e
example : tests check_6b6011b9f5ed_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第二条（节选）　本市行政区域内大气污染防治适用本条例。
地域与主事项核对
-/
def check_7be9f2a3a457_2 : Rule := ⟨"本市行政区域内", "大气污染防治", none⟩
theorem rule_7be9f2a3a457_2 (e : Evidence) :
    matched (review check_7be9f2a3a457_2 e) ↔ (e check_7be9f2a3a457_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7be9f2a3a457_2).excluded = .no ∧
      ((e check_7be9f2a3a457_2).primary "大气污染防治" = .yes ∨ extensionFact check_7be9f2a3a457_2 (e check_7be9f2a3a457_2) = .yes) :=
  review_iff check_7be9f2a3a457_2 e
example : tests check_7be9f2a3a457_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第三条（节选）　本市行政区域内对见义勇为人员的确认、奖励、保护和优抚等活动，适用本条例。
地域与主事项核对
-/
def check_7f7dfbdd987e_3 : Rule := ⟨"本市行政区域内", "对见义勇为人员的确认、奖励、保护和优抚等活动", none⟩
theorem rule_7f7dfbdd987e_3 (e : Evidence) :
    matched (review check_7f7dfbdd987e_3 e) ↔ (e check_7f7dfbdd987e_3).withinArea "本市行政区域内" = .yes ∧
      (e check_7f7dfbdd987e_3).excluded = .no ∧
      ((e check_7f7dfbdd987e_3).primary "对见义勇为人员的确认、奖励、保护和优抚等活动" = .yes ∨ extensionFact check_7f7dfbdd987e_3 (e check_7f7dfbdd987e_3) = .yes) :=
  review_iff check_7f7dfbdd987e_3 e
example : tests check_7f7dfbdd987e_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第二条（节选）　本市行政区域内的志愿者、志愿者组织、志愿服务对象及志愿服务活动适用本条例。
地域与主事项核对
-/
def check_da3237635d9a_2 : Rule := ⟨"本市行政区域内", "的志愿者、志愿者组织、志愿服务对象及志愿服务活动", none⟩
theorem rule_da3237635d9a_2 (e : Evidence) :
    matched (review check_da3237635d9a_2 e) ↔ (e check_da3237635d9a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_da3237635d9a_2).excluded = .no ∧
      ((e check_da3237635d9a_2).primary "的志愿者、志愿者组织、志愿服务对象及志愿服务活动" = .yes ∨ extensionFact check_da3237635d9a_2 (e check_da3237635d9a_2) = .yes) :=
  review_iff check_da3237635d9a_2 e
example : tests check_da3237635d9a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第二条（节选）　本市行政区域内排水和排水设施的规划、建设、运行、维护，以及对上述活动的监督管理，适用本条例。
地域与主事项核对
-/
def check_6c0d80ebec7c_2 : Rule := ⟨"本市行政区域内", "排水和排水设施的规划、建设、运行、维护，以及对上述活动的监督管理", none⟩
theorem rule_6c0d80ebec7c_2 (e : Evidence) :
    matched (review check_6c0d80ebec7c_2 e) ↔ (e check_6c0d80ebec7c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6c0d80ebec7c_2).excluded = .no ∧
      ((e check_6c0d80ebec7c_2).primary "排水和排水设施的规划、建设、运行、维护，以及对上述活动的监督管理" = .yes ∨ extensionFact check_6c0d80ebec7c_2 (e check_6c0d80ebec7c_2) = .yes) :=
  review_iff check_6c0d80ebec7c_2 e
example : tests check_6c0d80ebec7c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第三条（节选）　本市行政区域内对法律、法规规定范围的各级各类教育实施教育督导，适用本条例。
地域与主事项核对
-/
def check_b2eec7f81bf0_3 : Rule := ⟨"本市行政区域内", "对法律、法规规定范围的各级各类教育实施教育督导", none⟩
theorem rule_b2eec7f81bf0_3 (e : Evidence) :
    matched (review check_b2eec7f81bf0_3 e) ↔ (e check_b2eec7f81bf0_3).withinArea "本市行政区域内" = .yes ∧
      (e check_b2eec7f81bf0_3).excluded = .no ∧
      ((e check_b2eec7f81bf0_3).primary "对法律、法规规定范围的各级各类教育实施教育督导" = .yes ∨ extensionFact check_b2eec7f81bf0_3 (e check_b2eec7f81bf0_3) = .yes) :=
  review_iff check_b2eec7f81bf0_3 e
example : tests check_b2eec7f81bf0_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第二条（节选）　本市行政区域内法人、其他组织和个人的档案管理和利用适用本条例。
地域与主事项核对
-/
def check_9e9aaedc9ae2_2 : Rule := ⟨"本市行政区域内", "法人、其他组织和个人的档案管理和利用", none⟩
theorem rule_9e9aaedc9ae2_2 (e : Evidence) :
    matched (review check_9e9aaedc9ae2_2 e) ↔ (e check_9e9aaedc9ae2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9e9aaedc9ae2_2).excluded = .no ∧
      ((e check_9e9aaedc9ae2_2).primary "法人、其他组织和个人的档案管理和利用" = .yes ∨ extensionFact check_9e9aaedc9ae2_2 (e check_9e9aaedc9ae2_2) = .yes) :=
  review_iff check_9e9aaedc9ae2_2 e
example : tests check_9e9aaedc9ae2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第二条（节选）　本市行政区域内水库的管理和保护，适用本条例。
地域与主事项核对
-/
def check_92795730f937_2 : Rule := ⟨"本市行政区域内", "水库的管理和保护", none⟩
theorem rule_92795730f937_2 (e : Evidence) :
    matched (review check_92795730f937_2 e) ↔ (e check_92795730f937_2).withinArea "本市行政区域内" = .yes ∧
      (e check_92795730f937_2).excluded = .no ∧
      ((e check_92795730f937_2).primary "水库的管理和保护" = .yes ∨ extensionFact check_92795730f937_2 (e check_92795730f937_2) = .yes) :=
  review_iff check_92795730f937_2 e
example : tests check_92795730f937_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第二条（节选）　本市行政区域内流动人口的信息采集和管理、公共服务和权益保障，适用本条例。
地域与主事项核对
-/
def check_7554387f4172_2 : Rule := ⟨"本市行政区域内", "流动人口的信息采集和管理、公共服务和权益保障", none⟩
theorem rule_7554387f4172_2 (e : Evidence) :
    matched (review check_7554387f4172_2 e) ↔ (e check_7554387f4172_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7554387f4172_2).excluded = .no ∧
      ((e check_7554387f4172_2).primary "流动人口的信息采集和管理、公共服务和权益保障" = .yes ∨ extensionFact check_7554387f4172_2 (e check_7554387f4172_2) = .yes) :=
  review_iff check_7554387f4172_2 e
example : tests check_7554387f4172_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第二条（节选）　本市行政区域内道路交通安全管理适用本条例。
地域与主事项核对
-/
def check_e3b6f3942ad4_2 : Rule := ⟨"本市行政区域内", "道路交通安全管理", none⟩
theorem rule_e3b6f3942ad4_2 (e : Evidence) :
    matched (review check_e3b6f3942ad4_2 e) ↔ (e check_e3b6f3942ad4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e3b6f3942ad4_2).excluded = .no ∧
      ((e check_e3b6f3942ad4_2).primary "道路交通安全管理" = .yes ∨ extensionFact check_e3b6f3942ad4_2 (e check_e3b6f3942ad4_2) = .yes) :=
  review_iff check_e3b6f3942ad4_2 e
example : tests check_e3b6f3942ad4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
