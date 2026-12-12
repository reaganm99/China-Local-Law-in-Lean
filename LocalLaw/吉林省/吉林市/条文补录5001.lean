import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第二条（节选）　本条例适用于本市行政区域内中小学校校园校舍的管理。
地域与主事项核对
-/
def check_ee55bc2ed5d7_2 : Rule := ⟨"本市行政区域内", "中小学校校园校舍的管理", none⟩
theorem rule_ee55bc2ed5d7_2 (e : Evidence) :
    matched (review check_ee55bc2ed5d7_2 e) ↔ (e check_ee55bc2ed5d7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ee55bc2ed5d7_2).excluded = .no ∧
      ((e check_ee55bc2ed5d7_2).primary "中小学校校园校舍的管理" = .yes ∨ extensionFact check_ee55bc2ed5d7_2 (e check_ee55bc2ed5d7_2) = .yes) :=
  review_iff check_ee55bc2ed5d7_2 e
example : tests check_ee55bc2ed5d7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第二条（节选）　本市行政区域内国有土地上房屋征收与补偿活动适用本条例。
地域与主事项核对
-/
def check_8504fb5c92d5_2 : Rule := ⟨"本市行政区域内", "国有土地上房屋征收与补偿活动", none⟩
theorem rule_8504fb5c92d5_2 (e : Evidence) :
    matched (review check_8504fb5c92d5_2 e) ↔ (e check_8504fb5c92d5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8504fb5c92d5_2).excluded = .no ∧
      ((e check_8504fb5c92d5_2).primary "国有土地上房屋征收与补偿活动" = .yes ∨ extensionFact check_8504fb5c92d5_2 (e check_8504fb5c92d5_2) = .yes) :=
  review_iff check_8504fb5c92d5_2 e
example : tests check_8504fb5c92d5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第二条（节选）　本市行政区域内工业遗产的调查、申请、认定、保护、利用和监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_a215fae0fbd1_2 : Rule := ⟨"本市行政区域内", "工业遗产的调查、申请、认定、保护、利用", (some "和监督管理")⟩
theorem rule_a215fae0fbd1_2 (e : Evidence) :
    matched (review check_a215fae0fbd1_2 e) ↔ (e check_a215fae0fbd1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a215fae0fbd1_2).excluded = .no ∧
      ((e check_a215fae0fbd1_2).primary "工业遗产的调查、申请、认定、保护、利用" = .yes ∨ extensionFact check_a215fae0fbd1_2 (e check_a215fae0fbd1_2) = .yes) :=
  review_iff check_a215fae0fbd1_2 e
example : tests check_a215fae0fbd1_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第二条（节选）　本市行政区域内的文明行为促进工作适用本条例。
地域与主事项核对
-/
def check_043e2d3e4340_2 : Rule := ⟨"本市行政区域内", "的文明行为促进工作", none⟩
theorem rule_043e2d3e4340_2 (e : Evidence) :
    matched (review check_043e2d3e4340_2 e) ↔ (e check_043e2d3e4340_2).withinArea "本市行政区域内" = .yes ∧
      (e check_043e2d3e4340_2).excluded = .no ∧
      ((e check_043e2d3e4340_2).primary "的文明行为促进工作" = .yes ∨ extensionFact check_043e2d3e4340_2 (e check_043e2d3e4340_2) = .yes) :=
  review_iff check_043e2d3e4340_2 e
example : tests check_043e2d3e4340_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf9ba50024d7
原文节选
第二条（节选）　本市行政区域内的无偿献血及相关活动适用本条例。
地域与主事项核对
-/
def check_1a8e3840936e_2 : Rule := ⟨"本市行政区域内", "的无偿献血及相关活动", none⟩
theorem rule_1a8e3840936e_2 (e : Evidence) :
    matched (review check_1a8e3840936e_2 e) ↔ (e check_1a8e3840936e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1a8e3840936e_2).excluded = .no ∧
      ((e check_1a8e3840936e_2).primary "的无偿献血及相关活动" = .yes ∨ extensionFact check_1a8e3840936e_2 (e check_1a8e3840936e_2) = .yes) :=
  review_iff check_1a8e3840936e_2 e
example : tests check_1a8e3840936e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第三条（节选）　本条例适用于本市行政区域内森林资源培育、保护、经营、利用和管理。
地域和管理活动扩展核对
-/
def check_ccb04b3dc651_3 : Rule := ⟨"本市行政区域内", "森林资源培育、保护、经营、利用", (some "和管理")⟩
theorem rule_ccb04b3dc651_3 (e : Evidence) :
    matched (review check_ccb04b3dc651_3 e) ↔ (e check_ccb04b3dc651_3).withinArea "本市行政区域内" = .yes ∧
      (e check_ccb04b3dc651_3).excluded = .no ∧
      ((e check_ccb04b3dc651_3).primary "森林资源培育、保护、经营、利用" = .yes ∨ extensionFact check_ccb04b3dc651_3 (e check_ccb04b3dc651_3) = .yes) :=
  review_iff check_ccb04b3dc651_3 e
example : tests check_ccb04b3dc651_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第二条（节选）　本市行政区域内的爱国卫生工作适用本条例。
地域与主事项核对
-/
def check_331f7a43daa4_2 : Rule := ⟨"本市行政区域内", "的爱国卫生工作", none⟩
theorem rule_331f7a43daa4_2 (e : Evidence) :
    matched (review check_331f7a43daa4_2 e) ↔ (e check_331f7a43daa4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_331f7a43daa4_2).excluded = .no ∧
      ((e check_331f7a43daa4_2).primary "的爱国卫生工作" = .yes ∨ extensionFact check_331f7a43daa4_2 (e check_331f7a43daa4_2) = .yes) :=
  review_iff check_331f7a43daa4_2 e
example : tests check_331f7a43daa4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
