import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第二条（节选）　本条例适用于本省行政区域内对商品价格、服务价格和行政事业性收费的监督检查。
地域与主事项核对
-/
def check_5ab207dc2548_2 : Rule := ⟨"本省行政区域内", "对商品价格、服务价格和行政事业性收费的监督检查", none⟩
theorem rule_5ab207dc2548_2 (e : Evidence) :
    matched (review check_5ab207dc2548_2 e) ↔ (e check_5ab207dc2548_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5ab207dc2548_2).excluded = .no ∧
      ((e check_5ab207dc2548_2).primary "对商品价格、服务价格和行政事业性收费的监督检查" = .yes ∨ extensionFact check_5ab207dc2548_2 (e check_5ab207dc2548_2) = .yes) :=
  review_iff check_5ab207dc2548_2 e
example : tests check_5ab207dc2548_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第二条（节选）　本条例适用于本省行政区域内促进革命老区振兴发展的相关活动。
地域与主事项核对
-/
def check_29a923e2d56e_2 : Rule := ⟨"本省行政区域内", "促进革命老区振兴发展的相关活动", none⟩
theorem rule_29a923e2d56e_2 (e : Evidence) :
    matched (review check_29a923e2d56e_2 e) ↔ (e check_29a923e2d56e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_29a923e2d56e_2).excluded = .no ∧
      ((e check_29a923e2d56e_2).primary "促进革命老区振兴发展的相关活动" = .yes ∨ extensionFact check_29a923e2d56e_2 (e check_29a923e2d56e_2) = .yes) :=
  review_iff check_29a923e2d56e_2 e
example : tests check_29a923e2d56e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第二条（节选）　本条例适用于本省行政区域内的一切单位和适龄公民。
地域与主事项核对
-/
def check_79391f39f5c7_2 : Rule := ⟨"本省行政区域内", "的一切单位和适龄公民", none⟩
theorem rule_79391f39f5c7_2 (e : Evidence) :
    matched (review check_79391f39f5c7_2 e) ↔ (e check_79391f39f5c7_2).withinArea "本省行政区域内" = .yes ∧
      (e check_79391f39f5c7_2).excluded = .no ∧
      ((e check_79391f39f5c7_2).primary "的一切单位和适龄公民" = .yes ∨ extensionFact check_79391f39f5c7_2 (e check_79391f39f5c7_2) = .yes) :=
  review_iff check_79391f39f5c7_2 e
example : tests check_79391f39f5c7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第三条（节选）　本条例适用于本省行政区域内的企业及其他经济组织（以下统称用人单位）和与之形成劳动关系的劳动者。
地域与主事项核对
-/
def check_4c8391f57392_3 : Rule := ⟨"本省行政区域内", "的企业及其他经济组织（以下统称用人单位）和与之形成劳动关系的劳动者", none⟩
theorem rule_4c8391f57392_3 (e : Evidence) :
    matched (review check_4c8391f57392_3 e) ↔ (e check_4c8391f57392_3).withinArea "本省行政区域内" = .yes ∧
      (e check_4c8391f57392_3).excluded = .no ∧
      ((e check_4c8391f57392_3).primary "的企业及其他经济组织（以下统称用人单位）和与之形成劳动关系的劳动者" = .yes ∨ extensionFact check_4c8391f57392_3 (e check_4c8391f57392_3) = .yes) :=
  review_iff check_4c8391f57392_3 e
example : tests check_4c8391f57392_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第二条（节选）　本条例适用于本省行政区域内古树名木的保护管理。
地域与主事项核对
-/
def check_9b05e902156a_2 : Rule := ⟨"本省行政区域内", "古树名木的保护管理", none⟩
theorem rule_9b05e902156a_2 (e : Evidence) :
    matched (review check_9b05e902156a_2 e) ↔ (e check_9b05e902156a_2).withinArea "本省行政区域内" = .yes ∧
      (e check_9b05e902156a_2).excluded = .no ∧
      ((e check_9b05e902156a_2).primary "古树名木的保护管理" = .yes ∨ extensionFact check_9b05e902156a_2 (e check_9b05e902156a_2) = .yes) :=
  review_iff check_9b05e902156a_2 e
example : tests check_9b05e902156a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第二条（节选）　本省行政区域内国家通用语言文字的使用及其管理和监督适用本办法。
地域与主事项核对
-/
def check_b5b9dd7015e2_2 : Rule := ⟨"本省行政区域内", "国家通用语言文字的使用及其管理和监督", none⟩
theorem rule_b5b9dd7015e2_2 (e : Evidence) :
    matched (review check_b5b9dd7015e2_2 e) ↔ (e check_b5b9dd7015e2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b5b9dd7015e2_2).excluded = .no ∧
      ((e check_b5b9dd7015e2_2).primary "国家通用语言文字的使用及其管理和监督" = .yes ∨ extensionFact check_b5b9dd7015e2_2 (e check_b5b9dd7015e2_2) = .yes) :=
  review_iff check_b5b9dd7015e2_2 e
