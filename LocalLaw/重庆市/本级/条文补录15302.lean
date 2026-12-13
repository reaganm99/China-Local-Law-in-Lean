import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第四十二条（节选）　公安机关、人民检察院、人民法院以及司法行政主管部门在司法活动中应当依法保护未成年人的合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3319b6f498f7_42 : Rule :=
  ⟨"公安机关、人民检察院、人民法院以及司法行政主管部门在司法活动中", "本分句依上下文确定的适用主体", "依法", "保护未成年人的合法权益", .duty⟩
theorem rule_3319b6f498f7_42 (e : Evidence) :
    review check_3319b6f498f7_42 e = outcome check_3319b6f498f7_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_3319b6f498f7_42.context = .yes ∧ e.party check_3319b6f498f7_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3319b6f498f7_42.action = .yes ∧ qualification check_3319b6f498f7_42 e = .yes :=
  review_iff check_3319b6f498f7_42 e
example : tests check_3319b6f498f7_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第二十四条（节选）　任何单位或者个人不得损坏村镇供水设施及其附属设施。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4c5ea623b58_24 : Rule :=
  ⟨"任何单位或者个人", "任何单位或者个人", "", "损坏村镇供水设施及其附属设施", .ban⟩
theorem rule_c4c5ea623b58_24 (e : Evidence) :
    review check_c4c5ea623b58_24 e = outcome check_c4c5ea623b58_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4c5ea623b58_24.context = .yes ∧ e.party check_c4c5ea623b58_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4c5ea623b58_24.action = .yes ∧ qualification check_c4c5ea623b58_24 e = .yes :=
  review_iff check_c4c5ea623b58_24 e
example : tests check_c4c5ea623b58_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第三条（节选）　查禁赌博，应当坚持社会治安综合治理的方针，实行专门机关与群众路线相结合，惩罚与教育相结合的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e75967f0f818_3 : Rule :=
  ⟨"查禁赌博，", "本分句依上下文确定的适用主体", "", "坚持社会治安综合治理的方针，实行专门机关与群众路线相结合，惩罚与教育相结合的原则", .duty⟩
theorem rule_e75967f0f818_3 (e : Evidence) :
    review check_e75967f0f818_3 e = outcome check_e75967f0f818_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e75967f0f818_3.context = .yes ∧ e.party check_e75967f0f818_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e75967f0f818_3.action = .yes ∧ qualification check_e75967f0f818_3 e = .yes :=
  review_iff check_e75967f0f818_3 e
example : tests check_e75967f0f818_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第三十七条（节选）　机关、群团组织、国有企业事业单位应当通过符合安全保密管理要求的网络或者存储介质向地方国家档案馆移交电子档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2fc4ef72123_37 : Rule :=
  ⟨"机关、群团组织、国有企业事业单位", "机关、群团组织、国有企业事业单位", "", "通过符合安全保密管理要求的网络或者存储介质向地方国家档案馆移交电子档案", .duty⟩
theorem rule_c2fc4ef72123_37 (e : Evidence) :
    review check_c2fc4ef72123_37 e = outcome check_c2fc4ef72123_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2fc4ef72123_37.context = .yes ∧ e.party check_c2fc4ef72123_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2fc4ef72123_37.action = .yes ∧ qualification check_c2fc4ef72123_37 e = .yes :=
  review_iff check_c2fc4ef72123_37 e
example : tests check_c2fc4ef72123_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市植物检疫条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35
原文节选
第九条（节选）　因教学、科研确需在非疫区进行，应当遵守国务院农业、林业主管部门的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc3a952aa0f2_9 : Rule :=
  ⟨"因教学、科研确需在非疫区进行，", "本分句依上下文确定的适用主体", "", "遵守国务院农业、林业主管部门的规定", .duty⟩
theorem rule_bc3a952aa0f2_9 (e : Evidence) :
    review check_bc3a952aa0f2_9 e = outcome check_bc3a952aa0f2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc3a952aa0f2_9.context = .yes ∧ e.party check_bc3a952aa0f2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc3a952aa0f2_9.action = .yes ∧ qualification check_bc3a952aa0f2_9 e = .yes :=
  review_iff check_bc3a952aa0f2_9 e
example : tests check_bc3a952aa0f2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第二十三条（节选）　依法征收的残疾人就业保障金应当纳入财政预算，用于促进残疾人就业和残疾人事业的发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2bf49c1e2d0_23 : Rule :=
  ⟨"依法征收的残疾人就业保障金", "本分句依上下文确定的适用主体", "", "纳入财政预算，用于促进残疾人就业和残疾人事业的发展", .duty⟩
theorem rule_f2bf49c1e2d0_23 (e : Evidence) :
    review check_f2bf49c1e2d0_23 e = outcome check_f2bf49c1e2d0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2bf49c1e2d0_23.context = .yes ∧ e.party check_f2bf49c1e2d0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2bf49c1e2d0_23.action = .yes ∧ qualification check_f2bf49c1e2d0_23 e = .yes :=
  review_iff check_f2bf49c1e2d0_23 e
example : tests check_f2bf49c1e2d0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第十九条（节选）　进入运输机场地区的车辆，应当遵守运输机场管理秩序，在指定的站点停放，按照规定路线、规则行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aeaff8dfa986_19 : Rule :=
  ⟨"进入运输机场地区的车辆，", "本分句依上下文确定的适用主体", "", "遵守运输机场管理秩序，在指定的站点停放，按照规定路线、规则行驶", .duty⟩
theorem rule_aeaff8dfa986_19 (e : Evidence) :
    review check_aeaff8dfa986_19 e = outcome check_aeaff8dfa986_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_aeaff8dfa986_19.context = .yes ∧ e.party check_aeaff8dfa986_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aeaff8dfa986_19.action = .yes ∧ qualification check_aeaff8dfa986_19 e = .yes :=
  review_iff check_aeaff8dfa986_19 e
example : tests check_aeaff8dfa986_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第三十二条（节选）　通用航空飞行服务站应当根据有关法律、法规和行业规范以及与通用航空企业签订的服务协议，为通用航空飞行提供飞行计划、航空情报、航空气象、飞行情报、告警和协助救援等服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aeaff8dfa986_32 : Rule :=
  ⟨"通用航空飞行服务站", "本分句依上下文确定的适用主体", "", "根据有关法律、法规和行业规范以及与通用航空企业签订的服务协议，为通用航空飞行提供飞行计划、航空情报、航空气象、飞行情报、告警和协助救援等服务", .duty⟩
theorem rule_aeaff8dfa986_32 (e : Evidence) :
    review check_aeaff8dfa986_32 e = outcome check_aeaff8dfa986_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_aeaff8dfa986_32.context = .yes ∧ e.party check_aeaff8dfa986_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aeaff8dfa986_32.action = .yes ∧ qualification check_aeaff8dfa986_32 e = .yes :=
  review_iff check_aeaff8dfa986_32 e
example : tests check_aeaff8dfa986_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第三十八条（节选）　对民用机场净空保护区域外可能影响飞行安全的高大建（构）筑物、架空线路以及其他设施，产权单位或者管理单位应当按照国家有关规定和技术标准设置航空障碍灯、标志和警示球，并使其保持正常显示状态。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aeaff8dfa986_38 : Rule :=
  ⟨"对民用机场净空保护区域外可能影响飞行安全的高大建（构）筑物、架空线路以及其他设施", "产权单位或者管理单位", "", "按照国家有关规定和技术标准设置航空障碍灯、标志和警示球，并使其保持正常显示状态", .duty⟩
theorem rule_aeaff8dfa986_38 (e : Evidence) :
    review check_aeaff8dfa986_38 e = outcome check_aeaff8dfa986_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_aeaff8dfa986_38.context = .yes ∧ e.party check_aeaff8dfa986_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aeaff8dfa986_38.action = .yes ∧ qualification check_aeaff8dfa986_38 e = .yes :=
  review_iff check_aeaff8dfa986_38 e
example : tests check_aeaff8dfa986_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第十七条（节选）　市气象主管部门所属的气象台站，为国家机关指挥防灾减灾、组织经济建设提供的气象信息服务，应当及时、无偿提供。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bedca01ab4e9_17 : Rule :=
  ⟨"市气象主管部门所属的气象台站，为国家机关指挥防灾减灾、组织经济建设提供的气象信息服务，", "本分句依上下文确定的适用主体", "", "及时、无偿提供", .duty⟩
theorem rule_bedca01ab4e9_17 (e : Evidence) :
    review check_bedca01ab4e9_17 e = outcome check_bedca01ab4e9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bedca01ab4e9_17.context = .yes ∧ e.party check_bedca01ab4e9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bedca01ab4e9_17.action = .yes ∧ qualification check_bedca01ab4e9_17 e = .yes :=
  review_iff check_bedca01ab4e9_17 e
