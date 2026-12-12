import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第二条（节选）　本条例适用于本市行政区域内历史文化名城的保护和监督管理等活动。
地域与主事项核对
-/
def check_826390397154_2 : Rule := ⟨"本市行政区域内", "历史文化名城的保护和监督管理等活动", none⟩
theorem rule_826390397154_2 (e : Evidence) :
    matched (review check_826390397154_2 e) ↔ (e check_826390397154_2).withinArea "本市行政区域内" = .yes ∧
      (e check_826390397154_2).excluded = .no ∧
      ((e check_826390397154_2).primary "历史文化名城的保护和监督管理等活动" = .yes ∨ extensionFact check_826390397154_2 (e check_826390397154_2) = .yes) :=
  review_iff check_826390397154_2 e
example : tests check_826390397154_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第二条（节选）　本条例适用于本市行政区域内城市(含建制镇)规划区内城市绿化的规划、建设、保护和管理。
地域和管理活动扩展核对
-/
def check_89070957948b_2 : Rule := ⟨"本市行政区域内", "城市(含建制镇)规划区内城市绿化的规划、建设、保护", (some "和管理")⟩
theorem rule_89070957948b_2 (e : Evidence) :
    matched (review check_89070957948b_2 e) ↔ (e check_89070957948b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_89070957948b_2).excluded = .no ∧
      ((e check_89070957948b_2).primary "城市(含建制镇)规划区内城市绿化的规划、建设、保护" = .yes ∨ extensionFact check_89070957948b_2 (e check_89070957948b_2) = .yes) :=
  review_iff check_89070957948b_2 e
example : tests check_89070957948b_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第二条（节选）　本市行政区域内的妇女权益保障适用本条例。
地域与主事项核对
-/
def check_7cb2c352e524_2 : Rule := ⟨"本市行政区域内", "的妇女权益保障", none⟩
theorem rule_7cb2c352e524_2 (e : Evidence) :
    matched (review check_7cb2c352e524_2 e) ↔ (e check_7cb2c352e524_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7cb2c352e524_2).excluded = .no ∧
      ((e check_7cb2c352e524_2).primary "的妇女权益保障" = .yes ∨ extensionFact check_7cb2c352e524_2 (e check_7cb2c352e524_2) = .yes) :=
  review_iff check_7cb2c352e524_2 e
example : tests check_7cb2c352e524_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第二条（节选）　本市行政区域内的校车安全管理适用本条例。
地域与主事项核对
-/
def check_ed2472ebe6fb_2 : Rule := ⟨"本市行政区域内", "的校车安全管理", none⟩
theorem rule_ed2472ebe6fb_2 (e : Evidence) :
    matched (review check_ed2472ebe6fb_2 e) ↔ (e check_ed2472ebe6fb_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ed2472ebe6fb_2).excluded = .no ∧
      ((e check_ed2472ebe6fb_2).primary "的校车安全管理" = .yes ∨ extensionFact check_ed2472ebe6fb_2 (e check_ed2472ebe6fb_2) = .yes) :=
  review_iff check_ed2472ebe6fb_2 e
example : tests check_ed2472ebe6fb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第二条（节选）　本条例适用于本市行政区域内违反城乡规划管理法律、法规规定的违法建设的防控和查处。
地域与主事项核对
-/
def check_348b32b5451e_2 : Rule := ⟨"本市行政区域内", "违反城乡规划管理法律、法规规定的违法建设的防控和查处", none⟩
theorem rule_348b32b5451e_2 (e : Evidence) :
    matched (review check_348b32b5451e_2 e) ↔ (e check_348b32b5451e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_348b32b5451e_2).excluded = .no ∧
      ((e check_348b32b5451e_2).primary "违反城乡规划管理法律、法规规定的违法建设的防控和查处" = .yes ∨ extensionFact check_348b32b5451e_2 (e check_348b32b5451e_2) = .yes) :=
  review_iff check_348b32b5451e_2 e
example : tests check_348b32b5451e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
