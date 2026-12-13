import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第九条（节选）　市、县（市、区）人民政府应当支持符合国家、省市产业发展导向的创新活动，推动打造先进材料、新一代电子信息、现代农业与食品等优势产业集群，为生物医药与健康、高端装备制造、新能源、低空经济、数字经济、节能环保等新兴产业以及生产性服务业落地创造条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca920355f6b8_9 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "支持符合国家、省市产业发展导向的创新活动，推动打造先进材料、新一代电子信息、现代农业与食品等优势产业集群，为生物医药与健康、高端装备制造、新能源、低空经济、数字经济、节能环保等新兴产业以及生产性服务业落地创造条件", .duty⟩
theorem rule_ca920355f6b8_9 (e : Evidence) :
    review check_ca920355f6b8_9 e = outcome check_ca920355f6b8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca920355f6b8_9.context = .yes ∧ e.party check_ca920355f6b8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca920355f6b8_9.action = .yes ∧ qualification check_ca920355f6b8_9 e = .yes :=
  review_iff check_ca920355f6b8_9 e
example : tests check_ca920355f6b8_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第十一条（节选）　市、县（市、区）人民政府应当利用粤港澳大湾区城市对口帮扶机制，选派创新创业人才到粤港澳大湾区城市参加学术交流、访问进修、实践锻炼等活动，借助“反向飞地”人才优势，承接产业和科技成果转移。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca920355f6b8_11 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "利用粤港澳大湾区城市对口帮扶机制，选派创新创业人才到粤港澳大湾区城市参加学术交流、访问进修、实践锻炼等活动，借助“反向飞地”人才优势，承接产业和科技成果转移", .duty⟩
theorem rule_ca920355f6b8_11 (e : Evidence) :
    review check_ca920355f6b8_11 e = outcome check_ca920355f6b8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca920355f6b8_11.context = .yes ∧ e.party check_ca920355f6b8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca920355f6b8_11.action = .yes ∧ qualification check_ca920355f6b8_11 e = .yes :=
  review_iff check_ca920355f6b8_11 e
example : tests check_ca920355f6b8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第二十三条（节选）　在客家围龙屋保护范围或者建设控制地带内，不得建设污染客家围龙屋及其环境的设施。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45641bf89798_23 : Rule :=
  ⟨"在客家围龙屋保护范围或者建设控制地带内，", "本分句依上下文确定的适用主体", "", "建设污染客家围龙屋及其环境的设施", .ban⟩
theorem rule_45641bf89798_23 (e : Evidence) :
    review check_45641bf89798_23 e = outcome check_45641bf89798_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_45641bf89798_23.context = .yes ∧ e.party check_45641bf89798_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45641bf89798_23.action = .yes ∧ qualification check_45641bf89798_23 e = .yes :=
  review_iff check_45641bf89798_23 e
example : tests check_45641bf89798_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第三十一条（节选）　民政、农业农村、体育、商务、应急管理等部门应当在履行职责过程中及时发现、受理、查处相关领域不文明行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_33f646c2e048_31 : Rule :=
  ⟨"民政、农业农村、体育、商务、应急管理等部门", "民政、农业农村、体育、商务、应急管理等部门", "", "在履行职责过程中及时发现、受理、查处相关领域不文明行为", .duty⟩
theorem rule_33f646c2e048_31 (e : Evidence) :
    review check_33f646c2e048_31 e = outcome check_33f646c2e048_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_33f646c2e048_31.context = .yes ∧ e.party check_33f646c2e048_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33f646c2e048_31.action = .yes ∧ qualification check_33f646c2e048_31 e = .yes :=
  review_iff check_33f646c2e048_31 e
example : tests check_33f646c2e048_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第十九条（节选）　广播、电视、报刊等媒体以及网络服务提供者、电信运营商应当按照国家有关规定，建立暴雨灾害预警信息快速发布的“绿色通道”，及时向预警范围内的公众发布预警信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ea2c4fcaf04_19 : Rule :=
  ⟨"广播、电视、报刊等媒体以及网络服务提供者、电信运营商", "本分句依上下文确定的适用主体", "", "按照国家有关规定，建立暴雨灾害预警信息快速发布的“绿色通道”，及时向预警范围内的公众发布预警信息", .duty⟩
theorem rule_4ea2c4fcaf04_19 (e : Evidence) :
    review check_4ea2c4fcaf04_19 e = outcome check_4ea2c4fcaf04_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ea2c4fcaf04_19.context = .yes ∧ e.party check_4ea2c4fcaf04_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ea2c4fcaf04_19.action = .yes ∧ qualification check_4ea2c4fcaf04_19 e = .yes :=
  review_iff check_4ea2c4fcaf04_19 e
