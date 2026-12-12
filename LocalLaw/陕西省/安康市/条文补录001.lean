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

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文
第二十六条　有下列情形之一的，12345热线管理机构应当重点督办：
（一）属于承办单位职责范围，但其拒不接收工单的；
（二）诉求反映量大、社会关注度高的；
（三）回访满意率低、造成社会不良影响的；
（四）无正当理由未按规定期限办结的；
（五）热线知识库内容不准确、更新不及时、更新内容不符合要求造成不良后果的；
（六）其他需要督办的事项。
任一情形 · 「有下列情形之一的，12345热线管理机构应当重点督办：」
-/
def check_59eb8441898c_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_59eb8441898c_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_59eb8441898c_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_59eb8441898c_26, and_assoc]
example : (check_59eb8441898c_26 false false false false false false, check_59eb8441898c_26 false false false false false true, check_59eb8441898c_26 true false false false false false) =
    (false, true, true) := by decide

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文
第三十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_59eb8441898c_39 := reached 20260101
theorem rule_59eb8441898c_39 (d : Nat) (h : check_59eb8441898c_39 d) (later : Nat) (le : d ≤ later) :
    check_59eb8441898c_39 later := reached_later h le
example : ¬ check_59eb8441898c_39 20251231 ∧ check_59eb8441898c_39 20260101 := by
  unfold check_59eb8441898c_39 reached
  decide

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文
第四十条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_5861900f2674_40 := reached 20250901
theorem rule_5861900f2674_40 (d : Nat) (h : check_5861900f2674_40 d) (later : Nat) (le : d ≤ later) :
    check_5861900f2674_40 later := reached_later h le
example : ¬ check_5861900f2674_40 20250831 ∧ check_5861900f2674_40 20250901 := by
  unfold check_5861900f2674_40 reached
  decide

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文
第二十三条　在化龙山保护区内禁止下列行为：
（一）非法野外用火；
（二）砍伐，采脂、割漆、掘根、剥树皮、采药、采挖树蔸或者其他野生植物；
（三）放牧，狩猎、捕捞野生动物；
（四）非法出售、收购、运输、携带野生动植物及其制品；
（五）开垦、烧荒、开矿、采石、挖沙、取土；
（六）对河流进行截流、改向、填堵或者其他改变；
（七）排放超过国家和地方规定标准的污水、废气，倾倒固体废弃物；
（八）携带、引进、培养、繁殖外来物种、转基因生物；
（九）擅自移动或者破坏界标；
（十）破坏其他保护和管理设施；
（十一）法律法规禁止的其他行为。
禁止行为 · 「在化龙山保护区内禁止下列行为：」
-/
def check_bc198767c740_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_bc198767c740_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_bc198767c740_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_bc198767c740_23, and_assoc]
example : (check_bc198767c740_23 false false false false false false false false false false false, check_bc198767c740_23 false false false false false false false false false false true, check_bc198767c740_23 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文
第三十二条　在化龙山保护区核心保护区内开展本条例第十四条规定以外的活动的，由县级以上人民政府林业、自然资源、生态环境、水行政、农业农村等有关部门按照职责分工责令停止违法行为，没收违法所得，可以处十万元以下的罚款；属于违法修筑设施或者进行工程建设的，责令限期拆除、恢复原状，处十万元以上一百万元以下的罚款；造成生态破坏的，责令限期修复或者采取其他补救措施，处一百万元以上五百万元以下的罚款。
在化龙山保护区一般控制区内开展本条例第十五条规定以外的活动的，由县级以上人民政府林业、自然资源、生态环境、水行政、农业农村等有关部门按照职责分工责令停止违法行为，没收违法所得，可以处五万元以下的罚款；属于违法修筑设施或者进行工程建设的，责令限期拆除、恢复原状，处五万元以上五十万元以下的罚款；造成生态破坏的，责令限期修复或者采取其他补救措施，处五十万元以上二百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_bc198767c740_32 := inBand 10000000 100000000
theorem rule_bc198767c740_32 (fen : Nat) :
    check_bc198767c740_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_bc198767c740_32 9999999, check_bc198767c740_32 10000000, check_bc198767c740_32 100000000, check_bc198767c740_32 100000001) =
    (false, true, true, false) := by decide

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文
第三十一条　违反本条例规定，拆卸、转让、损毁历史建筑构件的，由市、县（市、区）人民政府历史文化街区保护主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_32044757cabb_31 := inBand 5000000 10000000
theorem rule_32044757cabb_31 (fen : Nat) :
    check_32044757cabb_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_32044757cabb_31 4999999, check_32044757cabb_31 5000000, check_32044757cabb_31 10000000, check_32044757cabb_31 10000001) =
    (false, true, true, false) := by decide

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文
第三十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_32044757cabb_35 := reached 20250101
theorem rule_32044757cabb_35 (d : Nat) (h : check_32044757cabb_35 d) (later : Nat) (le : d ≤ later) :
    check_32044757cabb_35 later := reached_later h le
example : ¬ check_32044757cabb_35 20241231 ∧ check_32044757cabb_35 20250101 := by
  unfold check_32044757cabb_35 reached
  decide

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文
第十二条　餐饮服务经营者不得有下列行为：
（一）误导、诱导消费者过量点餐；
（二）强制消费或者变相强制消费；
（三）设置最低消费标准；
（四）违反法律、法规规定的其他禁止行为。
禁止行为 · 「餐饮服务经营者不得有下列行为：」
-/
def check_c455d5cc0af8_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c455d5cc0af8_12 (x1 x2 x3 x4 : Bool) :
    check_c455d5cc0af8_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c455d5cc0af8_12, and_assoc]
example : (check_c455d5cc0af8_12 false false false false, check_c455d5cc0af8_12 false false false true, check_c455d5cc0af8_12 true false false false) =
    (false, true, true) := by decide

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文
第二十六条　本办法自2024年10月1日起施行。
施行日 · 「本办法自2024年10月1日起施行。」
-/
def check_c455d5cc0af8_26 := reached 20241001
theorem rule_c455d5cc0af8_26 (d : Nat) (h : check_c455d5cc0af8_26 d) (later : Nat) (le : d ≤ later) :
    check_c455d5cc0af8_26 later := reached_later h le
example : ¬ check_c455d5cc0af8_26 20240930 ∧ check_c455d5cc0af8_26 20241001 := by
  unfold check_c455d5cc0af8_26 reached
  decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文
第七十四条　市人民政府规章有下列情形之一的，由市人民代表大会常务委员会依照本条例有关规定予以撤销：
（一）超越权限的；
（二）违反上位法规定的；
（三）经裁决应当撤销的；
（四）规章的规定被认为不适当，应当予以撤销的；
（五）违背法定程序的。
任一情形 · 「市人民政府规章有下列情形之一的，由市人民代表大会常务委员会依照本条例有关规定予以撤销：」
-/
def check_3ecba978946f_74 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3ecba978946f_74 (x1 x2 x3 x4 x5 : Bool) :
    check_3ecba978946f_74 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3ecba978946f_74, and_assoc]
example : (check_3ecba978946f_74 false false false false false, check_3ecba978946f_74 false false false false true, check_3ecba978946f_74 true false false false false) =
    (false, true, true) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文
