import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第二条（节选）　本省行政区域内12345热线的建设、运行、管理等活动，适用本条例。
地域与主事项核对
-/
def check_aa13687ab1fb_2 : Rule := ⟨"本省行政区域内", "12345热线的建设、运行、管理等活动", none⟩
theorem rule_aa13687ab1fb_2 (e : Evidence) :
    matched (review check_aa13687ab1fb_2 e) ↔ (e check_aa13687ab1fb_2).withinArea "本省行政区域内" = .yes ∧
      (e check_aa13687ab1fb_2).excluded = .no ∧
      ((e check_aa13687ab1fb_2).primary "12345热线的建设、运行、管理等活动" = .yes ∨ extensionFact check_aa13687ab1fb_2 (e check_aa13687ab1fb_2) = .yes) :=
  review_iff check_aa13687ab1fb_2 e
example : tests check_aa13687ab1fb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第二条（节选）　本省行政区域内的人民调解工作适用本条例。
地域与主事项核对
-/
def check_1ea037ef26d3_2 : Rule := ⟨"本省行政区域内", "的人民调解工作", none⟩
theorem rule_1ea037ef26d3_2 (e : Evidence) :
    matched (review check_1ea037ef26d3_2 e) ↔ (e check_1ea037ef26d3_2).withinArea "本省行政区域内" = .yes ∧
      (e check_1ea037ef26d3_2).excluded = .no ∧
      ((e check_1ea037ef26d3_2).primary "的人民调解工作" = .yes ∨ extensionFact check_1ea037ef26d3_2 (e check_1ea037ef26d3_2) = .yes) :=
  review_iff check_1ea037ef26d3_2 e
example : tests check_1ea037ef26d3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第二条（节选）　本省行政区域内的企业实行民主管理适用本条例。
地域与主事项核对
-/
def check_ae37a3ab3520_2 : Rule := ⟨"本省行政区域内", "的企业实行民主管理", none⟩
theorem rule_ae37a3ab3520_2 (e : Evidence) :
    matched (review check_ae37a3ab3520_2 e) ↔ (e check_ae37a3ab3520_2).withinArea "本省行政区域内" = .yes ∧
      (e check_ae37a3ab3520_2).excluded = .no ∧
      ((e check_ae37a3ab3520_2).primary "的企业实行民主管理" = .yes ∨ extensionFact check_ae37a3ab3520_2 (e check_ae37a3ab3520_2) = .yes) :=
  review_iff check_ae37a3ab3520_2 e
example : tests check_ae37a3ab3520_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第二条（节选）　本省行政区域内行政机关开展政务服务便利化活动，以及公用企业事业单位、中介服务机构等开展与政务服务便利化相关联的活动，适用本条例。
地域与主事项核对
-/
def check_7f9882335c0b_2 : Rule := ⟨"本省行政区域内", "行政机关开展政务服务便利化活动，以及公用企业事业单位、中介服务机构等开展与政务服务便利化相关联的活动", none⟩
theorem rule_7f9882335c0b_2 (e : Evidence) :
    matched (review check_7f9882335c0b_2 e) ↔ (e check_7f9882335c0b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7f9882335c0b_2).excluded = .no ∧
      ((e check_7f9882335c0b_2).primary "行政机关开展政务服务便利化活动，以及公用企业事业单位、中介服务机构等开展与政务服务便利化相关联的活动" = .yes ∨ extensionFact check_7f9882335c0b_2 (e check_7f9882335c0b_2) = .yes) :=
  review_iff check_7f9882335c0b_2 e
example : tests check_7f9882335c0b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第二条（节选）　在本省行政区域内从事公路的规划、建设、养护、经营、使用和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_e1ae4f51926f_2 : Rule := ⟨"本省行政区域内", "从事公路的规划、建设、养护、经营、使用", (some "和管理")⟩
theorem rule_e1ae4f51926f_2 (e : Evidence) :
    matched (review check_e1ae4f51926f_2 e) ↔ (e check_e1ae4f51926f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e1ae4f51926f_2).excluded = .no ∧
      ((e check_e1ae4f51926f_2).primary "从事公路的规划、建设、养护、经营、使用" = .yes ∨ extensionFact check_e1ae4f51926f_2 (e check_e1ae4f51926f_2) = .yes) :=
  review_iff check_e1ae4f51926f_2 e
