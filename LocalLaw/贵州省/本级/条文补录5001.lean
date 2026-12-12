import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第二条（节选）　本省行政区域内促进中小企业发展的活动适用本条例。
地域与主事项核对
-/
def check_65b7053ef4fc_2 : Rule := ⟨"本省行政区域内", "促进中小企业发展的活动", none⟩
theorem rule_65b7053ef4fc_2 (e : Evidence) :
    matched (review check_65b7053ef4fc_2 e) ↔ (e check_65b7053ef4fc_2).withinArea "本省行政区域内" = .yes ∧
      (e check_65b7053ef4fc_2).excluded = .no ∧
      ((e check_65b7053ef4fc_2).primary "促进中小企业发展的活动" = .yes ∨ extensionFact check_65b7053ef4fc_2 (e check_65b7053ef4fc_2) = .yes) :=
  review_iff check_65b7053ef4fc_2 e
example : tests check_65b7053ef4fc_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第二条（节选）　本省行政区域内的人民调解工作适用本条例。
地域与主事项核对
-/
def check_b073536c1d8f_2 : Rule := ⟨"本省行政区域内", "的人民调解工作", none⟩
theorem rule_b073536c1d8f_2 (e : Evidence) :
    matched (review check_b073536c1d8f_2 e) ↔ (e check_b073536c1d8f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b073536c1d8f_2).excluded = .no ∧
      ((e check_b073536c1d8f_2).primary "的人民调解工作" = .yes ∨ extensionFact check_b073536c1d8f_2 (e check_b073536c1d8f_2) = .yes) :=
  review_iff check_b073536c1d8f_2 e
example : tests check_b073536c1d8f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第三条（节选）　本条例适用于本省行政区域内集体经济组织所有的集体资产的经营、管理和监督。
地域与主事项核对
-/
def check_32375b969118_3 : Rule := ⟨"本省行政区域内", "集体经济组织所有的集体资产的经营、管理和监督", none⟩
theorem rule_32375b969118_3 (e : Evidence) :
    matched (review check_32375b969118_3 e) ↔ (e check_32375b969118_3).withinArea "本省行政区域内" = .yes ∧
      (e check_32375b969118_3).excluded = .no ∧
      ((e check_32375b969118_3).primary "集体经济组织所有的集体资产的经营、管理和监督" = .yes ∨ extensionFact check_32375b969118_3 (e check_32375b969118_3) = .yes) :=
  review_iff check_32375b969118_3 e
example : tests check_32375b969118_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第二条（节选）　本省行政区域内的家庭暴力预防、处置和救助等相关活动适用本条例。
地域与主事项核对
-/
def check_3bca8d2c5830_2 : Rule := ⟨"本省行政区域内", "的家庭暴力预防、处置和救助等相关活动", none⟩
theorem rule_3bca8d2c5830_2 (e : Evidence) :
    matched (review check_3bca8d2c5830_2 e) ↔ (e check_3bca8d2c5830_2).withinArea "本省行政区域内" = .yes ∧
      (e check_3bca8d2c5830_2).excluded = .no ∧
      ((e check_3bca8d2c5830_2).primary "的家庭暴力预防、处置和救助等相关活动" = .yes ∨ extensionFact check_3bca8d2c5830_2 (e check_3bca8d2c5830_2) = .yes) :=
  review_iff check_3bca8d2c5830_2 e
example : tests check_3bca8d2c5830_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第二条（节选）　本省行政区域内国家通用语言文字的使用和管理适用本条例。
地域和管理活动扩展核对
-/
def check_16e2b46b2076_2 : Rule := ⟨"本省行政区域内", "国家通用语言文字的使用", (some "和管理")⟩
theorem rule_16e2b46b2076_2 (e : Evidence) :
    matched (review check_16e2b46b2076_2 e) ↔ (e check_16e2b46b2076_2).withinArea "本省行政区域内" = .yes ∧
      (e check_16e2b46b2076_2).excluded = .no ∧
      ((e check_16e2b46b2076_2).primary "国家通用语言文字的使用" = .yes ∨ extensionFact check_16e2b46b2076_2 (e check_16e2b46b2076_2) = .yes) :=
  review_iff check_16e2b46b2076_2 e
example : tests check_16e2b46b2076_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第二条（节选）　本省行政区域内城市公共交通规划、建设、运营和管理适用本条例。
地域和管理活动扩展核对
-/
def check_92abd2f60118_2 : Rule := ⟨"本省行政区域内", "城市公共交通规划、建设、运营", (some "和管理")⟩
theorem rule_92abd2f60118_2 (e : Evidence) :
    matched (review check_92abd2f60118_2 e) ↔ (e check_92abd2f60118_2).withinArea "本省行政区域内" = .yes ∧
      (e check_92abd2f60118_2).excluded = .no ∧
      ((e check_92abd2f60118_2).primary "城市公共交通规划、建设、运营" = .yes ∨ extensionFact check_92abd2f60118_2 (e check_92abd2f60118_2) = .yes) :=
  review_iff check_92abd2f60118_2 e
