import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第二条（节选）　本市行政区域内城市公共交通的规划、建设、运营及监督管理等活动适用本条例。
地域与主事项核对
-/
def check_9eb9a0c108b6_2 : Rule := ⟨"本市行政区域内", "城市公共交通的规划、建设、运营及监督管理等活动", none⟩
theorem rule_9eb9a0c108b6_2 (e : Evidence) :
    matched (review check_9eb9a0c108b6_2 e) ↔ (e check_9eb9a0c108b6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9eb9a0c108b6_2).excluded = .no ∧
      ((e check_9eb9a0c108b6_2).primary "城市公共交通的规划、建设、运营及监督管理等活动" = .yes ∨ extensionFact check_9eb9a0c108b6_2 (e check_9eb9a0c108b6_2) = .yes) :=
  review_iff check_9eb9a0c108b6_2 e
example : tests check_9eb9a0c108b6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第二条（节选）　本市行政区域内城市市容和环境卫生（以下简称市容环卫）管理及其相关活动，适用本条例。
地域与主事项核对
-/
def check_17caea9dfeb5_2 : Rule := ⟨"本市行政区域内", "城市市容和环境卫生（以下简称市容环卫）管理及其相关活动", none⟩
theorem rule_17caea9dfeb5_2 (e : Evidence) :
    matched (review check_17caea9dfeb5_2 e) ↔ (e check_17caea9dfeb5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_17caea9dfeb5_2).excluded = .no ∧
      ((e check_17caea9dfeb5_2).primary "城市市容和环境卫生（以下简称市容环卫）管理及其相关活动" = .yes ∨ extensionFact check_17caea9dfeb5_2 (e check_17caea9dfeb5_2) = .yes) :=
  review_iff check_17caea9dfeb5_2 e
example : tests check_17caea9dfeb5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第二条（节选）　本市行政区域内非物质文化遗产的保护、传承、利用和管理适用本条例。
地域和管理活动扩展核对
-/
def check_9ccd462ab41d_2 : Rule := ⟨"本市行政区域内", "非物质文化遗产的保护、传承、利用", (some "和管理")⟩
theorem rule_9ccd462ab41d_2 (e : Evidence) :
    matched (review check_9ccd462ab41d_2 e) ↔ (e check_9ccd462ab41d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9ccd462ab41d_2).excluded = .no ∧
      ((e check_9ccd462ab41d_2).primary "非物质文化遗产的保护、传承、利用" = .yes ∨ extensionFact check_9ccd462ab41d_2 (e check_9ccd462ab41d_2) = .yes) :=
  review_iff check_9ccd462ab41d_2 e
example : tests check_9ccd462ab41d_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