第七十五条　市人民代表大会常务委员会应当在地方性法规公布后的五日内，将公布地方性法规的公告、地方性法规文本和有关资料报省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「五日内」
-/
def check_3ecba978946f_75 := remaining .day 5
theorem rule_3ecba978946f_75 (used : Nat) :
    (∃ r : Int, check_3ecba978946f_75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_3ecba978946f_75 .day 4, check_3ecba978946f_75 .day 5, check_3ecba978946f_75 .day 6, check_3ecba978946f_75 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文
第七十六条　市人民政府制定的规章应当在公布后的三十日内报国务院备案，同时报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_3ecba978946f_76 := remaining .day 30
theorem rule_3ecba978946f_76 (used : Nat) :
    (∃ r : Int, check_3ecba978946f_76 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3ecba978946f_76 .day 29, check_3ecba978946f_76 .day 30, check_3ecba978946f_76 .day 31, check_3ecba978946f_76 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文
第七十八条　市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规或者省市地方性法规、省人民政府规章相抵触或者存在合法性问题的，可以向制定机关提出书面审查意见；也可以由法制委员会与有关的委员会、常务委员会法制工作委员会联合召开审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见。制定机关应当在六十日内研究提出是否修改或者废止的意见，并向法制委员会和有关的委员会、常务委员会法制工作委员会反馈。
市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会根据前款规定，向制定机关提出审查意见，制定机关按照所提意见对市人民政府规章进行修改或者废止的，审查终止。
市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会经审查认为市人民政府规章的内容同宪法、法律、行政法规或者省市地方性法规、省人民政府规章相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的，应当向常务委员会主任会议提出予以撤销的议案、建议，由常务委员会主任会议决定提请常务委员会会议审议决定。
日数余量 · 「六十日内」
-/
def check_3ecba978946f_78 := remaining .day 60
theorem rule_3ecba978946f_78 (used : Nat) :
    (∃ r : Int, check_3ecba978946f_78 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_3ecba978946f_78 .day 59, check_3ecba978946f_78 .day 60, check_3ecba978946f_78 .day 61, check_3ecba978946f_78 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文
第八十条　市地方性法规向全国人民代表大会常务委员会和国务院备案后，全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作委员会对市地方性法规提出书面审查意见的，由市人民代表大会常务委员会法制工作委员会听取有关的委员会意见后，在三十日内向常务委员会主任会议提出是否修改或者废止的意见。
市人民代表大会常务委员会应当在六十日内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作委员会，并报省人民代表大会常务委员会。
市地方性法规按照审查意见修改或者废止的程序，适用本条例第二章相关规定进行修改或者废止。
日数余量 · 「六十日内」
-/
def check_3ecba978946f_80 := remaining .day 60
theorem rule_3ecba978946f_80 (used : Nat) :
    (∃ r : Int, check_3ecba978946f_80 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_3ecba978946f_80 .day 59, check_3ecba978946f_80 .day 60, check_3ecba978946f_80 .day 61, check_3ecba978946f_80 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文
第二十条　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向城市排水设施排放污水的，应当按照相关规定向排水许可审批部门申请领取污水排入排水管网许可证，并按要求排放污水。排水许可审批部门应当自受理申请之日起十五日内作出决定；在作出许可决定前，需要对申请材料的实质内容进行核实的，可以联合住房和城乡建设主管部门对排水户进行现场核查。
集中管理的区域、建筑，可以由产权单位或者委托经营单位统一申请领取污水排入排水管网许可证。
城市居民排放生活污水不需要申请领取污水排入排水管网许可证。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_9aef9bf942a0_20 := remaining .day 15
theorem rule_9aef9bf942a0_20 (used : Nat) :
    (∃ r : Int, check_9aef9bf942a0_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9aef9bf942a0_20 .day 14, check_9aef9bf942a0_20 .day 15, check_9aef9bf942a0_20 .day 16, check_9aef9bf942a0_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文
第四十一条　违反本条例规定，城市排水与污水处理设施覆盖范围内的排水单位和个人，未按照国家有关规定将污水排入城市排水设施，或者在雨水、污水分流地区将污水排入雨水管网的，由住房和城乡建设主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处两万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_9aef9bf942a0_41 := inBand 10000000 20000000
theorem rule_9aef9bf942a0_41 (fen : Nat) :
    check_9aef9bf942a0_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_9aef9bf942a0_41 9999999, check_9aef9bf942a0_41 10000000, check_9aef9bf942a0_41 20000000, check_9aef9bf942a0_41 20000001) =
    (false, true, true, false) := by decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文
第四十二条　违反本条例规定，城市排水与污水处理设施维护运营单位有下列情形之一的，由住房和城乡建设主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）未按照国家有关规定履行日常巡查、维修和养护责任，保障设施安全运行的；
（二）未及时采取防护措施、组织事故抢修的；
（三）因巡查、维护不到位，导致窨井盖丢失、损毁，造成人员伤亡和财产损失的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_9aef9bf942a0_42 := inBand 10000000 50000000
theorem rule_9aef9bf942a0_42 (fen : Nat) :
    check_9aef9bf942a0_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_9aef9bf942a0_42 9999999, check_9aef9bf942a0_42 10000000, check_9aef9bf942a0_42 50000000, check_9aef9bf942a0_42 50000001) =
    (false, true, true, false) := by decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文
第四十三条　违反本条例规定，从事危及城市排水与污水处理设施安全的活动的，由住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处两万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_9aef9bf942a0_43 := inBand 10000000 30000000
theorem rule_9aef9bf942a0_43 (fen : Nat) :
    check_9aef9bf942a0_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_9aef9bf942a0_43 9999999, check_9aef9bf942a0_43 10000000, check_9aef9bf942a0_43 30000000, check_9aef9bf942a0_43 30000001) =
    (false, true, true, false) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第十一条　个人申请养犬登记，应当符合下列条件：
（一）具有完全民事行为能力；
（二）有固定住所；
（三）取得有效的犬只免疫证明；
（四）犬只品种、数量、标准符合规定；
（五）法律法规规定的其他条件。
全部条件 · 「个人申请养犬登记，应当符合下列条件：」
-/
def check_8bed1bcc9ebe_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_8bed1bcc9ebe_11 (x1 x2 x3 x4 x5 : Bool) :
    check_8bed1bcc9ebe_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_8bed1bcc9ebe_11, and_assoc]
example : (check_8bed1bcc9ebe_11 true true true true true, check_8bed1bcc9ebe_11 true true true true false, check_8bed1bcc9ebe_11 false true true true true) =
    (true, false, false) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第十二条　单位申请养犬登记，应当符合下列条件：
（一）有防护、安全等特殊工作需要或者其他合理用途；
（二）有犬笼、犬舍或者围墙等圈养设施；
（三）有管理人员和健全的养犬管理制度；
（四）取得有效的犬只免疫证明；
（五）法律法规规定的其他条件。
全部条件 · 「单位申请养犬登记，应当符合下列条件：」
-/
def check_8bed1bcc9ebe_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_8bed1bcc9ebe_12 (x1 x2 x3 x4 x5 : Bool) :
    check_8bed1bcc9ebe_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_8bed1bcc9ebe_12, and_assoc]
example : (check_8bed1bcc9ebe_12 true true true true true, check_8bed1bcc9ebe_12 true true true true false, check_8bed1bcc9ebe_12 false true true true true) =
    (true, false, false) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第十三条　公安机关应当自收到养犬登记申请之日起七个工作日内，对符合条件的，予以登记，发放养犬登记证和识别标识；对不符合条件的，不予登记并说明理由。
养犬登记证、识别标识损毁、遗失的，养犬人应当在十五日内到公安机关补办。补办费用由养犬人承担。
工作日数余量 · 「自收到养犬登记申请之日起七个工作日内」
-/
def check_8bed1bcc9ebe_13 := remaining .workday 7
theorem rule_8bed1bcc9ebe_13 (used : Nat) :
    (∃ r : Int, check_8bed1bcc9ebe_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_8bed1bcc9ebe_13 .workday 6, check_8bed1bcc9ebe_13 .workday 7, check_8bed1bcc9ebe_13 .workday 8, check_8bed1bcc9ebe_13 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第二十九条　对收容留检的犬只，收容留检场所应当在三日内通过养犬信息管理系统核查犬只信息，能够查明的，及时通知养犬人认领。养犬人应当在收到通知之日起五日内凭养犬登记证认领犬只，并承担收容期间的饲养、诊疗等费用。逾期未认领或者无法查明犬只信息的，按照无主犬只处理。
日数余量 · 「三日内」
-/
def check_8bed1bcc9ebe_29 := remaining .day 3
theorem rule_8bed1bcc9ebe_29 (used : Nat) :
    (∃ r : Int, check_8bed1bcc9ebe_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8bed1bcc9ebe_29 .day 2, check_8bed1bcc9ebe_29 .day 3, check_8bed1bcc9ebe_29 .day 4, check_8bed1bcc9ebe_29 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第三十一条　违反本条例第七条规定，未定期进行犬只狂犬病免疫接种的，由农业农村行政主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村行政主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8bed1bcc9ebe_31 := inBand 100000 500000
theorem rule_8bed1bcc9ebe_31 (fen : Nat) :
    check_8bed1bcc9ebe_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8bed1bcc9ebe_31 99999, check_8bed1bcc9ebe_31 100000, check_8bed1bcc9ebe_31 500000, check_8bed1bcc9ebe_31 500001) =
    (false, true, true, false) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第三十三条　违反本条例第八条第二款规定，饲养犬只超过限养数量的，由公安机关责令限期改正；逾期不改正的，没收超过限养数量的犬只，每只犬可以处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_8bed1bcc9ebe_33 := inBand 20000 100000
theorem rule_8bed1bcc9ebe_33 (fen : Nat) :
    check_8bed1bcc9ebe_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8bed1bcc9ebe_33 19999, check_8bed1bcc9ebe_33 20000, check_8bed1bcc9ebe_33 100000, check_8bed1bcc9ebe_33 100001) =
    (false, true, true, false) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第三十四条　违反本条例第十条、第十四条规定，饲养犬只未进行登记或者年检的，由公安机关责令限期改正，每只犬可以处二百元以上一千元以下罚款；逾期不改正的，没收犬只。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_8bed1bcc9ebe_34 := inBand 20000 100000
theorem rule_8bed1bcc9ebe_34 (fen : Nat) :
    check_8bed1bcc9ebe_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8bed1bcc9ebe_34 19999, check_8bed1bcc9ebe_34 20000, check_8bed1bcc9ebe_34 100000, check_8bed1bcc9ebe_34 100001) =
    (false, true, true, false) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第三十五条　违反本条例规定，有下列情形之一的，由有关部门予以处罚：
