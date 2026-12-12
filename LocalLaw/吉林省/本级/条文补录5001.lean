import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第二条（节选）　本省行政区域内农村供水规划、建设、供水用水及相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_14a4fb4679e8_2 : Rule := ⟨"本省行政区域内", "农村供水规划、建设、供水用水", (some "及相关管理活动")⟩
theorem rule_14a4fb4679e8_2 (e : Evidence) :
    matched (review check_14a4fb4679e8_2 e) ↔ (e check_14a4fb4679e8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_14a4fb4679e8_2).excluded = .no ∧
      ((e check_14a4fb4679e8_2).primary "农村供水规划、建设、供水用水" = .yes ∨ extensionFact check_14a4fb4679e8_2 (e check_14a4fb4679e8_2) = .yes) :=
  review_iff check_14a4fb4679e8_2 e
example : tests check_14a4fb4679e8_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第二条（节选）　本省行政区域内的农村土地承包经营管理活动适用本条例。
地域与主事项核对
-/
def check_a225ee1f527c_2 : Rule := ⟨"本省行政区域内", "的农村土地承包经营管理活动", none⟩
theorem rule_a225ee1f527c_2 (e : Evidence) :
    matched (review check_a225ee1f527c_2 e) ↔ (e check_a225ee1f527c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a225ee1f527c_2).excluded = .no ∧
      ((e check_a225ee1f527c_2).primary "的农村土地承包经营管理活动" = .yes ∨ extensionFact check_a225ee1f527c_2 (e check_a225ee1f527c_2) = .yes) :=
  review_iff check_a225ee1f527c_2 e
example : tests check_a225ee1f527c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第二条（节选）　本省行政区域内的农村扶贫开发活动适用本条例。
地域与主事项核对
-/
def check_60469e0e59da_2 : Rule := ⟨"本省行政区域内", "的农村扶贫开发活动", none⟩
theorem rule_60469e0e59da_2 (e : Evidence) :
    matched (review check_60469e0e59da_2 e) ↔ (e check_60469e0e59da_2).withinArea "本省行政区域内" = .yes ∧
      (e check_60469e0e59da_2).excluded = .no ∧
      ((e check_60469e0e59da_2).primary "的农村扶贫开发活动" = .yes ∨ extensionFact check_60469e0e59da_2 (e check_60469e0e59da_2) = .yes) :=
  review_iff check_60469e0e59da_2 e
example : tests check_60469e0e59da_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第三条（节选）　在本省行政区域内查处窃电行为适用本条例。
地域与主事项核对
-/
def check_43d2f3050348_3 : Rule := ⟨"本省行政区域内", "查处窃电行为", none⟩
theorem rule_43d2f3050348_3 (e : Evidence) :
    matched (review check_43d2f3050348_3 e) ↔ (e check_43d2f3050348_3).withinArea "本省行政区域内" = .yes ∧
      (e check_43d2f3050348_3).excluded = .no ∧
      ((e check_43d2f3050348_3).primary "查处窃电行为" = .yes ∨ extensionFact check_43d2f3050348_3 (e check_43d2f3050348_3) = .yes) :=
  review_iff check_43d2f3050348_3 e
example : tests check_43d2f3050348_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第二条（节选）　本省行政区域内的古树名木保护活动，适用本条例。
地域与主事项核对
-/
def check_0a1b5ce57a17_2 : Rule := ⟨"本省行政区域内", "的古树名木保护活动", none⟩
theorem rule_0a1b5ce57a17_2 (e : Evidence) :
    matched (review check_0a1b5ce57a17_2 e) ↔ (e check_0a1b5ce57a17_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0a1b5ce57a17_2).excluded = .no ∧
      ((e check_0a1b5ce57a17_2).primary "的古树名木保护活动" = .yes ∨ extensionFact check_0a1b5ce57a17_2 (e check_0a1b5ce57a17_2) = .yes) :=
  review_iff check_0a1b5ce57a17_2 e
