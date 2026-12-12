import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第二条（节选）　在本市行政区域内的专利管理及其相关活动适用本条例。
地域与主事项核对
-/
def check_459260f1d5f9_2 : Rule := ⟨"本市行政区域内", "的专利管理及其相关活动", none⟩
theorem rule_459260f1d5f9_2 (e : Evidence) :
    matched (review check_459260f1d5f9_2 e) ↔ (e check_459260f1d5f9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_459260f1d5f9_2).excluded = .no ∧
      ((e check_459260f1d5f9_2).primary "的专利管理及其相关活动" = .yes ∨ extensionFact check_459260f1d5f9_2 (e check_459260f1d5f9_2) = .yes) :=
  review_iff check_459260f1d5f9_2 e
example : tests check_459260f1d5f9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第二条（节选）　本条例适用于本市行政区域内公共汽车客运的规划、建设、经营及其相关的管理活动。
地域与主事项核对
-/
def check_0c395085d9ab_2 : Rule := ⟨"本市行政区域内", "公共汽车客运的规划、建设、经营及其相关的管理活动", none⟩
theorem rule_0c395085d9ab_2 (e : Evidence) :
    matched (review check_0c395085d9ab_2 e) ↔ (e check_0c395085d9ab_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0c395085d9ab_2).excluded = .no ∧
      ((e check_0c395085d9ab_2).primary "公共汽车客运的规划、建设、经营及其相关的管理活动" = .yes ∨ extensionFact check_0c395085d9ab_2 (e check_0c395085d9ab_2) = .yes) :=
  review_iff check_0c395085d9ab_2 e
example : tests check_0c395085d9ab_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第二条（节选）　本市行政区域内出租汽车客运经营和相关管理活动,适用本条例。
地域与主事项核对
-/
def check_3235b669d0ec_2 : Rule := ⟨"本市行政区域内", "出租汽车客运经营和相关管理活动,", none⟩
theorem rule_3235b669d0ec_2 (e : Evidence) :
    matched (review check_3235b669d0ec_2 e) ↔ (e check_3235b669d0ec_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3235b669d0ec_2).excluded = .no ∧
      ((e check_3235b669d0ec_2).primary "出租汽车客运经营和相关管理活动," = .yes ∨ extensionFact check_3235b669d0ec_2 (e check_3235b669d0ec_2) = .yes) :=
  review_iff check_3235b669d0ec_2 e
example : tests check_3235b669d0ec_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁波市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
原文节选
第二条（节选）　本市行政区域内的教育督导活动，适用本条例。
地域与主事项核对
-/
def check_d3bba3643b31_2 : Rule := ⟨"本市行政区域内", "的教育督导活动", none⟩
theorem rule_d3bba3643b31_2 (e : Evidence) :
    matched (review check_d3bba3643b31_2 e) ↔ (e check_d3bba3643b31_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d3bba3643b31_2).excluded = .no ∧
      ((e check_d3bba3643b31_2).primary "的教育督导活动" = .yes ∨ extensionFact check_d3bba3643b31_2 (e check_d3bba3643b31_2) = .yes) :=
  review_iff check_d3bba3643b31_2 e
example : tests check_d3bba3643b31_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第二条（节选）　本市行政区域内文物的保护、利用和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_0620c51a80d2_2 : Rule := ⟨"本市行政区域内", "文物的保护、利用", (some "和管理")⟩
theorem rule_0620c51a80d2_2 (e : Evidence) :
    matched (review check_0620c51a80d2_2 e) ↔ (e check_0620c51a80d2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0620c51a80d2_2).excluded = .no ∧
      ((e check_0620c51a80d2_2).primary "文物的保护、利用" = .yes ∨ extensionFact check_0620c51a80d2_2 (e check_0620c51a80d2_2) = .yes) :=
  review_iff check_0620c51a80d2_2 e
example : tests check_0620c51a80d2_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第二条（节选）　本条例适用于本市行政区域内法治乡村建设的促进、保障以及监督工作。
地域与主事项核对
-/
def check_baaeaea0ec70_2 : Rule := ⟨"本市行政区域内", "法治乡村建设的促进、保障以及监督工作", none⟩
theorem rule_baaeaea0ec70_2 (e : Evidence) :
    matched (review check_baaeaea0ec70_2 e) ↔ (e check_baaeaea0ec70_2).withinArea "本市行政区域内" = .yes ∧
      (e check_baaeaea0ec70_2).excluded = .no ∧
      ((e check_baaeaea0ec70_2).primary "法治乡村建设的促进、保障以及监督工作" = .yes ∨ extensionFact check_baaeaea0ec70_2 (e check_baaeaea0ec70_2) = .yes) :=
  review_iff check_baaeaea0ec70_2 e
example : tests check_baaeaea0ec70_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第二条（节选）　本规定适用于本市行政区域内的环境污染防治活动。
地域与主事项核对
-/
def check_2acdb610d04e_2 : Rule := ⟨"本市行政区域内", "的环境污染防治活动", none⟩
theorem rule_2acdb610d04e_2 (e : Evidence) :
    matched (review check_2acdb610d04e_2 e) ↔ (e check_2acdb610d04e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2acdb610d04e_2).excluded = .no ∧
      ((e check_2acdb610d04e_2).primary "的环境污染防治活动" = .yes ∨ extensionFact check_2acdb610d04e_2 (e check_2acdb610d04e_2) = .yes) :=
  review_iff check_2acdb610d04e_2 e
example : tests check_2acdb610d04e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第二条（节选）　本条例适用于本市行政区域内生活垃圾分类投放、收集、运输、处置及其监督管理等活动。
地域与主事项核对
-/
def check_1532cc55f251_2 : Rule := ⟨"本市行政区域内", "生活垃圾分类投放、收集、运输、处置及其监督管理等活动", none⟩
theorem rule_1532cc55f251_2 (e : Evidence) :
    matched (review check_1532cc55f251_2 e) ↔ (e check_1532cc55f251_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1532cc55f251_2).excluded = .no ∧
      ((e check_1532cc55f251_2).primary "生活垃圾分类投放、收集、运输、处置及其监督管理等活动" = .yes ∨ extensionFact check_1532cc55f251_2 (e check_1532cc55f251_2) = .yes) :=
  review_iff check_1532cc55f251_2 e
example : tests check_1532cc55f251_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第二条（节选）　本市行政区域内预防和制止家庭暴力,适用本条例。
地域与主事项核对
-/
def check_12ca3594e2e8_2 : Rule := ⟨"本市行政区域内", "预防和制止家庭暴力,", none⟩
theorem rule_12ca3594e2e8_2 (e : Evidence) :
    matched (review check_12ca3594e2e8_2 e) ↔ (e check_12ca3594e2e8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_12ca3594e2e8_2).excluded = .no ∧
      ((e check_12ca3594e2e8_2).primary "预防和制止家庭暴力," = .yes ∨ extensionFact check_12ca3594e2e8_2 (e check_12ca3594e2e8_2) = .yes) :=
  review_iff check_12ca3594e2e8_2 e
example : tests check_12ca3594e2e8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
