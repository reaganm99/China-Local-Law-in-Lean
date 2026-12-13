import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第十四条（节选）　代表对于确定的候选人，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7056a9596333_14 : Rule :=
  ⟨"代表对于确定的候选人，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_7056a9596333_14 (e : Evidence) :
    review check_7056a9596333_14 e = outcome check_7056a9596333_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7056a9596333_14.context = .yes ∧ e.party check_7056a9596333_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7056a9596333_14.action = .yes ∧ qualification check_7056a9596333_14 e = .yes :=
  review_iff check_7056a9596333_14 e
example : tests check_7056a9596333_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第二十一条（节选）　乡镇人民代表大会设主席，并可以设副主席一人至二人，主席、副主席由乡镇人民代表大会从代表中选出，任期同乡镇人民代表大会每届任期相同。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7056a9596333_21 : Rule :=
  ⟨"乡镇人民代表大会设主席，并", "本分句依上下文确定的适用主体", "", "设副主席一人至二人，主席、副主席由乡镇人民代表大会从代表中选出，任期同乡镇人民代表大会每届任期相同", .choice⟩
theorem rule_7056a9596333_21 (e : Evidence) :
    review check_7056a9596333_21 e = outcome check_7056a9596333_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7056a9596333_21.context = .yes ∧ e.party check_7056a9596333_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7056a9596333_21.action = .yes ∧ qualification check_7056a9596333_21 e = .yes :=
  review_iff check_7056a9596333_21 e
example : tests check_7056a9596333_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第二十二条（节选）　县级以上人民政府应当加强对农作物害虫、害兽的天敌的保护，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9daca2d18a89_22 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加强对农作物害虫、害兽的天敌的保护", .duty⟩
theorem rule_9daca2d18a89_22 (e : Evidence) :
    review check_9daca2d18a89_22 e = outcome check_9daca2d18a89_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9daca2d18a89_22.context = .yes ∧ e.party check_9daca2d18a89_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9daca2d18a89_22.action = .yes ∧ qualification check_9daca2d18a89_22 e = .yes :=
  review_iff check_9daca2d18a89_22 e
example : tests check_9daca2d18a89_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第十八条（节选）　农业灌溉水费、电费、排涝费等共同性生产费用，应当按照公示的收费标准和实际受益田亩面积向农民据实收取，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_56059db365a8_18 : Rule :=
  ⟨"农业灌溉水费、电费、排涝费等共同性生产费用，", "本分句依上下文确定的适用主体", "", "按照公示的收费标准和实际受益田亩面积向农民据实收取", .duty⟩
theorem rule_56059db365a8_18 (e : Evidence) :
    review check_56059db365a8_18 e = outcome check_56059db365a8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_56059db365a8_18.context = .yes ∧ e.party check_56059db365a8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56059db365a8_18.action = .yes ∧ qualification check_56059db365a8_18 e = .yes :=
  review_iff check_56059db365a8_18 e
example : tests check_56059db365a8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第三十一条（节选）　农业农村主管部门对违反本条例规定的有关部门、单位或者个人，有权向上级主管机关或者监察机关提出处理建议。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_56059db365a8_31 : Rule :=
  ⟨"农业农村主管部门对违反本条例规定的有关部门、单位或者个人，", "本分句依上下文确定的适用主体", "", "向上级主管机关或者监察机关提出处理建议", .right⟩
theorem rule_56059db365a8_31 (e : Evidence) :
    review check_56059db365a8_31 e = outcome check_56059db365a8_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_56059db365a8_31.context = .yes ∧ e.party check_56059db365a8_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56059db365a8_31.action = .yes ∧ qualification check_56059db365a8_31 e = .yes :=
  review_iff check_56059db365a8_31 e
example : tests check_56059db365a8_31 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第二十七条（节选）　行政执法部门对个体工商户、私营企业的执法检查，应当依法进行，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_68b5880eb965_27 : Rule :=
  ⟨"行政执法部门对个体工商户、私营企业的执法检查，", "本分句依上下文确定的适用主体", "", "依法进行", .duty⟩