example : tests check_0a1b5ce57a17_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第三条（节选）　本省行政区域内地方志编纂、开发利用和管理工作适用本条例。
地域和管理活动扩展核对
-/
def check_c89f8631037f_3 : Rule := ⟨"本省行政区域内", "地方志编纂、开发利用", (some "和管理工作")⟩
theorem rule_c89f8631037f_3 (e : Evidence) :
    matched (review check_c89f8631037f_3 e) ↔ (e check_c89f8631037f_3).withinArea "本省行政区域内" = .yes ∧
      (e check_c89f8631037f_3).excluded = .no ∧
      ((e check_c89f8631037f_3).primary "地方志编纂、开发利用" = .yes ∨ extensionFact check_c89f8631037f_3 (e check_c89f8631037f_3) = .yes) :=
  review_iff check_c89f8631037f_3 e
example : tests check_c89f8631037f_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第三条（节选）　本省行政区域内地方铁路的规划、建设、运营管理和安全保护适用本条例。
地域与主事项核对
-/
def check_3e23d8a78fae_3 : Rule := ⟨"本省行政区域内", "地方铁路的规划、建设、运营管理和安全保护", none⟩
theorem rule_3e23d8a78fae_3 (e : Evidence) :
    matched (review check_3e23d8a78fae_3 e) ↔ (e check_3e23d8a78fae_3).withinArea "本省行政区域内" = .yes ∧
      (e check_3e23d8a78fae_3).excluded = .no ∧
      ((e check_3e23d8a78fae_3).primary "地方铁路的规划、建设、运营管理和安全保护" = .yes ∨ extensionFact check_3e23d8a78fae_3 (e check_3e23d8a78fae_3) = .yes) :=
  review_iff check_3e23d8a78fae_3 e
example : tests check_3e23d8a78fae_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第二条（节选）　本省行政区域内村民委员会的设立、撤销、范围调整、监督适用本办法。
地域与主事项核对
-/
def check_0b03233960e6_2 : Rule := ⟨"本省行政区域内", "村民委员会的设立、撤销、范围调整、监督", none⟩
theorem rule_0b03233960e6_2 (e : Evidence) :
    matched (review check_0b03233960e6_2 e) ↔ (e check_0b03233960e6_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0b03233960e6_2).excluded = .no ∧
      ((e check_0b03233960e6_2).primary "村民委员会的设立、撤销、范围调整、监督" = .yes ∨ extensionFact check_0b03233960e6_2 (e check_0b03233960e6_2) = .yes) :=
  review_iff check_0b03233960e6_2 e
example : tests check_0b03233960e6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第二条（节选）　本省行政区域内的志愿服务活动适用本条例。
地域与主事项核对
-/
def check_00447b73b3b8_2 : Rule := ⟨"本省行政区域内", "的志愿服务活动", none⟩
theorem rule_00447b73b3b8_2 (e : Evidence) :
    matched (review check_00447b73b3b8_2 e) ↔ (e check_00447b73b3b8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_00447b73b3b8_2).excluded = .no ∧
      ((e check_00447b73b3b8_2).primary "的志愿服务活动" = .yes ∨ extensionFact check_00447b73b3b8_2 (e check_00447b73b3b8_2) = .yes) :=
  review_iff check_00447b73b3b8_2 e
example : tests check_00447b73b3b8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第二条（节选）　在本省行政区域内从事技术交易和技术交易服务及相关活动，适用本条例。
地域与主事项核对
-/
def check_aa89eb196cb2_2 : Rule := ⟨"本省行政区域内", "从事技术交易和技术交易服务及相关活动", none⟩
theorem rule_aa89eb196cb2_2 (e : Evidence) :
    matched (review check_aa89eb196cb2_2 e) ↔ (e check_aa89eb196cb2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_aa89eb196cb2_2).excluded = .no ∧
      ((e check_aa89eb196cb2_2).primary "从事技术交易和技术交易服务及相关活动" = .yes ∨ extensionFact check_aa89eb196cb2_2 (e check_aa89eb196cb2_2) = .yes) :=
  review_iff check_aa89eb196cb2_2 e