example : tests check_92abd2f60118_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第二条（节选）　本省行政区域内居民委员会的选举工作适用本办法。
地域与主事项核对
-/
def check_4b702b7d787b_2 : Rule := ⟨"本省行政区域内", "居民委员会的选举工作", none⟩
theorem rule_4b702b7d787b_2 (e : Evidence) :
    matched (review check_4b702b7d787b_2 e) ↔ (e check_4b702b7d787b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_4b702b7d787b_2).excluded = .no ∧
      ((e check_4b702b7d787b_2).primary "居民委员会的选举工作" = .yes ∨ extensionFact check_4b702b7d787b_2 (e check_4b702b7d787b_2) = .yes) :=
  review_iff check_4b702b7d787b_2 e
example : tests check_4b702b7d787b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第二条（节选）　本省行政区域内的扶贫开发及其相关活动适用本条例。
地域与主事项核对
-/
def check_fbfe4831ebdb_2 : Rule := ⟨"本省行政区域内", "的扶贫开发及其相关活动", none⟩
theorem rule_fbfe4831ebdb_2 (e : Evidence) :
    matched (review check_fbfe4831ebdb_2 e) ↔ (e check_fbfe4831ebdb_2).withinArea "本省行政区域内" = .yes ∧
      (e check_fbfe4831ebdb_2).excluded = .no ∧
      ((e check_fbfe4831ebdb_2).primary "的扶贫开发及其相关活动" = .yes ∨ extensionFact check_fbfe4831ebdb_2 (e check_fbfe4831ebdb_2) = .yes) :=
  review_iff check_fbfe4831ebdb_2 e
example : tests check_fbfe4831ebdb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第二条（节选）　本省行政区域内的大气污染防治和相关监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_af8aece8f9ad_2 : Rule := ⟨"本省行政区域内", "的大气污染防治", (some "和相关监督管理活动")⟩
theorem rule_af8aece8f9ad_2 (e : Evidence) :
    matched (review check_af8aece8f9ad_2 e) ↔ (e check_af8aece8f9ad_2).withinArea "本省行政区域内" = .yes ∧
      (e check_af8aece8f9ad_2).excluded = .no ∧
      ((e check_af8aece8f9ad_2).primary "的大气污染防治" = .yes ∨ extensionFact check_af8aece8f9ad_2 (e check_af8aece8f9ad_2) = .yes) :=
  review_iff check_af8aece8f9ad_2 e
example : tests check_af8aece8f9ad_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第二条（节选）　本省行政区域内新型墙体材料的研究开发、生产、销售、使用和监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_4a6f1fae5f98_2 : Rule := ⟨"本省行政区域内", "新型墙体材料的研究开发、生产、销售、使用", (some "和监督管理")⟩
theorem rule_4a6f1fae5f98_2 (e : Evidence) :
    matched (review check_4a6f1fae5f98_2 e) ↔ (e check_4a6f1fae5f98_2).withinArea "本省行政区域内" = .yes ∧
      (e check_4a6f1fae5f98_2).excluded = .no ∧
      ((e check_4a6f1fae5f98_2).primary "新型墙体材料的研究开发、生产、销售、使用" = .yes ∨ extensionFact check_4a6f1fae5f98_2 (e check_4a6f1fae5f98_2) = .yes) :=
  review_iff check_4a6f1fae5f98_2 e
example : tests check_4a6f1fae5f98_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第二条（节选）　本省行政区域内村民委员会的选举工作适用本办法。
地域与主事项核对
-/
def check_62ffca8ef43f_2 : Rule := ⟨"本省行政区域内", "村民委员会的选举工作", none⟩
theorem rule_62ffca8ef43f_2 (e : Evidence) :
    matched (review check_62ffca8ef43f_2 e) ↔ (e check_62ffca8ef43f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_62ffca8ef43f_2).excluded = .no ∧
      ((e check_62ffca8ef43f_2).primary "村民委员会的选举工作" = .yes ∨ extensionFact check_62ffca8ef43f_2 (e check_62ffca8ef43f_2) = .yes) :=
  review_iff check_62ffca8ef43f_2 e
example : tests check_62ffca8ef43f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第二条（节选）　本州行政区域内的乡村清洁活动适用本条例。
地域与主事项核对
-/
def check_11dd5901e280_2 : Rule := ⟨"本州行政区域内", "的乡村清洁活动", none⟩
theorem rule_11dd5901e280_2 (e : Evidence) :
    matched (review check_11dd5901e280_2 e) ↔ (e check_11dd5901e280_2).withinArea "本州行政区域内" = .yes ∧
      (e check_11dd5901e280_2).excluded = .no ∧
      ((e check_11dd5901e280_2).primary "的乡村清洁活动" = .yes ∨ extensionFact check_11dd5901e280_2 (e check_11dd5901e280_2) = .yes) :=
  review_iff check_11dd5901e280_2 e
