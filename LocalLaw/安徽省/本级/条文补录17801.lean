import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第二十六条（节选）　代表对于确定的候选人，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c2c6ff74b783_26 : Rule :=
  ⟨"代表对于确定的候选人，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_c2c6ff74b783_26 (e : Evidence) :
    review check_c2c6ff74b783_26 e = outcome check_c2c6ff74b783_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2c6ff74b783_26.context = .yes ∧ e.party check_c2c6ff74b783_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2c6ff74b783_26.action = .yes ∧ qualification check_c2c6ff74b783_26 e = .yes :=
  review_iff check_c2c6ff74b783_26 e
example : tests check_c2c6ff74b783_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第三十一条（节选）　新一届省人民政府领导人员依法选举产生后的两个月内，省长应当提请省人民代表大会常务委员会决定任命省人民政府秘书长、厅长、局长、委员会（办公室）主任等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_71f958398023_31 : Rule :=
  ⟨"新一届省人民政府领导人员依法选举产生后的两个月内，省长", "本分句依上下文确定的适用主体", "", "提请省人民代表大会常务委员会决定任命省人民政府秘书长、厅长、局长、委员会（办公室）主任等", .duty⟩
theorem rule_71f958398023_31 (e : Evidence) :
    review check_71f958398023_31 e = outcome check_71f958398023_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_71f958398023_31.context = .yes ∧ e.party check_71f958398023_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71f958398023_31.action = .yes ∧ qualification check_71f958398023_31 e = .yes :=
  review_iff check_71f958398023_31 e
example : tests check_71f958398023_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第八条（节选）　经营者开展价格促销活动，应当在醒目位置明确标示商品或者服务的优惠价格、条件和期限，遵守价格促销承诺，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5ab207dc2548_8 : Rule :=
  ⟨"经营者开展价格促销活动，", "本分句依上下文确定的适用主体", "", "在醒目位置明确标示商品或者服务的优惠价格、条件和期限，遵守价格促销承诺", .duty⟩
theorem rule_5ab207dc2548_8 (e : Evidence) :
    review check_5ab207dc2548_8 e = outcome check_5ab207dc2548_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ab207dc2548_8.context = .yes ∧ e.party check_5ab207dc2548_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ab207dc2548_8.action = .yes ∧ qualification check_5ab207dc2548_8 e = .yes :=
  review_iff check_5ab207dc2548_8 e
example : tests check_5ab207dc2548_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第八条（节选）　开展前款工作依法需要具备相应资质的，应当取得相应职业资格。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef64308d471f_8 : Rule :=
  ⟨"开展前款工作依法需要具备相应资质的，", "本分句依上下文确定的适用主体", "", "取得相应职业资格", .duty⟩
theorem rule_ef64308d471f_8 (e : Evidence) :
    review check_ef64308d471f_8 e = outcome check_ef64308d471f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef64308d471f_8.context = .yes ∧ e.party check_ef64308d471f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef64308d471f_8.action = .yes ∧ qualification check_ef64308d471f_8 e = .yes :=
  review_iff check_ef64308d471f_8 e
example : tests check_ef64308d471f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第三十八条（节选）　县级农村公路管理机构或者乡镇人民政府可以根据保护乡道、村道的需要，在乡道、村道的出入口设置必要的限高、限宽设施，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_77511b143c63_38 : Rule :=
  ⟨"本条适用范围与共同条件", "县级农村公路管理机构或者乡镇人民政府", "", "根据保护乡道、村道的需要，在乡道、村道的出入口设置必要的限高、限宽设施", .choice⟩
theorem rule_77511b143c63_38 (e : Evidence) :
    review check_77511b143c63_38 e = outcome check_77511b143c63_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_77511b143c63_38.context = .yes ∧ e.party check_77511b143c63_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77511b143c63_38.action = .yes ∧ qualification check_77511b143c63_38 e = .yes :=
  review_iff check_77511b143c63_38 e
example : tests check_77511b143c63_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第四十二条（节选）　司法行政部门对违反行业规范的投诉事项，可以委托司法鉴定行业协会协助调查处理。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f750bbe7913a_42 : Rule :=
  ⟨"司法行政部门对违反行业规范的投诉事项，", "本分句依上下文确定的适用主体", "", "委托司法鉴定行业协会协助调查处理", .choice⟩
theorem rule_f750bbe7913a_42 (e : Evidence) :
    review check_f750bbe7913a_42 e = outcome check_f750bbe7913a_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_f750bbe7913a_42.context = .yes ∧ e.party check_f750bbe7913a_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f750bbe7913a_42.action = .yes ∧ qualification check_f750bbe7913a_42 e = .yes :=
  review_iff check_f750bbe7913a_42 e
