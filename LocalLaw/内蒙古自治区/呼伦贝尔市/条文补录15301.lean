import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第三十条（节选）　旗（市、区）、苏木乡镇人民政府应当对山体、森林、湿地、水体、植被等自然资源进行生态保育，依法规范采砂、取水、取土、采石行为，保持原生态自然环境，防止外来生物入侵，防止水土流失。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_23f7c63f326b_30 : Rule :=
  ⟨"旗（市、区）、苏木乡镇人民政府", "旗（市、区）、苏木乡镇人民政府", "", "对山体、森林、湿地、水体、植被等自然资源进行生态保育，依法规范采砂、取水、取土、采石行为，保持原生态自然环境，防止外来生物入侵，防止水土流失", .duty⟩
theorem rule_23f7c63f326b_30 (e : Evidence) :
    review check_23f7c63f326b_30 e = outcome check_23f7c63f326b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_23f7c63f326b_30.context = .yes ∧ e.party check_23f7c63f326b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23f7c63f326b_30.action = .yes ∧ qualification check_23f7c63f326b_30 e = .yes :=
  review_iff check_23f7c63f326b_30 e
example : tests check_23f7c63f326b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84393de6381b_68 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_84393de6381b_68 (e : Evidence) :
    review check_84393de6381b_68 e = outcome check_84393de6381b_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_84393de6381b_68.context = .yes ∧ e.party check_84393de6381b_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84393de6381b_68.action = .yes ∧ qualification check_84393de6381b_68 e = .yes :=
  review_iff check_84393de6381b_68 e
example : tests check_84393de6381b_68 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第三十七条（节选）　生活粪便和化粪池污渣（泥）应当由城市环境卫生专业单位密闭运送到指定场所处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b3e344dd748_37 : Rule :=
  ⟨"生活粪便和化粪池污渣（泥）", "本分句依上下文确定的适用主体", "", "由城市环境卫生专业单位密闭运送到指定场所处理", .duty⟩
theorem rule_9b3e344dd748_37 (e : Evidence) :
    review check_9b3e344dd748_37 e = outcome check_9b3e344dd748_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b3e344dd748_37.context = .yes ∧ e.party check_9b3e344dd748_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b3e344dd748_37.action = .yes ∧ qualification check_9b3e344dd748_37 e = .yes :=
  review_iff check_9b3e344dd748_37 e
example : tests check_9b3e344dd748_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
