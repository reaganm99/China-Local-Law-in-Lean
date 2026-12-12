import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文
第十三条　本办法自2018年10月1日起施行。
施行日 · 「本办法自2018年10月1日起施行。」
-/
def check_72b4d846507d_13 := reached 20181001
theorem rule_72b4d846507d_13 (d : Nat) (h : check_72b4d846507d_13 d) (later : Nat) (le : d ≤ later) :
    check_72b4d846507d_13 later := reached_later h le
example : ¬ check_72b4d846507d_13 20180930 ∧ check_72b4d846507d_13 20181001 := by
  unfold check_72b4d846507d_13 reached
  decide

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文
第三十条　用人单位应当在用工之日起三十日内到所在地区县（自治县）公共就业服务机构办理用工备案。
在法定劳动年龄内，有劳动能力、有就业需求、处于无业状态的本市城镇常住人员和本市户籍高校毕业生可以到户籍所在地区县（自治县）公共就业服务机构进行失业登记。进城务工人员、市外人员在我市有常住地且稳定就业满六个月的，失业后可以到常住地公共就业服务机构进行失业登记。
日数余量 · 「三十日内」
-/
def check_e3ea40d64a96_30 := remaining .day 30
theorem rule_e3ea40d64a96_30 (used : Nat) :
    (∃ r : Int, check_e3ea40d64a96_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e3ea40d64a96_30 .day 29, check_e3ea40d64a96_30 .day 30, check_e3ea40d64a96_30 .day 31, check_e3ea40d64a96_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第十八条　居民选举委员会应当在选举日的二十日前，在社区张榜公布登记参加选举的居民名单；采取每户派代表或者居民代表选举方式的，应当同时公布户的代表或者新一届居民代表名单。
对名单有异议的，应当自名单公布之日起五日内向居民选举委员会提出申诉，居民选举委员会应当自收到申诉之日起三日内作出处理决定，并书面答复申诉人。对处理决定不服的，应当自收到决定之日起三日内向街道居民委员会换届选举工作指导机构申诉，街道居民委员会换届选举工作指导机构应当自收到申诉之日起三日内作出处理决定，书面答复申诉人，并告知居民选举委员会。对处理决定仍不服的，居民选举委员会应当在选举日前提交居民代表会议讨论决定，并公布处理结果。
日数余量 · 「自名单公布之日起五日内」
-/
def check_5dc78122069b_18 := remaining .day 5
theorem rule_5dc78122069b_18 (used : Nat) :
    (∃ r : Int, check_5dc78122069b_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5dc78122069b_18 .day 4, check_5dc78122069b_18 .day 5, check_5dc78122069b_18 .day 6, check_5dc78122069b_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第二十一条　居民委员会成员实行差额选举，主任、副主任的候选人数应当分别比应选人数多一名，委员的候选人数应当比应选人数多一至三名。候选人中应当至少有一名妇女。
提名的候选人多于差额数时，由居民选举委员会召集居民会议或者居民代表会议，以无记名投票、公开计票的方式，按得票多少顺序确定候选人。
居民选举委员会确认提名有效并在区县（自治县）和街道居民委员会换届选举工作指导机构的指导下进行资格审查后，在选举日五日前张榜公布候选人名单。
候选人不愿意接受提名的，应当自名单公布之日起两日内向居民选举委员会书面提出，居民选举委员会应当及时确认并公告。由此造成的候选人缺额按照提名得票多少的顺序依次递补，并张榜公布。
日数余量 · 「自名单公布之日起两日内」
-/
def check_5dc78122069b_21 := remaining .day 2
theorem rule_5dc78122069b_21 (used : Nat) :
    (∃ r : Int, check_5dc78122069b_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_5dc78122069b_21 .day 1, check_5dc78122069b_21 .day 2, check_5dc78122069b_21 .day 3, check_5dc78122069b_21 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第三十一条　当选人数不足应选名额的，应当在二十日内就不足的名额另行选举。另行选举的，第一次投票未当选的人员得票多的为候选人，候选人以得票多的当选，但是所得票数不得少于已投选票总数的三分之一。
经过另行选举，当选人数已达五人以上但仍不足应选名额的，不足的名额是否再另行选举由居民会议或者居民代表会议决定。当主任暂缺时，由当选的副主任推选其中一人代理主任工作，直至选出主任为止；当主任、副主任都暂缺时，由当选的委员推选其中一人主持工作，直至选出主任为止。
日数余量 · 「二十日内」
-/
def check_5dc78122069b_31 := remaining .day 20
theorem rule_5dc78122069b_31 (used : Nat) :
    (∃ r : Int, check_5dc78122069b_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_5dc78122069b_31 .day 19, check_5dc78122069b_31 .day 20, check_5dc78122069b_31 .day 21, check_5dc78122069b_31 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第三十三条　居民对选举程序或者选举结果有异议的，可以向区县（自治县）人民代表大会常务委员会、区县（自治县）人民政府及其有关主管部门、街道办事处提出书面意见。区县（自治县）人民政府、街道办事处应当自收到异议之日起三十日内依法调查核实，并书面答复处理结果。
对以暴力、威胁、欺骗、诽谤、贿赂、涂改选票、伪造选票、虚报选举票数等不正当手段，妨害居民行使选举权、被选举权，破坏居民委员会选举的行为，居民有权向区县（自治县）人民代表大会常务委员会、区县（自治县）人民政府及其有关主管部门、街道办事处举报。区县（自治县）人民政府、街道办事处应当自收到举报之日起三十日内依法调查处理，并将处理结果书面告知举报人。
日数余量 · 「自治县）人民政府、街道办事处应当自收到异议之日起三十日内」
-/
def check_5dc78122069b_33 := remaining .day 30
theorem rule_5dc78122069b_33 (used : Nat) :
    (∃ r : Int, check_5dc78122069b_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5dc78122069b_33 .day 29, check_5dc78122069b_33 .day 30, check_5dc78122069b_33 .day 31, check_5dc78122069b_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第三十四条　有下列情形之一，选举无效：
（一）居民选举委员会未按照法定程序产生的；
（二）候选人的产生不符合法律法规规定的；
（三）参加投票的居民人数未达到法定人数的；
（四）违反法定差额选举原则的；
（五）收回选票多于发出选票的；
（六）没有公开唱票、计票的；
（七）没有当场公布选举结果的；
（八）其他违反法律、法规有关选举程序规定的。
任一情形 · 「有下列情形之一，选举无效：」
-/
def check_5dc78122069b_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5dc78122069b_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5dc78122069b_34 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5dc78122069b_34, and_assoc]
example : (check_5dc78122069b_34 false false false false false false false false, check_5dc78122069b_34 false false false false false false false true, check_5dc78122069b_34 true false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第三十五条　因居民选举委员会未按照法定程序产生而造成选举无效的，街道居民委员会换届选举工作指导机构应当指导组织重新选举。因其他原因认定选举无效的，由居民选举委员会重新组织选举，时间由居民代表会议确定。
重新选举应当在三十日内进行。
日数余量 · 「三十日内」
-/
def check_5dc78122069b_35 := remaining .day 30
theorem rule_5dc78122069b_35 (used : Nat) :
    (∃ r : Int, check_5dc78122069b_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5dc78122069b_35 .day 29, check_5dc78122069b_35 .day 30, check_5dc78122069b_35 .day 31, check_5dc78122069b_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第三十六条　新一届居民委员会产生后，上一届居民委员会应当在十日内向本届居民委员会完成印章、办公场所、办公用具、财务账册、工作档案以及其他事务的移交。
工作移交由居民选举委员会主持，由街道办事处监督。
日数余量 · 「十日内」
-/
def check_5dc78122069b_36 := remaining .day 10
theorem rule_5dc78122069b_36 (used : Nat) :
    (∃ r : Int, check_5dc78122069b_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5dc78122069b_36 .day 9, check_5dc78122069b_36 .day 10, check_5dc78122069b_36 .day 11, check_5dc78122069b_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第三十七条　新一届居民委员会应当在六十日内组织推选居民代表和各居民小组组长。
居民代表、居民小组组长与居民委员会成员的任期相同，可以连选连任。
日数余量 · 「六十日内」
-/
def check_5dc78122069b_37 := remaining .day 60
theorem rule_5dc78122069b_37 (used : Nat) :
    (∃ r : Int, check_5dc78122069b_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_5dc78122069b_37 .day 59, check_5dc78122069b_37 .day 60, check_5dc78122069b_37 .day 61, check_5dc78122069b_37 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第四十条　居民选举委员会应当在新一届居民委员会产生之日起六十日内，通过组织召开居民会议或者居民代表会议，以无记名投票、差额选举的办法，从居民或者社区工作者中推选居务监督委员会成员。
居务监督委员会由三至五人组成，设主任一名，委员二至四名，任期与居民委员会成员的任期相同，可以连选连任。居民委员会成员及其近亲属不得担任居务监督委员会成员。
居务监督委员会成员候选人，由社区党组织或者十名以上选民联合提名推荐，按照比应选人数多一名的差额数确定。选举日五日前，应当将居务监督委员会成员候选人名单在居民委员会和各居民小组所在地公布。
实行居民会议选举的，过半数登记参加选举的居民或者过半数有选举权的户代表参加投票，选举有效；实行居民代表会议选举的，三分之二以上的居民代表参加投票，选举有效。
居务监督委员会成员候选人获得已投票数的过半数选票，始得当选。获得过半数选票的人数多于应选人数时，得票多的当选；票数相等，不能确定当选人时，应当对得票数相等的候选人再次投票，得票多的当选；当选人数不足应选名额的，应当就不足的名额另行选举。
日数余量 · 「六十日内」
-/
def check_5dc78122069b_40 := remaining .day 60
theorem rule_5dc78122069b_40 (used : Nat) :
    (∃ r : Int, check_5dc78122069b_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_5dc78122069b_40 .day 59, check_5dc78122069b_40 .day 60, check_5dc78122069b_40 .day 61, check_5dc78122069b_40 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第四十三条　居民委员会成员在职期间有下列情形之一，街道办事处可以提出罢免建议：
（一）违反法律、法规或者国家政策，不适合继续担任居民委员会成员的；
（二）失职渎职造成居民利益重大损失的；
（三）未经居民委员会同意，连续三个月以上无正当理由不参加居民委员会工作的。
任一情形 · 「居民委员会成员在职期间有下列情形之一，街道办事处可以提出罢免建议：」
-/
def check_5dc78122069b_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5dc78122069b_43 (x1 x2 x3 : Bool) :
    check_5dc78122069b_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5dc78122069b_43, and_assoc]
example : (check_5dc78122069b_43 false false false, check_5dc78122069b_43 false false true, check_5dc78122069b_43 true false false) =
    (false, true, true) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第四十四条　居民委员会应当在接到罢免要求或者罢免建议之日起三十日内，按照居民委员会产生时的选举方式组织进行投票。逾期不组织投票的，由街道办事处依法督促居民委员会组织投票。
居民委员会组织罢免投票时，提出罢免要求的居民或者居民代表，以及提出罢免建议的街道办事处，应当推选代表或者指派人员到会作出说明并回答有关询问，被提出罢免的居民委员会成员有权出席会议并提出申辩意见。
罢免居民委员会成员，须有选民或者户的代表过半数或者超过三分之二的居民代表投票，并须经投票的人员过半数通过。罢免未获通过的，一年内不得以同一事实和理由再次提出罢免要求。
罢免居民委员会主任、主持工作的副主任或者委员、居民委员会全体成员时，应当由按照本办法规定重新推选产生的居民选举委员会主持，街道办事处派员参加。
日数余量 · 「三十日内」
-/
def check_5dc78122069b_44 := remaining .day 30
theorem rule_5dc78122069b_44 (used : Nat) :
    (∃ r : Int, check_5dc78122069b_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5dc78122069b_44 .day 29, check_5dc78122069b_44 .day 30, check_5dc78122069b_44 .day 31, check_5dc78122069b_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第四十五条　居民委员会成员在职期间有下列情形之一，其职务自行终止：
（一）被判处刑罚的；
（二）居民会议或者居民代表会议民主评议连续两次被评议不称职的；
（三）丧失行为能力的；
（四）死亡或者被宣告失踪的。
任一情形 · 「居民委员会成员在职期间有下列情形之一，其职务自行终止：」
-/
def check_5dc78122069b_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5dc78122069b_45 (x1 x2 x3 x4 : Bool) :
    check_5dc78122069b_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5dc78122069b_45, and_assoc]
example : (check_5dc78122069b_45 false false false false, check_5dc78122069b_45 false false false true, check_5dc78122069b_45 true false false false) =
    (false, true, true) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第四十七条　居民委员会成员出现缺额时，可以由居民会议或者居民代表会议进行补选。不足五人时，应当在三十日内补选；已足五人但是仍缺额的，是否补选，由居民委员会提出意见，经居民会议或者居民代表会议决定，报街道办事处备案。
补选居民委员会个别成员的，由居民委员会主持；补选居民委员会全体成员的，由按照本办法规定重新推选产生的居民选举委员会主持。
补选居民委员会个别成员时，候选人应当从本届未当选者中按照得票多少的顺序确定；若本届未当选者不能确定为候选人的，也可以重新提名候选人。候选人数可以多于或者等于应选人数。登记参加选举的居民或者户的代表过半数或者超过三分之二的居民代表投票，选举有效，获得已投票数过半数的候选人当选。
补选的居民委员会成员，其任期到本届居民委员会任期届满为止。
日数余量 · 「三十日内」
-/
def check_5dc78122069b_47 := remaining .day 30
theorem rule_5dc78122069b_47 (used : Nat) :
    (∃ r : Int, check_5dc78122069b_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5dc78122069b_47 .day 29, check_5dc78122069b_47 .day 30, check_5dc78122069b_47 .day 31, check_5dc78122069b_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第四十八条　罢免、补选居民委员会成员或者居民委员会成员职务自行终止、辞职，居民委员会应当及时向全体居民公告，并在五日内报街道办事处和区县（自治县）有关部门备案。
日数余量 · 「五日内」
-/
def check_5dc78122069b_48 := remaining .day 5
theorem rule_5dc78122069b_48 (used : Nat) :
    (∃ r : Int, check_5dc78122069b_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5dc78122069b_48 .day 4, check_5dc78122069b_48 .day 5, check_5dc78122069b_48 .day 6, check_5dc78122069b_48 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文
第五十六条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_5dc78122069b_56 := reached 20260101
theorem rule_5dc78122069b_56 (d : Nat) (h : check_5dc78122069b_56 d) (later : Nat) (le : d ≤ later) :
    check_5dc78122069b_56 later := reached_later h le
example : ¬ check_5dc78122069b_56 20251231 ∧ check_5dc78122069b_56 20260101 := by
  unfold check_5dc78122069b_56 reached
  decide

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文
第三十二条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_4efb20da22f9_32 := reached 20240901
theorem rule_4efb20da22f9_32 (d : Nat) (h : check_4efb20da22f9_32 d) (later : Nat) (le : d ≤ later) :
    check_4efb20da22f9_32 later := reached_later h le
example : ¬ check_4efb20da22f9_32 20240831 ∧ check_4efb20da22f9_32 20240901 := by
  unfold check_4efb20da22f9_32 reached
  decide

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文
第二十五条　本条例自2024年10月31日起施行。
施行日 · 「本条例自2024年10月31日起施行。」
-/
def check_0603ba94536e_25 := reached 20241031
theorem rule_0603ba94536e_25 (d : Nat) (h : check_0603ba94536e_25 d) (later : Nat) (le : d ≤ later) :
    check_0603ba94536e_25 later := reached_later h le
example : ¬ check_0603ba94536e_25 20241030 ∧ check_0603ba94536e_25 20241031 := by
  unfold check_0603ba94536e_25 reached
  decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第十八条　单位和个人不得擅自占用道路、桥梁、人行天桥、地下通道以及其他公共场所摆摊经营、兜售物品以及堆放物品，影响市容环境卫生。
临街商场、门店不得擅自超出门窗、外墙经营。
违反前两款规定的，责令改正；拒不改正的，对个人处五十元以上五百元以下罚款，对单位处五百元以上二千元以下罚款。
区县（自治县）人民政府应当根据本地区实际情况，广泛征求居民意见，制定临时占道经营点的规划并予以公布。
区县（自治县）人民政府应当按照临时占道经营点规划和相关要求，综合考虑市容环境卫生、交通安全、公共安全、消费需求等因素，制定临时占道经营设置管理方案，明确允许临时占道经营、超出门窗和外墙经营等经营活动的区域范围、时段、业态以及市容环境卫生的责任主体、管理要求，并向社会公布。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_2d3be3925d68_18 := inBand 5000 50000
theorem rule_2d3be3925d68_18 (fen : Nat) :
    check_2d3be3925d68_18 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_2d3be3925d68_18 4999, check_2d3be3925d68_18 5000, check_2d3be3925d68_18 50000, check_2d3be3925d68_18 50001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第二十条　开挖道路或者在道路上维修管道、疏浚排水设施或者栽培、整修植物等作业，应当按规定的时间进行。作业者应当及时清除渣土、淤泥、污物、枝叶，保持路面清洁。其中可能产生扬尘的施工应当采取湿法等能有效防止扬尘的作业方式。
违反前款规定，未在规定时间作业的，责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_2d3be3925d68_20 := inBand 50000 200000
theorem rule_2d3be3925d68_20 (fen : Nat) :
    check_2d3be3925d68_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_2d3be3925d68_20 49999, check_2d3be3925d68_20 50000, check_2d3be3925d68_20 200000, check_2d3be3925d68_20 200001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第二十一条　经市政设施主管部门批准临时占用道路堆放建筑材料的，应当放置整齐，散体、流体物料应当围挡存放。
违反前款规定的，责令改正，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_2d3be3925d68_21 := inBand 50000 200000
theorem rule_2d3be3925d68_21 (fen : Nat) :
    check_2d3be3925d68_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_2d3be3925d68_21 49999, check_2d3be3925d68_21 50000, check_2d3be3925d68_21 200000, check_2d3be3925d68_21 200001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第二十三条　在建筑物平街层外墙安装的空调、排气扇，底部应当高于人行道路面二米。
违反规定的，责令限期改正；逾期未改正的，强制拆除，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_2d3be3925d68_23 := inBand 10000 50000
theorem rule_2d3be3925d68_23 (fen : Nat) :
    check_2d3be3925d68_23 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_2d3be3925d68_23 9999, check_2d3be3925d68_23 10000, check_2d3be3925d68_23 50000, check_2d3be3925d68_23 50001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第二十四条　主、次干道两侧建筑物的业主或者使用者，不得在建筑物顶部、平台堆放影响市容的物品，不得在建筑物临街面超出建筑物墙体设置防护网或者吊挂物品，不得设置遮阳伞、篷盖。
违反前款规定的，责令限期改正；逾期未改正的，强制拆除，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_2d3be3925d68_24 := inBand 10000 50000
theorem rule_2d3be3925d68_24 (fen : Nat) :
    check_2d3be3925d68_24 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_2d3be3925d68_24 9999, check_2d3be3925d68_24 10000, check_2d3be3925d68_24 50000, check_2d3be3925d68_24 50001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第二十五条　主、次干道两侧的建筑物前，需要设置隔离设施的，应当采用绿篱、花坛、草坪、栅栏等作为隔离设施，其造型、色调应当与周围环境协调，并保持环境整洁、美观。
修建封闭式隔离设施的，责令限期拆除，逾期不拆除的，强制拆除，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_2d3be3925d68_25 := inBand 1000000 3000000
theorem rule_2d3be3925d68_25 (fen : Nat) :
    check_2d3be3925d68_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2d3be3925d68_25 999999, check_2d3be3925d68_25 1000000, check_2d3be3925d68_25 3000000, check_2d3be3925d68_25 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第二十六条　主、次干道以外的其他地区的建筑物，需要设置遮阳伞或者篷盖的，应当按照高度不低于2米，伸出宽度不超过1.5米的标准设置，并保持整洁、美观。
违反前款规定的，责令限期改正；逾期未改正的，强制拆除，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_2d3be3925d68_26 := inBand 10000 50000
theorem rule_2d3be3925d68_26 (fen : Nat) :
    check_2d3be3925d68_26 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_2d3be3925d68_26 9999, check_2d3be3925d68_26 10000, check_2d3be3925d68_26 50000, check_2d3be3925d68_26 50001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第三十条　机关、团体、部队、院校、企事业单位和其他组织及个体工商户的名称、字号、标志等牌匾和标识，应当无污损、无残缺。
违反前款规定的，责令限期改正，逾期未改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_2d3be3925d68_30 := inBand 10000 50000
theorem rule_2d3be3925d68_30 (fen : Nat) :
    check_2d3be3925d68_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_2d3be3925d68_30 9999, check_2d3be3925d68_30 10000, check_2d3be3925d68_30 50000, check_2d3be3925d68_30 50001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第三十一条　利用充气式装置在公共场所设置非经营性宣传品的，设置期限不得超过十日，并到市容环境卫生主管部门备案。
利用充气式装置在公共场所设置临时经营性宣传品的，按户外广告设置许可的有关规定办理。
广告经营者应当保持充气式装置的整洁美观，无破损残缺。违反规定的，强制拆除，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_2d3be3925d68_31 := inBand 50000 200000
theorem rule_2d3be3925d68_31 (fen : Nat) :
    check_2d3be3925d68_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_2d3be3925d68_31 49999, check_2d3be3925d68_31 50000, check_2d3be3925d68_31 200000, check_2d3be3925d68_31 200001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第三十二条　禁止在树木和建筑物、构筑物或者其他设施上乱张贴、乱刻画、乱涂写、乱吊挂。零星招贴物应当在固定的公共招贴栏中张贴。违反规定的，责令限期清除，并处五十元以上五百元以下罚款；情节严重的，处五百元以上五千元以下罚款。
对在乱张贴、乱刻画、乱涂写行为中公布其电话号码的行为人，由市容环境卫生主管部门通知当事人在指定的时间和地点接受处理。逾期不接受处理的，由市容环境卫生主管部门通知电信业务经营单位采取暂停违法行为人使用的电话号码等强制措施。
电信业务经营单位在收到通知的二十四小时内应当暂停违法行为人电话号码的使用。违法行为人在暂停电话号码使用期间接受市容环境卫生主管部门处理的，市容环境卫生主管部门应当及时通知通讯经营单位恢复其电话号码使用功能。暂停及重新开通电话号码使用所需费用由违法行为人承担。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_2d3be3925d68_32 := inBand 5000 50000
theorem rule_2d3be3925d68_32 (fen : Nat) :
    check_2d3be3925d68_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_2d3be3925d68_32 4999, check_2d3be3925d68_32 5000, check_2d3be3925d68_32 50000, check_2d3be3925d68_32 50001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第三十六条　集贸摊区市场、临街门店的业主或者经营者应当按市容环境卫生主管部门要求设置垃圾收集容器，及时清运垃圾，保持环境整洁。
违反前款规定的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_2d3be3925d68_36 := inBand 5000 50000
theorem rule_2d3be3925d68_36 (fen : Nat) :
    check_2d3be3925d68_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_2d3be3925d68_36 4999, check_2d3be3925d68_36 5000, check_2d3be3925d68_36 50000, check_2d3be3925d68_36 50001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第三十七条　饲养宠物不得影响市容环境卫生，宠物在公共场所产生的粪便，饲养人应当立即清除。
不立即清除的，处以五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_2d3be3925d68_37 := inBand 5000 10000
theorem rule_2d3be3925d68_37 (fen : Nat) :
    check_2d3be3925d68_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_2d3be3925d68_37 4999, check_2d3be3925d68_37 5000, check_2d3be3925d68_37 10000, check_2d3be3925d68_37 10001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第三十八条　一切单位和个人应当爱护市容环境卫生，遵守下列规定：
（一）不随地吐痰、便溺；
（二）不随地吐口香糖，不乱丢果皮、纸屑、烟头及食品包装等废弃物；
（三）不将污水排放或者倾倒在街面；
（四）不在非指定地点焚烧树叶、垃圾；
（五）不在住宅楼、居民社区饲养鸡、鸭、鹅、兔、羊、猪、食用鸽等家畜家禽。
违反前款第一项、第三项、第五项规定的，责令改正，并对个人处五十元以上二百元以下罚款，对单位处二百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_2d3be3925d68_38 := inBand 5000 20000
theorem rule_2d3be3925d68_38 (fen : Nat) :
    check_2d3be3925d68_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_2d3be3925d68_38 4999, check_2d3be3925d68_38 5000, check_2d3be3925d68_38 20000, check_2d3be3925d68_38 20001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第四十三条　水域范围内的船舶、趸船或者娱乐、餐饮等设施的所有者和经营者应当遵守下列规定：
（一）配备负责垃圾、粪便、污水接收处理等环境卫生事务的人员；
（二）设置垃圾密闭储存容器和粪便、污水接收或者处理设施；
（三）建立垃圾、粪便、污水处理或者接收移交证明专用记录簿；
（四）船舶垃圾中有毒有害、易燃易爆等废弃物的收集、运输和处理，应当按国家有关规定办理；
（五）冲洗甲板或者船舱不得将垃圾冲入水体；
（六）来自疫情港口的船舶产生的垃圾、粪便，应当先经卫生检疫机构卫生处理后，方可委托清除。
违反前款第一项、第二项、第三项、第六项规定的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_2d3be3925d68_43 := inBand 50000 500000
theorem rule_2d3be3925d68_43 (fen : Nat) :
    check_2d3be3925d68_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_2d3be3925d68_43 49999, check_2d3be3925d68_43 50000, check_2d3be3925d68_43 500000, check_2d3be3925d68_43 500001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第四十五条　船舶经营管理者应当如实记录垃圾、粪便、污水处理设施运行或者接收转运情况，《船舶垃圾粪便污水接收证明》应当保存一年，以备检查。
违反前款规定的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_2d3be3925d68_45 := inBand 100000 500000
theorem rule_2d3be3925d68_45 (fen : Nat) :
    check_2d3be3925d68_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2d3be3925d68_45 99999, check_2d3be3925d68_45 100000, check_2d3be3925d68_45 500000, check_2d3be3925d68_45 500001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第四十九条　禁止在主、次干道的车行道、人行道上设置机动车辆清洗、维护、装饰场所。
依据规划设置的车辆清洗场所，应当符合容貌标准，进出口道路应当硬化处理，排污设施应当符合有关技术规范。
违反规定的，责令限期拆除；拒不拆除的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_2d3be3925d68_49 := inBand 50000 500000
theorem rule_2d3be3925d68_49 (fen : Nat) :
    check_2d3be3925d68_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_2d3be3925d68_49 49999, check_2d3be3925d68_49 50000, check_2d3be3925d68_49 500000, check_2d3be3925d68_49 500001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第五十一条　生活垃圾实行袋装化、标准化收集管理，并逐步实行分类回收，综合利用。
生活垃圾应当做到日集日清，车辆机具保持容貌整洁，密闭运输，不得暴露、散落、滴漏。
不得将医疗垃圾、有毒有害垃圾混入生活垃圾；违反规定的，责令改正，没收违法所得，处五万元以上二十万元以下罚款，拒不改正的，处二十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_2d3be3925d68_51 := inBand 5000000 20000000
theorem rule_2d3be3925d68_51 (fen : Nat) :
    check_2d3be3925d68_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_2d3be3925d68_51 4999999, check_2d3be3925d68_51 5000000, check_2d3be3925d68_51 20000000, check_2d3be3925d68_51 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第五十二条　生活垃圾处理场（厂）应当严格按照国家规定的处理技术、规程、规范和标准进行处理。
生活垃圾处理场（厂）达到填埋容量的，应当及时封闭，并采取有效措施防止污染环境。
违反规定的，责令改正，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_2d3be3925d68_52 := inBand 200000 1000000
theorem rule_2d3be3925d68_52 (fen : Nat) :
    check_2d3be3925d68_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_2d3be3925d68_52 199999, check_2d3be3925d68_52 200000, check_2d3be3925d68_52 1000000, check_2d3be3925d68_52 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第五十三条　经营生活垃圾清扫、收集、运输和处理，实行许可制度。经营生活垃圾清扫、收集、运输和处理的单位应当取得市容环境卫生主管部门核发的《城市生活垃圾经营许可证》。
未经许可，擅自经营的，责令停止经营，处五千元以上五万元以下罚款。
生活垃圾经营管理办法由市人民政府另行制定。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_2d3be3925d68_53 := inBand 500000 5000000
theorem rule_2d3be3925d68_53 (fen : Nat) :
    check_2d3be3925d68_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2d3be3925d68_53 499999, check_2d3be3925d68_53 500000, check_2d3be3925d68_53 5000000, check_2d3be3925d68_53 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第六十条　禁止未采取密闭措施的车辆在城市道路上运输建筑渣土、砂石、垃圾等易撒漏物质。
违反前款规定的，责令改正，并处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2d3be3925d68_60 := inBand 200000 2000000
theorem rule_2d3be3925d68_60 (fen : Nat) :
    check_2d3be3925d68_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2d3be3925d68_60 199999, check_2d3be3925d68_60 200000, check_2d3be3925d68_60 2000000, check_2d3be3925d68_60 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第六十一条　密闭式运输车辆运输建筑渣土、砂石、垃圾等易撒漏物质，未密闭运输，造成飞扬、泄漏、撒落污染道路的，责令及时清除，并处二千元以上二万元以下罚款；拒不改正的，可暂扣建筑垃圾相关许可证件。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2d3be3925d68_61 := inBand 200000 2000000
theorem rule_2d3be3925d68_61 (fen : Nat) :
    check_2d3be3925d68_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2d3be3925d68_61 199999, check_2d3be3925d68_61 200000, check_2d3be3925d68_61 2000000, check_2d3be3925d68_61 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第六十二条　建筑工地及垃圾处理场的进出路口路面应硬化处理，配设车辆冲洗设施（含排水沟、沉沙井等），保持周边环境清洁。
违反规定的，责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_2d3be3925d68_62 := inBand 1000000 10000000
theorem rule_2d3be3925d68_62 (fen : Nat) :
    check_2d3be3925d68_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2d3be3925d68_62 999999, check_2d3be3925d68_62 1000000, check_2d3be3925d68_62 10000000, check_2d3be3925d68_62 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第六十三条　工业区、旅游景区、机场、车站、港口、码头、公园、体育场（馆）、影剧院、宾（旅）馆以及大中型餐厅、商场、集贸市场、新区开发、旧城改造和新建住宅区等，应当按照规划要求和国家规定的标准配套建设厕所、密闭式垃圾收容器、废物箱等环境卫生设施，对公众免费开放使用。
应当免费开放的厕所收取费用的，责令改正，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_2d3be3925d68_63 := inBand 50000 200000
theorem rule_2d3be3925d68_63 (fen : Nat) :
    check_2d3be3925d68_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_2d3be3925d68_63 49999, check_2d3be3925d68_63 50000, check_2d3be3925d68_63 200000, check_2d3be3925d68_63 200001) =
    (false, true, true, false) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文
第六十五条　不得擅自拆除、占用、关闭公厕等环境卫生设施或者改变其用途。
确需拆除、关闭和改变其用途的，应当经市容环境卫生主管部门批准，并按规划优先重建或者还建，其费用由拆除单位承担。
拆除单位在提交拆除申请时，应当同时提交重建或者还建环卫设施的方案。
不按规划方案重建、还建被拆除的环卫设施，或者擅自占用、关闭公厕等环境卫生设施的，责令改正，并处三千元以上三万元以下罚款。
擅自拆除公厕等环境卫生设施的，责令限期原地或者就近恢复。逾期不恢复的，按被拆除设施重置评估价格收取赔偿金，并处重置评估价格二至三倍罚款。所收取的赔偿金专门用于重建公厕等环境卫生设施。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_2d3be3925d68_65 := inBand 300000 3000000
theorem rule_2d3be3925d68_65 (fen : Nat) :
    check_2d3be3925d68_65 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_2d3be3925d68_65 299999, check_2d3be3925d68_65 300000, check_2d3be3925d68_65 3000000, check_2d3be3925d68_65 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文
第五十条　在城市照明设施上禁止下列行为：
（一）擅自迁移、拆除、改动城市照明设施；
（二）擅自在城市照明设施上设置广告、架设通信线（缆）、闭路线（缆）、电力线（缆）及安装其他设施；
（三）围圈、占用城市照明设施；
（四）在城市照明设施附近搭设炉灶或者使用其他明火；
（五）在城市照明设施杆塔基础或者地下管线安全地带堆放杂物、挖掘取土、倾倒腐蚀性废液（渣）；
（六）损坏、盗窃城市照明设施；
（七）其他损坏城市照明设施的行为。
禁止行为 · 「在城市照明设施上禁止下列行为：」
-/
def check_c13323a40263_50 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c13323a40263_50 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c13323a40263_50 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c13323a40263_50, and_assoc]
example : (check_c13323a40263_50 false false false false false false false, check_c13323a40263_50 false false false false false false true, check_c13323a40263_50 true false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文
第五十五条　违反本条例规定的行为，法律、行政法规已有处罚规定的，适用其规定。
违反本条例规定，有下列情形之一的，由城市管理主管部门按照设施管理权限责令改正，并视情节轻重程度按照以下规定予以处罚：
（一）违反第十一条第一款、第二十一条第二项、第三项、第三十六条规定的，处二千元以上二万元以下罚款。
（二）违反第二十六条第一项、第二项、第三项、第五项、第六项、第二十七条第一款、第三十四条、第三十五条、第三十八条第二款、第三十八条第一款第三项、第四项规定的，处四千元以上二万元以下罚款。
（三）违反第四十四条第一项、第五项、第七项规定的，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款。
（四）违反第二十二条、第三十三条规定的，处一千元以上五千元以下罚款。
（五）违反第四十七条第一款规定的，限期采取治理措施，补办城市排水许可证，可以处五十万元以下罚款。
其中，对违反本条例第二十一条第三项、第三十八条第一款第四项以及第四十四条第五项的违法行为，由城市管理主管部门责令限期拆除；逾期不拆除的，依法组织强制拆除，费用由违法者承担。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c13323a40263_55 := inBand 200000 2000000
theorem rule_c13323a40263_55 (fen : Nat) :
    check_c13323a40263_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c13323a40263_55 199999, check_c13323a40263_55 200000, check_c13323a40263_55 2000000, check_c13323a40263_55 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文
第十三条　从事建筑活动的当事人必须在资质证书许可的范围内从事建筑活动，并接受颁证部门的资质审查。
从事建筑活动的企业、事业单位合并、分立、解散等，须于变更后三十日内，向颁证部门办理变更或者注销手续。
日数余量 · 「三十日内」
-/
def check_9502480e74c6_13 := remaining .day 30
theorem rule_9502480e74c6_13 (used : Nat) :
    (∃ r : Int, check_9502480e74c6_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9502480e74c6_13 .day 29, check_9502480e74c6_13 .day 30, check_9502480e74c6_13 .day 31, check_9502480e74c6_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文
第五十五条　建设单位收到建筑工程竣工报告后，应当组织设计、施工、监理等有关单位进行竣工验收。
建筑工程竣工验收应当具备下列条件：
（一）完成建设工程设计和合同约定的各项内容；
（二）有完整的技术档案和施工管理资料；
（三）有工程使用的主要建筑材料、建筑构配件和设备的进场实验报告；
（四）有勘察、设计、施工、工程监理等单位分别签署的质量合格文件；
（五）有施工单位签署的工程保修书。
全部条件 · 「建筑工程竣工验收应当具备下列条件：」
-/
def check_9502480e74c6_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_9502480e74c6_55 (x1 x2 x3 x4 x5 : Bool) :
    check_9502480e74c6_55 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_9502480e74c6_55, and_assoc]
example : (check_9502480e74c6_55 true true true true true, check_9502480e74c6_55 true true true true false, check_9502480e74c6_55 false true true true true) =
    (true, false, false) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文
第六十条　建设单位违反本条例规定，有下列行为之一的，由县级以上住房城乡建设主管部门予以相应处罚：
（一）未按照规定办理建筑工程施工许可证和开工审批手续而擅自施工的；
（二）未按照国家和本市有关规定实行工程监理的；
（三）涉及建筑物主体或者承重结构变动的装饰、装修工程及大型维修工程没有设计方案的；
（四）擅自更改设计和改变使用功能的；
（五）建筑工程未经竣工验收或者竣工验收不合格擅自交付使用，以及对不合格的建设工程按照合格工程验收的；
（六）未按照规定时限审定竣工结算的。
其中，违反第一项的，责令停止施工，限期改正，处工程合同价款百分之一以上百分之二以下的罚款。
违反第二项的，责令改正，处二十万元以上五十万元以下的罚款。
违反第三项的，责令改正，处五十万元以上一百万元以下的罚款；造成损失的，依法承担赔偿责任。
违反第四项、第六项的，责令停止施工或者停止交付使用，可以处一万元以上十万元以下的罚款。造成损失的，依法承担赔偿责任。
违反第五项的，责令改正，处工程合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_9502480e74c6_60 := inBand 20000000 50000000
theorem rule_9502480e74c6_60 (fen : Nat) :
    check_9502480e74c6_60 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_9502480e74c6_60 19999999, check_9502480e74c6_60 20000000, check_9502480e74c6_60 50000000, check_9502480e74c6_60 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文
第六十一条　建筑企业违反本条例规定，有下列行为之一的，由县级以上住房城乡建设主管部门予以相应处罚：
（一）在投标活动中哄抬或者不合理降低标价，串通投标的；
（二）不按照工程设计文件或者施工技术标准施工的；
（三）使用不合格的建筑材料、建筑构配件和设备的；
（四）不履行保修义务或者拖延履行保修义务的，在保修期内因屋顶、墙面渗漏、开裂等质量缺陷造成损失的，承担赔偿责任。
其中，违反第一项的，中标无效，处中标项目金额千分之五以上千分之十以下的罚款，对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下的罚款；有违法所得的，并处没收违法所得；情节严重的，取消其一年至二年内参加依法必须进行招标的项目的投标资格并予以公告，直至由市场监管部门吊销营业执照；构成犯罪的，依法追究刑事责任。给他人造成损失的，依法承担赔偿责任。
违反第二项、第三项的，责令改正，处工程合同价款百分之二以上百分之四以下的罚款；造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书。
违反第四项的，责令改正，处十万元以上二十万元以下的罚款，并对在保修期内因质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_9502480e74c6_61 := inBand 10000000 20000000
theorem rule_9502480e74c6_61 (fen : Nat) :
    check_9502480e74c6_61 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_9502480e74c6_61 9999999, check_9502480e74c6_61 10000000, check_9502480e74c6_61 20000000, check_9502480e74c6_61 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文
第十八条　建筑工程项目竣工后，建设单位应当持有关批准文件，以及设计、施工、监理、用材等资料和其他与能效测评有关的资料，向住房城乡建设主管部门申请建筑能效测评。
住房城乡建设主管部门收到申请后，对资料齐备的，应当在十五日内完成建筑能效测评工作。经测评达到建筑节能强制标准要求的，根据测评结果发给相应的建筑能效标识和证书，作为享受有关优惠政策的依据；经测评达不到建筑节能强制标准要求的，应当出具建筑能效不合格意见。对资料不齐备的，应当场一次性告知申请人补齐相关资料。
住房城乡建设主管部门可以委托建筑节能管理机构具体实施建筑能效测评和建筑能效标识、证书的发放。建筑能效测评不收取费用。
日数余量 · 「十五日内」
-/
def check_16d9b2888cc0_18 := remaining .day 15
theorem rule_16d9b2888cc0_18 (used : Nat) :
    (∃ r : Int, check_16d9b2888cc0_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_16d9b2888cc0_18 .day 14, check_16d9b2888cc0_18 .day 15, check_16d9b2888cc0_18 .day 16, check_16d9b2888cc0_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文
第三十五条　违反本条例规定，有下列行为之一的，由住房城乡建设主管部门依照有关法律、法规的规定予以处罚：
（一）设计单位未按照建筑节能强制性标准进行设计的；
（二）施工图审查机构出具虚假审查合格报告的；
（三）建设单位明示或者暗示设计单位、施工单位违反建筑节能强制性标准进行设计、施工的；
（四）建设单位采购的相关材料、产品、设备及建筑构配件不符合建筑节能强制性标准和施工图设计文件要求的；
（五）建设单位明示或者暗示施工单位使用不符合建筑节能强制性标准和施工图设计文件要求的材料、产品、设备及建筑构配件的；
（六）施工单位未按照建筑节能强制性标准进行施工的；
（七）施工单位对国家和本市规定必须实行见证取样和送检的材料、部品，未在建设单位或者监理单位监督下进行现场取样，送建筑节能检测机构进行检测的；
（八）施工单位使用能耗指标不符合建筑节能强制性标准和施工图设计文件的墙体材料、保温材料、门窗、采暖空调系统、照明设备的；
（九）监理单位未按照建筑节能强制性标准实施监理的；
（十）房地产开发企业在销售商品房时，未向购买人明示所销售房屋的能效水平、节能措施及保护要求、节能工程质量保修期等基本信息的。
任一情形 · 「违反本条例规定，有下列行为之一的，由住房城乡建设主管部门依照有关法律、法规的规定予以处罚：」
-/
def check_16d9b2888cc0_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_16d9b2888cc0_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_16d9b2888cc0_35 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_16d9b2888cc0_35, and_assoc]
example : (check_16d9b2888cc0_35 false false false false false false false false false false, check_16d9b2888cc0_35 false false false false false false false false false true, check_16d9b2888cc0_35 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文
第三十六条　违反本条例规定，建设单位有下列行为之一的，由住房城乡建设主管部门予以处罚：
（一）建筑工程项目未经建筑能效测评，或者建筑能效测评不合格组织竣工验收并出具竣工验收合格报告的，责令改正，处建筑项目施工合同价款百分之二以下的罚款；
（二）未将建筑能效标识在建筑物显著位置予以公示的，责令限期改正，逾期未改正的，处一万元以下的罚款；
（三）使用伪造的节能建筑能效标识或者冒用建筑能效标识的，责令改正，处一万元以上十万元以下的罚款。
任一情形 · 「违反本条例规定，建设单位有下列行为之一的，由住房城乡建设主管部门予以处罚：」
-/
def check_16d9b2888cc0_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_16d9b2888cc0_36 (x1 x2 x3 : Bool) :
    check_16d9b2888cc0_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_16d9b2888cc0_36, and_assoc]
example : (check_16d9b2888cc0_36 false false false, check_16d9b2888cc0_36 false false true, check_16d9b2888cc0_36 true false false) =
    (false, true, true) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文
第七条　市住房城乡建设主管部门应当自接到申请之日起五个工作日内进行审查，材料齐全、符合法定形式的，应予受理；材料不齐全，或不符合法定形式的，应当场或自接到申请之日起五个工作日内一次性告知申请人需补正的全部材料。
市住房城乡建设主管部门应当自决定受理申请之日起二十个工作日内完成审查工作。符合条件的，核发资质证书；不符合条件的，不予许可，退回全部材料并书面说明理由。
依法应由国务院住房城乡建设主管部门审批的资质，按有关规定转报国务院住房城乡建设主管部门审批，并告知申请人。
工作日数余量 · 「自决定受理申请之日起二十个工作日内」
-/
def check_5bd4a108cdc1_7 := remaining .workday 20
theorem rule_5bd4a108cdc1_7 (used : Nat) :
    (∃ r : Int, check_5bd4a108cdc1_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_5bd4a108cdc1_7 .workday 19, check_5bd4a108cdc1_7 .workday 20, check_5bd4a108cdc1_7 .workday 21, check_5bd4a108cdc1_7 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文
第十二条　市住房城乡建设主管部门应当自收到注册申请之日起五个工作日内进行审查，材料齐全、符合法定形式的，应予受理；材料不齐全或不符合法定形式的，应当场或自收到申请之日起五个工作日内一次性告知申请人需补正的全部材料。
市住房城乡建设主管部门应当自决定受理申请之日起二十个工作日内完成审查工作。符合条件的，核发注册证书、注册执业印章；不符合条件的，不予注册，退回全部材料并书面说明理由。
依法应由国务院住房城乡建设主管部门注册的，按有关规定转报国务院住房城乡建设主管部门审批，并告知申请人。
工作日数余量 · 「自收到注册申请之日起五个工作日内」
-/
def check_5bd4a108cdc1_12 := remaining .workday 5
theorem rule_5bd4a108cdc1_12 (used : Nat) :
    (∃ r : Int, check_5bd4a108cdc1_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5bd4a108cdc1_12 .workday 4, check_5bd4a108cdc1_12 .workday 5, check_5bd4a108cdc1_12 .workday 6, check_5bd4a108cdc1_12 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文
第二十条　发包方应当在发出招标文件之前将招标文件送有关行政主管部门进行备案，并在确定中标人之日起十五日内，将招标情况书面报送有关行政主管部门备案。
日数余量 · 「十五日内」
-/
def check_5bd4a108cdc1_20 := remaining .day 15
theorem rule_5bd4a108cdc1_20 (used : Nat) :
    (∃ r : Int, check_5bd4a108cdc1_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5bd4a108cdc1_20 .day 14, check_5bd4a108cdc1_20 .day 15, check_5bd4a108cdc1_20 .day 16, check_5bd4a108cdc1_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文
第三十二条　住房城乡建设主管部门或交通、水利等主管部门应当自收到初步设计审批申请之日起五个工作日内进行审查，材料齐全、符合法定形式的，应予受理；材料不齐全或者不符合法定形式的，应当场或自收到申请之日起五个工作日内一次性告知申请人需补正的全部材料。
住房城乡建设主管部门或交通、水利等主管部门应当自受理申请之日起三十个工作日（含并联审批时间）内完成审查工作。符合条件的，予以批准；不符合条件的，不予批准，退回全部材料并书面说明理由。
工作日数余量 · 「自收到初步设计审批申请之日起五个工作日内」
-/
def check_5bd4a108cdc1_32 := remaining .workday 5
theorem rule_5bd4a108cdc1_32 (used : Nat) :
    (∃ r : Int, check_5bd4a108cdc1_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5bd4a108cdc1_32 .workday 4, check_5bd4a108cdc1_32 .workday 5, check_5bd4a108cdc1_32 .workday 6, check_5bd4a108cdc1_32 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文
第三十五条　市住房城乡建设主管部门应当自收到超限高层建筑工程抗震设防设计专项审查申请之日起五个工作日内进行审查，材料齐全、符合法定形式的，应予受理；材料不齐全或不符合法定形式的，应当场或自收到申请之日起五个工作日内一次性告知申请人需补正的全部材料。
市住房城乡建设主管部门应当自受理申请之日起十个工作日内组成专家评审委员会，并将申请材料送交评审委员会评审。评审委员会认为合格的，市住房城乡建设主管部门应当在十日内核发核准通知书；评审委员会认为不合格的，市住房城乡建设主管部门应当在十日内作出不予核准的决定，退回全部材料并书面说明理由。
工作日数余量 · 「自收到超限高层建筑工程抗震设防设计专项审查申请之日起五个工作日内」
-/
def check_5bd4a108cdc1_35 := remaining .workday 5
theorem rule_5bd4a108cdc1_35 (used : Nat) :
    (∃ r : Int, check_5bd4a108cdc1_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5bd4a108cdc1_35 .workday 4, check_5bd4a108cdc1_35 .workday 5, check_5bd4a108cdc1_35 .workday 6, check_5bd4a108cdc1_35 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文
第四十二条　建设工程设计单位不依据经审查合格的勘察、设计文件进行设计并交付使用的，责令改正，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_5bd4a108cdc1_42 := inBand 10000000 30000000
theorem rule_5bd4a108cdc1_42 (fen : Nat) :
    check_5bd4a108cdc1_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_5bd4a108cdc1_42 9999999, check_5bd4a108cdc1_42 10000000, check_5bd4a108cdc1_42 30000000, check_5bd4a108cdc1_42 30000001) =
    (false, true, true, false) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文
第四十三条　建设工程勘察、设计单位有以下行为之一的，责令改正，没收违法所得，并处一万元以上十万元以下的罚款；造成工程质量事故的，责令停业整顿，并根据情节轻重给予降低资质等级或吊销资质证书的处罚；造成损失的，还应依法承担赔偿责任：
（一）选用国家和本市禁止、淘汰的技术或产品的；
（二）采用国际标准或国外标准，未按规定备案的；
（三）伪造建设工程勘察、设计文件的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_5bd4a108cdc1_43 := inBand 1000000 10000000
theorem rule_5bd4a108cdc1_43 (fen : Nat) :
    check_5bd4a108cdc1_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5bd4a108cdc1_43 999999, check_5bd4a108cdc1_43 1000000, check_5bd4a108cdc1_43 10000000, check_5bd4a108cdc1_43 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文
第四十四条　建设单位伪造、涂改勘察、设计文件并交付使用的，责令改正，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5bd4a108cdc1_44 := inBand 1000000 10000000
theorem rule_5bd4a108cdc1_44 (fen : Nat) :
    check_5bd4a108cdc1_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5bd4a108cdc1_44 999999, check_5bd4a108cdc1_44 1000000, check_5bd4a108cdc1_44 10000000, check_5bd4a108cdc1_44 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文
第五十六条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_319d75fe0530_56 := reached 20250301
theorem rule_319d75fe0530_56 (d : Nat) (h : check_319d75fe0530_56 d) (later : Nat) (le : d ≤ later) :
    check_319d75fe0530_56 later := reached_later h le
example : ¬ check_319d75fe0530_56 20250228 ∧ check_319d75fe0530_56 20250301 := by
  unfold check_319d75fe0530_56 reached
  decide

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文
第二十一条　开展志愿服务活动，志愿者、志愿服务组织和志愿服务对象应当就志愿服务内容协商一致。
有下列情形之一的，应当签订书面协议：
（一）对人身安全、身心健康有较高风险的；
（二）连续三个月以上专职服务的；
（三）为大型社会公益活动提供志愿服务的；
（四）组织志愿者在市外开展志愿服务活动的；
（五）涉及境外人员的；
（六）任何一方要求签订书面协议的。
任一情形 · 「有下列情形之一的，应当签订书面协议：」
-/
def check_b0e86174e2ee_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b0e86174e2ee_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b0e86174e2ee_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b0e86174e2ee_21, and_assoc]
example : (check_b0e86174e2ee_21 false false false false false false, check_b0e86174e2ee_21 false false false false false true, check_b0e86174e2ee_21 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文
第十条　组织劳务输出的单位在劳务输出活动中隐瞒真实情况，或者发现务工妇女有被拐卖危险，而不采取有效措施制止，致使输出的务工妇女被拐卖的，由公安机关对单位处一万元以上三万元以下罚款；对单位直接负责的主管人员和其他直接责任人员处五千元以上一万元以下的罚款。
前款行为符合本条例第二条第一款或第九条规定的情形的，分别依照本条例第二条第一款或第九条的规定处罚。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_bf225a005086_10 := inBand 1000000 3000000
theorem rule_bf225a005086_10 (fen : Nat) :
    check_bf225a005086_10 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_bf225a005086_10 999999, check_bf225a005086_10 1000000, check_bf225a005086_10 3000000, check_bf225a005086_10 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文
第十一条　从事交通运输业和旅店业、房屋出租业的单位和个人，对正在发生的拐卖妇女、儿童违法犯罪活动放任不管，不采取有效措施予以制止，又不及时报告公安机关，造成严重后果的，由公安机关对单位处三千元以上一万元以下罚款；对单位直接负责的主管人员和其他直接责任人员，以及个体业主处二千元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_bf225a005086_11 := inBand 300000 1000000
theorem rule_bf225a005086_11 (fen : Nat) :
    check_bf225a005086_11 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_bf225a005086_11 299999, check_bf225a005086_11 300000, check_bf225a005086_11 1000000, check_bf225a005086_11 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文
第二十三条　当事人对公安机关依照本条例作出的行政处罚和行政强制措施不服的，可在接到通知之日起十五日内向上一级主管机关申请复议或者向人民法院提起行政诉讼，法律和行政法规另有规定的，从其规定。
日数余量 · 「十五日内」
-/
def check_bf225a005086_23 := remaining .day 15
theorem rule_bf225a005086_23 (used : Nat) :
    (∃ r : Int, check_bf225a005086_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bf225a005086_23 .day 14, check_bf225a005086_23 .day 15, check_bf225a005086_23 .day 16, check_bf225a005086_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文
第九条　  编制户外广告设置规划应当采取听证会等形式，征求有关行业协会、广告经营者、专家及社会公众的意见。
户外广告设置规划应当自批准之日起十个工作日内，由批准机关向公众公布。户外广告设置规划一经公布，不得随意更改。确需调整的，应当按照本条例规定的程序公开征求意见、报经批准，并向社会公布。
工作日数余量 · 「自批准之日起十个工作日内」
-/
def check_48c03fe9e630_9 := remaining .workday 10
theorem rule_48c03fe9e630_9 (used : Nat) :
    (∃ r : Int, check_48c03fe9e630_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_48c03fe9e630_9 .workday 9, check_48c03fe9e630_9 .workday 10, check_48c03fe9e630_9 .workday 11, check_48c03fe9e630_9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文
第十四条　规划在市政设施上的户外商业广告位经营权应当采用公开拍卖方式有偿出让，由城市管理主管部门按照职责分工自户外广告设置规划公布后或者在规划广告位空置后的三十个工作日内组织拍卖。
城市管理主管部门应当在拍卖成交之日起五个工作日内，与买受人签订广告位设置合同。合同的内容包括使用人名称、广告位地址、使用期限、权利义务、使用的基本要求等。
市政设施上的户外商业广告位经营权出让收益应当上缴同级财政。
工作日数余量 · 「三十个工作日内」
-/
def check_48c03fe9e630_14 := remaining .workday 30
theorem rule_48c03fe9e630_14 (used : Nat) :
    (∃ r : Int, check_48c03fe9e630_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_48c03fe9e630_14 .workday 29, check_48c03fe9e630_14 .workday 30, check_48c03fe9e630_14 .workday 31, check_48c03fe9e630_14 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文
第十七条　户外商业广告的设置期限在规划期限内由合同约定。设置在市政设施和业主为国有或者国有控股的非市政设施上的户外广告，设置期限最长不得超过五年。
设置期限届满不需要继续设置的，原经营权人应当在十日内拆除。
在市政设施上和非市政设施上的业主为国有或者国有控股的广告位设置期限届满后，按照规划继续设置的，广告位经营权应当按照本条例规定重新公开出让。
日数余量 · 「十日内」
-/
def check_48c03fe9e630_17 := remaining .day 10
theorem rule_48c03fe9e630_17 (used : Nat) :
    (∃ r : Int, check_48c03fe9e630_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_48c03fe9e630_17 .day 9, check_48c03fe9e630_17 .day 10, check_48c03fe9e630_17 .day 11, check_48c03fe9e630_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文
第二十九条　有下列情形之一的，由市政主管部门或者有关城市管理主管部门依法予以处罚：
（一）未依法取得户外广告位经营权而设置户外广告的，责令限期拆除，处五万元罚款；逾期不拆除的，依法强制拆除。
（二）已取得户外广告位经营权但未按规划设置的，责令限期改正，处五千元以上一万元以下罚款；逾期不改正的，依法强制拆除。
（三）在城市市政设施或者高速公路建筑控制区范围内设置五十平方米以下户外广告的，责令限期拆除，处一万元以上五万元以下罚款；逾期不拆除的，依法强制拆除。
（四）户外广告设施残缺、污损、空置或者有安全隐患的，责令限期改正；逾期不改正的，责令限期拆除，处一千元以上五千元以下罚款；逾期不拆除的，依法强制拆除。
（五）设置户外广告不符合国家和本市户外广告的有关设置技术标准和规范的，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款，并依法强制拆除。
（六）设置户外广告违反本条例第十一条规定的，责令限期改正或拆除，处一万元以上五万元以下罚款；逾期不改正或者拆除的，依法强制拆除。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_48c03fe9e630_29 := inBand 500000 1000000
theorem rule_48c03fe9e630_29 (fen : Nat) :
    check_48c03fe9e630_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_48c03fe9e630_29 499999, check_48c03fe9e630_29 500000, check_48c03fe9e630_29 1000000, check_48c03fe9e630_29 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文
第三十条　有下列行为之一的，由市场监督管理部门予以处罚：
（一）擅自改变公益广告设施使用性质发布商业广告或者夹带商业广告内容的，责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
（二）违反本条例第二十四条规定发布户外广告的，责令限期拆除，处五千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_48c03fe9e630_30 := inBand 1000000 5000000
theorem rule_48c03fe9e630_30 (fen : Nat) :
    check_48c03fe9e630_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_48c03fe9e630_30 999999, check_48c03fe9e630_30 1000000, check_48c03fe9e630_30 5000000, check_48c03fe9e630_30 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文
第十三条　在技术贸易活动中，禁止下列行为：
（一）窃取、侵占他人技术秘密；
（二）损害单位或个人技术权益；
（三）假冒专利技术；
（四）以欺诈、胁迫等手段签订技术合同；
（五）虚假技术广告、宣传；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在技术贸易活动中，禁止下列行为：」
-/
def check_a3e27370ee86_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a3e27370ee86_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a3e27370ee86_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a3e27370ee86_13, and_assoc]
example : (check_a3e27370ee86_13 false false false false false false, check_a3e27370ee86_13 false false false false false true, check_a3e27370ee86_13 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第十七条　招标代理机构应当在招标人委托的范围内办理招标事宜，并遵守法律、法规关于招标人的规定。
招标代理机构不得与行政机关和其他国家机关，以及招标投标交易场所运行服务机构存在隶属关系或者其他利益关系。
招标代理机构及其从业人员不得有下列行为：
（一）采取行贿、提供回扣或者输送不正当利益等非法手段承揽业务；
（二）承担同一招标代理项目的投标代理或者投标咨询业务；
（三）以他人名义或者允许他人借自己名义承接招标代理业务；
（四）转让或者拆分招标代理业务；
（五）组织或者参与弄虚作假；
（六）违法收取费用；
（七）与招标人、投标人、评标专家、交易场所运行服务机构等串通投标；
（八）泄露应当保密的与招标投标活动有关的情况和资料；
（九）其他损害国家利益、社会公共利益和招标投标活动当事人合法权益的行为。
禁止行为 · 「招标代理机构及其从业人员不得有下列行为：」
-/
def check_52e643524797_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_52e643524797_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_52e643524797_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_52e643524797_17, and_assoc]
example : (check_52e643524797_17 false false false false false false false false false, check_52e643524797_17 false false false false false false false false true, check_52e643524797_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第二十八条　禁止投标人相互串通投标。有下列情形之一的，属于投标人相互串通投标：
（一）投标人之间协商投标报价等投标文件的实质性内容；
（二）投标人之间约定中标人；
（三）投标人之间约定部分投标人放弃投标或者中标；
（四）属于同一集团、协会、商会等组织成员的投标人按照该组织要求协同投标；
（五）投标人之间为谋取中标或者排斥特定投标人而采取的其他联合行动。
任一情形 · 「有下列情形之一的，属于投标人相互串通投标：」
-/
def check_52e643524797_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_52e643524797_28 (x1 x2 x3 x4 x5 : Bool) :
    check_52e643524797_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_52e643524797_28, and_assoc]
example : (check_52e643524797_28 false false false false false, check_52e643524797_28 false false false false true, check_52e643524797_28 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第二十九条　有下列情形之一的，视为投标人相互串通投标：
（一）不同投标人的电子投标文件由同一台电子设备编制、打包、加密或者上传；
（二）不同投标人的投标文件由同一投标人的电子设备打印、复印；
（三）不同投标人的投标报价用同一个预算编制软件密码锁制作或者出自同一投标人的电子文档；
（四）不同投标人从同一个投标单位或者同一个自然人的互联网协议地址下载招标文件、上传投标文件；
（五）不同投标人的投标保证金虽然经由投标人自己的基本账户转出，但所需资金来自同一单位或者个人的账户；
（六）参加投标活动的人员为同一标段或者未划分标段的同一招标项目的其他投标人的在职人员；
（七）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，视为投标人相互串通投标：」
-/
def check_52e643524797_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_52e643524797_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_52e643524797_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_52e643524797_29, and_assoc]
example : (check_52e643524797_29 false false false false false false false, check_52e643524797_29 false false false false false false true, check_52e643524797_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第三十条　禁止招标人与投标人串通投标。有下列情形之一的，属于招标人与投标人串通投标：
（一）招标人在开标前开启投标文件并将有关信息泄露给其他投标人；
（二）招标人直接或者间接向投标人泄露标底、评标委员会成员等信息；
（三）招标人明示或者暗示投标人压低或者抬高投标报价；
（四）招标人授意投标人撤换、修改投标文件；
（五）招标人明示或者暗示投标人为特定投标人中标提供方便；
（六）招标人与投标人为谋求特定投标人中标而采取的其他串通行为。
任一情形 · 「有下列情形之一的，属于招标人与投标人串通投标：」
-/
def check_52e643524797_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_52e643524797_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_52e643524797_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_52e643524797_30, and_assoc]
example : (check_52e643524797_30 false false false false false false, check_52e643524797_30 false false false false false true, check_52e643524797_30 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第三十四条　有下列情形之一的，不得进入综合评标专家库：
（一）无民事行为能力或者限制民事行为能力；
（二）被取消担任评标委员会成员资格；
（三）被开除公职；
（四）受过刑事处罚；
（五）被列入严重失信主体名单；
（六）国家和本市规定的其他情形。
任一情形 · 「有下列情形之一的，不得进入综合评标专家库：」
-/
def check_52e643524797_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_52e643524797_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_52e643524797_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_52e643524797_34, and_assoc]
example : (check_52e643524797_34 false false false false false false, check_52e643524797_34 false false false false false true, check_52e643524797_34 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第三十五条　评标专家有下列情形之一的，应当及时解除聘任关系，调整出综合评标专家库：
（一）因身体健康状况不能够胜任评标工作；
（二）年度履职考核不合格；
（三）在招标投标有关活动中有违法行为受到行政处罚，或者受到刑事处罚；
（四）国家和本市规定的其他情形。
任一情形 · 「评标专家有下列情形之一的，应当及时解除聘任关系，调整出综合评标专家库：」
-/
def check_52e643524797_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_52e643524797_35 (x1 x2 x3 x4 : Bool) :
    check_52e643524797_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_52e643524797_35, and_assoc]
example : (check_52e643524797_35 false false false false, check_52e643524797_35 false false false true, check_52e643524797_35 true false false false) =
    (false, true, true) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第三十八条　评标专家应当遵守国家和本市有关管理规定，不得有下列行为：
（一）收受或者索取投标人、中介人、其他利害关系人的财物或者其他好处；
（二）透露对投标文件的评审和比较、中标候选人的推荐情况以及与评标有关的其他情况；
（三）与招标人、招标代理机构、投标人或者其他利害关系人私下接触或者相互串通；
（四）向招标人、招标代理机构征询确定中标人的意向，或者接受任何单位、个人提出的倾向、排斥特定投标人的要求；
（五）对其他评标委员会成员的独立评审施加不当影响；
（六）透露评标委员会成员身份和评标项目；
（七）故意拖延评标时间，或者敷衍塞责随意评标；
（八）组建或者加入可能影响公正评标的网络通讯群组；
（九）拒不接受有关部门的监督、检查、调查，拒不执行监督检查决定；
（十）国家和本市规定的其他行为。
禁止行为 · 「评标专家应当遵守国家和本市有关管理规定，不得有下列行为：」
-/
def check_52e643524797_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_52e643524797_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_52e643524797_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_52e643524797_38, and_assoc]
example : (check_52e643524797_38 false false false false false false false false false false, check_52e643524797_38 false false false false false false false false false true, check_52e643524797_38 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第四十八条　依法必须进行招标的项目，招标人应当自收到评标报告之日起三日内，在招标公告发布媒介公示中标候选人等相关信息，公示期不得少于三日。公示期间有异议的，作出答复前，应当暂停招标投标活动。公示期间无异议的，招标人应当在公示期结束后五个工作日内向中标人发出中标通知书。
国有资金占控股或者主导地位的依法必须进行招标的项目，应当依法确定中标人，发出中标通知书；其他项目，招标人在中标候选人中自主确定中标人。
收取投标保证金的，招标人或者招标投标交易场所运行服务机构应当在中标通知书发出后五日内，向除中标人以外的投标人退还投标保证金以及银行同期活期存款利息。
日数余量 · 「自收到评标报告之日起三日内」
-/
def check_52e643524797_48 := remaining .day 3
theorem rule_52e643524797_48 (used : Nat) :
    (∃ r : Int, check_52e643524797_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_52e643524797_48 .day 2, check_52e643524797_48 .day 3, check_52e643524797_48 .day 4, check_52e643524797_48 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第四十九条　招标人应当自中标通知书发出之日起三十日内，依法与中标人签订书面合同。收取投标保证金的，招标人或者招标投标交易场所运行服务机构应当在招标人与中标人签订合同后五日内，向中标人退还投标保证金以及银行同期活期存款利息。
招标文件要求中标人提交履约保证金的，中标人应当提交。履约保证金不得超过中标合同金额的百分之十。履约保证金可以以银行保函、保证保险、担保保函、支票或者现金等形式缴纳。依法必须进行招标的项目的境内中标人，以现金或者支票形式提交的履约保证金，应当从其基本账户转入招标人指定账户。
日数余量 · 「自中标通知书发出之日起三十日内」
-/
def check_52e643524797_49 := remaining .day 30
theorem rule_52e643524797_49 (used : Nat) :
    (∃ r : Int, check_52e643524797_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_52e643524797_49 .day 29, check_52e643524797_49 .day 30, check_52e643524797_49 .day 31, check_52e643524797_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第六十五条　招标投标交易场所运行服务机构不得有下列行为：
（一）直接或者变相从事招标代理等中介服务；
（二）违法对潜在投标人或者投标人、招标代理机构设置市场准入限制性条件；
（三）违法干预招标投标活动；
（四）泄露国家秘密、商业秘密；
（五）在开标前泄露投标保证金缴纳情况；
（六）不按照规定退还代收代管的投标保证金及银行同期活期存款利息；
（七）违反规定收取费用；
（八）法律、法规规定的其他禁止行为。
禁止行为 · 「招标投标交易场所运行服务机构不得有下列行为：」
-/
def check_52e643524797_65 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_52e643524797_65 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_52e643524797_65 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_52e643524797_65, and_assoc]
example : (check_52e643524797_65 false false false false false false false false, check_52e643524797_65 false false false false false false false true, check_52e643524797_65 true false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第六十七条　有下列情形之一的，可以不予受理相关投诉：
（一）投诉人不是招标投标活动的参与者，或者与投诉项目无任何利害关系；
（二）投诉事项不具体，未提供有效线索难以查证；
（三）投诉书未按照规定签名或者加盖公章，未提供有效联系方式；
（四）投诉事项已经作出处理决定，并且投诉人没有提出新的证据；
（五）超过投诉时效；
（六）投诉事项应当先提出异议没有提出异议，投诉事项已经进入行政复议或者行政诉讼程序。
任一情形 · 「有下列情形之一的，可以不予受理相关投诉：」
-/
def check_52e643524797_67 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_52e643524797_67 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_52e643524797_67 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_52e643524797_67, and_assoc]
example : (check_52e643524797_67 false false false false false false, check_52e643524797_67 false false false false false true, check_52e643524797_67 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第六十八条　在处理投诉过程中，有下列情形之一的，可以驳回：
（一）受理后发现投诉不符合法定受理条件；
（二）投诉事项缺乏事实根据或者法律依据；
（三）投诉人捏造事实或者伪造证明材料；
（四）投诉人以非法手段取得证明材料，或者证据来源的合法性存在明显疑问，投诉人无法证明其取得方式合法；
（五）法律、法规或者国家规定的其他情形。
任一情形 · 「在处理投诉过程中，有下列情形之一的，可以驳回：」
-/
def check_52e643524797_68 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_52e643524797_68 (x1 x2 x3 x4 x5 : Bool) :
    check_52e643524797_68 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_52e643524797_68, and_assoc]
example : (check_52e643524797_68 false false false false false, check_52e643524797_68 false false false false true, check_52e643524797_68 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第七十三条　依法必须进行招标的项目的招标人违反本条例规定，有下列情形之一的，由发展改革部门责令改正，可以处一万元以上十万元以下罚款，对单位直接负责的主管人员和其他直接责任人员处一万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）编制资格预审文件或者招标文件未将资格审查标准、否决投标情形以及评标标准和方法等分别集中编写；
（二）向评标委员会提供与招标文件或者资格预审文件不一致的评标标准、方法、细则；
（三）干涉资格审查或者评标。
属于国有资金占控股或者主导地位的，可以暂停项目资金投入。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_52e643524797_73 := inBand 1000000 10000000
theorem rule_52e643524797_73 (fen : Nat) :
    check_52e643524797_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_52e643524797_73 999999, check_52e643524797_73 1000000, check_52e643524797_73 10000000, check_52e643524797_73 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第七十四条　招标代理机构违反本条例第十七条第三款第三项至第五项规定的，由发展改革部门责令改正，处五万元以上二十五万元以下的罚款；对单位直接负责的主管人员和直接责任人员处单位罚款数额百分之五以上百分之十以下的罚款；有违法所得的，并处没收违法所得；情节严重的，禁止其一年至二年内代理依法必须进行招标的项目并予以公告；构成犯罪的，依法追究刑事责任。给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十五万元以下的罚款」
-/
def check_52e643524797_74 := inBand 5000000 25000000
theorem rule_52e643524797_74 (fen : Nat) :
    check_52e643524797_74 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 20000000 :=
  offset_iff 5000000 25000000 fen (by decide)
example : (check_52e643524797_74 4999999, check_52e643524797_74 5000000, check_52e643524797_74 25000000, check_52e643524797_74 25000001) =
    (false, true, true, false) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第七十六条　评标专家违反本条例第三十八条第一项、第二项规定的，由发展改革部门给予警告，没收收受的财物，可以并处三千元以上五万元以下的罚款，对有所列违法行为的评标委员会成员取消担任评标委员会成员的资格，不得再参加任何依法必须进行招标的项目的评标；构成犯罪的，依法追究刑事责任。
评标专家违反本条例第三十八条第三项至第十项规定的，由发展改革部门责令改正；情节严重的，禁止其在一定期限内参加依法必须进行招标的项目的评标；情节特别严重的，取消其担任评标委员会成员的资格；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def check_52e643524797_76 := inBand 300000 5000000
theorem rule_52e643524797_76 (fen : Nat) :
    check_52e643524797_76 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_52e643524797_76 299999, check_52e643524797_76 300000, check_52e643524797_76 5000000, check_52e643524797_76 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第七十八条　招标投标交易场所运行服务机构违反本条例第六十五条第一项至第五项以及第八项规定的，由发展改革部门责令改正，可以处五万元以上十万元以下罚款；对单位直接负责的主管人员和其他直接责任人员处一万元以上三万元以下罚款；有违法所得的，并处没收违法所得；构成犯罪的，依法追究刑事责任。
招标投标交易场所运行服务机构违反本条例第六十五条第六项规定的，由发展改革部门责令改正，可以处五万元以下罚款；构成犯罪的，依法追究刑事责任。给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_52e643524797_78 := inBand 5000000 10000000
theorem rule_52e643524797_78 (fen : Nat) :
    check_52e643524797_78 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_52e643524797_78 4999999, check_52e643524797_78 5000000, check_52e643524797_78 10000000, check_52e643524797_78 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文
第八十一条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_52e643524797_81 := reached 20250801
theorem rule_52e643524797_81 (d : Nat) (h : check_52e643524797_81 d) (later : Nat) (le : d ≤ later) :
    check_52e643524797_81 later := reached_later h le
example : ¬ check_52e643524797_81 20250731 ∧ check_52e643524797_81 20250801 := by
  unfold check_52e643524797_81 reached
  decide

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文
第二十五条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_502b691b0830_25 := reached 20261001
theorem rule_502b691b0830_25 (d : Nat) (h : check_502b691b0830_25 d) (later : Nat) (le : d ≤ later) :
    check_502b691b0830_25 later := reached_later h le
example : ¬ check_502b691b0830_25 20260930 ∧ check_502b691b0830_25 20261001 := by
  unfold check_502b691b0830_25 reached
  decide

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文
第二十六条　 
督导小组应当对被督导单位的自评报告、考察情况和公众的意见进行评议，形成初步督导意见。
实施专项督导，督导小组应当在评议结束后五日内向被督导单位反馈初步督导意见；实施综合督导，督导小组应当在评议结束后十日内向被督导单位书面反馈初步督导意见。
被督导单位需要申辩的，应当在收到初步督导意见之日起五日内提交书面申辩意见。
日数余量 · 「十日内」
-/
def check_c2f43f6bf354_26 := remaining .day 10
theorem rule_c2f43f6bf354_26 (used : Nat) :
    (∃ r : Int, check_c2f43f6bf354_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c2f43f6bf354_26 .day 9, check_c2f43f6bf354_26 .day 10, check_c2f43f6bf354_26 .day 11, check_c2f43f6bf354_26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文
第二十七条　 
教育督导机构应当根据督导小组的初步督导意见，综合分析被督导单位的申辩意见，于反馈初步督导意见之日起三十日内向被督导单位发出督导意见书。
督导意见书应当就督导事项对被督导单位作出客观公正的评价；对存在的问题，应当提出限期整改要求和建议。
日数余量 · 「三十日内」
-/
def check_c2f43f6bf354_27 := remaining .day 30
theorem rule_c2f43f6bf354_27 (used : Nat) :
    (∃ r : Int, check_c2f43f6bf354_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c2f43f6bf354_27 .day 29, check_c2f43f6bf354_27 .day 30, check_c2f43f6bf354_27 .day 31, check_c2f43f6bf354_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文
第三十九条　  本条例自2015年9月1日起施行。
施行日 · 「本条例自2015年9月1日起施行。」
-/
def check_c2f43f6bf354_39 := reached 20150901
theorem rule_c2f43f6bf354_39 (d : Nat) (h : check_c2f43f6bf354_39 d) (later : Nat) (le : d ≤ later) :
    check_c2f43f6bf354_39 later := reached_later h le
example : ¬ check_c2f43f6bf354_39 20150831 ∧ check_c2f43f6bf354_39 20150901 := by
  unfold check_c2f43f6bf354_39 reached
  decide

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文
第三十六条　违反本条例第二十九条规定，运输车辆、计量器具、储藏容器和加工、销售场地等未实行专用的，由民族事务主管部门责令改正；拒不改正，情节严重的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e64bb3ae9cd4_36 := inBand 100000 500000
theorem rule_e64bb3ae9cd4_36 (fen : Nat) :
    check_e64bb3ae9cd4_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e64bb3ae9cd4_36 99999, check_e64bb3ae9cd4_36 100000, check_e64bb3ae9cd4_36 500000, check_e64bb3ae9cd4_36 500001) =
    (false, true, true, false) := by decide

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文
第五十三条　本条例自2026年6月1日起施行。
施行日 · 「本条例自2026年6月1日起施行。」
-/
def check_99ba332f51f2_53 := reached 20260601
theorem rule_99ba332f51f2_53 (d : Nat) (h : check_99ba332f51f2_53 d) (later : Nat) (le : d ≤ later) :
    check_99ba332f51f2_53 later := reached_later h le
example : ¬ check_99ba332f51f2_53 20260531 ∧ check_99ba332f51f2_53 20260601 := by
  unfold check_99ba332f51f2_53 reached
  decide

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文
第十九条　数据处理者应当采取合法、正当的方式开展数据处理活动，不得有下列行为：
（一）窃取或者以其他非法方式获取数据；
（二）非法披露、使用国家秘密、工作秘密、商业秘密等依法受保护的数据；
（三）损害被收集人和他人合法权益；
（四）过度收集个人信息。
禁止行为 · 「数据处理者应当采取合法、正当的方式开展数据处理活动，不得有下列行为：」
-/
def check_6bd4072b5580_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6bd4072b5580_19 (x1 x2 x3 x4 : Bool) :
    check_6bd4072b5580_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6bd4072b5580_19, and_assoc]
example : (check_6bd4072b5580_19 false false false false, check_6bd4072b5580_19 false false false true, check_6bd4072b5580_19 true false false false) =
    (false, true, true) := by decide

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文
第四十五条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_6bd4072b5580_45 := reached 20260901
theorem rule_6bd4072b5580_45 (d : Nat) (h : check_6bd4072b5580_45 d) (later : Nat) (le : d ≤ later) :
    check_6bd4072b5580_45 later := reached_later h le
example : ¬ check_6bd4072b5580_45 20260831 ∧ check_6bd4072b5580_45 20260901 := by
  unfold check_6bd4072b5580_45 reached
  decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第三十五条　旅游经营者不得有下列行为：
（一）超越核定范围经营旅游业务；
（二）对旅游服务信息、服务范围、产品内容和标准等作虚假宣传；
（三）强买强卖，或者销售假冒伪劣的旅游商品；
（四）违反法律、法规或者强制性标准规定提供服务；
（五）使用未取得旅游服务品质等级称谓或者标志进行经营活动；
（六）租用未取得客运经营许可的交通工具；
（七）组织或者提供违反法律法规和社会公德的服务项目或者活动；
（八）擅自泄露或者公开旅游者个人信息；
（九）其他侵害旅游者合法权益的行为。
禁止行为 · 「旅游经营者不得有下列行为：」
-/
def check_f9de6045d20c_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_f9de6045d20c_35 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_f9de6045d20c_35 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_f9de6045d20c_35, and_assoc]
example : (check_f9de6045d20c_35 false false false false false false false false false, check_f9de6045d20c_35 false false false false false false false false true, check_f9de6045d20c_35 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第五十一条　旅游从业人员不得有下列行为：
（一）欺骗或者误导旅游者；
（二）强迫、变相强迫或者诱导旅游者购买物品或者接受服务；
（三）向旅游者索要小费、包价旅游合同以外的费用或者物品；
（四）向旅游经营者索要或者收受回扣；
（五）殴打、谩骂或者以其他形式侮辱旅游者；
（六）强行滞留旅游者或者在旅游途中甩团、甩客；
（七）其他侵害旅游者合法权益的行为。
禁止行为 · 「旅游从业人员不得有下列行为：」
-/
def check_f9de6045d20c_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f9de6045d20c_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f9de6045d20c_51 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f9de6045d20c_51, and_assoc]
example : (check_f9de6045d20c_51 false false false false false false false, check_f9de6045d20c_51 false false false false false false true, check_f9de6045d20c_51 true false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第六十五条　本市建立统一旅游投诉制度，市、区县（自治县）旅游投诉受理机构应当向社会公布旅游投诉监督电话、网站等。
旅游投诉受理机构接到投诉后，应当在五个工作日内进行审查，对符合受理条件的，予以受理；对不符合受理条件的，应当书面通知投诉者并说明理由；对依法应当由有关部门处理的，移交有关部门处理并书面告知投诉者。旅游投诉应当在受理之日起六十日内处理完毕并书面告知投诉者。
工作日数余量 · 「五个工作日内」
-/
def check_f9de6045d20c_65 := remaining .workday 5
theorem rule_f9de6045d20c_65 (used : Nat) :
    (∃ r : Int, check_f9de6045d20c_65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f9de6045d20c_65 .workday 4, check_f9de6045d20c_65 .workday 5, check_f9de6045d20c_65 .workday 6, check_f9de6045d20c_65 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第六十八条　旅游经营者有下列行为之一的，由旅游主管部门或者有关部门责令改正，没收违法所得，并处五千元以上五万元以下的罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处两千元以上两万元以下罚款：
（一）对旅游服务信息、服务范围、产品内容和标准等作虚假宣传的；
（二）使用未取得的旅游服务品质等级称谓或者标志进行经营活动的。
有关部门执法活动中，发现旅游经营者违反法律、法规或者服务质量未达到相应的质量标准，应当通知其限期整改；经整改仍不符合要求的，应当建议授予其质量等级的机构降低或者取消其质量等级，并将处理结果在十日内公告。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_f9de6045d20c_68 := inBand 500000 5000000
theorem rule_f9de6045d20c_68 (fen : Nat) :
    check_f9de6045d20c_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f9de6045d20c_68 499999, check_f9de6045d20c_68 500000, check_f9de6045d20c_68 5000000, check_f9de6045d20c_68 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第六十九条　旅游经营者租用未取得客运经营许可的交通工具的，由旅游主管部门责令改正，没收违法所得，并处五千元以上五万元以下的罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处两千元以上两万元以下罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_f9de6045d20c_69 := inBand 500000 5000000
theorem rule_f9de6045d20c_69 (fen : Nat) :
    check_f9de6045d20c_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f9de6045d20c_69 499999, check_f9de6045d20c_69 500000, check_f9de6045d20c_69 5000000, check_f9de6045d20c_69 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第七十一条　在景区内或者主要出入口擅自摆摊设点的，由景区所在地的区县（自治县）人民政府确定的部门或者组织责令改正；拒不改正的，对个人处五十元以上五百元以下的罚款；对单位处五百元以上两千元以下的罚款，并可暂扣占道经营物品。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_f9de6045d20c_71 := inBand 5000 50000
theorem rule_f9de6045d20c_71 (fen : Nat) :
    check_f9de6045d20c_71 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_f9de6045d20c_71 4999, check_f9de6045d20c_71 5000, check_f9de6045d20c_71 50000, check_f9de6045d20c_71 50001) =
    (false, true, true, false) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第七十二条　违反本条例第五十二条第三款规定的，由旅游主管部门处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_f9de6045d20c_72 := inBand 100000 500000
theorem rule_f9de6045d20c_72 (fen : Nat) :
    check_f9de6045d20c_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f9de6045d20c_72 99999, check_f9de6045d20c_72 100000, check_f9de6045d20c_72 500000, check_f9de6045d20c_72 500001) =
    (false, true, true, false) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文
第七十三条　旅游从业人员有下列行为之一的，由旅游主管部门责令改正，处一千元以上一万元以下的罚款，有违法所得的，并处没收违法所得：
（一）欺骗或者误导旅游者的；
（二）诱导旅游者购买物品或者接受服务的；
（三）向旅游者索要包价旅游合同以外的费用或者物品的；
（四）向旅游经营者索要或者收受回扣的。
任一情形 · 「旅游从业人员有下列行为之一的，由旅游主管部门责令改正，处一千元以上一万元以下的罚款，有违法所得的，并处没收违法所得：」
-/
def check_f9de6045d20c_73 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f9de6045d20c_73 (x1 x2 x3 x4 : Bool) :
    check_f9de6045d20c_73 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f9de6045d20c_73, and_assoc]
example : (check_f9de6045d20c_73 false false false false, check_f9de6045d20c_73 false false false true, check_f9de6045d20c_73 true false false false) =
    (false, true, true) := by decide

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文
第二十五条　开展智能网联汽车道路测试应当符合下列条件：
（一）有符合相关要求的独立法人单位以及驾驶人或者安全员、智能网联汽车；
（二）道路测试车辆已经完成在封闭测试区（场）等特定区域的实车测试；
（三）具有经国家级汽车质量检验机构评审通过的道路测试方案，至少包括道路测试路段或者区域、道路测试时间、道路测试项目、道路测试评价规程、风险分析以及应对措施；
（四）作出智能网联汽车道路测试安全性自我声明；
（五）国家规定的其他条件。
全部条件 · 「开展智能网联汽车道路测试应当符合下列条件：」
-/
def check_9b47cd5a9146_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_9b47cd5a9146_25 (x1 x2 x3 x4 x5 : Bool) :
    check_9b47cd5a9146_25 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_9b47cd5a9146_25, and_assoc]
example : (check_9b47cd5a9146_25 true true true true true, check_9b47cd5a9146_25 true true true true false, check_9b47cd5a9146_25 false true true true true) =
    (true, false, false) := by decide

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文
第二十六条　开展智能网联汽车示范应用应当符合下列条件：
（一）智能网联汽车道路测试达到规定里程；
（二）具备示范应用领域的相关业务能力；
（三）具有经国家级汽车质量检验机构评审通过的示范应用方案，至少包括示范应用目的、示范应用路段或者区域、示范应用时间、示范应用项目、风险分析以及应对措施；
（四）国家规定的其他条件。
全部条件 · 「开展智能网联汽车示范应用应当符合下列条件：」
-/
def check_9b47cd5a9146_26 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_9b47cd5a9146_26 (x1 x2 x3 x4 : Bool) :
    check_9b47cd5a9146_26 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_9b47cd5a9146_26, and_assoc]
example : (check_9b47cd5a9146_26 true true true true, check_9b47cd5a9146_26 true true true false, check_9b47cd5a9146_26 false true true true) =
    (true, false, false) := by decide

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文
第四十七条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_9b47cd5a9146_47 := reached 20261101
theorem rule_9b47cd5a9146_47 (d : Nat) (h : check_9b47cd5a9146_47 d) (later : Nat) (le : d ≤ later) :
    check_9b47cd5a9146_47 later := reached_later h le
example : ¬ check_9b47cd5a9146_47 20261031 ∧ check_9b47cd5a9146_47 20261101 := by
  unfold check_9b47cd5a9146_47 reached
  decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文
第五十七条　营业性电子游戏场所未在入口及其他显著位置设置未成年人限入标志的，由文化行政执法机构责令改正，给予警告；拒不改正的，处以一百元以上一千元以下罚款。营业性歌舞娱乐场所、互联网上网服务营业场所未在入口及其他显著位置设置未成年人禁入标志的，由文化行政执法机构责令改正，给予警告，可以并处以二千元以上一万五千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_3319b6f498f7_57 := inBand 10000 100000
theorem rule_3319b6f498f7_57 (fen : Nat) :
    check_3319b6f498f7_57 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_3319b6f498f7_57 9999, check_3319b6f498f7_57 10000, check_3319b6f498f7_57 100000, check_3319b6f498f7_57 100001) =
    (false, true, true, false) := by decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文
第五十八条　营业性歌舞娱乐场所、互联网上网服务营业场所、营业性电子游戏场所违法接纳未成年人的，文化行政执法机构按照以下规定予以处罚，并对其直接负责的主管人员和其他直接责任人员处以五百元以上五千元以下罚款：
（一）营业性歌舞娱乐场所接纳未成年人进入的，没收违法所得，并处以一万元以上三万元以下罚款；情节严重的，责令停业整顿六个月。
（二）互联网上网服务营业场所接纳未成年人进入的，处以五千元以上一万五千元以下罚款；一次接纳两名以下未成年人的，依法责令停业整顿三十日；一次接纳三名以上未成年人或者一年内累计两次接纳未成年人的，依法吊销《网络文化经营许可证》。
（三）营业性电子游戏场所在国家节假日外接纳未成年人的，没收违法所得，并处以二千元以上一万元以下罚款；情节严重的，责令停业整顿三个月。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_3319b6f498f7_58 := inBand 50000 500000
theorem rule_3319b6f498f7_58 (fen : Nat) :
    check_3319b6f498f7_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3319b6f498f7_58 49999, check_3319b6f498f7_58 50000, check_3319b6f498f7_58 500000, check_3319b6f498f7_58 500001) =
    (false, true, true, false) := by decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文
第六十一条　烟酒、彩票销售场所未在显著位置设置不向未成年人出售烟酒、彩票标志的，由烟草、酒类、民政、体育行政主管部门责令改正，并处以一百元以上一千元以下的罚款。
向未成年人出售烟酒的，由烟草专卖行政主管部门、酒类行政主管部门处以二百元以上两千元以下罚款。彩票发行机构、彩票销售机构向未成年人出售彩票的，由财政部门责令改正，没收违法所得，并对直接负责的主管人员和其他直接责任人员，依法给予处分。彩票代销者向未成年人出售彩票的，由民政部门、体育行政主管部门责令改正，没收违法所得，并处二千元以上一万元以下罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_3319b6f498f7_61 := inBand 10000 100000
theorem rule_3319b6f498f7_61 (fen : Nat) :
    check_3319b6f498f7_61 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_3319b6f498f7_61 9999, check_3319b6f498f7_61 10000, check_3319b6f498f7_61 100000, check_3319b6f498f7_61 100001) =
    (false, true, true, false) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第十九条　村民选举委员会应当在选举日二十日前，在村民委员会和各村民小组所在地张榜公布登记参加选举的村民名单，并发放选民证。
对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会提出申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并书面答复申诉人。对处理决定不服的，应当自收到决定之日起三日内向乡、民族乡、镇村民委员会换届选举工作指导机构提出书面申诉，乡、民族乡、镇村民委员会换届选举工作指导机构应当自收到申诉之日起三日内作出处理决定，书面答复申诉人，并告知村民选举委员会。对处理决定仍不服的，村民选举委员会应当在选举日前提交村民会议或者村民代表会议讨论决定，并公布处理结果。
日数余量 · 「自名单公布之日起五日内」
-/
def check_8932e57a0540_19 := remaining .day 5
theorem rule_8932e57a0540_19 (used : Nat) :
    (∃ r : Int, check_8932e57a0540_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8932e57a0540_19 .day 4, check_8932e57a0540_19 .day 5, check_8932e57a0540_19 .day 6, check_8932e57a0540_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第二十三条　村民选举委员会确认提名有效并在区县（自治县）、乡、民族乡、镇村民委员会换届选举工作指导机构指导下进行资格审查后，在选举日五日前在村民委员会和各村民小组所在地以得票多少为序张榜公布候选人名单。
本人不愿意被列为候选人的，应当自名单公布之日起两日内向村民选举委员会书面说明。候选人的缺额按照提名得票多少的顺序依次递补，并张榜公布。
依法确定的村民委员会成员候选人，非经本办法规定的程序不得调整或者变更。
日数余量 · 「自名单公布之日起两日内」
-/
def check_8932e57a0540_23 := remaining .day 2
theorem rule_8932e57a0540_23 (used : Nat) :
    (∃ r : Int, check_8932e57a0540_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_8932e57a0540_23 .day 1, check_8932e57a0540_23 .day 2, check_8932e57a0540_23 .day 3, check_8932e57a0540_23 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第三十三条　当选人数不足应选人数的，应当在二十日内另行选举。另行选举时，根据第一次投票未当选的人员得票多少的顺序，按照本办法规定的差额数，确定候选人名单。候选人以得票多的当选。但是，得票数不得少于已投选票总数的三分之一。
经过另行选举，当选人已达三人以上但仍不足应选名额的，不足的名额是否再另行选举由村民会议或者村民代表会议决定。当主任暂缺时，由当选的副主任推选其中一人代理主任工作，直至选出主任为止；当主任、副主任都暂缺时，由当选的委员推选其中一人主持工作，直至选出主任为止。
日数余量 · 「二十日内」
-/
def check_8932e57a0540_33 := remaining .day 20
theorem rule_8932e57a0540_33 (used : Nat) :
    (∃ r : Int, check_8932e57a0540_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8932e57a0540_33 .day 19, check_8932e57a0540_33 .day 20, check_8932e57a0540_33 .day 21, check_8932e57a0540_33 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第三十五条　村民对选举程序或者选举结果有异议的，可以向乡、民族乡、镇人民代表大会主席团、人民政府或者区县（自治县）人民代表大会常务委员会、人民政府及其有关主管部门提出书面意见。区县（自治县）或者乡、民族乡、镇人民政府应当自收到异议之日起三十日内依法调查核实，并书面答复处理结果。
对以暴力、威胁、欺骗、诽谤、贿赂、涂改选票、伪造选票、虚报选举票数等不正当手段妨害村民行使选举权、被选举权，破坏村民委员会选举的行为，村民有权向区县（自治县）人民代表大会常务委员会和人民政府及其有关主管部门、乡、民族乡、镇人民代表大会主席团和人民政府举报。区县（自治县）人民政府或者乡、民族乡、镇人民政府应当自收到举报之日起三十日内依法调查处理，并将处理结果书面告知举报人。
日数余量 · 「自治县）或者乡、民族乡、镇人民政府应当自收到异议之日起三十日内」
-/
def check_8932e57a0540_35 := remaining .day 30
theorem rule_8932e57a0540_35 (used : Nat) :
    (∃ r : Int, check_8932e57a0540_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8932e57a0540_35 .day 29, check_8932e57a0540_35 .day 30, check_8932e57a0540_35 .day 31, check_8932e57a0540_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第三十六条　有下列情形之一的，选举无效：
（一）村民选举委员会未按照法定程序产生的；
（二）候选人的产生不符合法律法规规定的；
（三）参加投票的村民人数未达到法定人数的；
（四）违反法定差额选举原则的；
（五）收回选票多于发出选票的；
（六）没有公开唱票、计票的；
（七）没有当场公布选举结果的；
（八）其他违反法律、法规有关选举程序规定的。
任一情形 · 「有下列情形之一的，选举无效：」
-/
def check_8932e57a0540_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8932e57a0540_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8932e57a0540_36 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8932e57a0540_36, and_assoc]
example : (check_8932e57a0540_36 false false false false false false false false, check_8932e57a0540_36 false false false false false false false true, check_8932e57a0540_36 true false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第三十七条　因村民选举委员会未按照法定程序产生而造成选举无效的，乡、民族乡、镇村民委员会换届选举工作指导机构应当指导组织重新选举。因其他原因认定选举无效的，由村民选举委员会重新组织选举，时间由村民代表会议确定。
重新选举应当在三十日内进行。
日数余量 · 「三十日内」
-/
def check_8932e57a0540_37 := remaining .day 30
theorem rule_8932e57a0540_37 (used : Nat) :
    (∃ r : Int, check_8932e57a0540_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8932e57a0540_37 .day 29, check_8932e57a0540_37 .day 30, check_8932e57a0540_37 .day 31, check_8932e57a0540_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第三十八条　新一届村民委员会产生后，上一届村民委员会应当在十日内向本届村民委员会完成办公场所、办公用具、集体财务账册、集体资产、印章、工作档案以及其他事务的移交。移交工作由村民选举委员会主持，由乡、民族乡、镇人民政府监督。
日数余量 · 「十日内」
-/
def check_8932e57a0540_38 := remaining .day 10
theorem rule_8932e57a0540_38 (used : Nat) :
    (∃ r : Int, check_8932e57a0540_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8932e57a0540_38 .day 9, check_8932e57a0540_38 .day 10, check_8932e57a0540_38 .day 11, check_8932e57a0540_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第三十九条　新一届村民委员会产生后，应当在六十日内组织推选村民小组组长和村民代表。村民小组组长、村民代表与村民委员会成员的任期相同，可以连选连任。
日数余量 · 「六十日内」
-/
def check_8932e57a0540_39 := remaining .day 60
theorem rule_8932e57a0540_39 (used : Nat) :
    (∃ r : Int, check_8932e57a0540_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_8932e57a0540_39 .day 59, check_8932e57a0540_39 .day 60, check_8932e57a0540_39 .day 61, check_8932e57a0540_39 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第四十二条　村民选举委员会应当在新一届村民委员会产生之日起六十日内，从村民中推选村务监督委员会成员。村务监督委员会成员与村民委员会成员的任期相同，可以连选连任。
村务监督委员会由三至五人组成，其中主任一名。村务监督委员会成员由村民会议或者村民代表会议，实行无记名投票、差额选举的办法在村民中推选产生，其中应当有具备基本财会、管理知识的人员。村民委员会成员及其近亲属和村民小组组长及其近亲属不得担任村务监督委员会成员。
村务监督委员会成员候选人，由村民小组推荐，征求村民或者村民代表的意见后，按照比应选人数多一名的差额数确定。选举日五日前，应当将村务监督委员会成员候选人名单在村民委员会和各村民小组所在地张榜公布。
实行村民会议选举的，过半数登记参加选举的村民或者三分之二以上有选举权的户代表参加投票，选举有效；实行村民代表会议选举的，三分之二以上的村民代表参加投票，选举有效。村务监督委员会成员候选人获得参加投票的人员的过半数选票，始得当选。获得过半数选票的人数多于应选人数时，得票多的当选；票数相等，不能确定当选人时，应当对得票数相等的候选人再次投票，得票多的当选；当选人数不足应选名额的，应当就不足的名额另行选举。
日数余量 · 「六十日内」
-/
def check_8932e57a0540_42 := remaining .day 60
theorem rule_8932e57a0540_42 (used : Nat) :
    (∃ r : Int, check_8932e57a0540_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_8932e57a0540_42 .day 59, check_8932e57a0540_42 .day 60, check_8932e57a0540_42 .day 61, check_8932e57a0540_42 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第四十五条　村民委员会成员在职期间有下列情形之一，乡、民族乡、镇人民政府可以提出罢免建议：
（一）违反法律、法规或者国家政策，不适合继续担任村民委员会成员的；
（二）失职渎职造成村民利益重大损失的；
（三）未经村民委员会同意，连续三个月以上无正当理由不参加村民委员会工作的。
任一情形 · 「村民委员会成员在职期间有下列情形之一，乡、民族乡、镇人民政府可以提出罢免建议：」
-/
def check_8932e57a0540_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8932e57a0540_45 (x1 x2 x3 : Bool) :
    check_8932e57a0540_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8932e57a0540_45, and_assoc]
example : (check_8932e57a0540_45 false false false, check_8932e57a0540_45 false false true, check_8932e57a0540_45 true false false) =
    (false, true, true) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第四十六条　村民委员会应当在接到罢免要求或者罢免建议之日起三十日内主持召开村民会议，进行无记名投票表决。逾期不召开村民会议的，由乡、民族乡、镇人民政府督促村民委员会依法组织村民投票表决。
村民会议讨论对村民委员会成员的罢免要求或者罢免建议时，提出罢免要求的村民或者村民代表，以及提出罢免建议的乡、民族乡、镇人民政府，应当推选代表或者指派人员到会作出说明并回答有关询问，被提出罢免的村民委员会成员有权出席会议并提出申辩意见。
罢免村民委员会成员，应当有登记参加选举的村民过半数投票，并经投票的村民过半数通过。罢免未获通过的，一年内不得以同一事实和理由再次提出罢免要求或者罢免建议。
罢免村民委员会主任、主持工作的副主任或者委员、村民委员会全体成员时，应当由按照本办法规定重新推选产生的村民选举委员会主持，乡、民族乡、镇人民政府派员参加。
日数余量 · 「三十日内」
-/
def check_8932e57a0540_46 := remaining .day 30
theorem rule_8932e57a0540_46 (used : Nat) :
    (∃ r : Int, check_8932e57a0540_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8932e57a0540_46 .day 29, check_8932e57a0540_46 .day 30, check_8932e57a0540_46 .day 31, check_8932e57a0540_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第四十七条　村民委员会成员在职期间有下列情形之一，其职务自行终止：
（一）被判处刑罚的；
（二）村民会议或者村民代表会议民主评议连续两次不称职的；
（三）丧失行为能力的；
（四）死亡或者被宣告失踪的。
任一情形 · 「村民委员会成员在职期间有下列情形之一，其职务自行终止：」
-/
def check_8932e57a0540_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8932e57a0540_47 (x1 x2 x3 x4 : Bool) :
    check_8932e57a0540_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8932e57a0540_47, and_assoc]
example : (check_8932e57a0540_47 false false false false, check_8932e57a0540_47 false false false true, check_8932e57a0540_47 true false false false) =
    (false, true, true) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第四十九条　村民委员会成员出现缺额时，村民委员会应当在五日内向乡、民族乡、镇人民政府报告。
村民委员会成员不足三人的，应当由村民会议或者村民代表会议在一个月内进行补选；已足三人但是仍缺额的，是否补选，由村民委员会提出意见，经村民会议或者村民代表会议决定，报乡、民族乡、镇人民政府备案。
补选村民委员会个别成员的，由村民委员会主持；补选村民委员会全体成员的，由按照本办法规定重新推选产生的村民选举委员会主持。
补选村民委员会个别成员时，村民委员会成员中没有妇女的，应当先补选妇女成员，其他候选人从本届未当选者中按照得票多少的顺序确定；若本届未当选者不能确定为候选人的，也可以重新提名候选人。但是补选村民委员会主任时，现任村民委员会成员均可以列为候选人。候选人数可以多于或者等于应选人数。过半数的登记参加选举的村民或者三分之二以上的村民代表参加投票，选举有效，以得票多的当选。但是，得票应当过半数。
补选的村民委员会成员，其任期到本届村民委员会任期届满为止。
日数余量 · 「五日内」
-/
def check_8932e57a0540_49 := remaining .day 5
theorem rule_8932e57a0540_49 (used : Nat) :
    (∃ r : Int, check_8932e57a0540_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8932e57a0540_49 .day 4, check_8932e57a0540_49 .day 5, check_8932e57a0540_49 .day 6, check_8932e57a0540_49 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第五十条　罢免、补选村民委员会成员或者村民委员会成员职务自行终止、辞职的，村民委员会应当及时向全体村民公告，并在五日内报区县（自治县）有关部门和乡、民族乡、镇人民政府备案。
日数余量 · 「五日内」
-/
def check_8932e57a0540_50 := remaining .day 5
theorem rule_8932e57a0540_50 (used : Nat) :
    (∃ r : Int, check_8932e57a0540_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8932e57a0540_50 .day 4, check_8932e57a0540_50 .day 5, check_8932e57a0540_50 .day 6, check_8932e57a0540_50 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文
第五十八条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_8932e57a0540_58 := reached 20260101
theorem rule_8932e57a0540_58 (d : Nat) (h : check_8932e57a0540_58 d) (later : Nat) (le : d ≤ later) :
    check_8932e57a0540_58 later := reached_later h le
example : ¬ check_8932e57a0540_58 20251231 ∧ check_8932e57a0540_58 20260101 := by
  unfold check_8932e57a0540_58 reached
  decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文
第四十九条　违反本条例规定，新建村镇供水工程未经批准，但符合村镇供水规划的，应当责令建设单位或者个人补办审批手续，可以处两千元以上两万元以下罚款。
违反本条例规定，有下列情形之一的，责令限期拆除，可以处一万元以上十万元以下罚款：
（一）新建村镇供水工程未经批准，且不符合村镇供水规划的；
（二）在规模化供水覆盖区域内，新建经营性的供水工程或者供水设施的；
（三）企业事业单位在规模化供水覆盖区域内，新建用于生活用水的自备水厂或者供水设施的。
任一情形 · 「违反本条例规定，有下列情形之一的，责令限期拆除，可以处一万元以上十万元以下罚款：」
-/
def check_c4c5ea623b58_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c4c5ea623b58_49 (x1 x2 x3 : Bool) :
    check_c4c5ea623b58_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c4c5ea623b58_49, and_assoc]
example : (check_c4c5ea623b58_49 false false false, check_c4c5ea623b58_49 false false true, check_c4c5ea623b58_49 true false false) =
    (false, true, true) := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文
第五十条　违反本条例规定，有下列情形之一的，责令其停止违法行为，限期改正或者恢复原状；逾期不改正或者不恢复原状的，对个人处五百元以上五千元以下罚款，对单位处三千元以上三万元以下罚款；造成损失的，依法赔偿损失：
（一）损坏村镇供水设施及其附属设施的；
（二）在村镇供水工程保护范围内擅自修建与供水设施无关的建筑物或者构筑物的；
（三）在村镇供水工程保护范围内擅自从事挖坑（沟、井）、取土、堆渣、爆破、打桩、顶进作业等危害村镇供水工程及其设施安全活动的；
（四）在村镇供水工程保护范围内修建畜禽饲养场、厕所、渗水坑、污水沟道的；
（五）在村镇供水工程保护范围内排放有毒有害物或者堆放垃圾、粪便等污染物的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_c4c5ea623b58_50 := inBand 50000 500000
theorem rule_c4c5ea623b58_50 (fen : Nat) :
    check_c4c5ea623b58_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c4c5ea623b58_50 49999, check_c4c5ea623b58_50 50000, check_c4c5ea623b58_50 500000, check_c4c5ea623b58_50 500001) =
    (false, true, true, false) := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文
第五十一条　违反本条例规定，有下列情形之一的，责令改正，可以处两千元以上两万元以下罚款，造成损失的，依法赔偿损失：
（一）随意停止供水的；
（二）未按照规定时限检修供水设施或者在供水设施发生故障后未及时组织抢修的；
（三）发生供水突发事件未及时采取处置措施或者不配合实施供水应急预案的；
（四）安排患有有碍饮用水卫生的疾病病人或者病原携带者从事直接供水、管水工作的。
任一情形 · 「违反本条例规定，有下列情形之一的，责令改正，可以处两千元以上两万元以下罚款，造成损失的，依法赔偿损失：」
-/
def check_c4c5ea623b58_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c4c5ea623b58_51 (x1 x2 x3 x4 : Bool) :
    check_c4c5ea623b58_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c4c5ea623b58_51, and_assoc]
example : (check_c4c5ea623b58_51 false false false false, check_c4c5ea623b58_51 false false false true, check_c4c5ea623b58_51 true false false false) =
    (false, true, true) := by decide

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文
第十九条　乡镇企业、乡村公共设施、公益事业建设和农村集中居民点建设，应当符合乡规划、村规划，并按照以下程序办理乡村建设规划许可证：
（一）建设单位或者个人持申请书、村民委员会意见、土地主管部门有关使用土地的证明文件等法律、法规规定需要的材料向乡（镇）人民政府提出申请。
（二）乡（镇）人民政府自受理之日起三个工作日内将初审意见报城乡规划主管部门。
（三）城乡规划主管部门审查同意的，在五个工作日内确定规划设计要求并函告乡（镇）人民政府；乡（镇）人民政府在两个工作日内函告申请人。
（四）申请人持具有相应资质的设计单位设计的建筑（市政）施工图有关规划部分内容报城乡规划主管部门，城乡规划主管部门会同有关部门进行审查。同意的，在十个工作日内核发乡村建设规划许可证及附件、附图；不同意的，应当书面说明理由。
建设单位或者个人在取得乡村建设规划许可证后，方可办理用地审批手续。
基础竣工和工程竣工后，城乡规划主管部门应当分别对放线单位提供的基础竣工测量报告、工程竣工测量报告等材料进行核实。对符合乡村建设规划许可证及其附件、附图的，核发竣工规划核实文书及其附件、附图。
位于规划城镇建设用地范围内的，参照本条规定程序办理。
工作日数余量 · 「自受理之日起三个工作日内」
-/
def check_1130839cb8ba_19 := remaining .workday 3
theorem rule_1130839cb8ba_19 (used : Nat) :
    (∃ r : Int, check_1130839cb8ba_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1130839cb8ba_19 .workday 2, check_1130839cb8ba_19 .workday 3, check_1130839cb8ba_19 .workday 4, check_1130839cb8ba_19 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文
第四十八条　乡（镇）人民政府有下列行为之一的，由区县（自治县）城乡规划主管部门责令改正，对有关负责人和其他直接责任人员依法给予处分：
（一）未在法定期限内对符合法定条件的申请人核发规划许可的；
（二）超越职权或者对不符合法定条件的申请人核发规划许可的；
（三）未按照规定职责对发现的违法建设行为进行查处的。
任一情形 · 「乡（镇）人民政府有下列行为之一的，由区县（自治县）城乡规划主管部门责令改正，对有关负责人和其他直接责任人员依法给予处分：」
-/
def check_1130839cb8ba_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1130839cb8ba_48 (x1 x2 x3 : Bool) :
    check_1130839cb8ba_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1130839cb8ba_48, and_assoc]
example : (check_1130839cb8ba_48 false false false, check_1130839cb8ba_48 false false true, check_1130839cb8ba_48 true false false) =
    (false, true, true) := by decide

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文
第七条　以营利为目的，为赌博提供场所、工具、资金或者其他条件的，处五日以下拘留或者五百元以下罚款；情节严重的，处十日以上十五日以下拘留，并处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_e75967f0f818_7 := inBand 50000 300000
theorem rule_e75967f0f818_7 (fen : Nat) :
    check_e75967f0f818_7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_e75967f0f818_7 49999, check_e75967f0f818_7 50000, check_e75967f0f818_7 300000, check_e75967f0f818_7 300001) =
    (false, true, true, false) := by decide

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文
第九条　有下列行为之一的，由公安机关处五百元以下罚款：
（一）参与赌博，赌注或者一次输赢金额较大的；
（二）六个月内参与赌博三次以上，输赢累计金额较大的。
任一情形 · 「有下列行为之一的，由公安机关处五百元以下罚款：」
-/
def check_e75967f0f818_9 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e75967f0f818_9 (x1 x2 : Bool) :
    check_e75967f0f818_9 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e75967f0f818_9]
example : (check_e75967f0f818_9 false false, check_e75967f0f818_9 false true, check_e75967f0f818_9 true false) =
    (false, true, true) := by decide

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文
第十条　旅馆业、饮食服务业、文化娱乐业、保健服务业、交通运输业等单位，对发生在本单位或经营场所内的聚众赌博活动放任不管，不采取有效措施制止的，由公安机关处三千元以上三万元以下罚款，并可责令其限期整顿、停业整顿；对直接负责的主管人员和其他责任人员，由公安机关处一千元以下罚款。
在公安机关查处赌博活动时，为违法犯罪行为人通风报信的，由公安机关依法处十日以上十五日以下拘留，为违法犯罪行为人转移赌资、藏匿赌具的，由公安机关处二百元以上二千元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_e75967f0f818_10 := inBand 300000 3000000
theorem rule_e75967f0f818_10 (fen : Nat) :
    check_e75967f0f818_10 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_e75967f0f818_10 299999, check_e75967f0f818_10 300000, check_e75967f0f818_10 3000000, check_e75967f0f818_10 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文
第十一条　有下列行为之一的，应当从重处罚：
（一）在车、船等公共交通工具上赌博的；
（二）在公共场所或工作场所赌博的；
（三）明知是赌博而提供资金的；
（四）国家工作人员参与赌博的。
任一情形 · 「有下列行为之一的，应当从重处罚：」
-/
def check_e75967f0f818_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e75967f0f818_11 (x1 x2 x3 x4 : Bool) :
    check_e75967f0f818_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e75967f0f818_11, and_assoc]
example : (check_e75967f0f818_11 false false false false, check_e75967f0f818_11 false false false true, check_e75967f0f818_11 true false false false) =
    (false, true, true) := by decide

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文
第七条　负有森林防火责任的单位和个人，为森林防火工作作出突出贡献的，应当给予表彰和奖励。
其他单位和个人有下列情形之一的，市、区县（自治县）人民政府或其森林防火指挥机构应当给予表彰和奖励：
（一）发现森林火灾及时报告，避免重大损失的；
（二）扑救森林火灾表现突出的；
（三）推广和运用森林防火技术取得显著成效的；
（四）为预防和扑救森林火灾作出其他重大贡献的。
任一情形 · 「其他单位和个人有下列情形之一的，市、区县（自治县）人民政府或其森林防火指挥机构应当给予表彰和奖励：」
-/
def check_d4537728a74d_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d4537728a74d_7 (x1 x2 x3 x4 : Bool) :
    check_d4537728a74d_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d4537728a74d_7, and_assoc]
example : (check_d4537728a74d_7 false false false false, check_d4537728a74d_7 false false false true, check_d4537728a74d_7 true false false false) =
    (false, true, true) := by decide

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文
第四十四条　违反本条例规定，森林、林木、林地经营单位和个人，自然保护区、森林公园、林区内景区景点的经营管理单位，未履行森林防火责任，有下列情形之一的，由区县（自治县）人民政府林业主管部门责令改正，对个人处五百元以上五千元以下罚款，对单位处一万元以上五万元以下罚款：
（一）不建立森林防火责任制的；
（二）不在经营区域内营造生物防火林带或者开设防火隔离带的；
（三）不按照规定组建森林防火扑救队伍的；
（四）有其他未履行防火责任情形的。
任一情形 · 「违反本条例规定，森林、林木、林地经营单位和个人，自然保护区、森林公园、林区内景区景点的经营管理单位，未履行森林防火责任，有下列情形之一的，由区县（自治县）人民政府林业主管部门责令改正，对个人处五百元以上五千元以下罚款，对单位处一万元以上五万元以下罚款：」
-/
def check_d4537728a74d_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d4537728a74d_44 (x1 x2 x3 x4 : Bool) :
    check_d4537728a74d_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d4537728a74d_44, and_assoc]
example : (check_d4537728a74d_44 false false false false, check_d4537728a74d_44 false false false true, check_d4537728a74d_44 true false false false) =
    (false, true, true) := by decide

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文
第四十五条　违反本条例规定，损坏或者擅自拆除、移动森林防火标志、设施、设备，以及破坏防火隔离带或者生物防火林带的，由区县（自治县）人民政府林业主管部门责令停止违法行为，给予警告，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_d4537728a74d_45 := inBand 5000 50000
theorem rule_d4537728a74d_45 (fen : Nat) :
    check_d4537728a74d_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_d4537728a74d_45 4999, check_d4537728a74d_45 5000, check_d4537728a74d_45 50000, check_d4537728a74d_45 50001) =
    (false, true, true, false) := by decide

/- 《重庆市植物检疫条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35
原文
第二十一条　调运植物、植物产品，有下列情形之一的，应当实施检疫：
（一）列入国家和省、自治区、直辖市应施检疫的植物、植物产品名单和补充名单的，调出发生疫情的区县（自治县）之前；
（二）种子、苗木和其他繁殖材料；
（三）可能被检疫性有害生物污染，用于承载、包装、铺垫、支撑、加固货物的植物、植物产品。
任一情形 · 「调运植物、植物产品，有下列情形之一的，应当实施检疫：」
-/
def check_bc3a952aa0f2_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bc3a952aa0f2_21 (x1 x2 x3 : Bool) :
    check_bc3a952aa0f2_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bc3a952aa0f2_21, and_assoc]
example : (check_bc3a952aa0f2_21 false false false, check_bc3a952aa0f2_21 false false true, check_bc3a952aa0f2_21 true false false) =
    (false, true, true) := by decide

/- 《重庆市植物检疫条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35
原文
第三十条　违反本条例第二十二条、第二十三条的规定，无有效植物检疫证书或者证物不符调运应施检疫的植物、植物产品，补检合格的，由植物检疫机构处以两千元以上一万元以下罚款；补检不合格的，由植物检疫机构没收违法所得，并处以五千元以上两万元以下罚款。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def check_bc3a952aa0f2_30 := inBand 200000 1000000
theorem rule_bc3a952aa0f2_30 (fen : Nat) :
    check_bc3a952aa0f2_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_bc3a952aa0f2_30 199999, check_bc3a952aa0f2_30 200000, check_bc3a952aa0f2_30 1000000, check_bc3a952aa0f2_30 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市植物检疫条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35
原文
第三十一条　违反本条例第二十五条的规定，承运植物、植物产品无有效植物检疫证书或者证物不符的，由植物检疫机构处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_bc3a952aa0f2_31 := inBand 100000 500000
theorem rule_bc3a952aa0f2_31 (fen : Nat) :
    check_bc3a952aa0f2_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_bc3a952aa0f2_31 99999, check_bc3a952aa0f2_31 100000, check_bc3a952aa0f2_31 500000, check_bc3a952aa0f2_31 500001) =
    (false, true, true, false) := by decide

/- 《重庆市植物检疫条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35
原文
第三十二条　违反本条例第二十七条的规定，所有者或者经营者逾期不除害处理的，由市、区县（自治县）植物检疫机构对个人处以一百元以上五百元以下罚款，对单位处以两千元以上一万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_bc3a952aa0f2_32 := inBand 10000 50000
theorem rule_bc3a952aa0f2_32 (fen : Nat) :
    check_bc3a952aa0f2_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_bc3a952aa0f2_32 9999, check_bc3a952aa0f2_32 10000, check_bc3a952aa0f2_32 50000, check_bc3a952aa0f2_32 50001) =
    (false, true, true, false) := by decide

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文
第四十四条　残疾人的合法权益受到侵害的，可以向残疾人组织投诉，残疾人组织有权要求有关部门或者单位查处。有关部门或者单位应当依法查处，并在六十日内给予书面答复。
有关部门或者单位对侵害残疾人合法权益的行为不依法查处的，同级人民政府残疾人工作委员会应当督促其依法处理，对无正当理由拒不履行职责的，可以建议有关机关依法对直接负责的主管人员和其他直接责任人给予处分。
日数余量 · 「六十日内」
-/
def check_f2bf49c1e2d0_44 := remaining .day 60
theorem rule_f2bf49c1e2d0_44 (used : Nat) :
    (∃ r : Int, check_f2bf49c1e2d0_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_f2bf49c1e2d0_44 .day 59, check_f2bf49c1e2d0_44 .day 60, check_f2bf49c1e2d0_44 .day 61, check_f2bf49c1e2d0_44 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文
第四十七条　新建、扩建城市道路、车站、停车场、码头、商场、宾馆、影剧场等公共活动场所的无障碍设施，不符合国家有关无障碍设施工程建设标准的，由城乡建设等有关部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
对侵占、损坏公共场所、城市道路范围内无障碍设施的，由市政主管部门或者其他职能部门、综合执法机构依法处理。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f2bf49c1e2d0_47 := inBand 1000000 10000000
theorem rule_f2bf49c1e2d0_47 (fen : Nat) :
    check_f2bf49c1e2d0_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f2bf49c1e2d0_47 999999, check_f2bf49c1e2d0_47 1000000, check_f2bf49c1e2d0_47 10000000, check_f2bf49c1e2d0_47 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文
第二十六条　制造、销售不符合国家技术标准的殡葬设备的，由区县（自治县）民政部门会同市场监督管理部门责令停止制造、销售，可以并处制造、销售金额一倍以上三倍以下的罚款。
制造、销售封建迷信殡葬用品的，由区县（自治县）民政部门会同市场监督管理部门予以没收，可以并处制造、销售金额一倍以上三倍以下的罚款。
在火葬区出售棺材等土葬用品的，由区县（自治县）民政部门会同市场监督管理部门予以没收，可以并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_30103694f75a_26 := inBand 50000 200000
theorem rule_30103694f75a_26 (fen : Nat) :
    check_30103694f75a_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_30103694f75a_26 49999, check_30103694f75a_26 50000, check_30103694f75a_26 200000, check_30103694f75a_26 200001) =
    (false, true, true, false) := by decide

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文
第二十八条　违反本条例第十九条第二款规定，对村民、本教信徒以外的其他人员提供墓穴用地或者骨灰寄存的，由区县（自治县）民政部门没收违法所得，可并处违法所得一倍以上三倍以下的罚款；对责任人处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_30103694f75a_28 := inBand 50000 100000
theorem rule_30103694f75a_28 (fen : Nat) :
    check_30103694f75a_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_30103694f75a_28 49999, check_30103694f75a_28 50000, check_30103694f75a_28 100000, check_30103694f75a_28 100001) =
    (false, true, true, false) := by decide

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文
第三十二条　适龄人员拒绝参加民兵组织或拒绝、逃避预备役登记的，经过预备役登记的公民拒绝、逃避参加预备役人员选拔补充的，民兵、预备役人员拒绝、逃避军事训练和执行任务的，由区县（自治县）人民政府责令限期改正；逾期不改正的，由区县（自治县）人民政府强制其履行兵役义务，并可处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_dd5608711513_32 := inBand 20000 100000
theorem rule_dd5608711513_32 (fen : Nat) :
    check_dd5608711513_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_dd5608711513_32 19999, check_dd5608711513_32 20000, check_dd5608711513_32 100000, check_dd5608711513_32 100001) =
    (false, true, true, false) := by decide

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文
第三十五条　不按规定修建武器装备仓库（室）和配备武器装备看管人员的，由县级人民政府或市人民政府责令改正，并可处一万元以上五万元以下的罚款；对单位直接负责的主管人员和直接责任人给予处分。
发生武器装备丢失、损坏、被盗等事故的，由县级人民政府或市人民政府对单位直接负责的主管人员和直接责任人给予处分，并可对单位处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_dd5608711513_35 := inBand 1000000 5000000
theorem rule_dd5608711513_35 (fen : Nat) :
    check_dd5608711513_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_dd5608711513_35 999999, check_dd5608711513_35 1000000, check_dd5608711513_35 5000000, check_dd5608711513_35 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文
第十八条　在运输机场地区进行作业的施工单位，应当在施工现场周围设置符合统一标准的围墙或者围栏，设置明显的工程指示标牌和安全警示标志，并采取有效措施防止施工对交通、场容和环境的影响。
工程建设单位应当在工程竣工验收后十五日内，将地下隐蔽或者架空工程的线路走向、埋深、转折点位置等管网综合平面图报机场管理机构备案。
日数余量 · 「十五日内」
-/
def check_aeaff8dfa986_18 := remaining .day 15
theorem rule_aeaff8dfa986_18 (used : Nat) :
    (∃ r : Int, check_aeaff8dfa986_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_aeaff8dfa986_18 .day 14, check_aeaff8dfa986_18 .day 15, check_aeaff8dfa986_18 .day 16, check_aeaff8dfa986_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文
第二十一条　运输机场地区禁止下列危害或者可能危害民用航空安全的行为：
（一）攀（钻）越、损毁机场围界设施、标志以及其他安全防护设施；
（二）在机场控制区内狩猎、放养牲畜、晾晒谷物、教练驾驶车辆、燃放烟花爆竹、擅自使用警报器具；
（三）无机场控制区通行证件或者冒用、伪造、变造机场控制区通行证件进入机场控制区；
（四）未经允许穿越或者进入航空器跑道、滑行道、机坪；
（五）非法拦截或者强行登（占）、扒乘航空器；
（六）故意提供、散布虚假恐怖信息或者谎报险情，制造混乱；
（七）擅自携带危险品进入候机楼、乘坐航空器，或者在托运的行李、货物，交运的邮件、快件中夹带危险品；
（八）堵塞、强占、冲击安检、值机、登机、应急、货运、消防等通道或者进入机坪的道口；
（九）擅自在航空器、机坪或者廊桥内滞留；
（十）盗窃或者故意损毁、移动使用中的航空设施设备；
（十一）干扰民用航空无线电专用频率的正常使用；
（十二）其他危害或者可能危害民用航空安全的行为。
禁止行为 · 「运输机场地区禁止下列危害或者可能危害民用航空安全的行为：」
-/
def check_aeaff8dfa986_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_aeaff8dfa986_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_aeaff8dfa986_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_aeaff8dfa986_21, and_assoc]
example : (check_aeaff8dfa986_21 false false false false false false false false false false false false, check_aeaff8dfa986_21 false false false false false false false false false false false true, check_aeaff8dfa986_21 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文
第六十一条　本条例自2026年5月20日起施行。
施行日 · 「本条例自2026年5月20日起施行。」
-/
def check_b9136bcbbbc2_61 := reached 20260520
theorem rule_b9136bcbbbc2_61 (d : Nat) (h : check_b9136bcbbbc2_61 d) (later : Nat) (le : d ≤ later) :
    check_b9136bcbbbc2_61 later := reached_later h le
example : ¬ check_b9136bcbbbc2_61 20260519 ∧ check_b9136bcbbbc2_61 20260520 := by
  unfold check_b9136bcbbbc2_61 reached
  decide

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文
第四十条　广播、电视、报刊、网络等媒体和基础电信运营企业违反本条例规定，有下列行为之一的，由市、区县（自治县）气象主管机构责令改正，给予警告，可以处一万元以上五万元以下罚款；对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处分：
（一）未按照要求播发或者刊登气象灾害预警信息的；
（二）传播虚假和其他误导公众的气象灾害预警信息的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_655ed2704514_40 := inBand 1000000 5000000
theorem rule_655ed2704514_40 (fen : Nat) :
    check_655ed2704514_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_655ed2704514_40 999999, check_655ed2704514_40 1000000, check_655ed2704514_40 5000000, check_655ed2704514_40 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文
第四十四条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_655ed2704514_44 := reached 20180101
theorem rule_655ed2704514_44 (d : Nat) (h : check_655ed2704514_44 d) (later : Nat) (le : d ≤ later) :
    check_655ed2704514_44 later := reached_later h le
example : ¬ check_655ed2704514_44 20171231 ∧ check_655ed2704514_44 20180101 := by
  unfold check_655ed2704514_44 reached
  decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文
第十五条　船员在船期间，应当符合《中华人民共和国船员条例》有关要求，并不得有下列行为：
（一）超额、超载、超速、超时、超越航线驾船；
（二）抢航、抢漕、抢档；
（三）违反规定人畜混装；
（四）驾驶货船、渔船、乡镇自用船舶等不具备载客条件的船舶私载旅客；
（五）患有妨碍安全驾驶的疾病仍从事航行、停泊和作业活动，或者在航行、停泊和作业活动期间饮酒、服用国家管制的精神药品或者麻醉药品；
（六）其他违反水上交通安全的行为。
禁止行为 · 「船员在船期间，应当符合《中华人民共和国船员条例》有关要求，并不得有下列行为：」
-/
def check_9ab1719119f5_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9ab1719119f5_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9ab1719119f5_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9ab1719119f5_15, and_assoc]
example : (check_9ab1719119f5_15 false false false false false false, check_9ab1719119f5_15 false false false false false true, check_9ab1719119f5_15 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文
第三十四条　海事管理机构应当在事故调查、取证结束后三十日内，依法作出事故调查结论，作为处理水上交通事故的依据。
事故调查结论应当载明事故的基本事实、事故原因和事故当事人的责任认定等内容，并书面告知当事人。
日数余量 · 「三十日内」
-/
def check_9ab1719119f5_34 := remaining .day 30
theorem rule_9ab1719119f5_34 (used : Nat) :
    (∃ r : Int, check_9ab1719119f5_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9ab1719119f5_34 .day 29, check_9ab1719119f5_34 .day 30, check_9ab1719119f5_34 .day 31, check_9ab1719119f5_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文
第三十五条　当事人对区县（自治县）海事管理机构作出的事故调查结论不服的，可以在收到书面事故调查结论次日起十五日内向市海事管理机构申请复核。市海事管理机构应当在收到复核申请书之日起三十日内完成复核并作出决定。
日数余量 · 「三十日内」
-/
def check_9ab1719119f5_35 := remaining .day 30
theorem rule_9ab1719119f5_35 (used : Nat) :
    (∃ r : Int, check_9ab1719119f5_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9ab1719119f5_35 .day 29, check_9ab1719119f5_35 .day 30, check_9ab1719119f5_35 .day 31, check_9ab1719119f5_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文
第三十八条　违反本条例规定，有下列情形之一的，对责任船员处二百元以上一千元以下罚款；情节严重的，暂扣其船员适任证书或者其他适任证件三个月至六个月；情节特别严重的，吊销船员适任证书或者其他适任证件。对负有责任的船舶所有人或者经营人处一千元以上五千元以下罚款：
（一）超额、超速驾船；
（二）抢航、抢漕、抢档；
（三）违反规定人畜混装；
（四）患有妨碍安全驾驶的疾病仍从事航行、停泊和作业活动，或者在航行、停泊和作业活动期间饮酒、服用国家管制的精神药品或者麻醉药品；
（五）不遵守水上交通管制区的特殊规定和海事管理机构发布的有关通告的；
（六）不正确使用声、光信号和其他信号的。
对前款第四项行为的检测、认定，由海事管理机构参照有关道路交通安全管理法律法规的规定执行。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9ab1719119f5_38 := inBand 20000 100000
theorem rule_9ab1719119f5_38 (fen : Nat) :
    check_9ab1719119f5_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9ab1719119f5_38 19999, check_9ab1719119f5_38 20000, check_9ab1719119f5_38 100000, check_9ab1719119f5_38 100001) =
    (false, true, true, false) := by decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文
第三十九条　违反本条例规定，有下列情形之一的，对负有责任的船舶所有人或者经营人处一千元以上五千元以下的罚款。对负有责任的船员处二百元以上一千元以下罚款；情节严重的，暂扣其船员适任证书或者其他适任证件三个月至六个月；情节特别严重的，吊销责任船员船员适任证书或者其他适任证件：
（一）船舶主机、舵机、锚机等机器和船体坏损，消防、救生等设施设备失效、不全航行的；
（二）按规定应当配备、使用而未配备、使用甚高频无线电话（VHF）、全球卫星定位系统（GPS）、船舶自动识别系统（AIS）等通讯、助航设备和视频设施，以及相关安全保卫设施的。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_9ab1719119f5_39 := inBand 100000 500000
theorem rule_9ab1719119f5_39 (fen : Nat) :
    check_9ab1719119f5_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9ab1719119f5_39 99999, check_9ab1719119f5_39 100000, check_9ab1719119f5_39 500000, check_9ab1719119f5_39 500001) =
    (false, true, true, false) := by decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文
第四十一条　违反本条例规定，船舶航行时擅自涂改或者遮挡船名、船籍港、载重线的，对负有责任的船舶所有人或者经营人处五千元以上三万元以下罚款。对负有责任的船员处二百元以上一千元以下罚款；情节严重的，暂扣责任船员适任证书或者其他适任证件三个月至六个月。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_9ab1719119f5_41 := inBand 500000 3000000
theorem rule_9ab1719119f5_41 (fen : Nat) :
    check_9ab1719119f5_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9ab1719119f5_41 499999, check_9ab1719119f5_41 500000, check_9ab1719119f5_41 3000000, check_9ab1719119f5_41 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文
第四十二条　违反本条例规定，有下列情形之一的，责令限期改正，处二百元以上一千元以下罚款；情节严重的，处一千元以上一万元以下罚款：
（一）在通航水域人工放排、在控制水域拖排的；
（二）垂钓、游泳、漂流等其他影响通航安全的行为。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9ab1719119f5_42 := inBand 20000 100000
theorem rule_9ab1719119f5_42 (fen : Nat) :
    check_9ab1719119f5_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9ab1719119f5_42 19999, check_9ab1719119f5_42 20000, check_9ab1719119f5_42 100000, check_9ab1719119f5_42 100001) =
    (false, true, true, false) := by decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文
第四十三条　违反本条例规定，在航道内种植植物、水生物的，责令限期改正；逾期不改正的，予以强制清除，因清除而发生的费用由责任人承担，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9ab1719119f5_43 := inBand 100000 1000000
theorem rule_9ab1719119f5_43 (fen : Nat) :
    check_9ab1719119f5_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9ab1719119f5_43 99999, check_9ab1719119f5_43 100000, check_9ab1719119f5_43 1000000, check_9ab1719119f5_43 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文
第二十八条　有下列情形之一的，公安机关可以依法扣押船舶：
（一）盗窃或者违法驾驶他人机动船舶；
（二）利用船舶作为违法犯罪工具；
（三）利用船舶违法运输爆炸性、易燃性、毒害性、放射性、腐蚀性、传染性等国家规定的危险物质；
（四）发生水域治安突发事件或者重大治安事件；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，公安机关可以依法扣押船舶：」
-/
def check_52985f94780a_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_52985f94780a_28 (x1 x2 x3 x4 x5 : Bool) :
    check_52985f94780a_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_52985f94780a_28, and_assoc]
example : (check_52985f94780a_28 false false false false false, check_52985f94780a_28 false false false false true, check_52985f94780a_28 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文
第三十二条　在水域范围内禁止下列行为：
（一）故意设置障碍物妨害他人船舶正常作业，或者围堵、碰撞他人船舶的；
（二）强行进入船舶驾驶舱（室）、机舱及其他限制进入舱室的；
（三）利用艇、筏等工具在水域围靠、追逐船舶兜售商品的；
（四）擅自在造（修）船厂、桥梁建设、水利堤防以及其他建设工程施工作业水域打捞物品的；
（五）非法隐匿、留用或者擅自处理水域发现的违禁物品的；
（六）在江河洪峰期间漂流的；
（七）其他违反水域治安管理和公共安全的行为。
禁止行为 · 「在水域范围内禁止下列行为：」
-/
def check_52985f94780a_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_52985f94780a_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_52985f94780a_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_52985f94780a_32, and_assoc]
example : (check_52985f94780a_32 false false false false false false false, check_52985f94780a_32 false false false false false false true, check_52985f94780a_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文
第三十五条　违反本条例第十一条第二款规定，未按照规定配置通讯、救生、生命急救、应急照明等设施和必要的保安器材的，由公安机关责令限期改正，给予警告；逾期不改正的，对船舶直接负责的主管人员和其他直接责任人员处二百元以上一千元以下罚款。
违反本条例第十一条第二款规定，未配备必要的治安保卫人员，由公安机关责令限期改正，给予警告；逾期不改正的，由公安机关对船舶直接负责的主管人员和其他直接责任人员处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_52985f94780a_35 := inBand 20000 100000
theorem rule_52985f94780a_35 (fen : Nat) :
    check_52985f94780a_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_52985f94780a_35 19999, check_52985f94780a_35 20000, check_52985f94780a_35 100000, check_52985f94780a_35 100001) =
    (false, true, true, false) := by decide

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文
第三十六条　违反本条例第十四条第二款的第一项、第二项、第三项规定，由公安机关责令限期改正，给予警告；逾期不改正的，对场所直接负责的主管人员和其他直接责任人员处二百元以上一千元以下罚款。
违反本条例第十四条第二款的第四项规定，由公安机关责令限期改正，给予警告；逾期不改正的，由公安机关对场所直接负责的主管人员和其他直接责任人员处一千元以上五千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_52985f94780a_36 := inBand 20000 100000
theorem rule_52985f94780a_36 (fen : Nat) :
    check_52985f94780a_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_52985f94780a_36 19999, check_52985f94780a_36 20000, check_52985f94780a_36 100000, check_52985f94780a_36 100001) =
    (false, true, true, false) := by decide

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文
第三十八条　违反本条例第二十三条第二款规定，在水上举办参加人数三十人以上或者在其他水域举办参加人数二百人以上的非大型群众性活动，承办者未向活动地公安机关报告的，由公安机关对安全责任人处二百元以上一千元以下罚款。经检查发现存在安全隐患的，由公安机关责令停止活动并限期改正，给予警告；逾期不改正的，由公安机关对安全责任人和其他直接责任人员处一千元以上五千元以下罚款。
违反本条例第二十三条第三款规定，在活动举办过程中发生公共安全事故，未立即启动应急救援预案或者未立即向公安机关报告的，由公安机关对安全责任人和其他直接责任人员处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_52985f94780a_38 := inBand 100000 500000
theorem rule_52985f94780a_38 (fen : Nat) :
    check_52985f94780a_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_52985f94780a_38 99999, check_52985f94780a_38 100000, check_52985f94780a_38 500000, check_52985f94780a_38 500001) =
    (false, true, true, false) := by decide

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文
第三十九条　违反本条例第三十二条第一项规定，由公安机关责令停止违法行为，拆除障碍物，对违法行为人处二百元以上一千元以下罚款；聚众实施的，对组织者处一千元以上五千元以下罚款。
违反本条例第三十二条第二项、第三项规定，由公安机关对违法行为人处二百元以上一千元以下罚款。
违反本条例第三十二条第四项、第五项规定，由公安机关追缴违法所得财物、收缴违禁品，对违法行为人处五百元以上二千元以下罚款。
违反本条例第三十二条第六项规定，由公安机关对违法行为人处五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_52985f94780a_39 := inBand 100000 500000
theorem rule_52985f94780a_39 (fen : Nat) :
    check_52985f94780a_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_52985f94780a_39 99999, check_52985f94780a_39 100000, check_52985f94780a_39 500000, check_52985f94780a_39 500001) =
    (false, true, true, false) := by decide

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文
第三十六条　违反本条例第十九条第二款规定，未将生产调度和蓄(泄)水调度计划报送备案的，责令水工程管理单位限期备案；逾期未备案的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0a720ed8e961_36 := inBand 100000 500000
theorem rule_0a720ed8e961_36 (fen : Nat) :
    check_0a720ed8e961_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0a720ed8e961_36 99999, check_0a720ed8e961_36 100000, check_0a720ed8e961_36 500000, check_0a720ed8e961_36 500001) =
    (false, true, true, false) := by decide

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文
第三十七条　违反本条例第二十七条规定，未经同意，擅自将水文监测资料出版或者用于其他营利性活动的，责令停止违法行为，没收违法所得，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0a720ed8e961_37 := inBand 100000 500000
theorem rule_0a720ed8e961_37 (fen : Nat) :
    check_0a720ed8e961_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0a720ed8e961_37 99999, check_0a720ed8e961_37 100000, check_0a720ed8e961_37 500000, check_0a720ed8e961_37 500001) =
    (false, true, true, false) := by decide

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文
第五十二条　在饮用水水源准保护区内禁止下列行为：
（一）设置排污口；
（二）新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目；
（三）堆放、存贮可能造成水体污染的物品；
（四）违反法律、法规规定的其他行为。
禁止行为 · 「在饮用水水源准保护区内禁止下列行为：」
-/
def check_a2ce1adef102_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a2ce1adef102_52 (x1 x2 x3 x4 : Bool) :
    check_a2ce1adef102_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a2ce1adef102_52, and_assoc]
example : (check_a2ce1adef102_52 false false false false, check_a2ce1adef102_52 false false false true, check_a2ce1adef102_52 true false false false) =
    (false, true, true) := by decide

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文
第六十条　违反本条例规定，向雨水收集系统排放污水或者倾倒垃圾等废弃物的，由住房城乡建设部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下的罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_a2ce1adef102_60 := inBand 10000000 20000000
theorem rule_a2ce1adef102_60 (fen : Nat) :
    check_a2ce1adef102_60 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a2ce1adef102_60 9999999, check_a2ce1adef102_60 10000000, check_a2ce1adef102_60 20000000, check_a2ce1adef102_60 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