（一）违反本条例第十八条第二项规定，携带犬只出户不使用犬绳、犬链等牵领的或者牵领不符合要求的，由公安机关责令改正；拒不改正的，可以处一百元以上五百元以下罚款；
（二）违反本条例第十八条第三项规定，携带犬只乘坐电梯不采取安全防范措施的，由公安机关责令改正；拒不改正的，可以处一百元以上五百元以下罚款；
（三）违反本条例第十八条第五项规定，养犬人携带犬只外出时，未即时清除犬只粪便的，由市容环境卫生行政主管部门责令改正，拒不改正的处二十元以上一百元以下罚款；
（四）违反本条例第十八条第六项、第七项规定，因犬吠等干扰他人正常生活的，或者未对犬只采取安全措施致使伤害他人，放任、驱使犬只恐吓、伤害他人的，由公安机关按照《中华人民共和国治安管理处罚法》等法律法规进行处理；
（五）违反本条例第十八条第八项规定，遗弃、虐待犬只的，由公安机关处二百元以上五百元以下罚款，并吊销《养犬登记证》，收容犬只。养犬人五年内不得申请办理《养犬登记证》。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_8bed1bcc9ebe_35 := inBand 2000 10000
theorem rule_8bed1bcc9ebe_35 (fen : Nat) :
    check_8bed1bcc9ebe_35 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_8bed1bcc9ebe_35 1999, check_8bed1bcc9ebe_35 2000, check_8bed1bcc9ebe_35 10000, check_8bed1bcc9ebe_35 10001) =
    (false, true, true, false) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第三十六条　违反本条例第十九条规定，携带犬只进入禁入区域的，场所管理者或者经营者有权拒绝提供服务；强行进入的，由公安机关责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_8bed1bcc9ebe_36 := inBand 5000 20000
theorem rule_8bed1bcc9ebe_36 (fen : Nat) :
    check_8bed1bcc9ebe_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_8bed1bcc9ebe_36 4999, check_8bed1bcc9ebe_36 5000, check_8bed1bcc9ebe_36 20000, check_8bed1bcc9ebe_36 20001) =
    (false, true, true, false) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第三十七条　违反本条例第二十条第一项规定，占用城市道路、立交桥、过街桥、人行地下通道以及其他公共场所从事犬只经营活动的，由市容环境卫生行政主管部门责令停止违法行为；拒不改正的，可以暂扣犬只及其经营活动相关物品，并处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_8bed1bcc9ebe_37 := inBand 2000 20000
theorem rule_8bed1bcc9ebe_37 (fen : Nat) :
    check_8bed1bcc9ebe_37 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_8bed1bcc9ebe_37 1999, check_8bed1bcc9ebe_37 2000, check_8bed1bcc9ebe_37 20000, check_8bed1bcc9ebe_37 20001) =
    (false, true, true, false) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第三十八条　违反本条例第二十二条规定，乱弃犬只尸体的，由市容环境卫生行政主管部门责令改正、采取补救措施、予以清理或者清除，根据情节轻重给予警告，对个人处二十元以上二百元以下、对单位处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_8bed1bcc9ebe_38 := inBand 20000 200000
theorem rule_8bed1bcc9ebe_38 (fen : Nat) :
    check_8bed1bcc9ebe_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8bed1bcc9ebe_38 19999, check_8bed1bcc9ebe_38 20000, check_8bed1bcc9ebe_38 200000, check_8bed1bcc9ebe_38 200001) =
    (false, true, true, false) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第四十二条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_8bed1bcc9ebe_42 := reached 20260501
theorem rule_8bed1bcc9ebe_42 (d : Nat) (h : check_8bed1bcc9ebe_42 d) (later : Nat) (le : d ≤ later) :
    check_8bed1bcc9ebe_42 later := reached_later h le
example : ¬ check_8bed1bcc9ebe_42 20260430 ∧ check_8bed1bcc9ebe_42 20260501 := by
  unfold check_8bed1bcc9ebe_42 reached
  decide

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文
第四十八条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_7b9186209e1a_48 := reached 20261001
theorem rule_7b9186209e1a_48 (d : Nat) (h : check_7b9186209e1a_48 d) (later : Nat) (le : d ≤ later) :
    check_7b9186209e1a_48 later := reached_later h le
example : ¬ check_7b9186209e1a_48 20260930 ∧ check_7b9186209e1a_48 20261001 := by
  unfold check_7b9186209e1a_48 reached
  decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文