example : tests check_f750bbe7913a_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第十九条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8238333422ae_19 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_8238333422ae_19 (e : Evidence) :
    review check_8238333422ae_19 e = outcome check_8238333422ae_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8238333422ae_19.context = .yes ∧ e.party check_8238333422ae_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8238333422ae_19.action = .yes ∧ qualification check_8238333422ae_19 e = .yes :=
  review_iff check_8238333422ae_19 e
example : tests check_8238333422ae_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第二十一条（节选）　乡、民族乡、镇的机关和所属单位一般参加所在居民委员会或者村民委员会划分选区，人口多的单位也可以单独划分选区。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8238333422ae_21 : Rule :=
  ⟨"乡、民族乡、镇的机关和所属单位一般参加所在居民委员会或者村民委员会划分选区，人口多的单位也", "本分句依上下文确定的适用主体", "", "单独划分选区", .choice⟩
theorem rule_8238333422ae_21 (e : Evidence) :
    review check_8238333422ae_21 e = outcome check_8238333422ae_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8238333422ae_21.context = .yes ∧ e.party check_8238333422ae_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8238333422ae_21.action = .yes ∧ qualification check_8238333422ae_21 e = .yes :=
  review_iff check_8238333422ae_21 e
example : tests check_8238333422ae_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第四十一条（节选）　选举人对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8238333422ae_41 : Rule :=
  ⟨"选举人对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_8238333422ae_41 (e : Evidence) :
    review check_8238333422ae_41 e = outcome check_8238333422ae_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_8238333422ae_41.context = .yes ∧ e.party check_8238333422ae_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8238333422ae_41.action = .yes ∧ qualification check_8238333422ae_41 e = .yes :=
  review_iff check_8238333422ae_41 e
example : tests check_8238333422ae_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第五十条（节选）　各级人民代表大会的代表，受选民和原选举单位的监督，选民或者选举单位，都有权罢免自己选出的代表。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8238333422ae_50 : Rule :=
  ⟨"各级人民代表大会的代表，受选民和原选举单位的监督，选民或者选举单位，都", "本分句依上下文确定的适用主体", "", "罢免自己选出的代表", .right⟩
theorem rule_8238333422ae_50 (e : Evidence) :
    review check_8238333422ae_50 e = outcome check_8238333422ae_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_8238333422ae_50.context = .yes ∧ e.party check_8238333422ae_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8238333422ae_50.action = .yes ∧ qualification check_8238333422ae_50 e = .yes :=
  review_iff check_8238333422ae_50 e
example : tests check_8238333422ae_50 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第二十一条（节选）　每一登记参加选举的居民在一次选举中只有一个投票权，登记参加选举的居民对候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3dc27f4d1066_21 : Rule :=
  ⟨"每一登记参加选举的居民在一次选举中只有一个投票权，登记参加选举的居民对候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_3dc27f4d1066_21 (e : Evidence) :
    review check_3dc27f4d1066_21 e = outcome check_3dc27f4d1066_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc27f4d1066_21.context = .yes ∧ e.party check_3dc27f4d1066_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc27f4d1066_21.action = .yes ∧ qualification check_3dc27f4d1066_21 e = .yes :=
  review_iff check_3dc27f4d1066_21 e
example : tests check_3dc27f4d1066_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第三十六条（节选）　信教公民可以在宗教活动场所内按照宗教的教规、教义进行宗教活动，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_761811f510b9_36 : Rule :=
  ⟨"本条适用范围与共同条件", "信教公民", "", "在宗教活动场所内按照宗教的教规、教义进行宗教活动", .choice⟩
theorem rule_761811f510b9_36 (e : Evidence) :
    review check_761811f510b9_36 e = outcome check_761811f510b9_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_761811f510b9_36.context = .yes ∧ e.party check_761811f510b9_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_761811f510b9_36.action = .yes ∧ qualification check_761811f510b9_36 e = .yes :=
  review_iff check_761811f510b9_36 e
example : tests check_761811f510b9_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第四十一条（节选）　任何组织或者个人不得参与或者支持违法宗教活动，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_761811f510b9_41 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织或者个人", "", "参与或者支持违法宗教活动", .ban⟩
theorem rule_761811f510b9_41 (e : Evidence) :
    review check_761811f510b9_41 e = outcome check_761811f510b9_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_761811f510b9_41.context = .yes ∧ e.party check_761811f510b9_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_761811f510b9_41.action = .yes ∧ qualification check_761811f510b9_41 e = .yes :=
  review_iff check_761811f510b9_41 e
