import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第二条（节选）　本办法适用于本市行政区域内的不动产登记以及权籍调查、不动产登记信息查询等相关活动。
地域与主事项核对
-/
def check_7def60b050f4_2 : Rule := ⟨"本市行政区域内", "的不动产登记以及权籍调查、不动产登记信息查询等相关活动", none⟩
theorem rule_7def60b050f4_2 (e : Evidence) :
    matched (review check_7def60b050f4_2 e) ↔ (e check_7def60b050f4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7def60b050f4_2).excluded = .no ∧
      ((e check_7def60b050f4_2).primary "的不动产登记以及权籍调查、不动产登记信息查询等相关活动" = .yes ∨ extensionFact check_7def60b050f4_2 (e check_7def60b050f4_2) = .yes) :=
  review_iff check_7def60b050f4_2 e
example : tests check_7def60b050f4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第二条（节选）　本市行政区域内公共汽车电车规划的编制、服务设施建设维护、运营管理、安全管理等活动适用本条例。
地域与主事项核对
-/
def check_ac70a1a9a5c4_2 : Rule := ⟨"本市行政区域内", "公共汽车电车规划的编制、服务设施建设维护、运营管理、安全管理等活动", none⟩
theorem rule_ac70a1a9a5c4_2 (e : Evidence) :
    matched (review check_ac70a1a9a5c4_2 e) ↔ (e check_ac70a1a9a5c4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ac70a1a9a5c4_2).excluded = .no ∧
      ((e check_ac70a1a9a5c4_2).primary "公共汽车电车规划的编制、服务设施建设维护、运营管理、安全管理等活动" = .yes ∨ extensionFact check_ac70a1a9a5c4_2 (e check_ac70a1a9a5c4_2) = .yes) :=
  review_iff check_ac70a1a9a5c4_2 e
example : tests check_ac70a1a9a5c4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第三条（节选）　在本市行政区域内见义勇为人员的奖励和保护适用本条例。
地域与主事项核对
-/
def check_c3c0c3cf606d_3 : Rule := ⟨"本市行政区域内", "见义勇为人员的奖励和保护", none⟩
theorem rule_c3c0c3cf606d_3 (e : Evidence) :
    matched (review check_c3c0c3cf606d_3 e) ↔ (e check_c3c0c3cf606d_3).withinArea "本市行政区域内" = .yes ∧
      (e check_c3c0c3cf606d_3).excluded = .no ∧
      ((e check_c3c0c3cf606d_3).primary "见义勇为人员的奖励和保护" = .yes ∨ extensionFact check_c3c0c3cf606d_3 (e check_c3c0c3cf606d_3) = .yes) :=
  review_iff check_c3c0c3cf606d_3 e
example : tests check_c3c0c3cf606d_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第二条（节选）　本市行政区域内的机动车排气污染防治适用本规定。
地域与主事项核对
-/
def check_a1515c96c81a_2 : Rule := ⟨"本市行政区域内", "的机动车排气污染防治", none⟩
theorem rule_a1515c96c81a_2 (e : Evidence) :
    matched (review check_a1515c96c81a_2 e) ↔ (e check_a1515c96c81a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a1515c96c81a_2).excluded = .no ∧
      ((e check_a1515c96c81a_2).primary "的机动车排气污染防治" = .yes ∨ extensionFact check_a1515c96c81a_2 (e check_a1515c96c81a_2) = .yes) :=
  review_iff check_a1515c96c81a_2 e
example : tests check_a1515c96c81a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第二条（节选）　本市行政区域内的殡葬活动及其管理适用本规定。
地域和管理活动扩展核对
-/
def check_32b2fa54186e_2 : Rule := ⟨"本市行政区域内", "的殡葬活动", (some "及其管理")⟩
theorem rule_32b2fa54186e_2 (e : Evidence) :
    matched (review check_32b2fa54186e_2 e) ↔ (e check_32b2fa54186e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_32b2fa54186e_2).excluded = .no ∧
      ((e check_32b2fa54186e_2).primary "的殡葬活动" = .yes ∨ extensionFact check_32b2fa54186e_2 (e check_32b2fa54186e_2) = .yes) :=
  review_iff check_32b2fa54186e_2 e
