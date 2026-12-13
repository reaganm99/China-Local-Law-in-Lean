import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第五十七条（节选）　自贸试验区可以探索个体经济组织聘用外籍人员。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c0adb6b0108b_57 : Rule :=
  ⟨"自贸试验区", "本分句依上下文确定的适用主体", "", "探索个体经济组织聘用外籍人员", .choice⟩
theorem rule_c0adb6b0108b_57 (e : Evidence) :
    review check_c0adb6b0108b_57 e = outcome check_c0adb6b0108b_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0adb6b0108b_57.context = .yes ∧ e.party check_c0adb6b0108b_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0adb6b0108b_57.action = .yes ∧ qualification check_c0adb6b0108b_57 e = .yes :=
  review_iff check_c0adb6b0108b_57 e
example : tests check_c0adb6b0108b_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第六十七条（节选）　自治区各类园区出台的优惠政策和推出的改革创新措施，自贸试验区可以自动适用。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c0adb6b0108b_67 : Rule :=
  ⟨"自治区各类园区出台的优惠政策和推出的改革创新措施，自贸试验区", "本分句依上下文确定的适用主体", "", "自动适用", .choice⟩
theorem rule_c0adb6b0108b_67 (e : Evidence) :
    review check_c0adb6b0108b_67 e = outcome check_c0adb6b0108b_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0adb6b0108b_67.context = .yes ∧ e.party check_c0adb6b0108b_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0adb6b0108b_67.action = .yes ∧ qualification check_c0adb6b0108b_67 e = .yes :=
  review_iff check_c0adb6b0108b_67 e
example : tests check_c0adb6b0108b_67 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第四十五条（节选）　代表对于确定的候选人，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b0c84ee8f95e_45 : Rule :=
  ⟨"代表对于确定的候选人，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_b0c84ee8f95e_45 (e : Evidence) :
    review check_b0c84ee8f95e_45 e = outcome check_b0c84ee8f95e_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0c84ee8f95e_45.context = .yes ∧ e.party check_b0c84ee8f95e_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0c84ee8f95e_45.action = .yes ∧ qualification check_b0c84ee8f95e_45 e = .yes :=
  review_iff check_b0c84ee8f95e_45 e
example : tests check_b0c84ee8f95e_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第七条（节选）　受理举报机关及其工作人员，必须对举报人的姓名和举报内容严格保密，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_971a5fdc17ba_7 : Rule :=
  ⟨"受理举报机关及其工作人员，", "本分句依上下文确定的适用主体", "", "对举报人的姓名和举报内容严格保密", .duty⟩
theorem rule_971a5fdc17ba_7 (e : Evidence) :
    review check_971a5fdc17ba_7 e = outcome check_971a5fdc17ba_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_971a5fdc17ba_7.context = .yes ∧ e.party check_971a5fdc17ba_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_971a5fdc17ba_7.action = .yes ∧ qualification check_971a5fdc17ba_7 e = .yes :=
  review_iff check_971a5fdc17ba_7 e
example : tests check_971a5fdc17ba_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第五条（节选）　农机监理机构办理农业机械登记，核发牌证，进行安全技术检验，对驾驶人考试、发证，进行安全生产检查，处理违法行为，应当依法行政。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_db16ac8789e5_5 : Rule :=
  ⟨"农机监理机构办理农业机械登记，核发牌证，进行安全技术检验，对驾驶人考试、发证，进行安全生产检查，处理违法行为，", "本分句依上下文确定的适用主体", "", "依法行政", .duty⟩
theorem rule_db16ac8789e5_5 (e : Evidence) :
    review check_db16ac8789e5_5 e = outcome check_db16ac8789e5_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_db16ac8789e5_5.context = .yes ∧ e.party check_db16ac8789e5_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db16ac8789e5_5.action = .yes ∧ qualification check_db16ac8789e5_5 e = .yes :=
  review_iff check_db16ac8789e5_5 e
example : tests check_db16ac8789e5_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第十三条（节选）　未领取号牌、行驶证和安全技术检验合格标志的新购置的拖拉机，需要行驶的，拖拉机所有人应当向其住所地或者购买地的农机监理机构申领临时号牌，并按有关规定行驶。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_db16ac8789e5_13 : Rule :=
  ⟨"未领取号牌、行驶证和安全技术检验合格标志的新购置的拖拉机，需要行驶的", "拖拉机所有人", "", "向其住所地或者购买地的农机监理机构申领临时号牌，并按有关规定行驶", .duty⟩