example : tests check_11dd5901e280_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第二条（节选）　本省行政区域内的民办教育活动，适用本条例。
地域与主事项核对
-/
def check_eaf112ff735c_2 : Rule := ⟨"本省行政区域内", "的民办教育活动", none⟩
theorem rule_eaf112ff735c_2 (e : Evidence) :
    matched (review check_eaf112ff735c_2 e) ↔ (e check_eaf112ff735c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_eaf112ff735c_2).excluded = .no ∧
      ((e check_eaf112ff735c_2).primary "的民办教育活动" = .yes ∨ extensionFact check_eaf112ff735c_2 (e check_eaf112ff735c_2) = .yes) :=
  review_iff check_eaf112ff735c_2 e
example : tests check_eaf112ff735c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第二条（节选）　本省行政区域内民族乡的保护和发展适用本条例。
地域与主事项核对
-/
def check_ed8ac5f24ffd_2 : Rule := ⟨"本省行政区域内", "民族乡的保护和发展", none⟩
theorem rule_ed8ac5f24ffd_2 (e : Evidence) :
    matched (review check_ed8ac5f24ffd_2 e) ↔ (e check_ed8ac5f24ffd_2).withinArea "本省行政区域内" = .yes ∧
      (e check_ed8ac5f24ffd_2).excluded = .no ∧
      ((e check_ed8ac5f24ffd_2).primary "民族乡的保护和发展" = .yes ∨ extensionFact check_ed8ac5f24ffd_2 (e check_ed8ac5f24ffd_2) = .yes) :=
  review_iff check_ed8ac5f24ffd_2 e
example : tests check_ed8ac5f24ffd_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第二条（节选）　在本省行政区域内从事水土保持有关的活动适用本条例。
地域与主事项核对
-/
def check_3fbbf88a4ed3_2 : Rule := ⟨"本省行政区域内", "从事水土保持有关的活动", none⟩
theorem rule_3fbbf88a4ed3_2 (e : Evidence) :
    matched (review check_3fbbf88a4ed3_2 e) ↔ (e check_3fbbf88a4ed3_2).withinArea "本省行政区域内" = .yes ∧
      (e check_3fbbf88a4ed3_2).excluded = .no ∧
      ((e check_3fbbf88a4ed3_2).primary "从事水土保持有关的活动" = .yes ∨ extensionFact check_3fbbf88a4ed3_2 (e check_3fbbf88a4ed3_2) = .yes) :=
  review_iff check_3fbbf88a4ed3_2 e
example : tests check_3fbbf88a4ed3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第二条（节选）　本省行政区域内开展矛盾纠纷多元化解工作及有关活动适用本条例。
地域与主事项核对
-/
def check_5c30ecbae853_2 : Rule := ⟨"本省行政区域内", "开展矛盾纠纷多元化解工作及有关活动", none⟩
theorem rule_5c30ecbae853_2 (e : Evidence) :
    matched (review check_5c30ecbae853_2 e) ↔ (e check_5c30ecbae853_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5c30ecbae853_2).excluded = .no ∧
      ((e check_5c30ecbae853_2).primary "开展矛盾纠纷多元化解工作及有关活动" = .yes ∨ extensionFact check_5c30ecbae853_2 (e check_5c30ecbae853_2) = .yes) :=
  review_iff check_5c30ecbae853_2 e
example : tests check_5c30ecbae853_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第三条（节选）　本省行政区域内见义勇为人员的奖励和保护，适用本条例。
地域与主事项核对
-/
def check_fd11b7e61055_3 : Rule := ⟨"本省行政区域内", "见义勇为人员的奖励和保护", none⟩
theorem rule_fd11b7e61055_3 (e : Evidence) :
    matched (review check_fd11b7e61055_3 e) ↔ (e check_fd11b7e61055_3).withinArea "本省行政区域内" = .yes ∧
      (e check_fd11b7e61055_3).excluded = .no ∧
      ((e check_fd11b7e61055_3).primary "见义勇为人员的奖励和保护" = .yes ∨ extensionFact check_fd11b7e61055_3 (e check_fd11b7e61055_3) = .yes) :=
  review_iff check_fd11b7e61055_3 e
example : tests check_fd11b7e61055_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第二条（节选）　本省行政区域内非物质文化遗产的保护和管理适用本条例。
地域和管理活动扩展核对
-/
def check_7fb59c48724e_2 : Rule := ⟨"本省行政区域内", "非物质文化遗产的保护", (some "和管理")⟩
theorem rule_7fb59c48724e_2 (e : Evidence) :
    matched (review check_7fb59c48724e_2 e) ↔ (e check_7fb59c48724e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7fb59c48724e_2).excluded = .no ∧
      ((e check_7fb59c48724e_2).primary "非物质文化遗产的保护" = .yes ∨ extensionFact check_7fb59c48724e_2 (e check_7fb59c48724e_2) = .yes) :=
  review_iff check_7fb59c48724e_2 e
example : tests check_7fb59c48724e_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
