import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第二条（节选）　本省行政区域内企业工资集体协商的开展及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_fa111cf5f5b2_2 : Rule := ⟨"本省行政区域内", "企业工资集体协商的开展", (some "及其监督管理")⟩
theorem rule_fa111cf5f5b2_2 (e : Evidence) :
    matched (review check_fa111cf5f5b2_2 e) ↔ (e check_fa111cf5f5b2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_fa111cf5f5b2_2).excluded = .no ∧
      ((e check_fa111cf5f5b2_2).primary "企业工资集体协商的开展" = .yes ∨ extensionFact check_fa111cf5f5b2_2 (e check_fa111cf5f5b2_2) = .yes) :=
  review_iff check_fa111cf5f5b2_2 e
example : tests check_fa111cf5f5b2_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第三条（节选）　本省行政区域内体育设施的规划、建设、服务、运营、管理和监督适用本条例。
地域与主事项核对
-/
def check_abbdf6758f1d_3 : Rule := ⟨"本省行政区域内", "体育设施的规划、建设、服务、运营、管理和监督", none⟩
theorem rule_abbdf6758f1d_3 (e : Evidence) :
    matched (review check_abbdf6758f1d_3 e) ↔ (e check_abbdf6758f1d_3).withinArea "本省行政区域内" = .yes ∧
      (e check_abbdf6758f1d_3).excluded = .no ∧
      ((e check_abbdf6758f1d_3).primary "体育设施的规划、建设、服务、运营、管理和监督" = .yes ∨ extensionFact check_abbdf6758f1d_3 (e check_abbdf6758f1d_3) = .yes) :=
  review_iff check_abbdf6758f1d_3 e
example : tests check_abbdf6758f1d_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2
原文节选
第二条（节选）　本省行政区域内促进中小企业发展的活动适用本条例。
地域与主事项核对
-/
def check_a42e4ce8b814_2 : Rule := ⟨"本省行政区域内", "促进中小企业发展的活动", none⟩
theorem rule_a42e4ce8b814_2 (e : Evidence) :
    matched (review check_a42e4ce8b814_2 e) ↔ (e check_a42e4ce8b814_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a42e4ce8b814_2).excluded = .no ∧
      ((e check_a42e4ce8b814_2).primary "促进中小企业发展的活动" = .yes ∨ extensionFact check_a42e4ce8b814_2 (e check_a42e4ce8b814_2) = .yes) :=
  review_iff check_a42e4ce8b814_2 e
example : tests check_a42e4ce8b814_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第二条（节选）　本省行政区域内的科技成果转化及其相关活动适用本条例。
地域与主事项核对
-/
def check_fdba6997c789_2 : Rule := ⟨"本省行政区域内", "的科技成果转化及其相关活动", none⟩
theorem rule_fdba6997c789_2 (e : Evidence) :
    matched (review check_fdba6997c789_2 e) ↔ (e check_fdba6997c789_2).withinArea "本省行政区域内" = .yes ∧
      (e check_fdba6997c789_2).excluded = .no ∧
      ((e check_fdba6997c789_2).primary "的科技成果转化及其相关活动" = .yes ∨ extensionFact check_fdba6997c789_2 (e check_fdba6997c789_2) = .yes) :=
  review_iff check_fdba6997c789_2 e
example : tests check_fdba6997c789_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第二条（节选）　本条例适用于本省行政区域内公路的规划、建设、养护、管理、经营和使用。
地域与主事项核对
-/
def check_42190a381f1e_2 : Rule := ⟨"本省行政区域内", "公路的规划、建设、养护、管理、经营和使用", none⟩
theorem rule_42190a381f1e_2 (e : Evidence) :
    matched (review check_42190a381f1e_2 e) ↔ (e check_42190a381f1e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_42190a381f1e_2).excluded = .no ∧
      ((e check_42190a381f1e_2).primary "公路的规划、建设、养护、管理、经营和使用" = .yes ∨ extensionFact check_42190a381f1e_2 (e check_42190a381f1e_2) = .yes) :=
  review_iff check_42190a381f1e_2 e
