import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第六十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68191288a642_63 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_68191288a642_63 (e : Evidence) :
    review check_68191288a642_63 e = outcome check_68191288a642_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_68191288a642_63.context = .yes ∧ e.party check_68191288a642_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68191288a642_63.action = .yes ∧ qualification check_68191288a642_63 e = .yes :=
  review_iff check_68191288a642_63 e
example : tests check_68191288a642_63 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第十条（节选）　市、旗县区人民政府农牧、水行政、供销合作社等部门和单位应当根据小米生长条件，承续山地旱作传统，建设标准化生产基地，完善种植规程，推广标准化种植。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2e50ce4c58f_10 : Rule :=
  ⟨"市、旗县区人民政府农牧、水行政、供销合作社等部门和单位", "市、旗县区人民政府农牧、水行政、供销合作社等部门和单位", "", "根据小米生长条件，承续山地旱作传统，建设标准化生产基地，完善种植规程，推广标准化种植", .duty⟩
theorem rule_d2e50ce4c58f_10 (e : Evidence) :
    review check_d2e50ce4c58f_10 e = outcome check_d2e50ce4c58f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2e50ce4c58f_10.context = .yes ∧ e.party check_d2e50ce4c58f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2e50ce4c58f_10.action = .yes ∧ qualification check_d2e50ce4c58f_10 e = .yes :=
  review_iff check_d2e50ce4c58f_10 e
example : tests check_d2e50ce4c58f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第三十八条（节选）　市、旗县区人民政府有关部门，苏木乡镇人民政府，街道办事处，嘎查村民委员会和居民委员会，应当因地制宜组织开展村庄植树绿化活动，美化村庄环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8447f03c27c9_38 : Rule :=
  ⟨"市、旗县区人民政府有关部门，苏木乡镇人民政府，街道办事处，嘎查村民委员会和居民委员会，", "本分句依上下文确定的适用主体", "", "因地制宜组织开展村庄植树绿化活动，美化村庄环境", .duty⟩
theorem rule_8447f03c27c9_38 (e : Evidence) :
    review check_8447f03c27c9_38 e = outcome check_8447f03c27c9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_8447f03c27c9_38.context = .yes ∧ e.party check_8447f03c27c9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8447f03c27c9_38.action = .yes ∧ qualification check_8447f03c27c9_38 e = .yes :=
  review_iff check_8447f03c27c9_38 e
example : tests check_8447f03c27c9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第十二条（节选）　市、旗县区人民政府水行政主管部门应当会同有关部门，根据自治区用水定额，结合本地区水资源状况和经济技术条件，确定严于自治区的农业、林业、草业和畜禽养殖业的用水定额，报本级人民政府批准后实行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_793c0398bb33_12 : Rule :=
  ⟨"市、旗县区人民政府水行政主管部门", "市、旗县区人民政府水行政主管部门", "", "会同有关部门，根据自治区用水定额，结合本地区水资源状况和经济技术条件，确定严于自治区的农业、林业、草业和畜禽养殖业的用水定额，报本级人民政府批准后实行", .duty⟩
theorem rule_793c0398bb33_12 (e : Evidence) :
    review check_793c0398bb33_12 e = outcome check_793c0398bb33_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_793c0398bb33_12.context = .yes ∧ e.party check_793c0398bb33_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_793c0398bb33_12.action = .yes ∧ qualification check_793c0398bb33_12 e = .yes :=
  review_iff check_793c0398bb33_12 e
example : tests check_793c0398bb33_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第二十五条（节选）　市、旗县区人民政府应当大力实施生态保护工程，加强沙漠、沙化草原和沙化土地的治理，坚持城乡各类防护林建设，系统防治扬尘污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae57c8ed8677_25 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "", "大力实施生态保护工程，加强沙漠、沙化草原和沙化土地的治理，坚持城乡各类防护林建设，系统防治扬尘污染", .duty⟩
theorem rule_ae57c8ed8677_25 (e : Evidence) :
    review check_ae57c8ed8677_25 e = outcome check_ae57c8ed8677_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae57c8ed8677_25.context = .yes ∧ e.party check_ae57c8ed8677_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae57c8ed8677_25.action = .yes ∧ qualification check_ae57c8ed8677_25 e = .yes :=
  review_iff check_ae57c8ed8677_25 e
example : tests check_ae57c8ed8677_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第九条（节选）　公民应当牢固树立国家意识，热爱祖国、热爱人民、热爱中国特色社会主义；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca1911cce052_9 : Rule :=
  ⟨"公民", "公民", "", "牢固树立国家意识，热爱祖国、热爱人民、热爱中国特色社会主义", .duty⟩
theorem rule_ca1911cce052_9 (e : Evidence) :
    review check_ca1911cce052_9 e = outcome check_ca1911cce052_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca1911cce052_9.context = .yes ∧ e.party check_ca1911cce052_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca1911cce052_9.action = .yes ∧ qualification check_ca1911cce052_9 e = .yes :=
  review_iff check_ca1911cce052_9 e
example : tests check_ca1911cce052_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第三十一条（节选）　市、旗县区人民政府应当根据本条例的规定，对自驾游、骑马乘驼体验游、草原沙地越野体验游等本市主要的特色旅游业态制定具体监督管理办法；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d778c271d5ab_31 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "", "根据本条例的规定，对自驾游、骑马乘驼体验游、草原沙地越野体验游等本市主要的特色旅游业态制定具体监督管理办法", .duty⟩
theorem rule_d778c271d5ab_31 (e : Evidence) :
    review check_d778c271d5ab_31 e = outcome check_d778c271d5ab_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d778c271d5ab_31.context = .yes ∧ e.party check_d778c271d5ab_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d778c271d5ab_31.action = .yes ∧ qualification check_d778c271d5ab_31 e = .yes :=
  review_iff check_d778c271d5ab_31 e
example : tests check_d778c271d5ab_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第十五条（节选）　实施计划烧除，用火前，应当将用火时间通知毗邻地区；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_467676a4929c_15 : Rule :=
  ⟨"实施计划烧除，用火前，", "本分句依上下文确定的适用主体", "", "将用火时间通知毗邻地区", .duty⟩
theorem rule_467676a4929c_15 (e : Evidence) :
    review check_467676a4929c_15 e = outcome check_467676a4929c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_467676a4929c_15.context = .yes ∧ e.party check_467676a4929c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_467676a4929c_15.action = .yes ∧ qualification check_467676a4929c_15 e = .yes :=
  review_iff check_467676a4929c_15 e
example : tests check_467676a4929c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
