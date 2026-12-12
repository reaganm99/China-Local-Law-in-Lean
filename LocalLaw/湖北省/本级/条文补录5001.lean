import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第二条（节选）　本省行政区域内的农村扶贫活动适用本条例。
地域与主事项核对
-/
def check_26c40f5c1c83_2 : Rule := ⟨"本省行政区域内", "的农村扶贫活动", none⟩
theorem rule_26c40f5c1c83_2 (e : Evidence) :
    matched (review check_26c40f5c1c83_2 e) ↔ (e check_26c40f5c1c83_2).withinArea "本省行政区域内" = .yes ∧
      (e check_26c40f5c1c83_2).excluded = .no ∧
      ((e check_26c40f5c1c83_2).primary "的农村扶贫活动" = .yes ∨ extensionFact check_26c40f5c1c83_2 (e check_26c40f5c1c83_2) = .yes) :=
  review_iff check_26c40f5c1c83_2 e
example : tests check_26c40f5c1c83_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第二条（节选）　本省行政区域内从事地质环境、地质遗迹的保护和利用，以及地质灾害的防治等活动，适用本条例。
地域与主事项核对
-/
def check_0c3a3bae48f9_2 : Rule := ⟨"本省行政区域内", "从事地质环境、地质遗迹的保护和利用，以及地质灾害的防治等活动", none⟩
theorem rule_0c3a3bae48f9_2 (e : Evidence) :
    matched (review check_0c3a3bae48f9_2 e) ↔ (e check_0c3a3bae48f9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0c3a3bae48f9_2).excluded = .no ∧
      ((e check_0c3a3bae48f9_2).primary "从事地质环境、地质遗迹的保护和利用，以及地质灾害的防治等活动" = .yes ∨ extensionFact check_0c3a3bae48f9_2 (e check_0c3a3bae48f9_2) = .yes) :=
  review_iff check_0c3a3bae48f9_2 e
example : tests check_0c3a3bae48f9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第二条（节选）　本办法适用于本省行政区域内促进中小企业发展的活动。
地域与主事项核对
-/
def check_d76a19df33c5_2 : Rule := ⟨"本省行政区域内", "促进中小企业发展的活动", none⟩
theorem rule_d76a19df33c5_2 (e : Evidence) :
    matched (review check_d76a19df33c5_2 e) ↔ (e check_d76a19df33c5_2).withinArea "本省行政区域内" = .yes ∧
      (e check_d76a19df33c5_2).excluded = .no ∧
      ((e check_d76a19df33c5_2).primary "促进中小企业发展的活动" = .yes ∨ extensionFact check_d76a19df33c5_2 (e check_d76a19df33c5_2) = .yes) :=
  review_iff check_d76a19df33c5_2 e
example : tests check_d76a19df33c5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第二条（节选）　本省行政区域内属于《中华人民共和国文物保护法》第二条规定的文物和具有科学价值的古脊椎动物化石和古人类化石的保护、利用和管理适用本办法。
地域和管理活动扩展核对
-/
def check_803b2cd5f430_2 : Rule := ⟨"本省行政区域内", "属于《中华人民共和国文物保护法》第二条规定的文物和具有科学价值的古脊椎动物化石和古人类化石的保护、利用", (some "和管理")⟩
theorem rule_803b2cd5f430_2 (e : Evidence) :
    matched (review check_803b2cd5f430_2 e) ↔ (e check_803b2cd5f430_2).withinArea "本省行政区域内" = .yes ∧
      (e check_803b2cd5f430_2).excluded = .no ∧
      ((e check_803b2cd5f430_2).primary "属于《中华人民共和国文物保护法》第二条规定的文物和具有科学价值的古脊椎动物化石和古人类化石的保护、利用" = .yes ∨ extensionFact check_803b2cd5f430_2 (e check_803b2cd5f430_2) = .yes) :=
  review_iff check_803b2cd5f430_2 e
example : tests check_803b2cd5f430_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第二条（节选）　本办法适用于本省行政区域内各类职业学校教育和职业培训。
地域与主事项核对
-/
def check_f1126cabf11c_2 : Rule := ⟨"本省行政区域内", "各类职业学校教育和职业培训", none⟩
theorem rule_f1126cabf11c_2 (e : Evidence) :
    matched (review check_f1126cabf11c_2 e) ↔ (e check_f1126cabf11c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f1126cabf11c_2).excluded = .no ∧
      ((e check_f1126cabf11c_2).primary "各类职业学校教育和职业培训" = .yes ∨ extensionFact check_f1126cabf11c_2 (e check_f1126cabf11c_2) = .yes) :=
  review_iff check_f1126cabf11c_2 e
example : tests check_f1126cabf11c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第二条（节选）　本条例适用于本省行政区域内汉江流域水污染防治、水生态修复和水资源保护等活动。
地域与主事项核对
-/
def check_c678db679fa1_2 : Rule := ⟨"本省行政区域内", "汉江流域水污染防治、水生态修复和水资源保护等活动", none⟩
theorem rule_c678db679fa1_2 (e : Evidence) :
    matched (review check_c678db679fa1_2 e) ↔ (e check_c678db679fa1_2).withinArea "本省行政区域内" = .yes ∧
      (e check_c678db679fa1_2).excluded = .no ∧
      ((e check_c678db679fa1_2).primary "汉江流域水污染防治、水生态修复和水资源保护等活动" = .yes ∨ extensionFact check_c678db679fa1_2 (e check_c678db679fa1_2) = .yes) :=
  review_iff check_c678db679fa1_2 e
example : tests check_c678db679fa1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第三条（节选）　本省行政区域内的行政执法机关及其行政执法人员从事行政执法活动，适用本条例。
地域与主事项核对
-/
def check_5c25e84629db_3 : Rule := ⟨"本省行政区域内", "的行政执法机关及其行政执法人员从事行政执法活动", none⟩
theorem rule_5c25e84629db_3 (e : Evidence) :
    matched (review check_5c25e84629db_3 e) ↔ (e check_5c25e84629db_3).withinArea "本省行政区域内" = .yes ∧
      (e check_5c25e84629db_3).excluded = .no ∧
      ((e check_5c25e84629db_3).primary "的行政执法机关及其行政执法人员从事行政执法活动" = .yes ∨ extensionFact check_5c25e84629db_3 (e check_5c25e84629db_3) = .yes) :=
  review_iff check_5c25e84629db_3 e
example : tests check_5c25e84629db_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
