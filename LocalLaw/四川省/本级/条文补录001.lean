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

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文
第六十条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_ad3144615eaa_60 := reached 20190701
theorem rule_ad3144615eaa_60 (d : Nat) (h : check_ad3144615eaa_60 d) (later : Nat) (le : d ≤ later) :
    check_ad3144615eaa_60 later := reached_later h le
example : ¬ check_ad3144615eaa_60 20190630 ∧ check_ad3144615eaa_60 20190701 := by
  unfold check_ad3144615eaa_60 reached
  decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文
第五十八条　代表有下列情形之一的，其代表资格终止：
（一）迁出或者调离本行政区域的；
（二）辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
任一情形 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_2b47bed82cb9_58 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2b47bed82cb9_58 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2b47bed82cb9_58 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2b47bed82cb9_58, and_assoc]
example : (check_2b47bed82cb9_58 false false false false false false false, check_2b47bed82cb9_58 false false false false false false true, check_2b47bed82cb9_58 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文
第三十条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向选区所在地的基层人民法院起诉，人民法院应在选举日以前作出判决。人民法院的判决为最后决定。
未列入选民名单又不申请列入的，视为放弃选举权。
日数余量 · 「五日内」
-/
def check_9dd5f7b353fc_30 := remaining .day 5
theorem rule_9dd5f7b353fc_30 (used : Nat) :
    (∃ r : Int, check_9dd5f7b353fc_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_9dd5f7b353fc_30 .day 4, check_9dd5f7b353fc_30 .day 5, check_9dd5f7b353fc_30 .day 6, check_9dd5f7b353fc_30 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文
第三十九条　在收费公路上行驶的车辆，应当按照规定交纳车辆通行费。车辆进入收费站区，应当服从管理，不得拒绝缴费，强行通过；不得故意堵塞收费车道，影响收费公路畅通。
进人封闭式收费公路的车辆，应当凭通行卡（券）入出。有下列情形之一的，收费单位可以按照联网内最远端的驶入站到本站的距离收取车辆通行费：
（一）无通行卡（券）的；
（二）持无效通行卡（券）的；
（三）出入口车牌号与车辆不一致的；
（四）采取其他方式偷逃车辆通行费的。
任一情形 · 「有下列情形之一的，收费单位可以按照联网内最远端的驶入站到本站的距离收取车辆通行费：」
-/
def check_2767d51d3de0_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2767d51d3de0_39 (x1 x2 x3 x4 : Bool) :
    check_2767d51d3de0_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2767d51d3de0_39, and_assoc]
example : (check_2767d51d3de0_39 false false false false, check_2767d51d3de0_39 false false false true, check_2767d51d3de0_39 true false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文
第十条　发包方应当依法与承包方签订书面承包合同。承包合同自成立之日起生效，承包方自承包合同生效时取得农村土地承包经营权。
承包合同一式四份，发包方与承包方各执一份，由发包方在合同签订之日起三十日内向县（市、区）人民政府农业农村或者林业和草原主管部门备案一份，向乡镇人民政府备案一份。任何组织和个人不得扣留承包合同。
耕地、林地承包合同文本应当参照国务院农业农村、林业和草原主管部门制定的承包合同示范文本。
县级以上地方人民政府农业农村或者林业和草原主管部门、乡镇人民政府应当依法组织开展本行政区域内的土地承包经营权等信息调查。
日数余量 · 「三十日内」
-/
def check_80fe59cdfa5f_10 := remaining .day 30
theorem rule_80fe59cdfa5f_10 (used : Nat) :
    (∃ r : Int, check_80fe59cdfa5f_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_80fe59cdfa5f_10 .day 29, check_80fe59cdfa5f_10 .day 30, check_80fe59cdfa5f_10 .day 31, check_80fe59cdfa5f_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文
第十五条　承包方之间为方便耕种或者各自需要，可以对属于同一农村集体经济组织的土地的土地承包经营权进行互换。互换双方应当签订书面互换合同，并于十五日内向发包方备案。互换合同备案后，互换双方应当分别与发包方变更承包合同。
发包方不得违背承包方意愿，强迫或者阻碍承包方进行农村土地承包经营权互换。
日数余量 · 「十五日内」
-/
def check_80fe59cdfa5f_15 := remaining .day 15
theorem rule_80fe59cdfa5f_15 (used : Nat) :
    (∃ r : Int, check_80fe59cdfa5f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_80fe59cdfa5f_15 .day 14, check_80fe59cdfa5f_15 .day 15, check_80fe59cdfa5f_15 .day 16, check_80fe59cdfa5f_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文
第十六条　承包方将部分或者全部农村土地承包经营权转让给本农村集体经济组织的其他农户的，应当向发包方提出书面申请。转让期限不得超过承包期的剩余期限。
发包方应当在收到书面申请之日起七日内给予书面答复。
发包方同意承包方转让农村土地承包经营权的，应当在转让申请上签署同意意见并加盖公章。农村土地承包经营权转让后，受让方应当与发包方签订承包合同，原承包方应当与发包方按照相关程序变更或者终止承包合同，并不得在承包期内再要求承包土地。
发包方不同意的，应当向承包方书面说明理由。无法定理由的，发包方不得拒绝同意承包方的转让申请。
日数余量 · 「七日内」
-/
def check_80fe59cdfa5f_16 := remaining .day 7
theorem rule_80fe59cdfa5f_16 (used : Nat) :
    (∃ r : Int, check_80fe59cdfa5f_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_80fe59cdfa5f_16 .day 6, check_80fe59cdfa5f_16 .day 7, check_80fe59cdfa5f_16 .day 8, check_80fe59cdfa5f_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文
第三十六条　土地经营权人应当依法保护和合理利用土地，不得违反本实施办法第二十条有关禁止性规定。
土地经营权人擅自改变土地的农业用途、闲置荒芜耕地连续两年以上、给土地造成严重损害或者严重破坏土地生态环境，发包方可以催告承包方解除土地经营权流转合同。承包方自收到催告后十五日内未解除的，发包方有权要求终止土地经营权流转合同。
土地经营权人对土地造成严重损害、严重破坏土地生态环境的，发包方有权制止并要求土地经营权人承担恢复原状、赔偿损失等责任。
日数余量 · 「十五日内」
-/
def check_80fe59cdfa5f_36 := remaining .day 15
theorem rule_80fe59cdfa5f_36 (used : Nat) :
    (∃ r : Int, check_80fe59cdfa5f_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_80fe59cdfa5f_36 .day 14, check_80fe59cdfa5f_36 .day 15, check_80fe59cdfa5f_36 .day 16, check_80fe59cdfa5f_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文
第三十九条　本办法自2024年6月1日起施行。
施行日 · 「本办法自2024年6月1日起施行。」
-/
def check_9c84d3cee64d_39 := reached 20240601
theorem rule_9c84d3cee64d_39 (d : Nat) (h : check_9c84d3cee64d_39 d) (later : Nat) (le : d ≤ later) :
    check_9c84d3cee64d_39 later := reached_later h le
example : ¬ check_9c84d3cee64d_39 20240531 ∧ check_9c84d3cee64d_39 20240601 := by
  unfold check_9c84d3cee64d_39 reached
  decide

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文
第三十五条　违反本实施办法第十三条第（三）项规定的,由动物卫生监督机构责令整改;拒不整改的,可处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_971ca9ff90e5_35 := inBand 50000 200000
theorem rule_971ca9ff90e5_35 (fen : Nat) :
    check_971ca9ff90e5_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_971ca9ff90e5_35 49999, check_971ca9ff90e5_35 50000, check_971ca9ff90e5_35 200000, check_971ca9ff90e5_35 200001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文
第三十七条　违反本实施办法第二十五条第（二）、（三）项规定的,由动物卫生监督机构责令整改;拒不整改的,可处三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_971ca9ff90e5_37 := inBand 300000 500000
theorem rule_971ca9ff90e5_37 (fen : Nat) :
    check_971ca9ff90e5_37 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_971ca9ff90e5_37 299999, check_971ca9ff90e5_37 300000, check_971ca9ff90e5_37 500000, check_971ca9ff90e5_37 500001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文
第三十九条　违反本实施办法第二十九条规定的,由动物卫生监督机构对货主给予警告,责令改正,处二千元以上一万元以下罚款;情节严重的,处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_971ca9ff90e5_39 := inBand 200000 1000000
theorem rule_971ca9ff90e5_39 (fen : Nat) :
    check_971ca9ff90e5_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_971ca9ff90e5_39 199999, check_971ca9ff90e5_39 200000, check_971ca9ff90e5_39 1000000, check_971ca9ff90e5_39 1000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文
第三十九条　金融机构和特定非金融机构有下列情形之一的，按照《中华人民共和国反恐怖主义法》第八十三条规定的情节严重的情形予以处罚：
（一）一年内有两次以上未依法立即冻结国家反恐怖主义工作领导机构办事机构公告的恐怖活动组织和人员的资金或者其他资产的；
（二）因未立即冻结、冻结遗漏，造成国家反恐怖主义工作领导机构办事机构公告的恐怖活动组织和人员的资金或者其他资产转移等后果的；
（三）其他依法属于情节严重的情形。
任一情形 · 「金融机构和特定非金融机构有下列情形之一的，按照《中华人民共和国反恐怖主义法》第八十三条规定的情节严重的情形予以处罚：」
-/
def check_2734ba00ba2a_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2734ba00ba2a_39 (x1 x2 x3 : Bool) :
    check_2734ba00ba2a_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2734ba00ba2a_39, and_assoc]
example : (check_2734ba00ba2a_39 false false false, check_2734ba00ba2a_39 false false true, check_2734ba00ba2a_39 true false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文
第四十条　电信业务经营者、互联网服务提供者有下列情形之一的，按照《中华人民共和国反恐怖主义法》第八十四条规定的情节严重的情形予以处罚：
（一）未依照规定为公安机关、国家安全机关依法进行防范、调查恐怖活动提供技术接口和解密等技术支持和协助，造成涉嫌恐怖活动调查延误、恐怖活动危害后果扩大，或者一年内两次以上未依照规定提供技术支持和协助的；
（二）未按照主管部门的要求，停止传输、删除含有恐怖主义、极端主义内容的信息，保存相关记录，关闭相关网站或者关停相关服务，造成恐怖活动发生、涉嫌恐怖活动调查延误，或者造成含有恐怖主义、极端主义内容的信息广泛传播、引起社会恐慌的；
（三）未落实网络安全、信息内容监督制度和安全技术防范措施，造成含有恐怖主义、极端主义内容的信息传播，情节严重且拒不按照有关部门的要求改正的；
（四）其他依法属于情节严重的情形。
任一情形 · 「电信业务经营者、互联网服务提供者有下列情形之一的，按照《中华人民共和国反恐怖主义法》第八十四条规定的情节严重的情形予以处罚：」
-/
def check_2734ba00ba2a_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2734ba00ba2a_40 (x1 x2 x3 x4 : Bool) :
    check_2734ba00ba2a_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2734ba00ba2a_40, and_assoc]
example : (check_2734ba00ba2a_40 false false false false, check_2734ba00ba2a_40 false false false true, check_2734ba00ba2a_40 true false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文
第二十九条　常务委员会举行会议审查和批准本级决算草案的三十日前，财政部门应当将上一年度的决算草案及报告和编制说明送交有关专门委员会进行初步审查，或者送交常务委员会有关工作机构征求意见。有关专门委员会或者常务委员会有关工作机构应当在十五日内提出初步审查意见或者研究意见。财政部门应当及时反馈研究处理情况。
初步审查意见或者研究意见及其研究处理情况的报告，应当印发常务委员会会议。
常务委员会举行会议审查和批准本级决算草案十日前，人民政府向常务委员会提交本级决算草案。有关专门委员会或者常务委员会有关工作机构应当向常务委员会提出关于本级决算草案的审查结果报告或者审查意见的报告。
日数余量 · 「十五日内」
-/
def check_c8f68368cb0a_29 := remaining .day 15
theorem rule_c8f68368cb0a_29 (used : Nat) :
    (∃ r : Int, check_c8f68368cb0a_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c8f68368cb0a_29 .day 14, check_c8f68368cb0a_29 .day 15, check_c8f68368cb0a_29 .day 16, check_c8f68368cb0a_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文
第三十五条　人民政府有关部门应当在常务委员会举行会议三十日前，将国有资产管理情况、政府债务管理情况的报告送交有关专门委员会或者常务委员会有关工作机构征求意见。有关专门委员会或者常务委员会有关工作机构应当在五日内提出意见，回复有关部门。报告机关对报告修改后，在常务委员会举行会议的十日前送交常务委员会；未作修改的，应当说明理由。
日数余量 · 「五日内」
-/
def check_c8f68368cb0a_35 := remaining .day 5
theorem rule_c8f68368cb0a_35 (used : Nat) :
    (∃ r : Int, check_c8f68368cb0a_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c8f68368cb0a_35 .day 4, check_c8f68368cb0a_35 .day 5, check_c8f68368cb0a_35 .day 6, check_c8f68368cb0a_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文
第三十九条　国民经济和社会发展计划、预算经本级人民代表大会批准后，应当严格执行。在执行过程中出现变更的，人民政府应当向常务委员会报告。有下列情形之一的，人民政府一般应当在当年九月底前编制国民经济和社会发展计划调整方案、在当年十月底前编制预算调整方案，并列明调整的原因、项目、指标或者数额等，提请常务委员会审查和批准：
（一）计划中对国民经济和社会发展、国计民生有重要影响的指标以及约束性指标变动较大，需要调整的；
（二）需要增加或者减少预算总支出的；
（三）需要调入预算稳定调节基金的；
（四）需要调减预算安排的重点支出数额的；
（五）需要增加举借债务数额的。
人民政府有关部门应当在常务委员会举行会议三十日前，将国民经济和社会发展计划、预算调整初步方案及说明送交有关专门委员会初步审查，或者送交常务委员会有关工作机构征求意见。有关专门委员会或者常务委员会有关工作机构应当在十五日内提出意见，回复有关部门。
常务委员会举行会议的十日前，人民政府应当向常务委员会提出国民经济和社会发展计划、预算调整方案。有关专门委员会或者常务委员会有关工作机构应当向常务委员会提出审查结果报告或者审查意见的报告。
日数余量 · 「十五日内」
-/
def check_c8f68368cb0a_39 := remaining .day 15
theorem rule_c8f68368cb0a_39 (used : Nat) :
    (∃ r : Int, check_c8f68368cb0a_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c8f68368cb0a_39 .day 14, check_c8f68368cb0a_39 .day 15, check_c8f68368cb0a_39 .day 16, check_c8f68368cb0a_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文
第九十一条　违反监督法和本实施办法的规定，有下列情形之一的，有关职权机关应当依法追究责任：
（一）无正当理由未送交或者不按法定期限送交专项工作报告、财政经济工作监督有关报告、整改方案、整改情况、审议意见研究处理情况的报告的；
（二）常务委员会会议时，有关机关负责人无正当理由不到会报告工作、听取意见或者回答询问的；
（三）不按本实施办法规定研究处理常务委员会审议意见或者未在规定期限内报告决议、决定执行情况及其他有关情况的；
（四）不执行上级和本级人民代表大会及其常务委员会决议、决定的；
（五）拒绝、阻碍或者干扰视察、专题调查研究、执法检查和特定问题调查的；
（六）不如实报告审计结果的；
（七）拒不接受询问、专题询问和质询或者作虚假答复的；
（八）其他妨碍常务委员会依法行使监督职权的。
任一情形 · 「违反监督法和本实施办法的规定，有下列情形之一的，有关职权机关应当依法追究责任：」
-/
def check_c8f68368cb0a_91 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c8f68368cb0a_91 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c8f68368cb0a_91 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c8f68368cb0a_91, and_assoc]
example : (check_c8f68368cb0a_91 false false false false false false false false, check_c8f68368cb0a_91 false false false false false false false true, check_c8f68368cb0a_91 true false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文
第四十四条　征收土地申请经依法批准后，市（州）、县（市、区）人民政府应当自收到批准文件之日起十五个工作日内在拟征收土地所在的乡镇和村、村民小组范围内发布征收土地公告，公布征收范围、补偿标准、安置方式以及征收时间等具体工作安排，公告时间不少于三十日。
市（州）、县（市、区）人民政府对个别未达成征地补偿安置协议的应当作出征地补偿安置决定，并依法送达。
工作日数余量 · 「自收到批准文件之日起十五个工作日内」
-/
def check_151546df6503_44 := remaining .workday 15
theorem rule_151546df6503_44 (used : Nat) :
    (∃ r : Int, check_151546df6503_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_151546df6503_44 .workday 14, check_151546df6503_44 .workday 15, check_151546df6503_44 .workday 16, check_151546df6503_44 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文
第二十四条　用人单位单方面解除职工劳动合同时，应当事先将理由书面通知工会；用人单位没有建立工会组织的，应当事先将理由书面通知用人单位所在地县级总工会。工会认为用人单位违反法律、法规和有关合同，应当在五个工作日内提出改正意见或者建议。工会要求重新处理时，用人单位应当研究工会的意见，并将处理结果书面通知工会。
职工认为用人单位侵犯其劳动权益而申请劳动争议仲裁或者向人民法院提起诉讼的，工会应当给予支持和帮助。
工作日数余量 · 「五个工作日内」
-/
def check_77dc3832dd4d_24 := remaining .workday 5
theorem rule_77dc3832dd4d_24 (used : Nat) :
    (∃ r : Int, check_77dc3832dd4d_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_77dc3832dd4d_24 .workday 4, check_77dc3832dd4d_24 .workday 5, check_77dc3832dd4d_24 .workday 6, check_77dc3832dd4d_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文
第三十条　企业、事业单位、社会组织违反劳动法律、法规规定，有下列侵犯职工劳动权益情形的，工会应当代表职工与企业、事业单位、社会组织交涉，要求企业、事业单位、社会组织采取措施予以纠正；企业、事业单位、社会组织应当予以研究处理，并在十日内向工会作出书面答复。企业、事业单位、社会组织逾期不予答复又不纠正的，工会应当提请当地人民政府依法处理：
（一）克扣、拖欠职工工资的；
（二）不提供劳动安全卫生设施和条件或者劳动安全卫生设施和条件不符合国家规定的；
（三）不提供或者提供不符合国家标准或者行业标准劳动防护用品的；
（四）随意延长劳动时间的；
（五）未依法为职工缴纳社会保险费的；
（六）侵犯女职工和未成年工特殊权益的；
（七）其他严重侵犯职工劳动权益的。
日数余量 · 「十日内」
-/
def check_77dc3832dd4d_30 := remaining .day 10
theorem rule_77dc3832dd4d_30 (used : Nat) :
    (∃ r : Int, check_77dc3832dd4d_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_77dc3832dd4d_30 .day 9, check_77dc3832dd4d_30 .day 10, check_77dc3832dd4d_30 .day 11, check_77dc3832dd4d_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文
第五十七条　违反本实施办法规定，有下列情形之一的，由人力资源社会保障部门责令恢复其工作，并补发被解除劳动合同期间应得的报酬，或者责令给予本人年收入二倍的赔偿：
（一）职工因参加工会活动而被解除劳动合同的；
（二）工会工作人员因履行本实施办法规定的职责而被解除劳动合同的。
任一情形 · 「违反本实施办法规定，有下列情形之一的，由人力资源社会保障部门责令恢复其工作，并补发被解除劳动合同期间应得的报酬，或者责令给予本人年收入二倍的赔偿：」
-/
def check_77dc3832dd4d_57 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_77dc3832dd4d_57 (x1 x2 : Bool) :
    check_77dc3832dd4d_57 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_77dc3832dd4d_57]
example : (check_77dc3832dd4d_57 false false, check_77dc3832dd4d_57 false true, check_77dc3832dd4d_57 true false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文
第二十八条　为制作出版物、音像制品等拍摄文物保护单位和馆藏文物的，应当征得文物保护单位和文物收藏单位同意，并签署拍摄协议，明确文物保护措施和责任，保证文物安全。文物保护单位和文物收藏单位应当自拍摄工作完成后10个工作日内，将拍摄情况向文物行政主管部门报告。
工作日数余量 · 「10个工作日内」
-/
def check_3c5f79f45f1b_28 := remaining .workday 10
theorem rule_3c5f79f45f1b_28 (used : Nat) :
    (∃ r : Int, check_3c5f79f45f1b_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3c5f79f45f1b_28 .workday 9, check_3c5f79f45f1b_28 .workday 10, check_3c5f79f45f1b_28 .workday 11, check_3c5f79f45f1b_28 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文
第十六条　孕妇有下列情形之一的，应当接受产前诊断：
（一）有遗传病家族史或者曾经分娩过先天性严重缺陷婴儿的；
（二）羊水过多或过少的；
（三）胎儿发育异常或胎儿可能有畸形的；
（四）孕早期接触过可能导致胎儿先天缺陷的物质的；
（五）年龄超过35周岁的初产妇；
（六）原因不明多次流产、死胎、死产的；
（七）省以上卫生行政部门规定的其他情形。
任一情形 · 「孕妇有下列情形之一的，应当接受产前诊断：」
-/
def check_9d360930a176_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9d360930a176_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9d360930a176_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9d360930a176_16, and_assoc]
example : (check_9d360930a176_16 false false false false false false false, check_9d360930a176_16 false false false false false false true, check_9d360930a176_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文
第四十条　从事母婴保健工作的人员和其他人员违反《母婴保健法》及本实施办法规定，出具有关虚假医学证明的，由卫生行政部门没收违法所得，情节严重的，吊销执业资格；对责任人，由其所在单位给予行政处分。
违反本实施办法规定进行胎儿性别鉴定的，由卫生行政部门给予警告，责令停止违法行为，没收违法所得，违法所得1万元以上的，处违法所得2倍以上6倍以下的罚款；没有违法所得或者违法所得不足1万元的，处1万元以上3万元以下的罚款；对主管人员和直接责任人员，依法给予行政处分；情节严重的，由原发证机关吊销相应的母婴保健技术执业资格或者医师执业证书。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_9d360930a176_40 := inBand 1000000 3000000
theorem rule_9d360930a176_40 (fen : Nat) :
    check_9d360930a176_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9d360930a176_40 999999, check_9d360930a176_40 1000000, check_9d360930a176_40 3000000, check_9d360930a176_40 3000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文
第二十九条　违反本实施办法规定，有下列行为之一的，由县级以上气象主管机构责令改正，给予警告，可并处3000元以上3万元以下的罚款;造成损失的，依法承担赔偿责任:
(一)传播气象预报和灾害性天气警报，未使用气象主管机构所属的气象台站直接提供的适时气象信息的;
(二)随意变更播出时间和次数的;
(三)篡改、伪造气象预报和灾害性天气警报并向社会传播的。
罚款区间 · 「3000元以上3万元以下的罚款」
-/
def check_d23a15aa40df_29 := inBand 300000 3000000
theorem rule_d23a15aa40df_29 (fen : Nat) :
    check_d23a15aa40df_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_d23a15aa40df_29 299999, check_d23a15aa40df_29 300000, check_d23a15aa40df_29 3000000, check_d23a15aa40df_29 3000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文
第三十条　违反本实施办法规定，有下列行为之一的，由县级以上气象主管机构责令改正;逾期不改正的，给予警告，可并处500元以上3万元以下的罚款;给他人造成损失的，依法承担赔偿责任:
(一)必须安装雷电灾害防护装置而拒不安装的;
(二)违法从事雷电灾害防护装置检测、防雷工程专业设计或施工的;
(三)雷电灾害防护装置的设计未经审核同意，擅自交付施工的;
(四)新建、扩建、改建的雷电灾害防护装置竣工后，未经检测或检测不合格，擅自投入使用的;
(五)已有雷电灾害防护装置不接受年度检测，或检测不合格又拒不整改的。
从事雷电灾害防护装置检测、防雷工程专业设计或施工的单位和个人对其完成项目的质量依法承担相应责任。
罚款区间 · 「500元以上3万元以下的罚款」
-/
def check_d23a15aa40df_30 := inBand 50000 3000000
theorem rule_d23a15aa40df_30 (fen : Nat) :
    check_d23a15aa40df_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 2950000 :=
  offset_iff 50000 3000000 fen (by decide)
example : (check_d23a15aa40df_30 49999, check_d23a15aa40df_30 50000, check_d23a15aa40df_30 3000000, check_d23a15aa40df_30 3000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文
第三十九条　违反本办法第十五条第二款规定的，责令限期拆除、恢复原状；逾期不拆除、不恢复原状的，代为拆除、恢复原状，费用由违法单位或者个人承担，并处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_86573cdf3649_39 := inBand 1000000 5000000
theorem rule_86573cdf3649_39 (fen : Nat) :
    check_86573cdf3649_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_86573cdf3649_39 999999, check_86573cdf3649_39 1000000, check_86573cdf3649_39 5000000, check_86573cdf3649_39 5000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文
第四十一条　未办理河道采砂许可证擅自在河道采砂的，责令停止违法行为，没收违法所得和非法采砂机具，并处5万元以上30万元以下的罚款；情节严重的，扣押或者没收非法采砂船舶。
不按照河道采砂许可的规定，在禁采区、禁采期采砂的，可依照前款规定处罚，并可吊销河道采砂许可证。
罚款区间 · 「5万元以上30万元以下的罚款」
-/
def check_86573cdf3649_41 := inBand 5000000 30000000
theorem rule_86573cdf3649_41 (fen : Nat) :
    check_86573cdf3649_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_86573cdf3649_41 4999999, check_86573cdf3649_41 5000000, check_86573cdf3649_41 30000000, check_86573cdf3649_41 30000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文
第四十二条　围湖造地、围库造地、不按批准的围垦方案围垦河道或者不按计划退地还湖、还库的，责令停止违法行为，限期清除障碍或者采取其他补救措施，可并处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_86573cdf3649_42 := inBand 1000000 5000000
theorem rule_86573cdf3649_42 (fen : Nat) :
    check_86573cdf3649_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_86573cdf3649_42 999999, check_86573cdf3649_42 1000000, check_86573cdf3649_42 5000000, check_86573cdf3649_42 5000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文
第四十四条　违反本办法第二十八条规定，有下列行为之一的，责令停止违法行为，并可按设施、设备设计取水能力计收水资源费：
（一）未在取水点或者输水总管装置量水设施，或者使用不合格量水设施的；
（二）拒绝提供取水量测定数据等有关资料，或者提供虚假资料的。
任一情形 · 「违反本办法第二十八条规定，有下列行为之一的，责令停止违法行为，并可按设施、设备设计取水能力计收水资源费：」
-/
def check_86573cdf3649_44 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_86573cdf3649_44 (x1 x2 : Bool) :
    check_86573cdf3649_44 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_86573cdf3649_44]
example : (check_86573cdf3649_44 false false, check_86573cdf3649_44 false true, check_86573cdf3649_44 true false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文
第三十一条　违反本办法第七条规定，在县级以上人民政府确定的不能从事养殖活动的水域从事养殖业的，责令停止养殖生产，限期拆除养殖设施，没收渔获物和违法所得，可并处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_9fa4ccb2e777_31 := inBand 100000 1000000
theorem rule_9fa4ccb2e777_31 (fen : Nat) :
    check_9fa4ccb2e777_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9fa4ccb2e777_31 99999, check_9fa4ccb2e777_31 100000, check_9fa4ccb2e777_31 1000000, check_9fa4ccb2e777_31 1000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文
第三十五条　违反本办法第二十六条第三款规定的，按以下规定处罚：
（一）在禁渔期和禁渔区内从事游钓和水禽放养及扎巢取卵、挖沙采石的，给予警告，责令改正；拒不改正的，可并处100元以上1000元以下罚款；
（二）销售、收购在禁渔区、禁渔期内捕捞的渔获物的，没收非法渔获物和违法所得，可并处相当于实物价值1至5倍的罚款。
罚款区间 · 「100元以上1000元以下罚款」
-/
def check_9fa4ccb2e777_35 := inBand 10000 100000
theorem rule_9fa4ccb2e777_35 (fen : Nat) :
    check_9fa4ccb2e777_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_9fa4ccb2e777_35 9999, check_9fa4ccb2e777_35 10000, check_9fa4ccb2e777_35 100000, check_9fa4ccb2e777_35 100001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文
第三十六条　违反本办法第二十八条第二款规定的，责令改正，拒不改正的，处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_9fa4ccb2e777_36 := inBand 200000 2000000
theorem rule_9fa4ccb2e777_36 (fen : Nat) :
    check_9fa4ccb2e777_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_9fa4ccb2e777_36 199999, check_9fa4ccb2e777_36 200000, check_9fa4ccb2e777_36 2000000, check_9fa4ccb2e777_36 2000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文
第三十七条　违反本办法第二十九条规定的，责令其采取补救措施，可并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_9fa4ccb2e777_37 := inBand 1000000 10000000
theorem rule_9fa4ccb2e777_37 (fen : Nat) :
    check_9fa4ccb2e777_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9fa4ccb2e777_37 999999, check_9fa4ccb2e777_37 1000000, check_9fa4ccb2e777_37 10000000, check_9fa4ccb2e777_37 10000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第六十四条　行人、乘车人、非机动车驾驶人违反道路交通安全法律、法规关于道路通行规定的，处五元以上三十元以下罚款。有下列情形之一的，处五十元罚款：
（一）残疾人机动轮椅车、电动自行车超过限速规定的；
（二）非机动车驾驶人员醉酒驾驶的；
（三）非机动车违反交通信号灯规则通行经指出仍不改正的；
（四）非机动车违反规定载物的；
（五）行人跨越道路隔离设施的；
（六）行人违反交通信号灯规则通行经指出仍不改正的；
（七）乘车人不按规定使用安全带的；
（八）乘车人携带易燃易爆等危险物品的；
（九）乘车人向车外抛洒物品的。
任一情形 · 「有下列情形之一的，处五十元罚款：」
-/
def check_89eb25c392be_64 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_89eb25c392be_64 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_89eb25c392be_64 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_89eb25c392be_64, and_assoc]
example : (check_89eb25c392be_64 false false false false false false false false false, check_89eb25c392be_64 false false false false false false false false true, check_89eb25c392be_64 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第六十五条　机动车驾驶人有下列情形之一的，处二十元以上五十元以下罚款：
（一）未按照规定粘贴检验合格标志、强制保险标志的；
（二）实习期内驾驶机动车，未在车身后部粘贴或者悬挂统一式样的实习标志的；
（三）在驾驶室的前后风窗范围内悬挂、放置妨碍驾驶人视线的物品的；
（四）在车身前后玻璃上张贴图片、喷涂妨碍视线的文字、图案的；
（五）未按照规定携带机动车行驶证、驾驶证的；
（六）驾乘摩托车未戴安全头盔的；
（七）摩托车未按照规定在最右侧车道行驶的；
（八）违反安全带使用规定的；
（九）在禁止鸣喇叭的区域或者路段鸣喇叭的；
（十）载客汽车在外置行李架和内置行李箱之外载货的；
（十一）行经人行横道未减速或者不停车让行人通过的；
（十二）城市公共汽车在站点以外路段停车上下乘客的；
（十三）未配备故障车警告标志的；
（十四）违法临时停车拒绝纠正，或者擅自占用残疾人专用停车位的。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_89eb25c392be_65 := inBand 2000 5000
theorem rule_89eb25c392be_65 (fen : Nat) :
    check_89eb25c392be_65 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_89eb25c392be_65 1999, check_89eb25c392be_65 2000, check_89eb25c392be_65 5000, check_89eb25c392be_65 5001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第六十六条　机动车驾驶人有下列情形之一的，处五十元以上一百元以下罚款：
（一）驾驶摩托车违反规定载人或者载物；
（二）驾驶摩托车手离车把或者在车把上悬挂物品的；
（三）拖拉机用于载人的；
（四）未按照交通标志、交通标线或者交通警察指挥通行的；
（五）未按照规定使用灯光装置的；
（六）未按照规定车道行驶的；
（七）违反依次交替通行规定的；
（八）通过交叉路口，不按规定让行、停车等候或者不按规定路线行驶的；
（九）机动车行经渡口不依次待渡的；
（十）遇前方机动车停车排队等候或者缓慢行驶时，强行穿插或者超越行驶，或者在人行横道、网状线区域内停车等候的；
（十一）行驶时利用手持电话上网、查看与发送短信、拨打与接听电话或者观看电视等妨碍安全驾驶的；
（十二）通过没有交通信号或者管理人员的铁路道口时，不减速行驶的；
（十三）对因非机动车道被占，借相邻机动车道行驶的非机动车，机动车不减速让行的；
（十四）驾驶未按照规定登记、备案或者未取得临时通行牌证的机动车上道路行驶的；
（十五）向车外抛洒物品的。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_89eb25c392be_66 := inBand 5000 10000
theorem rule_89eb25c392be_66 (fen : Nat) :
    check_89eb25c392be_66 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_89eb25c392be_66 4999, check_89eb25c392be_66 5000, check_89eb25c392be_66 10000, check_89eb25c392be_66 10001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第六十七条　机动车驾驶人有下列情形之一的，处一百元以上一百五十元以下罚款：
（一）载货汽车、摩托车违反相关规定载人的；
（二）不避让执行紧急任务的警车、消防车、救护车、工程救险车的；
（三）警车、消防车、救护车、工程救险车未按照规定的用途和条件使用警报器、标志灯具和行使道路优先通行权的；
（四）违反会车、让车、超车、掉头、倒车规定的；
（五）拖拉机上大中城市中心城区以及其他禁止通行的道路行驶的；
（六）未按照指定时间、路线在道路上学习驾驶机动车的；
（七）未按照规定牵引挂车或者故障车的。
任一情形 · 「机动车驾驶人有下列情形之一的，处一百元以上一百五十元以下罚款：」
-/
def check_89eb25c392be_67 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_89eb25c392be_67 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_89eb25c392be_67 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_89eb25c392be_67, and_assoc]
example : (check_89eb25c392be_67 false false false false false false false, check_89eb25c392be_67 false false false false false false true, check_89eb25c392be_67 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第六十八条　机动车驾驶人有下列情形之一的，处一百五十元以上二百元以下罚款：
（一）实习期内驾驶不准驾驶的机动车的；
（二）下陡坡时熄火或者空挡滑行的；
（三）持未经审验的机动车驾驶证驾驶机动车的；
（四）行驶中遗洒、飘散载运物的；
（五）运载超限的不可解体物品未悬挂明显标志或者违反指定时间、路线、行驶速度的；
（六）未按照规定对机动车进行安全技术检验的；
（七）患有妨碍安全驾驶的疾病或者过度疲劳，仍继续驾驶的；
（八）服用国家管制的精神药品或者麻醉药品后驾驶机动车的；
（九）机动车发生故障或者交通事故，妨碍交通、难以移动时，不开启危险报警闪光灯和设置警示标志，夜间不同时开启示廓灯和后位灯的；
（十）被依法扣留期间以及记分达到12分情况下继续驾驶的。
任一情形 · 「机动车驾驶人有下列情形之一的，处一百五十元以上二百元以下罚款：」
-/
def check_89eb25c392be_68 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_89eb25c392be_68 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_89eb25c392be_68 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_89eb25c392be_68, and_assoc]
example : (check_89eb25c392be_68 false false false false false false false false false false, check_89eb25c392be_68 false false false false false false false false false true, check_89eb25c392be_68 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第六十九条　机动车驾驶人有下列情形之一的，处二百元罚款：
（一）故意遮挡、污损机动车号牌的；
（二）不按规定悬挂、安装机动车号牌的；
（三）未按交通信号灯通行的；
（四）货运机动车擅自加装外置灯光的；
（五）应当安装、使用卫星定位装置而未安装、使用的；
（六）除公路客运以外的载客汽车超过核定人数载人的；
（七）未按规定喷涂放大号牌号码、核载人数等标志的。
任一情形 · 「机动车驾驶人有下列情形之一的，处二百元罚款：」
-/
def check_89eb25c392be_69 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_89eb25c392be_69 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_89eb25c392be_69 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_89eb25c392be_69, and_assoc]
example : (check_89eb25c392be_69 false false false false false false false, check_89eb25c392be_69 false false false false false false true, check_89eb25c392be_69 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第七十一条　有下列情形之一的，处相关责任人员一千元罚款：
（一）未取得机动车驾驶证或者驾驶证被吊销、暂扣期间驾驶机动车的；
（二）驾驶拼装或者已达报废标准的机动车上道路行驶的；
（三）将机动车交由未取得机动车驾驶证或者驾驶证被吊销、暂扣的人员驾驶的；
（四）造成交通事故后逃逸，尚不构成犯罪的；
（五）强迫机动车驾驶人违反道路交通安全法律、法规及安全要求驾驶机动车，造成交通事故，尚不构成犯罪的；
（六）违反交通管制的规定强行通行、不听劝阻的；
（七）故意损毁、移动、涂改交通安全设施，造成危害后果，尚不构成犯罪的；
（八）非法拦截扣留机动车，不听劝阻，造成交通严重阻塞或者较大财产损失的；
（九）非法安装警报器、标志灯具的。
任一情形 · 「有下列情形之一的，处相关责任人员一千元罚款：」
-/
def check_89eb25c392be_71 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_89eb25c392be_71 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_89eb25c392be_71 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_89eb25c392be_71, and_assoc]
example : (check_89eb25c392be_71 false false false false false false false false false, check_89eb25c392be_71 false false false false false false false false true, check_89eb25c392be_71 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文
第七十五条　有下列情形之一，不予处罚：
（一）因交通信号设置不规范、显示不清晰或因前方车辆遮挡看不见信号灯的，或者因相关主管部门其他过错导致的；
（二）有证据证明救助危重病人或者险急情况的；
（三）机动车所有人或者管理人的车辆被盗抢的；
（四）机动车号牌被他人假冒发生的；
（五）警车、消防车、救护车、工程抢险车执行紧急任务的。
任一情形 · 「有下列情形之一，不予处罚：」
-/
def check_89eb25c392be_75 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_89eb25c392be_75 (x1 x2 x3 x4 x5 : Bool) :
    check_89eb25c392be_75 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_89eb25c392be_75, and_assoc]
example : (check_89eb25c392be_75 false false false false false, check_89eb25c392be_75 false false false false true, check_89eb25c392be_75 true false false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文
第四十二条　违反本实施办法第三十一条第二款规定，公众展示展演场所和设施不符合有关规定的，或者未设置安全隔离设施和人员安全疏散通道的，由县级以上地方人民政府野生动物保护主管部门责令限期改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_03e2e02345c9_42 := inBand 1000000 5000000
theorem rule_03e2e02345c9_42 (fen : Nat) :
    check_03e2e02345c9_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_03e2e02345c9_42 999999, check_03e2e02345c9_42 1000000, check_03e2e02345c9_42 5000000, check_03e2e02345c9_42 5000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文
第二十八条　违反本实施办法第八条第一款、第三款和第九条规定行为之一的，由县级以上地方人民政府水行政主管部门责令停止违法行为，清除障碍或者采取其他补救措施，可并处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_45377f78dd0a_28 := inBand 500000 5000000
theorem rule_45377f78dd0a_28 (fen : Nat) :
    check_45377f78dd0a_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_45377f78dd0a_28 499999, check_45377f78dd0a_28 500000, check_45377f78dd0a_28 5000000, check_45377f78dd0a_28 5000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文
第三十条　违反本实施办法第十七条规定的，由县级以上地方人民政府水行政主管部门责令停止违法行为，可并处1000元以上1万元以下罚款；应当给予治安管理处罚的，依照治安管理处罚法的规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_45377f78dd0a_30 := inBand 100000 1000000
theorem rule_45377f78dd0a_30 (fen : Nat) :
    check_45377f78dd0a_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_45377f78dd0a_30 99999, check_45377f78dd0a_30 100000, check_45377f78dd0a_30 1000000, check_45377f78dd0a_30 1000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文
第三十一条　违反本实施办法第二十条规定，在汛期不服从防汛指挥机构调度指挥、不履行滞洪削峰或者提前留足防洪库容等义务的，由县级以上地方人民政府水行政主管部门责令限期改正；拒不改正的，处1万元以上10万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def check_45377f78dd0a_31 := inBand 1000000 10000000
theorem rule_45377f78dd0a_31 (fen : Nat) :
    check_45377f78dd0a_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_45377f78dd0a_31 999999, check_45377f78dd0a_31 1000000, check_45377f78dd0a_31 10000000, check_45377f78dd0a_31 10000001) =
    (false, true, true, false) := by decide

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文
第八条　集会、游行、示威申请有下列情形之一的，主管机关不予受理：
（一）非集会、游行、示威负责人递交的；
（二）集会、游行、示威负责人未持本人居民身份证或其他有效身份证件的；
（三）以信函、电报、电话或其他人转达等间接方式提出的；
（四）集会、游行、示威的负责人非本地户籍居民，或者已办理居住登记但未持续居住半年以上的；
（五）集会、游行、示威负责人未在举行日期的五日前向主管公安机关递交申请的；
（六）递交的申请书中未按要求写清集会、游行、示威的目的、方式、人数、起止时间、地点、路线和负责人的姓名、职业、住址等主要情况的。
任一情形 · 「集会、游行、示威申请有下列情形之一的，主管机关不予受理：」
-/
def check_0e2e798f30d7_8 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0e2e798f30d7_8 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0e2e798f30d7_8 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0e2e798f30d7_8, and_assoc]
example : (check_0e2e798f30d7_8 false false false false false false, check_0e2e798f30d7_8 false false false false false true, check_0e2e798f30d7_8 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文
第九条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_0e2e798f30d7_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0e2e798f30d7_9 (x1 x2 x3 x4 : Bool) :
    check_0e2e798f30d7_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0e2e798f30d7_9, and_assoc]
example : (check_0e2e798f30d7_9 false false false false, check_0e2e798f30d7_9 false false false true, check_0e2e798f30d7_9 true false false false) =
    (false, true, true) := by decide

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文
第十七条　在三星堆遗址保护范围内，禁止下列行为：
（一）刻划、涂污、损坏或者攀爬文物及其保护设施等行为；
（二）建设危害文物安全或者破坏三星堆遗址环境风貌的农业设施、人造景观等设施以及设置户外商业广告；
（三）进行打井、挖塘、挖砂、挖渠、取土、垦荒、建坟、立碑、深翻土地、平整土丘等可能影响文物安全及其环境的活动；
（四）种植危害地下文物安全的植物、作物；
（五）其他危害三星堆遗址安全的行为。
禁止行为 · 「在三星堆遗址保护范围内，禁止下列行为：」
-/
def check_510d09dfe268_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_510d09dfe268_17 (x1 x2 x3 x4 x5 : Bool) :
    check_510d09dfe268_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_510d09dfe268_17, and_assoc]
example : (check_510d09dfe268_17 false false false false false, check_510d09dfe268_17 false false false false true, check_510d09dfe268_17 true false false false false) =
    (false, true, true) := by decide

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文
第四十条　违反本条例规定，擅自移动或者损坏保护标志和界桩，刻划、涂污、损坏或者攀爬文物及其保护设施等未造成严重后果的，由有关主管部门责令改正、予以警告，可以并处五十元以上二百元以下罚款；构成违反治安管理行为的，由公安机关给予治安管理处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_510d09dfe268_40 := inBand 5000 20000
theorem rule_510d09dfe268_40 (fen : Nat) :
    check_510d09dfe268_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_510d09dfe268_40 4999, check_510d09dfe268_40 5000, check_510d09dfe268_40 20000, check_510d09dfe268_40 20001) =
    (false, true, true, false) := by decide

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文
第四十一条　违反本条例规定，在三星堆遗址保护范围内建设危害文物安全或者破坏三星堆遗址环境风貌的农业设施、人造景观等设施以及设置户外商业广告的，由有关主管部门责令限期改正，逾期不改正的，依法予以拆除，处五万元以上五十万元以下罚款；构成违反治安管理行为的，由公安机关给予治安管理处罚。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_510d09dfe268_41 := inBand 5000000 50000000
theorem rule_510d09dfe268_41 (fen : Nat) :
    check_510d09dfe268_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_510d09dfe268_41 4999999, check_510d09dfe268_41 5000000, check_510d09dfe268_41 50000000, check_510d09dfe268_41 50000001) =
    (false, true, true, false) := by decide

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文
第四十二条　违反本条例规定，在三星堆遗址保护范围内进行打井、挖塘、挖砂、挖渠、取土、垦荒、建坟、立碑、深翻土地、平整土丘等可能影响文物安全及其环境的活动的，由文物主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，可以并处五百元以上三千元以下罚款；造成严重后果的，处五千元以上五万元以下罚款。
违反本条例规定，在三星堆遗址保护范围内种植危害地下文物安全的植物、作物的，由有关主管部门责令停止违法行为，可以并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_510d09dfe268_42 := inBand 50000 300000
theorem rule_510d09dfe268_42 (fen : Nat) :
    check_510d09dfe268_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_510d09dfe268_42 49999, check_510d09dfe268_42 50000, check_510d09dfe268_42 300000, check_510d09dfe268_42 300001) =
    (false, true, true, false) := by decide

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文
第四十四条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_510d09dfe268_44 := reached 20210901
theorem rule_510d09dfe268_44 (d : Nat) (h : check_510d09dfe268_44 d) (later : Nat) (le : d ≤ later) :
    check_510d09dfe268_44 later := reached_later h le
example : ¬ check_510d09dfe268_44 20210831 ∧ check_510d09dfe268_44 20210901 := by
  unfold check_510d09dfe268_44 reached
  decide

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文
第三十四条　请求管理专利工作的部门调解、处理专利纠纷，请求人应当递交请求书。管理专利工作的部门收到请求书后，应当在5日内作出是否立案受理的审查决定，并书面通知请求人。
日数余量 · 「5日内」
-/
def check_f1f6318e690d_34 := remaining .day 5
theorem rule_f1f6318e690d_34 (used : Nat) :
    (∃ r : Int, check_f1f6318e690d_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f1f6318e690d_34 .day 4, check_f1f6318e690d_34 .day 5, check_f1f6318e690d_34 .day 6, check_f1f6318e690d_34 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文
第三十五条　管理专利工作的部门调解、处理专利纠纷案件，应当在立案之日起5日内将请求书副本和答辩通知书送交被请求人。
被请求人收到请求书副本和答辩通知书后，应当在15日内提交答辩书和有关证据。被请求人拒收请求书副本和答辩通知书或者不按期提交答辩书的，不影响专利纠纷案件的处理。
日数余量 · 「15日内」
-/
def check_f1f6318e690d_35 := remaining .day 15
theorem rule_f1f6318e690d_35 (used : Nat) :
    (∃ r : Int, check_f1f6318e690d_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f1f6318e690d_35 .day 14, check_f1f6318e690d_35 .day 15, check_f1f6318e690d_35 .day 16, check_f1f6318e690d_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文
第三十九条　管理专利工作的部门处理专利侵权纠纷时，认定侵权行为成立的，可以责令侵权人立即停止制造、使用、销售、许诺销售、进口等侵行为，责令销毁侵权产品或者使用侵权方法直接获得的产品，销毁制造侵权产品或者使用侵权方法的专用零部件、工具、模具、设备等物品，并可以通过媒体公告。
当事人对上述处理决定不服的，可以自收到处理决定之日起15日内依照《中华人民共和国行政诉讼法》向人民法院起诉;当事人期满不起诉又不停止侵权行为的，管理专利工作的部门可以
申请人民法院强制执行。
日数余量 · 「自收到处理决定之日起15日内」
-/
def check_f1f6318e690d_39 := remaining .day 15
theorem rule_f1f6318e690d_39 (used : Nat) :
    (∃ r : Int, check_f1f6318e690d_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f1f6318e690d_39 .day 14, check_f1f6318e690d_39 .day 15, check_f1f6318e690d_39 .day 16, check_f1f6318e690d_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文
第四十四条　任何单位和个人有权举报专利违法行为。管理专利工作的部门收到举报或者发现专利违法行为后，应当在10日内审查立案。
日数余量 · 「10日内」
-/
def check_f1f6318e690d_44 := remaining .day 10
theorem rule_f1f6318e690d_44 (used : Nat) :
    (∃ r : Int, check_f1f6318e690d_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f1f6318e690d_44 .day 9, check_f1f6318e690d_44 .day 10, check_f1f6318e690d_44 .day 11, check_f1f6318e690d_44 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文
第四十七条　违反本条例第二十四条规定，由管理专利工作的部门责令限期改正，没收违法所得，可以并处违法所得1倍以上3倍以下的罚款;没有违法所得的，可以处1000元以上3万元以下罚款。
罚款区间 · 「1000元以上3万元以下罚款」
-/
def check_f1f6318e690d_47 := inBand 100000 3000000
theorem rule_f1f6318e690d_47 (fen : Nat) :
    check_f1f6318e690d_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_f1f6318e690d_47 99999, check_f1f6318e690d_47 100000, check_f1f6318e690d_47 3000000, check_f1f6318e690d_47 3000001) =
    (false, true, true, false) := by decide

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文
第四十八条　违反本条例第四十条规定的，由管理专利工作的部门责令改正，可以处1万元以上5万元以下的罚款;情节严重的，可以处5万元以上10万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_f1f6318e690d_48 := inBand 1000000 5000000
theorem rule_f1f6318e690d_48 (fen : Nat) :
    check_f1f6318e690d_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f1f6318e690d_48 999999, check_f1f6318e690d_48 1000000, check_f1f6318e690d_48 5000000, check_f1f6318e690d_48 5000001) =
    (false, true, true, false) := by decide

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文
第四十九条　有本条例第四十三条规定的专利违法行为的，由管理专利工作的部门责令当事人停止违法行为，公开更正，消除影响。
有违法所得的，没收违法所得，可以并处违法所得1倍以上2倍以下的罚款。情节较轻的，可以并处违法所得1倍以下的罚款;情节严重的，可以并处违法所得2倍以上4倍以下的罚款。
没有违法所得的，可以处2万元以上10万元以下罚款。情节较轻的，可以处2万元以下罚款;情节严重的，可以处10万元以上20万元以下罚款。
构成犯罪的，依法追究刑事责任。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def check_f1f6318e690d_49 := inBand 2000000 10000000
theorem rule_f1f6318e690d_49 (fen : Nat) :
    check_f1f6318e690d_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f1f6318e690d_49 1999999, check_f1f6318e690d_49 2000000, check_f1f6318e690d_49 10000000, check_f1f6318e690d_49 10000001) =
    (false, true, true, false) := by decide

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文
第四十六条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_bd567fc22f64_46 := reached 20240901
theorem rule_bd567fc22f64_46 (d : Nat) (h : check_bd567fc22f64_46 d) (later : Nat) (le : d ≤ later) :
    check_bd567fc22f64_46 later := reached_later h le
example : ¬ check_bd567fc22f64_46 20240831 ∧ check_bd567fc22f64_46 20240901 := by
  unfold check_bd567fc22f64_46 reached
  decide

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文
第五十九条　违反本条例规定，炮制中药饮片、委托配制中药制剂应当备案而未备案，或者备案时提供虚假材料的，由承担药品监督管理职责的部门责令改正，没收违法所得，并处一万元以上三万元以下罚款，向社会公告相关信息；拒不改正的，责令停止炮制中药饮片、委托配制中药制剂活动，其直接责任人员五年内不得从事中医药相关活动。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_269e820c5cf3_59 := inBand 1000000 3000000
theorem rule_269e820c5cf3_59 (fen : Nat) :
    check_269e820c5cf3_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_269e820c5cf3_59 999999, check_269e820c5cf3_59 1000000, check_269e820c5cf3_59 3000000, check_269e820c5cf3_59 3000001) =
    (false, true, true, false) := by decide

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文
第六十一条　本条例自2019年12月1日起施行。
施行日 · 「本条例自2019年12月1日起施行。」
-/
def check_269e820c5cf3_61 := reached 20191201
theorem rule_269e820c5cf3_61 (d : Nat) (h : check_269e820c5cf3_61 d) (later : Nat) (le : d ≤ later) :
    check_269e820c5cf3_61 later := reached_later h le
example : ¬ check_269e820c5cf3_61 20191130 ∧ check_269e820c5cf3_61 20191201 := by
  unfold check_269e820c5cf3_61 reached
  decide

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文
第七十一条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_4f55605d201f_71 := reached 20220101
theorem rule_4f55605d201f_71 (d : Nat) (h : check_4f55605d201f_71 d) (later : Nat) (le : d ≤ later) :
    check_4f55605d201f_71 later := reached_later h le
example : ¬ check_4f55605d201f_71 20211231 ∧ check_4f55605d201f_71 20220101 := by
  unfold check_4f55605d201f_71 reached
  decide

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文
第二十条　交通运输综合行政执法机构和执法人员在执法过程中，不得有下列行为：
（一）违法设卡检查、罚款；
（二）滥用自由裁量权；
（三）粗暴、野蛮等不文明执法；
（四）其他违法执法行为。
禁止行为 · 「交通运输综合行政执法机构和执法人员在执法过程中，不得有下列行为：」
-/
def check_97e1d47f77c0_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_97e1d47f77c0_20 (x1 x2 x3 x4 : Bool) :
    check_97e1d47f77c0_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_97e1d47f77c0_20, and_assoc]
example : (check_97e1d47f77c0_20 false false false false, check_97e1d47f77c0_20 false false false true, check_97e1d47f77c0_20 true false false false) =
    (false, true, true) := by decide

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文
第四十二条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_97e1d47f77c0_42 := reached 20211101
theorem rule_97e1d47f77c0_42 (d : Nat) (h : check_97e1d47f77c0_42 d) (later : Nat) (le : d ≤ later) :
    check_97e1d47f77c0_42 later := reached_later h le
example : ¬ check_97e1d47f77c0_42 20211031 ∧ check_97e1d47f77c0_42 20211101 := by
  unfold check_97e1d47f77c0_42 reached
  decide

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文
第三十五条　有本条例所列违法行为，无销售收入或者因销售者不如实提供有关资料，致使销售收入难以确认的，可以处1000元以上10万元以下的罚款。
罚款区间 · 「1000元以上10万元以下的罚款」
-/
def check_cbb4cd943c9c_35 := inBand 100000 10000000
theorem rule_cbb4cd943c9c_35 (fen : Nat) :
    check_cbb4cd943c9c_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 9900000 :=
  offset_iff 100000 10000000 fen (by decide)
example : (check_cbb4cd943c9c_35 99999, check_cbb4cd943c9c_35 100000, check_cbb4cd943c9c_35 10000000, check_cbb4cd943c9c_35 10000001) =
    (false, true, true, false) := by decide

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文
第四十一条　违反本条例第二十四条规定，擅自立项收费、扩大收费范围或提高收费标准的，予以警告，通报批评，责令改正，没收违法所得，并可处违法所得三倍以下罚款；情节严重的，可处违法所得三倍以上五倍以下罚款，并可暂扣或吊销收费许可证；对主管负责人和直接责任人可处500元以上3000元以下罚款，情节严重的，由有权机关依法给予行政处分。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_b18bf3acba7a_41 := inBand 50000 300000
theorem rule_b18bf3acba7a_41 (fen : Nat) :
    check_b18bf3acba7a_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_b18bf3acba7a_41 49999, check_b18bf3acba7a_41 50000, check_b18bf3acba7a_41 300000, check_b18bf3acba7a_41 300001) =
    (false, true, true, false) := by decide

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文
第九条　国家机关应当保护企业和企业经营者的财产性权益，无法定依据，不得有下列行为：
（一）征收、征用企业财产或者征收、征用企业财产不及时补偿；
（二）罚款，没收企业财产；
（三）拆除企业生产经营场所、设施、设备；
（四）占用企业财物，要求企业无偿或者以明显不合理的低价提供劳务、财物；
（五）查封、扣押、冻结企业财产；
（六）要求企业公开专有技术、商业秘密；
（七）强制或者变相强制企业提供赞助、捐赠；
（八）其他损害企业和企业经营者财产性权益的行为。
禁止行为 · 「国家机关应当保护企业和企业经营者的财产性权益，无法定依据，不得有下列行为：」
-/
def check_858059421c4d_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_858059421c4d_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_858059421c4d_9 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_858059421c4d_9, and_assoc]
example : (check_858059421c4d_9 false false false false false false false false, check_858059421c4d_9 false false false false false false false true, check_858059421c4d_9 true false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文
第十条　国家机关应当保护企业经营自主权，无法定依据，不得有下列行为：
（一）要求企业调整生产规模、产业布局、经营方式、经营范围；
（二）要求企业停工停产停业，或者采取停水停电停气等措施干扰企业正常生产经营活动；
（三）干涉企业自主用工和人事任免；
（四）要求企业接受指定检测、检验、检疫；
（五）要求企业购买指定产品、有价证券、商业保险；
（六）强制要求企业参加学会、协会、研究会等社会组织；
（七）要求企业接受指定咨询、指定培训等指定服务；
（八）其他干扰企业合法生产经营活动的行为。
禁止行为 · 「国家机关应当保护企业经营自主权，无法定依据，不得有下列行为：」
-/
def check_858059421c4d_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_858059421c4d_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_858059421c4d_10 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_858059421c4d_10, and_assoc]
example : (check_858059421c4d_10 false false false false false false false false, check_858059421c4d_10 false false false false false false false true, check_858059421c4d_10 true false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文
第二十八条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_858059421c4d_28 := reached 20200801
theorem rule_858059421c4d_28 (d : Nat) (h : check_858059421c4d_28 d) (later : Nat) (le : d ≤ later) :
    check_858059421c4d_28 later := reached_later h le
example : ¬ check_858059421c4d_28 20200731 ∧ check_858059421c4d_28 20200801 := by
  unfold check_858059421c4d_28 reached
  decide

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文
第七条　收取行政事业性收费，收费单位应当向企业说明项目性质、标准及出示收费许可证、收费依据，并使用由省财政部门印制（监制）的专用收据。否则，企业有权拒绝交纳。
企业对收取费用的项目性质、标准、依据等有异议的，有权要求收费单位予以说明，也可以向收费单位的同级或上一级财政、物价部门查询。财政、物价部门应当自收到查询之日起十日内予以答复。
日数余量 · 「自收到查询之日起十日内」
-/
def check_7cfa0f38d60f_7 := remaining .day 10
theorem rule_7cfa0f38d60f_7 (used : Nat) :
    (∃ r : Int, check_7cfa0f38d60f_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7cfa0f38d60f_7 .day 9, check_7cfa0f38d60f_7 .day 10, check_7cfa0f38d60f_7 .day 11, check_7cfa0f38d60f_7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文
第十条　禁止下列增加企业负担的行为：
（一）强制企业提供赞助、资助、捐献财物用于办会、办节等各种活动；
（二）强制企业刊登广告和订购报刊、杂志、书籍、音像制品等；
（三）强求企业出资编写名录、年鉴、画册等图书资料；
（四）强求企业参加学会、协会、研究会等社会团体和不必要的会议，并提供活动经费；
（五）将应由企业自愿接受的咨询、信息、检测、商业保险等服务变为强制性服务，并收取费用；
（六）向企业索要或强买强卖产品、物资；
（七）要求企业承担不应当由企业开支的差旅费、旅游费、餐饮费、会议费、修车费、购物费等各种费用；
（八）强制企业接受指定服务，或将行政管理职能转化为有偿服务，要求企业支付费用；
（九）在法律、法规或规章规定之外，强制企业参加培训、接受考核或检查评比等，要求企业无偿提供劳务；
（十）利用垄断经营地位额外增加企业费用；
（十一）其他违法增加企业负担的行为。
禁止行为 · 「禁止下列增加企业负担的行为：」
-/
def check_7cfa0f38d60f_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_7cfa0f38d60f_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_7cfa0f38d60f_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_7cfa0f38d60f_10, and_assoc]
example : (check_7cfa0f38d60f_10 false false false false false false false false false false false, check_7cfa0f38d60f_10 false false false false false false false false false false true, check_7cfa0f38d60f_10 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文
第七十七条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_09cb5b8524e2_77 := reached 20210701
theorem rule_09cb5b8524e2_77 (d : Nat) (h : check_09cb5b8524e2_77 d) (later : Nat) (le : d ≤ later) :
    check_09cb5b8524e2_77 later := reached_later h le
example : ¬ check_09cb5b8524e2_77 20210630 ∧ check_09cb5b8524e2_77 20210701 := by
  unfold check_09cb5b8524e2_77 reached
  decide

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文
第十七条　经批准的传统村落保护发展规划，不得擅自修改。
有下列情形之一，确需修改的，按照原审批程序办理：
（一）因保护规划所依据的法律法规变化或者上位规划调整，影响原规划实施的；
（二）因自然灾害或者其他不可抗力等情形，确需修改的；
（三）因国家、省重大工程建设，确需修改的；
（四）其他经县级以上地方人民政府评估论证确需修改的。
任一情形 · 「有下列情形之一，确需修改的，按照原审批程序办理：」
-/
def check_2faf9ab3acd2_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2faf9ab3acd2_17 (x1 x2 x3 x4 : Bool) :
    check_2faf9ab3acd2_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2faf9ab3acd2_17, and_assoc]
example : (check_2faf9ab3acd2_17 false false false false, check_2faf9ab3acd2_17 false false false true, check_2faf9ab3acd2_17 true false false false) =
    (false, true, true) := by decide

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文
第四十五条　违反本条例第二十二条规定，在传统村落保护范围内，新建、扩建、改建、重建、修缮和装饰装修建（构）筑物，不符合传统村落保护发展规划要求的，由县（市、区）人民政府确定的行政执法部门责令停止违法行为，限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处五千元以上五万元以下的罚款，对个人并处五百元以上五千元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_2faf9ab3acd2_45 := inBand 500000 5000000
theorem rule_2faf9ab3acd2_45 (fen : Nat) :
    check_2faf9ab3acd2_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_2faf9ab3acd2_45 499999, check_2faf9ab3acd2_45 500000, check_2faf9ab3acd2_45 5000000, check_2faf9ab3acd2_45 5000001) =
    (false, true, true, false) := by decide

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文
第四十六条　违反本条例第二十六条第一项规定，擅自拆除、迁建传统建筑的，由住房城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处一万元以上十万元以下的罚款，对个人并处一千元以上一万元以下的罚款。
违反本条例第二十六条第二项或者第三项规定，拆卸传统建筑的构件或者破坏传统建筑整体风貌的，由住房城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处五千元以上五万元以下的罚款，对个人并处五百元以上五千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_2faf9ab3acd2_46 := inBand 1000000 10000000
theorem rule_2faf9ab3acd2_46 (fen : Nat) :
    check_2faf9ab3acd2_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2faf9ab3acd2_46 999999, check_2faf9ab3acd2_46 1000000, check_2faf9ab3acd2_46 10000000, check_2faf9ab3acd2_46 10000001) =
    (false, true, true, false) := by decide

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文
第六十条　本条例自2026年8月8日起施行。
施行日 · 「本条例自2026年8月8日起施行。」
-/
def check_f25451725166_60 := reached 20260808
theorem rule_f25451725166_60 (d : Nat) (h : check_f25451725166_60 d) (later : Nat) (le : d ≤ later) :
    check_f25451725166_60 later := reached_later h le
example : ¬ check_f25451725166_60 20260807 ∧ check_f25451725166_60 20260808 := by
  unfold check_f25451725166_60 reached
  decide

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文
第十条　供销合作社社员（代表）大会是供销合作社的权力机构。
基层供销合作社社员大会由本社全体社员组成，每年至少召开一次。有下列情形之一的，应当在二十日内召开临时社员大会：
（一）三分之一以上的社员提议；
（二）监事会提议；
（三）未设监事会的，监事提议；
（四）章程规定的其他情形。
供销合作社联合社代表大会每五年召开一次。理事会或者常务理事会认为必要的，可以决定提前或者延期举行代表大会。代表大会代表由成员社和成员单位选举或者推荐，每届任期五年。
召开社员（代表）大会，应当有全体社员（代表）总数三分之二以上出席。
日数余量 · 「二十日内」
-/
def check_cb02cc99a150_10 := remaining .day 20
theorem rule_cb02cc99a150_10 (used : Nat) :
    (∃ r : Int, check_cb02cc99a150_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_cb02cc99a150_10 .day 19, check_cb02cc99a150_10 .day 20, check_cb02cc99a150_10 .day 21, check_cb02cc99a150_10 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文
第四十八条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_cb02cc99a150_48 := reached 20230701
theorem rule_cb02cc99a150_48 (d : Nat) (h : check_cb02cc99a150_48 d) (later : Nat) (le : d ≤ later) :
    check_cb02cc99a150_48 later := reached_later h le
example : ¬ check_cb02cc99a150_48 20230630 ∧ check_cb02cc99a150_48 20230701 := by
  unfold check_cb02cc99a150_48 reached
  decide

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文
第二十九条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_330e0bd7a221_29 := reached 20250501
theorem rule_330e0bd7a221_29 (d : Nat) (h : check_330e0bd7a221_29 d) (later : Nat) (le : d ≤ later) :
    check_330e0bd7a221_29 later := reached_later h le
example : ¬ check_330e0bd7a221_29 20250430 ∧ check_330e0bd7a221_29 20250501 := by
  unfold check_330e0bd7a221_29 reached
  decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文
第十一条　有下列情形之一的科技成果，不得转化应用：
（一）违反国家产业政策和技术政策，国家明令禁止使用或者已经限期淘汰的；
（二）污染环境、破坏生态、浪费资源能源的；
（三）危害国家安全，损害社会公共利益的；
（四）其他违反法律法规规定的。
任一情形 · 「有下列情形之一的科技成果，不得转化应用：」
-/
def check_f0cd6d75015f_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f0cd6d75015f_11 (x1 x2 x3 x4 : Bool) :
    check_f0cd6d75015f_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f0cd6d75015f_11, and_assoc]
example : (check_f0cd6d75015f_11 false false false false, check_f0cd6d75015f_11 false false false true, check_f0cd6d75015f_11 true false false false) =
    (false, true, true) := by decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文
第六十九条　科技成果完成单位应当按照规定或者约定时限完成科技成果转化奖励和报酬支付。
科技成果完成单位未规定或者未约定时限的，以转让、许可等方式转化科技成果取得转化收入的，应当在取得收入之日起六十日内支付奖励和报酬；以作价入股方式转化科技成果取得股权的，应当在股权登记或者变更时完成股权奖励。法律法规另有规定的，从其规定。
日数余量 · 「六十日内」
-/
def check_f0cd6d75015f_69 := remaining .day 60
theorem rule_f0cd6d75015f_69 (used : Nat) :
    (∃ r : Int, check_f0cd6d75015f_69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_f0cd6d75015f_69 .day 59, check_f0cd6d75015f_69 .day 60, check_f0cd6d75015f_69 .day 61, check_f0cd6d75015f_69 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文
第七十三条　科技成果转化服务机构及其从业人员在从业中故意提供虚假信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由科学技术行政部门或者有关部门依照管理职责责令改正，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；没有违法所得的，处以五万元以上十万元以下的罚款；情节严重的，由工商行政管理部门按照《中华人民共和国促进科技成果转化法》第四十八条的规定吊销营业执照。给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_f0cd6d75015f_73 := inBand 5000000 10000000
theorem rule_f0cd6d75015f_73 (fen : Nat) :
    check_f0cd6d75015f_73 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f0cd6d75015f_73 4999999, check_f0cd6d75015f_73 5000000, check_f0cd6d75015f_73 10000000, check_f0cd6d75015f_73 10000001) =
    (false, true, true, false) := by decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文
第八十条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_f0cd6d75015f_80 := reached 20190101
theorem rule_f0cd6d75015f_80 (d : Nat) (h : check_f0cd6d75015f_80 d) (later : Nat) (le : d ≤ later) :
    check_f0cd6d75015f_80 later := reached_later h le
example : ¬ check_f0cd6d75015f_80 20181231 ∧ check_f0cd6d75015f_80 20190101 := by
  unfold check_f0cd6d75015f_80 reached
  decide

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文
第五十六条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_34b61cae5968_56 := reached 20240701
theorem rule_34b61cae5968_56 (d : Nat) (h : check_34b61cae5968_56 d) (later : Nat) (le : d ≤ later) :
    check_34b61cae5968_56 later := reached_later h le
example : ¬ check_34b61cae5968_56 20240630 ∧ check_34b61cae5968_56 20240701 := by
  unfold check_34b61cae5968_56 reached
  decide

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文
第六十七条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_82476df2b9e5_67 := reached 20211201
theorem rule_82476df2b9e5_67 (d : Nat) (h : check_82476df2b9e5_67 d) (later : Nat) (le : d ≤ later) :
    check_82476df2b9e5_67 later := reached_later h le
example : ¬ check_82476df2b9e5_67 20211130 ∧ check_82476df2b9e5_67 20211201 := by
  unfold check_82476df2b9e5_67 reached
  decide

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文
第六十二条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_711c07427cd1_62 := reached 20240601
theorem rule_711c07427cd1_62 (d : Nat) (h : check_711c07427cd1_62 d) (later : Nat) (le : d ≤ later) :
    check_711c07427cd1_62 later := reached_later h le
example : ¬ check_711c07427cd1_62 20240531 ∧ check_711c07427cd1_62 20240601 := by
  unfold check_711c07427cd1_62 reached
  decide

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文
第二十六条　违反本条例规定，在火灾现场有下列行为之一，扰乱火灾现场秩序，或者拒不执行火灾现场指挥员指挥，影响灭火救援的，依照《中华人民共和国消防法》的规定处罚：
（一）拒绝消防救援机构使用水源的；
（二）有条件临时加压供水，但拒不按照火灾现场指挥员的命令加压供水的；
（三）占用、堵塞、封闭消防车通道或者占用消防车登高操作场地，拒不改正的。
任一情形 · 「违反本条例规定，在火灾现场有下列行为之一，扰乱火灾现场秩序，或者拒不执行火灾现场指挥员指挥，影响灭火救援的，依照《中华人民共和国消防法》的规定处罚：」
-/
def check_bb0f49ef4a59_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bb0f49ef4a59_26 (x1 x2 x3 : Bool) :
    check_bb0f49ef4a59_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bb0f49ef4a59_26, and_assoc]
example : (check_bb0f49ef4a59_26 false false false, check_bb0f49ef4a59_26 false false true, check_bb0f49ef4a59_26 true false false) =
    (false, true, true) := by decide

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文
第二十八条　本条例自2021年11月9日起施行。
施行日 · 「本条例自2021年11月9日起施行。」
-/
def check_bb0f49ef4a59_28 := reached 20211109
theorem rule_bb0f49ef4a59_28 (d : Nat) (h : check_bb0f49ef4a59_28 d) (later : Nat) (le : d ≤ later) :
    check_bb0f49ef4a59_28 later := reached_later h le
example : ¬ check_bb0f49ef4a59_28 20211108 ∧ check_bb0f49ef4a59_28 20211109 := by
  unfold check_bb0f49ef4a59_28 reached
  decide

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文
第二十一条　雇佣他人顶替本单位职工献血的，由县以上卫生行政部门给予警告，可并处1000元以上10000元以下罚款。对单位有关责任人员，由其上级主管部门给予行政处分。
雇佣他人顶替本人献血的，由县以上卫生行政部门给予警告，可并处100元以上1000元以下罚款。
罚款区间 · 「1000元以上10000元以下罚款」
-/
def check_ca6aba71fa52_21 := inBand 100000 1000000
theorem rule_ca6aba71fa52_21 (fen : Nat) :
    check_ca6aba71fa52_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ca6aba71fa52_21 99999, check_ca6aba71fa52_21 100000, check_ca6aba71fa52_21 1000000, check_ca6aba71fa52_21 1000001) =
    (false, true, true, false) := by decide

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文
第七十六条　养老机构违反本条例第六十八条规定，暂停、终止养老服务未妥善安置入住老年人的，由民政部门责令限期改正，并给予警告；拒不改正或者逾期未改正的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_45cf83735c66_76 := inBand 1000000 3000000
theorem rule_45cf83735c66_76 (fen : Nat) :
    check_45cf83735c66_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_45cf83735c66_76 999999, check_45cf83735c66_76 1000000, check_45cf83735c66_76 3000000, check_45cf83735c66_76 3000001) =
    (false, true, true, false) := by decide

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文
第七十八条　本条例自2026年12月1日起施行。
施行日 · 「本条例自2026年12月1日起施行。」
-/
def check_45cf83735c66_78 := reached 20261201
theorem rule_45cf83735c66_78 (d : Nat) (h : check_45cf83735c66_78 d) (later : Nat) (le : d ≤ later) :
    check_45cf83735c66_78 later := reached_later h le
example : ¬ check_45cf83735c66_78 20261130 ∧ check_45cf83735c66_78 20261201 := by
  unfold check_45cf83735c66_78 reached
  decide

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文
第三十九条　被审计对象有下列情形之一的，由单位责令改正，并对直接负责的主管人员和其他直接责任人员进行处理：
（一）拒绝接受或者不配合内部审计的；
（二）不按照要求提供与内部审计事项有关的资料，或者提供资料不及时、不真实、不完整的；
（三）拒不整改内部审计发现问题的；
（四）整改不力、屡审屡犯的；
（五）违反法律法规和国家规定的其他情形。
任一情形 · 「被审计对象有下列情形之一的，由单位责令改正，并对直接负责的主管人员和其他直接责任人员进行处理：」
-/
def check_d6cd9254226c_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d6cd9254226c_39 (x1 x2 x3 x4 x5 : Bool) :
    check_d6cd9254226c_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d6cd9254226c_39, and_assoc]