theorem rule_db16ac8789e5_13 (e : Evidence) :
    review check_db16ac8789e5_13 e = outcome check_db16ac8789e5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_db16ac8789e5_13.context = .yes ∧ e.party check_db16ac8789e5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db16ac8789e5_13.action = .yes ∧ qualification check_db16ac8789e5_13 e = .yes :=
  review_iff check_db16ac8789e5_13 e
example : tests check_db16ac8789e5_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第十一条（节选）　发包方有权依照承包合同的约定收取承包金，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3b4bc875ad85_11 : Rule :=
  ⟨"发包方", "本分句依上下文确定的适用主体", "", "依照承包合同的约定收取承包金", .right⟩
theorem rule_3b4bc875ad85_11 (e : Evidence) :
    review check_3b4bc875ad85_11 e = outcome check_3b4bc875ad85_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b4bc875ad85_11.context = .yes ∧ e.party check_3b4bc875ad85_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b4bc875ad85_11.action = .yes ∧ qualification check_3b4bc875ad85_11 e = .yes :=
  review_iff check_3b4bc875ad85_11 e
example : tests check_3b4bc875ad85_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第四十一条（节选）　依法取得营业执照或者登记证书的用人单位分支机构与劳动者发生劳动争议的，以该分支机构为当事人，并可以根据案件处理需要，以该用人单位为共同当事人。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee0877faad2f_41 : Rule :=
  ⟨"依法取得营业执照或者登记证书的用人单位分支机构与劳动者发生劳动争议的，以该分支机构为当事人，并", "本分句依上下文确定的适用主体", "", "根据案件处理需要，以该用人单位为共同当事人", .choice⟩
theorem rule_ee0877faad2f_41 (e : Evidence) :
    review check_ee0877faad2f_41 e = outcome check_ee0877faad2f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0877faad2f_41.context = .yes ∧ e.party check_ee0877faad2f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0877faad2f_41.action = .yes ∧ qualification check_ee0877faad2f_41 e = .yes :=
  review_iff check_ee0877faad2f_41 e
example : tests check_ee0877faad2f_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第十九条（节选）　未成年人的父母或者其他监护人应当依法履行监护和教育职责，树立正确的家庭教育观，营造良好家庭环境，保护未成年人身心健康，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4857007dc93b_19 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "依法", "履行监护和教育职责，树立正确的家庭教育观，营造良好家庭环境，保护未成年人身心健康", .duty⟩
theorem rule_4857007dc93b_19 (e : Evidence) :
    review check_4857007dc93b_19 e = outcome check_4857007dc93b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4857007dc93b_19.context = .yes ∧ e.party check_4857007dc93b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4857007dc93b_19.action = .yes ∧ qualification check_4857007dc93b_19 e = .yes :=
  review_iff check_4857007dc93b_19 e
example : tests check_4857007dc93b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第二十三条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d618a471594d_23 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_d618a471594d_23 (e : Evidence) :
    review check_d618a471594d_23 e = outcome check_d618a471594d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_23.context = .yes ∧ e.party check_d618a471594d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_23.action = .yes ∧ qualification check_d618a471594d_23 e = .yes :=
  review_iff check_d618a471594d_23 e
example : tests check_d618a471594d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第三十六条（节选）　政务部门、公共服务组织对通过共享获取的公共数据，应当用于本单位履行法定职责或者提供公共服务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78b8edc354ce_36 : Rule :=
  ⟨"政务部门、公共服务组织对通过共享获取的公共数据，", "本分句依上下文确定的适用主体", "", "用于本单位履行法定职责或者提供公共服务", .duty⟩
theorem rule_78b8edc354ce_36 (e : Evidence) :
    review check_78b8edc354ce_36 e = outcome check_78b8edc354ce_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_78b8edc354ce_36.context = .yes ∧ e.party check_78b8edc354ce_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78b8edc354ce_36.action = .yes ∧ qualification check_78b8edc354ce_36 e = .yes :=
  review_iff check_78b8edc354ce_36 e
example : tests check_78b8edc354ce_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第三十六条（节选）　生产经营单位应当按照国家和自治区规定安全使用建筑物，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5a84430c13b4_36 : Rule :=
  ⟨"本条适用范围与共同条件", "生产经营单位", "", "按照国家和自治区规定安全使用建筑物", .duty⟩
