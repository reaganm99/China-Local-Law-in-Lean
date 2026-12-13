import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第十五条（节选）　对社会关注度高的重大事项，应当公开相关信息，进行解释说明，并可以通过报刊、广播、电视、网络等媒体向社会征求意见。
义务和选项分句分别核对
-/
def check_99d4e1d7223e_15 : Rule :=
  ⟨⟨"对社会关注度高的重大事项，", .duty, "公开相关信息，进行解释说明"⟩, ⟨"并", .option, "通过报刊、广播、电视、网络等媒体向社会征求意见"⟩⟩
theorem rule_99d4e1d7223e_15 (a b : Evidence) :
    verified check_99d4e1d7223e_15.first a (review check_99d4e1d7223e_15 a b).1 ∧
    verified check_99d4e1d7223e_15.second b (review check_99d4e1d7223e_15 a b).2 :=
  verified_pair check_99d4e1d7223e_15 a b
example : tests check_99d4e1d7223e_15 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第二十六条（节选）　经营者提供商品或者提供服务，应当按照国家有关规定或者商业惯例向消费者出具购货凭证或者服务单据；消费者索要购货凭证或者服务单据的，经营者必须出具。
义务和义务分句分别核对
-/
def check_ba7d9dd75abb_26 : Rule :=
  ⟨⟨"经营者提供商品或者提供服务，", .duty, "按照国家有关规定或者商业惯例向消费者出具购货凭证或者服务单据"⟩, ⟨"消费者索要购货凭证或者服务单据的，经营者", .duty, "出具"⟩⟩
theorem rule_ba7d9dd75abb_26 (a b : Evidence) :
    verified check_ba7d9dd75abb_26.first a (review check_ba7d9dd75abb_26 a b).1 ∧
    verified check_ba7d9dd75abb_26.second b (review check_ba7d9dd75abb_26 a b).2 :=
  verified_pair check_ba7d9dd75abb_26 a b
example : tests check_ba7d9dd75abb_26 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第二十二条（节选）　禁止占道从事经营活动，禁止占道设置集贸市场。
禁令和禁令分句分别核对
-/
def check_ab2ca66d99b5_22 : Rule :=
  ⟨⟨"", .ban, "占道从事经营活动"⟩, ⟨"", .ban, "占道设置集贸市场"⟩⟩
theorem rule_ab2ca66d99b5_22 (a b : Evidence) :
    verified check_ab2ca66d99b5_22.first a (review check_ab2ca66d99b5_22 a b).1 ∧
    verified check_ab2ca66d99b5_22.second b (review check_ab2ca66d99b5_22 a b).2 :=
  verified_pair check_ab2ca66d99b5_22 a b
example : tests check_ab2ca66d99b5_22 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第二十八条（节选）　产生餐厨垃圾的食品生产经营者和单位食堂，应当将废弃食用油脂单独收集、存放，按月登记其数量、种类、收集方式和去向，并向所在地环境卫生管理机构报告；不得随意投放废弃食用油脂，或者将其投放、销售给未取得城市生活垃圾经营性处置服务许可的单位和个人。
义务和禁令分句分别核对
-/
def check_48e1b85af5a7_28 : Rule :=
  ⟨⟨"产生餐厨垃圾的食品生产经营者和单位食堂，", .duty, "将废弃食用油脂单独收集、存放，按月登记其数量、种类、收集方式和去向，并向所在地环境卫生管理机构报告"⟩, ⟨"", .ban, "随意投放废弃食用油脂，或者将其投放、销售给未取得城市生活垃圾经营性处置服务许可的单位和个人"⟩⟩
theorem rule_48e1b85af5a7_28 (a b : Evidence) :
    verified check_48e1b85af5a7_28.first a (review check_48e1b85af5a7_28 a b).1 ∧
    verified check_48e1b85af5a7_28.second b (review check_48e1b85af5a7_28 a b).2 :=
  verified_pair check_48e1b85af5a7_28 a b
example : tests check_48e1b85af5a7_28 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第十二条（节选）　注册志愿者有权向有关志愿服务组织要求提供本人参加志愿服务活动的档案信息，有权参加星级志愿者认定。
权利和权利分句分别核对
-/
def check_674908747713_12 : Rule :=
  ⟨⟨"注册志愿者", .right, "向有关志愿服务组织要求提供本人参加志愿服务活动的档案信息"⟩, ⟨"", .right, "参加星级志愿者认定"⟩⟩
theorem rule_674908747713_12 (a b : Evidence) :
    verified check_674908747713_12.first a (review check_674908747713_12 a b).1 ∧
    verified check_674908747713_12.second b (review check_674908747713_12 a b).2 :=
  verified_pair check_674908747713_12 a b
example : tests check_674908747713_12 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第四十九条（节选）　业主对公示内容有异议的，可以向物业服务人提出，物业服务人应当予以答复。
选项和义务分句分别核对
-/
def check_588eaf6617b7_49 : Rule :=
  ⟨⟨"业主对公示内容有异议的，", .option, "向物业服务人提出"⟩, ⟨"物业服务人", .duty, "予以答复"⟩⟩
theorem rule_588eaf6617b7_49 (a b : Evidence) :
    verified check_588eaf6617b7_49.first a (review check_588eaf6617b7_49 a b).1 ∧
    verified check_588eaf6617b7_49.second b (review check_588eaf6617b7_49 a b).2 :=
  verified_pair check_588eaf6617b7_49 a b
example : tests check_588eaf6617b7_49 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第六条（节选）　提供政务服务的部门应当持续优化工作流程、强化数据共享、拓展服务范围、加强业务协同，推进线下一窗办理、线上一网办理，并可以为确有需要的经营主体提供帮办代办服务。
义务和选项分句分别核对
-/
def check_7ac28435bc4a_6 : Rule :=
  ⟨⟨"提供政务服务的部门", .duty, "持续优化工作流程、强化数据共享、拓展服务范围、加强业务协同，推进线下一窗办理、线上一网办理"⟩, ⟨"并", .option, "为确有需要的经营主体提供帮办代办服务"⟩⟩
theorem rule_7ac28435bc4a_6 (a b : Evidence) :
    verified check_7ac28435bc4a_6.first a (review check_7ac28435bc4a_6 a b).1 ∧
    verified check_7ac28435bc4a_6.second b (review check_7ac28435bc4a_6 a b).2 :=
  verified_pair check_7ac28435bc4a_6 a b
example : tests check_7ac28435bc4a_6 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
