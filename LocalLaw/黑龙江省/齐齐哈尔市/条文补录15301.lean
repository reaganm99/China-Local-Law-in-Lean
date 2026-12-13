import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以协同制定地方性法规，在本市或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_10332f7df3b4_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "协同制定地方性法规，在本市或者有关区域内实施", .choice⟩
theorem rule_10332f7df3b4_8 (e : Evidence) :
    review check_10332f7df3b4_8 e = outcome check_10332f7df3b4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_10332f7df3b4_8.context = .yes ∧ e.party check_10332f7df3b4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10332f7df3b4_8.action = .yes ∧ qualification check_10332f7df3b4_8 e = .yes :=
  review_iff check_10332f7df3b4_8 e
example : tests check_10332f7df3b4_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第二十四条（节选）　修改经依法审定的修建性详细规划、建设工程设计方案总平面图的，城乡规划行政主管部门应当采取论证会、座谈会、听证会等形式，听取利害关系人的意见；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50564963874a_24 : Rule :=
  ⟨"修改经依法审定的修建性详细规划、建设工程设计方案总平面图的", "城乡规划行政主管部门", "", "采取论证会、座谈会、听证会等形式，听取利害关系人的意见", .duty⟩
theorem rule_50564963874a_24 (e : Evidence) :
    review check_50564963874a_24 e = outcome check_50564963874a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_50564963874a_24.context = .yes ∧ e.party check_50564963874a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50564963874a_24.action = .yes ∧ qualification check_50564963874a_24 e = .yes :=
  review_iff check_50564963874a_24 e
example : tests check_50564963874a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第二十六条（节选）　暂不具备家庭厨余垃圾分类处理能力的，可以按照可回收物、有害垃圾和其他垃圾进行分类。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6677b34f8a8a_26 : Rule :=
  ⟨"暂不具备家庭厨余垃圾分类处理能力的，", "本分句依上下文确定的适用主体", "", "按照可回收物、有害垃圾和其他垃圾进行分类", .choice⟩
theorem rule_6677b34f8a8a_26 (e : Evidence) :
    review check_6677b34f8a8a_26 e = outcome check_6677b34f8a8a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6677b34f8a8a_26.context = .yes ∧ e.party check_6677b34f8a8a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6677b34f8a8a_26.action = .yes ∧ qualification check_6677b34f8a8a_26 e = .yes :=
  review_iff check_6677b34f8a8a_26 e
example : tests check_6677b34f8a8a_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第九条（节选）　市、县（市）区人民政府民政、卫生健康部门应当会同残疾人联合会制定和实施残疾预防行动计划，宣传、普及婚前检查、母婴保健和残疾预防知识，建立健全出生缺陷预防和早期发现、早期治疗机制，及时对新生残疾婴儿情况建档备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2108b97db0c_9 : Rule :=
  ⟨"市、县（市）区人民政府民政、卫生健康部门", "市、县（市）区人民政府民政、卫生健康部门", "", "会同残疾人联合会制定和实施残疾预防行动计划，宣传、普及婚前检查、母婴保健和残疾预防知识，建立健全出生缺陷预防和早期发现、早期治疗机制，及时对新生残疾婴儿情况建档备案", .duty⟩
theorem rule_c2108b97db0c_9 (e : Evidence) :
    review check_c2108b97db0c_9 e = outcome check_c2108b97db0c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2108b97db0c_9.context = .yes ∧ e.party check_c2108b97db0c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2108b97db0c_9.action = .yes ∧ qualification check_c2108b97db0c_9 e = .yes :=
  review_iff check_c2108b97db0c_9 e
example : tests check_c2108b97db0c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第十条（节选）　交通运输、公安、应急管理、市场监督管理、卫生健康、生态环境等部门开展监督管理工作，应当针对事故、灾害、环境污染等可能致残因素采取相应措施消除或者降低致残风险，减少残疾的发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2108b97db0c_10 : Rule :=
  ⟨"交通运输、公安、应急管理、市场监督管理、卫生健康、生态环境等部门开展监督管理工作，", "本分句依上下文确定的适用主体", "", "针对事故、灾害、环境污染等可能致残因素采取相应措施消除或者降低致残风险，减少残疾的发生", .duty⟩
theorem rule_c2108b97db0c_10 (e : Evidence) :
    review check_c2108b97db0c_10 e = outcome check_c2108b97db0c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2108b97db0c_10.context = .yes ∧ e.party check_c2108b97db0c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2108b97db0c_10.action = .yes ∧ qualification check_c2108b97db0c_10 e = .yes :=
  review_iff check_c2108b97db0c_10 e
example : tests check_c2108b97db0c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第十二条（节选）　符合国家和省支付范围的肢体残疾儿童矫治手术及术后康复训练项目应当纳入基本医疗保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2108b97db0c_12 : Rule :=
  ⟨"符合国家和省支付范围的肢体残疾儿童矫治手术及术后康复训练项目", "符合国家和省支付范围的肢体残疾儿童矫治手术及术后康复训练项目", "", "纳入基本医疗保障", .duty⟩
theorem rule_c2108b97db0c_12 (e : Evidence) :
    review check_c2108b97db0c_12 e = outcome check_c2108b97db0c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2108b97db0c_12.context = .yes ∧ e.party check_c2108b97db0c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2108b97db0c_12.action = .yes ∧ qualification check_c2108b97db0c_12 e = .yes :=
  review_iff check_c2108b97db0c_12 e
example : tests check_c2108b97db0c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第三十条（节选）　在用水紧缺时，水行政主管部门有权采取核减和限制水量、调整供水时序等应急措施，并且予以公告同时说明理由。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a63113e4cea6_30 : Rule :=
  ⟨"在用水紧缺时", "水行政主管部门", "", "采取核减和限制水量、调整供水时序等应急措施，并且予以公告同时说明理由", .right⟩
theorem rule_a63113e4cea6_30 (e : Evidence) :
    review check_a63113e4cea6_30 e = outcome check_a63113e4cea6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a63113e4cea6_30.context = .yes ∧ e.party check_a63113e4cea6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a63113e4cea6_30.action = .yes ∧ qualification check_a63113e4cea6_30 e = .yes :=
  review_iff check_a63113e4cea6_30 e
example : tests check_a63113e4cea6_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