example : tests check_bedca01ab4e9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第三十条（节选）　大雾、霾多发区域的各级人民政府及有关部门和单位应当建设和完善机场、高速公路、航道、港口等重要场所和交通要道的大雾、霾监测和防护等设施，并在大雾、霾天气期间，适时做好信息发布及公开、交通疏导、人工影响天气作业、限制污染物排放、减少户外活动等防范工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_655ed2704514_30 : Rule :=
  ⟨"大雾、霾多发区域的各级人民政府及有关部门和单位", "大雾、霾多发区域的各级人民政府及有关部门和单位", "", "建设和完善机场、高速公路、航道、港口等重要场所和交通要道的大雾、霾监测和防护等设施，并在大雾、霾天气期间，适时做好信息发布及公开、交通疏导、人工影响天气作业、限制污染物排放、减少户外活动等防范工作", .duty⟩
theorem rule_655ed2704514_30 (e : Evidence) :
    review check_655ed2704514_30 e = outcome check_655ed2704514_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_655ed2704514_30.context = .yes ∧ e.party check_655ed2704514_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655ed2704514_30.action = .yes ∧ qualification check_655ed2704514_30 e = .yes :=
  review_iff check_655ed2704514_30 e
example : tests check_655ed2704514_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第二十四条（节选）　渔船在通航水域内进行捕捞作业，不得妨碍船舶航行安全。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ab1719119f5_24 : Rule :=
  ⟨"渔船在通航水域内进行捕捞作业，", "本分句依上下文确定的适用主体", "", "妨碍船舶航行安全", .ban⟩
theorem rule_9ab1719119f5_24 (e : Evidence) :
    review check_9ab1719119f5_24 e = outcome check_9ab1719119f5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ab1719119f5_24.context = .yes ∧ e.party check_9ab1719119f5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ab1719119f5_24.action = .yes ∧ qualification check_9ab1719119f5_24 e = .yes :=
  review_iff check_9ab1719119f5_24 e
example : tests check_9ab1719119f5_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第二十六条（节选）　进行气象观测、测量、地质调查和航道日常养护，以及大面积清除水面垃圾等影响通航安全的作业，应当在作业前向海事管理机构备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ab1719119f5_26 : Rule :=
  ⟨"进行气象观测、测量、地质调查和航道日常养护，以及大面积清除水面垃圾等影响通航安全的作业，", "本分句依上下文确定的适用主体", "", "在作业前向海事管理机构备案", .duty⟩
theorem rule_9ab1719119f5_26 (e : Evidence) :
    review check_9ab1719119f5_26 e = outcome check_9ab1719119f5_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ab1719119f5_26.context = .yes ∧ e.party check_9ab1719119f5_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ab1719119f5_26.action = .yes ∧ qualification check_9ab1719119f5_26 e = .yes :=
  review_iff check_9ab1719119f5_26 e
example : tests check_9ab1719119f5_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第三十二条（节选）　发生水上交通安全事故的船舶、浮动设施在事故调查期间，未提供担保或者未经海事管理机构同意，不得离开海事管理机构指定地点。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ab1719119f5_32 : Rule :=
  ⟨"发生水上交通安全事故的船舶、浮动设施在事故调查期间，未提供担保或者未经海事管理机构同意，", "本分句依上下文确定的适用主体", "", "离开海事管理机构指定地点", .ban⟩
theorem rule_9ab1719119f5_32 (e : Evidence) :
    review check_9ab1719119f5_32 e = outcome check_9ab1719119f5_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ab1719119f5_32.context = .yes ∧ e.party check_9ab1719119f5_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ab1719119f5_32.action = .yes ∧ qualification check_9ab1719119f5_32 e = .yes :=
  review_iff check_9ab1719119f5_32 e
example : tests check_9ab1719119f5_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第十三条（节选）　游艇俱乐部或者其他负责游艇管理的企事业单位、个人，应当按照有关法律、法规规定，落实游艇治安安全管理措施，做好游艇航行和乘员情况记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52985f94780a_13 : Rule :=
  ⟨"游艇俱乐部或者其他负责游艇管理的企事业单位、个人，", "本分句依上下文确定的适用主体", "", "按照有关法律、法规规定，落实游艇治安安全管理措施，做好游艇航行和乘员情况记录", .duty⟩
theorem rule_52985f94780a_13 (e : Evidence) :
    review check_52985f94780a_13 e = outcome check_52985f94780a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_52985f94780a_13.context = .yes ∧ e.party check_52985f94780a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52985f94780a_13.action = .yes ∧ qualification check_52985f94780a_13 e = .yes :=
  review_iff check_52985f94780a_13 e
example : tests check_52985f94780a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第二十五条（节选）　从事打捞业的单位或者个人，应当依法从事打捞作业并建立打捞物品登记制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52985f94780a_25 : Rule :=
  ⟨"从事打捞业的单位或者个人，", "本分句依上下文确定的适用主体", "依法", "从事打捞作业并建立打捞物品登记制度", .duty⟩
theorem rule_52985f94780a_25 (e : Evidence) :
    review check_52985f94780a_25 e = outcome check_52985f94780a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_52985f94780a_25.context = .yes ∧ e.party check_52985f94780a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52985f94780a_25.action = .yes ∧ qualification check_52985f94780a_25 e = .yes :=
  review_iff check_52985f94780a_25 e
example : tests check_52985f94780a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第三十一条（节选）　经上级公安机关和同级人民政府批准，县级以上公安机关对水域严重危害社会治安秩序的突发事件，可以根据情况实行现场管制，并通知相关部门予以协助。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52985f94780a_31 : Rule :=
  ⟨"经上级公安机关和同级人民政府批准，县级以上公安机关对水域严重危害社会治安秩序的突发事件，", "本分句依上下文确定的适用主体", "", "根据情况实行现场管制，并通知相关部门予以协助", .choice⟩
theorem rule_52985f94780a_31 (e : Evidence) :
    review check_52985f94780a_31 e = outcome check_52985f94780a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_52985f94780a_31.context = .yes ∧ e.party check_52985f94780a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52985f94780a_31.action = .yes ∧ qualification check_52985f94780a_31 e = .yes :=
  review_iff check_52985f94780a_31 e
example : tests check_52985f94780a_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第二十七条（节选）　化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，应当采取防渗漏、防垮塌等措施，并建设地下水水质监测井进行监测，防止地下水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2ce1adef102_27 : Rule :=
  ⟨"化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，", "本分句依上下文确定的适用主体", "", "采取防渗漏、防垮塌等措施，并建设地下水水质监测井进行监测，防止地下水污染", .duty⟩
theorem rule_a2ce1adef102_27 (e : Evidence) :
    review check_a2ce1adef102_27 e = outcome check_a2ce1adef102_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2ce1adef102_27.context = .yes ∧ e.party check_a2ce1adef102_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2ce1adef102_27.action = .yes ∧ qualification check_a2ce1adef102_27 e = .yes :=
  review_iff check_a2ce1adef102_27 e
example : tests check_a2ce1adef102_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第三十六条（节选）　船舶航行、停泊、作业，应当按照国家有关规定配置和运行相应的防污设备和器材，并持有合法有效的防治水域环境污染的证书与文书，防止船舶污染物污染水体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2ce1adef102_36 : Rule :=
  ⟨"船舶航行、停泊、作业，", "本分句依上下文确定的适用主体", "", "按照国家有关规定配置和运行相应的防污设备和器材，并持有合法有效的防治水域环境污染的证书与文书，防止船舶污染物污染水体", .duty⟩
theorem rule_a2ce1adef102_36 (e : Evidence) :
    review check_a2ce1adef102_36 e = outcome check_a2ce1adef102_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2ce1adef102_36.context = .yes ∧ e.party check_a2ce1adef102_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2ce1adef102_36.action = .yes ∧ qualification check_a2ce1adef102_36 e = .yes :=
  review_iff check_a2ce1adef102_36 e
example : tests check_a2ce1adef102_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第四十四条（节选）　区县（自治县）农业农村部门编制的本行政区域内畜禽养殖发展规划和养殖水域滩涂规划应当考虑水环境保护的需要，并与畜禽养殖污染防治规划相衔接。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2ce1adef102_44 : Rule :=
  ⟨"区县（自治县）农业农村部门编制的本行政区域内畜禽养殖发展规划和养殖水域滩涂规划", "区县（自治县）农业农村部门编制的本行政区域内畜禽养殖发展规划和养殖水域滩涂规划", "", "考虑水环境保护的需要，并与畜禽养殖污染防治规划相衔接", .duty⟩
theorem rule_a2ce1adef102_44 (e : Evidence) :
    review check_a2ce1adef102_44 e = outcome check_a2ce1adef102_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2ce1adef102_44.context = .yes ∧ e.party check_a2ce1adef102_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2ce1adef102_44.action = .yes ∧ qualification check_a2ce1adef102_44 e = .yes :=
  review_iff check_a2ce1adef102_44 e