第八条　户外广告设施设置期限按照下列规定确定：
（一）利用市政公共资源设置户外广告设施的，按照招标、拍卖等公开竞争方式规定的期限，最长不超过五年；
（二）电子显示屏设置期限不超过五年，其他户外广告设施设置期限不超过三年；
（三）举办大型文化、体育、商业等活动设置的临时户外广告设施，公益性的不得超过活动截止日期，商业性的不超过三十日；
（四）建设项目用地范围内设置的围挡广告，不得超过建设项目工程施工许可证载明的竣工日期。
大型户外广告设施设置期满需要延期的，应当在设置期限届满三十日前，向县（市、区）城市管理行政主管部门申请办理延期手续，每次延期不超过一年，累计延期不超过两次。临时性户外广告设施使用期限届满后一般不再延期。
大型户外广告设施设置期限届满未延期的，设置人应当自设置期届满后十日内拆除户外广告设施。临时大型户外广告设施应当在设置期限届满后两日内拆除。
日数余量 · 「十日内」
-/
def check_551502af1f56_8 := remaining .day 10
theorem rule_551502af1f56_8 (used : Nat) :
    (∃ r : Int, check_551502af1f56_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_551502af1f56_8 .day 9, check_551502af1f56_8 .day 10, check_551502af1f56_8 .day 11, check_551502af1f56_8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文
第十二条　县（市、区）城市管理行政主管部门应当对大型户外广告设施设置申请人提交的申请材料进行审查，必要时可以组织相关部门现场勘验。拟同意申请的，应当在部门网站和设置场所公示七日，对没有异议或者异议不成立的，应当依法作出准予同意的书面决定。
县（市、区）城市管理行政主管部门应当自受理许可申请之日起二十个工作日内作出准予许可或者不予许可的决定。采取统一办理或者联合办理、集中办理的，办理的时间不得超过三十个工作日。
县（市、区）城市管理行政主管部门作出准予同意的书面决定应当载明大型户外广告设施设置的申请人名称、设置期限、审批机关、审批日期、批准编号以及户外广告设施设置规划的相关要求。设置人应当按照县（市、区）城市管理行政主管部门书面决定的要求设置大型户外广告设施。
工作日数余量 · 「自受理许可申请之日起二十个工作日内」
-/
def check_551502af1f56_12 := remaining .workday 20
theorem rule_551502af1f56_12 (used : Nat) :
    (∃ r : Int, check_551502af1f56_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_551502af1f56_12 .workday 19, check_551502af1f56_12 .workday 20, check_551502af1f56_12 .workday 21, check_551502af1f56_12 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文
第十四条　设置非大型户外广告设施应当符合户外广告设置规划的要求，并在非大型户外广告设施竣工之日起十日内，将设施具体位置、设置效果图以及设施设置人及其联系方式等事项告知县（市、区）城市管理行政主管部门。
非大型户外广告设施转让的，转让人与受让人应当共同将变更信息及时告知县（市、区）城市管理行政主管部门。
日数余量 · 「十日内」
-/
def check_551502af1f56_14 := remaining .day 10
theorem rule_551502af1f56_14 (used : Nat) :
    (∃ r : Int, check_551502af1f56_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_551502af1f56_14 .day 9, check_551502af1f56_14 .day 10, check_551502af1f56_14 .day 11, check_551502af1f56_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文
第二十三条　大型户外广告设施的设计、施工和维护保养应当符合国家相关技术规范和标准。
大型户外广告设施竣工后，设置人应当按照国家有关规定组织验收，经验收合格，方可投入使用。设置人应当自验收之日起十五日内将验收报告提交县（市、区）城市管理行政主管部门。
日数余量 · 「自验收之日起十五日内」
-/
def check_551502af1f56_23 := remaining .day 15
theorem rule_551502af1f56_23 (used : Nat) :
    (∃ r : Int, check_551502af1f56_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_551502af1f56_23 .day 14, check_551502af1f56_23 .day 15, check_551502af1f56_23 .day 16, check_551502af1f56_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文
第二十六条　户外广告设施设置人违反本条例规定，设置户外广告不符合规划要求或者到期后未拆除的，由城市管理行政主管部门责令限期改正，可以并处一千元以上三万元以下罚款。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_551502af1f56_26 := inBand 100000 3000000
theorem rule_551502af1f56_26 (fen : Nat) :
    check_551502af1f56_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_551502af1f56_26 99999, check_551502af1f56_26 100000, check_551502af1f56_26 3000000, check_551502af1f56_26 3000001) =
    (false, true, true, false) := by decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文
第二十七条　牌匾标识设置人违反本条例第十八条第一项的规定，未按要求设置牌匾标识的，由城市管理行政主管部门责令限期改正，逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_551502af1f56_27 := inBand 100000 500000
theorem rule_551502af1f56_27 (fen : Nat) :
    check_551502af1f56_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_551502af1f56_27 99999, check_551502af1f56_27 100000, check_551502af1f56_27 500000, check_551502af1f56_27 500001) =
    (false, true, true, false) := by decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文
第三十一条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_551502af1f56_31 := reached 20241001
theorem rule_551502af1f56_31 (d : Nat) (h : check_551502af1f56_31 d) (later : Nat) (le : d ≤ later) :
    check_551502af1f56_31 later := reached_later h le
example : ¬ check_551502af1f56_31 20240930 ∧ check_551502af1f56_31 20241001 := by
  unfold check_551502af1f56_31 reached
  decide

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文
第四十条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_a08ed858e78d_40 := reached 20231201
theorem rule_a08ed858e78d_40 (d : Nat) (h : check_a08ed858e78d_40 d) (later : Nat) (le : d ≤ later) :
    check_a08ed858e78d_40 later := reached_later h le
example : ¬ check_a08ed858e78d_40 20231130 ∧ check_a08ed858e78d_40 20231201 := by
  unfold check_a08ed858e78d_40 reached
  decide

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文
第二十三条　本规定自2024年3月1日起施行。
施行日 · 「本规定自2024年3月1日起施行。」
-/
def check_4936727d4114_23 := reached 20240301
theorem rule_4936727d4114_23 (d : Nat) (h : check_4936727d4114_23 d) (later : Nat) (le : d ≤ later) :
    check_4936727d4114_23 later := reached_later h le
example : ¬ check_4936727d4114_23 20240229 ∧ check_4936727d4114_23 20240301 := by
  unfold check_4936727d4114_23 reached
  decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第二十一条　公共停车场和经营性专用停车场的经营者应当自办理完市场主体登记等相关手续之日起十五日内，持下列资料报所在县（市、区）城市管理部门办理经营登记备案：
（一）营业执照（或组织机构代码证）；
（二）合法使用场地的资料；
（三）停车场平面示意图和交通组织图，包括出入口、标志、标线、停车泊位设置及数量等内容；
（四）停车设施设备清单、停车信息系统设置情况和接入智慧停车系统的相关材料；
（五）停车服务、安全管理等制度；
使用特种设备的，还应当提供特种设备使用登记证书。
停车场经营者对其提供材料的真实性、完整性负责。
日数余量 · 「自办理完市场主体登记等相关手续之日起十五日内」
-/
def check_70263bde4585_21 := remaining .day 15
theorem rule_70263bde4585_21 (used : Nat) :
    (∃ r : Int, check_70263bde4585_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_70263bde4585_21 .day 14, check_70263bde4585_21 .day 15, check_70263bde4585_21 .day 16, check_70263bde4585_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第二十二条　停车场备案事项发生变更的，经营者应当自备案事项变更之日起十五日内到原备案部门变更备案信息；停止经营服务的，应当提前十五日告知原备案部门，并向社会公告，撤除停车场标志、标线。
日数余量 · 「自备案事项变更之日起十五日内」
-/
def check_70263bde4585_22 := remaining .day 15
theorem rule_70263bde4585_22 (used : Nat) :
    (∃ r : Int, check_70263bde4585_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_70263bde4585_22 .day 14, check_70263bde4585_22 .day 15, check_70263bde4585_22 .day 16, check_70263bde4585_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第四十二条　违反本条例相关规定，新建、改建、扩建公共停车场、专用停车场，消防设施、器材或者消防安全标志的配置、设置不符合国家标准、行业标准，或者未保持完好有效的，由市、县（市、区）消防救援机构责令改正，处五千元以上五万元以下罚款。
违反本条例相关规定，新建、改建、扩建公共停车场、专用停车场，未按照规范设置停车场标志牌、交通标志、弯道安全照视镜等交通安全管理设施，未划定交通标线、泊位标线的，由市、县（市、区）城市管理部门责令限期改正；逾期未改正的，根据情节轻重，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_70263bde4585_42 := inBand 500000 5000000
theorem rule_70263bde4585_42 (fen : Nat) :
    check_70263bde4585_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_70263bde4585_42 499999, check_70263bde4585_42 500000, check_70263bde4585_42 5000000, check_70263bde4585_42 5000001) =
    (false, true, true, false) := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第四十三条　违反本条例相关规定，停车场经营者未按要求进行停车场备案或者提供虚假材料备案的，由城市管理部门责令限期改正；逾期未改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_70263bde4585_43 := inBand 100000 300000
theorem rule_70263bde4585_43 (fen : Nat) :
    check_70263bde4585_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_70263bde4585_43 99999, check_70263bde4585_43 100000, check_70263bde4585_43 300000, check_70263bde4585_43 300001) =
    (false, true, true, false) := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第四十四条　违反本条例相关规定，公共停车场、经营性专用停车场的经营者未按要求将停车数据信息及时传入智慧停车公共服务系统的，由市、县（市、区）城市管理部门责令限期改正；逾期未改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_70263bde4585_44 := inBand 200000 500000
theorem rule_70263bde4585_44 (fen : Nat) :
    check_70263bde4585_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_70263bde4585_44 199999, check_70263bde4585_44 200000, check_70263bde4585_44 500000, check_70263bde4585_44 500001) =
    (false, true, true, false) := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第四十六条　违反本条例相关规定，有下列行为的，由市、县（市、区）城市管理部门责令限期改正，并按照以下规定处罚：
（一）擅自在城市道路范围内设置道路停车泊位的，处以警告，并可处以五十元以上一千元以下罚款；情节严重的处以一千元以上一万元以下罚款；造成重大危害后果的，处以一万元以上二万元以下罚款；有违法所得的，没收违法所得；
（二）擅自在公共停车泊位、未取得所有权或者专属使用权的停车泊位设置固定或者可移动障碍物妨碍机动车停放和通行的，责令其恢复原状，逾期未改正的，处一百元以上五百元以下罚款；
（三）利用免费的公共停车场、道路停车泊位收费的，没收违法所得，并处五百元以上三千元以下罚款；
（四）通过圈地、划片等方式侵占公共场地，作为停车泊位使用或收费的，没收违法所得，并处五百元以上三千元以下罚款。
罚款区间 · 「五十元以上一千元以下罚款」
-/
def check_70263bde4585_46 := inBand 5000 100000
theorem rule_70263bde4585_46 (fen : Nat) :
    check_70263bde4585_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000 :=
  offset_iff 5000 100000 fen (by decide)
example : (check_70263bde4585_46 4999, check_70263bde4585_46 5000, check_70263bde4585_46 100000, check_70263bde4585_46 100001) =
    (false, true, true, false) := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第四十七条　单位违反本条例相关规定，有下列行为之一的，由消防救援机构责令改正，处五千元以上五万元以下罚款：
（一）占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为的；
（二）占用、堵塞、封闭消防车通道，妨碍消防车通行的。
个人有前款行为之一的，由消防救援机构处警告或者五百元以下罚款。
有本条第一款行为，经责令改正，拒不改正的，强制执行，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_70263bde4585_47 := inBand 500000 5000000
theorem rule_70263bde4585_47 (fen : Nat) :
    check_70263bde4585_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_70263bde4585_47 499999, check_70263bde4585_47 500000, check_70263bde4585_47 5000000, check_70263bde4585_47 5000001) =
    (false, true, true, false) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文
第三十七条　汉江流域禁止下列行为：
（一）向水体排放油类、酸液、碱液；
（二）向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（三）在水体清洗装贮过油类、有毒有害污染物的车辆或者容器；
（四）违反国家规定或者标准，向水体排放含热废水或者含病原体的污水；
（五）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者向其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物或者其他污染物；
（六）通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物；
（七）在国家规定的期限内，在汉江干流进行天然渔业资源的生产性捕捞；
（八）从事炸鱼、毒鱼、电鱼等破坏渔业资源的活动；
（九）水上餐饮、水上住宿等的经营者向水体排放污染物；
（十）法律法规禁止的其他污染水质行为。
禁止行为 · 「汉江流域禁止下列行为：」
-/
def check_cd8b0bce80e4_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_cd8b0bce80e4_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_cd8b0bce80e4_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_cd8b0bce80e4_37, and_assoc]
example : (check_cd8b0bce80e4_37 false false false false false false false false false false, check_cd8b0bce80e4_37 false false false false false false false false false true, check_cd8b0bce80e4_37 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文
第四十三条　违反本条例第二十二条第一款、第二款规定，未依法取得许可从事采砂活动，或者在禁止采砂区和禁止采砂期从事采砂活动的，由县级以上水行政主管部门责令停止违法行为，没收违法所得以及用于违法活动的船舶、设备、工具，并处货值金额二倍以上二十倍以下的罚款；货值金额不足十万元的，并处二十万元以上二百万元以下的罚款；已经取得河道采砂许可证的，吊销河道采砂许可证。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_cd8b0bce80e4_43 := inBand 20000000 200000000
theorem rule_cd8b0bce80e4_43 (fen : Nat) :
    check_cd8b0bce80e4_43 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_cd8b0bce80e4_43 19999999, check_cd8b0bce80e4_43 20000000, check_cd8b0bce80e4_43 200000000, check_cd8b0bce80e4_43 200000001) =
    (false, true, true, false) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文