example : tests check_761811f510b9_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第七条（节选）　代表参加本级人民代表大会表决，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_18ed021294cb_7 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_18ed021294cb_7 (e : Evidence) :
    review check_18ed021294cb_7 e = outcome check_18ed021294cb_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_18ed021294cb_7.context = .yes ∧ e.party check_18ed021294cb_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18ed021294cb_7.action = .yes ∧ qualification check_18ed021294cb_7 e = .yes :=
  review_iff check_18ed021294cb_7 e
example : tests check_18ed021294cb_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第三十五条（节选）　承包方之间可以自愿将承包土地入股发展农业合作生产，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f13257741bc5_35 : Rule :=
  ⟨"承包方之间", "本分句依上下文确定的适用主体", "自愿", "将承包土地入股发展农业合作生产", .choice⟩
theorem rule_f13257741bc5_35 (e : Evidence) :
    review check_f13257741bc5_35 e = outcome check_f13257741bc5_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13257741bc5_35.context = .yes ∧ e.party check_f13257741bc5_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13257741bc5_35.action = .yes ∧ qualification check_f13257741bc5_35 e = .yes :=
  review_iff check_f13257741bc5_35 e
example : tests check_f13257741bc5_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第三十八条（节选）　土地承包经营权流转时，发包方应当应承包方或者受让方要求提供协助，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f13257741bc5_38 : Rule :=
  ⟨"土地承包经营权流转时，发包方", "本分句依上下文确定的适用主体", "", "应承包方或者受让方要求提供协助", .duty⟩
theorem rule_f13257741bc5_38 (e : Evidence) :
    review check_f13257741bc5_38 e = outcome check_f13257741bc5_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13257741bc5_38.context = .yes ∧ e.party check_f13257741bc5_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13257741bc5_38.action = .yes ∧ qualification check_f13257741bc5_38 e = .yes :=
  review_iff check_f13257741bc5_38 e
example : tests check_f13257741bc5_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第三十九条（节选）　未达到土壤污染风险评估报告确定的风险管控、修复目标的建设用地地块，禁止开工建设任何与风险管控、修复无关的项目，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f81f171ae96c_39 : Rule :=
  ⟨"未达到土壤污染风险评估报告确定的风险管控、修复目标的建设用地地块，", "本分句依上下文确定的适用主体", "", "开工建设任何与风险管控、修复无关的项目", .ban⟩
theorem rule_f81f171ae96c_39 (e : Evidence) :
    review check_f81f171ae96c_39 e = outcome check_f81f171ae96c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_f81f171ae96c_39.context = .yes ∧ e.party check_f81f171ae96c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f81f171ae96c_39.action = .yes ∧ qualification check_f81f171ae96c_39 e = .yes :=
  review_iff check_f81f171ae96c_39 e
example : tests check_f81f171ae96c_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第二十五条（节选）　归侨、侨眷有权继承、接受境外亲友的遗产、遗赠或赠与，以及处分其境外财产，取得相应证明后有关部门应及时办理有关手续。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5efa481b26e_25 : Rule :=
  ⟨"归侨、侨眷", "本分句依上下文确定的适用主体", "", "继承、接受境外亲友的遗产、遗赠或赠与，以及处分其境外财产，取得相应证明后有关部门应及时办理有关手续", .right⟩
theorem rule_e5efa481b26e_25 (e : Evidence) :
    review check_e5efa481b26e_25 e = outcome check_e5efa481b26e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5efa481b26e_25.context = .yes ∧ e.party check_e5efa481b26e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5efa481b26e_25.action = .yes ∧ qualification check_e5efa481b26e_25 e = .yes :=
  review_iff check_e5efa481b26e_25 e
example : tests check_e5efa481b26e_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第十二条（节选）　任何组织和个人不得利用慈善捐赠违反法律规定宣传烟草制品，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60c3ae8f77e9_12 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "利用慈善捐赠违反法律规定宣传烟草制品", .ban⟩
theorem rule_60c3ae8f77e9_12 (e : Evidence) :
    review check_60c3ae8f77e9_12 e = outcome check_60c3ae8f77e9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_60c3ae8f77e9_12.context = .yes ∧ e.party check_60c3ae8f77e9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60c3ae8f77e9_12.action = .yes ∧ qualification check_60c3ae8f77e9_12 e = .yes :=
  review_iff check_60c3ae8f77e9_12 e
