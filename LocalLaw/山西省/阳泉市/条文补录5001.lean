import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第二条（节选）　本市行政区域内的住宅专项维修资金的交存、管理、使用和监督，适用本办法。
地域与主事项核对
-/
def check_28d1f0f418bf_2 : Rule := ⟨"本市行政区域内", "的住宅专项维修资金的交存、管理、使用和监督", none⟩
theorem rule_28d1f0f418bf_2 (e : Evidence) :
    matched (review check_28d1f0f418bf_2 e) ↔ (e check_28d1f0f418bf_2).withinArea "本市行政区域内" = .yes ∧
      (e check_28d1f0f418bf_2).excluded = .no ∧
      ((e check_28d1f0f418bf_2).primary "的住宅专项维修资金的交存、管理、使用和监督" = .yes ∨ extensionFact check_28d1f0f418bf_2 (e check_28d1f0f418bf_2) = .yes) :=
  review_iff check_28d1f0f418bf_2 e
example : tests check_28d1f0f418bf_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第二条（节选）　本市行政区域内富硒农业的生产、加工、经营、管理、服务等活动适用本条例。
地域与主事项核对
-/
def check_ae9c86965c4f_2 : Rule := ⟨"本市行政区域内", "富硒农业的生产、加工、经营、管理、服务等活动", none⟩
theorem rule_ae9c86965c4f_2 (e : Evidence) :
    matched (review check_ae9c86965c4f_2 e) ↔ (e check_ae9c86965c4f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ae9c86965c4f_2).excluded = .no ∧
      ((e check_ae9c86965c4f_2).primary "富硒农业的生产、加工、经营、管理、服务等活动" = .yes ∨ extensionFact check_ae9c86965c4f_2 (e check_ae9c86965c4f_2) = .yes) :=
  review_iff check_ae9c86965c4f_2 e
example : tests check_ae9c86965c4f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第二条（节选）　本市行政区域内智能网联汽车道路测试、示范应用和示范运营等相关活动以及监督管理，适用本办法。
地域和管理活动扩展核对
-/
def check_682d85304e29_2 : Rule := ⟨"本市行政区域内", "智能网联汽车道路测试、示范应用和示范运营等相关活动", (some "以及监督管理")⟩
theorem rule_682d85304e29_2 (e : Evidence) :
    matched (review check_682d85304e29_2 e) ↔ (e check_682d85304e29_2).withinArea "本市行政区域内" = .yes ∧
      (e check_682d85304e29_2).excluded = .no ∧
      ((e check_682d85304e29_2).primary "智能网联汽车道路测试、示范应用和示范运营等相关活动" = .yes ∨ extensionFact check_682d85304e29_2 (e check_682d85304e29_2) = .yes) :=
  review_iff check_682d85304e29_2 e
example : tests check_682d85304e29_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第二条（节选）　本市行政区域内机动车和非道路移动机械排放污染防治适用本条例。
地域与主事项核对
-/
def check_206f65518703_2 : Rule := ⟨"本市行政区域内", "机动车和非道路移动机械排放污染防治", none⟩
theorem rule_206f65518703_2 (e : Evidence) :
    matched (review check_206f65518703_2 e) ↔ (e check_206f65518703_2).withinArea "本市行政区域内" = .yes ∧
      (e check_206f65518703_2).excluded = .no ∧
      ((e check_206f65518703_2).primary "机动车和非道路移动机械排放污染防治" = .yes ∨ extensionFact check_206f65518703_2 (e check_206f65518703_2) = .yes) :=
  review_iff check_206f65518703_2 e
example : tests check_206f65518703_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第二条（节选）　本市行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急救援、安全评估、监督管理等活动适用本条例。
地域与主事项核对
-/
def check_5b0652b90ba5_2 : Rule := ⟨"本市行政区域内", "电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急救援、安全评估、监督管理等活动", none⟩
theorem rule_5b0652b90ba5_2 (e : Evidence) :
    matched (review check_5b0652b90ba5_2 e) ↔ (e check_5b0652b90ba5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5b0652b90ba5_2).excluded = .no ∧
      ((e check_5b0652b90ba5_2).primary "电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急救援、安全评估、监督管理等活动" = .yes ∨ extensionFact check_5b0652b90ba5_2 (e check_5b0652b90ba5_2) = .yes) :=
  review_iff check_5b0652b90ba5_2 e
example : tests check_5b0652b90ba5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第二条（节选）　本市行政区域内红色文化资源的保护和传承适用本条例。
地域与主事项核对
-/
def check_c71f2b232db9_2 : Rule := ⟨"本市行政区域内", "红色文化资源的保护和传承", none⟩
theorem rule_c71f2b232db9_2 (e : Evidence) :
    matched (review check_c71f2b232db9_2 e) ↔ (e check_c71f2b232db9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c71f2b232db9_2).excluded = .no ∧
      ((e check_c71f2b232db9_2).primary "红色文化资源的保护和传承" = .yes ∨ extensionFact check_c71f2b232db9_2 (e check_c71f2b232db9_2) = .yes) :=
  review_iff check_c71f2b232db9_2 e
example : tests check_c71f2b232db9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