theorem rule_68b5880eb965_27 (e : Evidence) :
    review check_68b5880eb965_27 e = outcome check_68b5880eb965_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_68b5880eb965_27.context = .yes ∧ e.party check_68b5880eb965_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68b5880eb965_27.action = .yes ∧ qualification check_68b5880eb965_27 e = .yes :=
  review_iff check_68b5880eb965_27 e
example : tests check_68b5880eb965_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第十二条（节选）　各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a29e12877af3_12 : Rule :=
  ⟨"各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_a29e12877af3_12 (e : Evidence) :
    review check_a29e12877af3_12 e = outcome check_a29e12877af3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29e12877af3_12.context = .yes ∧ e.party check_a29e12877af3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29e12877af3_12.action = .yes ∧ qualification check_a29e12877af3_12 e = .yes :=
  review_iff check_a29e12877af3_12 e
example : tests check_a29e12877af3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第四十一条（节选）　选举人对代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a29e12877af3_41 : Rule :=
  ⟨"选举人对代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_a29e12877af3_41 (e : Evidence) :
    review check_a29e12877af3_41 e = outcome check_a29e12877af3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29e12877af3_41.context = .yes ∧ e.party check_a29e12877af3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29e12877af3_41.action = .yes ∧ qualification check_a29e12877af3_41 e = .yes :=
  review_iff check_a29e12877af3_41 e
example : tests check_a29e12877af3_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第三十八条（节选）　实施城市更新过程中，对于保障居民基本生活需求、补齐城市短板而实施的市政基础设施、公共服务设施、公共安全设施等项目，可以在符合国家和省有关规定的前提下，优化核定其容积率。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_17ff11528cde_38 : Rule :=
  ⟨"实施城市更新过程中，对于保障居民基本生活需求、补齐城市短板而实施的市政基础设施、公共服务设施、公共安全设施等项目，", "本分句依上下文确定的适用主体", "", "在符合国家和省有关规定的前提下，优化核定其容积率", .choice⟩
theorem rule_17ff11528cde_38 (e : Evidence) :
    review check_17ff11528cde_38 e = outcome check_17ff11528cde_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_17ff11528cde_38.context = .yes ∧ e.party check_17ff11528cde_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17ff11528cde_38.action = .yes ∧ qualification check_17ff11528cde_38 e = .yes :=
  review_iff check_17ff11528cde_38 e
example : tests check_17ff11528cde_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第十七条（节选）　农业技术推广人员在依法开展农业技术推广工作中，有权了解农业技术推广、生产经营情况，提出建议；
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_87477599c5d5_17 : Rule :=
  ⟨"农业技术推广人员在依法开展农业技术推广工作中，", "本分句依上下文确定的适用主体", "", "了解农业技术推广、生产经营情况，提出建议", .right⟩
theorem rule_87477599c5d5_17 (e : Evidence) :
    review check_87477599c5d5_17 e = outcome check_87477599c5d5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_87477599c5d5_17.context = .yes ∧ e.party check_87477599c5d5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87477599c5d5_17.action = .yes ∧ qualification check_87477599c5d5_17 e = .yes :=
  review_iff check_87477599c5d5_17 e
example : tests check_87477599c5d5_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第二十七条（节选）　用于农业技术推广的资金，必须专款专用，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_87477599c5d5_27 : Rule :=
  ⟨"用于农业技术推广的资金，", "本分句依上下文确定的适用主体", "", "专款专用", .duty⟩
theorem rule_87477599c5d5_27 (e : Evidence) :
    review check_87477599c5d5_27 e = outcome check_87477599c5d5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_87477599c5d5_27.context = .yes ∧ e.party check_87477599c5d5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87477599c5d5_27.action = .yes ∧ qualification check_87477599c5d5_27 e = .yes :=
  review_iff check_87477599c5d5_27 e
example : tests check_87477599c5d5_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第七条（节选）　不宜采取家庭承包的荒山、荒沟、荒丘、荒滩等农村土地，可以采取招标、拍卖、公开协商等承包方式，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e091b4510f99_7 : Rule :=
  ⟨"不宜采取家庭承包的荒山、荒沟、荒丘、荒滩等农村土地，", "本分句依上下文确定的适用主体", "", "采取招标、拍卖、公开协商等承包方式", .choice⟩