example : (check_d6cd9254226c_39 false false false false false, check_d6cd9254226c_39 false false false false true, check_d6cd9254226c_39 true false false false false) =
    (false, true, true) := by decide

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文
第四十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_d6cd9254226c_43 := reached 20260101
theorem rule_d6cd9254226c_43 (d : Nat) (h : check_d6cd9254226c_43 d) (later : Nat) (le : d ≤ later) :
    check_d6cd9254226c_43 later := reached_later h le
example : ¬ check_d6cd9254226c_43 20251231 ∧ check_d6cd9254226c_43 20260101 := by
  unfold check_d6cd9254226c_43 reached
  decide

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文
第二十七条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_3aff882d0371_27 := reached 20250701
theorem rule_3aff882d0371_27 (d : Nat) (h : check_3aff882d0371_27 d) (later : Nat) (le : d ≤ later) :
    check_3aff882d0371_27 later := reached_later h le
example : ¬ check_3aff882d0371_27 20250630 ∧ check_3aff882d0371_27 20250701 := by
  unfold check_3aff882d0371_27 reached
  decide

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文
第四十三条　拖拉机、联合收割机操作人员经过培训后，应当按照规定参加县（市、区）人民政府农业农村主管部门组织的考试。考试合格的，县（市、区）人民政府农业农村主管部门应当在二日内核发操作证件。未取得操作证件的，不得操作拖拉机、联合收割机。
从事常规农用无人驾驶航空器作业飞行活动的人员应当按照国家规定，经培训和考核合格后取得操作证书。
日数余量 · 「二日内」
-/
def check_bd4995be051a_43 := remaining .day 2
theorem rule_bd4995be051a_43 (used : Nat) :
    (∃ r : Int, check_bd4995be051a_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_bd4995be051a_43 .day 1, check_bd4995be051a_43 .day 2, check_bd4995be051a_43 .day 3, check_bd4995be051a_43 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文
第四十六条　县（市、区）人民政府农业农村主管部门应当依法定期对危及人身财产安全的农业机械进行免费实地安全检验，建立农业机械安全监督管理档案。道路交通安全法律对拖拉机的安全检验另有规定的，从其规定。
县（市、区）人民政府农业农村主管部门在安全检验中发现农业机械存在事故隐患的，应当告知其所有人停止使用并及时排除隐患。
拖拉机、联合收割机的安全检验按照国家有关规定执行，未经安全检验或者安全检验不合格的，不得使用。
联合收割机、上道路行驶的拖拉机，应当由农业机械安全监理机构或者具有机动车安全技术检测资质的机构检测并出具安全技术检测报告。检测合格的，其所有人应当在十日内到注册地县（市、区）人民政府农业农村主管部门申领检验合格标志。
日数余量 · 「十日内」
-/
def check_bd4995be051a_46 := remaining .day 10
theorem rule_bd4995be051a_46 (used : Nat) :
    (∃ r : Int, check_bd4995be051a_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_bd4995be051a_46 .day 9, check_bd4995be051a_46 .day 10, check_bd4995be051a_46 .day 11, check_bd4995be051a_46 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文
第十一条　在本省审定通过的品种有下列情形之一的，经省农作物品种审定委员会审核同意撤销审定，由省人民政府农业主管部门发布公告：
（一）在使用过程中出现不可克服严重缺陷的；
（二）种性严重退化的；
（三）失去生产利用价值的；
（四）未按照要求提供品种标准样品或者标准样品不真实的；
（五）以欺骗、伪造试验数据等不正当方式通过审定的。
任一情形 · 「在本省审定通过的品种有下列情形之一的，经省农作物品种审定委员会审核同意撤销审定，由省人民政府农业主管部门发布公告：」
-/
def check_8eec834cef52_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8eec834cef52_11 (x1 x2 x3 x4 x5 : Bool) :
    check_8eec834cef52_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8eec834cef52_11, and_assoc]
example : (check_8eec834cef52_11 false false false false false, check_8eec834cef52_11 false false false false true, check_8eec834cef52_11 true false false false false) =
    (false, true, true) := by decide

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文
第十三条　在本省引种备案的品种有下列情形之一的，由省人民政府农业主管部门撤销引种备案并发布公告：
（一）在使用过程中出现不可克服严重缺陷的；
（二）种性严重退化的；
（三）失去生产利用价值的；
（四）标准样品不真实的；
（五）以欺骗、伪造试验数据等不正当方式备案的；
（六）被原品种审定机构撤销审定的。
任一情形 · 「在本省引种备案的品种有下列情形之一的，由省人民政府农业主管部门撤销引种备案并发布公告：」
-/
def check_8eec834cef52_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8eec834cef52_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8eec834cef52_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8eec834cef52_13, and_assoc]
example : (check_8eec834cef52_13 false false false false false false, check_8eec834cef52_13 false false false false false true, check_8eec834cef52_13 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文
第十六条　有下列情形之一的农作物品种，不得发布广告、推广、销售：
（一）应当审定的农作物品种未经审定的；
（二）通过审定或者引种备案的主要农作物品种不在适宜种植区域内的；
（三）经省级以上农业主管部门公告撤销审定的；
（四）经省人民政府农业主管部门公告撤销引种备案的。
任一情形 · 「有下列情形之一的农作物品种，不得发布广告、推广、销售：」
-/
def check_8eec834cef52_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8eec834cef52_16 (x1 x2 x3 x4 : Bool) :
    check_8eec834cef52_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8eec834cef52_16, and_assoc]