example : tests check_e1ae4f51926f_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第二条（节选）　本省行政区域内土地的保护、开发、利用及相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_9ab3ca9b6267_2 : Rule := ⟨"本省行政区域内", "土地的保护、开发、利用", (some "及相关管理活动")⟩
theorem rule_9ab3ca9b6267_2 (e : Evidence) :
    matched (review check_9ab3ca9b6267_2 e) ↔ (e check_9ab3ca9b6267_2).withinArea "本省行政区域内" = .yes ∧
      (e check_9ab3ca9b6267_2).excluded = .no ∧
      ((e check_9ab3ca9b6267_2).primary "土地的保护、开发、利用" = .yes ∨ extensionFact check_9ab3ca9b6267_2 (e check_9ab3ca9b6267_2) = .yes) :=
  review_iff check_9ab3ca9b6267_2 e
example : tests check_9ab3ca9b6267_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第二条（节选）　本条例适用于本省行政区域内太湖流域地表水体的污染防治。
地域与主事项核对
-/
def check_f5c26ac4078e_2 : Rule := ⟨"本省行政区域内", "太湖流域地表水体的污染防治", none⟩
theorem rule_f5c26ac4078e_2 (e : Evidence) :
    matched (review check_f5c26ac4078e_2 e) ↔ (e check_f5c26ac4078e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f5c26ac4078e_2).excluded = .no ∧
      ((e check_f5c26ac4078e_2).primary "太湖流域地表水体的污染防治" = .yes ∨ extensionFact check_f5c26ac4078e_2 (e check_f5c26ac4078e_2) = .yes) :=
  review_iff check_f5c26ac4078e_2 e
example : tests check_f5c26ac4078e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第二条（节选）　本省行政区域内见义勇为人员的奖励和保护，适用本条例。
地域与主事项核对
-/
def check_2e4bcff4c1f2_2 : Rule := ⟨"本省行政区域内", "见义勇为人员的奖励和保护", none⟩
theorem rule_2e4bcff4c1f2_2 (e : Evidence) :
    matched (review check_2e4bcff4c1f2_2 e) ↔ (e check_2e4bcff4c1f2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2e4bcff4c1f2_2).excluded = .no ∧
      ((e check_2e4bcff4c1f2_2).primary "见义勇为人员的奖励和保护" = .yes ∨ extensionFact check_2e4bcff4c1f2_2 (e check_2e4bcff4c1f2_2) = .yes) :=
  review_iff check_2e4bcff4c1f2_2 e
example : tests check_2e4bcff4c1f2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第二条（节选）　在本省行政区域内从事农业技术推广活动适用本办法。
地域与主事项核对
-/
def check_ca67efd60384_2 : Rule := ⟨"本省行政区域内", "从事农业技术推广活动", none⟩
theorem rule_ca67efd60384_2 (e : Evidence) :
    matched (review check_ca67efd60384_2 e) ↔ (e check_ca67efd60384_2).withinArea "本省行政区域内" = .yes ∧
      (e check_ca67efd60384_2).excluded = .no ∧
      ((e check_ca67efd60384_2).primary "从事农业技术推广活动" = .yes ∨ extensionFact check_ca67efd60384_2 (e check_ca67efd60384_2) = .yes) :=
  review_iff check_ca67efd60384_2 e
example : tests check_ca67efd60384_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第二条（节选）　本省行政区域内国家通用语言文字的使用和管理适用本办法。
地域和管理活动扩展核对
-/
def check_19eec91bc319_2 : Rule := ⟨"本省行政区域内", "国家通用语言文字的使用", (some "和管理")⟩
theorem rule_19eec91bc319_2 (e : Evidence) :
    matched (review check_19eec91bc319_2 e) ↔ (e check_19eec91bc319_2).withinArea "本省行政区域内" = .yes ∧
      (e check_19eec91bc319_2).excluded = .no ∧
      ((e check_19eec91bc319_2).primary "国家通用语言文字的使用" = .yes ∨ extensionFact check_19eec91bc319_2 (e check_19eec91bc319_2) = .yes) :=
  review_iff check_19eec91bc319_2 e
example : tests check_19eec91bc319_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第三条（节选）　本省行政区域内的工会劳动法律监督适用本条例。
地域与主事项核对
-/
def check_9ceba6c05c3d_3 : Rule := ⟨"本省行政区域内", "的工会劳动法律监督", none⟩
theorem rule_9ceba6c05c3d_3 (e : Evidence) :
    matched (review check_9ceba6c05c3d_3 e) ↔ (e check_9ceba6c05c3d_3).withinArea "本省行政区域内" = .yes ∧
      (e check_9ceba6c05c3d_3).excluded = .no ∧
      ((e check_9ceba6c05c3d_3).primary "的工会劳动法律监督" = .yes ∨ extensionFact check_9ceba6c05c3d_3 (e check_9ceba6c05c3d_3) = .yes) :=
  review_iff check_9ceba6c05c3d_3 e
