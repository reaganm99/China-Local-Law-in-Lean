import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第十条（节选）　历史文化名城保护对象名录实行动态管理，其更新调整程序按照本条例第九条第二款的规定执行。
按明文援引核对办理
-/
def check_c0619fd4103b_10 : Rule :=
  ⟨"历史文化名城保护对象名录实行动态管理，其更新调整程序", "按照", "本条例第九条第二款的规定", "执行", .direct⟩
theorem rule_c0619fd4103b_10 (e : Evidence) :
    review check_c0619fd4103b_10 e = success check_c0619fd4103b_10.mode ↔
    e.scope check_c0619fd4103b_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c0619fd4103b_10.authority = .yes ∧ e.version check_c0619fd4103b_10.authority = .yes ∧
    route check_c0619fd4103b_10 e = .yes ∧ e.performed check_c0619fd4103b_10.act = .yes ∧
    e.conformity check_c0619fd4103b_10.authority check_c0619fd4103b_10.act = .yes :=
  success_iff check_c0619fd4103b_10 e
example : tests check_c0619fd4103b_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第三十二条（节选）　财政、审计、国有资产监督管理等部门按照各自职责和有关规定，对城市更新中的财政资金、国有资源、国有资产使用情况进行监督。
按明文援引核对办理
-/
def check_919a965d6b6f_32 : Rule :=
  ⟨"财政、审计、国有资产监督管理等部门", "按照", "各自职责和有关规定", "对城市更新中的财政资金、国有资源、国有资产使用情况进行监督", .direct⟩
theorem rule_919a965d6b6f_32 (e : Evidence) :
    review check_919a965d6b6f_32 e = success check_919a965d6b6f_32.mode ↔
    e.scope check_919a965d6b6f_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_919a965d6b6f_32.authority = .yes ∧ e.version check_919a965d6b6f_32.authority = .yes ∧
    route check_919a965d6b6f_32 e = .yes ∧ e.performed check_919a965d6b6f_32.act = .yes ∧
    e.conformity check_919a965d6b6f_32.authority check_919a965d6b6f_32.act = .yes :=
  success_iff check_919a965d6b6f_32 e
example : tests check_919a965d6b6f_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第五十七条（节选）　开发建设单位应当在物业建成后，将供水、供电、供气、供热、通信、有线电视等设施，按照规定移交给专业经营服务单位进行维护管理。
按明文援引核对办理
-/
def check_c722dd296872_57 : Rule :=
  ⟨"开发建设单位应当在物业建成后，将供水、供电、供气、供热、通信、有线电视等设施，", "按照", "规定", "移交给专业经营服务单位进行维护管理", .direct⟩
theorem rule_c722dd296872_57 (e : Evidence) :
    review check_c722dd296872_57 e = success check_c722dd296872_57.mode ↔
    e.scope check_c722dd296872_57.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c722dd296872_57.authority = .yes ∧ e.version check_c722dd296872_57.authority = .yes ∧
    route check_c722dd296872_57 e = .yes ∧ e.performed check_c722dd296872_57.act = .yes ∧
    e.conformity check_c722dd296872_57.authority check_c722dd296872_57.act = .yes :=
  success_iff check_c722dd296872_57 e
example : tests check_c722dd296872_57 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