example : (check_8eec834cef52_16 false false false false, check_8eec834cef52_16 false false false true, check_8eec834cef52_16 true false false false) =
    (false, true, true) := by decide

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文
第三十六条　违反本条例第十六条第二项规定，对通过审定但不在适宜种植区域内的农作物品种进行推广、销售的，由县级以上地方人民政府农业主管部门责令停止违法行为，没收违法所得和种子，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_8eec834cef52_36 := inBand 2000000 20000000
theorem rule_8eec834cef52_36 (fen : Nat) :
    check_8eec834cef52_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8eec834cef52_36 1999999, check_8eec834cef52_36 2000000, check_8eec834cef52_36 20000000, check_8eec834cef52_36 20000001) =
    (false, true, true, false) := by decide

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文
第三十八条　本条例自2018年7月1日起施行。
施行日 · 「本条例自2018年7月1日起施行。」
-/
def check_8eec834cef52_38 := reached 20180701
theorem rule_8eec834cef52_38 (d : Nat) (h : check_8eec834cef52_38 d) (later : Nat) (le : d ≤ later) :
    check_8eec834cef52_38 later := reached_later h le
example : ¬ check_8eec834cef52_38 20180630 ∧ check_8eec834cef52_38 20180701 := by
  unfold check_8eec834cef52_38 reached
  decide

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文
第六十四条　违反本条例第三十二条规定，在村道建筑控制区内修建、扩建建筑物、地面构筑物，或者在村道建筑控制区外修建的建筑物、地面构筑物以及其他设施遮挡公路标志、妨碍安全视距的，由县（市、区）人民政府交通运输主管部门责令限期拆除，可以处二百元以上二千元以下的罚款；情节严重的，可以处二千元以上五千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_a98e25c936a4_64 := inBand 20000 200000
theorem rule_a98e25c936a4_64 (fen : Nat) :
    check_a98e25c936a4_64 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_a98e25c936a4_64 19999, check_a98e25c936a4_64 20000, check_a98e25c936a4_64 200000, check_a98e25c936a4_64 200001) =
    (false, true, true, false) := by decide

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文
第六十六条　违反本条例第三十四条第一项规定，在村道上非法设卡、收费的，由县（市、区）人民政府交通运输主管部门责令改正，没收违法所得，可以处违法所得一倍以上三倍以下的罚款，没有违法所得的，可以处二千元以上一万元以下的罚款。
违反本条例第三十四条第二项、第三项规定，造成村道路面损坏、污染或者影响村道畅通的，由县（市、区）人民政府交通运输主管部门责令改正，可以处一百元以上五百元以下的罚款；情节严重的，可以处五百元以上二千元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_a98e25c936a4_66 := inBand 200000 1000000
theorem rule_a98e25c936a4_66 (fen : Nat) :
    check_a98e25c936a4_66 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a98e25c936a4_66 199999, check_a98e25c936a4_66 200000, check_a98e25c936a4_66 1000000, check_a98e25c936a4_66 1000001) =
    (false, true, true, false) := by decide

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文
第六十七条　违反本条例第三十五条第一款规定，驾驶违法超限运输车辆在农村公路上行驶的，由县（市、区）人民政府交通运输主管部门责令改正，可以处五百元以上二千元以下的罚款；情节严重的，可以处二千元以上二万元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_a98e25c936a4_67 := inBand 50000 200000
theorem rule_a98e25c936a4_67 (fen : Nat) :
    check_a98e25c936a4_67 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_a98e25c936a4_67 49999, check_a98e25c936a4_67 50000, check_a98e25c936a4_67 200000, check_a98e25c936a4_67 200001) =
    (false, true, true, false) := by decide

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文
第七十一条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_a98e25c936a4_71 := reached 20250801
theorem rule_a98e25c936a4_71 (d : Nat) (h : check_a98e25c936a4_71 d) (later : Nat) (le : d ≤ later) :
    check_a98e25c936a4_71 later := reached_later h le
