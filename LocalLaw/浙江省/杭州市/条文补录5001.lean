import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第二条（节选）　本市行政区域内城市大脑赋能城市治理及相关活动适用本条例。
地域与主事项核对
-/
def check_83e7f351f0e9_2 : Rule := ⟨"本市行政区域内", "城市大脑赋能城市治理及相关活动", none⟩
theorem rule_83e7f351f0e9_2 (e : Evidence) :
    matched (review check_83e7f351f0e9_2 e) ↔ (e check_83e7f351f0e9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_83e7f351f0e9_2).excluded = .no ∧
      ((e check_83e7f351f0e9_2).primary "城市大脑赋能城市治理及相关活动" = .yes ∨ extensionFact check_83e7f351f0e9_2 (e check_83e7f351f0e9_2) = .yes) :=
  review_iff check_83e7f351f0e9_2 e
example : tests check_83e7f351f0e9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第二条（节选）　本市行政区域内国道、省道、县道和乡道公路的规划、建设、养护、经营和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_a731c7e7d414_2 : Rule := ⟨"本市行政区域内", "国道、省道、县道和乡道公路的规划、建设、养护、经营", (some "和管理")⟩
theorem rule_a731c7e7d414_2 (e : Evidence) :
    matched (review check_a731c7e7d414_2 e) ↔ (e check_a731c7e7d414_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a731c7e7d414_2).excluded = .no ∧
      ((e check_a731c7e7d414_2).primary "国道、省道、县道和乡道公路的规划、建设、养护、经营" = .yes ∨ extensionFact check_a731c7e7d414_2 (e check_a731c7e7d414_2) = .yes) :=
  review_iff check_a731c7e7d414_2 e
example : tests check_a731c7e7d414_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文节选
第二条（节选）　本市行政区域内的房地产开发经营管理适用本规定。
地域与主事项核对
-/
def check_77ddcffda703_2 : Rule := ⟨"本市行政区域内", "的房地产开发经营管理", none⟩
theorem rule_77ddcffda703_2 (e : Evidence) :
    matched (review check_77ddcffda703_2 e) ↔ (e check_77ddcffda703_2).withinArea "本市行政区域内" = .yes ∧
      (e check_77ddcffda703_2).excluded = .no ∧
      ((e check_77ddcffda703_2).primary "的房地产开发经营管理" = .yes ∨ extensionFact check_77ddcffda703_2 (e check_77ddcffda703_2) = .yes) :=
  review_iff check_77ddcffda703_2 e
example : tests check_77ddcffda703_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第二条（节选）　本市行政区域内的中国大运河世界文化遗产（以下简称大运河遗产）的保护适用本条例。
地域与主事项核对
-/
def check_51c721a75d5f_2 : Rule := ⟨"本市行政区域内", "的中国大运河世界文化遗产（以下简称大运河遗产）的保护", none⟩
theorem rule_51c721a75d5f_2 (e : Evidence) :
    matched (review check_51c721a75d5f_2 e) ↔ (e check_51c721a75d5f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_51c721a75d5f_2).excluded = .no ∧
      ((e check_51c721a75d5f_2).primary "的中国大运河世界文化遗产（以下简称大运河遗产）的保护" = .yes ∨ extensionFact check_51c721a75d5f_2 (e check_51c721a75d5f_2) = .yes) :=
  review_iff check_51c721a75d5f_2 e
example : tests check_51c721a75d5f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第三十八条（节选）　本市行政区域内的乡、民族乡、镇人民政府所在地的居民委员会适用本办法。
地域与主事项核对
-/
def check_ce621314ae84_38 : Rule := ⟨"本市行政区域内", "的乡、民族乡、镇人民政府所在地的居民委员会", none⟩
theorem rule_ce621314ae84_38 (e : Evidence) :
    matched (review check_ce621314ae84_38 e) ↔ (e check_ce621314ae84_38).withinArea "本市行政区域内" = .yes ∧
      (e check_ce621314ae84_38).excluded = .no ∧
      ((e check_ce621314ae84_38).primary "的乡、民族乡、镇人民政府所在地的居民委员会" = .yes ∨ extensionFact check_ce621314ae84_38 (e check_ce621314ae84_38) = .yes) :=
  review_iff check_ce621314ae84_38 e
example : tests check_ce621314ae84_38 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第二条（节选）　本市行政区域内新建居住区配套设施的建设管理适用本条例。
地域与主事项核对
-/
def check_19a52761a995_2 : Rule := ⟨"本市行政区域内", "新建居住区配套设施的建设管理", none⟩
theorem rule_19a52761a995_2 (e : Evidence) :
    matched (review check_19a52761a995_2 e) ↔ (e check_19a52761a995_2).withinArea "本市行政区域内" = .yes ∧
      (e check_19a52761a995_2).excluded = .no ∧
      ((e check_19a52761a995_2).primary "新建居住区配套设施的建设管理" = .yes ∨ extensionFact check_19a52761a995_2 (e check_19a52761a995_2) = .yes) :=
  review_iff check_19a52761a995_2 e