example : tests check_42190a381f1e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第二条（节选）　本省行政区域内制造业高质量发展促进相关活动适用本条例。
地域与主事项核对
-/
def check_f217ee8a4972_2 : Rule := ⟨"本省行政区域内", "制造业高质量发展促进相关活动", none⟩
theorem rule_f217ee8a4972_2 (e : Evidence) :
    matched (review check_f217ee8a4972_2 e) ↔ (e check_f217ee8a4972_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f217ee8a4972_2).excluded = .no ∧
      ((e check_f217ee8a4972_2).primary "制造业高质量发展促进相关活动" = .yes ∨ extensionFact check_f217ee8a4972_2 (e check_f217ee8a4972_2) = .yes) :=
  review_iff check_f217ee8a4972_2 e
example : tests check_f217ee8a4972_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第二条（节选）　本省行政区域内地质灾害的防治规划、预防、应急、治理和避让搬迁等活动适用本条例。
地域与主事项核对
-/
def check_97375abc40cf_2 : Rule := ⟨"本省行政区域内", "地质灾害的防治规划、预防、应急、治理和避让搬迁等活动", none⟩
theorem rule_97375abc40cf_2 (e : Evidence) :
    matched (review check_97375abc40cf_2 e) ↔ (e check_97375abc40cf_2).withinArea "本省行政区域内" = .yes ∧
      (e check_97375abc40cf_2).excluded = .no ∧
      ((e check_97375abc40cf_2).primary "地质灾害的防治规划、预防、应急、治理和避让搬迁等活动" = .yes ∨ extensionFact check_97375abc40cf_2 (e check_97375abc40cf_2) = .yes) :=
  review_iff check_97375abc40cf_2 e
example : tests check_97375abc40cf_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第二条（节选）　本省行政区域内的外来投资促进活动，适用本条例。
地域与主事项核对
-/
def check_830139da6ce9_2 : Rule := ⟨"本省行政区域内", "的外来投资促进活动", none⟩
theorem rule_830139da6ce9_2 (e : Evidence) :
    matched (review check_830139da6ce9_2 e) ↔ (e check_830139da6ce9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_830139da6ce9_2).excluded = .no ∧
      ((e check_830139da6ce9_2).primary "的外来投资促进活动" = .yes ∨ extensionFact check_830139da6ce9_2 (e check_830139da6ce9_2) = .yes) :=
  review_iff check_830139da6ce9_2 e
example : tests check_830139da6ce9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第二条（节选）　本省行政区域内土地的保护、开发、利用及其相关监督管理活动，适用本办法。
地域和管理活动扩展核对
-/
def check_d2a70db78af1_2 : Rule := ⟨"本省行政区域内", "土地的保护、开发、利用", (some "及其相关监督管理活动")⟩
theorem rule_d2a70db78af1_2 (e : Evidence) :
    matched (review check_d2a70db78af1_2 e) ↔ (e check_d2a70db78af1_2).withinArea "本省行政区域内" = .yes ∧
      (e check_d2a70db78af1_2).excluded = .no ∧
      ((e check_d2a70db78af1_2).primary "土地的保护、开发、利用" = .yes ∨ extensionFact check_d2a70db78af1_2 (e check_d2a70db78af1_2) = .yes) :=
  review_iff check_d2a70db78af1_2 e
example : tests check_d2a70db78af1_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第二条（节选）　本省行政区域内家庭教育活动适用本条例。
地域与主事项核对
-/
def check_0ca0daf1bf8e_2 : Rule := ⟨"本省行政区域内", "家庭教育活动", none⟩
theorem rule_0ca0daf1bf8e_2 (e : Evidence) :
    matched (review check_0ca0daf1bf8e_2 e) ↔ (e check_0ca0daf1bf8e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0ca0daf1bf8e_2).excluded = .no ∧
      ((e check_0ca0daf1bf8e_2).primary "家庭教育活动" = .yes ∨ extensionFact check_0ca0daf1bf8e_2 (e check_0ca0daf1bf8e_2) = .yes) :=
  review_iff check_0ca0daf1bf8e_2 e
