import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第二条（节选）　本市行政区域内的体育经营活动及其管理适用本条例。
地域和管理活动扩展核对
-/
def check_94c101192deb_2 : Rule := ⟨"本市行政区域内", "的体育经营活动", (some "及其管理")⟩
theorem rule_94c101192deb_2 (e : Evidence) :
    matched (review check_94c101192deb_2 e) ↔ (e check_94c101192deb_2).withinArea "本市行政区域内" = .yes ∧
      (e check_94c101192deb_2).excluded = .no ∧
      ((e check_94c101192deb_2).primary "的体育经营活动" = .yes ∨ extensionFact check_94c101192deb_2 (e check_94c101192deb_2) = .yes) :=
  review_iff check_94c101192deb_2 e
example : tests check_94c101192deb_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第二条（节选）　本市行政区域内历史文化名城的保护、利用和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_2028b2c6187d_2 : Rule := ⟨"本市行政区域内", "历史文化名城的保护、利用", (some "和管理")⟩
theorem rule_2028b2c6187d_2 (e : Evidence) :
    matched (review check_2028b2c6187d_2 e) ↔ (e check_2028b2c6187d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2028b2c6187d_2).excluded = .no ∧
      ((e check_2028b2c6187d_2).primary "历史文化名城的保护、利用" = .yes ∨ extensionFact check_2028b2c6187d_2 (e check_2028b2c6187d_2) = .yes) :=
  review_iff check_2028b2c6187d_2 e
example : tests check_2028b2c6187d_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第二条（节选）　本市行政区域内的基层社会治理适用本条例。
地域与主事项核对
-/
def check_39094a5725f9_2 : Rule := ⟨"本市行政区域内", "的基层社会治理", none⟩
theorem rule_39094a5725f9_2 (e : Evidence) :
    matched (review check_39094a5725f9_2 e) ↔ (e check_39094a5725f9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_39094a5725f9_2).excluded = .no ∧
      ((e check_39094a5725f9_2).primary "的基层社会治理" = .yes ∨ extensionFact check_39094a5725f9_2 (e check_39094a5725f9_2) = .yes) :=
  review_iff check_39094a5725f9_2 e
example : tests check_39094a5725f9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第二条（节选）　本市行政区域内控制吸烟工作适用本条例。
地域与主事项核对
-/
def check_5201e509f8de_2 : Rule := ⟨"本市行政区域内", "控制吸烟工作", none⟩
theorem rule_5201e509f8de_2 (e : Evidence) :
    matched (review check_5201e509f8de_2 e) ↔ (e check_5201e509f8de_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5201e509f8de_2).excluded = .no ∧
      ((e check_5201e509f8de_2).primary "控制吸烟工作" = .yes ∨ extensionFact check_5201e509f8de_2 (e check_5201e509f8de_2) = .yes) :=
  review_iff check_5201e509f8de_2 e
example : tests check_5201e509f8de_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第二条（节选）　本市行政区域内的气象灾害防御活动适用本条例。
地域与主事项核对
-/
def check_d349e684a890_2 : Rule := ⟨"本市行政区域内", "的气象灾害防御活动", none⟩
theorem rule_d349e684a890_2 (e : Evidence) :
    matched (review check_d349e684a890_2 e) ↔ (e check_d349e684a890_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d349e684a890_2).excluded = .no ∧
      ((e check_d349e684a890_2).primary "的气象灾害防御活动" = .yes ∨ extensionFact check_d349e684a890_2 (e check_d349e684a890_2) = .yes) :=
  review_iff check_d349e684a890_2 e
example : tests check_d349e684a890_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第二条（节选）　本市行政区域内的物业管理及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_588eaf6617b7_2 : Rule := ⟨"本市行政区域内", "的物业管理", (some "及其监督管理活动")⟩
theorem rule_588eaf6617b7_2 (e : Evidence) :
    matched (review check_588eaf6617b7_2 e) ↔ (e check_588eaf6617b7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_588eaf6617b7_2).excluded = .no ∧
      ((e check_588eaf6617b7_2).primary "的物业管理" = .yes ∨ extensionFact check_588eaf6617b7_2 (e check_588eaf6617b7_2) = .yes) :=
  review_iff check_588eaf6617b7_2 e
example : tests check_588eaf6617b7_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第二条（节选）　本市行政区域内的环境保护及其相关监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_320925f3caed_2 : Rule := ⟨"本市行政区域内", "的环境保护", (some "及其相关监督管理活动")⟩
theorem rule_320925f3caed_2 (e : Evidence) :
    matched (review check_320925f3caed_2 e) ↔ (e check_320925f3caed_2).withinArea "本市行政区域内" = .yes ∧
      (e check_320925f3caed_2).excluded = .no ∧
      ((e check_320925f3caed_2).primary "的环境保护" = .yes ∨ extensionFact check_320925f3caed_2 (e check_320925f3caed_2) = .yes) :=
  review_iff check_320925f3caed_2 e
example : tests check_320925f3caed_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第二条（节选）　本市行政区域内畜禽养殖场、养殖小区、养殖专业户、养殖散户的养殖污染防治适用本条例。
地域与主事项核对
-/
def check_2ee7efad73e6_2 : Rule := ⟨"本市行政区域内", "畜禽养殖场、养殖小区、养殖专业户、养殖散户的养殖污染防治", none⟩
theorem rule_2ee7efad73e6_2 (e : Evidence) :
    matched (review check_2ee7efad73e6_2 e) ↔ (e check_2ee7efad73e6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2ee7efad73e6_2).excluded = .no ∧
      ((e check_2ee7efad73e6_2).primary "畜禽养殖场、养殖小区、养殖专业户、养殖散户的养殖污染防治" = .yes ∨ extensionFact check_2ee7efad73e6_2 (e check_2ee7efad73e6_2) = .yes) :=
  review_iff check_2ee7efad73e6_2 e
example : tests check_2ee7efad73e6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第二条（节选）　本市行政区域内的经营主体服务相关工作，适用本条例。
地域与主事项核对
-/
def check_7ac28435bc4a_2 : Rule := ⟨"本市行政区域内", "的经营主体服务相关工作", none⟩
theorem rule_7ac28435bc4a_2 (e : Evidence) :
    matched (review check_7ac28435bc4a_2 e) ↔ (e check_7ac28435bc4a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7ac28435bc4a_2).excluded = .no ∧
      ((e check_7ac28435bc4a_2).primary "的经营主体服务相关工作" = .yes ∨ extensionFact check_7ac28435bc4a_2 (e check_7ac28435bc4a_2) = .yes) :=
  review_iff check_7ac28435bc4a_2 e
example : tests check_7ac28435bc4a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第二条（节选）　本市行政区域内通信基础设施的规划建设、安全保护及其监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_b27b22a96bca_2 : Rule := ⟨"本市行政区域内", "通信基础设施的规划建设、安全保护及其监督管理等活动", none⟩
theorem rule_b27b22a96bca_2 (e : Evidence) :
    matched (review check_b27b22a96bca_2 e) ↔ (e check_b27b22a96bca_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b27b22a96bca_2).excluded = .no ∧
      ((e check_b27b22a96bca_2).primary "通信基础设施的规划建设、安全保护及其监督管理等活动" = .yes ∨ extensionFact check_b27b22a96bca_2 (e check_b27b22a96bca_2) = .yes) :=
  review_iff check_b27b22a96bca_2 e
example : tests check_b27b22a96bca_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