theorem rule_e091b4510f99_7 (e : Evidence) :
    review check_e091b4510f99_7 e = outcome check_e091b4510f99_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e091b4510f99_7.context = .yes ∧ e.party check_e091b4510f99_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e091b4510f99_7.action = .yes ∧ qualification check_e091b4510f99_7 e = .yes :=
  review_iff check_e091b4510f99_7 e
example : tests check_e091b4510f99_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第三十六条（节选）　土地承包经营权互换、转让或者土地经营权转让流转时，承包方或者第三方要求发包方提供协助的，发包方应当提供协助，指导承包方进行土地承包经营权互换、转让或者土地经营权转让，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e091b4510f99_36 : Rule :=
  ⟨"土地承包经营权互换、转让或者土地经营权转让流转时，承包方或者第三方要求发包方提供协助的，发包方", "本分句依上下文确定的适用主体", "", "提供协助，指导承包方进行土地承包经营权互换、转让或者土地经营权转让", .duty⟩
theorem rule_e091b4510f99_36 (e : Evidence) :
    review check_e091b4510f99_36 e = outcome check_e091b4510f99_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e091b4510f99_36.context = .yes ∧ e.party check_e091b4510f99_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e091b4510f99_36.action = .yes ∧ qualification check_e091b4510f99_36 e = .yes :=
  review_iff check_e091b4510f99_36 e
example : tests check_e091b4510f99_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第十三条（节选）　选民对居民委员会成员正式候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd1eb8dfc463_13 : Rule :=
  ⟨"选民对居民委员会成员正式候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_cd1eb8dfc463_13 (e : Evidence) :
    review check_cd1eb8dfc463_13 e = outcome check_cd1eb8dfc463_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd1eb8dfc463_13.context = .yes ∧ e.party check_cd1eb8dfc463_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd1eb8dfc463_13.action = .yes ∧ qualification check_cd1eb8dfc463_13 e = .yes :=
  review_iff check_cd1eb8dfc463_13 e
example : tests check_cd1eb8dfc463_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第四十二条（节选）　工会对违反《中华人民共和国工会法》及本办法规定，侵犯工会合法权益或者职工劳动权益的单位和个人，有权提请人民政府或者有关部门予以处理；
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3d0fd4af6e80_42 : Rule :=
  ⟨"工会对违反《中华人民共和国工会法》及本办法规定，侵犯工会合法权益或者职工劳动权益的单位和个人，", "本分句依上下文确定的适用主体", "", "提请人民政府或者有关部门予以处理", .right⟩
theorem rule_3d0fd4af6e80_42 (e : Evidence) :
    review check_3d0fd4af6e80_42 e = outcome check_3d0fd4af6e80_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d0fd4af6e80_42.context = .yes ∧ e.party check_3d0fd4af6e80_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d0fd4af6e80_42.action = .yes ∧ qualification check_3d0fd4af6e80_42 e = .yes :=
  review_iff check_3d0fd4af6e80_42 e
example : tests check_3d0fd4af6e80_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第二十四条（节选）　归侨、侨眷职工离休、退休、退职、离职后，经批准出境定居的，其离休费、退休费、退职费、离职费或者养老保险金，由原单位或者社会保险经办机构按照国家有关规定支付，并可以兑换外汇汇出或者携带出境；
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4fac66943432_24 : Rule :=
  ⟨"归侨、侨眷职工离休、退休、退职、离职后，经批准出境定居的，其离休费、退休费、退职费、离职费或者养老保险金，由原单位或者社会保险经办机构按照国家有关规定支付，并", "本分句依上下文确定的适用主体", "", "兑换外汇汇出或者携带出境", .choice⟩
theorem rule_4fac66943432_24 (e : Evidence) :
    review check_4fac66943432_24 e = outcome check_4fac66943432_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fac66943432_24.context = .yes ∧ e.party check_4fac66943432_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fac66943432_24.action = .yes ∧ qualification check_4fac66943432_24 e = .yes :=
  review_iff check_4fac66943432_24 e
example : tests check_4fac66943432_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第十七条（节选）　对从城市到上述地区工作的中小学教师，当地县（市、区）人民政府还应当给予奖励性补贴。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_653be1cb680f_17 : Rule :=
  ⟨"对从城市到上述地区工作的中小学教师，当地县（市、区）人民政府还", "本分句依上下文确定的适用主体", "", "给予奖励性补贴", .duty⟩