example : tests check_a2ce1adef102_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第七条（节选）　市、区县（自治县）人民政府和有关部门应当建立畅通高效、绿色智慧、安全韧性、保障有力的现代化航运体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe14586dbbc0_7 : Rule :=
  ⟨"市、区县（自治县）人民政府和有关部门", "市、区县（自治县）人民政府和有关部门", "", "建立畅通高效、绿色智慧、安全韧性、保障有力的现代化航运体系", .duty⟩
theorem rule_fe14586dbbc0_7 (e : Evidence) :
    review check_fe14586dbbc0_7 e = outcome check_fe14586dbbc0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe14586dbbc0_7.context = .yes ∧ e.party check_fe14586dbbc0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe14586dbbc0_7.action = .yes ∧ qualification check_fe14586dbbc0_7 e = .yes :=
  review_iff check_fe14586dbbc0_7 e
example : tests check_fe14586dbbc0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第二十四条（节选）　建设跨河、穿河、穿堤、临河的桥涵、码头、道路、渡口、管道、缆线、取水、排水等工程设施（以下统称涉河建设项目），建设单位应当在项目开工建设前将涉河建设方案及防洪评价报告报区县（自治县）水行政主管部门批准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d67616795869_24 : Rule :=
  ⟨"建设跨河、穿河、穿堤、临河的桥涵、码头、道路、渡口、管道、缆线、取水、排水等工程设施（以下统称涉河建设项目）", "建设单位", "", "在项目开工建设前将涉河建设方案及防洪评价报告报区县（自治县）水行政主管部门批准", .duty⟩
theorem rule_d67616795869_24 (e : Evidence) :
    review check_d67616795869_24 e = outcome check_d67616795869_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d67616795869_24.context = .yes ∧ e.party check_d67616795869_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d67616795869_24.action = .yes ∧ qualification check_d67616795869_24 e = .yes :=
  review_iff check_d67616795869_24 e
example : tests check_d67616795869_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第二十九条（节选）　从事医疗、美容等服务业的经营者，应当具备相应的技术、设备条件，保证安全和服务质量，按国家规定或约定的标准收取费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_04601ef9c3f2_29 : Rule :=
  ⟨"从事医疗、美容等服务业的经营者，", "本分句依上下文确定的适用主体", "", "具备相应的技术、设备条件，保证安全和服务质量，按国家规定或约定的标准收取费用", .duty⟩
theorem rule_04601ef9c3f2_29 (e : Evidence) :
    review check_04601ef9c3f2_29 e = outcome check_04601ef9c3f2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_04601ef9c3f2_29.context = .yes ∧ e.party check_04601ef9c3f2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04601ef9c3f2_29.action = .yes ∧ qualification check_04601ef9c3f2_29 e = .yes :=
  review_iff check_04601ef9c3f2_29 e
example : tests check_04601ef9c3f2_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第二十二条（节选）　非住宅区的物业服务企业应当按照法律、法规规定和物业服务合同约定履行相关消防安全责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e044c29a15fc_22 : Rule :=
  ⟨"非住宅区的物业服务企业", "非住宅区的物业服务企业", "", "按照法律、法规规定和物业服务合同约定履行相关消防安全责任", .duty⟩
theorem rule_e044c29a15fc_22 (e : Evidence) :
    review check_e044c29a15fc_22 e = outcome check_e044c29a15fc_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e044c29a15fc_22.context = .yes ∧ e.party check_e044c29a15fc_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e044c29a15fc_22.action = .yes ∧ qualification check_e044c29a15fc_22 e = .yes :=
  review_iff check_e044c29a15fc_22 e
example : tests check_e044c29a15fc_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第二十四条（节选）　监护人应当对被监护人进行消防安全教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e044c29a15fc_24 : Rule :=
  ⟨"监护人", "本分句依上下文确定的适用主体", "", "对被监护人进行消防安全教育", .duty⟩
theorem rule_e044c29a15fc_24 (e : Evidence) :
    review check_e044c29a15fc_24 e = outcome check_e044c29a15fc_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e044c29a15fc_24.context = .yes ∧ e.party check_e044c29a15fc_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e044c29a15fc_24.action = .yes ∧ qualification check_e044c29a15fc_24 e = .yes :=
  review_iff check_e044c29a15fc_24 e
example : tests check_e044c29a15fc_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第四十六条（节选）　利用现代信息技术开展消防安全管理、提供技术服务的单位，应当按照法律、法规和合同约定履行消防安全责任，并按照有关规定向消防救援机构提供消防安全管理信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e044c29a15fc_46 : Rule :=
  ⟨"利用现代信息技术开展消防安全管理、提供技术服务的单位，", "本分句依上下文确定的适用主体", "", "按照法律、法规和合同约定履行消防安全责任，并按照有关规定向消防救援机构提供消防安全管理信息", .duty⟩
theorem rule_e044c29a15fc_46 (e : Evidence) :
    review check_e044c29a15fc_46 e = outcome check_e044c29a15fc_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_e044c29a15fc_46.context = .yes ∧ e.party check_e044c29a15fc_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e044c29a15fc_46.action = .yes ∧ qualification check_e044c29a15fc_46 e = .yes :=
  review_iff check_e044c29a15fc_46 e
example : tests check_e044c29a15fc_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第五十条（节选）　保险机构可以对投保单位进行火灾风险评估，将火灾相关保险费率和单位消防安全状况联系浮动，促进投保单位提高消防安全管理水平。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e044c29a15fc_50 : Rule :=
  ⟨"保险机构", "保险机构", "", "对投保单位进行火灾风险评估，将火灾相关保险费率和单位消防安全状况联系浮动，促进投保单位提高消防安全管理水平", .choice⟩
theorem rule_e044c29a15fc_50 (e : Evidence) :
    review check_e044c29a15fc_50 e = outcome check_e044c29a15fc_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_e044c29a15fc_50.context = .yes ∧ e.party check_e044c29a15fc_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e044c29a15fc_50.action = .yes ∧ qualification check_e044c29a15fc_50 e = .yes :=
  review_iff check_e044c29a15fc_50 e
example : tests check_e044c29a15fc_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第五十六条（节选）　交通管理指挥人员应当保证消防车、消防艇迅速通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e044c29a15fc_56 : Rule :=
  ⟨"交通管理指挥人员", "交通管理指挥人员", "", "保证消防车、消防艇迅速通行", .duty⟩
theorem rule_e044c29a15fc_56 (e : Evidence) :
    review check_e044c29a15fc_56 e = outcome check_e044c29a15fc_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_e044c29a15fc_56.context = .yes ∧ e.party check_e044c29a15fc_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e044c29a15fc_56.action = .yes ∧ qualification check_e044c29a15fc_56 e = .yes :=
  review_iff check_e044c29a15fc_56 e
example : tests check_e044c29a15fc_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第二十三条（节选）　安全评价中发现设施设备存在危险的，应当立即停止使用，予以更换或修复，并采取相应的安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd55c1200222_23 : Rule :=
  ⟨"安全评价中发现设施设备存在危险的，", "本分句依上下文确定的适用主体", "立即", "停止使用，予以更换或修复，并采取相应的安全措施", .duty⟩
theorem rule_cd55c1200222_23 (e : Evidence) :
    review check_cd55c1200222_23 e = outcome check_cd55c1200222_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd55c1200222_23.context = .yes ∧ e.party check_cd55c1200222_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd55c1200222_23.action = .yes ∧ qualification check_cd55c1200222_23 e = .yes :=
  review_iff check_cd55c1200222_23 e
example : tests check_cd55c1200222_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第三条（节选）　江河、湖泊等的湿地保护、利用及相关管理活动还应当适用水资源管理、防洪、水污染防治、长江保护、渔业等有关法律的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9640681e89ec_3 : Rule :=
  ⟨"江河、湖泊等的湿地保护、利用及相关管理活动还", "本分句依上下文确定的适用主体", "", "适用水资源管理、防洪、水污染防治、长江保护、渔业等有关法律的规定", .duty⟩
theorem rule_9640681e89ec_3 (e : Evidence) :
    review check_9640681e89ec_3 e = outcome check_9640681e89ec_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9640681e89ec_3.context = .yes ∧ e.party check_9640681e89ec_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9640681e89ec_3.action = .yes ∧ qualification check_9640681e89ec_3 e = .yes :=
  review_iff check_9640681e89ec_3 e
example : tests check_9640681e89ec_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第十条（节选）　烟叶收购人员在收购烟叶工作中，应严格执行计量标准和质量等级标准，秉公办事，不得利用职权收受钱物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a833291cc530_10 : Rule :=
  ⟨"烟叶收购人员在收购烟叶工作中，应严格执行计量标准和质量等级标准，秉公办事，", "本分句依上下文确定的适用主体", "", "利用职权收受钱物", .ban⟩
theorem rule_a833291cc530_10 (e : Evidence) :
    review check_a833291cc530_10 e = outcome check_a833291cc530_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a833291cc530_10.context = .yes ∧ e.party check_a833291cc530_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a833291cc530_10.action = .yes ∧ qualification check_a833291cc530_10 e = .yes :=
  review_iff check_a833291cc530_10 e
