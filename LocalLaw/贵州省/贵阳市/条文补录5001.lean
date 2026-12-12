import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第二条（节选）　本市行政区域内的人民调解工作适用本条例。
地域与主事项核对
-/
def check_619a5241e8c3_2 : Rule := ⟨"本市行政区域内", "的人民调解工作", none⟩
theorem rule_619a5241e8c3_2 (e : Evidence) :
    matched (review check_619a5241e8c3_2 e) ↔ (e check_619a5241e8c3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_619a5241e8c3_2).excluded = .no ∧
      ((e check_619a5241e8c3_2).primary "的人民调解工作" = .yes ∨ extensionFact check_619a5241e8c3_2 (e check_619a5241e8c3_2) = .yes) :=
  review_iff check_619a5241e8c3_2 e
example : tests check_619a5241e8c3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第二条（节选）　本条例适用于本市行政区域内国有土地上住房的租赁活动及其监督管理。
地域和管理活动扩展核对
-/
def check_ced654bb83db_2 : Rule := ⟨"本市行政区域内", "国有土地上住房的租赁活动", (some "及其监督管理")⟩
theorem rule_ced654bb83db_2 (e : Evidence) :
    matched (review check_ced654bb83db_2 e) ↔ (e check_ced654bb83db_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ced654bb83db_2).excluded = .no ∧
      ((e check_ced654bb83db_2).primary "国有土地上住房的租赁活动" = .yes ∨ extensionFact check_ced654bb83db_2 (e check_ced654bb83db_2) = .yes) :=
  review_iff check_ced654bb83db_2 e
example : tests check_ced654bb83db_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第二条（节选）　本市行政区域内农村公路的养护管理适用本条例。
地域与主事项核对
-/
def check_a64842f22181_2 : Rule := ⟨"本市行政区域内", "农村公路的养护管理", none⟩
theorem rule_a64842f22181_2 (e : Evidence) :
    matched (review check_a64842f22181_2 e) ↔ (e check_a64842f22181_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a64842f22181_2).excluded = .no ∧
      ((e check_a64842f22181_2).primary "农村公路的养护管理" = .yes ∨ extensionFact check_a64842f22181_2 (e check_a64842f22181_2) = .yes) :=
  review_iff check_a64842f22181_2 e
example : tests check_a64842f22181_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第二条（节选）　本市行政区域内对企业、个体经济组织、民办非企业单位（以下称用人单位），以及职业中介、职业技能培训和职业技能考核鉴定机构的劳动保障监察，适用本条例。
地域与主事项核对
-/
def check_5978dd261ea6_2 : Rule := ⟨"本市行政区域内", "对企业、个体经济组织、民办非企业单位（以下称用人单位），以及职业中介、职业技能培训和职业技能考核鉴定机构的劳动保障监察", none⟩
theorem rule_5978dd261ea6_2 (e : Evidence) :
    matched (review check_5978dd261ea6_2 e) ↔ (e check_5978dd261ea6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5978dd261ea6_2).excluded = .no ∧
      ((e check_5978dd261ea6_2).primary "对企业、个体经济组织、民办非企业单位（以下称用人单位），以及职业中介、职业技能培训和职业技能考核鉴定机构的劳动保障监察" = .yes ∨ extensionFact check_5978dd261ea6_2 (e check_5978dd261ea6_2) = .yes) :=
  review_iff check_5978dd261ea6_2 e
example : tests check_5978dd261ea6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第二条（节选）　本规定适用于本市行政区域内南明河流域保护管理的相关工作。
地域与主事项核对
-/
def check_2ff558437581_2 : Rule := ⟨"本市行政区域内", "南明河流域保护管理的相关工作", none⟩
theorem rule_2ff558437581_2 (e : Evidence) :
    matched (review check_2ff558437581_2 e) ↔ (e check_2ff558437581_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2ff558437581_2).excluded = .no ∧
      ((e check_2ff558437581_2).primary "南明河流域保护管理的相关工作" = .yes ∨ extensionFact check_2ff558437581_2 (e check_2ff558437581_2) = .yes) :=
  review_iff check_2ff558437581_2 e
example : tests check_2ff558437581_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文节选
第三条（节选）　本市行政区域内捐献遗体和角膜及其管理活动适用本办法。
地域和管理活动扩展核对
-/
def check_9ac3a00d9317_3 : Rule := ⟨"本市行政区域内", "捐献遗体和角膜", (some "及其管理活动")⟩
theorem rule_9ac3a00d9317_3 (e : Evidence) :
    matched (review check_9ac3a00d9317_3 e) ↔ (e check_9ac3a00d9317_3).withinArea "本市行政区域内" = .yes ∧
      (e check_9ac3a00d9317_3).excluded = .no ∧
      ((e check_9ac3a00d9317_3).primary "捐献遗体和角膜" = .yes ∨ extensionFact check_9ac3a00d9317_3 (e check_9ac3a00d9317_3) = .yes) :=
  review_iff check_9ac3a00d9317_3 e
example : tests check_9ac3a00d9317_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第二条（节选）　本市行政区域内的生态公益林补偿适用本办法。
地域与主事项核对
-/
def check_171765caf3f5_2 : Rule := ⟨"本市行政区域内", "的生态公益林补偿", none⟩
theorem rule_171765caf3f5_2 (e : Evidence) :
    matched (review check_171765caf3f5_2 e) ↔ (e check_171765caf3f5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_171765caf3f5_2).excluded = .no ∧
      ((e check_171765caf3f5_2).primary "的生态公益林补偿" = .yes ∨ extensionFact check_171765caf3f5_2 (e check_171765caf3f5_2) = .yes) :=
  review_iff check_171765caf3f5_2 e
example : tests check_171765caf3f5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