example : tests check_0ca0daf1bf8e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第二条（节选）　本省行政区域内家庭暴力的预防和处置适用本办法。
地域与主事项核对
-/
def check_81c2dab4fc19_2 : Rule := ⟨"本省行政区域内", "家庭暴力的预防和处置", none⟩
theorem rule_81c2dab4fc19_2 (e : Evidence) :
    matched (review check_81c2dab4fc19_2 e) ↔ (e check_81c2dab4fc19_2).withinArea "本省行政区域内" = .yes ∧
      (e check_81c2dab4fc19_2).excluded = .no ∧
      ((e check_81c2dab4fc19_2).primary "家庭暴力的预防和处置" = .yes ∨ extensionFact check_81c2dab4fc19_2 (e check_81c2dab4fc19_2) = .yes) :=
  review_iff check_81c2dab4fc19_2 e
example : tests check_81c2dab4fc19_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第二条（节选）　本省行政区域内从事政务数据的目录编制、采集汇聚、共享开放、开发应用、安全保障等活动，适用本办法。
地域与主事项核对
-/
def check_85f02f3fc469_2 : Rule := ⟨"本省行政区域内", "从事政务数据的目录编制、采集汇聚、共享开放、开发应用、安全保障等活动", none⟩
theorem rule_85f02f3fc469_2 (e : Evidence) :
    matched (review check_85f02f3fc469_2 e) ↔ (e check_85f02f3fc469_2).withinArea "本省行政区域内" = .yes ∧
      (e check_85f02f3fc469_2).excluded = .no ∧
      ((e check_85f02f3fc469_2).primary "从事政务数据的目录编制、采集汇聚、共享开放、开发应用、安全保障等活动" = .yes ∨ extensionFact check_85f02f3fc469_2 (e check_85f02f3fc469_2) = .yes) :=
  review_iff check_85f02f3fc469_2 e
example : tests check_85f02f3fc469_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第二条（节选）　本省行政区域内的教育督导工作及其相关活动，适用本条例。
地域与主事项核对
-/
def check_27bb3d4d71c2_2 : Rule := ⟨"本省行政区域内", "的教育督导工作及其相关活动", none⟩
theorem rule_27bb3d4d71c2_2 (e : Evidence) :
    matched (review check_27bb3d4d71c2_2 e) ↔ (e check_27bb3d4d71c2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_27bb3d4d71c2_2).excluded = .no ∧
      ((e check_27bb3d4d71c2_2).primary "的教育督导工作及其相关活动" = .yes ∨ extensionFact check_27bb3d4d71c2_2 (e check_27bb3d4d71c2_2) = .yes) :=
  review_iff check_27bb3d4d71c2_2 e
example : tests check_27bb3d4d71c2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第二条（节选）　本省行政区域内的整沟治理活动适用本条例。
地域与主事项核对
-/
def check_7fc4d16f0a1f_2 : Rule := ⟨"本省行政区域内", "的整沟治理活动", none⟩
theorem rule_7fc4d16f0a1f_2 (e : Evidence) :
    matched (review check_7fc4d16f0a1f_2 e) ↔ (e check_7fc4d16f0a1f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7fc4d16f0a1f_2).excluded = .no ∧
      ((e check_7fc4d16f0a1f_2).primary "的整沟治理活动" = .yes ∨ extensionFact check_7fc4d16f0a1f_2 (e check_7fc4d16f0a1f_2) = .yes) :=
  review_iff check_7fc4d16f0a1f_2 e
example : tests check_7fc4d16f0a1f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第二条（节选）　本省行政区域内未成年人的保护适用本条例。
地域与主事项核对
-/
def check_cb49d8ffcad8_2 : Rule := ⟨"本省行政区域内", "未成年人的保护", none⟩
theorem rule_cb49d8ffcad8_2 (e : Evidence) :
    matched (review check_cb49d8ffcad8_2 e) ↔ (e check_cb49d8ffcad8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_cb49d8ffcad8_2).excluded = .no ∧
      ((e check_cb49d8ffcad8_2).primary "未成年人的保护" = .yes ∨ extensionFact check_cb49d8ffcad8_2 (e check_cb49d8ffcad8_2) = .yes) :=
  review_iff check_cb49d8ffcad8_2 e