example : tests check_19a52761a995_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第二条（节选）　本市行政区域内数据流通交易及其促进活动适用本条例。
地域与主事项核对
-/
def check_920313a43a78_2 : Rule := ⟨"本市行政区域内", "数据流通交易及其促进活动", none⟩
theorem rule_920313a43a78_2 (e : Evidence) :
    matched (review check_920313a43a78_2 e) ↔ (e check_920313a43a78_2).withinArea "本市行政区域内" = .yes ∧
      (e check_920313a43a78_2).excluded = .no ∧
      ((e check_920313a43a78_2).primary "数据流通交易及其促进活动" = .yes ∨ extensionFact check_920313a43a78_2 (e check_920313a43a78_2) = .yes) :=
  review_iff check_920313a43a78_2 e
example : tests check_920313a43a78_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第二条（节选）　本市行政区域内智慧经济的发展规划、基础设施建设、发展促进以及相关的管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_f7d7a0ce10e0_2 : Rule := ⟨"本市行政区域内", "智慧经济的发展规划、基础设施建设、发展促进", (some "以及相关的管理活动")⟩
theorem rule_f7d7a0ce10e0_2 (e : Evidence) :
    matched (review check_f7d7a0ce10e0_2 e) ↔ (e check_f7d7a0ce10e0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f7d7a0ce10e0_2).excluded = .no ∧
      ((e check_f7d7a0ce10e0_2).primary "智慧经济的发展规划、基础设施建设、发展促进" = .yes ∨ extensionFact check_f7d7a0ce10e0_2 (e check_f7d7a0ce10e0_2) = .yes) :=
  review_iff check_f7d7a0ce10e0_2 e
example : tests check_f7d7a0ce10e0_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第二条（节选）　本市行政区域内智能网联车辆道路测试、创新应用活动以及相关监督管理工作适用本条例。
地域和管理活动扩展核对
-/
def check_c16ee67cd9bd_2 : Rule := ⟨"本市行政区域内", "智能网联车辆道路测试、创新应用活动", (some "以及相关监督管理工作")⟩
theorem rule_c16ee67cd9bd_2 (e : Evidence) :
    matched (review check_c16ee67cd9bd_2 e) ↔ (e check_c16ee67cd9bd_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c16ee67cd9bd_2).excluded = .no ∧
      ((e check_c16ee67cd9bd_2).primary "智能网联车辆道路测试、创新应用活动" = .yes ∨ extensionFact check_c16ee67cd9bd_2 (e check_c16ee67cd9bd_2) = .yes) :=
  review_iff check_c16ee67cd9bd_2 e
example : tests check_c16ee67cd9bd_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第二条（节选）　本市行政区域内的民用建筑节能管理适用本条例。
地域与主事项核对
-/
def check_847d4b1e5572_2 : Rule := ⟨"本市行政区域内", "的民用建筑节能管理", none⟩
theorem rule_847d4b1e5572_2 (e : Evidence) :
    matched (review check_847d4b1e5572_2 e) ↔ (e check_847d4b1e5572_2).withinArea "本市行政区域内" = .yes ∧
      (e check_847d4b1e5572_2).excluded = .no ∧
      ((e check_847d4b1e5572_2).primary "的民用建筑节能管理" = .yes ∨ extensionFact check_847d4b1e5572_2 (e check_847d4b1e5572_2) = .yes) :=
  review_iff check_847d4b1e5572_2 e
example : tests check_847d4b1e5572_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第二条（节选）　本市行政区域内湿地保护、利用、修复以及相关管理等活动，适用本条例。
地域与主事项核对
-/
def check_c2bb5514f5c1_2 : Rule := ⟨"本市行政区域内", "湿地保护、利用、修复以及相关管理等活动", none⟩
theorem rule_c2bb5514f5c1_2 (e : Evidence) :
    matched (review check_c2bb5514f5c1_2 e) ↔ (e check_c2bb5514f5c1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c2bb5514f5c1_2).excluded = .no ∧
      ((e check_c2bb5514f5c1_2).primary "湿地保护、利用、修复以及相关管理等活动" = .yes ∨ extensionFact check_c2bb5514f5c1_2 (e check_c2bb5514f5c1_2) = .yes) :=
  review_iff check_c2bb5514f5c1_2 e
example : tests check_c2bb5514f5c1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第二条（节选）　本市行政区域内的物业管理活动及相关的监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_2b7f3803d975_2 : Rule := ⟨"本市行政区域内", "的物业管理活动", (some "及相关的监督管理")⟩
theorem rule_2b7f3803d975_2 (e : Evidence) :
    matched (review check_2b7f3803d975_2 e) ↔ (e check_2b7f3803d975_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2b7f3803d975_2).excluded = .no ∧
      ((e check_2b7f3803d975_2).primary "的物业管理活动" = .yes ∨ extensionFact check_2b7f3803d975_2 (e check_2b7f3803d975_2) = .yes) :=
  review_iff check_2b7f3803d975_2 e