example : tests check_60c3ae8f77e9_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第二十条（节选）　金融机构应当在授信、贷款利率、信贷管理、风控管理、服务收费等方面平等对待民营经济组织，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3156a40e9e32_20 : Rule :=
  ⟨"本条适用范围与共同条件", "金融机构", "", "在授信、贷款利率、信贷管理、风控管理、服务收费等方面平等对待民营经济组织", .duty⟩
theorem rule_3156a40e9e32_20 (e : Evidence) :
    review check_3156a40e9e32_20 e = outcome check_3156a40e9e32_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3156a40e9e32_20.context = .yes ∧ e.party check_3156a40e9e32_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3156a40e9e32_20.action = .yes ∧ qualification check_3156a40e9e32_20 e = .yes :=
  review_iff check_3156a40e9e32_20 e
example : tests check_3156a40e9e32_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第二十五条（节选）　对因自然灾害或者其他不可抗力造成不符合质量标准或者食品安全指标的小麦和稻谷，为保护粮食生产者利益，省人民政府可以组织对小麦、稻谷实行保护性收购，有关费用从粮食风险基金中列支。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6af9ac4b316a_25 : Rule :=
  ⟨"对因自然灾害或者其他不可抗力造成不符合质量标准或者食品安全指标的小麦和稻谷，为保护粮食生产者利益", "省人民政府", "", "组织对小麦、稻谷实行保护性收购，有关费用从粮食风险基金中列支", .choice⟩
theorem rule_6af9ac4b316a_25 (e : Evidence) :
    review check_6af9ac4b316a_25 e = outcome check_6af9ac4b316a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6af9ac4b316a_25.context = .yes ∧ e.party check_6af9ac4b316a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6af9ac4b316a_25.action = .yes ∧ qualification check_6af9ac4b316a_25 e = .yes :=
  review_iff check_6af9ac4b316a_25 e
example : tests check_6af9ac4b316a_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第三十二条（节选）　审计机关对社会审计机构的审计业务质量进行监督检查，并可以向社会公告监督检查结果。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_21f3867fc71d_32 : Rule :=
  ⟨"审计机关对社会审计机构的审计业务质量进行监督检查，并", "本分句依上下文确定的适用主体", "", "向社会公告监督检查结果", .choice⟩
theorem rule_21f3867fc71d_32 (e : Evidence) :
    review check_21f3867fc71d_32 e = outcome check_21f3867fc71d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_21f3867fc71d_32.context = .yes ∧ e.party check_21f3867fc71d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21f3867fc71d_32.action = .yes ∧ qualification check_21f3867fc71d_32 e = .yes :=
  review_iff check_21f3867fc71d_32 e
example : tests check_21f3867fc71d_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第二十六条（节选）　任何组织或者个人在征兵过程中不得弄虚作假，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_57076d6f3e8a_26 : Rule :=
  ⟨"任何组织或者个人在征兵过程中", "本分句依上下文确定的适用主体", "", "弄虚作假", .ban⟩
theorem rule_57076d6f3e8a_26 (e : Evidence) :
    review check_57076d6f3e8a_26 e = outcome check_57076d6f3e8a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_57076d6f3e8a_26.context = .yes ∧ e.party check_57076d6f3e8a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57076d6f3e8a_26.action = .yes ∧ qualification check_57076d6f3e8a_26 e = .yes :=
  review_iff check_57076d6f3e8a_26 e
example : tests check_57076d6f3e8a_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第五十六条（节选）　违反前款规定发生旅游安全事故产生的救援费用，应当由旅游活动组织者及被救助人相应承担。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_950f5ebbbdd9_56 : Rule :=
  ⟨"违反前款规定发生旅游安全事故产生的救援费用，", "本分句依上下文确定的适用主体", "", "由旅游活动组织者及被救助人相应承担", .duty⟩
theorem rule_950f5ebbbdd9_56 (e : Evidence) :
    review check_950f5ebbbdd9_56 e = outcome check_950f5ebbbdd9_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_950f5ebbbdd9_56.context = .yes ∧ e.party check_950f5ebbbdd9_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_950f5ebbbdd9_56.action = .yes ∧ qualification check_950f5ebbbdd9_56 e = .yes :=
  review_iff check_950f5ebbbdd9_56 e