第四十四条　违反本条例第二十四条第二款规定，未依法取得排污许可证排放污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关依法处理。未按照排污许可证载明的污染物排放种类，或者超过载明的许可排放浓度、许可排放量、许可排放限值排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。向污水集中处理设施排放不符合处理工艺要求的工业废水的，由生态环境主管部门责令改正或者责令限制生产、停产整治，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_cd8b0bce80e4_44 := inBand 20000000 100000000
theorem rule_cd8b0bce80e4_44 (fen : Nat) :
    check_cd8b0bce80e4_44 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_cd8b0bce80e4_44 19999999, check_cd8b0bce80e4_44 20000000, check_cd8b0bce80e4_44 100000000, check_cd8b0bce80e4_44 100000001) =
    (false, true, true, false) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文
第四十五条　违反本条例第二十六条第二款规定，擅自拆除或者停运、闲置污水集中处理设施的，由生态环境主管部门责令改正，并处十万元以上一百万元以下的罚款；拒不改正的，责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第二十六条第三款、第四款规定，未按照规定安装、使用、维护、正常运行水污染物排放自动监测设备、监控设备，未按照规定联网，未保存原始监测记录，以及未如实报告的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_cd8b0bce80e4_45 := inBand 10000000 100000000
theorem rule_cd8b0bce80e4_45 (fen : Nat) :
    check_cd8b0bce80e4_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_cd8b0bce80e4_45 9999999, check_cd8b0bce80e4_45 10000000, check_cd8b0bce80e4_45 100000000, check_cd8b0bce80e4_45 100000001) =
    (false, true, true, false) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文
第四十七条　违反本条例第三十条第三款规定，农业投入品生产者、销售者、使用者未按照规定及时回收农药、肥料等农业投入品的包装废弃物或者农用薄膜，或者未按照规定及时回收农药包装废弃物交由专门的机构或者组织进行无害化处理的，由农业农村行政主管部门责令改正，并处一万元以上十万元以下的罚款；农业投入品使用者为个人的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_cd8b0bce80e4_47 := inBand 1000000 10000000
theorem rule_cd8b0bce80e4_47 (fen : Nat) :
    check_cd8b0bce80e4_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cd8b0bce80e4_47 999999, check_cd8b0bce80e4_47 1000000, check_cd8b0bce80e4_47 10000000, check_cd8b0bce80e4_47 10000001) =
    (false, true, true, false) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文
第四十八条　违反本条例第三十一条第一款规定，在禁养区内建设畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报同级人民政府责令拆除或者关闭。在饮用水水源保护区建设畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第三十一条第二款规定，畜禽养殖场、养殖小区未配套建设污染防治设施，或者建设的污染防治配套设施未正常运行的，由生态环境主管部门责令停止生产或者使用，可以处十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_cd8b0bce80e4_48 := inBand 3000000 10000000
theorem rule_cd8b0bce80e4_48 (fen : Nat) :
    check_cd8b0bce80e4_48 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_cd8b0bce80e4_48 2999999, check_cd8b0bce80e4_48 3000000, check_cd8b0bce80e4_48 10000000, check_cd8b0bce80e4_48 10000001) =
    (false, true, true, false) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文
第四十九条　违反本条例第三十四条第一款规定，船舶未配置相应的防污设备和器材，或者未持有合法有效的防治水域环境污染的证书与文书的，由海事管理机构、渔业渔政主管部门按照职责分工责令限期改正，处五千元以上五万元以下的罚款；逾期不改正的，责令船舶临时停航。
违反本条例第三十四条第一款、第三款规定，向水体倾倒垃圾或者排放船舶的残油、废油、含油污水、生活污水，船舶装载运输油类或者有毒有害货物未采取防止溢流和渗漏的措施，船舶及有关作业单位从事有污染风险的作业活动，未采取污染防治措施的，由海事管理机构、渔业渔政主管部门按照职责分工责令停止违法行为，并处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，并处二万元以上二十万元以下的罚款；逾期不采取治理措施的，指定有治理能力的单位代为治理，所需费用由船舶承担。
违反本条例第三十四条第二款规定，船舶进行涉及污染物、压载水等排放及操作，未遵守操作规程，未实施监测、监控，或者未如实记录并保存的，由海事管理机构、渔业渔政主管部门按照职责分工责令改正，处五千元以上五万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_cd8b0bce80e4_49 := inBand 1000000 10000000
theorem rule_cd8b0bce80e4_49 (fen : Nat) :
    check_cd8b0bce80e4_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cd8b0bce80e4_49 999999, check_cd8b0bce80e4_49 1000000, check_cd8b0bce80e4_49 10000000, check_cd8b0bce80e4_49 10000001) =
    (false, true, true, false) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文
第五十条　违反本条例第三十五条第二款规定，违法设置入河排污口的，除本条第二款规定外，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
违反本条例规定，在饮用水水源保护区内设置排污口的，或者在自然保护地水体等具有特殊经济文化价值的水体、生态保护红线区域及其他需要特别保护的区域新设排污口的，由县级以上人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_cd8b0bce80e4_50 := inBand 2000000 10000000
theorem rule_cd8b0bce80e4_50 (fen : Nat) :
    check_cd8b0bce80e4_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_cd8b0bce80e4_50 1999999, check_cd8b0bce80e4_50 2000000, check_cd8b0bce80e4_50 10000000, check_cd8b0bce80e4_50 10000001) =
    (false, true, true, false) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文
第五十一条　违反本条例第三十七条第一项、第五项规定，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第三十七条第二项规定，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处二十万元以上二百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第三十七条第三项、第四项规定，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处二万元以上二十万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第三十七条第六项规定，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，责令限制生产、停产整治，并将案件移送公安机关依法处理；情节严重的，吊销排污许可证，报经有批准权的地方人民政府批准，责令停业、关闭，并由公安机关对其直接负责的主管人员和其他直接责任人员依法处理。
违反本条例第三十七条第七项规定，由县级以上农业农村行政主管部门没收渔获物、违法所得以及用于违法活动的渔船、渔具和其他工具，并处一万元以上五万元以下的罚款。
违反本条例第三十七条第八项规定，由县级以上农业农村行政主管部门没收渔获物、违法所得以及用于违法活动的渔船、渔具和其他工具，并处五万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_cd8b0bce80e4_51 := inBand 20000000 200000000
theorem rule_cd8b0bce80e4_51 (fen : Nat) :
    check_cd8b0bce80e4_51 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_cd8b0bce80e4_51 19999999, check_cd8b0bce80e4_51 20000000, check_cd8b0bce80e4_51 200000000, check_cd8b0bce80e4_51 200000001) =
    (false, true, true, false) := by decide

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文
第二十一条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_5b9ac36e4944_21 := reached 20240601
theorem rule_5b9ac36e4944_21 (d : Nat) (h : check_5b9ac36e4944_21 d) (later : Nat) (le : d ≤ later) :
    check_5b9ac36e4944_21 later := reached_later h le
example : ¬ check_5b9ac36e4944_21 20240531 ∧ check_5b9ac36e4944_21 20240601 := by
  unfold check_5b9ac36e4944_21 reached
  decide

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文
第三十二条　违反本条例第二十五条第一、二、三、四、五、六、七、八项规定行为之一的，由汉阴县人民政府文物行政部门责令改正，给予警告；造成文物损坏或者其他严重后果的，对单位处五十万元以上五百万元以下的罚款，对个人处五万元以上五十万元以下的罚款，责令承担相关文物修缮和复原费用，由原发证机关降低资质等级；情节严重的，对单位可以处五百万元以上一千万元以下的罚款，由原发证机关吊销资质证书。
损毁不可移动文物保护标志的，由汉阴县人民政府文物行政部门给予警告，可以并处五百元以下的罚款。
罚款区间 · 「五十万元以上五百万元以下的罚款」
-/
def check_f31e7a2909a0_32 := inBand 50000000 500000000
theorem rule_f31e7a2909a0_32 (fen : Nat) :
    check_f31e7a2909a0_32 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 450000000 :=
  offset_iff 50000000 500000000 fen (by decide)
