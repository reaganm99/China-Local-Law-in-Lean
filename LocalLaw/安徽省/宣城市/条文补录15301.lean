import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第二十七条（节选）　财政、审计等有关部门，应当对传统村落经费使用情况开展专项监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9ff96859dd0_27 : Rule :=
  ⟨"财政、审计等有关部门，", "本分句依上下文确定的适用主体", "", "对传统村落经费使用情况开展专项监督检查", .duty⟩
theorem rule_e9ff96859dd0_27 (e : Evidence) :
    review check_e9ff96859dd0_27 e = outcome check_e9ff96859dd0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ff96859dd0_27.context = .yes ∧ e.party check_e9ff96859dd0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ff96859dd0_27.action = .yes ∧ qualification check_e9ff96859dd0_27 e = .yes :=
  review_iff check_e9ff96859dd0_27 e
example : tests check_e9ff96859dd0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第十七条（节选）　市、县（市、区）人民政府应当根据本地实际，通过建设、委托、购买服务等方式设立犬只收留场所，配备无害化处理设施，收留流浪犬、依法没收的犬只和养犬人自愿送交的犬只。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0785eb40962d_17 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "根据本地实际，通过建设、委托、购买服务等方式设立犬只收留场所，配备无害化处理设施，收留流浪犬、依法没收的犬只和养犬人自愿送交的犬只", .duty⟩
theorem rule_0785eb40962d_17 (e : Evidence) :
    review check_0785eb40962d_17 e = outcome check_0785eb40962d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0785eb40962d_17.context = .yes ∧ e.party check_0785eb40962d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0785eb40962d_17.action = .yes ∧ qualification check_0785eb40962d_17 e = .yes :=
  review_iff check_0785eb40962d_17 e
example : tests check_0785eb40962d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第十九条（节选）　风景区所在地县级人民政府应当会同市林业主管部门、风景区管理机构建立联防制度，实行信息共享并加强监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44669932dc69_19 : Rule :=
  ⟨"风景区所在地县级人民政府", "风景区所在地县级人民政府", "", "会同市林业主管部门、风景区管理机构建立联防制度，实行信息共享并加强监督检查", .duty⟩
theorem rule_44669932dc69_19 (e : Evidence) :
    review check_44669932dc69_19 e = outcome check_44669932dc69_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_44669932dc69_19.context = .yes ∧ e.party check_44669932dc69_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44669932dc69_19.action = .yes ∧ qualification check_44669932dc69_19 e = .yes :=
  review_iff check_44669932dc69_19 e
example : tests check_44669932dc69_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第三十二条（节选）　教育主管部门和教育机构应当以立德树人为根本，推进文明校园建设，开展文明行为、文明礼仪教育，规范学生日常行为；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee2f43aacf4d_32 : Rule :=
  ⟨"教育主管部门和教育机构", "教育主管部门和教育机构", "", "以立德树人为根本，推进文明校园建设，开展文明行为、文明礼仪教育，规范学生日常行为", .duty⟩
theorem rule_ee2f43aacf4d_32 (e : Evidence) :
    review check_ee2f43aacf4d_32 e = outcome check_ee2f43aacf4d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee2f43aacf4d_32.context = .yes ∧ e.party check_ee2f43aacf4d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee2f43aacf4d_32.action = .yes ∧ qualification check_ee2f43aacf4d_32 e = .yes :=
  review_iff check_ee2f43aacf4d_32 e
example : tests check_ee2f43aacf4d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第二十七条（节选）　市和泾县人民政府标准化、信息化等主管部门、相关行业协会以及宣纸生产企业应当推动宣纸有关标准的制定、完善和实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_408092141103_27 : Rule :=
  ⟨"市和泾县人民政府标准化、信息化等主管部门、相关行业协会以及宣纸生产企业", "市和泾县人民政府标准化、信息化等主管部门、相关行业协会以及宣纸生产企业", "", "推动宣纸有关标准的制定、完善和实施", .duty⟩
theorem rule_408092141103_27 (e : Evidence) :
    review check_408092141103_27 e = outcome check_408092141103_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_408092141103_27.context = .yes ∧ e.party check_408092141103_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_408092141103_27.action = .yes ∧ qualification check_408092141103_27 e = .yes :=
  review_iff check_408092141103_27 e
example : tests check_408092141103_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
