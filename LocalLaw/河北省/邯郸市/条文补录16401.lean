import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第二十九条（节选）　城乡规划确定的铁路、公路、港口、机场、道路、绿地、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、河道、湖泊、水库、水源地、水厂、自然保护区、文物保护区、风景名胜区、防汛通道、消防通道、电站、垃圾填埋场及焚烧厂、污水处理厂、给排水设施、永久性测量标志、气象探测设施、地震观测设施和公共服务设施的用地以及其他需要依法保护的用地，禁止擅自改变用途。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9bed9089730c_29 : Rule :=
  ⟨"城乡规划确定的铁路、公路、港口、机场、道路、绿地、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、河道、湖泊、水库、水源地、水厂、自然保护区、文物保护区、风景名胜区、防汛通道、消防通道、电站、垃圾填埋场及焚烧厂、污水处理厂、给排水设施、永久性测量标志、气象探测设施、地震观测设施和公共服务设施的用地以及其他需要依法保护的用地，", "本分句依上下文确定的适用主体", "", "擅自改变用途", .ban⟩
theorem rule_9bed9089730c_29 (e : Evidence) :
    review check_9bed9089730c_29 e = outcome check_9bed9089730c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bed9089730c_29.context = .yes ∧ e.party check_9bed9089730c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bed9089730c_29.action = .yes ∧ qualification check_9bed9089730c_29 e = .yes :=
  review_iff check_9bed9089730c_29 e
example : tests check_9bed9089730c_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第二十一条（节选）　禁止在基本农田保护区内建房、建窑、建坟或者擅自挖砂、挖坑、采石、采矿、冶炼、取土、堆放和排放废弃物等侵占、毁坏耕地的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_057d1334abd3_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在基本农田保护区内建房、建窑、建坟或者擅自挖砂、挖坑、采石、采矿、冶炼、取土、堆放和排放废弃物等侵占、毁坏耕地的行为", .ban⟩
theorem rule_057d1334abd3_21 (e : Evidence) :
    review check_057d1334abd3_21 e = outcome check_057d1334abd3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_057d1334abd3_21.context = .yes ∧ e.party check_057d1334abd3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_057d1334abd3_21.action = .yes ∧ qualification check_057d1334abd3_21 e = .yes :=
  review_iff check_057d1334abd3_21 e
example : tests check_057d1334abd3_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第四十一条（节选）　在学校安全事故中受伤害学生的监护人以及其他当事人，应当与学校或处理安全事故的部门予以配合，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a968ed3179a0_41 : Rule :=
  ⟨"在学校安全事故中受伤害学生的监护人以及其他当事人，", "本分句依上下文确定的适用主体", "", "与学校或处理安全事故的部门予以配合", .duty⟩
theorem rule_a968ed3179a0_41 (e : Evidence) :
    review check_a968ed3179a0_41 e = outcome check_a968ed3179a0_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_a968ed3179a0_41.context = .yes ∧ e.party check_a968ed3179a0_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a968ed3179a0_41.action = .yes ∧ qualification check_a968ed3179a0_41 e = .yes :=
  review_iff check_a968ed3179a0_41 e
example : tests check_a968ed3179a0_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第二十七条（节选）　禁止在水网工程管理范围内建设妨碍输水的建筑物、构筑物，倾倒垃圾、渣土，从事影响河势稳定、危害河渠堤岸安全和其它妨碍水网输水的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f6018a5a9fe2_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在水网工程管理范围内建设妨碍输水的建筑物、构筑物，倾倒垃圾、渣土，从事影响河势稳定、危害河渠堤岸安全和其它妨碍水网输水的活动", .ban⟩
theorem rule_f6018a5a9fe2_27 (e : Evidence) :
    review check_f6018a5a9fe2_27 e = outcome check_f6018a5a9fe2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6018a5a9fe2_27.context = .yes ∧ e.party check_f6018a5a9fe2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6018a5a9fe2_27.action = .yes ∧ qualification check_f6018a5a9fe2_27 e = .yes :=
  review_iff check_f6018a5a9fe2_27 e
example : tests check_f6018a5a9fe2_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第三十条（节选）　禁止超标、超水域功能向水体排放污水。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f0d16e0372f3_30 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "超标、超水域功能向水体排放污水", .ban⟩
theorem rule_f0d16e0372f3_30 (e : Evidence) :
    review check_f0d16e0372f3_30 e = outcome check_f0d16e0372f3_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d16e0372f3_30.context = .yes ∧ e.party check_f0d16e0372f3_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d16e0372f3_30.action = .yes ∧ qualification check_f0d16e0372f3_30 e = .yes :=
  review_iff check_f0d16e0372f3_30 e
example : tests check_f0d16e0372f3_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
