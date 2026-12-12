import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第二条（节选）　本条例适用于本市行政区域内居家养老服务及其监督管理工作。
地域和管理活动扩展核对
-/
def check_d74f3835b931_2 : Rule := ⟨"本市行政区域内", "居家养老服务", (some "及其监督管理工作")⟩
theorem rule_d74f3835b931_2 (e : Evidence) :
    matched (review check_d74f3835b931_2 e) ↔ (e check_d74f3835b931_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d74f3835b931_2).excluded = .no ∧
      ((e check_d74f3835b931_2).primary "居家养老服务" = .yes ∨ extensionFact check_d74f3835b931_2 (e check_d74f3835b931_2) = .yes) :=
  review_iff check_d74f3835b931_2 e
example : tests check_d74f3835b931_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第二条（节选）　本省行政区域内的价格行为适用本条例。
地域与主事项核对
-/
def check_888be99381b8_2 : Rule := ⟨"本省行政区域内", "的价格行为", none⟩
theorem rule_888be99381b8_2 (e : Evidence) :
    matched (review check_888be99381b8_2 e) ↔ (e check_888be99381b8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_888be99381b8_2).excluded = .no ∧
      ((e check_888be99381b8_2).primary "的价格行为" = .yes ∨ extensionFact check_888be99381b8_2 (e check_888be99381b8_2) = .yes) :=
  review_iff check_888be99381b8_2 e
example : tests check_888be99381b8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第二条（节选）　本省行政区域内的国道、省道、县道、乡道的路政管理适用本条例。
地域与主事项核对
-/
def check_aafcd7199ffd_2 : Rule := ⟨"本省行政区域内", "的国道、省道、县道、乡道的路政管理", none⟩
theorem rule_aafcd7199ffd_2 (e : Evidence) :
    matched (review check_aafcd7199ffd_2 e) ↔ (e check_aafcd7199ffd_2).withinArea "本省行政区域内" = .yes ∧
      (e check_aafcd7199ffd_2).excluded = .no ∧
      ((e check_aafcd7199ffd_2).primary "的国道、省道、县道、乡道的路政管理" = .yes ∨ extensionFact check_aafcd7199ffd_2 (e check_aafcd7199ffd_2) = .yes) :=
  review_iff check_aafcd7199ffd_2 e
example : tests check_aafcd7199ffd_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第二条（节选）　本省行政区域内历史文化名城、名镇、名村和传统村落的保护与管理，适用本条例。
地域与主事项核对
-/
def check_87beb5c038b7_2 : Rule := ⟨"本省行政区域内", "历史文化名城、名镇、名村和传统村落的保护与管理", none⟩
theorem rule_87beb5c038b7_2 (e : Evidence) :
    matched (review check_87beb5c038b7_2 e) ↔ (e check_87beb5c038b7_2).withinArea "本省行政区域内" = .yes ∧
      (e check_87beb5c038b7_2).excluded = .no ∧
      ((e check_87beb5c038b7_2).primary "历史文化名城、名镇、名村和传统村落的保护与管理" = .yes ∨ extensionFact check_87beb5c038b7_2 (e check_87beb5c038b7_2) = .yes) :=
  review_iff check_87beb5c038b7_2 e
example : tests check_87beb5c038b7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第二条（节选）　本省行政区域内土地的保护、开发、利用及相关监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_a6764ba02342_2 : Rule := ⟨"本省行政区域内", "土地的保护、开发、利用", (some "及相关监督管理活动")⟩
theorem rule_a6764ba02342_2 (e : Evidence) :
    matched (review check_a6764ba02342_2 e) ↔ (e check_a6764ba02342_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a6764ba02342_2).excluded = .no ∧
      ((e check_a6764ba02342_2).primary "土地的保护、开发、利用" = .yes ∨ extensionFact check_a6764ba02342_2 (e check_a6764ba02342_2) = .yes) :=
  review_iff check_a6764ba02342_2 e
example : tests check_a6764ba02342_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第二条（节选）　本省行政区域内的学校安全管理活动适用本条例。
地域与主事项核对
-/
def check_b5496b09eb24_2 : Rule := ⟨"本省行政区域内", "的学校安全管理活动", none⟩
theorem rule_b5496b09eb24_2 (e : Evidence) :
    matched (review check_b5496b09eb24_2 e) ↔ (e check_b5496b09eb24_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b5496b09eb24_2).excluded = .no ∧
      ((e check_b5496b09eb24_2).primary "的学校安全管理活动" = .yes ∨ extensionFact check_b5496b09eb24_2 (e check_b5496b09eb24_2) = .yes) :=
  review_iff check_b5496b09eb24_2 e