theorem rule_653be1cb680f_17 (e : Evidence) :
    review check_653be1cb680f_17 e = outcome check_653be1cb680f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_653be1cb680f_17.context = .yes ∧ e.party check_653be1cb680f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_653be1cb680f_17.action = .yes ∧ qualification check_653be1cb680f_17 e = .yes :=
  review_iff check_653be1cb680f_17 e
example : tests check_653be1cb680f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第二十三条（节选）　禁止行政机关违反国家规定擅自设立煤炭供应的中间环节和额外加收费用。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_837e4969f6ce_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "行政机关违反国家规定擅自设立煤炭供应的中间环节和额外加收费用", .ban⟩
theorem rule_837e4969f6ce_23 (e : Evidence) :
    review check_837e4969f6ce_23 e = outcome check_837e4969f6ce_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_837e4969f6ce_23.context = .yes ∧ e.party check_837e4969f6ce_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_837e4969f6ce_23.action = .yes ∧ qualification check_837e4969f6ce_23 e = .yes :=
  review_iff check_837e4969f6ce_23 e
example : tests check_837e4969f6ce_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第二十七条（节选）　上级煤炭管理部门依法对下级煤炭管理部门的行政执法行为进行监督检查，有权纠正下级煤炭管理部门违法或者不当的行政行为。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_837e4969f6ce_27 : Rule :=
  ⟨"上级煤炭管理部门依法对下级煤炭管理部门的行政执法行为进行监督检查，", "本分句依上下文确定的适用主体", "", "纠正下级煤炭管理部门违法或者不当的行政行为", .right⟩
theorem rule_837e4969f6ce_27 (e : Evidence) :
    review check_837e4969f6ce_27 e = outcome check_837e4969f6ce_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_837e4969f6ce_27.context = .yes ∧ e.party check_837e4969f6ce_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_837e4969f6ce_27.action = .yes ∧ qualification check_837e4969f6ce_27 e = .yes :=
  review_iff check_837e4969f6ce_27 e
example : tests check_837e4969f6ce_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第二十八条（节选）　事故调查组有权向发生事故的矿山企业、有关部门或者人员了解事故的有关情况和索取有关资料，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff68e9000a86_28 : Rule :=
  ⟨"事故调查组", "本分句依上下文确定的适用主体", "", "向发生事故的矿山企业、有关部门或者人员了解事故的有关情况和索取有关资料", .right⟩
theorem rule_ff68e9000a86_28 (e : Evidence) :
    review check_ff68e9000a86_28 e = outcome check_ff68e9000a86_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff68e9000a86_28.context = .yes ∧ e.party check_ff68e9000a86_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff68e9000a86_28.action = .yes ∧ qualification check_ff68e9000a86_28 e = .yes :=
  review_iff check_ff68e9000a86_28 e
example : tests check_ff68e9000a86_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第六十二条（节选）　公安机关交通管理部门因调查交通事故的需要，可以查阅或者复制道路收费站、渡口和其他有关单位记载过往车辆信息的资料，以及车辆维修单位维修记录等与事故有关的证据材料，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_618dfc6ecd17_62 : Rule :=
  ⟨"公安机关交通管理部门因调查交通事故的需要，", "本分句依上下文确定的适用主体", "", "查阅或者复制道路收费站、渡口和其他有关单位记载过往车辆信息的资料，以及车辆维修单位维修记录等与事故有关的证据材料", .choice⟩
theorem rule_618dfc6ecd17_62 (e : Evidence) :
    review check_618dfc6ecd17_62 e = outcome check_618dfc6ecd17_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_62.context = .yes ∧ e.party check_618dfc6ecd17_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_62.action = .yes ∧ qualification check_618dfc6ecd17_62 e = .yes :=
  review_iff check_618dfc6ecd17_62 e
example : tests check_618dfc6ecd17_62 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第三十一条（节选）　遇有特殊情况，由双方在合同中商定，但必须确保建筑工程的质量和安全。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8d837087e819_31 : Rule :=
  ⟨"遇有特殊情况，由双方在合同中商定，但", "本分句依上下文确定的适用主体", "", "确保建筑工程的质量和安全", .duty⟩