theorem rule_5a84430c13b4_36 (e : Evidence) :
    review check_5a84430c13b4_36 e = outcome check_5a84430c13b4_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a84430c13b4_36.context = .yes ∧ e.party check_5a84430c13b4_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a84430c13b4_36.action = .yes ∧ qualification check_5a84430c13b4_36 e = .yes :=
  review_iff check_5a84430c13b4_36 e
example : tests check_5a84430c13b4_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第十一条（节选）　禁止向农业生产经营组织和农业劳动者推广未经过在推广地区进行试验、示范证明具有先进性、实用性的农业技术。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6397d64f1279_11 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向农业生产经营组织和农业劳动者推广未经过在推广地区进行试验、示范证明具有先进性、实用性的农业技术", .ban⟩
theorem rule_6397d64f1279_11 (e : Evidence) :
    review check_6397d64f1279_11 e = outcome check_6397d64f1279_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6397d64f1279_11.context = .yes ∧ e.party check_6397d64f1279_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6397d64f1279_11.action = .yes ∧ qualification check_6397d64f1279_11 e = .yes :=
  review_iff check_6397d64f1279_11 e
example : tests check_6397d64f1279_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第二十一条（节选）　对违反《中华人民共和国国家通用语言文字法》和本办法规定的行为，公民可以向当地管理语言文字工作的部门或者其他有关部门提出意见和建议。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_598f5d1b749b_21 : Rule :=
  ⟨"对违反《中华人民共和国国家通用语言文字法》和本办法规定的行为", "公民", "", "向当地管理语言文字工作的部门或者其他有关部门提出意见和建议", .choice⟩
theorem rule_598f5d1b749b_21 (e : Evidence) :
    review check_598f5d1b749b_21 e = outcome check_598f5d1b749b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_598f5d1b749b_21.context = .yes ∧ e.party check_598f5d1b749b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_598f5d1b749b_21.action = .yes ∧ qualification check_598f5d1b749b_21 e = .yes :=
  review_iff check_598f5d1b749b_21 e
example : tests check_598f5d1b749b_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第六条（节选）　居民委员会根据居民居住状况，按照便于居民自治，有利于基层治理的原则，一般在一千户至三千户的范围内设立，也可以根据实际需要，在适当范围内设立。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f322ead241b9_6 : Rule :=
  ⟨"居民委员会根据居民居住状况，按照便于居民自治，有利于基层治理的原则，一般在一千户至三千户的范围内设立，也", "本分句依上下文确定的适用主体", "", "根据实际需要，在适当范围内设立", .choice⟩
theorem rule_f322ead241b9_6 (e : Evidence) :
    review check_f322ead241b9_6 e = outcome check_f322ead241b9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f322ead241b9_6.context = .yes ∧ e.party check_f322ead241b9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f322ead241b9_6.action = .yes ∧ qualification check_f322ead241b9_6 e = .yes :=
  review_iff check_f322ead241b9_6 e
example : tests check_f322ead241b9_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第四十二条（节选）　投资者应当合法经营，诚实守信，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_589507efeda6_42 : Rule :=
  ⟨"投资者", "本分句依上下文确定的适用主体", "", "合法经营，诚实守信", .duty⟩
theorem rule_589507efeda6_42 (e : Evidence) :
    review check_589507efeda6_42 e = outcome check_589507efeda6_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_589507efeda6_42.context = .yes ∧ e.party check_589507efeda6_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_589507efeda6_42.action = .yes ∧ qualification check_589507efeda6_42 e = .yes :=
  review_iff check_589507efeda6_42 e
example : tests check_589507efeda6_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第二十七条（节选）　无居民海岛使用权可以通过转让、抵押、出租、继承、赠与等方式流转，并向原不动产登记机构办理变更、抵押等相关登记手续，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_33235bf33820_27 : Rule :=
  ⟨"无居民海岛使用权", "本分句依上下文确定的适用主体", "", "通过转让、抵押、出租、继承、赠与等方式流转，并向原不动产登记机构办理变更、抵押等相关登记手续", .choice⟩
theorem rule_33235bf33820_27 (e : Evidence) :
    review check_33235bf33820_27 e = outcome check_33235bf33820_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_33235bf33820_27.context = .yes ∧ e.party check_33235bf33820_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33235bf33820_27.action = .yes ∧ qualification check_33235bf33820_27 e = .yes :=
  review_iff check_33235bf33820_27 e