example : (check_f31e7a2909a0_32 49999999, check_f31e7a2909a0_32 50000000, check_f31e7a2909a0_32 500000000, check_f31e7a2909a0_32 500000001) =
    (false, true, true, false) := by decide

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文
第三十五条　违反本条例第二十五条第十二项规定行为的，由汉阴县人民政府环境卫生主管部门责令改正，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款，没收违法所得。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_f31e7a2909a0_35 := inBand 5000000 50000000
theorem rule_f31e7a2909a0_35 (fen : Nat) :
    check_f31e7a2909a0_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_f31e7a2909a0_35 4999999, check_f31e7a2909a0_35 5000000, check_f31e7a2909a0_35 50000000, check_f31e7a2909a0_35 50000001) =
    (false, true, true, false) := by decide

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文
第三十八条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_f31e7a2909a0_38 := reached 20260301
theorem rule_f31e7a2909a0_38 (d : Nat) (h : check_f31e7a2909a0_38 d) (later : Nat) (le : d ≤ later) :
    check_f31e7a2909a0_38 later := reached_later h le
example : ¬ check_f31e7a2909a0_38 20260228 ∧ check_f31e7a2909a0_38 20260301 := by
  unfold check_f31e7a2909a0_38 reached
  decide

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文
第三十八条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_37668a2b39dc_38 := reached 20250301
theorem rule_37668a2b39dc_38 (d : Nat) (h : check_37668a2b39dc_38 d) (later : Nat) (le : d ≤ later) :
    check_37668a2b39dc_38 later := reached_later h le
example : ¬ check_37668a2b39dc_38 20250228 ∧ check_37668a2b39dc_38 20250301 := by
  unfold check_37668a2b39dc_38 reached
  decide

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文
第二十一条　在禁止燃放烟花爆竹的时间、地点燃放烟花爆竹的，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_47d8b8d954ee_21 := inBand 10000 50000
theorem rule_47d8b8d954ee_21 (fen : Nat) :
    check_47d8b8d954ee_21 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_47d8b8d954ee_21 9999, check_47d8b8d954ee_21 10000, check_47d8b8d954ee_21 50000, check_47d8b8d954ee_21 50001) =
    (false, true, true, false) := by decide

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文
第二十二条　无民事行为能力人或者限制民事行为能力人因燃放烟花爆竹给他人造成损害的，由其监护人依法承担民事责任。
不满十四周岁的未成年人或者其他无民事行为能力人违法燃放烟花爆竹的，由公安机关责令监护人严加管教。
已满十四周岁不满十八周岁的未成年人或者其他限制民事行为能力人违法燃放烟花爆竹的，由公安机关对其进行批评教育；情节严重的，处一百元以上三百元以下的罚款。
罚款区间 · 「一百元以上三百元以下的罚款」
-/
def check_47d8b8d954ee_22 := inBand 10000 30000
theorem rule_47d8b8d954ee_22 (fen : Nat) :
    check_47d8b8d954ee_22 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_47d8b8d954ee_22 9999, check_47d8b8d954ee_22 10000, check_47d8b8d954ee_22 30000, check_47d8b8d954ee_22 30001) =
    (false, true, true, false) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第九条　新建项目拟实行物业服务与管理的，建设单位在申请办理建设工程规划许可证的同时，持建设项目规划设计方案，向县（市、区）住房和城乡建设主管部门提出物业服务区域划分的申请。住房和城乡建设主管部门应当自受理之日起三十日内，在征求物业所在地街道办事处或者镇人民政府的意见后进行划分，并书面告知建设单位。
建设单位对物业服务区域划分有异议的，由县（市、区）住房和城乡建设主管部门会同街道办事处或者镇人民政府确定。
已投入使用、未划分物业服务区域或者划分的物业服务区域确需调整的，依照本条例第三十条规定程序形成共同意见后，由县（市、区）住房和城乡建设主管部门会同街道办事处或者镇人民政府，依照划分标准，结合物业服务与管理实际需要，确定物业服务区域并公示。
日数余量 · 「自受理之日起三十日内」
-/
def check_653562bb8a03_9 := remaining .day 30
theorem rule_653562bb8a03_9 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_653562bb8a03_9 .day 29, check_653562bb8a03_9 .day 30, check_653562bb8a03_9 .day 31, check_653562bb8a03_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第十九条　在新建物业交付使用十五日前，县（市、区）住房与城乡建设主管部门、街道办事处或者镇人民政府应当监督建设单位与选聘的前期物业服务人按照承接查验相关法规要求完成物业共有部分、共用设施设备的承接查验工作，签订物业承接查验协议，公开查验结果。物业服务人应当将共有部分、共用设施设备的数量以及质量不符合约定或者规定的情形，书面通知建设单位，建设单位应当在三十日内予以整改处理，并及时组织复验。
承接查验协议应当依法对物业承接查验基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等事项作出约定。
物业服务人不得承接未经查验或者查验（复验）结果与竣工验收资料不符的物业；擅自承接的，因共有部分、共用设施设备缺陷给业主造成损害的，应当依法承担赔偿责任。
日数余量 · 「三十日内」
-/
def check_653562bb8a03_19 := remaining .day 30
theorem rule_653562bb8a03_19 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_653562bb8a03_19 .day 29, check_653562bb8a03_19 .day 30, check_653562bb8a03_19 .day 31, check_653562bb8a03_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第二十条　在办理物业承接验收手续时，建设单位应当向物业服务人移交下列资料：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（二）设施设备的安装、使用和维护保养等技术资料；
（三）建筑物及其附属设施设备质量保修文件和使用说明文件；
（四）物业服务区域划分的相关文件；
（五）物业服务所必需的其他资料。
建筑物及其附属设施设备已投入使用，上述资料未移交的，应当及时移交；资料不全的，应当补齐。
物业服务人应当自物业交接后三十日内持承接查验协议、移交清单及查验交接记录等资料向县（市、区）住房和城乡建设主管部门备案。
业主委员会或者物业管理委员会与新物业服务人签订的物业服务合同生效之日起十五日内，前期物业服务人应当依照本条例规定向业主委员会或者物业管理委员会完整移交物业服务用房、相关设施设备和物业服务所必需的相关资料等，新的物业服务人接管物业后，前期物业服务人应当及时退出物业服务区域。
日数余量 · 「三十日内」
-/
def check_653562bb8a03_20 := remaining .day 30
theorem rule_653562bb8a03_20 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_653562bb8a03_20 .day 29, check_653562bb8a03_20 .day 30, check_653562bb8a03_20 .day 31, check_653562bb8a03_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第二十九条　业主大会筹备组应当开展以下工作，并就其确定的事项于首次业主大会会议召开十五日前在物业服务区域内显著位置公示：
（一）确认业主身份、人数及所拥有的专有部分面积，制作业主名册，确定业主在首次业主大会会议上的投票权数；
（二）制定首次业主大会会议召开方案，确定时间、地点、形式和内容；
（三）拟定业主大会议事规则草案和管理规约草案，议事规则至少应当包括业主大会的议事方式、表决程序，业主委员会的组成、任期、罢免和递补等事项，并不得违反法律、法规的强制性规定；
（四）提出业主委员会成员候选人名单；
（五）拟定业主委员会选举办法；
（六）首次业主大会会议的其他准备工作。
业主对公示内容有异议的，业主大会筹备组应当研究处理并在首次业主大会会议召开前作出答复。
筹备组应当自成立之日起九十日内，组织召开首次业主大会会议，并选举产生业主委员会。因特殊情况未能在九十日内组织召开首次业主大会会议的，可以延长三十日。
筹备组成员三次无故不参加筹备会议的，其成员资格自动终止。逾期未召开首次业主大会会议的，或者半数以上筹备组成员提出辞职或者成员资格终止的，筹备组自行解散，由街道办事处或者镇人民政府按照本条例的规定重新组织成立筹备组。
业主大会筹备组应当自业主委员会选举产生之日起，向业主委员会移交本条例第二十六条规定的资料，并终止活动。
日数余量 · 「自成立之日起九十日内」
-/
def check_653562bb8a03_29 := remaining .day 90
theorem rule_653562bb8a03_29 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_653562bb8a03_29 .day 89, check_653562bb8a03_29 .day 90, check_653562bb8a03_29 .day 91, check_653562bb8a03_29 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第三十四条　业主委员会由委员、候补委员组成。业主共同决定选举产生业主委员会委员、候补委员。业主委员会应当自选举产生之日起十五日内召开首次会议，从业主委员会委员中推选产生业主委员会主任、副主任。
业主委员会人数为单数，其任期除议事规则另有规定外一般为三年，可以连选连任。业主委员会组成人员数额和任期，主任、副主任、委员、候补委员产生规则等事项应当在业主大会议事规则中规定。
业主委员会候补委员可以参加业主委员会会议，享有发言权但没有投票、选举等表决权。
日数余量 · 「自选举产生之日起十五日内」
-/
def check_653562bb8a03_34 := remaining .day 15
theorem rule_653562bb8a03_34 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_653562bb8a03_34 .day 14, check_653562bb8a03_34 .day 15, check_653562bb8a03_34 .day 16, check_653562bb8a03_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第三十六条　业主委员会应当自选举产生之日起三十日内，持业主大会及业主委员会选举情况报告、业主大会议事规则、管理规约、业主委员会成员名单及基本情况等材料，经街道办事处或者镇人民政府审核后，在县（市、区）住房和城乡建设主管部门备案，并对以上报送材料的真实性负责。
县（市、区）住房和城乡建设主管部门应当自收到全部备案材料之日起五日内，完成备案并出具备案回执。经备案的业主委员会，其选举产生之日为成立日期。
备案事项发生变更时，业主委员会应当自变更之日起十五日内书面报告原备案单位，并告知物业服务人。
业主委员会持备案回执和备案的相关资料到街道办事处或者镇人民政府开具业主委员会印章刻制证明。
业主委员会印章由业主委员会保管。业主委员会印章的使用，应当由业主委员会会议决定。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_653562bb8a03_36 := remaining .day 30
theorem rule_653562bb8a03_36 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_653562bb8a03_36 .day 29, check_653562bb8a03_36 .day 30, check_653562bb8a03_36 .day 31, check_653562bb8a03_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第四十一条　业主委员会讨论、决定物业服务与管理公共事项，应当于会议召开三日前，以书面形式向村（居）民委员会通报会议议程，听取其意见和建议；并在物业服务区域内显著位置公告会议议程，听取业主的意见和建议。
业主委员会会议应当有过半数的委员出席，未出席会议的委员可以以书面形式、书面委托代理人或者通过业主决策网络信息系统等方式参与表决，业主委员会决定事项，应当经全体委员半数以上签字同意，并自作出决定之日起三日内在物业服务区域内显著位置予以公示。
日数余量 · 「自作出决定之日起三日内」
-/
def check_653562bb8a03_41 := remaining .day 3
theorem rule_653562bb8a03_41 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_653562bb8a03_41 .day 2, check_653562bb8a03_41 .day 3, check_653562bb8a03_41 .day 4, check_653562bb8a03_41 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第四十二条　业主委员会任期届满三个月前，应当书面向街道办事处或者镇人民政府报告，并在其指导下召开业主大会进行换届选举。
一个任期内，出现业主委员会无法正常履行职责的情形，或者业主委员会拒不履行职责的，在县（市、区）住房和城乡建设主管部门指导下，由街道办事处或者镇人民政府组织，物业所在地的村（居）民委员会协助，召开业主大会临时会议，改选、重选业主委员会。
业主委员会在规定时间内不组织换届选举的，街道办事处或者镇人民政府应当责令其限期组织换届选举；逾期仍不组织的，由街道办事处或者镇人民政府在村（居）民委员会的协助下，组织换届选举工作。
原业主委员会应当在新一届业主委员会成立后十日内将其保管的有关财务账簿凭证、档案等文件资料、印章及其他属于全体业主所有的财物移交新一届业主委员会，并做好交接工作。逾期不移交的，新一届业主委员会可以请求街道办事处或者镇人民政府督促移交。
日数余量 · 「十日内」
-/
def check_653562bb8a03_42 := remaining .day 10
theorem rule_653562bb8a03_42 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_653562bb8a03_42 .day 9, check_653562bb8a03_42 .day 10, check_653562bb8a03_42 .day 11, check_653562bb8a03_42 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第四十五条　有下列情形之一的，业主可以申请组建物业管理委员会：
（一）业主大会筹备组未能在本条例第二十九条规定的期限内召开业主大会的；
（二）具备成立业主大会条件但因其他原因未成立的；
（三）老旧小区、易地搬迁安置小区等不具备成立业主大会条件的；
（四）已召开首次业主大会，但未能选举产生业主委员会的。
任一情形 · 「有下列情形之一的，业主可以申请组建物业管理委员会：」
-/
def check_653562bb8a03_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_653562bb8a03_45 (x1 x2 x3 x4 : Bool) :
    check_653562bb8a03_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_653562bb8a03_45, and_assoc]
