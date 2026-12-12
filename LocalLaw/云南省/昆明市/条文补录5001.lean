import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第二条（节选）　本市行政区域内公共汽车客运的规划、建设、运营、服务及相关管理等活动适用本条例。
地域与主事项核对
-/
def check_d63762267307_2 : Rule := ⟨"本市行政区域内", "公共汽车客运的规划、建设、运营、服务及相关管理等活动", none⟩
theorem rule_d63762267307_2 (e : Evidence) :
    matched (review check_d63762267307_2 e) ↔ (e check_d63762267307_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d63762267307_2).excluded = .no ∧
      ((e check_d63762267307_2).primary "公共汽车客运的规划、建设、运营、服务及相关管理等活动" = .yes ∨ extensionFact check_d63762267307_2 (e check_d63762267307_2) = .yes) :=
  review_iff check_d63762267307_2 e
example : tests check_d63762267307_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第二条（节选）　本市行政区域内公园的规划、建设、保护和管理适用本条例。
地域和管理活动扩展核对
-/
def check_e033b96895f6_2 : Rule := ⟨"本市行政区域内", "公园的规划、建设、保护", (some "和管理")⟩
theorem rule_e033b96895f6_2 (e : Evidence) :
    matched (review check_e033b96895f6_2 e) ↔ (e check_e033b96895f6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e033b96895f6_2).excluded = .no ∧
      ((e check_e033b96895f6_2).primary "公园的规划、建设、保护" = .yes ∨ extensionFact check_e033b96895f6_2 (e check_e033b96895f6_2) = .yes) :=
  review_iff check_e033b96895f6_2 e
example : tests check_e033b96895f6_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第二条（节选）　本市行政区域内的城市管理综合行政执法活动适用本条例。
地域与主事项核对
-/
def check_e0b7f11ad147_2 : Rule := ⟨"本市行政区域内", "的城市管理综合行政执法活动", none⟩
theorem rule_e0b7f11ad147_2 (e : Evidence) :
    matched (review check_e0b7f11ad147_2 e) ↔ (e check_e0b7f11ad147_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e0b7f11ad147_2).excluded = .no ∧
      ((e check_e0b7f11ad147_2).primary "的城市管理综合行政执法活动" = .yes ∨ extensionFact check_e0b7f11ad147_2 (e check_e0b7f11ad147_2) = .yes) :=
  review_iff check_e0b7f11ad147_2 e
example : tests check_e0b7f11ad147_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第二条（节选）　本市行政区域内的大气污染防治及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_2de1d706e95b_2 : Rule := ⟨"本市行政区域内", "的大气污染防治", (some "及其监督管理活动")⟩
theorem rule_2de1d706e95b_2 (e : Evidence) :
    matched (review check_2de1d706e95b_2 e) ↔ (e check_2de1d706e95b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2de1d706e95b_2).excluded = .no ∧
      ((e check_2de1d706e95b_2).primary "的大气污染防治" = .yes ∨ extensionFact check_2de1d706e95b_2 (e check_2de1d706e95b_2) = .yes) :=
  review_iff check_2de1d706e95b_2 e
example : tests check_2de1d706e95b_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第二条（节选）　本市行政区域内的幼儿园（班）、普通中小学、中等职业学校、特殊教育学校（以下简称学校）的安全工作，适用本条例。
地域与主事项核对
-/
def check_fe97ab6ebb28_2 : Rule := ⟨"本市行政区域内", "的幼儿园（班）、普通中小学、中等职业学校、特殊教育学校（以下简称学校）的安全工作", none⟩
theorem rule_fe97ab6ebb28_2 (e : Evidence) :
    matched (review check_fe97ab6ebb28_2 e) ↔ (e check_fe97ab6ebb28_2).withinArea "本市行政区域内" = .yes ∧
      (e check_fe97ab6ebb28_2).excluded = .no ∧
      ((e check_fe97ab6ebb28_2).primary "的幼儿园（班）、普通中小学、中等职业学校、特殊教育学校（以下简称学校）的安全工作" = .yes ∨ extensionFact check_fe97ab6ebb28_2 (e check_fe97ab6ebb28_2) = .yes) :=
  review_iff check_fe97ab6ebb28_2 e
example : tests check_fe97ab6ebb28_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第二条（节选）　本市行政区域内的企业、个体经济组织、民办非企业单位，以及合伙组织、基金会等（以下统称用人单位）和与之形成劳动关系的劳动者，适用本条例。
地域与主事项核对
-/
def check_3aa9a383fe68_2 : Rule := ⟨"本市行政区域内", "的企业、个体经济组织、民办非企业单位，以及合伙组织、基金会等（以下统称用人单位）和与之形成劳动关系的劳动者", none⟩
theorem rule_3aa9a383fe68_2 (e : Evidence) :
    matched (review check_3aa9a383fe68_2 e) ↔ (e check_3aa9a383fe68_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3aa9a383fe68_2).excluded = .no ∧
      ((e check_3aa9a383fe68_2).primary "的企业、个体经济组织、民办非企业单位，以及合伙组织、基金会等（以下统称用人单位）和与之形成劳动关系的劳动者" = .yes ∨ extensionFact check_3aa9a383fe68_2 (e check_3aa9a383fe68_2) = .yes) :=
  review_iff check_3aa9a383fe68_2 e