example : tests check_33235bf33820_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第二十一条（节选）　登记参加选举的村民填写选票时，对候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_94fa0fd9c1e6_21 : Rule :=
  ⟨"登记参加选举的村民填写选票时，对候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_94fa0fd9c1e6_21 (e : Evidence) :
    review check_94fa0fd9c1e6_21 e = outcome check_94fa0fd9c1e6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_94fa0fd9c1e6_21.context = .yes ∧ e.party check_94fa0fd9c1e6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94fa0fd9c1e6_21.action = .yes ∧ qualification check_94fa0fd9c1e6_21 e = .yes :=
  review_iff check_94fa0fd9c1e6_21 e
example : tests check_94fa0fd9c1e6_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第十二条（节选）　其他组织或者个人不得以任何方式向社会发布公众气象预报、灾害性天气警报及气象情报。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9444dac13ef7_12 : Rule :=
  ⟨"本条适用范围与共同条件", "其他组织或者个人", "", "以任何方式向社会发布公众气象预报、灾害性天气警报及气象情报", .ban⟩
theorem rule_9444dac13ef7_12 (e : Evidence) :
    review check_9444dac13ef7_12 e = outcome check_9444dac13ef7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9444dac13ef7_12.context = .yes ∧ e.party check_9444dac13ef7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9444dac13ef7_12.action = .yes ∧ qualification check_9444dac13ef7_12 e = .yes :=
  review_iff check_9444dac13ef7_12 e
example : tests check_9444dac13ef7_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第二十六条（节选）　从事采砂的单位和个人应当予以配合，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef0837f3a3ad_26 : Rule :=
  ⟨"本条适用范围与共同条件", "从事采砂的单位和个人", "", "予以配合", .duty⟩
theorem rule_ef0837f3a3ad_26 (e : Evidence) :
    review check_ef0837f3a3ad_26 e = outcome check_ef0837f3a3ad_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef0837f3a3ad_26.context = .yes ∧ e.party check_ef0837f3a3ad_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef0837f3a3ad_26.action = .yes ∧ qualification check_ef0837f3a3ad_26 e = .yes :=
  review_iff check_ef0837f3a3ad_26 e
example : tests check_ef0837f3a3ad_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第四十二条（节选）　县级以上人民政府水行政主管部门依照本条例规定扣押违法采砂机具，应当依法作出处理决定;
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef0837f3a3ad_42 : Rule :=
  ⟨"县级以上人民政府水行政主管部门依照本条例规定扣押违法采砂机具，", "本分句依上下文确定的适用主体", "依法", "作出处理决定", .duty⟩
theorem rule_ef0837f3a3ad_42 (e : Evidence) :
    review check_ef0837f3a3ad_42 e = outcome check_ef0837f3a3ad_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef0837f3a3ad_42.context = .yes ∧ e.party check_ef0837f3a3ad_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef0837f3a3ad_42.action = .yes ∧ qualification check_ef0837f3a3ad_42 e = .yes :=
  review_iff check_ef0837f3a3ad_42 e
example : tests check_ef0837f3a3ad_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第十八条（节选）　也可以采用网络、邮寄等方式申请。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0418f6275e43_18 : Rule :=
  ⟨"也", "本分句依上下文确定的适用主体", "", "采用网络、邮寄等方式申请", .choice⟩
theorem rule_0418f6275e43_18 (e : Evidence) :
    review check_0418f6275e43_18 e = outcome check_0418f6275e43_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0418f6275e43_18.context = .yes ∧ e.party check_0418f6275e43_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0418f6275e43_18.action = .yes ∧ qualification check_0418f6275e43_18 e = .yes :=
  review_iff check_0418f6275e43_18 e
example : tests check_0418f6275e43_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第十六条（节选）　商品交易市场的经营管理者、展销会举办者和柜台、场地的出租者，应当核验场内经营者、承租者的营业执照、许可证等资料，保存复印件，在交易场所的显著位置设立公示牌，公示场内经营者、承租者的名称（姓名）、经营（租赁）期限、经营项目、监督机构的地址、联系方式等事项，并如实向查询场内经营者、承租者情况的消费者提供上述信息。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_806d2f66e240_16 : Rule :=
  ⟨"商品交易市场的经营管理者、展销会举办者和柜台、场地的出租者，", "本分句依上下文确定的适用主体", "", "核验场内经营者、承租者的营业执照、许可证等资料，保存复印件，在交易场所的显著位置设立公示牌，公示场内经营者、承租者的名称（姓名）、经营（租赁）期限、经营项目、监督机构的地址、联系方式等事项，并如实向查询场内经营者、承租者情况的消费者提供上述信息", .duty⟩
