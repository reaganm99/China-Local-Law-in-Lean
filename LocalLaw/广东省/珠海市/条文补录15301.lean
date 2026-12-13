import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第十一条（节选）　大型活动拟印制、发售票证一千张以上，组织参加人数或者预计参加人数一千人以上的，承办者应当在举办大型活动二十个工作日前向公安机关申请安全许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0a529df17ad_11 : Rule :=
  ⟨"大型活动拟印制、发售票证一千张以上，组织参加人数或者预计参加人数一千人以上的，承办者", "本分句依上下文确定的适用主体", "", "在举办大型活动二十个工作日前向公安机关申请安全许可", .duty⟩
theorem rule_c0a529df17ad_11 (e : Evidence) :
    review check_c0a529df17ad_11 e = outcome check_c0a529df17ad_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0a529df17ad_11.context = .yes ∧ e.party check_c0a529df17ad_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0a529df17ad_11.action = .yes ∧ qualification check_c0a529df17ad_11 e = .yes :=
  review_iff check_c0a529df17ad_11 e
example : tests check_c0a529df17ad_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第二十一条（节选）　在人员相对聚集时，承办者应当采取控制和疏散措施，确保参加活动的人数在安全条件允许的范围内，公安机关采取相应措施，保证安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0a529df17ad_21 : Rule :=
  ⟨"在人员相对聚集时，承办者", "本分句依上下文确定的适用主体", "", "采取控制和疏散措施，确保参加活动的人数在安全条件允许的范围内，公安机关采取相应措施，保证安全", .duty⟩
theorem rule_c0a529df17ad_21 (e : Evidence) :
    review check_c0a529df17ad_21 e = outcome check_c0a529df17ad_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0a529df17ad_21.context = .yes ∧ e.party check_c0a529df17ad_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0a529df17ad_21.action = .yes ∧ qualification check_c0a529df17ad_21 e = .yes :=
  review_iff check_c0a529df17ad_21 e
example : tests check_c0a529df17ad_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第三十一条（节选）　对单场次参加人数二百人以上一千人以下的社会活动实行事前报告制度，承办者应当向活动举办地所在辖区公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0a529df17ad_31 : Rule :=
  ⟨"对单场次参加人数二百人以上一千人以下的社会活动实行事前报告制度，承办者", "本分句依上下文确定的适用主体", "", "向活动举办地所在辖区公安机关报告", .duty⟩
theorem rule_c0a529df17ad_31 (e : Evidence) :
    review check_c0a529df17ad_31 e = outcome check_c0a529df17ad_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0a529df17ad_31.context = .yes ∧ e.party check_c0a529df17ad_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0a529df17ad_31.action = .yes ∧ qualification check_c0a529df17ad_31 e = .yes :=
  review_iff check_c0a529df17ad_31 e
example : tests check_c0a529df17ad_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第八条（节选）　全社会应当支持妇女联合会开展维护妇女合法权益的工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccfc7a60feb6_8 : Rule :=
  ⟨"全社会", "本分句依上下文确定的适用主体", "", "支持妇女联合会开展维护妇女合法权益的工作", .duty⟩
theorem rule_ccfc7a60feb6_8 (e : Evidence) :
    review check_ccfc7a60feb6_8 e = outcome check_ccfc7a60feb6_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_8.context = .yes ∧ e.party check_ccfc7a60feb6_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_8.action = .yes ∧ qualification check_ccfc7a60feb6_8 e = .yes :=
  review_iff check_ccfc7a60feb6_8 e
example : tests check_ccfc7a60feb6_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第十一条（节选）　居民委员会、村民委员会成员中，妇女应当有适当的名额。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccfc7a60feb6_11 : Rule :=
  ⟨"居民委员会、村民委员会成员中，妇女", "本分句依上下文确定的适用主体", "", "有适当的名额", .duty⟩
theorem rule_ccfc7a60feb6_11 (e : Evidence) :
    review check_ccfc7a60feb6_11 e = outcome check_ccfc7a60feb6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_11.context = .yes ∧ e.party check_ccfc7a60feb6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_11.action = .yes ∧ qualification check_ccfc7a60feb6_11 e = .yes :=
  review_iff check_ccfc7a60feb6_11 e
