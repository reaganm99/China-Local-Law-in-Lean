import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第二条（节选）　本条例适用于本市行政区域内的住宅物业管理活动。
地域与主事项核对
-/
def check_f5f9713e0230_2 : Rule := ⟨"本市行政区域内", "的住宅物业管理活动", none⟩
theorem rule_f5f9713e0230_2 (e : Evidence) :
    matched (review check_f5f9713e0230_2 e) ↔ (e check_f5f9713e0230_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f5f9713e0230_2).excluded = .no ∧
      ((e check_f5f9713e0230_2).primary "的住宅物业管理活动" = .yes ∨ extensionFact check_f5f9713e0230_2 (e check_f5f9713e0230_2) = .yes) :=
  review_iff check_f5f9713e0230_2 e
example : tests check_f5f9713e0230_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第二条（节选）　本市行政区域内关林的保护管理和关圣文化的传承利用等活动，适用本条例。
地域与主事项核对
-/
def check_d1fe0527a545_2 : Rule := ⟨"本市行政区域内", "关林的保护管理和关圣文化的传承利用等活动", none⟩
theorem rule_d1fe0527a545_2 (e : Evidence) :
    matched (review check_d1fe0527a545_2 e) ↔ (e check_d1fe0527a545_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d1fe0527a545_2).excluded = .no ∧
      ((e check_d1fe0527a545_2).primary "关林的保护管理和关圣文化的传承利用等活动" = .yes ∨ extensionFact check_d1fe0527a545_2 (e check_d1fe0527a545_2) = .yes) :=
  review_iff check_d1fe0527a545_2 e
example : tests check_d1fe0527a545_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第二条（节选）　本市行政区域内的县乡公路养护管理适用本条例。
地域与主事项核对
-/
def check_488d2070ba75_2 : Rule := ⟨"本市行政区域内", "的县乡公路养护管理", none⟩
theorem rule_488d2070ba75_2 (e : Evidence) :
    matched (review check_488d2070ba75_2 e) ↔ (e check_488d2070ba75_2).withinArea "本市行政区域内" = .yes ∧
      (e check_488d2070ba75_2).excluded = .no ∧
      ((e check_488d2070ba75_2).primary "的县乡公路养护管理" = .yes ∨ extensionFact check_488d2070ba75_2 (e check_488d2070ba75_2) = .yes) :=
  review_iff check_488d2070ba75_2 e
example : tests check_488d2070ba75_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第二条（节选）　本市行政区域内城市轨道交通的规划、建设、运营、安全以及相关监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_cbeff2c52096_2 : Rule := ⟨"本市行政区域内", "城市轨道交通的规划、建设、运营、安全", (some "以及相关监督管理活动")⟩
theorem rule_cbeff2c52096_2 (e : Evidence) :
    matched (review check_cbeff2c52096_2 e) ↔ (e check_cbeff2c52096_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cbeff2c52096_2).excluded = .no ∧
      ((e check_cbeff2c52096_2).primary "城市轨道交通的规划、建设、运营、安全" = .yes ∨ extensionFact check_cbeff2c52096_2 (e check_cbeff2c52096_2) = .yes) :=
  review_iff check_cbeff2c52096_2 e
example : tests check_cbeff2c52096_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第二条（节选）　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_93b9ec6be6c3_2 : Rule := ⟨"本市行政区域内", "的大气污染防治", (some "及其监督管理活动")⟩
theorem rule_93b9ec6be6c3_2 (e : Evidence) :
    matched (review check_93b9ec6be6c3_2 e) ↔ (e check_93b9ec6be6c3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_93b9ec6be6c3_2).excluded = .no ∧
      ((e check_93b9ec6be6c3_2).primary "的大气污染防治" = .yes ∨ extensionFact check_93b9ec6be6c3_2 (e check_93b9ec6be6c3_2) = .yes) :=
  review_iff check_93b9ec6be6c3_2 e
