import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第二条（节选）　本省行政区域内对商品价格行为、服务价格行为的管理和监督适用本条例。
地域与主事项核对
-/
def check_44b241a4025d_2 : Rule := ⟨"本省行政区域内", "对商品价格行为、服务价格行为的管理和监督", none⟩
theorem rule_44b241a4025d_2 (e : Evidence) :
    matched (review check_44b241a4025d_2 e) ↔ (e check_44b241a4025d_2).withinArea "本省行政区域内" = .yes ∧
      (e check_44b241a4025d_2).excluded = .no ∧
      ((e check_44b241a4025d_2).primary "对商品价格行为、服务价格行为的管理和监督" = .yes ∨ extensionFact check_44b241a4025d_2 (e check_44b241a4025d_2) = .yes) :=
  review_iff check_44b241a4025d_2 e
example : tests check_44b241a4025d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第二条（节选）　本省行政区域内家庭教育的实施、指导、服务等活动适用本条例。
地域与主事项核对
-/
def check_1a7c0d9fe3ff_2 : Rule := ⟨"本省行政区域内", "家庭教育的实施、指导、服务等活动", none⟩
theorem rule_1a7c0d9fe3ff_2 (e : Evidence) :
    matched (review check_1a7c0d9fe3ff_2 e) ↔ (e check_1a7c0d9fe3ff_2).withinArea "本省行政区域内" = .yes ∧
      (e check_1a7c0d9fe3ff_2).excluded = .no ∧
      ((e check_1a7c0d9fe3ff_2).primary "家庭教育的实施、指导、服务等活动" = .yes ∨ extensionFact check_1a7c0d9fe3ff_2 (e check_1a7c0d9fe3ff_2) = .yes) :=
  review_iff check_1a7c0d9fe3ff_2 e
example : tests check_1a7c0d9fe3ff_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第一条（节选）　本省行政区域内居民自建房的安全管理适用本规定。
地域与主事项核对
-/
def check_908427f30307_1 : Rule := ⟨"本省行政区域内", "居民自建房的安全管理", none⟩
theorem rule_908427f30307_1 (e : Evidence) :
    matched (review check_908427f30307_1 e) ↔ (e check_908427f30307_1).withinArea "本省行政区域内" = .yes ∧
      (e check_908427f30307_1).excluded = .no ∧
      ((e check_908427f30307_1).primary "居民自建房的安全管理" = .yes ∨ extensionFact check_908427f30307_1 (e check_908427f30307_1) = .yes) :=
  review_iff check_908427f30307_1 e
example : tests check_908427f30307_1 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第二条（节选）　本省行政区域内的工会劳动法律监督适用本条例。
地域与主事项核对
-/
def check_e849a244c811_2 : Rule := ⟨"本省行政区域内", "的工会劳动法律监督", none⟩
theorem rule_e849a244c811_2 (e : Evidence) :
    matched (review check_e849a244c811_2 e) ↔ (e check_e849a244c811_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e849a244c811_2).excluded = .no ∧
      ((e check_e849a244c811_2).primary "的工会劳动法律监督" = .yes ∨ extensionFact check_e849a244c811_2 (e check_e849a244c811_2) = .yes) :=
  review_iff check_e849a244c811_2 e
example : tests check_e849a244c811_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第二条（节选）　本省行政区域内促进开放型经济发展的开放举措、开放平台、开放保障等相关活动适用本条例。
地域与主事项核对
-/
def check_30369ea3c088_2 : Rule := ⟨"本省行政区域内", "促进开放型经济发展的开放举措、开放平台、开放保障等相关活动", none⟩
theorem rule_30369ea3c088_2 (e : Evidence) :
    matched (review check_30369ea3c088_2 e) ↔ (e check_30369ea3c088_2).withinArea "本省行政区域内" = .yes ∧
      (e check_30369ea3c088_2).excluded = .no ∧
      ((e check_30369ea3c088_2).primary "促进开放型经济发展的开放举措、开放平台、开放保障等相关活动" = .yes ∨ extensionFact check_30369ea3c088_2 (e check_30369ea3c088_2) = .yes) :=
  review_iff check_30369ea3c088_2 e
example : tests check_30369ea3c088_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第二条（节选）　本条例适用于本省行政区域内平时的征兵工作。
地域与主事项核对
-/
def check_aee67845f267_2 : Rule := ⟨"本省行政区域内", "平时的征兵工作", none⟩
theorem rule_aee67845f267_2 (e : Evidence) :
    matched (review check_aee67845f267_2 e) ↔ (e check_aee67845f267_2).withinArea "本省行政区域内" = .yes ∧
      (e check_aee67845f267_2).excluded = .no ∧
      ((e check_aee67845f267_2).primary "平时的征兵工作" = .yes ∨ extensionFact check_aee67845f267_2 (e check_aee67845f267_2) = .yes) :=
  review_iff check_aee67845f267_2 e
example : tests check_aee67845f267_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第二条（节选）　在本省行政区域内从事新型墙体材料推广应用及其相关活动，适用本条例。
地域与主事项核对
-/
def check_3c67da2c6372_2 : Rule := ⟨"本省行政区域内", "从事新型墙体材料推广应用及其相关活动", none⟩
theorem rule_3c67da2c6372_2 (e : Evidence) :
    matched (review check_3c67da2c6372_2 e) ↔ (e check_3c67da2c6372_2).withinArea "本省行政区域内" = .yes ∧
      (e check_3c67da2c6372_2).excluded = .no ∧
      ((e check_3c67da2c6372_2).primary "从事新型墙体材料推广应用及其相关活动" = .yes ∨ extensionFact check_3c67da2c6372_2 (e check_3c67da2c6372_2) = .yes) :=
  review_iff check_3c67da2c6372_2 e