example : tests check_9ceba6c05c3d_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第二条（节选）　本省行政区域内的教育督导工作以及相关活动，适用本条例。
地域与主事项核对
-/
def check_762e8b9b192b_2 : Rule := ⟨"本省行政区域内", "的教育督导工作以及相关活动", none⟩
theorem rule_762e8b9b192b_2 (e : Evidence) :
    matched (review check_762e8b9b192b_2 e) ↔ (e check_762e8b9b192b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_762e8b9b192b_2).excluded = .no ∧
      ((e check_762e8b9b192b_2).primary "的教育督导工作以及相关活动" = .yes ∨ extensionFact check_762e8b9b192b_2 (e check_762e8b9b192b_2) = .yes) :=
  review_iff check_762e8b9b192b_2 e
example : tests check_762e8b9b192b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第二条（节选）　本省行政区域内水库的管理与保护，适用本条例。
地域与主事项核对
-/
def check_d62f180aa3a4_2 : Rule := ⟨"本省行政区域内", "水库的管理与保护", none⟩
theorem rule_d62f180aa3a4_2 (e : Evidence) :
    matched (review check_d62f180aa3a4_2 e) ↔ (e check_d62f180aa3a4_2).withinArea "本省行政区域内" = .yes ∧
      (e check_d62f180aa3a4_2).excluded = .no ∧
      ((e check_d62f180aa3a4_2).primary "水库的管理与保护" = .yes ∨ extensionFact check_d62f180aa3a4_2 (e check_d62f180aa3a4_2) = .yes) :=
  review_iff check_d62f180aa3a4_2 e
example : tests check_d62f180aa3a4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第二条（节选）　本省行政区域内知识产权创造、运用、保护、管理、服务以及相关活动，适用本条例。
地域与主事项核对
-/
def check_62f02681b3e1_2 : Rule := ⟨"本省行政区域内", "知识产权创造、运用、保护、管理、服务以及相关活动", none⟩
theorem rule_62f02681b3e1_2 (e : Evidence) :
    matched (review check_62f02681b3e1_2 e) ↔ (e check_62f02681b3e1_2).withinArea "本省行政区域内" = .yes ∧
      (e check_62f02681b3e1_2).excluded = .no ∧
      ((e check_62f02681b3e1_2).primary "知识产权创造、运用、保护、管理、服务以及相关活动" = .yes ∨ extensionFact check_62f02681b3e1_2 (e check_62f02681b3e1_2) = .yes) :=
  review_iff check_62f02681b3e1_2 e
example : tests check_62f02681b3e1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第二条（节选）　本省行政区域内职业教育校企合作及其保障促进等工作，适用本条例。
地域与主事项核对
-/
def check_0b90049f13c7_2 : Rule := ⟨"本省行政区域内", "职业教育校企合作及其保障促进等工作", none⟩
theorem rule_0b90049f13c7_2 (e : Evidence) :
    matched (review check_0b90049f13c7_2 e) ↔ (e check_0b90049f13c7_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0b90049f13c7_2).excluded = .no ∧
      ((e check_0b90049f13c7_2).primary "职业教育校企合作及其保障促进等工作" = .yes ∨ extensionFact check_0b90049f13c7_2 (e check_0b90049f13c7_2) = .yes) :=
  review_iff check_0b90049f13c7_2 e
example : tests check_0b90049f13c7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第二条（节选）　本省行政区域内非税收入管理适用本条例。
地域与主事项核对
-/
def check_77baf3d05e85_2 : Rule := ⟨"本省行政区域内", "非税收入管理", none⟩
theorem rule_77baf3d05e85_2 (e : Evidence) :
    matched (review check_77baf3d05e85_2 e) ↔ (e check_77baf3d05e85_2).withinArea "本省行政区域内" = .yes ∧
      (e check_77baf3d05e85_2).excluded = .no ∧
      ((e check_77baf3d05e85_2).primary "非税收入管理" = .yes ∨ extensionFact check_77baf3d05e85_2 (e check_77baf3d05e85_2) = .yes) :=
  review_iff check_77baf3d05e85_2 e
example : tests check_77baf3d05e85_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
