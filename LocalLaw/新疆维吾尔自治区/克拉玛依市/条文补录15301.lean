import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第十六条（节选）　城市绿化应当选用适宜本地生长条件的树木花草。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf6d1108ee5d_16 : Rule :=
  ⟨"城市绿化", "本分句依上下文确定的适用主体", "", "选用适宜本地生长条件的树木花草", .duty⟩
theorem rule_bf6d1108ee5d_16 (e : Evidence) :
    review check_bf6d1108ee5d_16 e = outcome check_bf6d1108ee5d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf6d1108ee5d_16.context = .yes ∧ e.party check_bf6d1108ee5d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf6d1108ee5d_16.action = .yes ∧ qualification check_bf6d1108ee5d_16 e = .yes :=
  review_iff check_bf6d1108ee5d_16 e
example : tests check_bf6d1108ee5d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第八条（节选）　新建、改建、扩建城市道路，应当优化交叉路口、非机动车道、人行道、行人过街设施和无障碍设施、居民小区出入口等规划设计，并征求公安机关交通管理部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d722b24661b9_8 : Rule :=
  ⟨"新建、改建、扩建城市道路，", "本分句依上下文确定的适用主体", "", "优化交叉路口、非机动车道、人行道、行人过街设施和无障碍设施、居民小区出入口等规划设计，并征求公安机关交通管理部门的意见", .duty⟩
theorem rule_d722b24661b9_8 (e : Evidence) :
    review check_d722b24661b9_8 e = outcome check_d722b24661b9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d722b24661b9_8.context = .yes ∧ e.party check_d722b24661b9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d722b24661b9_8.action = .yes ∧ qualification check_d722b24661b9_8 e = .yes :=
  review_iff check_d722b24661b9_8 e
example : tests check_d722b24661b9_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第二十条（节选）　物业服务企业、居民委员会应当维护居民小区交通秩序，及时劝阻、制止占用消防通道以及在公共区域违规停放机动车、非机动车的行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d722b24661b9_20 : Rule :=
  ⟨"物业服务企业、居民委员会", "物业服务企业、居民委员会", "", "维护居民小区交通秩序，及时劝阻、制止占用消防通道以及在公共区域违规停放机动车、非机动车的行为", .duty⟩
theorem rule_d722b24661b9_20 (e : Evidence) :
    review check_d722b24661b9_20 e = outcome check_d722b24661b9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d722b24661b9_20.context = .yes ∧ e.party check_d722b24661b9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d722b24661b9_20.action = .yes ∧ qualification check_d722b24661b9_20 e = .yes :=
  review_iff check_d722b24661b9_20 e
example : tests check_d722b24661b9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第十七条（节选）　垃圾处理厂、垃圾中转站、污水处理厂、污水泵站等，应当按照规定设置合理的防护距离，安装净化装置或者采取其他措施防止恶臭气体排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3d6930a6fa9_17 : Rule :=
  ⟨"垃圾处理厂、垃圾中转站、污水处理厂、污水泵站等，", "本分句依上下文确定的适用主体", "", "按照规定设置合理的防护距离，安装净化装置或者采取其他措施防止恶臭气体排放", .duty⟩
theorem rule_d3d6930a6fa9_17 (e : Evidence) :
    review check_d3d6930a6fa9_17 e = outcome check_d3d6930a6fa9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3d6930a6fa9_17.context = .yes ∧ e.party check_d3d6930a6fa9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3d6930a6fa9_17.action = .yes ∧ qualification check_d3d6930a6fa9_17 e = .yes :=
  review_iff check_d3d6930a6fa9_17 e
example : tests check_d3d6930a6fa9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第九条（节选）　数字基础设施应当与铁路、公路、桥梁、地下综合管廊、机场、车站、智慧杆塔等基础设施以及相关配套设施同步规划、协商共建、资源共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c48229f8231_9 : Rule :=
  ⟨"数字基础设施", "数字基础设施", "", "与铁路、公路、桥梁、地下综合管廊、机场、车站、智慧杆塔等基础设施以及相关配套设施同步规划、协商共建、资源共享", .duty⟩
theorem rule_5c48229f8231_9 (e : Evidence) :
    review check_5c48229f8231_9 e = outcome check_5c48229f8231_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c48229f8231_9.context = .yes ∧ e.party check_5c48229f8231_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c48229f8231_9.action = .yes ∧ qualification check_5c48229f8231_9 e = .yes :=
  review_iff check_5c48229f8231_9 e
example : tests check_5c48229f8231_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第二十九条（节选）　市、区人民政府应当完善智慧城市人才队伍建设长效机制，将人才发现、引进、培养、使用、评价、激励等措施纳入全市人才政策体系，在住房保障、医疗保障、子女教育等方面提供优先支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c48229f8231_29 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "完善智慧城市人才队伍建设长效机制，将人才发现、引进、培养、使用、评价、激励等措施纳入全市人才政策体系，在住房保障、医疗保障、子女教育等方面提供优先支持", .duty⟩
theorem rule_5c48229f8231_29 (e : Evidence) :
    review check_5c48229f8231_29 e = outcome check_5c48229f8231_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c48229f8231_29.context = .yes ∧ e.party check_5c48229f8231_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c48229f8231_29.action = .yes ∧ qualification check_5c48229f8231_29 e = .yes :=
  review_iff check_5c48229f8231_29 e
example : tests check_5c48229f8231_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