example : tests check_93b9ec6be6c3_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第二条（节选）　本市行政区域内民宿业的发展、经营及监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_b15aa76890a7_2 : Rule := ⟨"本市行政区域内", "民宿业的发展、经营及监督管理等活动", none⟩
theorem rule_b15aa76890a7_2 (e : Evidence) :
    matched (review check_b15aa76890a7_2 e) ↔ (e check_b15aa76890a7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b15aa76890a7_2).excluded = .no ∧
      ((e check_b15aa76890a7_2).primary "民宿业的发展、经营及监督管理等活动" = .yes ∨ extensionFact check_b15aa76890a7_2 (e check_b15aa76890a7_2) = .yes) :=
  review_iff check_b15aa76890a7_2 e
example : tests check_b15aa76890a7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第二条（节选）　本市行政区域内的洛阳三彩保护、文化传承和产业发展等活动，适用本条例。
地域与主事项核对
-/
def check_5bb76533898f_2 : Rule := ⟨"本市行政区域内", "的洛阳三彩保护、文化传承和产业发展等活动", none⟩
theorem rule_5bb76533898f_2 (e : Evidence) :
    matched (review check_5bb76533898f_2 e) ↔ (e check_5bb76533898f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5bb76533898f_2).excluded = .no ∧
      ((e check_5bb76533898f_2).primary "的洛阳三彩保护、文化传承和产业发展等活动" = .yes ∨ extensionFact check_5bb76533898f_2 (e check_5bb76533898f_2) = .yes) :=
  review_iff check_5bb76533898f_2 e
example : tests check_5bb76533898f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第二条（节选）　本市行政区域内牡丹的保护管理、产业发展和文化传承等活动，适用本条例。
地域与主事项核对
-/
def check_7028c42ba2d4_2 : Rule := ⟨"本市行政区域内", "牡丹的保护管理、产业发展和文化传承等活动", none⟩
theorem rule_7028c42ba2d4_2 (e : Evidence) :
    matched (review check_7028c42ba2d4_2 e) ↔ (e check_7028c42ba2d4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7028c42ba2d4_2).excluded = .no ∧
      ((e check_7028c42ba2d4_2).primary "牡丹的保护管理、产业发展和文化传承等活动" = .yes ∨ extensionFact check_7028c42ba2d4_2 (e check_7028c42ba2d4_2) = .yes) :=
  review_iff check_7028c42ba2d4_2 e
example : tests check_7028c42ba2d4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第二条（节选）　本条例适用于本市行政区域内湿地的保护、利用和监督管理等活动。
地域与主事项核对
-/
def check_feaebb307d06_2 : Rule := ⟨"本市行政区域内", "湿地的保护、利用和监督管理等活动", none⟩
theorem rule_feaebb307d06_2 (e : Evidence) :
    matched (review check_feaebb307d06_2 e) ↔ (e check_feaebb307d06_2).withinArea "本市行政区域内" = .yes ∧
      (e check_feaebb307d06_2).excluded = .no ∧
      ((e check_feaebb307d06_2).primary "湿地的保护、利用和监督管理等活动" = .yes ∨ extensionFact check_feaebb307d06_2 (e check_feaebb307d06_2) = .yes) :=
  review_iff check_feaebb307d06_2 e
example : tests check_feaebb307d06_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第二条（节选）　在本市行政区域内开展环境保护教育活动，适用本条例。
地域与主事项核对
-/
def check_bc61a6a7e48a_2 : Rule := ⟨"本市行政区域内", "开展环境保护教育活动", none⟩
theorem rule_bc61a6a7e48a_2 (e : Evidence) :
    matched (review check_bc61a6a7e48a_2 e) ↔ (e check_bc61a6a7e48a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bc61a6a7e48a_2).excluded = .no ∧
      ((e check_bc61a6a7e48a_2).primary "开展环境保护教育活动" = .yes ∨ extensionFact check_bc61a6a7e48a_2 (e check_bc61a6a7e48a_2) = .yes) :=
  review_iff check_bc61a6a7e48a_2 e
example : tests check_bc61a6a7e48a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
