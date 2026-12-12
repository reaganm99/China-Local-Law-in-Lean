import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第二条（节选）　本条例适用于本市行政区域内城市建成区以及其他实行城市化管理区域的市容和环境卫生管理活动。
地域与主事项核对
-/
def check_cb7414ef6d48_2 : Rule := ⟨"本市行政区域内", "城市建成区以及其他实行城市化管理区域的市容和环境卫生管理活动", none⟩
theorem rule_cb7414ef6d48_2 (e : Evidence) :
    matched (review check_cb7414ef6d48_2 e) ↔ (e check_cb7414ef6d48_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cb7414ef6d48_2).excluded = .no ∧
      ((e check_cb7414ef6d48_2).primary "城市建成区以及其他实行城市化管理区域的市容和环境卫生管理活动" = .yes ∨ extensionFact check_cb7414ef6d48_2 (e check_cb7414ef6d48_2) = .yes) :=
  review_iff check_cb7414ef6d48_2 e
example : tests check_cb7414ef6d48_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第二条（节选）　本条例适用于本市行政区域内畜禽养殖专业户、散养户的养殖污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_f912e94e4d4f_2 : Rule := ⟨"本市行政区域内", "畜禽养殖专业户、散养户的养殖污染防治", (some "及其监督管理活动")⟩
theorem rule_f912e94e4d4f_2 (e : Evidence) :
    matched (review check_f912e94e4d4f_2 e) ↔ (e check_f912e94e4d4f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f912e94e4d4f_2).excluded = .no ∧
      ((e check_f912e94e4d4f_2).primary "畜禽养殖专业户、散养户的养殖污染防治" = .yes ∨ extensionFact check_f912e94e4d4f_2 (e check_f912e94e4d4f_2) = .yes) :=
  review_iff check_f912e94e4d4f_2 e
example : tests check_f912e94e4d4f_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
