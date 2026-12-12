import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第二条（节选）　本省行政区域内科技成果转化及其有关活动，适用本条例。
地域与主事项核对
-/
def check_063ba18f75c9_2 : Rule := ⟨"本省行政区域内", "科技成果转化及其有关活动", none⟩
theorem rule_063ba18f75c9_2 (e : Evidence) :
    matched (review check_063ba18f75c9_2 e) ↔ (e check_063ba18f75c9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_063ba18f75c9_2).excluded = .no ∧
      ((e check_063ba18f75c9_2).primary "科技成果转化及其有关活动" = .yes ∨ extensionFact check_063ba18f75c9_2 (e check_063ba18f75c9_2) = .yes) :=
  review_iff check_063ba18f75c9_2 e
example : tests check_063ba18f75c9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第二条（节选）　本省行政区域内的全民健身活动及其管理适用本条例。
地域和管理活动扩展核对
-/
def check_f94b97ff836f_2 : Rule := ⟨"本省行政区域内", "的全民健身活动", (some "及其管理")⟩
theorem rule_f94b97ff836f_2 (e : Evidence) :
    matched (review check_f94b97ff836f_2 e) ↔ (e check_f94b97ff836f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f94b97ff836f_2).excluded = .no ∧
      ((e check_f94b97ff836f_2).primary "的全民健身活动" = .yes ∨ extensionFact check_f94b97ff836f_2 (e check_f94b97ff836f_2) = .yes) :=
  review_iff check_f94b97ff836f_2 e
example : tests check_f94b97ff836f_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第二条（节选）　本省行政区域内公共文化服务及其保障活动适用本条例。
地域与主事项核对
-/
def check_e2cb45fe740c_2 : Rule := ⟨"本省行政区域内", "公共文化服务及其保障活动", none⟩
theorem rule_e2cb45fe740c_2 (e : Evidence) :
    matched (review check_e2cb45fe740c_2 e) ↔ (e check_e2cb45fe740c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e2cb45fe740c_2).excluded = .no ∧
      ((e check_e2cb45fe740c_2).primary "公共文化服务及其保障活动" = .yes ∨ extensionFact check_e2cb45fe740c_2 (e check_e2cb45fe740c_2) = .yes) :=
  review_iff check_e2cb45fe740c_2 e
example : tests check_e2cb45fe740c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第二条（节选）　在本省行政区域内的企业、个体经济组织（以下统称用人单位）和与之形成劳动关系的劳动者，以及职业介绍、职业培训机构（以下简称中介服务机构）的劳动监察，适用本条例。
地域与主事项核对
-/
def check_3721f41a2614_2 : Rule := ⟨"本省行政区域内", "的企业、个体经济组织（以下统称用人单位）和与之形成劳动关系的劳动者，以及职业介绍、职业培训机构（以下简称中介服务机构）的劳动监察", none⟩
theorem rule_3721f41a2614_2 (e : Evidence) :
    matched (review check_3721f41a2614_2 e) ↔ (e check_3721f41a2614_2).withinArea "本省行政区域内" = .yes ∧
      (e check_3721f41a2614_2).excluded = .no ∧
      ((e check_3721f41a2614_2).primary "的企业、个体经济组织（以下统称用人单位）和与之形成劳动关系的劳动者，以及职业介绍、职业培训机构（以下简称中介服务机构）的劳动监察" = .yes ∨ extensionFact check_3721f41a2614_2 (e check_3721f41a2614_2) = .yes) :=
  review_iff check_3721f41a2614_2 e
example : tests check_3721f41a2614_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第二条（节选）　在本省行政区域内从事古茶树保护、管理、研究和利用等活动，适用本条例。
地域与主事项核对
-/
def check_7728ff36266a_2 : Rule := ⟨"本省行政区域内", "从事古茶树保护、管理、研究和利用等活动", none⟩
theorem rule_7728ff36266a_2 (e : Evidence) :
    matched (review check_7728ff36266a_2 e) ↔ (e check_7728ff36266a_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7728ff36266a_2).excluded = .no ∧
      ((e check_7728ff36266a_2).primary "从事古茶树保护、管理、研究和利用等活动" = .yes ∨ extensionFact check_7728ff36266a_2 (e check_7728ff36266a_2) = .yes) :=
  review_iff check_7728ff36266a_2 e
example : tests check_7728ff36266a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第三条（节选）　本省行政区域内的外来投资活动适用本条例。
地域与主事项核对
-/
def check_29ddc9b31494_3 : Rule := ⟨"本省行政区域内", "的外来投资活动", none⟩
theorem rule_29ddc9b31494_3 (e : Evidence) :
    matched (review check_29ddc9b31494_3 e) ↔ (e check_29ddc9b31494_3).withinArea "本省行政区域内" = .yes ∧
      (e check_29ddc9b31494_3).excluded = .no ∧
      ((e check_29ddc9b31494_3).primary "的外来投资活动" = .yes ∨ extensionFact check_29ddc9b31494_3 (e check_29ddc9b31494_3) = .yes) :=
  review_iff check_29ddc9b31494_3 e