theorem rule_8d837087e819_31 (e : Evidence) :
    review check_8d837087e819_31 e = outcome check_8d837087e819_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d837087e819_31.context = .yes ∧ e.party check_8d837087e819_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d837087e819_31.action = .yes ∧ qualification check_8d837087e819_31 e = .yes :=
  review_iff check_8d837087e819_31 e
example : tests check_8d837087e819_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第二十三条（节选）　禁止在电线杆、树木、住宅楼道上以及其他未经批准的场所书写、刻画、张贴户外广告。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c1007b3c4dc5_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在电线杆、树木、住宅楼道上以及其他未经批准的场所书写、刻画、张贴户外广告", .ban⟩
theorem rule_c1007b3c4dc5_23 (e : Evidence) :
    review check_c1007b3c4dc5_23 e = outcome check_c1007b3c4dc5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1007b3c4dc5_23.context = .yes ∧ e.party check_c1007b3c4dc5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1007b3c4dc5_23.action = .yes ∧ qualification check_c1007b3c4dc5_23 e = .yes :=
  review_iff check_c1007b3c4dc5_23 e
example : tests check_c1007b3c4dc5_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第七条（节选）　开展数据处理活动，应当遵守法律法规，尊重社会公德和伦理，遵守商业道德和职业道德，诚实守信，履行数据安全保护义务，承担社会责任，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bd71bb2d39e5_7 : Rule :=
  ⟨"开展数据处理活动，", "本分句依上下文确定的适用主体", "", "遵守法律法规，尊重社会公德和伦理，遵守商业道德和职业道德，诚实守信，履行数据安全保护义务，承担社会责任", .duty⟩
theorem rule_bd71bb2d39e5_7 (e : Evidence) :
    review check_bd71bb2d39e5_7 e = outcome check_bd71bb2d39e5_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd71bb2d39e5_7.context = .yes ∧ e.party check_bd71bb2d39e5_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd71bb2d39e5_7.action = .yes ∧ qualification check_bd71bb2d39e5_7 e = .yes :=
  review_iff check_bd71bb2d39e5_7 e
example : tests check_bd71bb2d39e5_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第二十八条（节选）　市场主体依法在使用、加工等数据处理活动中形成的财产权益受法律保护，并可以依法交易。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bd71bb2d39e5_28 : Rule :=
  ⟨"市场主体依法在使用、加工等数据处理活动中形成的财产权益受法律保护，并", "本分句依上下文确定的适用主体", "", "依法交易", .choice⟩
theorem rule_bd71bb2d39e5_28 (e : Evidence) :
    review check_bd71bb2d39e5_28 e = outcome check_bd71bb2d39e5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd71bb2d39e5_28.context = .yes ∧ e.party check_bd71bb2d39e5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd71bb2d39e5_28.action = .yes ∧ qualification check_bd71bb2d39e5_28 e = .yes :=
  review_iff check_bd71bb2d39e5_28 e
example : tests check_bd71bb2d39e5_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第十条（节选）　旅游者有权自主选择旅游经营者和服务方式、旅游产品和服务，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eaf6eb99cbef_10 : Rule :=
  ⟨"旅游者", "本分句依上下文确定的适用主体", "", "自主选择旅游经营者和服务方式、旅游产品和服务", .right⟩
theorem rule_eaf6eb99cbef_10 (e : Evidence) :
    review check_eaf6eb99cbef_10 e = outcome check_eaf6eb99cbef_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_eaf6eb99cbef_10.context = .yes ∧ e.party check_eaf6eb99cbef_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eaf6eb99cbef_10.action = .yes ∧ qualification check_eaf6eb99cbef_10 e = .yes :=
  review_iff check_eaf6eb99cbef_10 e
example : tests check_eaf6eb99cbef_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第二十八条（节选）　林业经营者应当配合除治，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bbfd0346473f_28 : Rule :=
  ⟨"本条适用范围与共同条件", "林业经营者", "", "配合除治", .duty⟩
theorem rule_bbfd0346473f_28 (e : Evidence) :
    review check_bbfd0346473f_28 e = outcome check_bbfd0346473f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbfd0346473f_28.context = .yes ∧ e.party check_bbfd0346473f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbfd0346473f_28.action = .yes ∧ qualification check_bbfd0346473f_28 e = .yes :=
  review_iff check_bbfd0346473f_28 e
