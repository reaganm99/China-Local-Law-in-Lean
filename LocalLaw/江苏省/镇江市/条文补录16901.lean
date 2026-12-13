import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第九条（节选）　下列单位应当建立单位专职消防队：（一）大型发电厂、民用机场、大型港口企业；（二）生产、储存易燃易爆危险品的大型企业；
按共同前提逐项核对前两项归属
-/
def check_5f98bc38da1f_9 : Rule :=
  ⟨"下列单位应当建立单位专职消防队", .member, "大型发电厂、民用机场、大型港口企业", "生产、储存易燃易爆危险品的大型企业"⟩
theorem rule_5f98bc38da1f_9 (e : Evidence) (i : Position) :
    review check_5f98bc38da1f_9 e i = .listed ↔
    e.applies check_5f98bc38da1f_9 i (words check_5f98bc38da1f_9 i) = .yes ∧
    e.fact check_5f98bc38da1f_9 i (words check_5f98bc38da1f_9 i) = .yes :=
  positive_iff check_5f98bc38da1f_9 e i
example : tests check_5f98bc38da1f_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第五十八条（节选）　本条例下列用语的含义：（一）火灾高危单位，是指容易造成群死群伤火灾的人员密集场所、易燃易爆单位和高层、地下公共建筑等单位。（二）微型消防站，是指单位、社区组建的有人员、有装备，具备扑救初起火灾能力的志愿消防队。
按共同前提逐项核对前两项归属
-/
def check_5f98bc38da1f_58 : Rule :=
  ⟨"本条例下列用语的含义", .member, "火灾高危单位，是指容易造成群死群伤火灾的人员密集场所、易燃易爆单位和高层、地下公共建筑等单位", "微型消防站，是指单位、社区组建的有人员、有装备，具备扑救初起火灾能力的志愿消防队"⟩
theorem rule_5f98bc38da1f_58 (e : Evidence) (i : Position) :
    review check_5f98bc38da1f_58 e i = .listed ↔
    e.applies check_5f98bc38da1f_58 i (words check_5f98bc38da1f_58 i) = .yes ∧
    e.fact check_5f98bc38da1f_58 i (words check_5f98bc38da1f_58 i) = .yes :=
  positive_iff check_5f98bc38da1f_58 e i
example : tests check_5f98bc38da1f_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第十七条（节选）　长江岸线资源控制利用区内不得从事下列活动：（一）建设有明显不利影响的危险化学品码头、排污口、电厂排水口等项目；（二）在饮用水水源准保护区内新建、扩建对水体污染严重的项目，改建增加排污量的项目；
按共同前提逐项核对前两项归属
-/
def check_6e25e1714a0c_17 : Rule :=
  ⟨"长江岸线资源控制利用区内不得从事下列活动", .member, "建设有明显不利影响的危险化学品码头、排污口、电厂排水口等项目", "在饮用水水源准保护区内新建、扩建对水体污染严重的项目，改建增加排污量的项目"⟩
theorem rule_6e25e1714a0c_17 (e : Evidence) (i : Position) :
    review check_6e25e1714a0c_17 e i = .listed ↔
    e.applies check_6e25e1714a0c_17 i (words check_6e25e1714a0c_17 i) = .yes ∧
    e.fact check_6e25e1714a0c_17 i (words check_6e25e1714a0c_17 i) = .yes :=
  positive_iff check_6e25e1714a0c_17 e i
example : tests check_6e25e1714a0c_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