example : tests check_2b7f3803d975_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第三条（节选）　本市行政区域内噪声污染的防治及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_3c3f403e91cb_3 : Rule := ⟨"本市行政区域内", "噪声污染的防治", (some "及其监督管理")⟩
theorem rule_3c3f403e91cb_3 (e : Evidence) :
    matched (review check_3c3f403e91cb_3 e) ↔ (e check_3c3f403e91cb_3).withinArea "本市行政区域内" = .yes ∧
      (e check_3c3f403e91cb_3).excluded = .no ∧
      ((e check_3c3f403e91cb_3).primary "噪声污染的防治" = .yes ∨ extensionFact check_3c3f403e91cb_3 (e check_3c3f403e91cb_3) = .yes) :=
  review_iff check_3c3f403e91cb_3 e
example : tests check_3c3f403e91cb_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第二条（节选）　本市行政区域内生活垃圾的减量、分类、投放、收集、运输、处理以及相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_29d522835563_2 : Rule := ⟨"本市行政区域内", "生活垃圾的减量、分类、投放、收集、运输、处理", (some "以及相关管理活动")⟩
theorem rule_29d522835563_2 (e : Evidence) :
    matched (review check_29d522835563_2 e) ↔ (e check_29d522835563_2).withinArea "本市行政区域内" = .yes ∧
      (e check_29d522835563_2).excluded = .no ∧
      ((e check_29d522835563_2).primary "生活垃圾的减量、分类、投放、收集、运输、处理" = .yes ∨ extensionFact check_29d522835563_2 (e check_29d522835563_2) = .yes) :=
  review_iff check_29d522835563_2 e
example : tests check_29d522835563_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第二条（节选）　本市行政区域内科学技术进步及其相关活动适用本条例。
地域与主事项核对
-/
def check_36a13ff6c870_2 : Rule := ⟨"本市行政区域内", "科学技术进步及其相关活动", none⟩
theorem rule_36a13ff6c870_2 (e : Evidence) :
    matched (review check_36a13ff6c870_2 e) ↔ (e check_36a13ff6c870_2).withinArea "本市行政区域内" = .yes ∧
      (e check_36a13ff6c870_2).excluded = .no ∧
      ((e check_36a13ff6c870_2).primary "科学技术进步及其相关活动" = .yes ∨ extensionFact check_36a13ff6c870_2 (e check_36a13ff6c870_2) = .yes) :=
  review_iff check_36a13ff6c870_2 e
example : tests check_36a13ff6c870_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第二条（节选）　本市行政区域内钱塘江综合保护与发展工作适用本条例。
地域与主事项核对
-/
def check_151e28daca59_2 : Rule := ⟨"本市行政区域内", "钱塘江综合保护与发展工作", none⟩
theorem rule_151e28daca59_2 (e : Evidence) :
    matched (review check_151e28daca59_2 e) ↔ (e check_151e28daca59_2).withinArea "本市行政区域内" = .yes ∧
      (e check_151e28daca59_2).excluded = .no ∧
      ((e check_151e28daca59_2).primary "钱塘江综合保护与发展工作" = .yes ∨ extensionFact check_151e28daca59_2 (e check_151e28daca59_2) = .yes) :=
  review_iff check_151e28daca59_2 e
example : tests check_151e28daca59_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第二条（节选）　本市行政区域内非道路移动机械排气污染防治工作适用本规定。
地域与主事项核对
-/
def check_3e7d1a287ad5_2 : Rule := ⟨"本市行政区域内", "非道路移动机械排气污染防治工作", none⟩
theorem rule_3e7d1a287ad5_2 (e : Evidence) :
    matched (review check_3e7d1a287ad5_2 e) ↔ (e check_3e7d1a287ad5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3e7d1a287ad5_2).excluded = .no ∧
      ((e check_3e7d1a287ad5_2).primary "非道路移动机械排气污染防治工作" = .yes ∨ extensionFact check_3e7d1a287ad5_2 (e check_3e7d1a287ad5_2) = .yes) :=
  review_iff check_3e7d1a287ad5_2 e
example : tests check_3e7d1a287ad5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第二条（节选）　本市行政区域内浙江天目山国家级自然保护区（以下简称天目山保护区）的保护、建设、利用和管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_8ae7a8bb0dd5_2 : Rule := ⟨"本市行政区域内", "浙江天目山国家级自然保护区（以下简称天目山保护区）的保护、建设、利用", (some "和管理活动")⟩
theorem rule_8ae7a8bb0dd5_2 (e : Evidence) :
    matched (review check_8ae7a8bb0dd5_2 e) ↔ (e check_8ae7a8bb0dd5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8ae7a8bb0dd5_2).excluded = .no ∧
      ((e check_8ae7a8bb0dd5_2).primary "浙江天目山国家级自然保护区（以下简称天目山保护区）的保护、建设、利用" = .yes ∨ extensionFact check_8ae7a8bb0dd5_2 (e check_8ae7a8bb0dd5_2) = .yes) :=
  review_iff check_8ae7a8bb0dd5_2 e
example : tests check_8ae7a8bb0dd5_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
