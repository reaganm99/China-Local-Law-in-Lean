import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第二十条（节选）　给企业造成经济损失的,应当依法赔偿;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e36ff1fd41be_20 : Rule :=
  ⟨"给企业造成经济损失的,", "本分句依上下文确定的适用主体", "", "依法赔偿", .duty⟩
theorem rule_e36ff1fd41be_20 (e : Evidence) :
    review check_e36ff1fd41be_20 e = outcome check_e36ff1fd41be_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e36ff1fd41be_20.context = .yes ∧ e.party check_e36ff1fd41be_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e36ff1fd41be_20.action = .yes ∧ qualification check_e36ff1fd41be_20 e = .yes :=
  review_iff check_e36ff1fd41be_20 e
example : tests check_e36ff1fd41be_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文节选
第八条（节选）　检查人员对吸烟者作出行政处罚决定时，应当向当事人出示由市人民政府统一印制的执法身份证件，填写预定格式、编有号码的行政处罚决定书，当场交付当事人。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b2e6a5198328_8 : Rule :=
  ⟨"检查人员对吸烟者作出行政处罚决定时，", "本分句依上下文确定的适用主体", "", "向当事人出示由市人民政府统一印制的执法身份证件，填写预定格式、编有号码的行政处罚决定书，当场交付当事人", .duty⟩
theorem rule_b2e6a5198328_8 (e : Evidence) :
    review check_b2e6a5198328_8 e = outcome check_b2e6a5198328_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2e6a5198328_8.context = .yes ∧ e.party check_b2e6a5198328_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2e6a5198328_8.action = .yes ∧ qualification check_b2e6a5198328_8 e = .yes :=
  review_iff check_b2e6a5198328_8 e
example : tests check_b2e6a5198328_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文节选
第十条（节选）　罚款收入应当按照国家行政处罚的有关规定上交财政。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b2e6a5198328_10 : Rule :=
  ⟨"罚款收入", "本分句依上下文确定的适用主体", "", "按照国家行政处罚的有关规定上交财政", .duty⟩
theorem rule_b2e6a5198328_10 (e : Evidence) :
    review check_b2e6a5198328_10 e = outcome check_b2e6a5198328_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2e6a5198328_10.context = .yes ∧ e.party check_b2e6a5198328_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2e6a5198328_10.action = .yes ∧ qualification check_b2e6a5198328_10 e = .yes :=
  review_iff check_b2e6a5198328_10 e
example : tests check_b2e6a5198328_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第五十一条（节选）　未能及时消除、危及运营安全、情况较为紧急的，城市轨道交通经营单位可以先行处置，并及时报告有关部门依法处理。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_43b306a64e48_51 : Rule :=
  ⟨"未能及时消除、危及运营安全、情况较为紧急的", "城市轨道交通经营单位", "", "先行处置，并及时报告有关部门依法处理", .choice⟩
theorem rule_43b306a64e48_51 (e : Evidence) :
    review check_43b306a64e48_51 e = outcome check_43b306a64e48_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_43b306a64e48_51.context = .yes ∧ e.party check_43b306a64e48_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43b306a64e48_51.action = .yes ∧ qualification check_43b306a64e48_51 e = .yes :=
  review_iff check_43b306a64e48_51 e
example : tests check_43b306a64e48_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第四十七条（节选）　依照本条例实施处罚时，必须使用财政部门统一制发的罚款收据，罚款收入按规定上缴财政。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_85792f03d51e_47 : Rule :=
  ⟨"依照本条例实施处罚时，", "本分句依上下文确定的适用主体", "", "使用财政部门统一制发的罚款收据，罚款收入按规定上缴财政", .duty⟩
theorem rule_85792f03d51e_47 (e : Evidence) :
    review check_85792f03d51e_47 e = outcome check_85792f03d51e_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_85792f03d51e_47.context = .yes ∧ e.party check_85792f03d51e_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85792f03d51e_47.action = .yes ∧ qualification check_85792f03d51e_47 e = .yes :=
  review_iff check_85792f03d51e_47 e
example : tests check_85792f03d51e_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第二十三条（节选）　禁止投资、承包经营宗教活动场所或者大型露天宗教造像，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4ffb1ac4cf33_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "投资、承包经营宗教活动场所或者大型露天宗教造像", .ban⟩
theorem rule_4ffb1ac4cf33_23 (e : Evidence) :
    review check_4ffb1ac4cf33_23 e = outcome check_4ffb1ac4cf33_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ffb1ac4cf33_23.context = .yes ∧ e.party check_4ffb1ac4cf33_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ffb1ac4cf33_23.action = .yes ∧ qualification check_4ffb1ac4cf33_23 e = .yes :=
  review_iff check_4ffb1ac4cf33_23 e
example : tests check_4ffb1ac4cf33_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第十五条（节选）　不得建窑、取土、挖渠、开山、采石、凿井、开矿、毁林、开荒、深翻土地及从事其他危害文物安全的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6c4074b13540_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "建窑、取土、挖渠、开山、采石、凿井、开矿、毁林、开荒、深翻土地及从事其他危害文物安全的行为", .ban⟩
theorem rule_6c4074b13540_15 (e : Evidence) :
    review check_6c4074b13540_15 e = outcome check_6c4074b13540_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c4074b13540_15.context = .yes ∧ e.party check_6c4074b13540_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c4074b13540_15.action = .yes ∧ qualification check_6c4074b13540_15 e = .yes :=
  review_iff check_6c4074b13540_15 e
example : tests check_6c4074b13540_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第十六条（节选）　禁止向河道、湖泊、水库、渠道等抛洒垃圾、排放废水、污水和其他污染物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c2dd07cbd482_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向河道、湖泊、水库、渠道等抛洒垃圾、排放废水、污水和其他污染物", .ban⟩
theorem rule_c2dd07cbd482_16 (e : Evidence) :
    review check_c2dd07cbd482_16 e = outcome check_c2dd07cbd482_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2dd07cbd482_16.context = .yes ∧ e.party check_c2dd07cbd482_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2dd07cbd482_16.action = .yes ∧ qualification check_c2dd07cbd482_16 e = .yes :=
  review_iff check_c2dd07cbd482_16 e
example : tests check_c2dd07cbd482_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第十四条（节选）　独立科研开发机构自主创收全额留用，财政不予提留，主管部门不得向独立科研开发机构收取管理费。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a73b39daba73_14 : Rule :=
  ⟨"独立科研开发机构自主创收全额留用，财政不予提留", "主管部门", "", "向独立科研开发机构收取管理费", .ban⟩
theorem rule_a73b39daba73_14 (e : Evidence) :
    review check_a73b39daba73_14 e = outcome check_a73b39daba73_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a73b39daba73_14.context = .yes ∧ e.party check_a73b39daba73_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a73b39daba73_14.action = .yes ∧ qualification check_a73b39daba73_14 e = .yes :=
  review_iff check_a73b39daba73_14 e
example : tests check_a73b39daba73_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