example : ¬ check_a98e25c936a4_71 20250731 ∧ check_a98e25c936a4_71 20250801 := by
  unfold check_a98e25c936a4_71 reached
  decide

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文
第三十七条　县（市、区）、乡（镇）人民政府应当在财政专项扶贫资金安排到位后二十日内，将扶贫开发项目资金名称、来源、数量、项目实施单位以及查询方式向社会公开。
日数余量 · 「二十日内」
-/
def check_e3cbfb10407a_37 := remaining .day 20
theorem rule_e3cbfb10407a_37 (used : Nat) :
    (∃ r : Int, check_e3cbfb10407a_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e3cbfb10407a_37 .day 19, check_e3cbfb10407a_37 .day 20, check_e3cbfb10407a_37 .day 21, check_e3cbfb10407a_37 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文
第三十八条　农村扶贫开发项目实施单位应当在项目开工建设后二十日内建立公示牌，公开项目负责人、建设内容、规模、投资额度、主管单位及负责人、投诉联系方式等情况。
日数余量 · 「二十日内」
-/
def check_e3cbfb10407a_38 := remaining .day 20
theorem rule_e3cbfb10407a_38 (used : Nat) :
    (∃ r : Int, check_e3cbfb10407a_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e3cbfb10407a_38 .day 19, check_e3cbfb10407a_38 .day 20, check_e3cbfb10407a_38 .day 21, check_e3cbfb10407a_38 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文
第五十五条　国家机关工作人员在农村扶贫开发工作中有下列行为之一的，由其所在单位、上级主管部门或者行政监察部门依法给予行政处分，构成犯罪的，依法追究刑事责任：
（一）在扶贫开发工作中滥用职权、玩忽职守、徇私舞弊的；
（二）滞留、截留、挪用、挤占和套取扶贫款物的。
任一情形 · 「国家机关工作人员在农村扶贫开发工作中有下列行为之一的，由其所在单位、上级主管部门或者行政监察部门依法给予行政处分，构成犯罪的，依法追究刑事责任：」
-/
def check_e3cbfb10407a_55 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e3cbfb10407a_55 (x1 x2 : Bool) :
    check_e3cbfb10407a_55 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e3cbfb10407a_55]
example : (check_e3cbfb10407a_55 false false, check_e3cbfb10407a_55 false true, check_e3cbfb10407a_55 true false) =
    (false, true, true) := by decide

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文
第五十八条　违反本条例第三十八条规定，扶贫开发项目实施单位未在项目开工建设后二十日内建立公示牌的，由项目实施地县级人民政府扶贫开发项目管理部门责令限期整改，并按照有关规定处理。
日数余量 · 「二十日内」
-/
def check_e3cbfb10407a_58 := remaining .day 20
theorem rule_e3cbfb10407a_58 (used : Nat) :
    (∃ r : Int, check_e3cbfb10407a_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e3cbfb10407a_58 .day 19, check_e3cbfb10407a_58 .day 20, check_e3cbfb10407a_58 .day 21, check_e3cbfb10407a_58 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文
第三十六条　违反本条例第十二条的规定，未经验收合格使用农村机电提灌设施的，由县级以上人民政府农业机械主管部门责令停止使用;拒不停止使用的，没收违法所得，可并处相当于违法所得2至4倍的罚款;没有违法收入的，可并处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_b6471b7a2ca4_36 := inBand 500000 1000000
theorem rule_b6471b7a2ca4_36 (fen : Nat) :
    check_b6471b7a2ca4_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b6471b7a2ca4_36 499999, check_b6471b7a2ca4_36 500000, check_b6471b7a2ca4_36 1000000, check_b6471b7a2ca4_36 1000001) =
    (false, true, true, false) := by decide

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文
第三十七条　违反本条例第十三条的规定，购置、转让小于3.75千瓦农村机电提灌设备不进行登记并投入使用的，由县级以上人民政府农业机械主管部门或其委托的乡（镇）农业机械管理服务站责令纠正;拒不纠正的，可并处200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_b6471b7a2ca4_37 := inBand 20000 50000
theorem rule_b6471b7a2ca4_37 (fen : Nat) :
    check_b6471b7a2ca4_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b6471b7a2ca4_37 19999, check_b6471b7a2ca4_37 20000, check_b6471b7a2ca4_37 50000, check_b6471b7a2ca4_37 50001) =
    (false, true, true, false) := by decide

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文
第三十九条　违反本条例第二十条第一款规定的，由县级以上地方人民政府农业农村主管部门责令改正；拒不改正或者情节严重的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_feb8921bf9fd_39 := inBand 200000 2000000
theorem rule_feb8921bf9fd_39 (fen : Nat) :
    check_feb8921bf9fd_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_feb8921bf9fd_39 199999, check_feb8921bf9fd_39 200000, check_feb8921bf9fd_39 2000000, check_feb8921bf9fd_39 2000001) =
    (false, true, true, false) := by decide

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文
第四十条　违反本条例第二十九条第（一）、（二）、（三）、（四）、（六）项使用农药的，由县级人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第二十九条第（五）、（七）项规定使用农药的，由县级人民政府生态环境主管部门依照前款规定处罚。
有本条例第二十九条第（二）项规定的行为的，县级人民政府农业农村主管部门还应当没收禁用的农药。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_feb8921bf9fd_40 := inBand 5000000 10000000
theorem rule_feb8921bf9fd_40 (fen : Nat) :
    check_feb8921bf9fd_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_feb8921bf9fd_40 4999999, check_feb8921bf9fd_40 5000000, check_feb8921bf9fd_40 10000000, check_feb8921bf9fd_40 10000001) =
    (false, true, true, false) := by decide

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文
第四十二条　  本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_feb8921bf9fd_42 := reached 20210501
theorem rule_feb8921bf9fd_42 (d : Nat) (h : check_feb8921bf9fd_42 d) (later : Nat) (le : d ≤ later) :
    check_feb8921bf9fd_42 later := reached_later h le