example : tests check_aa89eb196cb2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第二条（节选）　本省行政区域内机动车和非道路移动机械排放污染的防治适用本条例。
地域与主事项核对
-/
def check_d42be48565b9_2 : Rule := ⟨"本省行政区域内", "机动车和非道路移动机械排放污染的防治", none⟩
theorem rule_d42be48565b9_2 (e : Evidence) :
    matched (review check_d42be48565b9_2 e) ↔ (e check_d42be48565b9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_d42be48565b9_2).excluded = .no ∧
      ((e check_d42be48565b9_2).primary "机动车和非道路移动机械排放污染的防治" = .yes ∨ extensionFact check_d42be48565b9_2 (e check_d42be48565b9_2) = .yes) :=
  review_iff check_d42be48565b9_2 e
example : tests check_d42be48565b9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第二条（节选）　本省行政区域内松花江流域水生态环境保护各类活动，适用本条例。
地域与主事项核对
-/
def check_d30df981da4e_2 : Rule := ⟨"本省行政区域内", "松花江流域水生态环境保护各类活动", none⟩
theorem rule_d30df981da4e_2 (e : Evidence) :
    matched (review check_d30df981da4e_2 e) ↔ (e check_d30df981da4e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_d30df981da4e_2).excluded = .no ∧
      ((e check_d30df981da4e_2).primary "松花江流域水生态环境保护各类活动" = .yes ∨ extensionFact check_d30df981da4e_2 (e check_d30df981da4e_2) = .yes) :=
  review_iff check_d30df981da4e_2 e
example : tests check_d30df981da4e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第二条（节选）　本省行政区域内从事民用建筑节能与发展新型墙体材料的活动适用本条例。
地域与主事项核对
-/
def check_c31abd5f85ef_2 : Rule := ⟨"本省行政区域内", "从事民用建筑节能与发展新型墙体材料的活动", none⟩
theorem rule_c31abd5f85ef_2 (e : Evidence) :
    matched (review check_c31abd5f85ef_2 e) ↔ (e check_c31abd5f85ef_2).withinArea "本省行政区域内" = .yes ∧
      (e check_c31abd5f85ef_2).excluded = .no ∧
      ((e check_c31abd5f85ef_2).primary "从事民用建筑节能与发展新型墙体材料的活动" = .yes ∨ extensionFact check_c31abd5f85ef_2 (e check_c31abd5f85ef_2) = .yes) :=
  review_iff check_c31abd5f85ef_2 e
example : tests check_c31abd5f85ef_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第二条（节选）　在本省行政区域内从事水网建设相关的规划编制、工程管理和保护、保障与监督等活动，适用本条例。
地域与主事项核对
-/
def check_c24229e3dc52_2 : Rule := ⟨"本省行政区域内", "从事水网建设相关的规划编制、工程管理和保护、保障与监督等活动", none⟩
theorem rule_c24229e3dc52_2 (e : Evidence) :
    matched (review check_c24229e3dc52_2 e) ↔ (e check_c24229e3dc52_2).withinArea "本省行政区域内" = .yes ∧
      (e check_c24229e3dc52_2).excluded = .no ∧
      ((e check_c24229e3dc52_2).primary "从事水网建设相关的规划编制、工程管理和保护、保障与监督等活动" = .yes ∨ extensionFact check_c24229e3dc52_2 (e check_c24229e3dc52_2) = .yes) :=
  review_iff check_c24229e3dc52_2 e
example : tests check_c24229e3dc52_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第三条（节选）　本省行政区域内清真食品的生产、储运、销售及监督管理工作适用本条例。
地域和管理活动扩展核对
-/
def check_218f4dce1bfa_3 : Rule := ⟨"本省行政区域内", "清真食品的生产、储运、销售", (some "及监督管理工作")⟩
theorem rule_218f4dce1bfa_3 (e : Evidence) :
    matched (review check_218f4dce1bfa_3 e) ↔ (e check_218f4dce1bfa_3).withinArea "本省行政区域内" = .yes ∧
      (e check_218f4dce1bfa_3).excluded = .no ∧
      ((e check_218f4dce1bfa_3).primary "清真食品的生产、储运、销售" = .yes ∨ extensionFact check_218f4dce1bfa_3 (e check_218f4dce1bfa_3) = .yes) :=
  review_iff check_218f4dce1bfa_3 e