example : tests check_29ddc9b31494_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第二条（节选）　本省行政区域内的大气污染防治及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_7174976d2d29_2 : Rule := ⟨"本省行政区域内", "的大气污染防治", (some "及其监督管理活动")⟩
theorem rule_7174976d2d29_2 (e : Evidence) :
    matched (review check_7174976d2d29_2 e) ↔ (e check_7174976d2d29_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7174976d2d29_2).excluded = .no ∧
      ((e check_7174976d2d29_2).primary "的大气污染防治" = .yes ∨ extensionFact check_7174976d2d29_2 (e check_7174976d2d29_2) = .yes) :=
  review_iff check_7174976d2d29_2 e
example : tests check_7174976d2d29_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第二条（节选）　在本省行政区域内从事建设工程勘察、设计活动及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_15849bb47fa9_2 : Rule := ⟨"本省行政区域内", "从事建设工程勘察、设计活动", (some "及其监督管理")⟩
theorem rule_15849bb47fa9_2 (e : Evidence) :
    matched (review check_15849bb47fa9_2 e) ↔ (e check_15849bb47fa9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_15849bb47fa9_2).excluded = .no ∧
      ((e check_15849bb47fa9_2).primary "从事建设工程勘察、设计活动" = .yes ∨ extensionFact check_15849bb47fa9_2 (e check_15849bb47fa9_2) = .yes) :=
  review_iff check_15849bb47fa9_2 e
example : tests check_15849bb47fa9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第二条（节选）　本省行政区域内的建设工程造价活动，适用本条例。
地域与主事项核对
-/
def check_1822cd00a144_2 : Rule := ⟨"本省行政区域内", "的建设工程造价活动", none⟩
theorem rule_1822cd00a144_2 (e : Evidence) :
    matched (review check_1822cd00a144_2 e) ↔ (e check_1822cd00a144_2).withinArea "本省行政区域内" = .yes ∧
      (e check_1822cd00a144_2).excluded = .no ∧
      ((e check_1822cd00a144_2).primary "的建设工程造价活动" = .yes ∨ extensionFact check_1822cd00a144_2 (e check_1822cd00a144_2) = .yes) :=
  review_iff check_1822cd00a144_2 e
example : tests check_1822cd00a144_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第二条（节选）　本省行政区域内的征兵工作适用本条例。
地域与主事项核对
-/
def check_4cf538d97d2c_2 : Rule := ⟨"本省行政区域内", "的征兵工作", none⟩
theorem rule_4cf538d97d2c_2 (e : Evidence) :
    matched (review check_4cf538d97d2c_2 e) ↔ (e check_4cf538d97d2c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_4cf538d97d2c_2).excluded = .no ∧
      ((e check_4cf538d97d2c_2).primary "的征兵工作" = .yes ∨ extensionFact check_4cf538d97d2c_2 (e check_4cf538d97d2c_2) = .yes) :=
  review_iff check_4cf538d97d2c_2 e
example : tests check_4cf538d97d2c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第二条（节选）　在本省行政区域内从事抗旱活动适用本条例。
地域与主事项核对
-/
def check_a6530fa5b52f_2 : Rule := ⟨"本省行政区域内", "从事抗旱活动", none⟩
theorem rule_a6530fa5b52f_2 (e : Evidence) :
    matched (review check_a6530fa5b52f_2 e) ↔ (e check_a6530fa5b52f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a6530fa5b52f_2).excluded = .no ∧
      ((e check_a6530fa5b52f_2).primary "从事抗旱活动" = .yes ∨ extensionFact check_a6530fa5b52f_2 (e check_a6530fa5b52f_2) = .yes) :=
  review_iff check_a6530fa5b52f_2 e
example : tests check_a6530fa5b52f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第二条（节选）　本省行政区域内的殡葬活动及其管理适用本条例。
地域和管理活动扩展核对
-/
def check_4491ad461c80_2 : Rule := ⟨"本省行政区域内", "的殡葬活动", (some "及其管理")⟩
theorem rule_4491ad461c80_2 (e : Evidence) :
    matched (review check_4491ad461c80_2 e) ↔ (e check_4491ad461c80_2).withinArea "本省行政区域内" = .yes ∧
      (e check_4491ad461c80_2).excluded = .no ∧
      ((e check_4491ad461c80_2).primary "的殡葬活动" = .yes ∨ extensionFact check_4491ad461c80_2 (e check_4491ad461c80_2) = .yes) :=
  review_iff check_4491ad461c80_2 e