example : tests check_ccfc7a60feb6_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第十二条（节选）　用人单位职工代表大会的女职工代表比例应当与本单位的女职工人数比例相适应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccfc7a60feb6_12 : Rule :=
  ⟨"用人单位职工代表大会的女职工代表比例", "本分句依上下文确定的适用主体", "", "与本单位的女职工人数比例相适应", .duty⟩
theorem rule_ccfc7a60feb6_12 (e : Evidence) :
    review check_ccfc7a60feb6_12 e = outcome check_ccfc7a60feb6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_12.context = .yes ∧ e.party check_ccfc7a60feb6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_12.action = .yes ∧ qualification check_ccfc7a60feb6_12 e = .yes :=
  review_iff check_ccfc7a60feb6_12 e
example : tests check_ccfc7a60feb6_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第十九条（节选）　卫生健康部门、妇女联合会应当加强妇女卫生保健宣传工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccfc7a60feb6_19 : Rule :=
  ⟨"卫生健康部门、妇女联合会", "本分句依上下文确定的适用主体", "", "加强妇女卫生保健宣传工作", .duty⟩
theorem rule_ccfc7a60feb6_19 (e : Evidence) :
    review check_ccfc7a60feb6_19 e = outcome check_ccfc7a60feb6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_19.context = .yes ∧ e.party check_ccfc7a60feb6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_19.action = .yes ∧ qualification check_ccfc7a60feb6_19 e = .yes :=
  review_iff check_ccfc7a60feb6_19 e
example : tests check_ccfc7a60feb6_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第二十七条（节选）　离婚后，男女双方不得纠缠对方或者干涉对方再婚自由。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccfc7a60feb6_27 : Rule :=
  ⟨"离婚后，男女双方", "本分句依上下文确定的适用主体", "", "纠缠对方或者干涉对方再婚自由", .ban⟩
theorem rule_ccfc7a60feb6_27 (e : Evidence) :
    review check_ccfc7a60feb6_27 e = outcome check_ccfc7a60feb6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_27.context = .yes ∧ e.party check_ccfc7a60feb6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_27.action = .yes ∧ qualification check_ccfc7a60feb6_27 e = .yes :=
  review_iff check_ccfc7a60feb6_27 e
example : tests check_ccfc7a60feb6_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第二十九条（节选）　妇女是无民事行为能力人、限制民事行为能力人，或者因受到强制、威吓等原因无法申请人身安全保护令的，其近亲属、公安机关、妇联、居民委员会、村民委员会、救助管理机构可以代为申请。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccfc7a60feb6_29 : Rule :=
  ⟨"妇女是无民事行为能力人、限制民事行为能力人，或者因受到强制、威吓等原因无法申请人身安全保护令的", "其近亲属、公安机关、妇联、居民委员会、村民委员会、救助管理机构", "", "代为申请", .choice⟩
theorem rule_ccfc7a60feb6_29 (e : Evidence) :
    review check_ccfc7a60feb6_29 e = outcome check_ccfc7a60feb6_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_29.context = .yes ∧ e.party check_ccfc7a60feb6_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_29.action = .yes ∧ qualification check_ccfc7a60feb6_29 e = .yes :=
  review_iff check_ccfc7a60feb6_29 e
example : tests check_ccfc7a60feb6_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第三十条（节选）　妇女应当加强自我保护意识，在权益受到侵害时注意收集和保存证据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccfc7a60feb6_30 : Rule :=
  ⟨"妇女", "本分句依上下文确定的适用主体", "", "加强自我保护意识，在权益受到侵害时注意收集和保存证据", .duty⟩
theorem rule_ccfc7a60feb6_30 (e : Evidence) :
    review check_ccfc7a60feb6_30 e = outcome check_ccfc7a60feb6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccfc7a60feb6_30.context = .yes ∧ e.party check_ccfc7a60feb6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccfc7a60feb6_30.action = .yes ∧ qualification check_ccfc7a60feb6_30 e = .yes :=
  review_iff check_ccfc7a60feb6_30 e
