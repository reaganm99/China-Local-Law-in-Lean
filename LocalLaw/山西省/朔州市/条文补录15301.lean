import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第五十六条（节选）　供水、排水、供热、燃气、供电、通讯、有线电视等专业运营单位，应当按照法律、法规规定和合同约定承担物业管理区域内相关管网、线路、检查井（包括井盖）等设备设施的维修养护责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_038f39fadb8d_56 : Rule :=
  ⟨"供水、排水、供热、燃气、供电、通讯、有线电视等专业运营单位，", "本分句依上下文确定的适用主体", "", "按照法律、法规规定和合同约定承担物业管理区域内相关管网、线路、检查井（包括井盖）等设备设施的维修养护责任", .duty⟩
theorem rule_038f39fadb8d_56 (e : Evidence) :
    review check_038f39fadb8d_56 e = outcome check_038f39fadb8d_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_038f39fadb8d_56.context = .yes ∧ e.party check_038f39fadb8d_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_038f39fadb8d_56.action = .yes ∧ qualification check_038f39fadb8d_56 e = .yes :=
  review_iff check_038f39fadb8d_56 e
example : tests check_038f39fadb8d_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第三条（节选）　县（市、区）人民政府应当建立由公安机关、农业农村、城市管理、市场监督管理、卫生健康等部门参加的养犬行政联席会议制度，负责组织、指导和监督养犬管理工作，统筹协调解决养犬管理工作中的重大问题。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_764cad82d8c7_3 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "建立由公安机关、农业农村、城市管理、市场监督管理、卫生健康等部门参加的养犬行政联席会议制度，负责组织、指导和监督养犬管理工作，统筹协调解决养犬管理工作中的重大问题", .duty⟩
theorem rule_764cad82d8c7_3 (e : Evidence) :
    review check_764cad82d8c7_3 e = outcome check_764cad82d8c7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_764cad82d8c7_3.context = .yes ∧ e.party check_764cad82d8c7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_764cad82d8c7_3.action = .yes ∧ qualification check_764cad82d8c7_3 e = .yes :=
  review_iff check_764cad82d8c7_3 e
example : tests check_764cad82d8c7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，将养犬管理工作所需经费纳入同级财政预算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_764cad82d8c7_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "加强对养犬管理工作的领导，将养犬管理工作所需经费纳入同级财政预算", .duty⟩
theorem rule_764cad82d8c7_5 (e : Evidence) :
    review check_764cad82d8c7_5 e = outcome check_764cad82d8c7_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_764cad82d8c7_5.context = .yes ∧ e.party check_764cad82d8c7_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_764cad82d8c7_5.action = .yes ∧ qualification check_764cad82d8c7_5 e = .yes :=
  review_iff check_764cad82d8c7_5 e
example : tests check_764cad82d8c7_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第三十三条（节选）　对救助过程中失控可能伤害人身和财产安全的犬只，公安机关应当采取必要性措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_764cad82d8c7_33 : Rule :=
  ⟨"对救助过程中失控可能伤害人身和财产安全的犬只", "公安机关", "", "采取必要性措施", .duty⟩
theorem rule_764cad82d8c7_33 (e : Evidence) :
    review check_764cad82d8c7_33 e = outcome check_764cad82d8c7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_764cad82d8c7_33.context = .yes ∧ e.party check_764cad82d8c7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_764cad82d8c7_33.action = .yes ∧ qualification check_764cad82d8c7_33 e = .yes :=
  review_iff check_764cad82d8c7_33 e
example : tests check_764cad82d8c7_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第二十七条（节选）　畜禽养殖场、养殖小区应当建设畜禽粪污资源化利用和无害化处理设施，防治和避免造成环境污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ed87aab0dcb2_27 : Rule :=
  ⟨"畜禽养殖场、养殖小区", "本分句依上下文确定的适用主体", "", "建设畜禽粪污资源化利用和无害化处理设施，防治和避免造成环境污染", .duty⟩
theorem rule_ed87aab0dcb2_27 (e : Evidence) :
    review check_ed87aab0dcb2_27 e = outcome check_ed87aab0dcb2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed87aab0dcb2_27.context = .yes ∧ e.party check_ed87aab0dcb2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed87aab0dcb2_27.action = .yes ∧ qualification check_ed87aab0dcb2_27 e = .yes :=
  review_iff check_ed87aab0dcb2_27 e
example : tests check_ed87aab0dcb2_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第十六条（节选）　本条例实施前购置的不符合国家标准的电动自行车实行过渡期管理，由公安机关交通管理部门发放临时号牌和临时行驶证，过渡期满不得上道路行驶。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ccf96265737_16 : Rule :=
  ⟨"本条例实施前购置的不符合国家标准的电动自行车实行过渡期管理，由公安机关交通管理部门发放临时号牌和临时行驶证，过渡期满", "本分句依上下文确定的适用主体", "", "上道路行驶", .ban⟩
theorem rule_1ccf96265737_16 (e : Evidence) :
    review check_1ccf96265737_16 e = outcome check_1ccf96265737_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ccf96265737_16.context = .yes ∧ e.party check_1ccf96265737_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ccf96265737_16.action = .yes ∧ qualification check_1ccf96265737_16 e = .yes :=
  review_iff check_1ccf96265737_16 e
example : tests check_1ccf96265737_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