example : tests check_cb49d8ffcad8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第二条（节选）　本省行政区域内森林公园的规划、设立、建设、保护、利用和管理适用本条例。
地域和管理活动扩展核对
-/
def check_11f5a6be7026_2 : Rule := ⟨"本省行政区域内", "森林公园的规划、设立、建设、保护、利用", (some "和管理")⟩
theorem rule_11f5a6be7026_2 (e : Evidence) :
    matched (review check_11f5a6be7026_2 e) ↔ (e check_11f5a6be7026_2).withinArea "本省行政区域内" = .yes ∧
      (e check_11f5a6be7026_2).excluded = .no ∧
      ((e check_11f5a6be7026_2).primary "森林公园的规划、设立、建设、保护、利用" = .yes ∨ extensionFact check_11f5a6be7026_2 (e check_11f5a6be7026_2) = .yes) :=
  review_iff check_11f5a6be7026_2 e
example : tests check_11f5a6be7026_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第二条（节选）　本省行政区域内民营经济发展促进工作适用本条例。
地域与主事项核对
-/
def check_f5bc3fadea96_2 : Rule := ⟨"本省行政区域内", "民营经济发展促进工作", none⟩
theorem rule_f5bc3fadea96_2 (e : Evidence) :
    matched (review check_f5bc3fadea96_2 e) ↔ (e check_f5bc3fadea96_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f5bc3fadea96_2).excluded = .no ∧
      ((e check_f5bc3fadea96_2).primary "民营经济发展促进工作" = .yes ∨ extensionFact check_f5bc3fadea96_2 (e check_f5bc3fadea96_2) = .yes) :=
  review_iff check_f5bc3fadea96_2 e
example : tests check_f5bc3fadea96_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第二条（节选）　在本省行政区域内从事湿地保护、修复、利用以及相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_fc7b5e9e58a3_2 : Rule := ⟨"本省行政区域内", "从事湿地保护、修复、利用", (some "以及相关管理活动")⟩
theorem rule_fc7b5e9e58a3_2 (e : Evidence) :
    matched (review check_fc7b5e9e58a3_2 e) ↔ (e check_fc7b5e9e58a3_2).withinArea "本省行政区域内" = .yes ∧
      (e check_fc7b5e9e58a3_2).excluded = .no ∧
      ((e check_fc7b5e9e58a3_2).primary "从事湿地保护、修复、利用" = .yes ∨ extensionFact check_fc7b5e9e58a3_2 (e check_fc7b5e9e58a3_2) = .yes) :=
  review_iff check_fc7b5e9e58a3_2 e
example : tests check_fc7b5e9e58a3_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第二条（节选）　本省行政区域内促进煤炭清洁高效利用及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_0606e41092f9_2 : Rule := ⟨"本省行政区域内", "促进煤炭清洁高效利用", (some "及其监督管理活动")⟩
theorem rule_0606e41092f9_2 (e : Evidence) :
    matched (review check_0606e41092f9_2 e) ↔ (e check_0606e41092f9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0606e41092f9_2).excluded = .no ∧
      ((e check_0606e41092f9_2).primary "促进煤炭清洁高效利用" = .yes ∨ extensionFact check_0606e41092f9_2 (e check_0606e41092f9_2) = .yes) :=
  review_iff check_0606e41092f9_2 e
example : tests check_0606e41092f9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第二条（节选）　本省行政区域内住宅物业的管理、服务及其监督管理等活动适用本条例。
地域与主事项核对
-/
def check_17b1f4937134_2 : Rule := ⟨"本省行政区域内", "住宅物业的管理、服务及其监督管理等活动", none⟩
theorem rule_17b1f4937134_2 (e : Evidence) :
    matched (review check_17b1f4937134_2 e) ↔ (e check_17b1f4937134_2).withinArea "本省行政区域内" = .yes ∧
      (e check_17b1f4937134_2).excluded = .no ∧
      ((e check_17b1f4937134_2).primary "住宅物业的管理、服务及其监督管理等活动" = .yes ∨ extensionFact check_17b1f4937134_2 (e check_17b1f4937134_2) = .yes) :=
  review_iff check_17b1f4937134_2 e