theorem rule_806d2f66e240_16 (e : Evidence) :
    review check_806d2f66e240_16 e = outcome check_806d2f66e240_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_16.context = .yes ∧ e.party check_806d2f66e240_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_16.action = .yes ∧ qualification check_806d2f66e240_16 e = .yes :=
  review_iff check_806d2f66e240_16 e
example : tests check_806d2f66e240_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第十条（节选）　公民、法人和其他组织有保护湿地资源的义务，有权对破坏、非法侵占湿地资源的行为进行检举或者控告。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_36065208b626_10 : Rule :=
  ⟨"公民、法人和其他组织有保护湿地资源的义务，", "本分句依上下文确定的适用主体", "", "对破坏、非法侵占湿地资源的行为进行检举或者控告", .right⟩
theorem rule_36065208b626_10 (e : Evidence) :
    review check_36065208b626_10 e = outcome check_36065208b626_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_36065208b626_10.context = .yes ∧ e.party check_36065208b626_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36065208b626_10.action = .yes ∧ qualification check_36065208b626_10 e = .yes :=
  review_iff check_36065208b626_10 e
example : tests check_36065208b626_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第五十条（节选）　食品生产、加工、销售、仓储和餐饮服务等生产经营者应当配备相应设施设备，采取措施消除病媒生物及其孳生条件，将病媒生物密度控制在国家规定标准范围内。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ffdad61ffdf1_50 : Rule :=
  ⟨"本条适用范围与共同条件", "食品生产、加工、销售、仓储和餐饮服务等生产经营者", "", "配备相应设施设备，采取措施消除病媒生物及其孳生条件，将病媒生物密度控制在国家规定标准范围内", .duty⟩
theorem rule_ffdad61ffdf1_50 (e : Evidence) :
    review check_ffdad61ffdf1_50 e = outcome check_ffdad61ffdf1_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffdad61ffdf1_50.context = .yes ∧ e.party check_ffdad61ffdf1_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffdad61ffdf1_50.action = .yes ∧ qualification check_ffdad61ffdf1_50 e = .yes :=
  review_iff check_ffdad61ffdf1_50 e
example : tests check_ffdad61ffdf1_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第二十条（节选）　禁止设点的范围由所在地设区的市人民政府划定并向社会公布；
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a57812cb04a6_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "设点的范围由所在地设区的市人民政府划定并向社会公布", .ban⟩
theorem rule_a57812cb04a6_20 (e : Evidence) :
    review check_a57812cb04a6_20 e = outcome check_a57812cb04a6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a57812cb04a6_20.context = .yes ∧ e.party check_a57812cb04a6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a57812cb04a6_20.action = .yes ∧ qualification check_a57812cb04a6_20 e = .yes :=
  review_iff check_a57812cb04a6_20 e
example : tests check_a57812cb04a6_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第八条（节选）　公民可以由所在单位组织献血，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7bc53df7de51_8 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "由所在单位组织献血", .choice⟩
theorem rule_7bc53df7de51_8 (e : Evidence) :
    review check_7bc53df7de51_8 e = outcome check_7bc53df7de51_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bc53df7de51_8.context = .yes ∧ e.party check_7bc53df7de51_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bc53df7de51_8.action = .yes ∧ qualification check_7bc53df7de51_8 e = .yes :=
  review_iff check_7bc53df7de51_8 e
example : tests check_7bc53df7de51_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第二十五条（节选）　居民住宅小区管理机构应当建立健全治安管理制度，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_64d571494e35_25 : Rule :=
  ⟨"本条适用范围与共同条件", "居民住宅小区管理机构", "", "建立健全治安管理制度", .duty⟩
theorem rule_64d571494e35_25 (e : Evidence) :
    review check_64d571494e35_25 e = outcome check_64d571494e35_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_25.context = .yes ∧ e.party check_64d571494e35_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_25.action = .yes ∧ qualification check_64d571494e35_25 e = .yes :=
  review_iff check_64d571494e35_25 e
example : tests check_64d571494e35_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第十七条（节选）　少数民族聚居地区可以结合民族节庆活动，开展具有地方民族特色的禁毒宣传教育。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc4f32a08667_17 : Rule :=
  ⟨"少数民族聚居地区", "本分句依上下文确定的适用主体", "", "结合民族节庆活动，开展具有地方民族特色的禁毒宣传教育", .choice⟩