example : tests check_a833291cc530_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第四十三条（节选）　特种设备检验、检测机构应当在核准的范围内从事检验、检测活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27101f8a98b3_43 : Rule :=
  ⟨"特种设备检验、检测机构", "特种设备检验、检测机构", "", "在核准的范围内从事检验、检测活动", .duty⟩
theorem rule_27101f8a98b3_43 (e : Evidence) :
    review check_27101f8a98b3_43 e = outcome check_27101f8a98b3_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_27101f8a98b3_43.context = .yes ∧ e.party check_27101f8a98b3_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27101f8a98b3_43.action = .yes ∧ qualification check_27101f8a98b3_43 e = .yes :=
  review_iff check_27101f8a98b3_43 e
example : tests check_27101f8a98b3_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第二十二条（节选）　建设项目中的污染防治设施，应当与主体工程同时设计、同时施工、同时投产使用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35b3ceb95a12_22 : Rule :=
  ⟨"建设项目中的污染防治设施，", "本分句依上下文确定的适用主体", "", "与主体工程同时设计、同时施工、同时投产使用", .duty⟩
theorem rule_35b3ceb95a12_22 (e : Evidence) :
    review check_35b3ceb95a12_22 e = outcome check_35b3ceb95a12_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b3ceb95a12_22.context = .yes ∧ e.party check_35b3ceb95a12_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b3ceb95a12_22.action = .yes ∧ qualification check_35b3ceb95a12_22 e = .yes :=
  review_iff check_35b3ceb95a12_22 e
example : tests check_35b3ceb95a12_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第三十七条（节选）　市、区县（自治县）人民政府应当加强对重点区域、重点流域、重点行业的污染控制，鼓励和支持无污染或者轻污染产业的发展，鼓励生态环境污染第三方治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35b3ceb95a12_37 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "加强对重点区域、重点流域、重点行业的污染控制，鼓励和支持无污染或者轻污染产业的发展，鼓励生态环境污染第三方治理", .duty⟩
theorem rule_35b3ceb95a12_37 (e : Evidence) :
    review check_35b3ceb95a12_37 e = outcome check_35b3ceb95a12_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b3ceb95a12_37.context = .yes ∧ e.party check_35b3ceb95a12_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b3ceb95a12_37.action = .yes ∧ qualification check_35b3ceb95a12_37 e = .yes :=
  review_iff check_35b3ceb95a12_37 e
example : tests check_35b3ceb95a12_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第五十六条（节选）　本市将耕地和集中式饮用水水源地周边陆域地带等区域划定为土壤环境保护优先区域，该区域内不得新建有色金属、皮革制品、石油煤炭、化工医药、铅蓄电池制造等项目。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35b3ceb95a12_56 : Rule :=
  ⟨"本市将耕地和集中式饮用水水源地周边陆域地带等区域划定为土壤环境保护优先区域，该区域内", "本分句依上下文确定的适用主体", "", "新建有色金属、皮革制品、石油煤炭、化工医药、铅蓄电池制造等项目", .ban⟩
theorem rule_35b3ceb95a12_56 (e : Evidence) :
    review check_35b3ceb95a12_56 e = outcome check_35b3ceb95a12_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b3ceb95a12_56.context = .yes ∧ e.party check_35b3ceb95a12_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b3ceb95a12_56.action = .yes ∧ qualification check_35b3ceb95a12_56 e = .yes :=
  review_iff check_35b3ceb95a12_56 e
example : tests check_35b3ceb95a12_56 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第八十一条（节选）　市、区县（自治县）人民政府应当将饮用水水源保护区、人口集中区以及其他需要特殊保护的区域，划定为畜禽禁养区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35b3ceb95a12_81 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "将饮用水水源保护区、人口集中区以及其他需要特殊保护的区域，划定为畜禽禁养区", .duty⟩
theorem rule_35b3ceb95a12_81 (e : Evidence) :
    review check_35b3ceb95a12_81 e = outcome check_35b3ceb95a12_81.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b3ceb95a12_81.context = .yes ∧ e.party check_35b3ceb95a12_81.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b3ceb95a12_81.action = .yes ∧ qualification check_35b3ceb95a12_81 e = .yes :=
  review_iff check_35b3ceb95a12_81 e
example : tests check_35b3ceb95a12_81 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第三十一条（节选）　在开采主要矿产资源的同时，对具有工业价值的共生和伴生矿产应当统一规划，综合开采，综合利用，防止浪费；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a8481b08d26_31 : Rule :=
  ⟨"在开采主要矿产资源的同时，对具有工业价值的共生和伴生矿产", "本分句依上下文确定的适用主体", "", "统一规划，综合开采，综合利用，防止浪费", .duty⟩
theorem rule_6a8481b08d26_31 (e : Evidence) :
    review check_6a8481b08d26_31 e = outcome check_6a8481b08d26_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a8481b08d26_31.context = .yes ∧ e.party check_6a8481b08d26_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a8481b08d26_31.action = .yes ∧ qualification check_6a8481b08d26_31 e = .yes :=
  review_iff check_6a8481b08d26_31 e
example : tests check_6a8481b08d26_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第二十条（节选）　销售的种子应当符合国家或者行业标准，附有符合国家规定的种子标签和使用说明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6e075c21a58_20 : Rule :=
  ⟨"销售的种子", "本分句依上下文确定的适用主体", "", "符合国家或者行业标准，附有符合国家规定的种子标签和使用说明", .duty⟩
theorem rule_a6e075c21a58_20 (e : Evidence) :
    review check_a6e075c21a58_20 e = outcome check_a6e075c21a58_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6e075c21a58_20.context = .yes ∧ e.party check_a6e075c21a58_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6e075c21a58_20.action = .yes ∧ qualification check_a6e075c21a58_20 e = .yes :=
  review_iff check_a6e075c21a58_20 e
example : tests check_a6e075c21a58_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第十一条（节选）　科学技术协会、社会科学界联合会是科普工作的主要社会力量，应当发挥各自优势，组织开展群众性、社会性、经常性的科普活动，支持有关社会组织和企业事业单位开展科普活动，协助政府制定科普工作规划，为政府科普工作提供建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d5068a3b091_11 : Rule :=
  ⟨"科学技术协会、社会科学界联合会是科普工作的主要社会力量，", "本分句依上下文确定的适用主体", "", "发挥各自优势，组织开展群众性、社会性、经常性的科普活动，支持有关社会组织和企业事业单位开展科普活动，协助政府制定科普工作规划，为政府科普工作提供建议", .duty⟩
theorem rule_2d5068a3b091_11 (e : Evidence) :
    review check_2d5068a3b091_11 e = outcome check_2d5068a3b091_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d5068a3b091_11.context = .yes ∧ e.party check_2d5068a3b091_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d5068a3b091_11.action = .yes ∧ qualification check_2d5068a3b091_11 e = .yes :=
  review_iff check_2d5068a3b091_11 e
example : tests check_2d5068a3b091_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第十八条（节选）　产业园区应当面向公众集中展示高新技术产品和成果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d5068a3b091_18 : Rule :=
  ⟨"产业园区", "本分句依上下文确定的适用主体", "", "面向公众集中展示高新技术产品和成果", .duty⟩
theorem rule_2d5068a3b091_18 (e : Evidence) :
    review check_2d5068a3b091_18 e = outcome check_2d5068a3b091_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d5068a3b091_18.context = .yes ∧ e.party check_2d5068a3b091_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d5068a3b091_18.action = .yes ∧ qualification check_2d5068a3b091_18 e = .yes :=
  review_iff check_2d5068a3b091_18 e
example : tests check_2d5068a3b091_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第二十二条（节选）　医院、广场、公园、商场、机场、车站、码头、体育场馆、影剧院、风景名胜区等经营管理单位，应当在其公共场所设立科普宣传栏、橱窗等开展科普活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d5068a3b091_22 : Rule :=
  ⟨"医院、广场、公园、商场、机场、车站、码头、体育场馆、影剧院、风景名胜区等经营管理单位，", "本分句依上下文确定的适用主体", "", "在其公共场所设立科普宣传栏、橱窗等开展科普活动", .duty⟩
theorem rule_2d5068a3b091_22 (e : Evidence) :
    review check_2d5068a3b091_22 e = outcome check_2d5068a3b091_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d5068a3b091_22.context = .yes ∧ e.party check_2d5068a3b091_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d5068a3b091_22.action = .yes ∧ qualification check_2d5068a3b091_22 e = .yes :=
  review_iff check_2d5068a3b091_22 e