example : tests check_b5496b09eb24_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第二条（节选）　本省行政区域内的居民委员会选举工作适用本办法。
地域与主事项核对
-/
def check_0e1c11fbaba7_2 : Rule := ⟨"本省行政区域内", "的居民委员会选举工作", none⟩
theorem rule_0e1c11fbaba7_2 (e : Evidence) :
    matched (review check_0e1c11fbaba7_2 e) ↔ (e check_0e1c11fbaba7_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0e1c11fbaba7_2).excluded = .no ∧
      ((e check_0e1c11fbaba7_2).primary "的居民委员会选举工作" = .yes ∨ extensionFact check_0e1c11fbaba7_2 (e check_0e1c11fbaba7_2) = .yes) :=
  review_iff check_0e1c11fbaba7_2 e
example : tests check_0e1c11fbaba7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第二条（节选）　本省行政区域内依法设立的广播电视台（站）和广播电视传输网的信号发射设施、信号专用传输设施和信号监测设施的保护，适用本条例。
地域与主事项核对
-/
def check_568a48b678f6_2 : Rule := ⟨"本省行政区域内", "依法设立的广播电视台（站）和广播电视传输网的信号发射设施、信号专用传输设施和信号监测设施的保护", none⟩
theorem rule_568a48b678f6_2 (e : Evidence) :
    matched (review check_568a48b678f6_2 e) ↔ (e check_568a48b678f6_2).withinArea "本省行政区域内" = .yes ∧
      (e check_568a48b678f6_2).excluded = .no ∧
      ((e check_568a48b678f6_2).primary "依法设立的广播电视台（站）和广播电视传输网的信号发射设施、信号专用传输设施和信号监测设施的保护" = .yes ∨ extensionFact check_568a48b678f6_2 (e check_568a48b678f6_2) = .yes) :=
  review_iff check_568a48b678f6_2 e
example : tests check_568a48b678f6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第二条（节选）　在本省行政区域内对各级各类教育实施教育督导，适用本条例。
地域与主事项核对
-/
def check_96bc2f7f8a28_2 : Rule := ⟨"本省行政区域内", "对各级各类教育实施教育督导", none⟩
theorem rule_96bc2f7f8a28_2 (e : Evidence) :
    matched (review check_96bc2f7f8a28_2 e) ↔ (e check_96bc2f7f8a28_2).withinArea "本省行政区域内" = .yes ∧
      (e check_96bc2f7f8a28_2).excluded = .no ∧
      ((e check_96bc2f7f8a28_2).primary "对各级各类教育实施教育督导" = .yes ∨ extensionFact check_96bc2f7f8a28_2 (e check_96bc2f7f8a28_2) = .yes) :=
  review_iff check_96bc2f7f8a28_2 e
example : tests check_96bc2f7f8a28_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第二条（节选）　本条例适用于本省行政区域内河道（包括江河入海河口、水库库区、湖泊、行洪区、蓄滞洪区）的规划、保护、整治、利用、监督管理等活动。
地域与主事项核对
-/
def check_798fa7fb70fa_2 : Rule := ⟨"本省行政区域内", "河道（包括江河入海河口、水库库区、湖泊、行洪区、蓄滞洪区）的规划、保护、整治、利用、监督管理等活动", none⟩
theorem rule_798fa7fb70fa_2 (e : Evidence) :
    matched (review check_798fa7fb70fa_2 e) ↔ (e check_798fa7fb70fa_2).withinArea "本省行政区域内" = .yes ∧
      (e check_798fa7fb70fa_2).excluded = .no ∧
      ((e check_798fa7fb70fa_2).primary "河道（包括江河入海河口、水库库区、湖泊、行洪区、蓄滞洪区）的规划、保护、整治、利用、监督管理等活动" = .yes ∨ extensionFact check_798fa7fb70fa_2 (e check_798fa7fb70fa_2) = .yes) :=
  review_iff check_798fa7fb70fa_2 e
example : tests check_798fa7fb70fa_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第二条（节选）　本省行政区域内治理公路货物运输车辆超限超载（以下简称治超）适用本条例。
地域与主事项核对
-/
def check_a068e8f87dec_2 : Rule := ⟨"本省行政区域内", "治理公路货物运输车辆超限超载（以下简称治超）", none⟩
theorem rule_a068e8f87dec_2 (e : Evidence) :
    matched (review check_a068e8f87dec_2 e) ↔ (e check_a068e8f87dec_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a068e8f87dec_2).excluded = .no ∧
      ((e check_a068e8f87dec_2).primary "治理公路货物运输车辆超限超载（以下简称治超）" = .yes ∨ extensionFact check_a068e8f87dec_2 (e check_a068e8f87dec_2) = .yes) :=
  review_iff check_a068e8f87dec_2 e
