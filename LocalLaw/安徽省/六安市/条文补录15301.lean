import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第十三条（节选）　有关单位应当围绕市场主体生产生活密切相关的重点领域和办件量较大的事项，推出“一件事”主题集成服务，依托政务服务平台，推动实现网上并联审批。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48e94eece620_13 : Rule :=
  ⟨"有关单位", "有关单位", "", "围绕市场主体生产生活密切相关的重点领域和办件量较大的事项，推出“一件事”主题集成服务，依托政务服务平台，推动实现网上并联审批", .duty⟩
theorem rule_48e94eece620_13 (e : Evidence) :
    review check_48e94eece620_13 e = outcome check_48e94eece620_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e94eece620_13.context = .yes ∧ e.party check_48e94eece620_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e94eece620_13.action = .yes ∧ qualification check_48e94eece620_13 e = .yes :=
  review_iff check_48e94eece620_13 e
example : tests check_48e94eece620_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第十八条（节选）　城市绿化行政主管部门应当会同有关部门定期开展城市绿化资源调查，建立城市绿化资源档案，推进数字园林建设，建立健全外来有害植物入侵预警防控体系；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_82f56865cb01_18 : Rule :=
  ⟨"城市绿化行政主管部门", "城市绿化行政主管部门", "", "会同有关部门定期开展城市绿化资源调查，建立城市绿化资源档案，推进数字园林建设，建立健全外来有害植物入侵预警防控体系", .duty⟩
theorem rule_82f56865cb01_18 (e : Evidence) :
    review check_82f56865cb01_18 e = outcome check_82f56865cb01_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_82f56865cb01_18.context = .yes ∧ e.party check_82f56865cb01_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_82f56865cb01_18.action = .yes ∧ qualification check_82f56865cb01_18 e = .yes :=
  review_iff check_82f56865cb01_18 e
example : tests check_82f56865cb01_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第三十七条（节选）　有关行政主管部门或者街道办事处、乡镇人民政府接到报告后应当依法及时处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f884e4c798b8_37 : Rule :=
  ⟨"有关行政主管部门或者街道办事处、乡镇人民政府接到报告后", "本分句依上下文确定的适用主体", "", "依法及时处理", .duty⟩
theorem rule_f884e4c798b8_37 (e : Evidence) :
    review check_f884e4c798b8_37 e = outcome check_f884e4c798b8_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f884e4c798b8_37.context = .yes ∧ e.party check_f884e4c798b8_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f884e4c798b8_37.action = .yes ∧ qualification check_f884e4c798b8_37 e = .yes :=
  review_iff check_f884e4c798b8_37 e
example : tests check_f884e4c798b8_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第十条（节选）　对自愿停止施用化肥并与县级以上人民政府农业行政主管部门或者乡镇人民政府签订协议的农业生产经营者，应当给予适当的补偿，补偿标准由县级以上人民政府制定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6db625576631_10 : Rule :=
  ⟨"对自愿停止施用化肥并与县级以上人民政府农业行政主管部门或者乡镇人民政府签订协议的农业生产经营者，", "本分句依上下文确定的适用主体", "", "给予适当的补偿，补偿标准由县级以上人民政府制定", .duty⟩
theorem rule_6db625576631_10 (e : Evidence) :
    review check_6db625576631_10 e = outcome check_6db625576631_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6db625576631_10.context = .yes ∧ e.party check_6db625576631_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6db625576631_10.action = .yes ∧ qualification check_6db625576631_10 e = .yes :=
  review_iff check_6db625576631_10 e
example : tests check_6db625576631_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