example : (check_653562bb8a03_45 false false false false, check_653562bb8a03_45 false false false true, check_653562bb8a03_45 true false false false) =
    (false, true, true) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第四十七条　物业管理委员会会议由主任或者由其委托的副主任召集和主持，三分之一以上的成员提出召开物业管理委员会会议的，主任应当组织召开会议。会议应当有过半数成员且过半数业主代表成员参加，业主代表成员不能委托代理人参加会议。
物业管理委员会会议作出决定须经全体成员半数以上表决同意。会议结束后三日内，物业管理委员会应当将会议情况以及决定事项在物业服务区域内显著位置公示十五日。
物业管理委员会任期一般不超过两年；超过两年的，街道办事处或者镇人民政府可以根据需要决定适当延长任期。
物业管理委员会自业主委员会选举产生之日起停止履行职责，并在七日内与业主委员会办理相关资料及财物移交手续后解散。
日数余量 · 「三日内」
-/
def check_653562bb8a03_47 := remaining .day 3
theorem rule_653562bb8a03_47 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_653562bb8a03_47 .day 2, check_653562bb8a03_47 .day 3, check_653562bb8a03_47 .day 4, check_653562bb8a03_47 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第五十二条　业主委员会或者物业管理委员会应当与选聘的物业服务人签订物业服务合同。物业服务合同应当包括以下内容：
（一）物业服务区域的基本情况；
（二）委托方和受托方的权利义务；
（三）物业服务事项、服务质量等级和服务标准；
（四）物业服务费用、停车费等收费标准和收取办法；
（五）物业服务区域的养护和维修；
（六）合同的期限、变更和解除；
（七）合同终止时物业资料、财物以及服务的交接；
（八）维修资金的管理和使用；
（九）物业服务用房的管理和使用；
（十）违约责任及解决纠纷的途径；
（十一）双方当事人约定的其他内容。
物业服务人公开作出的有利于业主的服务承诺，视为物业服务合同的组成部分。
物业服务人在履行好物业服务合同约定的服务事项基础上，可以根据业主需要，提供物业服务合同约定之外的高品质、多样化服务，并按照市场价格收取服务费用。
物业服务人提供的服务达不到合同约定的等级和标准的，不得按照约定的等级和标准收取费用。物业服务人不得以通知、声明、告示等方式作出对业主不公平、不合理的规定，或者减轻、免除其损害业主合法权益应当承担的责任。
物业服务人应当自物业服务合同签订之日起十五日内将物业服务合同向县（市、区）住房和城乡建设主管部门备案。
日数余量 · 「自物业服务合同签订之日起十五日内」
-/
def check_653562bb8a03_52 := remaining .day 15
theorem rule_653562bb8a03_52 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_653562bb8a03_52 .day 14, check_653562bb8a03_52 .day 15, check_653562bb8a03_52 .day 16, check_653562bb8a03_52 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第六十三条　物业服务合同期限届满九十日前，业主委员会或者物业管理委员会应当组织业主共同决定选聘或者续聘物业服务人。
决定续聘的，业主委员会或者物业管理委员会应当在物业服务合同期限届满前与物业服务人续签物业服务合同。决定选聘新的物业服务人的，应当提前六十日书面通知原物业服务人；原物业服务人应当在物业服务合同终止之日起十五日内退出物业服务区域，不得以物业服务中的债权债务纠纷未解决、阶段工作未完成等为由拒绝退出。合同对通知、退出期限另有约定的除外。
物业服务人决定不再续签物业服务合同的，应当在物业服务合同期限届满九十日前书面告知业主委员会或者物业管理委员会，并在物业服务区域内显著位置公告。合同对通知期限另有约定的除外。
物业服务期限届满后，业主委员会或者物业管理委员会没有依法作出续聘或者另聘物业服务人的决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。双方当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
日数余量 · 「十五日内」
-/
def check_653562bb8a03_63 := remaining .day 15
theorem rule_653562bb8a03_63 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_653562bb8a03_63 .day 14, check_653562bb8a03_63 .day 15, check_653562bb8a03_63 .day 16, check_653562bb8a03_63 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第六十四条　物业服务人应当在物业服务合同终止之日起十五日内，在县（市、区）住房和城乡建设主管部门和街道办事处或者镇人民政府的监督下，向业主委员会或者物业管理委员会移交下列资料和财物，并配合新的物业服务人做好交接工作：
（一）本条例第五十七条所规定的资料和档案；
（二）利用共有部分、共用设施设备等收益的收支情况明细账目和公共收益的结余；
（三）预收、代收、代交的相关费用及财务资料；
（四）物业服务用房；
（五）物业服务期间配置的属于业主共用的设施设备；
（六）其他应当移交的资料和财物。
物业服务人退出物业服务区域时，不得转移、损坏、隐匿、销毁物业资料和财物。
日数余量 · 「十五日内」
-/
def check_653562bb8a03_64 := remaining .day 15
theorem rule_653562bb8a03_64 (used : Nat) :
    (∃ r : Int, check_653562bb8a03_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_653562bb8a03_64 .day 14, check_653562bb8a03_64 .day 15, check_653562bb8a03_64 .day 16, check_653562bb8a03_64 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第八十八条　建设单位违反本条例规定，由县级以上住房和城乡建设主管部门按照下列规定给予处罚：
（一）建设单位在物业服务区域内不按照规定配置必要的物业服务用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。未经业主共同决定，擅自变更位置、抵押、分割、转让或者改变物业服务用房用途的，责令限期改正，给予警告，并处一万元以上十万元以下罚款；有收益的，所得收益用于物业服务区域内共有部分、共用设施设备的维修、养护，剩余部分由业主共同决定使用。
（二）建设单位未按照规定选聘前期物业服务人的，给予警告并责令限期改正，逾期未改正的，处十万元以下罚款。
（三）建设单位未向前期物业服务人移交有关资料的，责令限期改正；逾期仍不移交的，对建设单位予以通报，处一万元以上十万元以下罚款。
（四）建设单位在交接查验时，对不符合竣工验收资料的物业服务区域共有部分、共用设施设备拒不处理，责令限期改正；逾期未改正的，处五万元以上三十万元以下罚款。
（五）建设单位未将备案后的临时管理规约向房屋买受人明示并予以说明的，给予警告并责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_653562bb8a03_88 := inBand 10000000 50000000
theorem rule_653562bb8a03_88 (fen : Nat) :
    check_653562bb8a03_88 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_653562bb8a03_88 9999999, check_653562bb8a03_88 10000000, check_653562bb8a03_88 50000000, check_653562bb8a03_88 50000001) =
    (false, true, true, false) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第八十九条　物业服务人违反本条例规定，按照下列规定给予处罚：