example : ¬ check_feb8921bf9fd_42 20210430 ∧ check_feb8921bf9fd_42 20210501 := by
  unfold check_feb8921bf9fd_42 reached
  decide

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文
第十三条　禁止用人单位的下列行为：
（一）在媒体上公开发布招工信息时，不将招工简章送劳动和社会保障行政部门备案的；
（二）违反持证上岗的规定，使用未取得相应职业资格证书的劳动者从事相应工作的；
（三）招工中收取报名费、风险金、保证金或变相收取其他名目费用的；
（四）违反规定招用未满16周岁的未成年人的；
（五）安排女职工、未成年工从事禁忌劳动的；
（六）不依法签订劳动合同和集体合同的；
（七）克扣、无故拖欠职工工资的；
（八）不支付延长职工工作时间工资的；
（九）低于当地最低工资标准支付工资的；
（十）解除劳动合同后，不按规定给予职工经济补偿的；
（十一）不参加社会保险或不履行社会保险费缴纳义务的；
（十二）违反劳动和社会保障法律、法规规定的其他行为。
禁止行为 · 「禁止用人单位的下列行为：」
-/
def check_30f10677ce82_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_30f10677ce82_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_30f10677ce82_13 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_30f10677ce82_13, and_assoc]
example : (check_30f10677ce82_13 false false false false false false false false false false false false, check_30f10677ce82_13 false false false false false false false false false false false true, check_30f10677ce82_13 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文
第十四条　禁止就业中介服务机构的下列行为：
（一）为无合法证照的单位或无合法身份证件的人员提供就业中介服务；
（二）以暴力、胁迫、欺诈等方式进行就业中介服务；
（三）伪造、涂改、转让就业中介服务许可证或者以其他方式允许他人以本就业中介服务机构名义从事就业中介服务；
（四）提供虚假信息；
（五）介绍求职者从事法律、法规禁止从事的职业；
（六）未经许可从事职业培训和职业技能鉴定；
（七）为没有参加职业技能鉴定或鉴定不合格的人员申报职业资格证书；
（八）违规收费；
（九）违反劳动和社会保障法律、法规规定的其他行为。
禁止行为 · 「禁止就业中介服务机构的下列行为：」
-/
def check_30f10677ce82_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_30f10677ce82_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_30f10677ce82_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_30f10677ce82_14, and_assoc]
example : (check_30f10677ce82_14 false false false false false false false false false, check_30f10677ce82_14 false false false false false false false false true, check_30f10677ce82_14 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文
第十五条　劳动和社会保障行政部门对群众投诉、举报和在监察中发现的问题，应及时登记，进行调查，并区别不同情况按下列规定予以处理：
（一）有违反劳动和社会保障法律、法规事实，需要作出行政处理或行政处罚的，从登记之日起5个工作日内立案；
（二）不属于劳动和社会保障行政部门职权范围内的，告知当事人向有关机关反映；
（三）属于劳动争议纠纷的，告知当事人可依法申请调解、仲裁或提起诉讼；
（四）违法行为涉嫌构成犯罪的，移送司法机关处理。
工作日数余量 · 「5个工作日内」
-/
def check_30f10677ce82_15 := remaining .workday 5
theorem rule_30f10677ce82_15 (used : Nat) :
    (∃ r : Int, check_30f10677ce82_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_30f10677ce82_15 .workday 4, check_30f10677ce82_15 .workday 5, check_30f10677ce82_15 .workday 6, check_30f10677ce82_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文
第十七条　劳动和社会保障行政部门查处违反劳动和社会保障法律、法规的行为，应按照下列程序进行：
（一）立案；
（二）调查取证；
（三）根据查证的违法事实，依据有关法律、法规，提出行政处理或行政处罚意见；
（四）告知当事人已查证的事实和拟作出的行政处罚决定、理由、依据，以及告知当事人可在一定期限内陈述和申辩的权利；
（五）听取当事人陈述和申辩，对当事人新提出的事实、证据进行复核；
（六）依法作出行政处理或行政处罚决定，并制作行政处理决定书或行政处罚决定书；
（七）行政处理决定书或行政处罚决定书应当在宣告后当场交付当事人，当事人不在场的，应当在7个工作日内依照民事诉讼法的有关规定送达当事人。
工作日数余量 · 「7个工作日内」
-/
def check_30f10677ce82_17 := remaining .workday 7
theorem rule_30f10677ce82_17 (used : Nat) :
    (∃ r : Int, check_30f10677ce82_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_30f10677ce82_17 .workday 6, check_30f10677ce82_17 .workday 7, check_30f10677ce82_17 .workday 8, check_30f10677ce82_17 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文
第十八条　劳动和社会保障行政部门在其职权范围内作出责令停业、吊销许可证、处以较大数额罚款等重大行政处罚决定之前，应告知当事人有要求听证的权利；当事人要求听证的，劳动和社会保障行政部门应依法组织听证。劳动和社会保障行政部门作出的重大行政处罚，应当在作出处罚决定之日起10个工作日内报送上一级劳动和社会保障行政部门和同级人民政府备案。
工作日数余量 · 「10个工作日内」
-/
def check_30f10677ce82_18 := remaining .workday 10
theorem rule_30f10677ce82_18 (used : Nat) :
    (∃ r : Int, check_30f10677ce82_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_30f10677ce82_18 .workday 9, check_30f10677ce82_18 .workday 10, check_30f10677ce82_18 .workday 11, check_30f10677ce82_18 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文
第十九条　劳动和社会保障行政部门查处违反劳动和社会保障法律、法规规定的案件，应当从立案之日起30个工作日内结案；情况复杂或交通不便的，经劳动和社会保障行政部门负责人批准，可以延长至60个工作日。
工作日数余量 · 「30个工作日内」
-/
def check_30f10677ce82_19 := remaining .workday 30
theorem rule_30f10677ce82_19 (used : Nat) :
    (∃ r : Int, check_30f10677ce82_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_30f10677ce82_19 .workday 29, check_30f10677ce82_19 .workday 30, check_30f10677ce82_19 .workday 31, check_30f10677ce82_19 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文
第二十一条　就业中介服务机构有本条例第十四条第（一）至（七）项所列行为之一的，由县级以上劳动和社会保障行政部门责令改正，没收违法所得，并可对单位处3000元以上3万元以下罚款，对单位负责人和直接责任人处500元以上5000元以下罚款。其中有本条例第十四条第（一）至（五）项所列行为之一的，审批机关还可依法吊销其办学、职业介绍、职业技能鉴定许可证。
有本条例第十四条第（八）项所列行为的，由物价行政管理部门给予相应处罚。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_30f10677ce82_21 := inBand 300000 3000000
theorem rule_30f10677ce82_21 (fen : Nat) :
    check_30f10677ce82_21 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_30f10677ce82_21 299999, check_30f10677ce82_21 300000, check_30f10677ce82_21 3000000, check_30f10677ce82_21 3000001) =
    (false, true, true, false) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第二十三条　申请医疗机构执业登记，应当具备下列条件：
（一）按照规定应当办理设置医疗机构批准书的，已取得设置医疗机构批准书；
（二）符合医疗机构的基本标准；
（三）有符合规定的名称、组织机构和场所；
（四）有与其开展的业务相适应的经费、设施、设备和医疗卫生人员；
（五）有相应的规章制度；
（六）能够独立承担民事责任。
全部条件 · 「申请医疗机构执业登记，应当具备下列条件：」
-/
def check_c250768a7f1e_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_c250768a7f1e_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c250768a7f1e_23 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_c250768a7f1e_23, and_assoc]
example : (check_c250768a7f1e_23 true true true true true true, check_c250768a7f1e_23 true true true true true false, check_c250768a7f1e_23 false true true true true true) =
    (true, false, false) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第二十五条　县级以上地方人民政府卫生健康主管部门自受理执业登记申请之日起四十五日内，依照规定进行审核。审核合格的，予以登记，发给医疗机构执业许可证；审核不合格的，将审核结果以书面形式通知申请人，并说明理由。
日数余量 · 「自受理执业登记申请之日起四十五日内」
-/
def check_c250768a7f1e_25 := remaining .day 45
theorem rule_c250768a7f1e_25 (used : Nat) :
    (∃ r : Int, check_c250768a7f1e_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_c250768a7f1e_25 .day 44, check_c250768a7f1e_25 .day 45, check_c250768a7f1e_25 .day 46, check_c250768a7f1e_25 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第二十七条　医疗机构应当按照国家有关规定在校验期满前三个月向登记机关申请校验。登记机关应当在受理校验申请之日起三十日内完成校验审查，做出校验结论，办理相应的校验执业登记手续。
日数余量 · 「三十日内」
-/
def check_c250768a7f1e_27 := remaining .day 30
theorem rule_c250768a7f1e_27 (used : Nat) :
    (∃ r : Int, check_c250768a7f1e_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c250768a7f1e_27 .day 29, check_c250768a7f1e_27 .day 30, check_c250768a7f1e_27 .day 31, check_c250768a7f1e_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第五十六条　禁止下列行为：
（一）实施暴力或者以暴力威胁、要挟医疗机构，实施敲诈勒索，或者在医疗机构寻衅滋事；
（二）聚众闹事、围堵医疗机构，强占或者冲击医疗机构执业场所；
（三）侮辱、威胁、恐吓、谩骂、伤害医疗机构工作人员，或者非法限制其人身自由；
（四）盗窃、抢夺、故意损毁、隐匿医疗机构的医疗设施及病历、档案等重要资料；
（五）其他扰乱医疗机构正常秩序、威胁医疗机构工作人员人身安全的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_c250768a7f1e_56 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c250768a7f1e_56 (x1 x2 x3 x4 x5 : Bool) :
    check_c250768a7f1e_56 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c250768a7f1e_56, and_assoc]
example : (check_c250768a7f1e_56 false false false false false, check_c250768a7f1e_56 false false false false true, check_c250768a7f1e_56 true false false false false) =
    (false, true, true) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第七十一条　违反本条例第二十九条第二款规定，诊疗活动超出登记或者备案范围的，由县级以上地方人民政府卫生健康主管部门予以警告、责令改正，没收违法所得，并可以根据情节处一万元以上十万元以下的罚款；情节严重的，吊销医疗机构执业许可证或者责令停止执业活动。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c250768a7f1e_71 := inBand 1000000 10000000
theorem rule_c250768a7f1e_71 (fen : Nat) :
    check_c250768a7f1e_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c250768a7f1e_71 999999, check_c250768a7f1e_71 1000000, check_c250768a7f1e_71 10000000, check_c250768a7f1e_71 10000001) =
    (false, true, true, false) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第七十三条　违反本条例第三十三条规定的，由县级以上地方人民政府卫生健康主管部门责令限期改正，可以并处一万元以上十万元以下的罚款；情节严重的，吊销医疗机构执业许可证或者责令停止执业活动。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c250768a7f1e_73 := inBand 1000000 10000000
theorem rule_c250768a7f1e_73 (fen : Nat) :
    check_c250768a7f1e_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c250768a7f1e_73 999999, check_c250768a7f1e_73 1000000, check_c250768a7f1e_73 10000000, check_c250768a7f1e_73 10000001) =
    (false, true, true, false) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第七十四条　违反本条例第四十二条第一款规定，医疗机构篡改、伪造、隐匿、销毁病历资料的，由县级以上地方人民政府卫生健康主管部门责令改正，给予警告；对负有责任的主管人员和其他直接责任人员依法给予处分；情节严重的，依法予以处理。
违反本条例第四十二条第二款规定，出具虚假证明文件的，由县级以上地方人民政府卫生健康主管部门予以警告；对造成危害后果的，可以处一万元以上十万元以下的罚款；对直接责任人员由所在单位或者上级机关给予处分。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c250768a7f1e_74 := inBand 1000000 10000000
theorem rule_c250768a7f1e_74 (fen : Nat) :
    check_c250768a7f1e_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c250768a7f1e_74 999999, check_c250768a7f1e_74 1000000, check_c250768a7f1e_74 10000000, check_c250768a7f1e_74 10000001) =
    (false, true, true, false) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文
第七十六条　违反本条例规定，医疗机构的医疗信息安全制度、保障措施不健全，导致医疗信息泄露，或者医疗质量管理和医疗技术管理制度、安全措施不健全的，由县级以上地方人民政府卫生健康等主管部门责令改正，给予警告，并处一万元以上五万元以下的罚款；情节严重的，可以责令停止相应执业活动，对直接负责的主管人员和其他直接责任人员依法追究法律责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_c250768a7f1e_76 := inBand 1000000 5000000
theorem rule_c250768a7f1e_76 (fen : Nat) :
    check_c250768a7f1e_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c250768a7f1e_76 999999, check_c250768a7f1e_76 1000000, check_c250768a7f1e_76 5000000, check_c250768a7f1e_76 5000001) =
    (false, true, true, false) := by decide

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文
第十九条　具有下列情形之一，在正常情况下足以防止商业秘密泄露的，应当认定权利人采取了相应保密措施：
（一）签订保密协议或者在合同中约定保密义务的；
（二）通过章程、培训、规章制度、书面告知等方式，对能够接触、获取商业秘密的员工、前员工、供应商、客户、来访者等提出保密要求的；
（三）对涉密的厂房、车间等生产经营场所限制来访者或者进行区分管理的；
（四）以标记、分类、隔离、加密、封存、限制能够接触或者获取的人员范围等方式，对商业秘密及其载体进行区分和管理的；
（五）对能够接触、获取商业秘密的计算机设备、电子设备、网络设备、存储设备、软件等，采取禁止或者限制使用、访问、存储、复制等措施的；
（六）要求离职员工登记、返还、清除、销毁其接触或者获取的商业秘密及其载体，继续承担保密义务的；
（七）采取其他合理保密措施的。
任一情形 · 「具有下列情形之一，在正常情况下足以防止商业秘密泄露的，应当认定权利人采取了相应保密措施：」
-/
def check_4b3d5bda42de_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4b3d5bda42de_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4b3d5bda42de_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4b3d5bda42de_19, and_assoc]
example : (check_4b3d5bda42de_19 false false false false false false false, check_4b3d5bda42de_19 false false false false false false true, check_4b3d5bda42de_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文
第三十五条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_32913db28e93_35 := reached 20200101
theorem rule_32913db28e93_35 (d : Nat) (h : check_32913db28e93_35 d) (later : Nat) (le : d ≤ later) :
    check_32913db28e93_35 later := reached_later h le
example : ¬ check_32913db28e93_35 20191231 ∧ check_32913db28e93_35 20200101 := by
  unfold check_32913db28e93_35 reached
  decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文
第二十三条　古树名木遭受有害生物、自然损害、人为损害或者生长异常的，日常养护责任人应当及时报告所在地县（市、区）人民政府古树名木主管部门处理。
县（市、区）人民政府古树名木主管部门应当在接到报告后五个工作日内，组织专家和技术人员现场调查，查明原因和责任，采取抢救、治理、复壮等措施。
工作日数余量 · 「五个工作日内」
-/
def check_b4d576b45b1a_23 := remaining .workday 5
theorem rule_b4d576b45b1a_23 (used : Nat) :
    (∃ r : Int, check_b4d576b45b1a_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b4d576b45b1a_23 .workday 4, check_b4d576b45b1a_23 .workday 5, check_b4d576b45b1a_23 .workday 6, check_b4d576b45b1a_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文
第二十七条　禁止下列损害古树名木的行为：
（一）擅自砍伐；
（二）擅自移植；
（三）刻划、钉钉、攀爬、折枝、挖根、剥树皮，在古树名木上缠绕、悬挂重物或者以树干为支撑物；
（四）在古树名木保护范围内非通透性硬化地面、敷设管线、架设电线、挖坑取土、非保护性填土、烧火、排烟、采石取沙、倾倒污水垃圾、堆放或者倾倒易燃易爆、有毒有害物品；
（五）其他损害古树名木正常生长的行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_b4d576b45b1a_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b4d576b45b1a_27 (x1 x2 x3 x4 x5 : Bool) :
    check_b4d576b45b1a_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b4d576b45b1a_27, and_assoc]
example : (check_b4d576b45b1a_27 false false false false false, check_b4d576b45b1a_27 false false false false true, check_b4d576b45b1a_27 true false false false false) =
    (false, true, true) := by decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文
第三十九条　违反本条例第二十六条第三款规定，擅自移动或者损毁古树名木保护牌以及保护设施的，由县（市、区）人民政府古树名木主管部门责令停止违法行为，限期恢复原状；逾期未恢复原状的，处五百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_b4d576b45b1a_39 := inBand 50000 100000
theorem rule_b4d576b45b1a_39 (fen : Nat) :
    check_b4d576b45b1a_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b4d576b45b1a_39 49999, check_b4d576b45b1a_39 50000, check_b4d576b45b1a_39 100000, check_b4d576b45b1a_39 100001) =
    (false, true, true, false) := by decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文