example : tests check_b5b9dd7015e2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第二条（节选）　本办法适用于本省行政区域内标准的制定、实施和标准化创新发展以及监督管理活动。
地域和管理活动扩展核对
-/
def check_bf4738d333a2_2 : Rule := ⟨"本省行政区域内", "标准的制定、实施和标准化创新发展", (some "以及监督管理活动")⟩
theorem rule_bf4738d333a2_2 (e : Evidence) :
    matched (review check_bf4738d333a2_2 e) ↔ (e check_bf4738d333a2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_bf4738d333a2_2).excluded = .no ∧
      ((e check_bf4738d333a2_2).primary "标准的制定、实施和标准化创新发展" = .yes ∨ extensionFact check_bf4738d333a2_2 (e check_bf4738d333a2_2) = .yes) :=
  review_iff check_bf4738d333a2_2 e
example : tests check_bf4738d333a2_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第二条（节选）　在本省行政区域内从事抗旱活动适用本条例。
地域与主事项核对
-/
def check_38276d6bed22_2 : Rule := ⟨"本省行政区域内", "从事抗旱活动", none⟩
theorem rule_38276d6bed22_2 (e : Evidence) :
    matched (review check_38276d6bed22_2 e) ↔ (e check_38276d6bed22_2).withinArea "本省行政区域内" = .yes ∧
      (e check_38276d6bed22_2).excluded = .no ∧
      ((e check_38276d6bed22_2).primary "从事抗旱活动" = .yes ∨ extensionFact check_38276d6bed22_2 (e check_38276d6bed22_2) = .yes) :=
  review_iff check_38276d6bed22_2 e
example : tests check_38276d6bed22_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第二条（节选）　本条例适用于本省行政区域内的教育督导活动。
地域与主事项核对
-/
def check_96c7bb66ac1e_2 : Rule := ⟨"本省行政区域内", "的教育督导活动", none⟩
theorem rule_96c7bb66ac1e_2 (e : Evidence) :
    matched (review check_96c7bb66ac1e_2 e) ↔ (e check_96c7bb66ac1e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_96c7bb66ac1e_2).excluded = .no ∧
      ((e check_96c7bb66ac1e_2).primary "的教育督导活动" = .yes ∨ extensionFact check_96c7bb66ac1e_2 (e check_96c7bb66ac1e_2) = .yes) :=
  review_iff check_96c7bb66ac1e_2 e
example : tests check_96c7bb66ac1e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第二条（节选）　本省行政区域内的行政执法监督工作，适用本条例。
地域与主事项核对
-/
def check_8caffbd33df9_2 : Rule := ⟨"本省行政区域内", "的行政执法监督工作", none⟩
theorem rule_8caffbd33df9_2 (e : Evidence) :
    matched (review check_8caffbd33df9_2 e) ↔ (e check_8caffbd33df9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8caffbd33df9_2).excluded = .no ∧
      ((e check_8caffbd33df9_2).primary "的行政执法监督工作" = .yes ∨ extensionFact check_8caffbd33df9_2 (e check_8caffbd33df9_2) = .yes) :=
  review_iff check_8caffbd33df9_2 e
example : tests check_8caffbd33df9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第三条（节选）　本条例适用于本省行政区域内见义勇为人员的确认、奖励和保障。
地域与主事项核对
-/
def check_24a5bc6495e9_3 : Rule := ⟨"本省行政区域内", "见义勇为人员的确认、奖励和保障", none⟩
theorem rule_24a5bc6495e9_3 (e : Evidence) :
    matched (review check_24a5bc6495e9_3 e) ↔ (e check_24a5bc6495e9_3).withinArea "本省行政区域内" = .yes ∧
      (e check_24a5bc6495e9_3).excluded = .no ∧
      ((e check_24a5bc6495e9_3).primary "见义勇为人员的确认、奖励和保障" = .yes ∨ extensionFact check_24a5bc6495e9_3 (e check_24a5bc6495e9_3) = .yes) :=
  review_iff check_24a5bc6495e9_3 e
example : tests check_24a5bc6495e9_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第二条（节选）　本条例适用于本省行政区域内的食品、食品添加剂、食品相关产品的生产、经营、使用、贮存、运输和安全管理等活动。
地域与主事项核对
-/
def check_fc44524b33ec_2 : Rule := ⟨"本省行政区域内", "的食品、食品添加剂、食品相关产品的生产、经营、使用、贮存、运输和安全管理等活动", none⟩
theorem rule_fc44524b33ec_2 (e : Evidence) :
    matched (review check_fc44524b33ec_2 e) ↔ (e check_fc44524b33ec_2).withinArea "本省行政区域内" = .yes ∧
      (e check_fc44524b33ec_2).excluded = .no ∧
      ((e check_fc44524b33ec_2).primary "的食品、食品添加剂、食品相关产品的生产、经营、使用、贮存、运输和安全管理等活动" = .yes ∨ extensionFact check_fc44524b33ec_2 (e check_fc44524b33ec_2) = .yes) :=
  review_iff check_fc44524b33ec_2 e
example : tests check_fc44524b33ec_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