example : tests check_17b1f4937134_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第二条（节选）　本省行政区域内社区居家养老服务及其相关活动适用本条例。
地域与主事项核对
-/
def check_c63211af4537_2 : Rule := ⟨"本省行政区域内", "社区居家养老服务及其相关活动", none⟩
theorem rule_c63211af4537_2 (e : Evidence) :
    matched (review check_c63211af4537_2 e) ↔ (e check_c63211af4537_2).withinArea "本省行政区域内" = .yes ∧
      (e check_c63211af4537_2).excluded = .no ∧
      ((e check_c63211af4537_2).primary "社区居家养老服务及其相关活动" = .yes ∨ extensionFact check_c63211af4537_2 (e check_c63211af4537_2) = .yes) :=
  review_iff check_c63211af4537_2 e
example : tests check_c63211af4537_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第二条（节选）　本省行政区域内的禁牧、轮牧、休牧及其管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_7b8bf3112d48_2 : Rule := ⟨"本省行政区域内", "的禁牧、轮牧、休牧", (some "及其管理活动")⟩
theorem rule_7b8bf3112d48_2 (e : Evidence) :
    matched (review check_7b8bf3112d48_2 e) ↔ (e check_7b8bf3112d48_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7b8bf3112d48_2).excluded = .no ∧
      ((e check_7b8bf3112d48_2).primary "的禁牧、轮牧、休牧" = .yes ∨ extensionFact check_7b8bf3112d48_2 (e check_7b8bf3112d48_2) = .yes) :=
  review_iff check_7b8bf3112d48_2 e
example : tests check_7b8bf3112d48_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第二条（节选）　本省行政区域内科技创新促进活动适用本条例。
地域与主事项核对
-/
def check_e0be0ffad8fe_2 : Rule := ⟨"本省行政区域内", "科技创新促进活动", none⟩
theorem rule_e0be0ffad8fe_2 (e : Evidence) :
    matched (review check_e0be0ffad8fe_2 e) ↔ (e check_e0be0ffad8fe_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e0be0ffad8fe_2).excluded = .no ∧
      ((e check_e0be0ffad8fe_2).primary "科技创新促进活动" = .yes ∨ extensionFact check_e0be0ffad8fe_2 (e check_e0be0ffad8fe_2) = .yes) :=
  review_iff check_e0be0ffad8fe_2 e
example : tests check_e0be0ffad8fe_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第二条（节选）　本省行政区域内的预防职务犯罪工作适用本条例。
地域与主事项核对
-/
def check_cbf45a24c78a_2 : Rule := ⟨"本省行政区域内", "的预防职务犯罪工作", none⟩
theorem rule_cbf45a24c78a_2 (e : Evidence) :
    matched (review check_cbf45a24c78a_2 e) ↔ (e check_cbf45a24c78a_2).withinArea "本省行政区域内" = .yes ∧
      (e check_cbf45a24c78a_2).excluded = .no ∧
      ((e check_cbf45a24c78a_2).primary "的预防职务犯罪工作" = .yes ∨ extensionFact check_cbf45a24c78a_2 (e check_cbf45a24c78a_2) = .yes) :=
  review_iff check_cbf45a24c78a_2 e
example : tests check_cbf45a24c78a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第二条（节选）　本省行政区域内黄河流域生态保护和高质量发展活动，适用本条例。
地域与主事项核对
-/
def check_e0ce3311300c_2 : Rule := ⟨"本省行政区域内", "黄河流域生态保护和高质量发展活动", none⟩
theorem rule_e0ce3311300c_2 (e : Evidence) :
    matched (review check_e0ce3311300c_2 e) ↔ (e check_e0ce3311300c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e0ce3311300c_2).excluded = .no ∧
      ((e check_e0ce3311300c_2).primary "黄河流域生态保护和高质量发展活动" = .yes ∨ extensionFact check_e0ce3311300c_2 (e check_e0ce3311300c_2) = .yes) :=
  review_iff check_e0ce3311300c_2 e
example : tests check_e0ce3311300c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