example : tests check_2d5068a3b091_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第十一条（节选）　市人民政府应当布局建设重大科研基础设施，强化科研基础条件支撑，设立市自然科学基金支持基础科学、前沿交叉科学和应用基础研究。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d8cb914bc4c_11 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "布局建设重大科研基础设施，强化科研基础条件支撑，设立市自然科学基金支持基础科学、前沿交叉科学和应用基础研究", .duty⟩
theorem rule_5d8cb914bc4c_11 (e : Evidence) :
    review check_5d8cb914bc4c_11 e = outcome check_5d8cb914bc4c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d8cb914bc4c_11.context = .yes ∧ e.party check_5d8cb914bc4c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d8cb914bc4c_11.action = .yes ∧ qualification check_5d8cb914bc4c_11 e = .yes :=
  review_iff check_5d8cb914bc4c_11 e
example : tests check_5d8cb914bc4c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第四条（节选）　突发事件应对工作应当坚持中国共产党的领导，贯彻总体国家安全观，统筹发展与安全；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_423c1931157d_4 : Rule :=
  ⟨"突发事件应对工作", "突发事件应对工作", "", "坚持中国共产党的领导，贯彻总体国家安全观，统筹发展与安全", .duty⟩
theorem rule_423c1931157d_4 (e : Evidence) :
    review check_423c1931157d_4 e = outcome check_423c1931157d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_423c1931157d_4.context = .yes ∧ e.party check_423c1931157d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423c1931157d_4.action = .yes ∧ qualification check_423c1931157d_4 e = .yes :=
  review_iff check_423c1931157d_4 e
example : tests check_423c1931157d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第十六条（节选）　突发事件应急指挥机构在突发事件应对过程中可以依法发布有关突发事件应对的决定、命令、措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_423c1931157d_16 : Rule :=
  ⟨"突发事件应急指挥机构在突发事件应对过程中", "本分句依上下文确定的适用主体", "依法", "发布有关突发事件应对的决定、命令、措施", .choice⟩
theorem rule_423c1931157d_16 (e : Evidence) :
    review check_423c1931157d_16 e = outcome check_423c1931157d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_423c1931157d_16.context = .yes ∧ e.party check_423c1931157d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423c1931157d_16.action = .yes ∧ qualification check_423c1931157d_16 e = .yes :=
  review_iff check_423c1931157d_16 e
example : tests check_423c1931157d_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第二十一条（节选）　应急预案制定单位应当按照有关规定组织开展应急演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_423c1931157d_21 : Rule :=
  ⟨"应急预案制定单位", "应急预案制定单位", "", "按照有关规定组织开展应急演练", .duty⟩
theorem rule_423c1931157d_21 (e : Evidence) :
    review check_423c1931157d_21 e = outcome check_423c1931157d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_423c1931157d_21.context = .yes ∧ e.party check_423c1931157d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423c1931157d_21.action = .yes ∧ qualification check_423c1931157d_21 e = .yes :=
  review_iff check_423c1931157d_21 e
example : tests check_423c1931157d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第四十四条（节选）　市、区县（自治县）人民政府应当及时汇总分析突发事件隐患和监测信息，必要时组织相关部门、专业技术人员、专家学者进行会商，对发生突发事件的可能性及其可能造成的影响进行评估；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_423c1931157d_44 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "及时", "汇总分析突发事件隐患和监测信息，必要时组织相关部门、专业技术人员、专家学者进行会商，对发生突发事件的可能性及其可能造成的影响进行评估", .duty⟩
theorem rule_423c1931157d_44 (e : Evidence) :
    review check_423c1931157d_44 e = outcome check_423c1931157d_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_423c1931157d_44.context = .yes ∧ e.party check_423c1931157d_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423c1931157d_44.action = .yes ∧ qualification check_423c1931157d_44 e = .yes :=
  review_iff check_423c1931157d_44 e
example : tests check_423c1931157d_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第五十七条（节选）　制定突发事件现场处置方案应当优先考虑受突发事件危害人员的救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_423c1931157d_57 : Rule :=
  ⟨"制定突发事件现场处置方案", "制定突发事件现场处置方案", "优先", "考虑受突发事件危害人员的救助", .duty⟩
theorem rule_423c1931157d_57 (e : Evidence) :
    review check_423c1931157d_57 e = outcome check_423c1931157d_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_423c1931157d_57.context = .yes ∧ e.party check_423c1931157d_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423c1931157d_57.action = .yes ∧ qualification check_423c1931157d_57 e = .yes :=
  review_iff check_423c1931157d_57 e
example : tests check_423c1931157d_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第二十七条（节选）　所在学校或者单位、当地公安机关送诊的，应当通知其近亲属。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2c7177e9fd0_27 : Rule :=
  ⟨"所在学校或者单位、当地公安机关送诊的，", "本分句依上下文确定的适用主体", "", "通知其近亲属", .duty⟩
theorem rule_a2c7177e9fd0_27 (e : Evidence) :
    review check_a2c7177e9fd0_27 e = outcome check_a2c7177e9fd0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c7177e9fd0_27.context = .yes ∧ e.party check_a2c7177e9fd0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c7177e9fd0_27.action = .yes ∧ qualification check_a2c7177e9fd0_27 e = .yes :=
  review_iff check_a2c7177e9fd0_27 e
example : tests check_a2c7177e9fd0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第四十三条（节选）　区县（自治县）人民政府可以通过以奖代补等方式推动严重精神障碍患者的监护人履行监护责任。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2c7177e9fd0_43 : Rule :=
  ⟨"区县（自治县）人民政府", "区县（自治县）人民政府", "", "通过以奖代补等方式推动严重精神障碍患者的监护人履行监护责任", .choice⟩
theorem rule_a2c7177e9fd0_43 (e : Evidence) :
    review check_a2c7177e9fd0_43 e = outcome check_a2c7177e9fd0_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c7177e9fd0_43.context = .yes ∧ e.party check_a2c7177e9fd0_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c7177e9fd0_43.action = .yes ∧ qualification check_a2c7177e9fd0_43 e = .yes :=
  review_iff check_a2c7177e9fd0_43 e
example : tests check_a2c7177e9fd0_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第四十五条（节选）　医疗保障部门应当会同卫生健康、民政、财政等部门和单位，建立健全精神障碍患者医疗费用即时结报系统，实行医保支付、医疗救助等一站式结算，完善异地就医直接结算制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2c7177e9fd0_45 : Rule :=
  ⟨"医疗保障部门", "医疗保障部门", "", "会同卫生健康、民政、财政等部门和单位，建立健全精神障碍患者医疗费用即时结报系统，实行医保支付、医疗救助等一站式结算，完善异地就医直接结算制度", .duty⟩
theorem rule_a2c7177e9fd0_45 (e : Evidence) :
    review check_a2c7177e9fd0_45 e = outcome check_a2c7177e9fd0_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c7177e9fd0_45.context = .yes ∧ e.party check_a2c7177e9fd0_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c7177e9fd0_45.action = .yes ∧ qualification check_a2c7177e9fd0_45 e = .yes :=
  review_iff check_a2c7177e9fd0_45 e
example : tests check_a2c7177e9fd0_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第九条（节选）　根据保护工作的实际需要，市、区县（自治县）人民政府可以对不可移动红色资源划定必要的保护范围，并予以公布。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_460a103c8bc2_9 : Rule :=
  ⟨"根据保护工作的实际需要", "市、区县（自治县）人民政府", "", "对不可移动红色资源划定必要的保护范围，并予以公布", .choice⟩
theorem rule_460a103c8bc2_9 (e : Evidence) :
    review check_460a103c8bc2_9 e = outcome check_460a103c8bc2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_460a103c8bc2_9.context = .yes ∧ e.party check_460a103c8bc2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_460a103c8bc2_9.action = .yes ∧ qualification check_460a103c8bc2_9 e = .yes :=
  review_iff check_460a103c8bc2_9 e
example : tests check_460a103c8bc2_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第二十八条（节选）　市、区县（自治县）人民政府统计机构和有关部门统计调查取得的统计资料，除依法保密的以外，应当及时公开，供社会公众查询。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_842985b7e795_28 : Rule :=
  ⟨"市、区县（自治县）人民政府统计机构和有关部门统计调查取得的统计资料，除依法保密的以外，", "本分句依上下文确定的适用主体", "及时", "公开，供社会公众查询", .duty⟩
theorem rule_842985b7e795_28 (e : Evidence) :
    review check_842985b7e795_28 e = outcome check_842985b7e795_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_842985b7e795_28.context = .yes ∧ e.party check_842985b7e795_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_842985b7e795_28.action = .yes ∧ qualification check_842985b7e795_28 e = .yes :=
  review_iff check_842985b7e795_28 e
example : tests check_842985b7e795_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第二十二条（节选）　铁路、公路、江河、湖泊、水库、渠道的防护林，应当保持林种结构稳定和景观稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a51f6bb66ea_22 : Rule :=
  ⟨"铁路、公路、江河、湖泊、水库、渠道的防护林，", "本分句依上下文确定的适用主体", "", "保持林种结构稳定和景观稳定", .duty⟩
