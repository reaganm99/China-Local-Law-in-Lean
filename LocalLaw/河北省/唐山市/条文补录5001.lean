import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第三条（节选）　本市行政区域内的企业科技进步活动适用本条例。
地域与主事项核对
-/
def check_e5b6c16f48c5_3 : Rule := ⟨"本市行政区域内", "的企业科技进步活动", none⟩
theorem rule_e5b6c16f48c5_3 (e : Evidence) :
    matched (review check_e5b6c16f48c5_3 e) ↔ (e check_e5b6c16f48c5_3).withinArea "本市行政区域内" = .yes ∧
      (e check_e5b6c16f48c5_3).excluded = .no ∧
      ((e check_e5b6c16f48c5_3).primary "的企业科技进步活动" = .yes ∨ extensionFact check_e5b6c16f48c5_3 (e check_e5b6c16f48c5_3) = .yes) :=
  review_iff check_e5b6c16f48c5_3 e
example : tests check_e5b6c16f48c5_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文节选
第二条（节选）　本市行政区域内大气污染防治适用本规定。
地域与主事项核对
-/
def check_30e7bc99428b_2 : Rule := ⟨"本市行政区域内", "大气污染防治", none⟩
theorem rule_30e7bc99428b_2 (e : Evidence) :
    matched (review check_30e7bc99428b_2 e) ↔ (e check_30e7bc99428b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_30e7bc99428b_2).excluded = .no ∧
      ((e check_30e7bc99428b_2).primary "大气污染防治" = .yes ∨ extensionFact check_30e7bc99428b_2 (e check_30e7bc99428b_2) = .yes) :=
  review_iff check_30e7bc99428b_2 e
example : tests check_30e7bc99428b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第二条（节选）　本市行政区域内工业遗产的调查、认定、保护、利用及其监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_ea45c1d5c9d0_2 : Rule := ⟨"本市行政区域内", "工业遗产的调查、认定、保护、利用", (some "及其监督管理活动")⟩
theorem rule_ea45c1d5c9d0_2 (e : Evidence) :
    matched (review check_ea45c1d5c9d0_2 e) ↔ (e check_ea45c1d5c9d0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ea45c1d5c9d0_2).excluded = .no ∧
      ((e check_ea45c1d5c9d0_2).primary "工业遗产的调查、认定、保护、利用" = .yes ∨ extensionFact check_ea45c1d5c9d0_2 (e check_ea45c1d5c9d0_2) = .yes) :=
  review_iff check_ea45c1d5c9d0_2 e
example : tests check_ea45c1d5c9d0_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第二条（节选）　本市行政区域内的志愿者、志愿服务组织及其活动以及对志愿服务活动的保障、激励与管理适用本条例。
地域与主事项核对
-/
def check_871dc37d252a_2 : Rule := ⟨"本市行政区域内", "的志愿者、志愿服务组织及其活动以及对志愿服务活动的保障、激励与管理", none⟩
theorem rule_871dc37d252a_2 (e : Evidence) :
    matched (review check_871dc37d252a_2 e) ↔ (e check_871dc37d252a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_871dc37d252a_2).excluded = .no ∧
      ((e check_871dc37d252a_2).primary "的志愿者、志愿服务组织及其活动以及对志愿服务活动的保障、激励与管理" = .yes ∨ extensionFact check_871dc37d252a_2 (e check_871dc37d252a_2) = .yes) :=
  review_iff check_871dc37d252a_2 e
example : tests check_871dc37d252a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第二条（节选）　本市行政区域内文明行为促进及其相关工作适用本条例。
地域与主事项核对
-/
def check_0630051f09c8_2 : Rule := ⟨"本市行政区域内", "文明行为促进及其相关工作", none⟩
theorem rule_0630051f09c8_2 (e : Evidence) :
    matched (review check_0630051f09c8_2 e) ↔ (e check_0630051f09c8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0630051f09c8_2).excluded = .no ∧
      ((e check_0630051f09c8_2).primary "文明行为促进及其相关工作" = .yes ∨ extensionFact check_0630051f09c8_2 (e check_0630051f09c8_2) = .yes) :=
  review_iff check_0630051f09c8_2 e
example : tests check_0630051f09c8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第二条（节选）　本市行政区域内集中式饮用水水源地的保护以及有关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_481b91635ff2_2 : Rule := ⟨"本市行政区域内", "集中式饮用水水源地的保护", (some "以及有关管理活动")⟩
theorem rule_481b91635ff2_2 (e : Evidence) :
    matched (review check_481b91635ff2_2 e) ↔ (e check_481b91635ff2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_481b91635ff2_2).excluded = .no ∧
      ((e check_481b91635ff2_2).primary "集中式饮用水水源地的保护" = .yes ∨ extensionFact check_481b91635ff2_2 (e check_481b91635ff2_2) = .yes) :=
  review_iff check_481b91635ff2_2 e
example : tests check_481b91635ff2_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