example : tests check_bbfd0346473f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第四十一条（节选）　商品毛竹林，由生产经营者自主采伐，但不得超过核定的年采伐限额，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_793c1186639c_41 : Rule :=
  ⟨"商品毛竹林，由生产经营者自主采伐，但", "本分句依上下文确定的适用主体", "", "超过核定的年采伐限额", .ban⟩
theorem rule_793c1186639c_41 (e : Evidence) :
    review check_793c1186639c_41 e = outcome check_793c1186639c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_793c1186639c_41.context = .yes ∧ e.party check_793c1186639c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_793c1186639c_41.action = .yes ∧ qualification check_793c1186639c_41 e = .yes :=
  review_iff check_793c1186639c_41 e
example : tests check_793c1186639c_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第二十五条（节选）　从事前款第三项活动应当经武夷山国家公园管理机构同意，并依法办理审批手续。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48e7f3ed55fa_25 : Rule :=
  ⟨"本条适用范围与共同条件", "从事前款第三项活动", "", "经武夷山国家公园管理机构同意，并依法办理审批手续", .duty⟩
theorem rule_48e7f3ed55fa_25 (e : Evidence) :
    review check_48e7f3ed55fa_25 e = outcome check_48e7f3ed55fa_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e7f3ed55fa_25.context = .yes ∧ e.party check_48e7f3ed55fa_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e7f3ed55fa_25.action = .yes ∧ qualification check_48e7f3ed55fa_25 e = .yes :=
  review_iff check_48e7f3ed55fa_25 e
example : tests check_48e7f3ed55fa_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第十八条（节选）　民办学校应当建立和完善与受教育者的沟通联系机制，对受教育者的意见、建议和申诉，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f367c1328ca0_18 : Rule :=
  ⟨"本条适用范围与共同条件", "民办学校", "", "建立和完善与受教育者的沟通联系机制，对受教育者的意见、建议和申诉", .duty⟩
theorem rule_f367c1328ca0_18 (e : Evidence) :
    review check_f367c1328ca0_18 e = outcome check_f367c1328ca0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f367c1328ca0_18.context = .yes ∧ e.party check_f367c1328ca0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f367c1328ca0_18.action = .yes ∧ qualification check_f367c1328ca0_18 e = .yes :=
  review_iff check_f367c1328ca0_18 e
example : tests check_f367c1328ca0_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第二十五条（节选）　也可以参照本条例规定，直接委托涉案物品价格鉴证机构进行鉴证。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d005060d1f86_25 : Rule :=
  ⟨"也", "本分句依上下文确定的适用主体", "", "参照本条例规定，直接委托涉案物品价格鉴证机构进行鉴证", .choice⟩
theorem rule_d005060d1f86_25 (e : Evidence) :
    review check_d005060d1f86_25 e = outcome check_d005060d1f86_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d005060d1f86_25.context = .yes ∧ e.party check_d005060d1f86_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d005060d1f86_25.action = .yes ∧ qualification check_d005060d1f86_25 e = .yes :=
  review_iff check_d005060d1f86_25 e
example : tests check_d005060d1f86_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第二十三条（节选）　医疗卫生机构、学校、宾馆、住宅小区、旅游景区、交通场站、商场超市、粮食储备场所、食品生产经营场所、家畜家禽饲养场所、建筑工地、农（集）贸市场、废品收购站、垃圾转运站、市政管井、下水道等重点场所和设施的经营者或者管理者，应当完善病媒生物预防控制措施，指定人员或者委托第三方经常性开展病媒生物预防控制工作，将病媒生物密度控制在国家规定标准范围内。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_980be898e706_23 : Rule :=
  ⟨"医疗卫生机构、学校、宾馆、住宅小区、旅游景区、交通场站、商场超市、粮食储备场所、食品生产经营场所、家畜家禽饲养场所、建筑工地、农（集）贸市场、废品收购站、垃圾转运站、市政管井、下水道等重点场所和设施的经营者或者管理者，", "本分句依上下文确定的适用主体", "", "完善病媒生物预防控制措施，指定人员或者委托第三方经常性开展病媒生物预防控制工作，将病媒生物密度控制在国家规定标准范围内", .duty⟩