theorem rule_fc4f32a08667_17 (e : Evidence) :
    review check_fc4f32a08667_17 e = outcome check_fc4f32a08667_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_17.context = .yes ∧ e.party check_fc4f32a08667_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_17.action = .yes ∧ qualification check_fc4f32a08667_17 e = .yes :=
  review_iff check_fc4f32a08667_17 e
example : tests check_fc4f32a08667_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第十八条（节选）　公安部门在依法打击卖淫、嫖娼、吸毒、贩毒、聚众淫乱等违法犯罪活动中，应当协助疾病预防控制机构对查处的卖淫、嫖娼、吸毒等人员进行艾滋病检测。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6bd0c9510954_18 : Rule :=
  ⟨"公安部门在依法打击卖淫、嫖娼、吸毒、贩毒、聚众淫乱等违法犯罪活动中，", "本分句依上下文确定的适用主体", "", "协助疾病预防控制机构对查处的卖淫、嫖娼、吸毒等人员进行艾滋病检测", .duty⟩
theorem rule_6bd0c9510954_18 (e : Evidence) :
    review check_6bd0c9510954_18 e = outcome check_6bd0c9510954_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_18.context = .yes ∧ e.party check_6bd0c9510954_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_18.action = .yes ∧ qualification check_6bd0c9510954_18 e = .yes :=
  review_iff check_6bd0c9510954_18 e
example : tests check_6bd0c9510954_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第五十一条（节选）　食用农产品销售者应当保持食用农产品存放环境安全、无毒、无害、清洁，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_17b6ffb4d880_51 : Rule :=
  ⟨"食用农产品销售者", "本分句依上下文确定的适用主体", "", "保持食用农产品存放环境安全、无毒、无害、清洁", .duty⟩
theorem rule_17b6ffb4d880_51 (e : Evidence) :
    review check_17b6ffb4d880_51 e = outcome check_17b6ffb4d880_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_17b6ffb4d880_51.context = .yes ∧ e.party check_17b6ffb4d880_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17b6ffb4d880_51.action = .yes ∧ qualification check_17b6ffb4d880_51 e = .yes :=
  review_iff check_17b6ffb4d880_51 e
example : tests check_17b6ffb4d880_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第十五条（节选）　农业合作试验区可以借鉴台湾农业产销做法，开展台湾同胞专业产销组织试点。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f121466f2ac8_15 : Rule :=
  ⟨"农业合作试验区", "本分句依上下文确定的适用主体", "", "借鉴台湾农业产销做法，开展台湾同胞专业产销组织试点", .choice⟩
theorem rule_f121466f2ac8_15 (e : Evidence) :
    review check_f121466f2ac8_15 e = outcome check_f121466f2ac8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f121466f2ac8_15.context = .yes ∧ e.party check_f121466f2ac8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f121466f2ac8_15.action = .yes ∧ qualification check_f121466f2ac8_15 e = .yes :=
  review_iff check_f121466f2ac8_15 e
example : tests check_f121466f2ac8_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第十七条（节选）　台湾同胞在农业合作试验区内可以通过承包、租赁、受让、股份合作等方式取得土地承包经营权，从事农业开发。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f121466f2ac8_17 : Rule :=
  ⟨"台湾同胞在农业合作试验区内", "本分句依上下文确定的适用主体", "", "通过承包、租赁、受让、股份合作等方式取得土地承包经营权，从事农业开发", .choice⟩
theorem rule_f121466f2ac8_17 (e : Evidence) :
    review check_f121466f2ac8_17 e = outcome check_f121466f2ac8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f121466f2ac8_17.context = .yes ∧ e.party check_f121466f2ac8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f121466f2ac8_17.action = .yes ∧ qualification check_f121466f2ac8_17 e = .yes :=
  review_iff check_f121466f2ac8_17 e
example : tests check_f121466f2ac8_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第十九条（节选）　台湾同胞在农业合作试验区内开展农业合作和技术推广项目，可以向有关部门申报农业技术推广资金。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f121466f2ac8_19 : Rule :=
  ⟨"台湾同胞在农业合作试验区内开展农业合作和技术推广项目，", "本分句依上下文确定的适用主体", "", "向有关部门申报农业技术推广资金", .choice⟩
theorem rule_f121466f2ac8_19 (e : Evidence) :
    review check_f121466f2ac8_19 e = outcome check_f121466f2ac8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f121466f2ac8_19.context = .yes ∧ e.party check_f121466f2ac8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f121466f2ac8_19.action = .yes ∧ qualification check_f121466f2ac8_19 e = .yes :=
  review_iff check_f121466f2ac8_19 e
example : tests check_f121466f2ac8_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