example : tests check_a068e8f87dec_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第二条（节选）　本省行政区域内的私营企业适用本规定。
地域与主事项核对
-/
def check_1c002fee1a01_2 : Rule := ⟨"本省行政区域内", "的私营企业", none⟩
theorem rule_1c002fee1a01_2 (e : Evidence) :
    matched (review check_1c002fee1a01_2 e) ↔ (e check_1c002fee1a01_2).withinArea "本省行政区域内" = .yes ∧
      (e check_1c002fee1a01_2).excluded = .no ∧
      ((e check_1c002fee1a01_2).primary "的私营企业" = .yes ∨ extensionFact check_1c002fee1a01_2 (e check_1c002fee1a01_2) = .yes) :=
  review_iff check_1c002fee1a01_2 e
example : tests check_1c002fee1a01_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第二条（节选）　本省行政区域内红色文化遗存的调查认定、保护管理、传承利用等活动，适用本条例。
地域与主事项核对
-/
def check_3e274fecfd86_2 : Rule := ⟨"本省行政区域内", "红色文化遗存的调查认定、保护管理、传承利用等活动", none⟩
theorem rule_3e274fecfd86_2 (e : Evidence) :
    matched (review check_3e274fecfd86_2 e) ↔ (e check_3e274fecfd86_2).withinArea "本省行政区域内" = .yes ∧
      (e check_3e274fecfd86_2).excluded = .no ∧
      ((e check_3e274fecfd86_2).primary "红色文化遗存的调查认定、保护管理、传承利用等活动" = .yes ∨ extensionFact check_3e274fecfd86_2 (e check_3e274fecfd86_2) = .yes) :=
  review_iff check_3e274fecfd86_2 e
example : tests check_3e274fecfd86_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第二条（节选）　在本省行政区域内的行政事业性收费适用本条例。
地域与主事项核对
-/
def check_f3d71c1a3787_2 : Rule := ⟨"本省行政区域内", "的行政事业性收费", none⟩
theorem rule_f3d71c1a3787_2 (e : Evidence) :
    matched (review check_f3d71c1a3787_2 e) ↔ (e check_f3d71c1a3787_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f3d71c1a3787_2).excluded = .no ∧
      ((e check_f3d71c1a3787_2).primary "的行政事业性收费" = .yes ∨ extensionFact check_f3d71c1a3787_2 (e check_f3d71c1a3787_2) = .yes) :=
  review_iff check_f3d71c1a3787_2 e
example : tests check_f3d71c1a3787_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第二条（节选）　本省行政区域内处置违反城乡规划法律、法规的违法建设，适用本规定。
地域与主事项核对
-/
def check_bb9214469b24_2 : Rule := ⟨"本省行政区域内", "处置违反城乡规划法律、法规的违法建设", none⟩
theorem rule_bb9214469b24_2 (e : Evidence) :
    matched (review check_bb9214469b24_2 e) ↔ (e check_bb9214469b24_2).withinArea "本省行政区域内" = .yes ∧
      (e check_bb9214469b24_2).excluded = .no ∧
      ((e check_bb9214469b24_2).primary "处置违反城乡规划法律、法规的违法建设" = .yes ∨ extensionFact check_bb9214469b24_2 (e check_bb9214469b24_2) = .yes) :=
  review_iff check_bb9214469b24_2 e
example : tests check_bb9214469b24_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第二条（节选）　本省行政区域内食品、食品添加剂、食品相关产品的生产经营、使用、贮存、运输和安全管理，适用本条例。
地域与主事项核对
-/
def check_13c31f72871c_2 : Rule := ⟨"本省行政区域内", "食品、食品添加剂、食品相关产品的生产经营、使用、贮存、运输和安全管理", none⟩
theorem rule_13c31f72871c_2 (e : Evidence) :
    matched (review check_13c31f72871c_2 e) ↔ (e check_13c31f72871c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_13c31f72871c_2).excluded = .no ∧
      ((e check_13c31f72871c_2).primary "食品、食品添加剂、食品相关产品的生产经营、使用、贮存、运输和安全管理" = .yes ∨ extensionFact check_13c31f72871c_2 (e check_13c31f72871c_2) = .yes) :=
  review_iff check_13c31f72871c_2 e
example : tests check_13c31f72871c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