theorem rule_980be898e706_23 (e : Evidence) :
    review check_980be898e706_23 e = outcome check_980be898e706_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_980be898e706_23.context = .yes ∧ e.party check_980be898e706_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_980be898e706_23.action = .yes ∧ qualification check_980be898e706_23 e = .yes :=
  review_iff check_980be898e706_23 e
example : tests check_980be898e706_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第三十五条（节选）　各级人民政府以及有关部门应当保障前款规定的优待措施到位。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4cf6228e3d8f_35 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府以及有关部门", "", "保障前款规定的优待措施到位", .duty⟩
theorem rule_4cf6228e3d8f_35 (e : Evidence) :
    review check_4cf6228e3d8f_35 e = outcome check_4cf6228e3d8f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cf6228e3d8f_35.context = .yes ∧ e.party check_4cf6228e3d8f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cf6228e3d8f_35.action = .yes ∧ qualification check_4cf6228e3d8f_35 e = .yes :=
  review_iff check_4cf6228e3d8f_35 e
example : tests check_4cf6228e3d8f_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第二十八条（节选）　乡镇人民政府、街道办事处和各类园区、风景名胜区管理委员会应当加强对本辖区的日常巡查，发现涉毒违法犯罪线索及时向公安机关报告。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7b1b9dea823_28 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处和各类园区、风景名胜区管理委员会", "", "加强对本辖区的日常巡查，发现涉毒违法犯罪线索及时向公安机关报告", .duty⟩
theorem rule_e7b1b9dea823_28 (e : Evidence) :
    review check_e7b1b9dea823_28 e = outcome check_e7b1b9dea823_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7b1b9dea823_28.context = .yes ∧ e.party check_e7b1b9dea823_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7b1b9dea823_28.action = .yes ∧ qualification check_e7b1b9dea823_28 e = .yes :=
  review_iff check_e7b1b9dea823_28 e
example : tests check_e7b1b9dea823_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第四十五条（节选）　自愿接受强制隔离戒毒的吸毒人员应当与强制隔离戒毒人员分开管理。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7b1b9dea823_45 : Rule :=
  ⟨"本条适用范围与共同条件", "自愿接受强制隔离戒毒的吸毒人员", "", "与强制隔离戒毒人员分开管理", .duty⟩
theorem rule_e7b1b9dea823_45 (e : Evidence) :
    review check_e7b1b9dea823_45 e = outcome check_e7b1b9dea823_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7b1b9dea823_45.context = .yes ∧ e.party check_e7b1b9dea823_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7b1b9dea823_45.action = .yes ∧ qualification check_e7b1b9dea823_45 e = .yes :=
  review_iff check_e7b1b9dea823_45 e
example : tests check_e7b1b9dea823_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第五十七条（节选）　县级以上人民政府根据戒毒工作的需要，可以单独或者依托强制隔离戒毒场所开办戒毒康复场所。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7b1b9dea823_57 : Rule :=
  ⟨"县级以上人民政府根据戒毒工作的需要，", "本分句依上下文确定的适用主体", "", "单独或者依托强制隔离戒毒场所开办戒毒康复场所", .choice⟩
theorem rule_e7b1b9dea823_57 (e : Evidence) :
    review check_e7b1b9dea823_57 e = outcome check_e7b1b9dea823_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7b1b9dea823_57.context = .yes ∧ e.party check_e7b1b9dea823_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7b1b9dea823_57.action = .yes ∧ qualification check_e7b1b9dea823_57 e = .yes :=
  review_iff check_e7b1b9dea823_57 e
example : tests check_e7b1b9dea823_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第三十四条（节选）　科普工作者的科普成果纳入政府科学技术成果登记和奖励范围，并可以作为相应专业技术职务资格评审和工作业绩考核的依据。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3e9b7ef3c1a1_34 : Rule :=
  ⟨"科普工作者的科普成果纳入政府科学技术成果登记和奖励范围，并", "本分句依上下文确定的适用主体", "", "作为相应专业技术职务资格评审和工作业绩考核的依据", .choice⟩