example : tests check_950f5ebbbdd9_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第二十一条（节选）　每一登记参加选举的村民在一次选举中只有一个投票权，登记参加选举的村民对候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c9e3feb27a86_21 : Rule :=
  ⟨"每一登记参加选举的村民在一次选举中只有一个投票权，登记参加选举的村民对候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_c9e3feb27a86_21 (e : Evidence) :
    review check_c9e3feb27a86_21 e = outcome check_c9e3feb27a86_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9e3feb27a86_21.context = .yes ∧ e.party check_c9e3feb27a86_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9e3feb27a86_21.action = .yes ∧ qualification check_c9e3feb27a86_21 e = .yes :=
  review_iff check_c9e3feb27a86_21 e
example : tests check_c9e3feb27a86_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第八条（节选）　经营特种行业的个体工商户，应当符合前款第一项和第二项规定的要求。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_87282fd196db_8 : Rule :=
  ⟨"经营特种行业的个体工商户，", "本分句依上下文确定的适用主体", "", "符合前款第一项和第二项规定的要求", .duty⟩
theorem rule_87282fd196db_8 (e : Evidence) :
    review check_87282fd196db_8 e = outcome check_87282fd196db_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_87282fd196db_8.context = .yes ∧ e.party check_87282fd196db_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87282fd196db_8.action = .yes ∧ qualification check_87282fd196db_8 e = .yes :=
  review_iff check_87282fd196db_8 e
example : tests check_87282fd196db_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第十五条（节选）　旅客应当遵守乘车秩序，讲究文明卫生，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_36842c2a0965_15 : Rule :=
  ⟨"旅客", "本分句依上下文确定的适用主体", "", "遵守乘车秩序，讲究文明卫生", .duty⟩
theorem rule_36842c2a0965_15 (e : Evidence) :
    review check_36842c2a0965_15 e = outcome check_36842c2a0965_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_36842c2a0965_15.context = .yes ∧ e.party check_36842c2a0965_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36842c2a0965_15.action = .yes ∧ qualification check_36842c2a0965_15 e = .yes :=
  review_iff check_36842c2a0965_15 e
example : tests check_36842c2a0965_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第十四条（节选）　食品生产经营者不得用非食品原料或者用回收食品作为原料生产食品，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc44524b33ec_14 : Rule :=
  ⟨"本条适用范围与共同条件", "食品生产经营者", "", "用非食品原料或者用回收食品作为原料生产食品", .ban⟩
theorem rule_fc44524b33ec_14 (e : Evidence) :
    review check_fc44524b33ec_14 e = outcome check_fc44524b33ec_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc44524b33ec_14.context = .yes ∧ e.party check_fc44524b33ec_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc44524b33ec_14.action = .yes ∧ qualification check_fc44524b33ec_14 e = .yes :=
  review_iff check_fc44524b33ec_14 e
example : tests check_fc44524b33ec_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第二十条（节选）　销售保健食品、特殊医学用途配方食品和婴幼儿配方食品等特殊食品的，应当设立专柜或者专区并在显著位置标示，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc44524b33ec_20 : Rule :=
  ⟨"销售保健食品、特殊医学用途配方食品和婴幼儿配方食品等特殊食品的，", "本分句依上下文确定的适用主体", "", "设立专柜或者专区并在显著位置标示", .duty⟩
theorem rule_fc44524b33ec_20 (e : Evidence) :
    review check_fc44524b33ec_20 e = outcome check_fc44524b33ec_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc44524b33ec_20.context = .yes ∧ e.party check_fc44524b33ec_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc44524b33ec_20.action = .yes ∧ qualification check_fc44524b33ec_20 e = .yes :=
  review_iff check_fc44524b33ec_20 e
example : tests check_fc44524b33ec_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第二十七条（节选）　县级人民政府食品安全监督管理部门应当按照国家和省有关规定，指导和监督前款规定的群体性聚餐活动，完善管理制度，加强宣传教育，告知举办者和承办者食品安全注意事项和相关责任，防范食品安全事故。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc44524b33ec_27 : Rule :=
  ⟨"本条适用范围与共同条件", "县级人民政府食品安全监督管理部门", "", "按照国家和省有关规定，指导和监督前款规定的群体性聚餐活动，完善管理制度，加强宣传教育，告知举办者和承办者食品安全注意事项和相关责任，防范食品安全事故", .duty⟩
theorem rule_fc44524b33ec_27 (e : Evidence) :
    review check_fc44524b33ec_27 e = outcome check_fc44524b33ec_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc44524b33ec_27.context = .yes ∧ e.party check_fc44524b33ec_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc44524b33ec_27.action = .yes ∧ qualification check_fc44524b33ec_27 e = .yes :=
  review_iff check_fc44524b33ec_27 e
example : tests check_fc44524b33ec_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