example : tests check_4ea2c4fcaf04_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第二十四条（节选）　暴雨灾害引发交通、通信、供电、供水中断等威胁公众生命安全情况时，各级人民政府应当立即抢修被损坏的交通、通信、供电、供水等公共设施，根据灾情发展协调空中救援、应急通信等必要的抢险救援支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ea2c4fcaf04_24 : Rule :=
  ⟨"暴雨灾害引发交通、通信、供电、供水中断等威胁公众生命安全情况时", "各级人民政府", "立即", "抢修被损坏的交通、通信、供电、供水等公共设施，根据灾情发展协调空中救援、应急通信等必要的抢险救援支持", .duty⟩
theorem rule_4ea2c4fcaf04_24 (e : Evidence) :
    review check_4ea2c4fcaf04_24 e = outcome check_4ea2c4fcaf04_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ea2c4fcaf04_24.context = .yes ∧ e.party check_4ea2c4fcaf04_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ea2c4fcaf04_24.action = .yes ∧ qualification check_4ea2c4fcaf04_24 e = .yes :=
  review_iff check_4ea2c4fcaf04_24 e
example : tests check_4ea2c4fcaf04_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第四十三条（节选）　条例中明确由各级人民政府、有关部门等制定的相关应急预案、制度、协同机制，以及划定的重点区域等，应当自条例施行之日起一年内公布实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ea2c4fcaf04_43 : Rule :=
  ⟨"条例中明确由各级人民政府、有关部门等制定的相关应急预案、制度、协同机制，以及划定的重点区域等，", "本分句依上下文确定的适用主体", "", "自条例施行之日起一年内公布实施", .duty⟩
theorem rule_4ea2c4fcaf04_43 (e : Evidence) :
    review check_4ea2c4fcaf04_43 e = outcome check_4ea2c4fcaf04_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ea2c4fcaf04_43.context = .yes ∧ e.party check_4ea2c4fcaf04_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ea2c4fcaf04_43.action = .yes ∧ qualification check_4ea2c4fcaf04_43 e = .yes :=
  review_iff check_4ea2c4fcaf04_43 e
example : tests check_4ea2c4fcaf04_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第七条（节选）　市、县级人民政府水行政部门依法划定年度河砂可采区，可采区以外的河段为禁采区，应当于每年十月公告下年度河砂可采区和禁采区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb723ed03acb_7 : Rule :=
  ⟨"市、县级人民政府水行政部门依法划定年度河砂可采区，可采区以外的河段为禁采区，", "本分句依上下文确定的适用主体", "", "于每年十月公告下年度河砂可采区和禁采区", .duty⟩
theorem rule_bb723ed03acb_7 (e : Evidence) :
    review check_bb723ed03acb_7 e = outcome check_bb723ed03acb_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb723ed03acb_7.context = .yes ∧ e.party check_bb723ed03acb_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb723ed03acb_7.action = .yes ∧ qualification check_bb723ed03acb_7 e = .yes :=
  review_iff check_bb723ed03acb_7 e
example : tests check_bb723ed03acb_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第二十条（节选）　作为历史文化名城（镇、村）、街区和中国传统村落关键节点、地标的不可移动红色资源不得迁移、拆除。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dc5c40e35aa3_20 : Rule :=
  ⟨"作为历史文化名城（镇、村）、街区和中国传统村落关键节点、地标的不可移动红色资源", "本分句依上下文确定的适用主体", "", "迁移、拆除", .ban⟩
theorem rule_dc5c40e35aa3_20 (e : Evidence) :
    review check_dc5c40e35aa3_20 e = outcome check_dc5c40e35aa3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc5c40e35aa3_20.context = .yes ∧ e.party check_dc5c40e35aa3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc5c40e35aa3_20.action = .yes ∧ qualification check_dc5c40e35aa3_20 e = .yes :=
  review_iff check_dc5c40e35aa3_20 e
example : tests check_dc5c40e35aa3_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第二十七条（节选）　县级人民政府文化主管部门或者退役军人事务主管部门应当与保护责任人签订红色资源保护协议，督促保护责任人履行保护责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dc5c40e35aa3_27 : Rule :=
  ⟨"县级人民政府文化主管部门或者退役军人事务主管部门", "县级人民政府文化主管部门或者退役军人事务主管部门", "", "与保护责任人签订红色资源保护协议，督促保护责任人履行保护责任", .duty⟩
theorem rule_dc5c40e35aa3_27 (e : Evidence) :
    review check_dc5c40e35aa3_27 e = outcome check_dc5c40e35aa3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc5c40e35aa3_27.context = .yes ∧ e.party check_dc5c40e35aa3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc5c40e35aa3_27.action = .yes ∧ qualification check_dc5c40e35aa3_27 e = .yes :=
  review_iff check_dc5c40e35aa3_27 e
example : tests check_dc5c40e35aa3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