theorem rule_3e9b7ef3c1a1_34 (e : Evidence) :
    review check_3e9b7ef3c1a1_34 e = outcome check_3e9b7ef3c1a1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e9b7ef3c1a1_34.context = .yes ∧ e.party check_3e9b7ef3c1a1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e9b7ef3c1a1_34.action = .yes ∧ qualification check_3e9b7ef3c1a1_34 e = .yes :=
  review_iff check_3e9b7ef3c1a1_34 e
example : tests check_3e9b7ef3c1a1_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第六条（节选）　税务机关和有关部门、单位及其工作人员在获取、使用、保管、共享涉税涉费信息和资料过程中，对涉及的国家秘密、商业秘密、工作秘密、个人隐私、个人信息依法负有保密义务，不得泄露或者用于履行法定职责之外的用途。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_10edd4804f41_6 : Rule :=
  ⟨"税务机关和有关部门、单位及其工作人员在获取、使用、保管、共享涉税涉费信息和资料过程中，对涉及的国家秘密、商业秘密、工作秘密、个人隐私、个人信息依法负有保密义务，", "本分句依上下文确定的适用主体", "", "泄露或者用于履行法定职责之外的用途", .ban⟩
theorem rule_10edd4804f41_6 (e : Evidence) :
    review check_10edd4804f41_6 e = outcome check_10edd4804f41_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_10edd4804f41_6.context = .yes ∧ e.party check_10edd4804f41_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10edd4804f41_6.action = .yes ∧ qualification check_10edd4804f41_6 e = .yes :=
  review_iff check_10edd4804f41_6 e
example : tests check_10edd4804f41_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第十七条（节选）　税务机关及其工作人员不得强制或者变相强制纳税人、缴费人接受涉税专业服务或者指定涉税专业服务机构，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_10edd4804f41_17 : Rule :=
  ⟨"本条适用范围与共同条件", "税务机关及其工作人员", "", "强制或者变相强制纳税人、缴费人接受涉税专业服务或者指定涉税专业服务机构", .ban⟩
theorem rule_10edd4804f41_17 (e : Evidence) :
    review check_10edd4804f41_17 e = outcome check_10edd4804f41_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_10edd4804f41_17.context = .yes ∧ e.party check_10edd4804f41_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10edd4804f41_17.action = .yes ∧ qualification check_10edd4804f41_17 e = .yes :=
  review_iff check_10edd4804f41_17 e
example : tests check_10edd4804f41_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第十五条（节选）　捐献执行人由捐献人生前指定的具有完全民事行为能力的近亲属或者在工作上、生活上有密切关系的其他有完全民事行为能力的自然人担任，也可以指定其生前所在单位、居住地的居（村）民委员会、社会福利机构等担任。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_81daaf1c6ef2_15 : Rule :=
  ⟨"捐献执行人由捐献人生前指定的具有完全民事行为能力的近亲属或者在工作上、生活上有密切关系的其他有完全民事行为能力的自然人担任，也", "本分句依上下文确定的适用主体", "", "指定其生前所在单位、居住地的居（村）民委员会、社会福利机构等担任", .choice⟩
theorem rule_81daaf1c6ef2_15 (e : Evidence) :
    review check_81daaf1c6ef2_15 e = outcome check_81daaf1c6ef2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_81daaf1c6ef2_15.context = .yes ∧ e.party check_81daaf1c6ef2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81daaf1c6ef2_15.action = .yes ∧ qualification check_81daaf1c6ef2_15 e = .yes :=
  review_iff check_81daaf1c6ef2_15 e
example : tests check_81daaf1c6ef2_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第二十八条（节选）　任何组织或者个人对违反本条例规定的行为，有权向县级以上人民政府卫生主管部门和其他有关部门举报，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_81daaf1c6ef2_28 : Rule :=
  ⟨"任何组织或者个人对违反本条例规定的行为，", "本分句依上下文确定的适用主体", "", "向县级以上人民政府卫生主管部门和其他有关部门举报", .right⟩
theorem rule_81daaf1c6ef2_28 (e : Evidence) :
    review check_81daaf1c6ef2_28 e = outcome check_81daaf1c6ef2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_81daaf1c6ef2_28.context = .yes ∧ e.party check_81daaf1c6ef2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81daaf1c6ef2_28.action = .yes ∧ qualification check_81daaf1c6ef2_28 e = .yes :=
  review_iff check_81daaf1c6ef2_28 e
example : tests check_81daaf1c6ef2_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