theorem rule_6a51f6bb66ea_22 (e : Evidence) :
    review check_6a51f6bb66ea_22 e = outcome check_6a51f6bb66ea_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a51f6bb66ea_22.context = .yes ∧ e.party check_6a51f6bb66ea_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a51f6bb66ea_22.action = .yes ∧ qualification check_6a51f6bb66ea_22 e = .yes :=
  review_iff check_6a51f6bb66ea_22 e
example : tests check_6a51f6bb66ea_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第五十条（节选）　各级人民政府和有关部门的服务窗口、城乡社区为民服务机构应当为老年人提供咨询引导、操作指导、优先办理等服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_829fc067c267_50 : Rule :=
  ⟨"各级人民政府和有关部门的服务窗口、城乡社区为民服务机构", "各级人民政府和有关部门的服务窗口、城乡社区为民服务机构", "", "为老年人提供咨询引导、操作指导、优先办理等服务", .duty⟩
theorem rule_829fc067c267_50 (e : Evidence) :
    review check_829fc067c267_50 e = outcome check_829fc067c267_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_829fc067c267_50.context = .yes ∧ e.party check_829fc067c267_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_829fc067c267_50.action = .yes ∧ qualification check_829fc067c267_50 e = .yes :=
  review_iff check_829fc067c267_50 e
example : tests check_829fc067c267_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第十九条（节选）　市、区县（自治县）人民政府或者其授权的指挥机构应当根据自然灾害监测预警信息和风险等级，及时组织有关部门和单位开展人员避险转移综合研判。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7204e72cd1df_19 : Rule :=
  ⟨"市、区县（自治县）人民政府或者其授权的指挥机构", "市、区县（自治县）人民政府或者其授权的指挥机构", "", "根据自然灾害监测预警信息和风险等级，及时组织有关部门和单位开展人员避险转移综合研判", .duty⟩
theorem rule_7204e72cd1df_19 (e : Evidence) :
    review check_7204e72cd1df_19 e = outcome check_7204e72cd1df_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7204e72cd1df_19.context = .yes ∧ e.party check_7204e72cd1df_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7204e72cd1df_19.action = .yes ∧ qualification check_7204e72cd1df_19 e = .yes :=
  review_iff check_7204e72cd1df_19 e
example : tests check_7204e72cd1df_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第九条（节选）　对容易发生艾滋病职业暴露的相关工作人员，可以在单位内部考核或者评优评先等方面给予适当照顾。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf2be12d91e4_9 : Rule :=
  ⟨"对容易发生艾滋病职业暴露的相关工作人员，", "本分句依上下文确定的适用主体", "", "在单位内部考核或者评优评先等方面给予适当照顾", .choice⟩
theorem rule_bf2be12d91e4_9 (e : Evidence) :
    review check_bf2be12d91e4_9 e = outcome check_bf2be12d91e4_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf2be12d91e4_9.context = .yes ∧ e.party check_bf2be12d91e4_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf2be12d91e4_9.action = .yes ∧ qualification check_bf2be12d91e4_9 e = .yes :=
  review_iff check_bf2be12d91e4_9 e
example : tests check_bf2be12d91e4_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第二十条（节选）　卫生健康、民政等部门和居民委员会、村民委员会、提供养老服务的机构应当采取多种形式向老年人宣传艾滋病防治法律、法规、政策和知识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf2be12d91e4_20 : Rule :=
  ⟨"卫生健康、民政等部门和居民委员会、村民委员会、提供养老服务的机构", "卫生健康、民政等部门和居民委员会、村民委员会、提供养老服务的机构", "", "采取多种形式向老年人宣传艾滋病防治法律、法规、政策和知识", .duty⟩
theorem rule_bf2be12d91e4_20 (e : Evidence) :
    review check_bf2be12d91e4_20 e = outcome check_bf2be12d91e4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf2be12d91e4_20.context = .yes ∧ e.party check_bf2be12d91e4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf2be12d91e4_20.action = .yes ∧ qualification check_bf2be12d91e4_20 e = .yes :=
  review_iff check_bf2be12d91e4_20 e
example : tests check_bf2be12d91e4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第三十九条（节选）　公安、司法行政等部门和单位应当在疾病预防控制部门的支持下，为监管场所内的感染者和病人提供规范治疗、综合干预。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf2be12d91e4_39 : Rule :=
  ⟨"公安、司法行政等部门和单位", "公安、司法行政等部门和单位", "", "在疾病预防控制部门的支持下，为监管场所内的感染者和病人提供规范治疗、综合干预", .duty⟩
theorem rule_bf2be12d91e4_39 (e : Evidence) :
    review check_bf2be12d91e4_39 e = outcome check_bf2be12d91e4_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf2be12d91e4_39.context = .yes ∧ e.party check_bf2be12d91e4_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf2be12d91e4_39.action = .yes ∧ qualification check_bf2be12d91e4_39 e = .yes :=
  review_iff check_bf2be12d91e4_39 e
example : tests check_bf2be12d91e4_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第四十一条（节选）　人力资源社会保障部门应当为有劳动能力且有就业意愿的感染者和病人提供就业帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf2be12d91e4_41 : Rule :=
  ⟨"人力资源社会保障部门", "人力资源社会保障部门", "", "为有劳动能力且有就业意愿的感染者和病人提供就业帮助", .duty⟩
theorem rule_bf2be12d91e4_41 (e : Evidence) :
    review check_bf2be12d91e4_41 e = outcome check_bf2be12d91e4_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf2be12d91e4_41.context = .yes ∧ e.party check_bf2be12d91e4_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf2be12d91e4_41.action = .yes ∧ qualification check_bf2be12d91e4_41 e = .yes :=
  review_iff check_bf2be12d91e4_41 e
example : tests check_bf2be12d91e4_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第十七条（节选）　市公安局在紧急情况下，可以在本市范围内就涉及计算机信息系统安全的特定事项发布专项通令。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8424cf1e4166_17 : Rule :=
  ⟨"市公安局在紧急情况下，", "本分句依上下文确定的适用主体", "", "在本市范围内就涉及计算机信息系统安全的特定事项发布专项通令", .choice⟩
theorem rule_8424cf1e4166_17 (e : Evidence) :
    review check_8424cf1e4166_17 e = outcome check_8424cf1e4166_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8424cf1e4166_17.context = .yes ∧ e.party check_8424cf1e4166_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8424cf1e4166_17.action = .yes ∧ qualification check_8424cf1e4166_17 e = .yes :=
  review_iff check_8424cf1e4166_17 e
example : tests check_8424cf1e4166_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第二十三条（节选）　当事人对公安机关依照本条例作出的具体行政行为不服的，可以依法申请行政复议或向人民法院提起行政诉讼。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8424cf1e4166_23 : Rule :=
  ⟨"当事人对公安机关依照本条例作出的具体行政行为不服的，", "本分句依上下文确定的适用主体", "依法", "申请行政复议或向人民法院提起行政诉讼", .choice⟩
theorem rule_8424cf1e4166_23 (e : Evidence) :
    review check_8424cf1e4166_23 e = outcome check_8424cf1e4166_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8424cf1e4166_23.context = .yes ∧ e.party check_8424cf1e4166_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8424cf1e4166_23.action = .yes ∧ qualification check_8424cf1e4166_23 e = .yes :=
  review_iff check_8424cf1e4166_23 e
example : tests check_8424cf1e4166_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第三十七条（节选）　重型货车、中型货车、低速货车、三轮汽车、牵引车、轮式专用机械车、拖拉机、摩托车，以及实习期驾驶人驾驶的机动车，应当在慢速车道行驶；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01e10a361e8c_37 : Rule :=
  ⟨"重型货车、中型货车、低速货车、三轮汽车、牵引车、轮式专用机械车、拖拉机、摩托车，以及实习期驾驶人驾驶的机动车，", "本分句依上下文确定的适用主体", "", "在慢速车道行驶", .duty⟩
theorem rule_01e10a361e8c_37 (e : Evidence) :
    review check_01e10a361e8c_37 e = outcome check_01e10a361e8c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_01e10a361e8c_37.context = .yes ∧ e.party check_01e10a361e8c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01e10a361e8c_37.action = .yes ∧ qualification check_01e10a361e8c_37 e = .yes :=
  review_iff check_01e10a361e8c_37 e
example : tests check_01e10a361e8c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第六十条（节选）　发生人身伤亡的交通事故，车辆驾驶人应当保护现场，立即抢救受伤人员，并迅速报告执勤的交通警察或者公安机关交通管理部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01e10a361e8c_60 : Rule :=
  ⟨"发生人身伤亡的交通事故，车辆驾驶人", "本分句依上下文确定的适用主体", "", "保护现场，立即抢救受伤人员，并迅速报告执勤的交通警察或者公安机关交通管理部门", .duty⟩
theorem rule_01e10a361e8c_60 (e : Evidence) :
    review check_01e10a361e8c_60 e = outcome check_01e10a361e8c_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_01e10a361e8c_60.context = .yes ∧ e.party check_01e10a361e8c_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01e10a361e8c_60.action = .yes ∧ qualification check_01e10a361e8c_60 e = .yes :=
  review_iff check_01e10a361e8c_60 e