第四十条　违反本条例第二十七条第一项、第二项规定，擅自砍伐或者擅自移植古树名木，由县（市、区）人民政府古树名木主管部门责令停止违法行为，有违法所得的予以没收，并按照以下规定处以罚款：
（一）擅自砍伐一级古树或者名木的，每株处一百万元以上二百万元以下的罚款；擅自砍伐二级古树的，每株处五十万元以上一百万元以下的罚款；擅自砍伐三级古树的，每株处十万元以上五十万元以下的罚款。
（二）擅自移植一级古树或者名木的，每株处五万元以上十万元以下的罚款；擅自移植二级古树的，每株处三万元以上五万元以下的罚款；擅自移植三级古树的，每株处一万元以上三万元以下的罚款；擅自移植古树名木造成死亡的，依照第一项的规定处罚。
罚款区间 · 「一百万元以上二百万元以下的罚款」
-/
def check_b4d576b45b1a_40 := inBand 100000000 200000000
theorem rule_b4d576b45b1a_40 (fen : Nat) :
    check_b4d576b45b1a_40 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 100000000 :=
  offset_iff 100000000 200000000 fen (by decide)
example : (check_b4d576b45b1a_40 99999999, check_b4d576b45b1a_40 100000000, check_b4d576b45b1a_40 200000000, check_b4d576b45b1a_40 200000001) =
    (false, true, true, false) := by decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文
