import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第二条（节选）　本省行政区域内的企业民主管理活动适用本条例。
地域与主事项核对
-/
def check_3d9a3046d31d_2 : Rule := ⟨"本省行政区域内", "的企业民主管理活动", none⟩
theorem rule_3d9a3046d31d_2 (e : Evidence) :
    matched (review check_3d9a3046d31d_2 e) ↔ (e check_3d9a3046d31d_2).withinArea "本省行政区域内" = .yes ∧
      (e check_3d9a3046d31d_2).excluded = .no ∧
      ((e check_3d9a3046d31d_2).primary "的企业民主管理活动" = .yes ∨ extensionFact check_3d9a3046d31d_2 (e check_3d9a3046d31d_2) = .yes) :=
  review_iff check_3d9a3046d31d_2 e
example : tests check_3d9a3046d31d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第二条（节选）　在本省行政区域内对企业、个体经济组织、民办非企业单位等组织（以下称用人单位）实施劳动保障监察，适用本规定。
地域与主事项核对
-/
def check_5222498be841_2 : Rule := ⟨"本省行政区域内", "对企业、个体经济组织、民办非企业单位等组织（以下称用人单位）实施劳动保障监察", none⟩
theorem rule_5222498be841_2 (e : Evidence) :
    matched (review check_5222498be841_2 e) ↔ (e check_5222498be841_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5222498be841_2).excluded = .no ∧
      ((e check_5222498be841_2).primary "对企业、个体经济组织、民办非企业单位等组织（以下称用人单位）实施劳动保障监察" = .yes ∨ extensionFact check_5222498be841_2 (e check_5222498be841_2) = .yes) :=
  review_iff check_5222498be841_2 e
example : tests check_5222498be841_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第二条（节选）　本条例适用于本省行政区域内城市、镇、乡和村庄。
地域与主事项核对
-/
def check_062b51c15ee9_2 : Rule := ⟨"本省行政区域内", "城市、镇、乡和村庄", none⟩
theorem rule_062b51c15ee9_2 (e : Evidence) :
    matched (review check_062b51c15ee9_2 e) ↔ (e check_062b51c15ee9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_062b51c15ee9_2).excluded = .no ∧
      ((e check_062b51c15ee9_2).primary "城市、镇、乡和村庄" = .yes ∨ extensionFact check_062b51c15ee9_2 (e check_062b51c15ee9_2) = .yes) :=
  review_iff check_062b51c15ee9_2 e
example : tests check_062b51c15ee9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第二条（节选）　本省行政区域内大数据开发应用及相关活动适用本条例。
地域与主事项核对
-/
def check_9693e8ff41f2_2 : Rule := ⟨"本省行政区域内", "大数据开发应用及相关活动", none⟩
theorem rule_9693e8ff41f2_2 (e : Evidence) :
    matched (review check_9693e8ff41f2_2 e) ↔ (e check_9693e8ff41f2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_9693e8ff41f2_2).excluded = .no ∧
      ((e check_9693e8ff41f2_2).primary "大数据开发应用及相关活动" = .yes ∨ extensionFact check_9693e8ff41f2_2 (e check_9693e8ff41f2_2) = .yes) :=
  review_iff check_9693e8ff41f2_2 e
example : tests check_9693e8ff41f2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第二条（节选）　本省行政区域内政府非税收入管理适用本条例。
地域与主事项核对
-/
def check_0c926f0b3f59_2 : Rule := ⟨"本省行政区域内", "政府非税收入管理", none⟩
theorem rule_0c926f0b3f59_2 (e : Evidence) :
    matched (review check_0c926f0b3f59_2 e) ↔ (e check_0c926f0b3f59_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0c926f0b3f59_2).excluded = .no ∧
      ((e check_0c926f0b3f59_2).primary "政府非税收入管理" = .yes ∨ extensionFact check_0c926f0b3f59_2 (e check_0c926f0b3f59_2) = .yes) :=
  review_iff check_0c926f0b3f59_2 e
example : tests check_0c926f0b3f59_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第二条（节选）　本省行政区域内查处违法建筑适用本规定。
地域与主事项核对
-/
def check_6d3e15d1f6f2_2 : Rule := ⟨"本省行政区域内", "查处违法建筑", none⟩
theorem rule_6d3e15d1f6f2_2 (e : Evidence) :
    matched (review check_6d3e15d1f6f2_2 e) ↔ (e check_6d3e15d1f6f2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_6d3e15d1f6f2_2).excluded = .no ∧
      ((e check_6d3e15d1f6f2_2).primary "查处违法建筑" = .yes ∨ extensionFact check_6d3e15d1f6f2_2 (e check_6d3e15d1f6f2_2) = .yes) :=
  review_iff check_6d3e15d1f6f2_2 e
example : tests check_6d3e15d1f6f2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第二条（节选）　在本省行政区域内从事学生校外托管服务以及相关活动的管理，适用本规定。
地域与主事项核对
-/
def check_07ca87ca45ce_2 : Rule := ⟨"本省行政区域内", "从事学生校外托管服务以及相关活动的管理", none⟩
theorem rule_07ca87ca45ce_2 (e : Evidence) :
    matched (review check_07ca87ca45ce_2 e) ↔ (e check_07ca87ca45ce_2).withinArea "本省行政区域内" = .yes ∧
      (e check_07ca87ca45ce_2).excluded = .no ∧
      ((e check_07ca87ca45ce_2).primary "从事学生校外托管服务以及相关活动的管理" = .yes ∨ extensionFact check_07ca87ca45ce_2 (e check_07ca87ca45ce_2) = .yes) :=
  review_iff check_07ca87ca45ce_2 e
example : tests check_07ca87ca45ce_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第二条（节选）　本条例适用于本省行政区域内的江河、湖泊、渠道、水库等地表水体以及地下水体的污染防治。
地域与主事项核对
-/
def check_92329498e39f_2 : Rule := ⟨"本省行政区域内", "的江河、湖泊、渠道、水库等地表水体以及地下水体的污染防治", none⟩
theorem rule_92329498e39f_2 (e : Evidence) :
    matched (review check_92329498e39f_2 e) ↔ (e check_92329498e39f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_92329498e39f_2).excluded = .no ∧
      ((e check_92329498e39f_2).primary "的江河、湖泊、渠道、水库等地表水体以及地下水体的污染防治" = .yes ∨ extensionFact check_92329498e39f_2 (e check_92329498e39f_2) = .yes) :=
  review_iff check_92329498e39f_2 e
example : tests check_92329498e39f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第二条（节选）　本省行政区域内的企业、民办非企业单位（以下统称用人单位）与职工集体订立、履行、变更、解除或者终止集体合同，适用本条例。
地域与主事项核对
-/
def check_c4ae13643224_2 : Rule := ⟨"本省行政区域内", "的企业、民办非企业单位（以下统称用人单位）与职工集体订立、履行、变更、解除或者终止集体合同", none⟩
theorem rule_c4ae13643224_2 (e : Evidence) :
    matched (review check_c4ae13643224_2 e) ↔ (e check_c4ae13643224_2).withinArea "本省行政区域内" = .yes ∧
      (e check_c4ae13643224_2).excluded = .no ∧
      ((e check_c4ae13643224_2).primary "的企业、民办非企业单位（以下统称用人单位）与职工集体订立、履行、变更、解除或者终止集体合同" = .yes ∨ extensionFact check_c4ae13643224_2 (e check_c4ae13643224_2) = .yes) :=
  review_iff check_c4ae13643224_2 e
example : tests check_c4ae13643224_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
