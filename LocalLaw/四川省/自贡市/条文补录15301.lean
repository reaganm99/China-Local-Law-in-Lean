import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第十三条（节选）　市、区人民政府应当依据山体保护规划的要求，实施封育保护、造林绿化、水土流失治理等生态保护修复措施，扩大林草覆盖面积，保护生物多样性，增强山体的生态功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fb45ad8b517_13 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "依据山体保护规划的要求，实施封育保护、造林绿化、水土流失治理等生态保护修复措施，扩大林草覆盖面积，保护生物多样性，增强山体的生态功能", .duty⟩
theorem rule_4fb45ad8b517_13 (e : Evidence) :
    review check_4fb45ad8b517_13 e = outcome check_4fb45ad8b517_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fb45ad8b517_13.context = .yes ∧ e.party check_4fb45ad8b517_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fb45ad8b517_13.action = .yes ∧ qualification check_4fb45ad8b517_13 e = .yes :=
  review_iff check_4fb45ad8b517_13 e
example : tests check_4fb45ad8b517_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第十六条（节选）　施工过程中发现文物、古生物化石的，应当保护现场，立即报告当地文物或者古生物化石主管部门，依照相关法律法规的规定进行处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_873902405857_16 : Rule :=
  ⟨"施工过程中发现文物、古生物化石的，", "本分句依上下文确定的适用主体", "", "保护现场，立即报告当地文物或者古生物化石主管部门，依照相关法律法规的规定进行处理", .duty⟩
theorem rule_873902405857_16 (e : Evidence) :
    review check_873902405857_16 e = outcome check_873902405857_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_873902405857_16.context = .yes ∧ e.party check_873902405857_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_873902405857_16.action = .yes ∧ qualification check_873902405857_16 e = .yes :=
  review_iff check_873902405857_16 e
example : tests check_873902405857_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第二十五条（节选）　建设、勘察、设计、施工、工程监理单位应当按照法律、法规的规定履行安全生产职责，承担相应的安全生产责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_873902405857_25 : Rule :=
  ⟨"建设、勘察、设计、施工、工程监理单位", "建设、勘察、设计、施工、工程监理单位", "", "按照法律、法规的规定履行安全生产职责，承担相应的安全生产责任", .duty⟩
theorem rule_873902405857_25 (e : Evidence) :
    review check_873902405857_25 e = outcome check_873902405857_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_873902405857_25.context = .yes ∧ e.party check_873902405857_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_873902405857_25.action = .yes ∧ qualification check_873902405857_25 e = .yes :=
  review_iff check_873902405857_25 e
example : tests check_873902405857_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第二十六条（节选）　工程监理单位应当结合危大工程专项施工方案编制工程监理实施细则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_873902405857_26 : Rule :=
  ⟨"工程监理单位", "工程监理单位", "", "结合危大工程专项施工方案编制工程监理实施细则", .duty⟩
theorem rule_873902405857_26 (e : Evidence) :
    review check_873902405857_26 e = outcome check_873902405857_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_873902405857_26.context = .yes ∧ e.party check_873902405857_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_873902405857_26.action = .yes ∧ qualification check_873902405857_26 e = .yes :=
  review_iff check_873902405857_26 e
example : tests check_873902405857_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第九条（节选）　市、县级人民政府文化主管部门对濒临消失或者损毁的彩灯文化资源，应当会同有关部门及时采取收集实物、修缮等抢救性保护措施予以保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c4a4018ba94_9 : Rule :=
  ⟨"市、县级人民政府文化主管部门对濒临消失或者损毁的彩灯文化资源，", "本分句依上下文确定的适用主体", "", "会同有关部门及时采取收集实物、修缮等抢救性保护措施予以保护", .duty⟩
theorem rule_0c4a4018ba94_9 (e : Evidence) :
    review check_0c4a4018ba94_9 e = outcome check_0c4a4018ba94_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c4a4018ba94_9.context = .yes ∧ e.party check_0c4a4018ba94_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c4a4018ba94_9.action = .yes ∧ qualification check_0c4a4018ba94_9 e = .yes :=
  review_iff check_0c4a4018ba94_9 e
example : tests check_0c4a4018ba94_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第十三条（节选）　携犬只乘坐电梯或者出入人员密集场所，应当为犬只戴嘴套或者将犬只装入犬袋犬笼或者怀抱。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_268e43b731d9_13 : Rule :=
  ⟨"携犬只乘坐电梯或者出入人员密集场所，", "本分句依上下文确定的适用主体", "", "为犬只戴嘴套或者将犬只装入犬袋犬笼或者怀抱", .duty⟩
theorem rule_268e43b731d9_13 (e : Evidence) :
    review check_268e43b731d9_13 e = outcome check_268e43b731d9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_268e43b731d9_13.context = .yes ∧ e.party check_268e43b731d9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_268e43b731d9_13.action = .yes ∧ qualification check_268e43b731d9_13 e = .yes :=
  review_iff check_268e43b731d9_13 e
example : tests check_268e43b731d9_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第二十七条（节选）　医疗卫生、交通、餐饮、文化体育、旅游等与现役军人、残疾人、老年人日常生活密切相关的服务行业，应当为现役军人、残疾人、老年人提供优先、优惠服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_268e43b731d9_27 : Rule :=
  ⟨"医疗卫生、交通、餐饮、文化体育、旅游等与现役军人、残疾人、老年人日常生活密切相关的服务行业，", "本分句依上下文确定的适用主体", "", "为现役军人、残疾人、老年人提供优先、优惠服务", .duty⟩
theorem rule_268e43b731d9_27 (e : Evidence) :
    review check_268e43b731d9_27 e = outcome check_268e43b731d9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_268e43b731d9_27.context = .yes ∧ e.party check_268e43b731d9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_268e43b731d9_27.action = .yes ∧ qualification check_268e43b731d9_27 e = .yes :=
  review_iff check_268e43b731d9_27 e
example : tests check_268e43b731d9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第十三条（节选）　畜禽养殖废弃物未经处理，不得直接向环境排放或者还田利用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a80637c54d00_13 : Rule :=
  ⟨"畜禽养殖废弃物未经处理，", "本分句依上下文确定的适用主体", "", "直接向环境排放或者还田利用", .ban⟩
theorem rule_a80637c54d00_13 (e : Evidence) :
    review check_a80637c54d00_13 e = outcome check_a80637c54d00_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a80637c54d00_13.context = .yes ∧ e.party check_a80637c54d00_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a80637c54d00_13.action = .yes ∧ qualification check_a80637c54d00_13 e = .yes :=
  review_iff check_a80637c54d00_13 e
example : tests check_a80637c54d00_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
