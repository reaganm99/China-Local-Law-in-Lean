import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第二条（节选）　在本市行政区域内依法登记注册的私营企业和个体工商户适用本条例。
地域与主事项核对
-/
def check_30c186e41709_2 : Rule := ⟨"本市行政区域内", "依法登记注册的私营企业和个体工商户", none⟩
theorem rule_30c186e41709_2 (e : Evidence) :
    matched (review check_30c186e41709_2 e) ↔ (e check_30c186e41709_2).withinArea "本市行政区域内" = .yes ∧
      (e check_30c186e41709_2).excluded = .no ∧
      ((e check_30c186e41709_2).primary "依法登记注册的私营企业和个体工商户" = .yes ∨ extensionFact check_30c186e41709_2 (e check_30c186e41709_2) = .yes) :=
  review_iff check_30c186e41709_2 e
example : tests check_30c186e41709_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第二条（节选）　本市行政区域内的公园、公园周边景观以及规划确定的公园用地管理适用本条例。
地域与主事项核对
-/
def check_ddf273c16e37_2 : Rule := ⟨"本市行政区域内", "的公园、公园周边景观以及规划确定的公园用地管理", none⟩
theorem rule_ddf273c16e37_2 (e : Evidence) :
    matched (review check_ddf273c16e37_2 e) ↔ (e check_ddf273c16e37_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ddf273c16e37_2).excluded = .no ∧
      ((e check_ddf273c16e37_2).primary "的公园、公园周边景观以及规划确定的公园用地管理" = .yes ∨ extensionFact check_ddf273c16e37_2 (e check_ddf273c16e37_2) = .yes) :=
  review_iff check_ddf273c16e37_2 e
example : tests check_ddf273c16e37_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第二条（节选）　本市行政区域内的城市更新活动及其监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_491eeed24ef3_2 : Rule := ⟨"本市行政区域内", "的城市更新活动", (some "及其监督管理")⟩
theorem rule_491eeed24ef3_2 (e : Evidence) :
    matched (review check_491eeed24ef3_2 e) ↔ (e check_491eeed24ef3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_491eeed24ef3_2).excluded = .no ∧
      ((e check_491eeed24ef3_2).primary "的城市更新活动" = .yes ∨ extensionFact check_491eeed24ef3_2 (e check_491eeed24ef3_2) = .yes) :=
  review_iff check_491eeed24ef3_2 e
example : tests check_491eeed24ef3_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第二条（节选）　本市行政区域内的文物保护工作适用本办法。
地域与主事项核对
-/
def check_d7fd767c9e16_2 : Rule := ⟨"本市行政区域内", "的文物保护工作", none⟩
theorem rule_d7fd767c9e16_2 (e : Evidence) :
    matched (review check_d7fd767c9e16_2 e) ↔ (e check_d7fd767c9e16_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d7fd767c9e16_2).excluded = .no ∧
      ((e check_d7fd767c9e16_2).primary "的文物保护工作" = .yes ∨ extensionFact check_d7fd767c9e16_2 (e check_d7fd767c9e16_2) = .yes) :=
  review_iff check_d7fd767c9e16_2 e
example : tests check_d7fd767c9e16_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第二条（节选）　本市行政区域内小规模食品生产经营活动及其管理，适用本规定。
地域和管理活动扩展核对
-/
def check_02061cc0a627_2 : Rule := ⟨"本市行政区域内", "小规模食品生产经营活动", (some "及其管理")⟩
theorem rule_02061cc0a627_2 (e : Evidence) :
    matched (review check_02061cc0a627_2 e) ↔ (e check_02061cc0a627_2).withinArea "本市行政区域内" = .yes ∧
      (e check_02061cc0a627_2).excluded = .no ∧
      ((e check_02061cc0a627_2).primary "小规模食品生产经营活动" = .yes ∨ extensionFact check_02061cc0a627_2 (e check_02061cc0a627_2) = .yes) :=
  review_iff check_02061cc0a627_2 e
example : tests check_02061cc0a627_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第二条（节选）　本市行政区域内市容环境卫生工作适用本条例。
地域与主事项核对
-/
def check_eece1816ecf7_2 : Rule := ⟨"本市行政区域内", "市容环境卫生工作", none⟩
theorem rule_eece1816ecf7_2 (e : Evidence) :
    matched (review check_eece1816ecf7_2 e) ↔ (e check_eece1816ecf7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_eece1816ecf7_2).excluded = .no ∧
      ((e check_eece1816ecf7_2).primary "市容环境卫生工作" = .yes ∨ extensionFact check_eece1816ecf7_2 (e check_eece1816ecf7_2) = .yes) :=
  review_iff check_eece1816ecf7_2 e
example : tests check_eece1816ecf7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第二条（节选）　本市行政区域内数字经济促进相关活动适用本条例。
地域与主事项核对
-/
def check_38d40b066a52_2 : Rule := ⟨"本市行政区域内", "数字经济促进相关活动", none⟩
theorem rule_38d40b066a52_2 (e : Evidence) :
    matched (review check_38d40b066a52_2 e) ↔ (e check_38d40b066a52_2).withinArea "本市行政区域内" = .yes ∧
      (e check_38d40b066a52_2).excluded = .no ∧
      ((e check_38d40b066a52_2).primary "数字经济促进相关活动" = .yes ∨ extensionFact check_38d40b066a52_2 (e check_38d40b066a52_2) = .yes) :=
  review_iff check_38d40b066a52_2 e
example : tests check_38d40b066a52_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第二条（节选）　本市行政区域内机动车停车设施规划、设置、使用，以及停车秩序、服务、收费适用本条例。
地域与主事项核对
-/
def check_68a446d89fc1_2 : Rule := ⟨"本市行政区域内", "机动车停车设施规划、设置、使用，以及停车秩序、服务、收费", none⟩
theorem rule_68a446d89fc1_2 (e : Evidence) :
    matched (review check_68a446d89fc1_2 e) ↔ (e check_68a446d89fc1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_68a446d89fc1_2).excluded = .no ∧
      ((e check_68a446d89fc1_2).primary "机动车停车设施规划、设置、使用，以及停车秩序、服务、收费" = .yes ∨ extensionFact check_68a446d89fc1_2 (e check_68a446d89fc1_2) = .yes) :=
  review_iff check_68a446d89fc1_2 e
example : tests check_68a446d89fc1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