example : tests check_32b2fa54186e_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第二条（节选）　本条例适用于本市行政区域内河道、河涌、湖泊、水库、水塘、水渠等水域的市容环境卫生管理。
地域与主事项核对
-/
def check_d3b001ac09d2_2 : Rule := ⟨"本市行政区域内", "河道、河涌、湖泊、水库、水塘、水渠等水域的市容环境卫生管理", none⟩
theorem rule_d3b001ac09d2_2 (e : Evidence) :
    matched (review check_d3b001ac09d2_2 e) ↔ (e check_d3b001ac09d2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d3b001ac09d2_2).excluded = .no ∧
      ((e check_d3b001ac09d2_2).primary "河道、河涌、湖泊、水库、水塘、水渠等水域的市容环境卫生管理" = .yes ∨ extensionFact check_d3b001ac09d2_2 (e check_d3b001ac09d2_2) = .yes) :=
  review_iff check_d3b001ac09d2_2 e
example : tests check_d3b001ac09d2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第三条（节选）　本市行政区域内的生猪屠宰和生猪产品流通活动及其管理适用本条例。
地域和管理活动扩展核对
-/
def check_03f283a6cda7_3 : Rule := ⟨"本市行政区域内", "的生猪屠宰和生猪产品流通活动", (some "及其管理")⟩
theorem rule_03f283a6cda7_3 (e : Evidence) :
    matched (review check_03f283a6cda7_3 e) ↔ (e check_03f283a6cda7_3).withinArea "本市行政区域内" = .yes ∧
      (e check_03f283a6cda7_3).excluded = .no ∧
      ((e check_03f283a6cda7_3).primary "的生猪屠宰和生猪产品流通活动" = .yes ∨ extensionFact check_03f283a6cda7_3 (e check_03f283a6cda7_3) = .yes) :=
  review_iff check_03f283a6cda7_3 e
example : tests check_03f283a6cda7_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第二条（节选）　本条例适用于本市行政区域内的邮政建设、服务和管理。
地域和管理活动扩展核对
-/
def check_34af9452b85c_2 : Rule := ⟨"本市行政区域内", "的邮政建设、服务", (some "和管理")⟩
theorem rule_34af9452b85c_2 (e : Evidence) :
    matched (review check_34af9452b85c_2 e) ↔ (e check_34af9452b85c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_34af9452b85c_2).excluded = .no ∧
      ((e check_34af9452b85c_2).primary "的邮政建设、服务" = .yes ∨ extensionFact check_34af9452b85c_2 (e check_34af9452b85c_2) = .yes) :=
  review_iff check_34af9452b85c_2 e
example : tests check_34af9452b85c_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第二条（节选）　本规定适用于本市行政区域内餐饮场所的污染防治及相关监督管理活动。
地域和管理活动扩展核对
-/
def check_daa0d0b27457_2 : Rule := ⟨"本市行政区域内", "餐饮场所的污染防治", (some "及相关监督管理活动")⟩
theorem rule_daa0d0b27457_2 (e : Evidence) :
    matched (review check_daa0d0b27457_2 e) ↔ (e check_daa0d0b27457_2).withinArea "本市行政区域内" = .yes ∧
      (e check_daa0d0b27457_2).excluded = .no ∧
      ((e check_daa0d0b27457_2).primary "餐饮场所的污染防治" = .yes ∨ extensionFact check_daa0d0b27457_2 (e check_daa0d0b27457_2) = .yes) :=
  review_iff check_daa0d0b27457_2 e
example : tests check_daa0d0b27457_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