example : tests check_218f4dce1bfa_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第二条（节选）　本省行政区域内从事草原规划、保护、建设、利用和管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_85509be71e2d_2 : Rule := ⟨"本省行政区域内", "从事草原规划、保护、建设、利用", (some "和管理活动")⟩
theorem rule_85509be71e2d_2 (e : Evidence) :
    matched (review check_85509be71e2d_2 e) ↔ (e check_85509be71e2d_2).withinArea "本省行政区域内" = .yes ∧
      (e check_85509be71e2d_2).excluded = .no ∧
      ((e check_85509be71e2d_2).primary "从事草原规划、保护、建设、利用" = .yes ∨ extensionFact check_85509be71e2d_2 (e check_85509be71e2d_2) = .yes) :=
  review_iff check_85509be71e2d_2 e
example : tests check_85509be71e2d_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第二条（节选）　本条例适用于本省行政区域内的行政执法监督工作。
地域与主事项核对
-/
def check_bf93147cfd79_2 : Rule := ⟨"本省行政区域内", "的行政执法监督工作", none⟩
theorem rule_bf93147cfd79_2 (e : Evidence) :
    matched (review check_bf93147cfd79_2 e) ↔ (e check_bf93147cfd79_2).withinArea "本省行政区域内" = .yes ∧
      (e check_bf93147cfd79_2).excluded = .no ∧
      ((e check_bf93147cfd79_2).primary "的行政执法监督工作" = .yes ∨ extensionFact check_bf93147cfd79_2 (e check_bf93147cfd79_2) = .yes) :=
  review_iff check_bf93147cfd79_2 e
example : tests check_bf93147cfd79_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第二条（节选）　本条例适用于本省行政区域内道路运输经营、道路运输相关业务以及道路运输管理。
地域与主事项核对
-/
def check_116a26f32e0c_2 : Rule := ⟨"本省行政区域内", "道路运输经营、道路运输相关业务以及道路运输管理", none⟩
theorem rule_116a26f32e0c_2 (e : Evidence) :
    matched (review check_116a26f32e0c_2 e) ↔ (e check_116a26f32e0c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_116a26f32e0c_2).excluded = .no ∧
      ((e check_116a26f32e0c_2).primary "道路运输经营、道路运输相关业务以及道路运输管理" = .yes ∨ extensionFact check_116a26f32e0c_2 (e check_116a26f32e0c_2) = .yes) :=
  review_iff check_116a26f32e0c_2 e
example : tests check_116a26f32e0c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第二条（节选）　本省行政区域内的预防职务犯罪工作适用本条例。
地域与主事项核对
-/
def check_8459f33416d3_2 : Rule := ⟨"本省行政区域内", "的预防职务犯罪工作", none⟩
theorem rule_8459f33416d3_2 (e : Evidence) :
    matched (review check_8459f33416d3_2 e) ↔ (e check_8459f33416d3_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8459f33416d3_2).excluded = .no ∧
      ((e check_8459f33416d3_2).primary "的预防职务犯罪工作" = .yes ∨ extensionFact check_8459f33416d3_2 (e check_8459f33416d3_2) = .yes) :=
  review_iff check_8459f33416d3_2 e
example : tests check_8459f33416d3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第二条（节选）　本省行政区域内的高速公路路政管理适用本条例。
地域与主事项核对
-/
def check_b7611b55c640_2 : Rule := ⟨"本省行政区域内", "的高速公路路政管理", none⟩
theorem rule_b7611b55c640_2 (e : Evidence) :
    matched (review check_b7611b55c640_2 e) ↔ (e check_b7611b55c640_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b7611b55c640_2).excluded = .no ∧
      ((e check_b7611b55c640_2).primary "的高速公路路政管理" = .yes ∨ extensionFact check_b7611b55c640_2 (e check_b7611b55c640_2) = .yes) :=
  review_iff check_b7611b55c640_2 e
example : tests check_b7611b55c640_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
