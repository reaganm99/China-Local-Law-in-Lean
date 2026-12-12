import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第三条（节选）　本市行政区域内出租汽车客运经营和管理适用本条例。
地域和管理活动扩展核对
-/
def check_eb2336caf7cb_3 : Rule := ⟨"本市行政区域内", "出租汽车客运经营", (some "和管理")⟩
theorem rule_eb2336caf7cb_3 (e : Evidence) :
    matched (review check_eb2336caf7cb_3 e) ↔ (e check_eb2336caf7cb_3).withinArea "本市行政区域内" = .yes ∧
      (e check_eb2336caf7cb_3).excluded = .no ∧
      ((e check_eb2336caf7cb_3).primary "出租汽车客运经营" = .yes ∨ extensionFact check_eb2336caf7cb_3 (e check_eb2336caf7cb_3) = .yes) :=
  review_iff check_eb2336caf7cb_3 e
example : tests check_eb2336caf7cb_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第二条（节选）　本市行政区域内历史文化街区、历史建筑、不可移动文物和非物质文化遗产的保护、管理和利用适用本条例。
地域与主事项核对
-/
def check_606fdc3be4c2_2 : Rule := ⟨"本市行政区域内", "历史文化街区、历史建筑、不可移动文物和非物质文化遗产的保护、管理和利用", none⟩
theorem rule_606fdc3be4c2_2 (e : Evidence) :
    matched (review check_606fdc3be4c2_2 e) ↔ (e check_606fdc3be4c2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_606fdc3be4c2_2).excluded = .no ∧
      ((e check_606fdc3be4c2_2).primary "历史文化街区、历史建筑、不可移动文物和非物质文化遗产的保护、管理和利用" = .yes ∨ extensionFact check_606fdc3be4c2_2 (e check_606fdc3be4c2_2) = .yes) :=
  review_iff check_606fdc3be4c2_2 e
example : tests check_606fdc3be4c2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第二条（节选）　本市行政区域内的古树名木及古树后续资源的保护管理适用本规定。
地域与主事项核对
-/
def check_d1ddec3364b8_2 : Rule := ⟨"本市行政区域内", "的古树名木及古树后续资源的保护管理", none⟩
theorem rule_d1ddec3364b8_2 (e : Evidence) :
    matched (review check_d1ddec3364b8_2 e) ↔ (e check_d1ddec3364b8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d1ddec3364b8_2).excluded = .no ∧
      ((e check_d1ddec3364b8_2).primary "的古树名木及古树后续资源的保护管理" = .yes ∨ extensionFact check_d1ddec3364b8_2 (e check_d1ddec3364b8_2) = .yes) :=
  review_iff check_d1ddec3364b8_2 e
example : tests check_d1ddec3364b8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第二条（节选）　本市行政区域内城市公共汽车（含城市旅游专线公共汽车）客运的规划、建设、经营及相关的管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_11d0d8697cc2_2 : Rule := ⟨"本市行政区域内", "城市公共汽车（含城市旅游专线公共汽车）客运的规划、建设、经营", (some "及相关的管理活动")⟩
theorem rule_11d0d8697cc2_2 (e : Evidence) :
    matched (review check_11d0d8697cc2_2 e) ↔ (e check_11d0d8697cc2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_11d0d8697cc2_2).excluded = .no ∧
      ((e check_11d0d8697cc2_2).primary "城市公共汽车（含城市旅游专线公共汽车）客运的规划、建设、经营" = .yes ∨ extensionFact check_11d0d8697cc2_2 (e check_11d0d8697cc2_2) = .yes) :=
  review_iff check_11d0d8697cc2_2 e
example : tests check_11d0d8697cc2_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第二条（节选）　本市行政区域内城市道路设施、城市桥涵设施、城市道路照明设施的规划、建设、养护、维修和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_49e1a0e23cd7_2 : Rule := ⟨"本市行政区域内", "城市道路设施、城市桥涵设施、城市道路照明设施的规划、建设、养护、维修", (some "和管理")⟩
theorem rule_49e1a0e23cd7_2 (e : Evidence) :
    matched (review check_49e1a0e23cd7_2 e) ↔ (e check_49e1a0e23cd7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_49e1a0e23cd7_2).excluded = .no ∧
      ((e check_49e1a0e23cd7_2).primary "城市道路设施、城市桥涵设施、城市道路照明设施的规划、建设、养护、维修" = .yes ∨ extensionFact check_49e1a0e23cd7_2 (e check_49e1a0e23cd7_2) = .yes) :=
  review_iff check_49e1a0e23cd7_2 e
example : tests check_49e1a0e23cd7_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第二条（节选）　本市行政区域内智慧城市建设及相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_43fca26123dc_2 : Rule := ⟨"本市行政区域内", "智慧城市建设", (some "及相关管理活动")⟩
theorem rule_43fca26123dc_2 (e : Evidence) :
    matched (review check_43fca26123dc_2 e) ↔ (e check_43fca26123dc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_43fca26123dc_2).excluded = .no ∧
      ((e check_43fca26123dc_2).primary "智慧城市建设" = .yes ∨ extensionFact check_43fca26123dc_2 (e check_43fca26123dc_2) = .yes) :=
  review_iff check_43fca26123dc_2 e
example : tests check_43fca26123dc_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第二条（节选）　本市行政区域内的爱国卫生工作适用本办法。
地域与主事项核对
-/
def check_6b5b02c7cf71_2 : Rule := ⟨"本市行政区域内", "的爱国卫生工作", none⟩
theorem rule_6b5b02c7cf71_2 (e : Evidence) :
    matched (review check_6b5b02c7cf71_2 e) ↔ (e check_6b5b02c7cf71_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6b5b02c7cf71_2).excluded = .no ∧
      ((e check_6b5b02c7cf71_2).primary "的爱国卫生工作" = .yes ∨ extensionFact check_6b5b02c7cf71_2 (e check_6b5b02c7cf71_2) = .yes) :=
  review_iff check_6b5b02c7cf71_2 e
example : tests check_6b5b02c7cf71_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第二条（节选）　本市行政区域内防控和处置违反城乡规划法律、法规的违法建筑，适用本规定。
地域与主事项核对
-/
def check_8ed4966f512e_2 : Rule := ⟨"本市行政区域内", "防控和处置违反城乡规划法律、法规的违法建筑", none⟩
theorem rule_8ed4966f512e_2 (e : Evidence) :
    matched (review check_8ed4966f512e_2 e) ↔ (e check_8ed4966f512e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8ed4966f512e_2).excluded = .no ∧
      ((e check_8ed4966f512e_2).primary "防控和处置违反城乡规划法律、法规的违法建筑" = .yes ∨ extensionFact check_8ed4966f512e_2 (e check_8ed4966f512e_2) = .yes) :=
  review_iff check_8ed4966f512e_2 e
example : tests check_8ed4966f512e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