第四十一条　违反本条例第二十七条第三项、第四项、第五项规定，有下列行为之一的，由县（市、区）人民政府古树名木主管部门责令停止违法行为，限期恢复原状或者采取补救措施，并根据古树名木等级按照下列规定处以罚款：
（一）剥损树皮、挖根的，处五千元以上三万元以下的罚款；
（二）在古树名木保护范围内新建、扩建建（构）筑物、敷设管线、架设电线、非通透性硬化树干周围地面、挖坑取土、采石取沙、非保护性填土的，处三千元以上二万元以下的罚款；
（三）在古树名木保护范围内烧火、排烟、倾倒污水、堆放或者倾倒易燃易爆、有毒有害物品的，处一千元以上五千元以下的罚款；
（四）刻划、钉钉、攀爬、折枝的，在古树名木上缠绕、悬挂重物或者使用树干作支撑物以及其他损害古树名木生长的行为的，处五百元以上一千元以下的罚款。
有前款违法行为导致古树名木死亡的，依照本条例第四十条第一项的规定处罚。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_b4d576b45b1a_41 := inBand 500000 3000000
theorem rule_b4d576b45b1a_41 (fen : Nat) :
    check_b4d576b45b1a_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_b4d576b45b1a_41 499999, check_b4d576b45b1a_41 500000, check_b4d576b45b1a_41 3000000, check_b4d576b45b1a_41 3000001) =
    (false, true, true, false) := by decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文
第四十二条　违反本条例第二十八条规定，未制定保护方案或者未采取避让措施，涉及一级古树或者名木的，每株处三万元以上五万元以下的罚款；涉及二级古树的，每株处二万元以上三万元以下的罚款；涉及三级古树的，每株处一万元以上二万元以下的罚款。
未制定保护方案或者未采取避让措施造成古树名木死亡的，依照本条例第四十条第一项的规定处罚。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_b4d576b45b1a_42 := inBand 3000000 5000000
theorem rule_b4d576b45b1a_42 (fen : Nat) :
    check_b4d576b45b1a_42 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_b4d576b45b1a_42 2999999, check_b4d576b45b1a_42 3000000, check_b4d576b45b1a_42 5000000, check_b4d576b45b1a_42 5000001) =
    (false, true, true, false) := by decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文
第四十四条　县级以上地方人民政府古树名木主管部门和相关部门违反本条例规定，有下列情形之一的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法处理：
（一）未依法履行古树名木保护与监督管理职责的；
（二）违法批准移植、砍伐古树名木的；
（三）其他滥用职权、徇私舞弊、玩忽职守行为的。
任一情形 · 「县级以上地方人民政府古树名木主管部门和相关部门违反本条例规定，有下列情形之一的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法处理：」
-/
def check_b4d576b45b1a_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b4d576b45b1a_44 (x1 x2 x3 : Bool) :
    check_b4d576b45b1a_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b4d576b45b1a_44, and_assoc]
example : (check_b4d576b45b1a_44 false false false, check_b4d576b45b1a_44 false false true, check_b4d576b45b1a_44 true false false) =
    (false, true, true) := by decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文
第四十五条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_b4d576b45b1a_45 := reached 20200101
theorem rule_b4d576b45b1a_45 (d : Nat) (h : check_b4d576b45b1a_45 d) (later : Nat) (le : d ≤ later) :
    check_b4d576b45b1a_45 later := reached_later h le
example : ¬ check_b4d576b45b1a_45 20191231 ∧ check_b4d576b45b1a_45 20200101 := by
  unfold check_b4d576b45b1a_45 reached
  decide

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文
第三十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_6e8a1f28d88d_34 := reached 20260101
theorem rule_6e8a1f28d88d_34 (d : Nat) (h : check_6e8a1f28d88d_34 d) (later : Nat) (le : d ≤ later) :
    check_6e8a1f28d88d_34 later := reached_later h le
example : ¬ check_6e8a1f28d88d_34 20251231 ∧ check_6e8a1f28d88d_34 20260101 := by
  unfold check_6e8a1f28d88d_34 reached
  decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文