example : tests check_01e10a361e8c_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第六十四条（节选）　交通事故事实无法查证的，经当事人申请，公安机关交通管理部门应当书面载明交通事故发生的时间、地点、当事人情况及调查得到的事实，在十日内分别送达当事人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01e10a361e8c_64 : Rule :=
  ⟨"交通事故事实无法查证的，经当事人申请", "公安机关交通管理部门", "", "书面载明交通事故发生的时间、地点、当事人情况及调查得到的事实，在十日内分别送达当事人", .duty⟩
theorem rule_01e10a361e8c_64 (e : Evidence) :
    review check_01e10a361e8c_64 e = outcome check_01e10a361e8c_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_01e10a361e8c_64.context = .yes ∧ e.party check_01e10a361e8c_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01e10a361e8c_64.action = .yes ∧ qualification check_01e10a361e8c_64 e = .yes :=
  review_iff check_01e10a361e8c_64 e
example : tests check_01e10a361e8c_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第六十六条（节选）　自行撤离现场的交通事故，当事人自行协商处理损害赔偿达成协议，需要公安机关交通管理部门出具相关赔偿手续的，公安机关交通管理部门应当及时派员核实并依法出具手续；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01e10a361e8c_66 : Rule :=
  ⟨"自行撤离现场的交通事故，当事人自行协商处理损害赔偿达成协议，需要公安机关交通管理部门出具相关赔偿手续的", "公安机关交通管理部门", "及时", "派员核实并依法出具手续", .duty⟩
theorem rule_01e10a361e8c_66 (e : Evidence) :
    review check_01e10a361e8c_66 e = outcome check_01e10a361e8c_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_01e10a361e8c_66.context = .yes ∧ e.party check_01e10a361e8c_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01e10a361e8c_66.action = .yes ∧ qualification check_01e10a361e8c_66 e = .yes :=
  review_iff check_01e10a361e8c_66 e
example : tests check_01e10a361e8c_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第七十四条（节选）　交通警察依法执行职务，受法律保护，公民、法人和其他组织应当给予支持和协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01e10a361e8c_74 : Rule :=
  ⟨"交通警察依法执行职务，受法律保护", "公民、法人和其他组织", "", "给予支持和协助", .duty⟩
theorem rule_01e10a361e8c_74 (e : Evidence) :
    review check_01e10a361e8c_74 e = outcome check_01e10a361e8c_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_01e10a361e8c_74.context = .yes ∧ e.party check_01e10a361e8c_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01e10a361e8c_74.action = .yes ∧ qualification check_01e10a361e8c_74 e = .yes :=
  review_iff check_01e10a361e8c_74 e
example : tests check_01e10a361e8c_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第三十条（节选）　危险货物托运人不得将危险货物交给不具备危险货运资格的承运人承运。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_054a00526d21_30 : Rule :=
  ⟨"危险货物托运人", "本分句依上下文确定的适用主体", "", "将危险货物交给不具备危险货运资格的承运人承运", .ban⟩
theorem rule_054a00526d21_30 (e : Evidence) :
    review check_054a00526d21_30 e = outcome check_054a00526d21_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_054a00526d21_30.context = .yes ∧ e.party check_054a00526d21_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_054a00526d21_30.action = .yes ∧ qualification check_054a00526d21_30 e = .yes :=
  review_iff check_054a00526d21_30 e
example : tests check_054a00526d21_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第二十六条（节选）　获取的人体器官应当通过国家人体器官分配与共享系统进行分配。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68808a260b78_26 : Rule :=
  ⟨"获取的人体器官", "本分句依上下文确定的适用主体", "", "通过国家人体器官分配与共享系统进行分配", .duty⟩
theorem rule_68808a260b78_26 (e : Evidence) :
    review check_68808a260b78_26 e = outcome check_68808a260b78_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_68808a260b78_26.context = .yes ∧ e.party check_68808a260b78_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68808a260b78_26.action = .yes ∧ qualification check_68808a260b78_26 e = .yes :=
  review_iff check_68808a260b78_26 e
example : tests check_68808a260b78_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第三十二条（节选）　道路交通事故等意外伤害案件处置中，遇有作出捐献意愿的事故受害者，交通部门和公安机关应当依法及时调解，以有利于遗体或者人体器官捐献。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68808a260b78_32 : Rule :=
  ⟨"道路交通事故等意外伤害案件处置中，遇有作出捐献意愿的事故受害者", "交通部门和公安机关", "依法及时", "调解，以有利于遗体或者人体器官捐献", .duty⟩
theorem rule_68808a260b78_32 (e : Evidence) :
    review check_68808a260b78_32 e = outcome check_68808a260b78_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_68808a260b78_32.context = .yes ∧ e.party check_68808a260b78_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68808a260b78_32.action = .yes ∧ qualification check_68808a260b78_32 e = .yes :=
  review_iff check_68808a260b78_32 e
example : tests check_68808a260b78_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第三十五条（节选）　市红十字会应当向遗体和人体器官捐献人家属颁发捐献荣誉证书；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68808a260b78_35 : Rule :=
  ⟨"市红十字会", "本分句依上下文确定的适用主体", "", "向遗体和人体器官捐献人家属颁发捐献荣誉证书", .duty⟩
theorem rule_68808a260b78_35 (e : Evidence) :
    review check_68808a260b78_35 e = outcome check_68808a260b78_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_68808a260b78_35.context = .yes ∧ e.party check_68808a260b78_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68808a260b78_35.action = .yes ∧ qualification check_68808a260b78_35 e = .yes :=
  review_iff check_68808a260b78_35 e
example : tests check_68808a260b78_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第二十七条（节选）　用户交寄邮件应当清楚、准确地填写收件人姓名、地址和邮政编码，使用标准信封、邮件包装箱和符合规定的邮资凭证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_579a902cfc87_27 : Rule :=
  ⟨"用户交寄邮件", "本分句依上下文确定的适用主体", "", "清楚、准确地填写收件人姓名、地址和邮政编码，使用标准信封、邮件包装箱和符合规定的邮资凭证", .duty⟩
theorem rule_579a902cfc87_27 (e : Evidence) :
    review check_579a902cfc87_27 e = outcome check_579a902cfc87_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_579a902cfc87_27.context = .yes ∧ e.party check_579a902cfc87_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_579a902cfc87_27.action = .yes ∧ qualification check_579a902cfc87_27 e = .yes :=
  review_iff check_579a902cfc87_27 e
example : tests check_579a902cfc87_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第六条（节选）　市场监管、海关、铁路、道路、水运、民航、邮政等部门应当按照职责分工对野生动物及其制品交易、利用、运输、携带、寄递等活动进行监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_697194218e5e_6 : Rule :=
  ⟨"市场监管、海关、铁路、道路、水运、民航、邮政等部门", "市场监管、海关、铁路、道路、水运、民航、邮政等部门", "", "按照职责分工对野生动物及其制品交易、利用、运输、携带、寄递等活动进行监督检查", .duty⟩
theorem rule_697194218e5e_6 (e : Evidence) :
    review check_697194218e5e_6 e = outcome check_697194218e5e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_697194218e5e_6.context = .yes ∧ e.party check_697194218e5e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_697194218e5e_6.action = .yes ∧ qualification check_697194218e5e_6 e = .yes :=
  review_iff check_697194218e5e_6 e
example : tests check_697194218e5e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第十二条（节选）　在野生动物的重要栖息地，市、区县（自治县）人民政府应当设立警示牌等标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_697194218e5e_12 : Rule :=
  ⟨"在野生动物的重要栖息地", "市、区县（自治县）人民政府", "", "设立警示牌等标志", .duty⟩
theorem rule_697194218e5e_12 (e : Evidence) :
    review check_697194218e5e_12 e = outcome check_697194218e5e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_697194218e5e_12.context = .yes ∧ e.party check_697194218e5e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_697194218e5e_12.action = .yes ∧ qualification check_697194218e5e_12 e = .yes :=
  review_iff check_697194218e5e_12 e
example : tests check_697194218e5e_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第十八条（节选）　长江防护林体系建设应当达到以下质量标准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57f5748c07d4_18 : Rule :=
  ⟨"长江防护林体系建设", "长江防护林体系建设", "", "达到以下质量标准", .duty⟩
theorem rule_57f5748c07d4_18 (e : Evidence) :
    review check_57f5748c07d4_18 e = outcome check_57f5748c07d4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_57f5748c07d4_18.context = .yes ∧ e.party check_57f5748c07d4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57f5748c07d4_18.action = .yes ∧ qualification check_57f5748c07d4_18 e = .yes :=
  review_iff check_57f5748c07d4_18 e