（一）物业服务人未按规定建立和保存与业主权益相关的物业服务档案和资料的，由县级以上住房和城乡建设主管部门对物业服务人予以警告，并处三千元以上三万元以下罚款。
（二）物业服务人将其应当提供的物业服务转委托给第三人或者将全部物业服务支解后分别转委托给第三人的，由县级以上住房和城乡建设主管部门责令限期改正，处委托合同价款百分之三十以上百分之五十以下的罚款；委托所得收益，应当用于物业服务区域内共有部分、共用设施设备的维修、养护，剩余部分由业主共同决定使用；给业主造成损害后果的，依法承担民事责任。
（三）物业服务人未按规定公示相关事项的，由县级以上住房和城乡建设主管部门给予警告并责令限期改正，可以并处五千元以上三万元以下罚款。
（四）原物业服务人未按规定期限退出物业服务区域的，由县级以上住房和城乡建设主管部门责令其限期退出；逾期未退出的，处五万元以上三十万元以下罚款。
（五）物业服务人未按规定期限移交有关资料和财物的，由县级以上住房和城乡建设主管部门责令限期改正；逾期仍不移交有关资料和财物的，对物业服务人予以警告，并处一万元以上五万元以下罚款。物业服务人损坏、隐匿、销毁物业档案、资料和财物的，由县级以上住房和城乡建设主管部门责令交回，并处五万元以上十万元以下罚款；造成损害后果的，依法承担民事责任。
（六）物业服务人明知查验结果与竣工验收资料不符仍然承接的，由县级以上住房和城乡建设主管部门责令限期改正；逾期未改正的，处五万元以上三十万元以下罚款。
（七）物业服务人在接受委托代收有关费用时向业主收取手续费等额外费用的，由县级以上市场监督管理部门责令限期改正，并退还已收取的费用。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_653562bb8a03_89 := inBand 300000 3000000
theorem rule_653562bb8a03_89 (fen : Nat) :
    check_653562bb8a03_89 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_653562bb8a03_89 299999, check_653562bb8a03_89 300000, check_653562bb8a03_89 3000000, check_653562bb8a03_89 3000001) =
    (false, true, true, false) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第九十条　将人民防空工程停车位出售、附赠的，由县级以上人民防空主管部门责令限期改正，没收违法所得；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_653562bb8a03_90 := inBand 5000000 20000000
theorem rule_653562bb8a03_90 (fen : Nat) :
    check_653562bb8a03_90 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_653562bb8a03_90 4999999, check_653562bb8a03_90 5000000, check_653562bb8a03_90 20000000, check_653562bb8a03_90 20000001) =
    (false, true, true, false) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第九十一条　擅自挪用、侵占物业共有部分经营收益的，由县级以上住房和城乡建设主管部门责令限期改正，给予警告，并对个人处一千元以上一万元以下罚款，对单位处五万元以上二十万元以下罚款，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_653562bb8a03_91 := inBand 100000 1000000
theorem rule_653562bb8a03_91 (fen : Nat) :
    check_653562bb8a03_91 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_653562bb8a03_91 99999, check_653562bb8a03_91 100000, check_653562bb8a03_91 1000000, check_653562bb8a03_91 1000001) =
    (false, true, true, false) := by decide

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文
第三十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_4bfbf97d6eb8_38 := reached 20250501
theorem rule_4bfbf97d6eb8_38 (d : Nat) (h : check_4bfbf97d6eb8_38 d) (later : Nat) (le : d ≤ later) :
    check_4bfbf97d6eb8_38 later := reached_later h le
example : ¬ check_4bfbf97d6eb8_38 20250430 ∧ check_4bfbf97d6eb8_38 20250501 := by
  unfold check_4bfbf97d6eb8_38 reached
  decide

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文
第二十七条　违反本条例的规定，具有下列情形之一的，由县级以上人民政府主管部门依法予以处罚：
（一）对伪造硒产品产地的，伪造或者冒用他人厂名、厂址的，伪造或者冒用硒产品认证标志等质量标志的，由市场监督管理部门责令改正，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款；有违法所得的，并处没收违法所得；情节严重的，依法吊销营业执照；
（二）假冒硒产品专利的，除依法承担民事责任外，由市场监督管理部门责令改正并予公告，没收违法所得，可以并处违法所得四倍以下的罚款；没有违法所得的，可以处二十万元以下的罚款；构成犯罪的，依法追究刑事责任；
其他侵犯硒产品商标、品牌、专用标志或者专利的，按照有关法律法规进行处罚，构成犯罪的，依法追究刑事责任。
任一情形 · 「违反本条例的规定，具有下列情形之一的，由县级以上人民政府主管部门依法予以处罚：」
-/
def check_cb192b0190a6_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_cb192b0190a6_27 (x1 x2 : Bool) :
    check_cb192b0190a6_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_cb192b0190a6_27]
example : (check_cb192b0190a6_27 false false, check_cb192b0190a6_27 false true, check_cb192b0190a6_27 true false) =
    (false, true, true) := by decide

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文
第三十七条　本条例自2025年9月30日起施行。
施行日 · 「本条例自2025年9月30日起施行。」
-/
def check_279066df337a_37 := reached 20250930
theorem rule_279066df337a_37 (d : Nat) (h : check_279066df337a_37 d) (later : Nat) (le : d ≤ later) :
    check_279066df337a_37 later := reached_later h le
example : ¬ check_279066df337a_37 20250929 ∧ check_279066df337a_37 20250930 := by
  unfold check_279066df337a_37 reached
  decide

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文
第九条　有下列情形之一的，不再担任街道居民议事会成员，由人大街道工委报街道党工委决定，人大街道工委予以公布：
（一）因犯罪受到刑事处罚，或者因违规违纪受到党纪政务重处分的；
（二）向人大街道工委申请退出并被接受的；
（三）未经人大街道工委批准两次不出席街道居民议事会会议的；
（四）其他不再符合第七条规定情形的。
任一情形 · 「有下列情形之一的，不再担任街道居民议事会成员，由人大街道工委报街道党工委决定，人大街道工委予以公布：」
-/
def check_f027bfb22b4c_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f027bfb22b4c_9 (x1 x2 x3 x4 : Bool) :
    check_f027bfb22b4c_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f027bfb22b4c_9, and_assoc]
example : (check_f027bfb22b4c_9 false false false false, check_f027bfb22b4c_9 false false false true, check_f027bfb22b4c_9 true false false false) =
    (false, true, true) := by decide

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文
第二十四条　本规定自2026年6月1日起施行。
施行日 · 「本规定自2026年6月1日起施行。」
-/
def check_f027bfb22b4c_24 := reached 20260601
theorem rule_f027bfb22b4c_24 (d : Nat) (h : check_f027bfb22b4c_24 d) (later : Nat) (le : d ≤ later) :
    check_f027bfb22b4c_24 later := reached_later h le
example : ¬ check_f027bfb22b4c_24 20260531 ∧ check_f027bfb22b4c_24 20260601 := by
  unfold check_f027bfb22b4c_24 reached
  decide

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文
第二十八条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_335dc8225a58_28 := reached 20250301
theorem rule_335dc8225a58_28 (d : Nat) (h : check_335dc8225a58_28 d) (later : Nat) (le : d ≤ later) :
    check_335dc8225a58_28 later := reached_later h le
example : ¬ check_335dc8225a58_28 20250228 ∧ check_335dc8225a58_28 20250301 := by
  unfold check_335dc8225a58_28 reached
  decide

end LocalLaw.Supplement