example : tests check_4491ad461c80_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第二条（节选）　本省行政区域内水利工程的运行、维护、监管和保护适用本条例。
地域与主事项核对
-/
def check_9b95c1a0a03f_2 : Rule := ⟨"本省行政区域内", "水利工程的运行、维护、监管和保护", none⟩
theorem rule_9b95c1a0a03f_2 (e : Evidence) :
    matched (review check_9b95c1a0a03f_2 e) ↔ (e check_9b95c1a0a03f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_9b95c1a0a03f_2).excluded = .no ∧
      ((e check_9b95c1a0a03f_2).primary "水利工程的运行、维护、监管和保护" = .yes ∨ extensionFact check_9b95c1a0a03f_2 (e check_9b95c1a0a03f_2) = .yes) :=
  review_iff check_9b95c1a0a03f_2 e
example : tests check_9b95c1a0a03f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第二条（节选）　本省行政区域内的法律援助工作，适用本条例。
地域与主事项核对
-/
def check_88ed7bdd31cf_2 : Rule := ⟨"本省行政区域内", "的法律援助工作", none⟩
theorem rule_88ed7bdd31cf_2 (e : Evidence) :
    matched (review check_88ed7bdd31cf_2 e) ↔ (e check_88ed7bdd31cf_2).withinArea "本省行政区域内" = .yes ∧
      (e check_88ed7bdd31cf_2).excluded = .no ∧
      ((e check_88ed7bdd31cf_2).primary "的法律援助工作" = .yes ∨ extensionFact check_88ed7bdd31cf_2 (e check_88ed7bdd31cf_2) = .yes) :=
  review_iff check_88ed7bdd31cf_2 e
example : tests check_88ed7bdd31cf_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第二条（节选）　本省行政区域内牛栏江流域水资源的保护、开发利用、水污染防治和牛栏江滇池补水工程设施（以下简称补水工程设施）的保护管理适用本条例。
地域与主事项核对
-/
def check_2acda9c27ecf_2 : Rule := ⟨"本省行政区域内", "牛栏江流域水资源的保护、开发利用、水污染防治和牛栏江滇池补水工程设施（以下简称补水工程设施）的保护管理", none⟩
theorem rule_2acda9c27ecf_2 (e : Evidence) :
    matched (review check_2acda9c27ecf_2 e) ↔ (e check_2acda9c27ecf_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2acda9c27ecf_2).excluded = .no ∧
      ((e check_2acda9c27ecf_2).primary "牛栏江流域水资源的保护、开发利用、水污染防治和牛栏江滇池补水工程设施（以下简称补水工程设施）的保护管理" = .yes ∨ extensionFact check_2acda9c27ecf_2 (e check_2acda9c27ecf_2) = .yes) :=
  review_iff check_2acda9c27ecf_2 e
example : tests check_2acda9c27ecf_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第二条（节选）　本省行政区域内电力设施的保护适用本条例。
地域与主事项核对
-/
def check_b5cedd6ce132_2 : Rule := ⟨"本省行政区域内", "电力设施的保护", none⟩
theorem rule_b5cedd6ce132_2 (e : Evidence) :
    matched (review check_b5cedd6ce132_2 e) ↔ (e check_b5cedd6ce132_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b5cedd6ce132_2).excluded = .no ∧
      ((e check_b5cedd6ce132_2).primary "电力设施的保护" = .yes ∨ extensionFact check_b5cedd6ce132_2 (e check_b5cedd6ce132_2) = .yes) :=
  review_iff check_b5cedd6ce132_2 e
example : tests check_b5cedd6ce132_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第二条（节选）　本条例适用于本省行政区域内的各级各类职业学校教育和各种形式的职业培训。
地域与主事项核对
-/
def check_89cfef37425b_2 : Rule := ⟨"本省行政区域内", "的各级各类职业学校教育和各种形式的职业培训", none⟩
theorem rule_89cfef37425b_2 (e : Evidence) :
    matched (review check_89cfef37425b_2 e) ↔ (e check_89cfef37425b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_89cfef37425b_2).excluded = .no ∧
      ((e check_89cfef37425b_2).primary "的各级各类职业学校教育和各种形式的职业培训" = .yes ∨ extensionFact check_89cfef37425b_2 (e check_89cfef37425b_2) = .yes) :=
  review_iff check_89cfef37425b_2 e
example : tests check_89cfef37425b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第二条（节选）　本省行政区域内国界管理、出境入境管理、进出边境地区管理以及保障服务适用本条例。
地域与主事项核对
-/
def check_7c834a18e29e_2 : Rule := ⟨"本省行政区域内", "国界管理、出境入境管理、进出边境地区管理以及保障服务", none⟩
theorem rule_7c834a18e29e_2 (e : Evidence) :
    matched (review check_7c834a18e29e_2 e) ↔ (e check_7c834a18e29e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7c834a18e29e_2).excluded = .no ∧
      ((e check_7c834a18e29e_2).primary "国界管理、出境入境管理、进出边境地区管理以及保障服务" = .yes ∨ extensionFact check_7c834a18e29e_2 (e check_7c834a18e29e_2) = .yes) :=
  review_iff check_7c834a18e29e_2 e
example : tests check_7c834a18e29e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