example : tests check_57f5748c07d4_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第三十一条（节选）　学校、影剧院、会堂、体育场(馆)等公共建筑物在防汛紧急状态下，应当按照有关人民政府的指令无条件开放，作为应急避灾安置场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc6ab9ce9327_31 : Rule :=
  ⟨"学校、影剧院、会堂、体育场(馆)等公共建筑物在防汛紧急状态下，", "本分句依上下文确定的适用主体", "", "按照有关人民政府的指令无条件开放，作为应急避灾安置场所", .duty⟩
theorem rule_fc6ab9ce9327_31 (e : Evidence) :
    review check_fc6ab9ce9327_31 e = outcome check_fc6ab9ce9327_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc6ab9ce9327_31.context = .yes ∧ e.party check_fc6ab9ce9327_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc6ab9ce9327_31.action = .yes ∧ qualification check_fc6ab9ce9327_31 e = .yes :=
  review_iff check_fc6ab9ce9327_31 e
example : tests check_fc6ab9ce9327_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第三十四条（节选）　防汛抗旱结束后，市、区县（自治县）人民政府及有关主管部门应当按照职责分工，做好灾后恢复以及相关善后工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc6ab9ce9327_34 : Rule :=
  ⟨"防汛抗旱结束后", "市、区县（自治县）人民政府及有关主管部门", "", "按照职责分工，做好灾后恢复以及相关善后工作", .duty⟩
theorem rule_fc6ab9ce9327_34 (e : Evidence) :
    review check_fc6ab9ce9327_34 e = outcome check_fc6ab9ce9327_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc6ab9ce9327_34.context = .yes ∧ e.party check_fc6ab9ce9327_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc6ab9ce9327_34.action = .yes ∧ qualification check_fc6ab9ce9327_34 e = .yes :=
  review_iff check_fc6ab9ce9327_34 e
example : tests check_fc6ab9ce9327_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第四十三条（节选）　出现突发事件后，通信部门应当迅速调集力量抢修损坏的通信设施，努力保证防汛抗旱通信畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc6ab9ce9327_43 : Rule :=
  ⟨"出现突发事件后", "通信部门", "", "迅速调集力量抢修损坏的通信设施，努力保证防汛抗旱通信畅通", .duty⟩
theorem rule_fc6ab9ce9327_43 (e : Evidence) :
    review check_fc6ab9ce9327_43 e = outcome check_fc6ab9ce9327_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc6ab9ce9327_43.context = .yes ∧ e.party check_fc6ab9ce9327_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc6ab9ce9327_43.action = .yes ∧ qualification check_fc6ab9ce9327_43 e = .yes :=
  review_iff check_fc6ab9ce9327_43 e
example : tests check_fc6ab9ce9327_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第四十七条（节选）　洪旱灾害期间，公安机关应当加强治安管理和安全保卫工作，依法严厉打击破坏防汛抗旱救灾行动和工程设施安全的违法行为，保证抢险救灾工作顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc6ab9ce9327_47 : Rule :=
  ⟨"洪旱灾害期间", "公安机关", "", "加强治安管理和安全保卫工作，依法严厉打击破坏防汛抗旱救灾行动和工程设施安全的违法行为，保证抢险救灾工作顺利进行", .duty⟩
theorem rule_fc6ab9ce9327_47 (e : Evidence) :
    review check_fc6ab9ce9327_47 e = outcome check_fc6ab9ce9327_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc6ab9ce9327_47.context = .yes ∧ e.party check_fc6ab9ce9327_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc6ab9ce9327_47.action = .yes ∧ qualification check_fc6ab9ce9327_47 e = .yes :=
  review_iff check_fc6ab9ce9327_47 e
example : tests check_fc6ab9ce9327_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第四十一条（节选）　区域性、行业性集体合同适用范围内的用人单位与本单位职工方单独订立集体合同的，其集体合同规定的劳动条件和劳动报酬等标准，不得低于区域性、行业性集体合同的规定。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb6d09f35f2d_41 : Rule :=
  ⟨"区域性、行业性集体合同适用范围内的用人单位与本单位职工方单独订立集体合同的，其集体合同规定的劳动条件和劳动报酬等标准，", "本分句依上下文确定的适用主体", "", "低于区域性、行业性集体合同的规定", .ban⟩
theorem rule_eb6d09f35f2d_41 (e : Evidence) :
    review check_eb6d09f35f2d_41 e = outcome check_eb6d09f35f2d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb6d09f35f2d_41.context = .yes ∧ e.party check_eb6d09f35f2d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb6d09f35f2d_41.action = .yes ∧ qualification check_eb6d09f35f2d_41 e = .yes :=
  review_iff check_eb6d09f35f2d_41 e
example : tests check_eb6d09f35f2d_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第二十二条（节选）　各级人民政府及其有关部门、人民检察院、人民法院、共产主义青年团、少年先锋队、妇女联合会、残疾人联合会、关心下一代工作委员会等，应当深入学校、社区开展多种形式的预防未成年人犯罪宣传教育活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da9d7d22325c_22 : Rule :=
  ⟨"各级人民政府及其有关部门、人民检察院、人民法院、共产主义青年团、少年先锋队、妇女联合会、残疾人联合会、关心下一代工作委员会等，", "本分句依上下文确定的适用主体", "", "深入学校、社区开展多种形式的预防未成年人犯罪宣传教育活动", .duty⟩
theorem rule_da9d7d22325c_22 (e : Evidence) :
    review check_da9d7d22325c_22 e = outcome check_da9d7d22325c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_da9d7d22325c_22.context = .yes ∧ e.party check_da9d7d22325c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da9d7d22325c_22.action = .yes ∧ qualification check_da9d7d22325c_22 e = .yes :=
  review_iff check_da9d7d22325c_22 e
example : tests check_da9d7d22325c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第二十六条（节选）　公安机关、村（居）民委员会发现本辖区内未成年人有不良行为的，应当及时制止，并督促其父母或者其他监护人依法履行监护职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da9d7d22325c_26 : Rule :=
  ⟨"公安机关、村（居）民委员会发现本辖区内未成年人有不良行为的，", "本分句依上下文确定的适用主体", "及时", "制止，并督促其父母或者其他监护人依法履行监护职责", .duty⟩
theorem rule_da9d7d22325c_26 (e : Evidence) :
    review check_da9d7d22325c_26 e = outcome check_da9d7d22325c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_da9d7d22325c_26.context = .yes ∧ e.party check_da9d7d22325c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da9d7d22325c_26.action = .yes ∧ qualification check_da9d7d22325c_26 e = .yes :=
  review_iff check_da9d7d22325c_26 e
example : tests check_da9d7d22325c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第十七条（节选）　新投产、停产超过六个月后恢复生产以及改变生产工艺后生产加工首批食品的，食品小作坊应当在生产加工前七日内报告所在地区县（自治县）食品药品监督管理部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_979be1d2888f_17 : Rule :=
  ⟨"新投产、停产超过六个月后恢复生产以及改变生产工艺后生产加工首批食品的，食品小作坊", "本分句依上下文确定的适用主体", "", "在生产加工前七日内报告所在地区县（自治县）食品药品监督管理部门", .duty⟩
theorem rule_979be1d2888f_17 (e : Evidence) :
    review check_979be1d2888f_17 e = outcome check_979be1d2888f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_979be1d2888f_17.context = .yes ∧ e.party check_979be1d2888f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_979be1d2888f_17.action = .yes ∧ qualification check_979be1d2888f_17 e = .yes :=
  review_iff check_979be1d2888f_17 e
example : tests check_979be1d2888f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第三十七条（节选）　卫生行政部门应当会同食品药品监督管理等部门将食品小作坊和食品摊贩纳入食品安全风险监测方案，并组织实施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_979be1d2888f_37 : Rule :=
  ⟨"卫生行政部门", "卫生行政部门", "", "会同食品药品监督管理等部门将食品小作坊和食品摊贩纳入食品安全风险监测方案，并组织实施", .duty⟩
theorem rule_979be1d2888f_37 (e : Evidence) :
    review check_979be1d2888f_37 e = outcome check_979be1d2888f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_979be1d2888f_37.context = .yes ∧ e.party check_979be1d2888f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_979be1d2888f_37.action = .yes ∧ qualification check_979be1d2888f_37 e = .yes :=
  review_iff check_979be1d2888f_37 e
example : tests check_979be1d2888f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第十一条（节选）　与高等级公路平行建设的地下管线，应设置在车道以外，不得在车道下平行铺设。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a3a61f06dc8_11 : Rule :=
  ⟨"与高等级公路平行建设的地下管线，应设置在车道以外，", "本分句依上下文确定的适用主体", "", "在车道下平行铺设", .ban⟩
theorem rule_6a3a61f06dc8_11 (e : Evidence) :
    review check_6a3a61f06dc8_11 e = outcome check_6a3a61f06dc8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a3a61f06dc8_11.context = .yes ∧ e.party check_6a3a61f06dc8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a3a61f06dc8_11.action = .yes ∧ qualification check_6a3a61f06dc8_11 e = .yes :=
  review_iff check_6a3a61f06dc8_11 e
example : tests check_6a3a61f06dc8_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