example : tests check_3aa9a383fe68_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第二条（节选）　本市行政区域内文明行为促进工作适用本条例。
地域与主事项核对
-/
def check_7299504fe63b_2 : Rule := ⟨"本市行政区域内", "文明行为促进工作", none⟩
theorem rule_7299504fe63b_2 (e : Evidence) :
    matched (review check_7299504fe63b_2 e) ↔ (e check_7299504fe63b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7299504fe63b_2).excluded = .no ∧
      ((e check_7299504fe63b_2).primary "文明行为促进工作" = .yes ∨ extensionFact check_7299504fe63b_2 (e check_7299504fe63b_2) = .yes) :=
  review_iff check_7299504fe63b_2 e
example : tests check_7299504fe63b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《昆明市文明观赏红嘴鸥规定》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b81b1fb350069
原文节选
第二条（节选）　本市行政区域内观赏红嘴鸥适用本规定。
地域与主事项核对
-/
def check_a078c1ea6991_2 : Rule := ⟨"本市行政区域内", "观赏红嘴鸥", none⟩
theorem rule_a078c1ea6991_2 (e : Evidence) :
    matched (review check_a078c1ea6991_2 e) ↔ (e check_a078c1ea6991_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a078c1ea6991_2).excluded = .no ∧
      ((e check_a078c1ea6991_2).primary "观赏红嘴鸥" = .yes ∨ extensionFact check_a078c1ea6991_2 (e check_a078c1ea6991_2) = .yes) :=
  review_iff check_a078c1ea6991_2 e
example : tests check_a078c1ea6991_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第二条（节选）　本市行政区域内的文物保护适用本条例。
地域与主事项核对
-/
def check_1205c19a06f3_2 : Rule := ⟨"本市行政区域内", "的文物保护", none⟩
theorem rule_1205c19a06f3_2 (e : Evidence) :
    matched (review check_1205c19a06f3_2 e) ↔ (e check_1205c19a06f3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1205c19a06f3_2).excluded = .no ∧
      ((e check_1205c19a06f3_2).primary "的文物保护" = .yes ∨ extensionFact check_1205c19a06f3_2 (e check_1205c19a06f3_2) = .yes) :=
  review_iff check_1205c19a06f3_2 e
example : tests check_1205c19a06f3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第二条（节选）　本市行政区域内的村民委员会和村民小组的村务公开适用本条例。
地域与主事项核对
-/
def check_b486ba50a4e7_2 : Rule := ⟨"本市行政区域内", "的村民委员会和村民小组的村务公开", none⟩
theorem rule_b486ba50a4e7_2 (e : Evidence) :
    matched (review check_b486ba50a4e7_2 e) ↔ (e check_b486ba50a4e7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b486ba50a4e7_2).excluded = .no ∧
      ((e check_b486ba50a4e7_2).primary "的村民委员会和村民小组的村务公开" = .yes ∨ extensionFact check_b486ba50a4e7_2 (e check_b486ba50a4e7_2) = .yes) :=
  review_iff check_b486ba50a4e7_2 e
example : tests check_b486ba50a4e7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第二条（节选）　本条例适用于本市行政区域内的殡葬活动及其管理。
地域和管理活动扩展核对
-/
def check_966939bbf22f_2 : Rule := ⟨"本市行政区域内", "的殡葬活动", (some "及其管理")⟩
theorem rule_966939bbf22f_2 (e : Evidence) :
    matched (review check_966939bbf22f_2 e) ↔ (e check_966939bbf22f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_966939bbf22f_2).excluded = .no ∧
      ((e check_966939bbf22f_2).primary "的殡葬活动" = .yes ∨ extensionFact check_966939bbf22f_2 (e check_966939bbf22f_2) = .yes) :=
  review_iff check_966939bbf22f_2 e
example : tests check_966939bbf22f_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第二条（节选）　本市行政区域内的物业管理活动及相关的监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_d9b6de488bcc_2 : Rule := ⟨"本市行政区域内", "的物业管理活动", (some "及相关的监督管理")⟩
theorem rule_d9b6de488bcc_2 (e : Evidence) :
    matched (review check_d9b6de488bcc_2 e) ↔ (e check_d9b6de488bcc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d9b6de488bcc_2).excluded = .no ∧
      ((e check_d9b6de488bcc_2).primary "的物业管理活动" = .yes ∨ extensionFact check_d9b6de488bcc_2 (e check_d9b6de488bcc_2) = .yes) :=
  review_iff check_d9b6de488bcc_2 e
example : tests check_d9b6de488bcc_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