example : tests check_ccfc7a60feb6_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第二十五条（节选）　对律师依法提交的材料原件和文书原件，公安机关、人民检察院、人民法院、仲裁机构和行政复议机关等有关单位应当签收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13467acd212a_25 : Rule :=
  ⟨"对律师依法提交的材料原件和文书原件", "公安机关、人民检察院、人民法院、仲裁机构和行政复议机关等有关单位", "", "签收", .duty⟩
theorem rule_13467acd212a_25 (e : Evidence) :
    review check_13467acd212a_25 e = outcome check_13467acd212a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_13467acd212a_25.context = .yes ∧ e.party check_13467acd212a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13467acd212a_25.action = .yes ∧ qualification check_13467acd212a_25 e = .yes :=
  review_iff check_13467acd212a_25 e
example : tests check_13467acd212a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第三十二条（节选）　市、区人民政府及有关部门、医疗机构、金融机构、公共服务企业和单位等，应当发挥文明服务示范作用，合理布局服务网点，规范设置服务窗口，简化办事程序，提供便捷高效、文明礼貌的服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7368e6db50d_32 : Rule :=
  ⟨"市、区人民政府及有关部门、医疗机构、金融机构、公共服务企业和单位等，", "本分句依上下文确定的适用主体", "", "发挥文明服务示范作用，合理布局服务网点，规范设置服务窗口，简化办事程序，提供便捷高效、文明礼貌的服务", .duty⟩
theorem rule_a7368e6db50d_32 (e : Evidence) :
    review check_a7368e6db50d_32 e = outcome check_a7368e6db50d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7368e6db50d_32.context = .yes ∧ e.party check_a7368e6db50d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7368e6db50d_32.action = .yes ∧ qualification check_a7368e6db50d_32 e = .yes :=
  review_iff check_a7368e6db50d_32 e
example : tests check_a7368e6db50d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第三条（节选）　环境保护、港口、海洋等行政主管部门应当根据各自职责，做好防治船舶污染水域的监督管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0624062ffdf0_3 : Rule :=
  ⟨"环境保护、港口、海洋等行政主管部门", "环境保护、港口、海洋等行政主管部门", "", "根据各自职责，做好防治船舶污染水域的监督管理工作", .duty⟩
theorem rule_0624062ffdf0_3 (e : Evidence) :
    review check_0624062ffdf0_3 e = outcome check_0624062ffdf0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0624062ffdf0_3.context = .yes ∧ e.party check_0624062ffdf0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0624062ffdf0_3.action = .yes ∧ qualification check_0624062ffdf0_3 e = .yes :=
  review_iff check_0624062ffdf0_3 e
example : tests check_0624062ffdf0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第十五条（节选）　从事危险货物装卸作业的经营人，应当在核定的品种、限量和区域内作业；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0624062ffdf0_15 : Rule :=
  ⟨"从事危险货物装卸作业的经营人，", "本分句依上下文确定的适用主体", "", "在核定的品种、限量和区域内作业", .duty⟩
theorem rule_0624062ffdf0_15 (e : Evidence) :
    review check_0624062ffdf0_15 e = outcome check_0624062ffdf0_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0624062ffdf0_15.context = .yes ∧ e.party check_0624062ffdf0_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0624062ffdf0_15.action = .yes ∧ qualification check_0624062ffdf0_15 e = .yes :=
  review_iff check_0624062ffdf0_15 e
example : tests check_0624062ffdf0_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第二十一条（节选）　从事船舶打捞作业和其他船舶水上水下施工作业的单位，应当备妥足够的防污染应急设备和器材，在作业前将防污染方案报告主管部门，并在作业时采取防治污染措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0624062ffdf0_21 : Rule :=
  ⟨"从事船舶打捞作业和其他船舶水上水下施工作业的单位，", "本分句依上下文确定的适用主体", "", "备妥足够的防污染应急设备和器材，在作业前将防污染方案报告主管部门，并在作业时采取防治污染措施", .duty⟩
theorem rule_0624062ffdf0_21 (e : Evidence) :
    review check_0624062ffdf0_21 e = outcome check_0624062ffdf0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0624062ffdf0_21.context = .yes ∧ e.party check_0624062ffdf0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0624062ffdf0_21.action = .yes ∧ qualification check_0624062ffdf0_21 e = .yes :=
  review_iff check_0624062ffdf0_21 e
example : tests check_0624062ffdf0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