example : tests check_3c67da2c6372_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第二条（节选）　在本省行政区域内发生的服务价格行为，适用本条例。
地域与主事项核对
-/
def check_5b96e9738f0e_2 : Rule := ⟨"本省行政区域内", "发生的服务价格行为", none⟩
theorem rule_5b96e9738f0e_2 (e : Evidence) :
    matched (review check_5b96e9738f0e_2 e) ↔ (e check_5b96e9738f0e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5b96e9738f0e_2).excluded = .no ∧
      ((e check_5b96e9738f0e_2).primary "发生的服务价格行为" = .yes ∨ extensionFact check_5b96e9738f0e_2 (e check_5b96e9738f0e_2) = .yes) :=
  review_iff check_5b96e9738f0e_2 e
example : tests check_5b96e9738f0e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第二条（节选）　本省行政区域内关于洞庭湖保护的规划与管控、污染防治、生态保护与修复、绿色发展等相关活动，适用本条例。
地域与主事项核对
-/
def check_d5d34d1941fb_2 : Rule := ⟨"本省行政区域内", "关于洞庭湖保护的规划与管控、污染防治、生态保护与修复、绿色发展等相关活动", none⟩
theorem rule_d5d34d1941fb_2 (e : Evidence) :
    matched (review check_d5d34d1941fb_2 e) ↔ (e check_d5d34d1941fb_2).withinArea "本省行政区域内" = .yes ∧
      (e check_d5d34d1941fb_2).excluded = .no ∧
      ((e check_d5d34d1941fb_2).primary "关于洞庭湖保护的规划与管控、污染防治、生态保护与修复、绿色发展等相关活动" = .yes ∨ extensionFact check_d5d34d1941fb_2 (e check_d5d34d1941fb_2) = .yes) :=
  review_iff check_d5d34d1941fb_2 e
example : tests check_d5d34d1941fb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第二条（节选）　本省行政区域内红色资源的调查认定、保护管理、传承利用等活动，适用本条例。
地域与主事项核对
-/
def check_01b09441d620_2 : Rule := ⟨"本省行政区域内", "红色资源的调查认定、保护管理、传承利用等活动", none⟩
theorem rule_01b09441d620_2 (e : Evidence) :
    matched (review check_01b09441d620_2 e) ↔ (e check_01b09441d620_2).withinArea "本省行政区域内" = .yes ∧
      (e check_01b09441d620_2).excluded = .no ∧
      ((e check_01b09441d620_2).primary "红色资源的调查认定、保护管理、传承利用等活动" = .yes ∨ extensionFact check_01b09441d620_2 (e check_01b09441d620_2) = .yes) :=
  review_iff check_01b09441d620_2 e
example : tests check_01b09441d620_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第二条（节选）　在本省行政区域内开展行政执法监督工作，适用本条例。
地域与主事项核对
-/
def check_2212b37bff8f_2 : Rule := ⟨"本省行政区域内", "开展行政执法监督工作", none⟩
theorem rule_2212b37bff8f_2 (e : Evidence) :
    matched (review check_2212b37bff8f_2 e) ↔ (e check_2212b37bff8f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2212b37bff8f_2).excluded = .no ∧
      ((e check_2212b37bff8f_2).primary "开展行政执法监督工作" = .yes ∨ extensionFact check_2212b37bff8f_2 (e check_2212b37bff8f_2) = .yes) :=
  review_iff check_2212b37bff8f_2 e
example : tests check_2212b37bff8f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第二条（节选）　本省行政区域内县级以上人民代表大会常务委员会（以下简称人大常委会）进行规范性文件备案审查，适用本条例。
地域与主事项核对
-/
def check_2c926628545b_2 : Rule := ⟨"本省行政区域内", "县级以上人民代表大会常务委员会（以下简称人大常委会）进行规范性文件备案审查", none⟩
theorem rule_2c926628545b_2 (e : Evidence) :
    matched (review check_2c926628545b_2 e) ↔ (e check_2c926628545b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2c926628545b_2).excluded = .no ∧
      ((e check_2c926628545b_2).primary "县级以上人民代表大会常务委员会（以下简称人大常委会）进行规范性文件备案审查" = .yes ∨ extensionFact check_2c926628545b_2 (e check_2c926628545b_2) = .yes) :=
  review_iff check_2c926628545b_2 e
example : tests check_2c926628545b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第二条（节选）　本省行政区域内饮用水水源保护及管理适用本条例。
地域和管理活动扩展核对
-/
def check_f37370784f9c_2 : Rule := ⟨"本省行政区域内", "饮用水水源保护", (some "及管理")⟩
theorem rule_f37370784f9c_2 (e : Evidence) :
    matched (review check_f37370784f9c_2 e) ↔ (e check_f37370784f9c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f37370784f9c_2).excluded = .no ∧
      ((e check_f37370784f9c_2).primary "饮用水水源保护" = .yes ∨ extensionFact check_f37370784f9c_2 (e check_f37370784f9c_2) = .yes) :=
  review_iff check_f37370784f9c_2 e
example : tests check_f37370784f9c_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