第十三条　司法鉴定机构有下列情形之一的，省司法行政部门应当依法办理注销登记手续：
（一）依法申请终止司法鉴定活动的；
（二）自愿解散或者停业的；
（三）登记事项发生变化，不符合设立条件的；
（四）司法鉴定许可证有效期届满未延续的；
（五）已经被依法撤销司法鉴定机构登记的；
（六）法律、法规规定的其他情形。
任一情形 · 「司法鉴定机构有下列情形之一的，省司法行政部门应当依法办理注销登记手续：」
-/
def check_7268988f6dfc_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7268988f6dfc_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7268988f6dfc_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7268988f6dfc_13, and_assoc]
example : (check_7268988f6dfc_13 false false false false false false, check_7268988f6dfc_13 false false false false false true, check_7268988f6dfc_13 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文
第十七条　有下列情形之一的人员，不予司法鉴定人登记：
（一）因故意犯罪或者职务过失犯罪受过刑事处罚的；
（二）受过开除公职处分的；
（三）已经被依法撤销司法鉴定人登记的；
（四）所申请执业的司法鉴定机构受到停业处罚，处罚期未满的；
（五）无民事行为能力或者限制民事行为能力的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的人员，不予司法鉴定人登记：」
-/
def check_7268988f6dfc_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7268988f6dfc_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7268988f6dfc_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7268988f6dfc_17, and_assoc]
example : (check_7268988f6dfc_17 false false false false false false, check_7268988f6dfc_17 false false false false false true, check_7268988f6dfc_17 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文
第十八条　个人申请司法鉴定人登记的，由拟执业的司法鉴定机构向省司法行政部门提交申请材料。省司法行政部门应当依法受理，自受理申请之日起二十日内完成审核并作出决定。符合条件的予以登记，依法颁发司法鉴定人执业证；不符合条件的，不予登记，书面告知申请人并说明理由。
省司法行政部门组织专家对申请人进行执业能力测试，测试时间不计入前款规定的期限。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_7268988f6dfc_18 := remaining .day 20
theorem rule_7268988f6dfc_18 (used : Nat) :
    (∃ r : Int, check_7268988f6dfc_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_7268988f6dfc_18 .day 19, check_7268988f6dfc_18 .day 20, check_7268988f6dfc_18 .day 21, check_7268988f6dfc_18 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文
第十四条　规范性文件应当自公布之日起三十日内报送备案。
规范性文件报送备案材料包括备案报告、相关公告、规范性文件正式文本、有关修改或者废止的决定、起草或者修改情况的说明、制定或者修改的主要依据以及其他参考资料等。
制定机关应当按照规定的格式标准和要求一并报送纸质备案材料及其电子文本。电子文本应当通过备案审查信息平台报送。
日数余量 · 「自公布之日起三十日内」
-/
def check_7247cfc6f78e_14 := remaining .day 30
theorem rule_7247cfc6f78e_14 (used : Nat) :
    (∃ r : Int, check_7247cfc6f78e_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7247cfc6f78e_14 .day 29, check_7247cfc6f78e_14 .day 30, check_7247cfc6f78e_14 .day 31, check_7247cfc6f78e_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文
第十五条　备案审查工作机构应当自收到备案材料之日起十日内进行形式审查，对符合备案要求的，予以登记，并通过备案审查信息平台反馈电子回执。
对不属于本条例规定的备案范围的规范性文件，备案审查工作机构以电子指令形式予以退回并说明理由。对不符合备案要求的，备案审查工作机构暂缓办理备案登记，并通知制定机关补充报送备案材料或者重新报送备案；制定机关应当自收到通知之日起十日内补充报送备案材料或者重新报送备案。
日数余量 · 「自收到备案材料之日起十日内」
-/
def check_7247cfc6f78e_15 := remaining .day 10
theorem rule_7247cfc6f78e_15 (used : Nat) :
    (∃ r : Int, check_7247cfc6f78e_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7247cfc6f78e_15 .day 9, check_7247cfc6f78e_15 .day 10, check_7247cfc6f78e_15 .day 11, check_7247cfc6f78e_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文
第二十条　有备案审查职能的其他国家机关（以下称其他备案审查机关）移送应当由人民代表大会常务委员会审查处理的审查要求、审查建议的，由备案审查工作机构审查处理。
县级以上地方各级人民代表大会常务委员会收到对本级人民政府的工作部门制定的规范性文件提出的审查要求、审查建议的，可以开展审查，或者移送本级人民政府审查。
对不属于本级人民代表大会常务委员会审查范围的审查要求、审查建议，备案审查工作机构应当自收到之日起十日内移送有关备案审查机关处理。备案审查工作机构在移送审查要求、审查建议时，可以向有关机关提出研究处理的意见和建议。
日数余量 · 「自收到之日起十日内」
-/
def check_7247cfc6f78e_20 := remaining .day 10
theorem rule_7247cfc6f78e_20 (used : Nat) :
    (∃ r : Int, check_7247cfc6f78e_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7247cfc6f78e_20 .day 9, check_7247cfc6f78e_20 .day 10, check_7247cfc6f78e_20 .day 11, check_7247cfc6f78e_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文
第二十二条　有下列情形之一的，县级以上地方各级人民代表大会常务委员会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整；
（二）涉及重要法律、法规实施；
（三）涉及人民群众切身利益和社会普遍关注的重大问题；
（四）发现特定领域或者相关类别的规范性文件存在共性问题；
（五）上级人民代表大会及其常务委员会要求开展专项审查；
（六）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，县级以上地方各级人民代表大会常务委员会可以对相关规范性文件进行专项审查：」
-/
def check_7247cfc6f78e_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7247cfc6f78e_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7247cfc6f78e_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7247cfc6f78e_22, and_assoc]
example : (check_7247cfc6f78e_22 false false false false false false, check_7247cfc6f78e_22 false false false false false true, check_7247cfc6f78e_22 true false false false false false) =
    (false, true, true) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文
第二十九条　对备案登记的规范性文件，备案审查工作机构应当进行主动审查，并自备案登记之日起五个工作日内，按照职责分工，分送相关专工委开展同步审查。
开展依申请审查、移送审查、专项审查、联合审查，备案审查工作机构可以将规范性文件分送相关专工委审查。
工作日数余量 · 「自备案登记之日起五个工作日内」
-/
def check_7247cfc6f78e_29 := remaining .workday 5
theorem rule_7247cfc6f78e_29 (used : Nat) :
    (∃ r : Int, check_7247cfc6f78e_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7247cfc6f78e_29 .workday 4, check_7247cfc6f78e_29 .workday 5, check_7247cfc6f78e_29 .workday 6, check_7247cfc6f78e_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文
第三十条　对规范性文件开展主动审查，备案审查工作机构应当自备案登记之日起三个月内完成审查工作。有特殊情况需要延长的，应当经备案审查工作机构负责人批准，延长期限一般不得超过三个月。
相关专工委对分送的规范性文件应当在三十日内提出书面审查意见；有特殊情况需要延长的，应当经相关专工委负责人批准并及时告知备案审查工作机构，延长期限不得超过三十日。相关专工委审查结束后，将书面审查意见反馈备案审查工作机构。
日数余量 · 「三十日内」
-/
def check_7247cfc6f78e_30 := remaining .day 30
theorem rule_7247cfc6f78e_30 (used : Nat) :
    (∃ r : Int, check_7247cfc6f78e_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7247cfc6f78e_30 .day 29, check_7247cfc6f78e_30 .day 30, check_7247cfc6f78e_30 .day 31, check_7247cfc6f78e_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文
第三十一条　国家机关、社会组织、企业事业单位和公民提出审查要求、审查建议，应当写明要求或者建议审查的规范性文件的名称、审查的事项和理由、审查要求或者审查建议提起人的基本信息等内容。
备案审查工作机构负责对审查要求、审查建议进行接收、登记。审查要求、审查建议的内容不完整的，备案审查工作机构应当自收到审查要求、审查建议之日起五个工作日内告知审查要求、审查建议提起人予以补充完整。对不属于规范性文件的，告知审查要求、审查建议提起人不予登记。
对属于本级人民代表大会常务委员会审查范围的审查要求，备案审查工作机构应当分送相关专工委进行审查，并及时组织研究处理、提出意见。对属于本级人民代表大会常务委员会审查范围的审查建议，备案审查工作机构应当及时研究处理、提出意见，必要时分送相关专工委进行审查。备案审查工作机构、相关专工委可以向审查要求、审查建议提起人询问有关情况、要求补充有关材料。
工作日数余量 · 「自收到审查要求、审查建议之日起五个工作日内」
-/
def check_7247cfc6f78e_31 := remaining .workday 5
theorem rule_7247cfc6f78e_31 (used : Nat) :
    (∃ r : Int, check_7247cfc6f78e_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7247cfc6f78e_31 .workday 4, check_7247cfc6f78e_31 .workday 5, check_7247cfc6f78e_31 .workday 6, check_7247cfc6f78e_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文
第三十二条　经备案审查工作机构研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前对建议审查的同一事项进行过审查，已有审查结论；
（三）建议审查的规范性文件相关规定已经修改或者废止；
（四）此前已就建议审查的规范性文件与制定机关作过沟通，制定机关明确表示同意修改或者废止；
（五）其他不需启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def check_7247cfc6f78e_32 := remaining .day 10
theorem rule_7247cfc6f78e_32 (used : Nat) :
    (∃ r : Int, check_7247cfc6f78e_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7247cfc6f78e_32 .day 9, check_7247cfc6f78e_32 .day 10, check_7247cfc6f78e_32 .day 11, check_7247cfc6f78e_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文
第四十一条　经人民代表大会常务委员会会议审议，认为规范性文件存在本条例第二十五条至第二十七条所列情形之一，予以撤销的，人民代表大会常务委员会作出的撤销决定，应当向社会公布；人民代表大会常务委员会要求修改、废止、清理或者撤销规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向人民代表大会常务委员会书面报告。
日数余量 · 「三十日内」
-/
def check_7247cfc6f78e_41 := remaining .day 30
theorem rule_7247cfc6f78e_41 (used : Nat) :
    (∃ r : Int, check_7247cfc6f78e_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7247cfc6f78e_41 .day 29, check_7247cfc6f78e_41 .day 30, check_7247cfc6f78e_41 .day 31, check_7247cfc6f78e_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文
第五十三条　备案审查工作机构应当每年向本级人民代表大会常务委员会报告上一年度备案审查工作情况，由常务委员会会议审议。
备案审查工作报告应当包括规范性文件报送备案的情况、开展审查的情况、审查中发现的主要问题、纠正处理的情况、备案审查制度和能力建设情况、下一步工作计划等内容。备案审查工作机构应当将相关专工委开展审查等工作的情况纳入备案审查工作报告。
备案审查工作报告根据常务委员会组成人员的审议意见修改后在本级人民代表大会常务委员会公报和门户网站上公开。规范性文件备案审查的典型案例应当向社会公开。
备案审查工作机构应当自备案审查工作报告审议结束之日起三十日内将本级人民代表大会常务委员会听取和审议备案审查工作报告的情况，书面报送上一级人民代表大会常务委员会。
日数余量 · 「自备案审查工作报告审议结束之日起三十日内」
-/
def check_7247cfc6f78e_53 := remaining .day 30
theorem rule_7247cfc6f78e_53 (used : Nat) :
    (∃ r : Int, check_7247cfc6f78e_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7247cfc6f78e_53 .day 29, check_7247cfc6f78e_53 .day 30, check_7247cfc6f78e_53 .day 31, check_7247cfc6f78e_53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文
第九十九条　违反本条例规定，未按照规定设置下泄生态流量在线监控、监测装置，未按照规定与水行政主管部门的监管平台联网的，由县级以上地方人民政府水行政主管部门责令限期改正，处二万元以上二十万元以下罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_2776517efd7d_99 := inBand 2000000 20000000
theorem rule_2776517efd7d_99 (fen : Nat) :
    check_2776517efd7d_99 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_2776517efd7d_99 1999999, check_2776517efd7d_99 2000000, check_2776517efd7d_99 20000000, check_2776517efd7d_99 20000001) =
    (false, true, true, false) := by decide

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文
第一百条　违反本条例规定，在嘉陵江流域未依法取得许可从事采砂活动，或者在禁止采砂区和禁止采砂期从事采砂活动的，由县级以上地方人民政府水行政主管部门责令停止违法行为，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额二倍以上二十倍以下罚款；货值金额不足十万元的，并处二十万元以上二百万元以下罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_2776517efd7d_100 := inBand 20000000 200000000
theorem rule_2776517efd7d_100 (fen : Nat) :
    check_2776517efd7d_100 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_2776517efd7d_100 19999999, check_2776517efd7d_100 20000000, check_2776517efd7d_100 200000000, check_2776517efd7d_100 200000001) =
    (false, true, true, false) := by decide

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文
第一百零一条　违反本条例规定，未按照规定对医疗卫生机构、传染病疫情防控期间集中医学观察点产生的污水、传染病病人或者疑似传染病病人的排泄物，进行严格消毒，或者未达到国家规定的排放标准，排入污水处理系统的，由卫生健康主管部门或者生态环境主管部门按照各自的职责责令限期改正，给予警告，并处五千元以上一万元以下罚款；逾期不改正的，处一万元以上三万元以下罚款；造成传染病传播或者环境污染事故的，由原发证部门暂扣或者吊销执业许可证件或者经营许可证件；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_2776517efd7d_101 := inBand 500000 1000000
theorem rule_2776517efd7d_101 (fen : Nat) :
    check_2776517efd7d_101 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_2776517efd7d_101 499999, check_2776517efd7d_101 500000, check_2776517efd7d_101 1000000, check_2776517efd7d_101 1000001) =
    (false, true, true, false) := by decide

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文
第一百零三条　违反本条例规定，有下列行为之一的，由负责海事管理的机构按下列规定处罚：
（一）船舶装载运输油类或者有毒货物，未制定防止船舶溢漏应急预案的，或者未采取防溢流、防渗漏、防坠落等措施的；发生海损事故或者货物落水事故未立即采取措施控制和消除污染以及迟报、谎报、漏报、瞒报的，责令停止违法行为，处一万元以上十万元以下罚款；造成水污染的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下罚款；逾期不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由船舶经营者承担；
（二）船舶经营者未将餐厨垃圾贮存在专门的容器中，收集上岸集中处置的，或者未如实记录处置情况的，责令改正，处五千元以上五万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由负责海事管理的机构按下列规定处罚：」
-/
def check_2776517efd7d_103 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2776517efd7d_103 (x1 x2 : Bool) :
    check_2776517efd7d_103 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2776517efd7d_103]
example : (check_2776517efd7d_103 false false, check_2776517efd7d_103 false true, check_2776517efd7d_103 true false) =
    (false, true, true) := by decide

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文
第五十二条　违反本条例第三十五条第二款规定，擅自倾倒实验室产生的不属于危险废物的固体废物、擅自弃置或者填埋过期、失效及多余药剂的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_4c3f3d7c25e8_52 := inBand 10000000 100000000
theorem rule_4c3f3d7c25e8_52 (fen : Nat) :
    check_4c3f3d7c25e8_52 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_4c3f3d7c25e8_52 9999999, check_4c3f3d7c25e8_52 10000000, check_4c3f3d7c25e8_52 100000000, check_4c3f3d7c25e8_52 100000001) =
    (false, true, true, false) := by decide

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文
第五十三条　违反本条例第四十三条规定，从事收集、贮存、利用、处置危险废物经营活动的单位未按照规定安装设施实施在线监控的，由生态环境主管部门责令限期改正，并处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_4c3f3d7c25e8_53 := inBand 2000000 10000000
theorem rule_4c3f3d7c25e8_53 (fen : Nat) :
    check_4c3f3d7c25e8_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4c3f3d7c25e8_53 1999999, check_4c3f3d7c25e8_53 2000000, check_4c3f3d7c25e8_53 10000000, check_4c3f3d7c25e8_53 10000001) =
    (false, true, true, false) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第九条　必须招标的项目，有下列情形之一的，招标人经项目审批部门核准可以采用邀请招标，其中属省重点项目的，应经省人民政府批准：
（一）因技术复杂或者有特殊要求，只有少数潜在投标人可供选择的；
（二）受自然地域环境限制的；
（三）涉及国家安全、国家秘密的；
（四）采用公开招标的费用占项目总投资的比例过大的；
（五）法律、法规、规章规定不宜公开招标的。
任一情形 · 「必须招标的项目，有下列情形之一的，招标人经项目审批部门核准可以采用邀请招标，其中属省重点项目的，应经省人民政府批准：」
-/
def check_14484e8f536d_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_14484e8f536d_9 (x1 x2 x3 x4 x5 : Bool) :
    check_14484e8f536d_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_14484e8f536d_9, and_assoc]
example : (check_14484e8f536d_9 false false false false false, check_14484e8f536d_9 false false false false true, check_14484e8f536d_9 true false false false false) =
    (false, true, true) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第十一条　招标人拟自行招标的，应当具有编制招标文件和组织评标的能力。
有下列情形之一的，不得自行招标：
（一）招标人是对该项目具有行政监督职能的主管部门的；
（二）行政主管部门的工作人员在招标项目中担任主要负责人的；
（三）招标人在最近3年内，在实施项目招标活动中有过违法行为的。
任一情形 · 「有下列情形之一的，不得自行招标：」
-/
def check_14484e8f536d_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_14484e8f536d_11 (x1 x2 x3 : Bool) :
    check_14484e8f536d_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_14484e8f536d_11, and_assoc]
example : (check_14484e8f536d_11 false false false, check_14484e8f536d_11 false false true, check_14484e8f536d_11 true false false) =
    (false, true, true) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第二十四条　开标时，投标文件有下列情形之一的，招标人不予受理：
（一）逾期送达的或者未送达指定地点的；
（二）未按招标文件要求密封的。
任一情形 · 「开标时，投标文件有下列情形之一的，招标人不予受理：」
-/
def check_14484e8f536d_24 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_14484e8f536d_24 (x1 x2 : Bool) :
    check_14484e8f536d_24 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_14484e8f536d_24]
example : (check_14484e8f536d_24 false false, check_14484e8f536d_24 false true, check_14484e8f536d_24 true false) =
    (false, true, true) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第三十一条　招标人一般应在公示期满后15个工作日内确定中标人，最迟应当在投标有效期满30个工作日前确定。
招标人应当确定排名第一的中标候选人为中标人。排名第一的中标候选人放弃中标的，或者因不可抗力提出不能履行合同的，或者招标文件规定应当提交履约保证金而在规定的期限内未能提交的，招标人可以确定排名第二的中标候选人为中标人。
排名第二的中标候选人因前款规定的同样原因不能签订合同的，招标人可以确定排名第三的中标候选人为中标人。
工作日数余量 · 「15个工作日内」
-/
def check_14484e8f536d_31 := remaining .workday 15
theorem rule_14484e8f536d_31 (used : Nat) :
    (∃ r : Int, check_14484e8f536d_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_14484e8f536d_31 .workday 14, check_14484e8f536d_31 .workday 15, check_14484e8f536d_31 .workday 16, check_14484e8f536d_31 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第四十一条　招标人或者其委托的招标代理机构有下列行为之一的，给予警告，责令限期改正，可并处1万元以上3万元以下罚款：
（一）招标公告中有关获取招标文件的时间和办法的规定明显不合理的；
（二）在不同媒介发布同一招标项目的招标公告内容不一致的；
（三）提供虚假的招标公告、证明材料的，或者招标公告含有欺诈内容的；
（四）中标候选人未经公示的。
任一情形 · 「招标人或者其委托的招标代理机构有下列行为之一的，给予警告，责令限期改正，可并处1万元以上3万元以下罚款：」
-/
def check_14484e8f536d_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_14484e8f536d_41 (x1 x2 x3 x4 : Bool) :
    check_14484e8f536d_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_14484e8f536d_41, and_assoc]
example : (check_14484e8f536d_41 false false false false, check_14484e8f536d_41 false false false true, check_14484e8f536d_41 true false false false) =
    (false, true, true) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第四十二条　必须进行招标的项目，招标人有下列情形之一的，责令限期改正，可对单位直接负责的主管人员和其他直接责任人员处3000元以上3万元以下的罚款：
（一）未在指定的媒介发布招标公告或资格预审公告的；
（二）邀请招标不依法发出投标邀请书的；
（三）未按规定确定招标代理机构的；
（四）采取抽签、摇号等方式进行投标资格预审的；
（五）应当公开招标的项目未经核准采用邀请招标的；
（六）不具备招标条件而进行招标的；
（七）不具备自行招标条件而采用自行招标的；
（八）应当履行核准手续而未履行的；
（九）不按项目审批部门核准内容进行招标的；
（十）在提交投标文件截止时间后接收投标文件的；
（十一）投标人数量不符合法定要求不重新招标的；
（十二）国家和省投资的重大建设项目的开标和评标地点不符合省人民政府规定的。
因前款所列情形导致招标无效的，评标和中标无效，责令招标人重新招标；由此给投标人造成损失的，应当赔偿损失。
罚款区间 · 「3000元以上3万元以下的罚款」
-/
def check_14484e8f536d_42 := inBand 300000 3000000
theorem rule_14484e8f536d_42 (fen : Nat) :
    check_14484e8f536d_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_14484e8f536d_42 299999, check_14484e8f536d_42 300000, check_14484e8f536d_42 3000000, check_14484e8f536d_42 3000001) =
    (false, true, true, false) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第四十四条　必须进行招标的项目有下列情形之一的，评标无效，招标人应当依法重新组织招标或者评标，重新组织招标或者评标的费用由责任单位或者责任人承担，并对责任人处以3000元以上3万元以下的罚款：
（一）使用的评标标准和方法在招标文件中没有规定的；
（二）资格预审或评标的标准和方法含有排斥投标人的内容，妨碍或者限制投标人之间竞争，且影响评标结果的；
（三）将标底作为决定废标的直接依据的；
（四）不在四川省评标专家库中确定评标专家的；
（五）评标委员会的组建及人员组成不符合法定要求的；
（六）评标委员会及其成员在评标过程中有违法行为，且影响评标结果的。
因前款所列情形导致评标无效的，中标无效；由此给投标人造成损失的，应当赔偿损失。
罚款区间 · 「3000元以上3万元以下的罚款」
-/
def check_14484e8f536d_44 := inBand 300000 3000000
theorem rule_14484e8f536d_44 (fen : Nat) :
    check_14484e8f536d_44 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_14484e8f536d_44 299999, check_14484e8f536d_44 300000, check_14484e8f536d_44 3000000, check_14484e8f536d_44 3000001) =
    (false, true, true, false) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文
第四十六条　招标人或者招标代理机构不按本条例规定提交招标投标情况的备案材料或提供虚假备案材料的，责令限期改正；拒不改正的，可处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_14484e8f536d_46 := inBand 200000 2000000
theorem rule_14484e8f536d_46 (fen : Nat) :
    check_14484e8f536d_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_14484e8f536d_46 199999, check_14484e8f536d_46 200000, check_14484e8f536d_46 2000000, check_14484e8f536d_46 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
