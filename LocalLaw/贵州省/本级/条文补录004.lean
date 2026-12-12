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

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第四十条　业主委员会任期届满九十日前，应当在街道办事处或者乡镇人民政府指导下，组织召开业主大会会议进行业主委员会换届选举；居（村）民委员会应当给予指导和协助。
业主委员会任期届满未换届的，街道办事处或者乡镇人民政府应当自期满之日起九十日内组织重新选举业主委员会。
业主委员会换届选举结束后三十日内，上一届业主委员会应当将其保管的财物、档案资料、印章等移交新一届业主委员会，并配合办理金融机构账户信息更改。
日数余量 · 「自期满之日起九十日内」
-/
def check_6294190bf7d2_40 := remaining .day 90
theorem rule_6294190bf7d2_40 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_6294190bf7d2_40 .day 89, check_6294190bf7d2_40 .day 90, check_6294190bf7d2_40 .day 91, check_6294190bf7d2_40 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第四十二条　有下列情形之一的，街道办事处或者乡镇人民政府负责组建物业管理委员会：
（一）不具备成立业主大会条件；
（二）具备成立业主大会条件，但确有困难未成立；
（三）业主大会成立后，未能选举产生业主委员会；
（四）原业主委员会任期届满，未能按照本条例规定选举产生新一届业主委员会。
任一情形 · 「有下列情形之一的，街道办事处或者乡镇人民政府负责组建物业管理委员会：」
-/
def check_6294190bf7d2_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6294190bf7d2_42 (x1 x2 x3 x4 : Bool) :
    check_6294190bf7d2_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6294190bf7d2_42, and_assoc]
example : (check_6294190bf7d2_42 false false false false, check_6294190bf7d2_42 false false false true, check_6294190bf7d2_42 true false false false) =
    (false, true, true) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第四十五条　物业管理委员会会议由主任或者由主任委托副主任召集和主持，三分之一以上成员提出召开物业管理委员会会议的，主任应当组织召开会议。
会议应当有过半数成员且过半数业主代表成员参加，业主代表成员不能委托代理人参加会议。
物业管理委员会决定的事项应当经过半数成员签字同意。会议结束后三日内，物业管理委员会应当将会议情况以及决定事项在物业管理区域内显著位置以及通过网络公示。
日数余量 · 「三日内」
-/
def check_6294190bf7d2_45 := remaining .day 3
theorem rule_6294190bf7d2_45 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_6294190bf7d2_45 .day 2, check_6294190bf7d2_45 .day 3, check_6294190bf7d2_45 .day 4, check_6294190bf7d2_45 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第四十七条　已成立业主大会并选举产生业主委员会或者因物业管理区域调整等原因致使物业管理委员会没有存续必要的，街道办事处或者乡镇人民政府应当在三十日内解散物业管理委员会，并在物业管理区域内显著位置以及通过网络公示。
日数余量 · 「三十日内」
-/
def check_6294190bf7d2_47 := remaining .day 30
theorem rule_6294190bf7d2_47 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6294190bf7d2_47 .day 29, check_6294190bf7d2_47 .day 30, check_6294190bf7d2_47 .day 31, check_6294190bf7d2_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第四十八条　业主有权查阅业主大会、业主委员会、物业管理委员会的会议资料、记录，有权就涉及自身利益的事项向业主委员会、物业管理委员会提出询问，业主委员会、物业管理委员会应当在收到询问之日起十日内予以解释或者答复。
日数余量 · 「十日内」
-/
def check_6294190bf7d2_48 := remaining .day 10
theorem rule_6294190bf7d2_48 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6294190bf7d2_48 .day 9, check_6294190bf7d2_48 .day 10, check_6294190bf7d2_48 .day 11, check_6294190bf7d2_48 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第五十八条　物业服务人应当在物业管理区域内显著位置以及通过网络如实公示、及时更新下列信息：
（一）物业服务人的营业执照、项目负责人和联系方式等信息；
（二）物业服务事项和服务标准；
（三）物业费收取标准和收取方式；
（四）建设单位已交付业主的房屋套数、专有部分面积、业主实际入住户数等涉及业主大会成立条件的基本信息；
（五）利用业主共有部分进行经营的授权依据、经营收入、合理成本和收益等情况；
（六）物业服务合同履行情况；
（七）法律、法规规定和合同约定应当公示的其他信息。
前款第一项至第三项事项应当持续公示；其他事项应当每半年公示一次，公示期不得少于三十日。
业主对公示内容提出异议的，物业服务人应当在十日内予以答复。
日数余量 · 「十日内」
-/
def check_6294190bf7d2_58 := remaining .day 10
theorem rule_6294190bf7d2_58 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6294190bf7d2_58 .day 9, check_6294190bf7d2_58 .day 10, check_6294190bf7d2_58 .day 11, check_6294190bf7d2_58 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第五十九条　物业服务人不得有下列行为：
（一）违反物业服务合同减少服务内容，降低服务标准，擅自设置收费项目和提高收费标准；
（二）擅自利用业主共有部分开展经营活动，挪用、侵占业主共有部分收益；
（三）泄露业主信息；
（四）强制或者变相强制业主通过指纹、人脸识别等生物识别信息方式使用共用设施设备；
（五）采取停止供水、供电、供气，限制业主进出或者使用电梯等方式催交物业费；
（六）强行推销装饰装修材料；
（七）无正当理由以断水、断电等方式阻止装饰装修施工，阻止装饰装修人员和材料进出物业管理区域；
（八）法律、法规规定或者其他损害业主合法权益的情形。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_6294190bf7d2_59 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6294190bf7d2_59 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6294190bf7d2_59 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6294190bf7d2_59, and_assoc]
example : (check_6294190bf7d2_59 false false false false false false false false, check_6294190bf7d2_59 false false false false false false false true, check_6294190bf7d2_59 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第六十一条　业主共同决定自行管理物业管理区域，应当制定和表决通过自行管理方案。自行管理方案应当包括管理事项、执行机构或者执行人、管理方式、费用收支、责任承担等内容。
自行管理方案约定将物业管理区域内的秩序维护、环境卫生、园林绿化、共用设施设备维修养护等专项服务委托专业服务机构的，应当依法签订服务合同。
自行管理方案应当自通过之日起三十日内报物业所在地县级人民政府住房和城乡建设主管部门、街道办事处或者乡镇人民政府备案。
日数余量 · 「自行管理方案应当自通过之日起三十日内」
-/
def check_6294190bf7d2_61 := remaining .day 30
theorem rule_6294190bf7d2_61 (used : Nat) :
    (∃ r : Int, check_6294190bf7d2_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6294190bf7d2_61 .day 29, check_6294190bf7d2_61 .day 30, check_6294190bf7d2_61 .day 31, check_6294190bf7d2_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第七十七条　建设单位有下列情形之一的，由县级以上人民政府住房和城乡建设主管部门给予处罚：
（一）违反本条例第十条第一款规定的，责令限期改正，给予警告；逾期未改正的，处以一万元以上五万元以下罚款；
（二）违反本条例第二十条第二款、第二十二条、第五十二条规定的，责令限期改正，给予警告；逾期未改正的，处以五千元以上一万元以下罚款。
任一情形 · 「建设单位有下列情形之一的，由县级以上人民政府住房和城乡建设主管部门给予处罚：」
-/
def check_6294190bf7d2_77 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_6294190bf7d2_77 (x1 x2 : Bool) :
    check_6294190bf7d2_77 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_6294190bf7d2_77]
example : (check_6294190bf7d2_77 false false, check_6294190bf7d2_77 false true, check_6294190bf7d2_77 true false) =
    (false, true, true) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第七十八条　物业服务人有下列情形之一的，由县级以上人民政府住房和城乡建设主管部门给予处罚：
（一）违反本条例第五十八条规定的，责令限期改正，给予警告；
（二）违反本条例第五十九条第六项规定的，责令限期改正，没收违法所得，并处以一倍以上三倍以下罚款；
（三）违反本条例第五十九条第七项规定的，责令限期改正；逾期未改正的，处以二万元以上五万元以下罚款；
（四）违反本条例第六十条第一款规定的，责令限期退出，给予警告；逾期未改正的，处以一万元以上十万元以下罚款；
（五）违反本条例第六十六条第一款规定的，责令限期改正，给予警告，处以五万元以上十万元以下罚款。
任一情形 · 「物业服务人有下列情形之一的，由县级以上人民政府住房和城乡建设主管部门给予处罚：」
-/
def check_6294190bf7d2_78 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6294190bf7d2_78 (x1 x2 x3 x4 x5 : Bool) :
    check_6294190bf7d2_78 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6294190bf7d2_78, and_assoc]
example : (check_6294190bf7d2_78 false false false false false, check_6294190bf7d2_78 false false false false true, check_6294190bf7d2_78 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第七十九条　违反本条例第六十九条第四项至第五项规定的，由县级以上人民政府住房和城乡建设主管部门或者其他有关行政主管部门责令改正，恢复原状，处以五百元以上一千元以下罚款；造成他人损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6294190bf7d2_79 := inBand 50000 100000
theorem rule_6294190bf7d2_79 (fen : Nat) :
    check_6294190bf7d2_79 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6294190bf7d2_79 49999, check_6294190bf7d2_79 50000, check_6294190bf7d2_79 100000, check_6294190bf7d2_79 100001) =
    (false, true, true, false) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第八十条　违反本条例第七十一条第五项规定的，由县级以上人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，可处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6294190bf7d2_80 := inBand 500000 3000000
theorem rule_6294190bf7d2_80 (fen : Nat) :
    check_6294190bf7d2_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6294190bf7d2_80 499999, check_6294190bf7d2_80 500000, check_6294190bf7d2_80 3000000, check_6294190bf7d2_80 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第八十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_6294190bf7d2_85 := reached 20250101
theorem rule_6294190bf7d2_85 (d : Nat) (h : check_6294190bf7d2_85 d) (later : Nat) (le : d ≤ later) :
    check_6294190bf7d2_85 later := reached_later h le
example : ¬ check_6294190bf7d2_85 20241231 ∧ check_6294190bf7d2_85 20250101 := by
  unfold check_6294190bf7d2_85 reached
  decide

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文
第二十六条　有下列行为之一的，由县级以上人民政府卫生行政部门予以取缔，没收违法所得，并可处以1万元以上5万元以下罚款；情节严重的，并可处以5万元以上10万元以下罚款：
（一）非法采集血液的；
（二）血站、医疗机构出售无偿献血血液的；
（三）非法组织他人出卖血液的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_fc22918bcd9f_26 := inBand 1000000 5000000
theorem rule_fc22918bcd9f_26 (fen : Nat) :
    check_fc22918bcd9f_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fc22918bcd9f_26 999999, check_fc22918bcd9f_26 1000000, check_fc22918bcd9f_26 5000000, check_fc22918bcd9f_26 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文
第六十八条　国家机关及其工作人员在生态文明建设工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法及时向社会发布有关生态文明建设信息或者弄虚作假；
（二）不依法制定、公布落后生产技术、工艺、设备、材料和产品限期淘汰计划；
（三）引进不符合生态环境保护法律、法规、政策、规划和强制性标准项目；
（四）无正当理由不接受监督；
（五）未依法实施监督管理；
（六）未依法及时受理检举、投诉和控告或者不及时对检举、投诉和控告事项进行调查、处理；
（七）未完成生态文明建设目标责任；
（八）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「国家机关及其工作人员在生态文明建设工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_7dcdcdea39ef_68 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7dcdcdea39ef_68 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7dcdcdea39ef_68 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7dcdcdea39ef_68, and_assoc]
example : (check_7dcdcdea39ef_68 false false false false false false false false, check_7dcdcdea39ef_68 false false false false false false false true, check_7dcdcdea39ef_68 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文
第六十二条　排污单位未按照省人民政府生态环境主管部门的规定设置排污口标志牌或者擅自拆除、移动排污口标志牌的，责令限期改正，由县级以上人民政府生态环境主管部门处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_99ecb89ee271_62 := inBand 1000000 5000000
theorem rule_99ecb89ee271_62 (fen : Nat) :
    check_99ecb89ee271_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_99ecb89ee271_62 999999, check_99ecb89ee271_62 1000000, check_99ecb89ee271_62 5000000, check_99ecb89ee271_62 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文
第六十四条　违反本条例规定，未向社会公开或者不如实公开污染物排放信息、温室气体排放信息等生态环境信息的，由负有生态环境保护监督管理职责的部门按照职责分工责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令限制生产、停产整治，并公告上述生态环境信息。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_99ecb89ee271_64 := inBand 2000000 20000000
theorem rule_99ecb89ee271_64 (fen : Nat) :
    check_99ecb89ee271_64 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_99ecb89ee271_64 1999999, check_99ecb89ee271_64 2000000, check_99ecb89ee271_64 20000000, check_99ecb89ee271_64 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文
第六条　新建、改建、扩建生活饮用水供水工程，建设单位应当在选址阶段向县级人民政府卫生行政部门申请卫生审查。县级人民政府卫生行政部门应当自受理审查申请之日起20日内，按照国家规定的卫生标准、卫生规范和卫生要求进行审查并作出决定。审查合格的，发给卫生审查认可书；审查不合格的，出具书面意见，建设单位按照书面意见的要求改进后，重新提出申请。
新建、改建、扩建生活饮用水供水工程设计审查和竣工验收应当有卫生行政部门参加。
日数余量 · 「自受理审查申请之日起20日内」
-/
def check_801b24a25628_6 := remaining .day 20
theorem rule_801b24a25628_6 (used : Nat) :
    (∃ r : Int, check_801b24a25628_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_801b24a25628_6 .day 19, check_801b24a25628_6 .day 20, check_801b24a25628_6 .day 21, check_801b24a25628_6 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文
第七条　供水单位供水前，应当向县级人民政府卫生行政部门申领生活饮用水卫生许可证。未取得生活饮用水卫生许可证的，不得供水。
供水单位取得生活饮用水卫生许可证应当具备下列条件：
（一）供水水质符合国家饮用水卫生标准；
（二）有水质净化及消毒设施；
（三）有直接从事供水、管水的人员，并持有有效健康证明；
（四）有供水设施清洗和水质消毒、检验等卫生管理制度；
（五）配备必要的水质检测人员和仪器设备；
（六）生产环境、工艺流程、卫生设施、消毒管理等符合国家规定的卫生标准、卫生规范和卫生要求。
全部条件 · 「供水单位取得生活饮用水卫生许可证应当具备下列条件：」
-/
def check_801b24a25628_7 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_801b24a25628_7 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_801b24a25628_7 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_801b24a25628_7, and_assoc]
example : (check_801b24a25628_7 true true true true true true, check_801b24a25628_7 true true true true true false, check_801b24a25628_7 false true true true true true) =
    (true, false, false) := by decide

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文
第十五条　省人民政府卫生行政部门应当自受理生产涉及生活饮用水卫生安全产品卫生许可证申请之日起20日内进行审查并作出决定。对符合条件的，颁发涉及生活饮用水卫生安全产品卫生许可证；对不符合条件的，作出不予行政许可的书面决定并说明理由。
日数余量 · 「自受理生产涉及生活饮用水卫生安全产品卫生许可证申请之日起20日内」
-/
def check_801b24a25628_15 := remaining .day 20
theorem rule_801b24a25628_15 (used : Nat) :
    (∃ r : Int, check_801b24a25628_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_801b24a25628_15 .day 19, check_801b24a25628_15 .day 20, check_801b24a25628_15 .day 21, check_801b24a25628_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文
第二十四条　违反本条例规定，有下列情形之一，尚不构成犯罪的，由县级以上人民政府卫生行政部门给予警告，责令限期改正；逾期不改的，处1000元以上1万元以下罚款；情节严重的，处1万元以上2万元以下罚款，已取得卫生许可证的，吊销卫生许可证：
（一）新建、改建、扩建生活饮用水供水工程未按照规定向卫生行政部门申请卫生审查的；
（二）未取得生活饮用水卫生许可证供水的；
（三）生产涉及生活饮用水卫生安全的产品未取得产品卫生许可证的；
（四）集中式供水、二次供水、管道直饮水供水、瓶装桶装供水、生产涉及生活饮用水卫生安全产品不符合卫生要求的。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_801b24a25628_24 := inBand 100000 1000000
theorem rule_801b24a25628_24 (fen : Nat) :
    check_801b24a25628_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_801b24a25628_24 99999, check_801b24a25628_24 100000, check_801b24a25628_24 1000000, check_801b24a25628_24 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文
第二十五条　违反本条例规定，有下列行为之一，由县级以上人民政府卫生行政部门或者有关行政部门给予警告，责令限期改正；逾期不改的，处500元以上5000元以下罚款：
（一）安排未经生活饮用水卫生知识培训、未取得健康合格证的人员直接从事供水、管水工作的；
（二）导致生活饮用水污染的有关责任单位或者责任人员未按照规定向有关部门报告污染情况的；
（三）供水责任单位未按照规定进行水质检验，并报送检验报告的。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_801b24a25628_25 := inBand 50000 500000
theorem rule_801b24a25628_25 (fen : Nat) :
    check_801b24a25628_25 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_801b24a25628_25 49999, check_801b24a25628_25 50000, check_801b24a25628_25 500000, check_801b24a25628_25 500001) =
    (false, true, true, false) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第十九条　电梯安装、改造、修理竣工后，安装、改造、修理的施工单位应当在验收后三十日内将以下相关技术资料和文件移交电梯使用单位：
（一）电梯出厂资料和安装技术资料；
（二）电梯自检报告；
（三）电梯监督检验合格报告；
（四）双方约定的其他资料。
电梯交付使用前，电梯的安装、改造、修理单位应当采取有效措施禁止任何单位或者个人使用电梯。
日数余量 · 「三十日内」
-/
def check_66b9ba44518c_19 := remaining .day 30
theorem rule_66b9ba44518c_19 (used : Nat) :
    (∃ r : Int, check_66b9ba44518c_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_66b9ba44518c_19 .day 29, check_66b9ba44518c_19 .day 30, check_66b9ba44518c_19 .day 31, check_66b9ba44518c_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第三十五条　电梯变更维护保养单位的，电梯使用单位应当在新合同生效后三十日内告知当地县级人民政府市场监管部门，更换特种设备使用标志。
日数余量 · 「三十日内」
-/
def check_66b9ba44518c_35 := remaining .day 30
theorem rule_66b9ba44518c_35 (used : Nat) :
    (∃ r : Int, check_66b9ba44518c_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_66b9ba44518c_35 .day 29, check_66b9ba44518c_35 .day 30, check_66b9ba44518c_35 .day 31, check_66b9ba44518c_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第三十八条　电梯维护保养单位发现电梯使用单位有下列情形之一的，应当及时向当地县级人民政府市场监管部门报告：
（一）使用未经检验或者检验不合格电梯的；
（二）使用存在事故隐患和报停、报废电梯的；
（三）违规进行电梯修理、改造的；
（四）其他危及电梯安全使用的行为。
任一情形 · 「电梯维护保养单位发现电梯使用单位有下列情形之一的，应当及时向当地县级人民政府市场监管部门报告：」
-/
def check_66b9ba44518c_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_66b9ba44518c_38 (x1 x2 x3 x4 : Bool) :
    check_66b9ba44518c_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_66b9ba44518c_38, and_assoc]
example : (check_66b9ba44518c_38 false false false false, check_66b9ba44518c_38 false false false true, check_66b9ba44518c_38 true false false false) =
    (false, true, true) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第五十条　县级人民政府应当加强对住宅电梯管理的统筹协调，搭建住宅电梯多元共治网络平台，建立由市场监管部门及其派出机构、乡镇人民政府（街道办事处、社区服务管理机构）、村（居）民委员会、义务监督员组成的住宅电梯管理网格，将电梯监管责任明确到人、覆盖到所有电梯，并将监管人员信息和投诉电话在电梯轿厢内公示。
县级人民政府应当建立健全住宅电梯管理部门联动机制，对涉及电梯的投诉、举报，由县级人民政府市场监管部门统一受理，属于本部门职责的应当及时核实、处理、答复；不属于本部门职责的，应当在三日内移交有权处理的部门，并告知投诉、举报人。有权处理的部门应当及时处理，不得推诿。
日数余量 · 「三日内」
-/
def check_66b9ba44518c_50 := remaining .day 3
theorem rule_66b9ba44518c_50 (used : Nat) :
    (∃ r : Int, check_66b9ba44518c_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_66b9ba44518c_50 .day 2, check_66b9ba44518c_50 .day 3, check_66b9ba44518c_50 .day 4, check_66b9ba44518c_50 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第五十九条　住宅电梯经检验或者安全评估确认存在严重事故隐患，可能危及人身财产安全，需要使用住宅专项维修资金进行电梯更新、改造、修理的，按照以下程序办理：
（一）已交存住宅专项维修资金且由住房城乡建设部门代管的，由电梯使用单位、业主委员会或者相关业主代表向当地住房城乡建设部门书面申请紧急拨付使用住宅专项维修资金，住房城乡建设部门应当自收到申请之日起五日内完成审核，经审核同意后立即向专户管理银行发出从相关业主住宅专项维修资金分户账中划转住宅专项维修资金的通知，专户管理银行将所需资金划转至维修单位；同时，住房城乡建设部门应当将住宅专项维修资金的紧急使用情况向业主进行公示。
（二）已交存住宅专项维修资金且已划转业主大会管理的，由电梯使用单位向业主委员会申请列支住宅专项维修资金，业主委员会应当及时审核，经审核同意后立即向专户管理银行发出从相关业主住宅专项维修资金分户账中划转住宅专项维修资金的通知，专户管理银行将所需资金划转至维修单位；同时，业主委员会应当将住宅专项维修资金的紧急使用情况向当地住房城乡建设部门备案，并向业主进行公示。
未缴纳住宅专项维修资金或者住宅专项维修资金余额不足的，住宅电梯更新、改造、修理的费用由电梯所在建筑物的业主协商承担。
日数余量 · 「自收到申请之日起五日内」
-/
def check_66b9ba44518c_59 := remaining .day 5
theorem rule_66b9ba44518c_59 (used : Nat) :
    (∃ r : Int, check_66b9ba44518c_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_66b9ba44518c_59 .day 4, check_66b9ba44518c_59 .day 5, check_66b9ba44518c_59 .day 6, check_66b9ba44518c_59 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第六十四条　电梯使用单位违反本条例第十二条第二款规定的，由县级以上人民政府市场监管部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_66b9ba44518c_64 := inBand 1000000 5000000
theorem rule_66b9ba44518c_64 (fen : Nat) :
    check_66b9ba44518c_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_66b9ba44518c_64 999999, check_66b9ba44518c_64 1000000, check_66b9ba44518c_64 5000000, check_66b9ba44518c_64 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第六十五条　电梯生产单位违反本条例第十三条规定的，由县级以上人民政府市场监管部门责令改正，处以一万元以上五万元以下罚款；情节严重的，处以五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_66b9ba44518c_65 := inBand 1000000 5000000
theorem rule_66b9ba44518c_65 (fen : Nat) :
    check_66b9ba44518c_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_66b9ba44518c_65 999999, check_66b9ba44518c_65 1000000, check_66b9ba44518c_65 5000000, check_66b9ba44518c_65 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第六十六条　电梯改造单位违反本条例第十七条第四款的规定，未加贴电梯改造铭牌的，由县级以上人民政府市场监管部门责令改正，处以五千元以上二万元以下罚款。
电梯移装、改造、修理单位违反本条例第十七条第五款规定的，由县级以上人民政府市场监管部门责令改正，处以一万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_66b9ba44518c_66 := inBand 500000 2000000
theorem rule_66b9ba44518c_66 (fen : Nat) :
    check_66b9ba44518c_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_66b9ba44518c_66 499999, check_66b9ba44518c_66 500000, check_66b9ba44518c_66 2000000, check_66b9ba44518c_66 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第六十七条　电梯使用单位、安装单位违反本条例第十八条规定的，由县级以上人民政府市场监管部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_66b9ba44518c_67 := inBand 1000000 5000000
theorem rule_66b9ba44518c_67 (fen : Nat) :
    check_66b9ba44518c_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_66b9ba44518c_67 999999, check_66b9ba44518c_67 1000000, check_66b9ba44518c_67 5000000, check_66b9ba44518c_67 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第六十八条　电梯安装、改造、修理单位违反本条例第十九条第二款规定的，由县级以上人民政府市场监管部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_66b9ba44518c_68 := inBand 1000000 5000000
theorem rule_66b9ba44518c_68 (fen : Nat) :
    check_66b9ba44518c_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_66b9ba44518c_68 999999, check_66b9ba44518c_68 1000000, check_66b9ba44518c_68 5000000, check_66b9ba44518c_68 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第六十九条　电梯使用单位有下列情形之一的，由县级以上人民政府市场监管部门责令限期改正；逾期未改正的，处以五千元以上三万元以下罚款：
（一）违反本条例第二十三条第四项、第五项规定的；
（二）违反本条例第三十五条规定的；
（三）违反本条例第五十六条第一项、第三项规定的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_66b9ba44518c_69 := inBand 500000 3000000
theorem rule_66b9ba44518c_69 (fen : Nat) :
    check_66b9ba44518c_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_66b9ba44518c_69 499999, check_66b9ba44518c_69 500000, check_66b9ba44518c_69 3000000, check_66b9ba44518c_69 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第七十条　电梯使用单位有下列情形之一的，由县级以上人民政府市场监管部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款：
（一）违反本条例第二十三条第一项、第九项规定的；
（二）违反本条例第二十八条规定的；
（三）违反本条例第三十七条第二款规定的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_66b9ba44518c_70 := inBand 1000000 5000000
theorem rule_66b9ba44518c_70 (fen : Nat) :
    check_66b9ba44518c_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_66b9ba44518c_70 999999, check_66b9ba44518c_70 1000000, check_66b9ba44518c_70 5000000, check_66b9ba44518c_70 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第七十一条　单位和个人违反本条例第二十六条第三项、第四项、第十二项规定的，由县级以上人民政府市场监管部门责令限期改正；逾期未改正的，对个人可处以二百元以上一千元以下罚款，对单位可处以一万元以上五万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_66b9ba44518c_71 := inBand 20000 100000
theorem rule_66b9ba44518c_71 (fen : Nat) :
    check_66b9ba44518c_71 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_66b9ba44518c_71 19999, check_66b9ba44518c_71 20000, check_66b9ba44518c_71 100000, check_66b9ba44518c_71 100001) =
    (false, true, true, false) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第七十三条　电梯维护保养单位有下列情形之一的，由县级以上人民政府市场监管部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款：
（一）违反本条例第三十三条第二款规定，将承揽的业务分包、转包的；
（二）违反本条例第三十七条第一款规定的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_66b9ba44518c_73 := inBand 1000000 5000000
theorem rule_66b9ba44518c_73 (fen : Nat) :
    check_66b9ba44518c_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_66b9ba44518c_73 999999, check_66b9ba44518c_73 1000000, check_66b9ba44518c_73 5000000, check_66b9ba44518c_73 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第十一条　畜禽定点屠宰场（点）应当具备下列条件：
（一）有与屠宰规模相适应、水质符合国家规定标准的用水供应条件；
（二）有符合国家规定的设施设备和运载工具；
（三）有依法取得健康证明的屠宰技术人员；
（四）有经考核合格的兽医卫生检验人员；
（五）依法取得动物防疫条件合格证和其他法律、法规规定的证明文件。
全部条件 · 「畜禽定点屠宰场（点）应当具备下列条件：」
-/
def check_a05095de9da9_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_a05095de9da9_11 (x1 x2 x3 x4 x5 : Bool) :
    check_a05095de9da9_11 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_a05095de9da9_11, and_assoc]
example : (check_a05095de9da9_11 true true true true true, check_a05095de9da9_11 true true true true false, check_a05095de9da9_11 false true true true true) =
    (true, false, false) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第十三条　畜禽定点屠宰场（点）不得出借、转让畜禽定点屠宰证书和标志牌。任何单位和个人不得冒用或者使用伪造的畜禽定点屠宰证书和标志牌。
畜禽定点屠宰场（点）变更生产地址、在异地设立分场或者车间的，应当按照本条例第十二条规定程序申请、建设、颁证后投入使用。
畜禽定点屠宰场（点）改建、扩建的，应当符合本条例规定的要求和条件。
畜禽定点屠宰场（点）变更名称、法定代表人（负责人）的，应当在市场监督管理部门办理变更登记手续后十五个工作日内，向市州人民政府申请办理变更畜禽定点屠宰证书。
工作日数余量 · 「十五个工作日内」
-/
def check_a05095de9da9_13 := remaining .workday 15
theorem rule_a05095de9da9_13 (used : Nat) :
    (∃ r : Int, check_a05095de9da9_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_a05095de9da9_13 .workday 14, check_a05095de9da9_13 .workday 15, check_a05095de9da9_13 .workday 16, check_a05095de9da9_13 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第三十五条　违反本条例规定，未经定点从事猪牛羊屠宰活动的，由农业农村主管部门责令关闭，没收猪牛羊、猪牛羊产品、屠宰工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款。
违反本条例规定，实行定点屠宰的区域，未经定点从事鸡鸭鹅屠宰活动的，由农业农村主管部门责令关闭，没收鸡鸭鹅、鸡鸭鹅产品、屠宰工具和设备以及违法所得；货值金额不足一万元的，并处货值金额三倍以上五倍以下的罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_a05095de9da9_35 := inBand 5000000 10000000
theorem rule_a05095de9da9_35 (fen : Nat) :
    check_a05095de9da9_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a05095de9da9_35 4999999, check_a05095de9da9_35 5000000, check_a05095de9da9_35 10000000, check_a05095de9da9_35 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第三十八条　违反本条例规定，畜禽定点屠宰场（点）出场未经肉品品质检验或者经肉品品质检验不合格的畜禽产品的，由农业农村主管部门责令停业整顿，没收畜禽产品和违法所得；货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；对直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，依法吊销畜禽定点屠宰证书，收回标志牌。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_a05095de9da9_38 := inBand 10000000 15000000
theorem rule_a05095de9da9_38 (fen : Nat) :
    check_a05095de9da9_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_a05095de9da9_38 9999999, check_a05095de9da9_38 10000000, check_a05095de9da9_38 15000000, check_a05095de9da9_38 15000001) =
    (false, true, true, false) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第四十条　违反本条例规定，畜禽定点屠宰场（点）屠宰注水或者注入其他物质的畜禽的，由农业农村主管部门责令停业整顿，没收注水或者注入其他物质的畜禽、畜禽产品和违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；对直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，依法吊销畜禽定点屠宰证书，收回标志牌。
违反本条例规定，畜禽定点屠宰场（点）屠宰病死、毒死、死因不明、染疫或者疑似染疫畜禽的，由农业农村主管部门责令改正、采取补救措施，没收违法所得、畜禽和畜禽产品，并处同类检疫合格畜禽、畜禽产品货值金额十五倍以上三十倍以下的罚款；同类检疫合格畜禽、畜禽产品货值金额不足一万元的，并处五万元以上十五万元以下的罚款；其中依法应当检疫而未检疫的，依照有关法律、法规规定处罚。
第二款规定的违法行为人及其法定代表人（负责人）、直接负责的主管人员和其他直接责任人员，自处罚决定作出之日起五年内不得从事相关活动。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_a05095de9da9_40 := inBand 5000000 15000000
theorem rule_a05095de9da9_40 (fen : Nat) :
    check_a05095de9da9_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_a05095de9da9_40 4999999, check_a05095de9da9_40 5000000, check_a05095de9da9_40 15000000, check_a05095de9da9_40 15000001) =
    (false, true, true, false) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第四十一条　违反本条例规定，为对畜禽、畜禽产品注水或者注入其他物质的单位和个人提供场所的，或者为未经定点违法从事畜禽屠宰活动的单位和个人提供畜禽屠宰场所或者畜禽产品储存设施的，由农业农村主管部门责令改正，没收违法所得，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_a05095de9da9_41 := inBand 5000000 10000000
theorem rule_a05095de9da9_41 (fen : Nat) :
    check_a05095de9da9_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a05095de9da9_41 4999999, check_a05095de9da9_41 5000000, check_a05095de9da9_41 10000000, check_a05095de9da9_41 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文
第十九条　享受财政资金支持的省级畜禽遗传资源保种场、保护区和基因库内禁止下列行为：
（一）未经省人民政府农业农村主管部门批准，擅自处理受保护的畜禽遗传资源；
（二）在核心保种群内导入非本品种的畜禽或者其遗传材料进行杂交；
（三）法律、法规禁止的其他行为。
禁止行为 · 「享受财政资金支持的省级畜禽遗传资源保种场、保护区和基因库内禁止下列行为：」
-/
def check_41498039b0bb_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_41498039b0bb_19 (x1 x2 x3 : Bool) :
    check_41498039b0bb_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_41498039b0bb_19, and_assoc]
example : (check_41498039b0bb_19 false false false, check_41498039b0bb_19 false false true, check_41498039b0bb_19 true false false) =
    (false, true, true) := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文
第二十九条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_41498039b0bb_29 := reached 20250501
theorem rule_41498039b0bb_29 (d : Nat) (h : check_41498039b0bb_29 d) (later : Nat) (le : d ≤ later) :
    check_41498039b0bb_29 later := reached_later h le
example : ¬ check_41498039b0bb_29 20250430 ∧ check_41498039b0bb_29 20250501 := by
  unfold check_41498039b0bb_29 reached
  decide

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文
第四十条　本条例自2023年10月28日起施行。
施行日 · 「本条例自2023年10月28日起施行。」
-/
def check_5c30ecbae853_40 := reached 20231028
theorem rule_5c30ecbae853_40 (d : Nat) (h : check_5c30ecbae853_40 d) (later : Nat) (le : d ≤ later) :
    check_5c30ecbae853_40 later := reached_later h le
example : ¬ check_5c30ecbae853_40 20231027 ∧ check_5c30ecbae853_40 20231028 := by
  unfold check_5c30ecbae853_40 reached
  decide

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文
第四十条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_6e85c9b5517a_40 := reached 20220601
theorem rule_6e85c9b5517a_40 (d : Nat) (h : check_6e85c9b5517a_40 d) (later : Nat) (le : d ≤ later) :
    check_6e85c9b5517a_40 later := reached_later h le
example : ¬ check_6e85c9b5517a_40 20220531 ∧ check_6e85c9b5517a_40 20220601 := by
  unfold check_6e85c9b5517a_40 reached
  decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文
第五十四条　违反本条例规定，未取得探矿权勘查矿产资源的，由县级以上人民政府自然资源主管部门责令停止违法行为，没收违法所得以及直接用于违法勘查的工具、设备，并处十万元以上一百万元以下罚款；拒不停止违法行为的，可以责令停业整顿。
超出探矿权登记的勘查区域勘查矿产资源的，依照前款规定处罚；拒不停止违法行为，情节严重的，原矿业权出让部门可以吊销其勘查许可证。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_7d8b127ab40a_54 := inBand 10000000 100000000
theorem rule_7d8b127ab40a_54 (fen : Nat) :
    check_7d8b127ab40a_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_7d8b127ab40a_54 9999999, check_7d8b127ab40a_54 10000000, check_7d8b127ab40a_54 100000000, check_7d8b127ab40a_54 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文
第五十五条　违反本条例规定，未取得采矿权开采矿产资源的，由县级以上人民政府自然资源主管部门责令停止违法行为，没收直接用于违法开采的工具、设备以及违法采出的矿产品，并处违法采出的矿产品市场价值三倍以上五倍以下罚款；没有采出矿产品或者违法采出的矿产品市场价值不足十万元的，并处十万元以上一百万元以下罚款；拒不停止违法行为的，可以责令停业整顿。
超出采矿权登记的开采区域开采矿产资源的，依照前款规定处罚；拒不停止违法行为，情节严重的，原矿业权出让部门可以吊销其采矿许可证。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_7d8b127ab40a_55 := inBand 10000000 100000000
theorem rule_7d8b127ab40a_55 (fen : Nat) :
    check_7d8b127ab40a_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_7d8b127ab40a_55 9999999, check_7d8b127ab40a_55 10000000, check_7d8b127ab40a_55 100000000, check_7d8b127ab40a_55 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文
第二十九条　国家机关、法律法规授权的具有管理公共事务职能的组织，应当根据严重失信行为认定标准公布严重失信主体名单，同时公开名单的移出条件、程序和救济途径。
国家机关、法律法规授权的具有管理公共事务职能的组织在作出认定严重失信主体名单决定前，应当告知当事人作出决定的事由、依据和当事人依法享有的权利；当事人提出异议的，应当予以核实并在5日内反馈结果。
将信用主体列入严重失信主体名单，应当由认定部门依据相应的法律文书，载明事由、依据、失信惩戒措施提示、移出条件和程序以及救济措施等，必要时也可由认定部门单独制作认定严重失信主体名单的决定文书。
日数余量 · 「5日内」
-/
def check_12718b360098_29 := remaining .day 5
theorem rule_12718b360098_29 (used : Nat) :
    (∃ r : Int, check_12718b360098_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_12718b360098_29 .day 4, check_12718b360098_29 .day 5, check_12718b360098_29 .day 6, check_12718b360098_29 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文
第四十条　信用主体认为信用信息共享平台提供的社会信用信息存在错漏、超过失信信息公示期限仍未屏蔽等情形，或者侵犯其合法权益的，可以向发展改革部门提出异议，要求更正。
发展改革部门应当在收到异议和更正申请之日起2日内作出异议标注，并作出以下处理：
（一）异议信息属于信用信息共享平台在信息归集过程中造成的，应当在收到申请之日起5日内作出是否更正的决定并告知异议提出者；
（二）异议信息属于社会信用信息提供单位更正范围的，应当在收到申请之日起3日内转交社会信用信息提供单位办理，社会信用信息提供单位应当在收到转交的申请之日起5日内作出是否更正的决定并书面告知发展改革部门，发展改革部门应当在3日内将处理结果告知异议提出者；作出不予更正决定的，应当说明理由。
日数余量 · 「2日内」
-/
def check_12718b360098_40 := remaining .day 2
theorem rule_12718b360098_40 (used : Nat) :
    (∃ r : Int, check_12718b360098_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_12718b360098_40 .day 1, check_12718b360098_40 .day 2, check_12718b360098_40 .day 3, check_12718b360098_40 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文
第四十一条　在失信信息公示期限内，信用主体通过主动履行义务、申请延期履行义务、提供证据并自主解释等方式减少失信损失、消除不良影响的，原失信信息提供单位应当向发展改革部门出具信用修复同意书，发展改革部门应当在收到同意书之日起3日内屏蔽该失信信息；信用主体也有权向发展改革部门提出屏蔽申请，发展改革部门应当及时处理。
日数余量 · 「3日内」
-/
def check_12718b360098_41 := remaining .day 3
theorem rule_12718b360098_41 (used : Nat) :
    (∃ r : Int, check_12718b360098_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_12718b360098_41 .day 2, check_12718b360098_41 .day 3, check_12718b360098_41 .day 4, check_12718b360098_41 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文
第四十二条　信用主体的公共信用信息向信用信息共享平台归集后，据以认定其失信状态的具体行政行为被行政机关撤销或者被复议机关决定撤销、人民法院判决或者裁定撤销的，原失信信息提供单位应当及时书面告知发展改革部门，发展改革部门应当在收到该书面告知之日起3日内在数据库中删除该信息；信用主体也有权在有关行政决定或者判决、裁定被撤销后向发展改革部门提出删除该信息的申请，发展改革部门应当及时删除该信息。
日数余量 · 「3日内」
-/
def check_12718b360098_42 := remaining .day 3
theorem rule_12718b360098_42 (used : Nat) :
    (∃ r : Int, check_12718b360098_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_12718b360098_42 .day 2, check_12718b360098_42 .day 3, check_12718b360098_42 .day 4, check_12718b360098_42 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文
第六十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_12718b360098_60 := reached 20230101
theorem rule_12718b360098_60 (d : Nat) (h : check_12718b360098_60 d) (later : Nat) (le : d ≤ later) :
    check_12718b360098_60 later := reached_later h le
example : ¬ check_12718b360098_60 20221231 ∧ check_12718b360098_60 20230101 := by
  unfold check_12718b360098_60 reached
  decide

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文
第三十五条　本条例自2022年5月17日起施行。
施行日 · 「本条例自2022年5月17日起施行。」
-/
def check_fe6b11dfd193_35 := reached 20220517
theorem rule_fe6b11dfd193_35 (d : Nat) (h : check_fe6b11dfd193_35 d) (later : Nat) (le : d ≤ later) :
    check_fe6b11dfd193_35 later := reached_later h le
example : ¬ check_fe6b11dfd193_35 20220516 ∧ check_fe6b11dfd193_35 20220517 := by
  unfold check_fe6b11dfd193_35 reached
  decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文
第二十三条　对依法可以提前解除强制隔离戒毒或者需要延长强制隔离戒毒期限的，由强制隔离戒毒场所提出意见，报原决定公安机关批准，原决定公安机关接到相关报告后，应当在7日内作出决定。
日数余量 · 「7日内」
-/
def check_e776f1680922_23 := remaining .day 7
theorem rule_e776f1680922_23 (used : Nat) :
    (∃ r : Int, check_e776f1680922_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e776f1680922_23 .day 6, check_e776f1680922_23 .day 7, check_e776f1680922_23 .day 8, check_e776f1680922_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文
第二十四条　公安机关、司法行政等有关部门应当建立完善强制隔离戒毒人员出所衔接工作协调机制。
期满解除强制隔离戒毒的，强制隔离戒毒场所应当开具解除强制隔离戒毒通知书，并在3日内书面通知原决定公安机关、戒毒人员家属、所在单位及居住地公安派出所、城市街道办事处或者乡镇人民政府。
被解除强制隔离戒毒的人员，原决定公安机关可以责令其接受不超过3年的社区康复，并将社区康复决定书转交执行地城市街道办事处、乡镇人民政府和公安派出所。
被责令社区康复的人员应当在户籍所在地接受社区康复；在户籍所在地以外的现居住地有固定住所的，可以在现居住地接受社区康复。
日数余量 · 「3日内」
-/
def check_e776f1680922_24 := remaining .day 3
theorem rule_e776f1680922_24 (used : Nat) :
    (∃ r : Int, check_e776f1680922_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e776f1680922_24 .day 2, check_e776f1680922_24 .day 3, check_e776f1680922_24 .day 4, check_e776f1680922_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文
第二十七条　社区康复人员有下列情形之一的，县级以上人民政府公安机关可以责令其接受社区戒毒：
（一）无正当理由在15日内不到执行地报到的；
（二）逃避或者拒绝接受检测3次以上的；
（三）擅自离开社区康复执行地所在县（市、区）3次以上或者累计超过30日的。
任一情形 · 「社区康复人员有下列情形之一的，县级以上人民政府公安机关可以责令其接受社区戒毒：」
-/
def check_e776f1680922_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e776f1680922_27 (x1 x2 x3 : Bool) :
    check_e776f1680922_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e776f1680922_27, and_assoc]
example : (check_e776f1680922_27 false false false, check_e776f1680922_27 false false true, check_e776f1680922_27 true false false) =
    (false, true, true) := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文
第四十条　违反本条例第三十一条规定，教唆、引诱、欺骗、容留他人吸食、注射毒品或者介绍买卖毒品，尚不构成犯罪的，分别按照《中华人民共和国治安管理处罚法》《中华人民共和国禁毒法》的规定处罚；以其他方式为贩卖、吸食、注射毒品提供条件和帮助，尚不构成犯罪的，由县级以上人民政府公安机关没收违法所得和非法财物，对直接负责的主管人员和其他责任人员，处500元以上3000元以下罚款，对单位处2万元以上5万元以下罚款。
娱乐、服务场所违反本条例第三十一条规定的，除按照前款规定处罚外，责令停业整顿3个月至6个月，情节严重的，由原发证机关吊销经营许可证。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_e776f1680922_40 := inBand 50000 300000
theorem rule_e776f1680922_40 (fen : Nat) :
    check_e776f1680922_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_e776f1680922_40 49999, check_e776f1680922_40 50000, check_e776f1680922_40 300000, check_e776f1680922_40 300001) =
    (false, true, true, false) := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文
第四十一条　违反本条例第三十二条规定，经营者、管理者未落实禁毒防范措施、管理不力，在其经营场所内发生贩卖、吸食、注射毒品违法犯罪活动，有下列情形之一，尚不构成犯罪的，由县级以上人民政府公安机关对经营场所予以处罚：
（一）1次被查获贩卖、吸食、注射毒品5人以下的，处5000元以上1万元以下罚款；
（二）1次被查获贩卖、吸食、注射毒品6人以上10人以下的，处1万元以上2万元以下罚款；
（三）1次被查获贩卖、吸食、注射毒品超过10人的，或者1年内发生贩卖、吸食、注射毒品被查获2次以上的，处2万元以上5万元以下罚款；对经营场所责令停业整顿3个月至6个月。
任一情形 · 「违反本条例第三十二条规定，经营者、管理者未落实禁毒防范措施、管理不力，在其经营场所内发生贩卖、吸食、注射毒品违法犯罪活动，有下列情形之一，尚不构成犯罪的，由县级以上人民政府公安机关对经营场所予以处罚：」
-/
def check_e776f1680922_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e776f1680922_41 (x1 x2 x3 : Bool) :
    check_e776f1680922_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e776f1680922_41, and_assoc]
example : (check_e776f1680922_41 false false false, check_e776f1680922_41 false false true, check_e776f1680922_41 true false false) =
    (false, true, true) := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文
第四十三条　违反本条例第三十五条规定，尚不构成犯罪的，由县级以上人民政府公安机关给予警告、没收违法所得和毒品原植物，并处3000元以下罚款；情节严重的，并处5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_e776f1680922_43 := inBand 500000 3000000
theorem rule_e776f1680922_43 (fen : Nat) :
    check_e776f1680922_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e776f1680922_43 499999, check_e776f1680922_43 500000, check_e776f1680922_43 3000000, check_e776f1680922_43 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文
第四十五条　国家工作人员在禁毒工作中，有下列行为之一，尚不构成犯罪的，依法给予处分：
（一） 包庇、纵容毒品违法犯罪人员的；
（二） 向有毒品违法犯罪行为的单位和个人通风报信的；
（三） 对戒毒人员体罚、虐待、侮辱的；
（四） 挪用、截留、克扣禁毒经费的；
（五）
擅自处分查获的毒品和扣押、查封、冻结的涉及毒品违法犯罪活动的财物的；
（六）利用职务之便，索取、收受他人财物或者谋取其他不正当利益的；
（七）弄虚作假、隐瞒毒情的；
（八）发现非法种植毒品原植物，没有及时报告、铲除的；
（九）违反规定办理解除强制隔离戒毒手续的；
（十）其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「国家工作人员在禁毒工作中，有下列行为之一，尚不构成犯罪的，依法给予处分：」
-/
def check_e776f1680922_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_e776f1680922_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_e776f1680922_45 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_e776f1680922_45, and_assoc]
example : (check_e776f1680922_45 false false false false false false false false false false, check_e776f1680922_45 false false false false false false false false false true, check_e776f1680922_45 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文
第二十七条　任何单位、组织或者个人有下列行为之一的，由有关部门视其情节追究有关人员的行政责任或者民事责任：
（一）盗用科协及所属学会名义，造成不良后果的；
（二）非法限制科协及所属学会依法开展工作和活动的；
（三）违法强行干扰科协及所属学会内部事务的；
（四）贪污、挪用、截留科协经费的；
（五）侵占或者非法调拨科协及所属学会财产的；
（六）其他侵犯科协或者科技工作者合法权益的行为。
任一情形 · 「任何单位、组织或者个人有下列行为之一的，由有关部门视其情节追究有关人员的行政责任或者民事责任：」
-/
def check_bd5939e331e1_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bd5939e331e1_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bd5939e331e1_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bd5939e331e1_27, and_assoc]
example : (check_bd5939e331e1_27 false false false false false false, check_bd5939e331e1_27 false false false false false true, check_bd5939e331e1_27 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文
第五十条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_48c96caf5639_50 := reached 20250701
theorem rule_48c96caf5639_50 (d : Nat) (h : check_48c96caf5639_50 d) (later : Nat) (le : d ≤ later) :
    check_48c96caf5639_50 later := reached_later h le
example : ¬ check_48c96caf5639_50 20250630 ∧ check_48c96caf5639_50 20250701 := by
  unfold check_48c96caf5639_50 reached
  decide

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文
第二十三条　承储政府储备粮的企业，不得有下列行为：
（一）违反规定销售政府储备粮；
（二）虚报、瞒报政府储备粮的数量；
（三）在政府储备粮中掺杂使假、以次充好；
（四）擅自变更政府储备粮的品种、比例和储存地点；
（五）延误轮换或者管理不善造成政府储备粮霉坏变质；
（六）利用政府储备粮及其贷款资金从事与政府储备粮业务无关的经营活动；
（七）以政府储备粮对外进行担保或者清偿债务；
（八）以低价购进高价入帐、高价售出低价入帐，以旧粮顶替新粮、虚报损耗、虚列管理费用、虚增入库成本等手段套取差价，骗取政府储备粮贷款及利息、管理费用和价差亏损等财政补贴。
禁止行为 · 「承储政府储备粮的企业，不得有下列行为：」
-/
def check_4955515a8833_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4955515a8833_23 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4955515a8833_23 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4955515a8833_23, and_assoc]
example : (check_4955515a8833_23 false false false false false false false false, check_4955515a8833_23 false false false false false false false true, check_4955515a8833_23 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文
第四十九条　违反本条例规定，精神卫生医疗机构、基层医疗卫生机构及其工作人员有下列行为之一的，由县级以上人民政府卫生健康主管部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）拒绝或者推诿诊断、治疗精神障碍患者的；
（二）未按照规定报告严重精神障碍患者信息的；
（三）未按照规定为符合条件的精神障碍患者建立健康档案，开展随访管理的。
任一情形 · 「违反本条例规定，精神卫生医疗机构、基层医疗卫生机构及其工作人员有下列行为之一的，由县级以上人民政府卫生健康主管部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_5022c4c628c6_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5022c4c628c6_49 (x1 x2 x3 : Bool) :
    check_5022c4c628c6_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5022c4c628c6_49, and_assoc]
example : (check_5022c4c628c6_49 false false false, check_5022c4c628c6_49 false false true, check_5022c4c628c6_49 true false false) =
    (false, true, true) := by decide

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文
第五十一条　本条例自2024年10月10日起施行。
施行日 · 「本条例自2024年10月10日起施行。」
-/
def check_5022c4c628c6_51 := reached 20241010
theorem rule_5022c4c628c6_51 (d : Nat) (h : check_5022c4c628c6_51 d) (later : Nat) (le : d ≤ later) :
    check_5022c4c628c6_51 later := reached_later h le
example : ¬ check_5022c4c628c6_51 20241009 ∧ check_5022c4c628c6_51 20241010 := by
  unfold check_5022c4c628c6_51 reached
  decide

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文
第十一条　在饮用水水源保护区的二级保护区除执行本条例第十条规定外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建有污染的建设项目；
（三）设置装卸垃圾、粪便、油渍和有毒物品的码头；
（四）堆置、存放、填埋工业固体废物、城市垃圾、粪便和其他废弃物；
（五）葬坟、掩埋动物尸体；
（六）设置油库；
（七）经营外排废水、污水的餐饮、住宿；
（八）建设畜禽养殖场；
（九）建设产生污染的建筑物、构筑物。
禁止行为 · 「在饮用水水源保护区的二级保护区除执行本条例第十条规定外，还禁止下列行为：」
-/
def check_cc8208665eda_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_cc8208665eda_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_cc8208665eda_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_cc8208665eda_11, and_assoc]
example : (check_cc8208665eda_11 false false false false false false false false false, check_cc8208665eda_11 false false false false false false false false true, check_cc8208665eda_11 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文
第十二条　在饮用水水源保护区的一级保护区除执行本条例第十条、第十一条规定外，还禁止下列行为：
（一）新建、扩建、改建与供水设施和保护水源无关的建设项目；
（二）设置与供水需要无关的码头和停靠船舶；
（三）从事旅游、垂钓、捕捞、游泳、水上运动和其他污染水体的活动。
禁止行为 · 「在饮用水水源保护区的一级保护区除执行本条例第十条、第十一条规定外，还禁止下列行为：」
-/
def check_cc8208665eda_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cc8208665eda_12 (x1 x2 x3 : Bool) :
    check_cc8208665eda_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cc8208665eda_12, and_assoc]
example : (check_cc8208665eda_12 false false false, check_cc8208665eda_12 false false true, check_cc8208665eda_12 true false false) =
    (false, true, true) := by decide

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文
第二十九条　两湖管理机构对其管理范围内的水环境质量进行监测，并将监测结果向省、市人民政府生态环境主管部门报告。
当事人对监督性监测数据有异议的，可在收到监测数据之日起七日内，向生态环境主管部门申请复核。
日数余量 · 「七日内」
-/
def check_cc8208665eda_29 := remaining .day 7
theorem rule_cc8208665eda_29 (used : Nat) :
    (∃ r : Int, check_cc8208665eda_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cc8208665eda_29 .day 6, check_cc8208665eda_29 .day 7, check_cc8208665eda_29 .day 8, check_cc8208665eda_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文
第三十二条　违反本条例第十条第九项、第十项、第十一项、第十二项规定的，责令改正。违反第九项规定的，处一万元以上十万元以下的罚款；违反第十一项、第十二项规定的，处一千元以上三万元以下的罚款；生产含磷洗涤剂的，处一万元以上十万元以下的罚款；销售含磷洗涤剂的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_cc8208665eda_32 := inBand 100000 3000000
theorem rule_cc8208665eda_32 (fen : Nat) :
    check_cc8208665eda_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_cc8208665eda_32 99999, check_cc8208665eda_32 100000, check_cc8208665eda_32 3000000, check_cc8208665eda_32 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文
第三十三条　违反本条例第十一条第三项、第六项、第八项、第九项规定的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第十一条第七项规定的，责令限期改正，处五千元以上二万元以下的罚款，逾期不改正的，处二万元以上十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_cc8208665eda_33 := inBand 10000000 50000000
theorem rule_cc8208665eda_33 (fen : Nat) :
    check_cc8208665eda_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_cc8208665eda_33 9999999, check_cc8208665eda_33 10000000, check_cc8208665eda_33 50000000, check_cc8208665eda_33 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文
第三十四条　违反本条例规定，未依法取得排污许可证排放水污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放水污染物的，由生态环境主管部门将案件移送公安机关依法处理。
违反本条例规定，超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_cc8208665eda_34 := inBand 20000000 100000000
theorem rule_cc8208665eda_34 (fen : Nat) :
    check_cc8208665eda_34 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_cc8208665eda_34 19999999, check_cc8208665eda_34 20000000, check_cc8208665eda_34 100000000, check_cc8208665eda_34 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文
第四十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_de3c6091d0b1_45 := reached 20250101
theorem rule_de3c6091d0b1_45 (d : Nat) (h : check_de3c6091d0b1_45 d) (later : Nat) (le : d ≤ later) :
    check_de3c6091d0b1_45 later := reached_later h le
example : ¬ check_de3c6091d0b1_45 20241231 ∧ check_de3c6091d0b1_45 20250101 := by
  unfold check_de3c6091d0b1_45 reached
  decide

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文
第三十五条　县级以上人民政府统计机构立案查处的重大统计违法案件，应当在立案后5日内报告上一级人民政府统计机构。处理结案后，应当将处理结果在10日内报上一级人民政府统计机构备案。
日数余量 · 「5日内」
-/
def check_5cb2b48239ab_35 := remaining .day 5
theorem rule_5cb2b48239ab_35 (used : Nat) :
    (∃ r : Int, check_5cb2b48239ab_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5cb2b48239ab_35 .day 4, check_5cb2b48239ab_35 .day 5, check_5cb2b48239ab_35 .day 6, check_5cb2b48239ab_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文
第四十条　违反本条例第十六条第二款规定的，由县级以上人民政府统计机构责令改正，给予警告，并可处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_5cb2b48239ab_40 := inBand 1000000 5000000
theorem rule_5cb2b48239ab_40 (fen : Nat) :
    check_5cb2b48239ab_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5cb2b48239ab_40 999999, check_5cb2b48239ab_40 1000000, check_5cb2b48239ab_40 5000000, check_5cb2b48239ab_40 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文
第四十二条　违反本条例第十九条规定的，由县级以上人民政府统计机构责令限期改正，予以通报；拒不改正的，给予警告，并处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_5cb2b48239ab_42 := inBand 100000 500000
theorem rule_5cb2b48239ab_42 (fen : Nat) :
    check_5cb2b48239ab_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5cb2b48239ab_42 99999, check_5cb2b48239ab_42 100000, check_5cb2b48239ab_42 500000, check_5cb2b48239ab_42 500001) =
    (false, true, true, false) := by decide

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文
第四十三条　违反本条例第二十四条规定，未按照要求使用统计数据的，由县级以上人民政府统计机构责令改正，给予警告；拒不改正或者造成严重后果的，处以5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_5cb2b48239ab_43 := inBand 500000 5000000
theorem rule_5cb2b48239ab_43 (fen : Nat) :
    check_5cb2b48239ab_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5cb2b48239ab_43 499999, check_5cb2b48239ab_43 500000, check_5cb2b48239ab_43 5000000, check_5cb2b48239ab_43 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文
第二十五条　老年教育机构不得有下列行为：
（一）歧视或者拒绝接收具有接受教育能力的残疾老年人入学；
（二）开展妨碍正常教学秩序的商业活动，以养生、保健、投资、收藏等名义开展营利性活动，或者为养生、保健、投资、收藏等营利性活动提供场所；
（三）进行虚假宣传骗取财物；
（四）无正当理由终止办学、抽逃资金或者挪用办学经费；
（五）实施传销、变相传销或者非法集资等行为；
（六）其他侵犯老年人合法权益的行为。
禁止行为 · 「老年教育机构不得有下列行为：」
-/
def check_ea27cbe79a97_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ea27cbe79a97_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ea27cbe79a97_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ea27cbe79a97_25, and_assoc]
example : (check_ea27cbe79a97_25 false false false false false false, check_ea27cbe79a97_25 false false false false false true, check_ea27cbe79a97_25 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文
第二十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_ea27cbe79a97_29 := reached 20230101
theorem rule_ea27cbe79a97_29 (d : Nat) (h : check_ea27cbe79a97_29 d) (later : Nat) (le : d ≤ later) :
    check_ea27cbe79a97_29 later := reached_later h le
example : ¬ check_ea27cbe79a97_29 20221231 ∧ check_ea27cbe79a97_29 20230101 := by
  unfold check_ea27cbe79a97_29 reached
  decide

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文
第二十九条　职业学校、职业培训机构和接纳实习的单位在组织安排学生实习实训时，不得有下列行为：
（一）安排、接收全日制职业学校一年级在校学生进行岗位实习；
（二）安排、接收未满十六周岁的学生进行任何形式的岗位实习；
（三）安排学生从事与所学专业无关的实习实训；
（四）违反相关规定通过人力资源服务机构、劳务派遣单位，或者通过非法从事人力资源服务、劳务派遣业务的单位或者个人组织、安排、管理学生实习实训；
（五）向学生收取实习押金、培训费、管理费、实习材料费等任何形式的实习费用；
（六）法律、行政法规和国家规定的其他禁止行为。
禁止行为 · 「职业学校、职业培训机构和接纳实习的单位在组织安排学生实习实训时，不得有下列行为：」
-/
def check_9955a6bf07c3_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9955a6bf07c3_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9955a6bf07c3_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9955a6bf07c3_29, and_assoc]
example : (check_9955a6bf07c3_29 false false false false false false, check_9955a6bf07c3_29 false false false false false true, check_9955a6bf07c3_29 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文
第五十条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_9955a6bf07c3_50 := reached 20260901
theorem rule_9955a6bf07c3_50 (d : Nat) (h : check_9955a6bf07c3_50 d) (later : Nat) (le : d ≤ later) :
    check_9955a6bf07c3_50 later := reached_later h le
example : ¬ check_9955a6bf07c3_50 20260831 ∧ check_9955a6bf07c3_50 20260901 := by
  unfold check_9955a6bf07c3_50 reached
  decide

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文
第七十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_46c6e8b741f1_71 := reached 20250101
theorem rule_46c6e8b741f1_71 (d : Nat) (h : check_46c6e8b741f1_71 d) (later : Nat) (le : d ≤ later) :
    check_46c6e8b741f1_71 later := reached_later h le
example : ¬ check_46c6e8b741f1_71 20241231 ∧ check_46c6e8b741f1_71 20250101 := by
  unfold check_46c6e8b741f1_71 reached
  decide

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文
第三十五条　违反本条例第十六条第二款规定，供水单位、用水单位未按要求做好用水统计工作的，由县级以上人民政府水行政主管部门责令限期改正；逾期未改正的，处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_ee156d4894e9_35 := inBand 500000 5000000
theorem rule_ee156d4894e9_35 (fen : Nat) :
    check_ee156d4894e9_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_ee156d4894e9_35 499999, check_ee156d4894e9_35 500000, check_ee156d4894e9_35 5000000, check_ee156d4894e9_35 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文
第三十六条　违反本条例第二十条第二款规定，供水单位管网漏损率不符合国家标准的，由县级以上人民政府供水主管部门责令限期改正；逾期未改正的，处以五万元以上二十万元以下罚款。
违反本条例第二十条第三款规定，供水企业发现漏损或者接到漏损报告后未及时抢修的，由县级以上人民政府供水主管部门责令改正，可处以二万元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_ee156d4894e9_36 := inBand 5000000 20000000
theorem rule_ee156d4894e9_36 (fen : Nat) :
    check_ee156d4894e9_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ee156d4894e9_36 4999999, check_ee156d4894e9_36 5000000, check_ee156d4894e9_36 20000000, check_ee156d4894e9_36 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文
第三十七条　违反本条例第二十二条规定，新建公共建筑未安装节水型器具或者未按规定安装再生水回用设施的，由县级以上人民政府住房和城乡建设主管部门责令建设单位限期改正；逾期未改正的，处以五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_ee156d4894e9_37 := inBand 5000000 20000000
theorem rule_ee156d4894e9_37 (fen : Nat) :
    check_ee156d4894e9_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ee156d4894e9_37 4999999, check_ee156d4894e9_37 5000000, check_ee156d4894e9_37 20000000, check_ee156d4894e9_37 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文
第三十八条　违反本条例第二十三条第三款规定，擅自通过市政消火栓取水的，由县级以上人民政府供水主管部门责令限期改正，并对单位处以一万元以上五万元以下罚款，个人处以一百元以上一千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ee156d4894e9_38 := inBand 1000000 5000000
theorem rule_ee156d4894e9_38 (fen : Nat) :
    check_ee156d4894e9_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ee156d4894e9_38 999999, check_ee156d4894e9_38 1000000, check_ee156d4894e9_38 5000000, check_ee156d4894e9_38 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文
第三十九条　违反本条例第二十四条第一款规定，未采用低耗水和循环用水等节水技术、设备和设施的，由县级以上人民政府水行政主管部门责令限期改正，处以一万元以上十万元以下罚款；逾期未改正的，处以十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_ee156d4894e9_39 := inBand 1000000 10000000
theorem rule_ee156d4894e9_39 (fen : Nat) :
    check_ee156d4894e9_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ee156d4894e9_39 999999, check_ee156d4894e9_39 1000000, check_ee156d4894e9_39 10000000, check_ee156d4894e9_39 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文
第五十六条　重点用能单位未按照本条例规定报送能源利用状况报告或者报告内容不实的，由节能主管部门责令限期改正，逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_ff441e9bcb99_56 := inBand 1000000 5000000
theorem rule_ff441e9bcb99_56 (fen : Nat) :
    check_ff441e9bcb99_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ff441e9bcb99_56 999999, check_ff441e9bcb99_56 1000000, check_ff441e9bcb99_56 5000000, check_ff441e9bcb99_56 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文
第五十七条　拒不提供有关资料，或者伪造、隐匿、销毁、篡改有关证据，隐瞒事实真相的，由节能主管部门或者工业和信息化等行业主管部门予以警告，情节严重的，处五万元以上十万元以下的罚款，并对直接负责的主管人员和其他责任人员处二千元以上一万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_ff441e9bcb99_57 := inBand 5000000 10000000
theorem rule_ff441e9bcb99_57 (fen : Nat) :
    check_ff441e9bcb99_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ff441e9bcb99_57 4999999, check_ff441e9bcb99_57 5000000, check_ff441e9bcb99_57 10000000, check_ff441e9bcb99_57 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文
第五十八条　节能主管部门和有关部门工作人员在节能监督管理工作中有下列行为之一的，依法给予处分：
（一）对不符合强制性节能标准的项目予以批准建设的；
（二）干扰监督检查对象的合法生产经营活动，向监督检查对象收取费用或者谋取其他非法利益的；
（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「节能主管部门和有关部门工作人员在节能监督管理工作中有下列行为之一的，依法给予处分：」
-/
def check_ff441e9bcb99_58 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ff441e9bcb99_58 (x1 x2 x3 : Bool) :
    check_ff441e9bcb99_58 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ff441e9bcb99_58, and_assoc]
example : (check_ff441e9bcb99_58 false false false, check_ff441e9bcb99_58 false false true, check_ff441e9bcb99_58 true false false) =
    (false, true, true) := by decide

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文
第十五条　茶树种植基地禁止实施下列行为：
（一）使用剧毒、高毒、禁用的农药；
（二）使用化学除草剂、植物生长调节剂等未登记在茶树上使用的农药；
（三）未按照农药的标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项、安全间隔期使用农药；
（四）使用催芽素等未登记在茶树上使用的肥料；
（五）法律、法规禁止的其他行为。
禁止行为 · 「茶树种植基地禁止实施下列行为：」
-/
def check_4d625032bfb3_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4d625032bfb3_15 (x1 x2 x3 x4 x5 : Bool) :
    check_4d625032bfb3_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4d625032bfb3_15, and_assoc]
example : (check_4d625032bfb3_15 false false false false false, check_4d625032bfb3_15 false false false false true, check_4d625032bfb3_15 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文
第二十一条　茶树生态种植保护区内，除执行第十五条规定外，还禁止下列行为：
（一）侵占、毁坏茶树生态种植保护区基地；
（二）擅自砍伐或者损毁茶树生态种植保护区内的林木；
（三）排放废水、废气，倾倒、堆放固体废物及其他有毒有害物质；
（四）毁坏茶树生态种植保护区基础设施和保护标志；
（五）非生产用机动车进入茶树生态种植保护区；
（六）开展餐饮、烧烤、露营等损害茶树生态种植环境的旅游活动；
（七）擅自新建、改建、扩建影响茶树生态种植和破坏生产环境的建设项目；
（八）法律、法规禁止的其他行为。
禁止行为 · 「茶树生态种植保护区内，除执行第十五条规定外，还禁止下列行为：」
-/
def check_4d625032bfb3_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4d625032bfb3_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4d625032bfb3_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4d625032bfb3_21, and_assoc]
example : (check_4d625032bfb3_21 false false false false false false false false, check_4d625032bfb3_21 false false false false false false false true, check_4d625032bfb3_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文
第五十七条　违反本条例第二十一条规定的，由县级人民政府农业农村行政主管部门按照下列规定给予处罚：
（一）违反第一项、第四项规定的，责令停止侵占、毁坏行为，恢复原状，对单位处以一万元以上三万元以下罚款，对个人处以一千元以上三千元以下罚款；
（二）违反第五项规定的，责令改正，拒不改正的，处以五百元以下罚款；
（三）违反第六项规定的，责令改正，并对单位处以一千元以上三千元以下罚款，对个人处以五百元以下罚款；
（四）违反第七项规定的，责令停止项目建设，限期恢复生产环境，拒不执行的，对单位处以一万元以上五万元以下罚款，对个人处以五千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_4d625032bfb3_57 := inBand 1000000 3000000
theorem rule_4d625032bfb3_57 (fen : Nat) :
    check_4d625032bfb3_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4d625032bfb3_57 999999, check_4d625032bfb3_57 1000000, check_4d625032bfb3_57 3000000, check_4d625032bfb3_57 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文
第十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_50b3d0a9dc2a_18 := reached 20240101
theorem rule_50b3d0a9dc2a_18 (d : Nat) (h : check_50b3d0a9dc2a_18 d) (later : Nat) (le : d ≤ later) :
    check_50b3d0a9dc2a_18 later := reached_later h le
example : ¬ check_50b3d0a9dc2a_18 20231231 ∧ check_50b3d0a9dc2a_18 20240101 := by
  unfold check_50b3d0a9dc2a_18 reached
  decide

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文
第九条　有下列行为之一，并符合本条例第二条规定的，应当确认为见义勇为：
（一）同危害国家安全、公共安全或者扰乱公共秩序的违法犯罪行为作斗争的；
（二）同侵害国家、集体财产或者他人生命财产安全的违法犯罪行为作斗争的；
（三）在发生自然灾害或者事故灾难时，救人、抢险、救灾的；
（四）其他应当确认为见义勇为的。
任一情形 · 「有下列行为之一，并符合本条例第二条规定的，应当确认为见义勇为：」
-/
def check_fd11b7e61055_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fd11b7e61055_9 (x1 x2 x3 x4 : Bool) :
    check_fd11b7e61055_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fd11b7e61055_9, and_assoc]
example : (check_fd11b7e61055_9 false false false false, check_fd11b7e61055_9 false false false true, check_fd11b7e61055_9 true false false false) =
    (false, true, true) := by decide

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文
第十一条　对事实清楚、证明材料齐全的确认申请、举荐，符合见义勇为条件的，见义勇为确认机构应当受理。
对事实不清、证明材料不齐全的确认申请、举荐，见义勇为确认机构应当要求申请人、举荐人补齐证明材料；必要时，见义勇为确认机构可以组织协调有关部门进行调查核实，收集证明材料。有关单位和个人应当积极配合，如实提供相关证明材料。
对情况复杂、争议较大的申请、举荐，见义勇为确认机构应当组织相关单位、人员进行评审。
见义勇为确认机构应当自收到申请、举荐或者自行调查核实情况之日起三十日内作出是否确认的意见，情况复杂的，可以延长至六十日。
日数余量 · 「自收到申请、举荐或者自行调查核实情况之日起三十日内」
-/
def check_fd11b7e61055_11 := remaining .day 30
theorem rule_fd11b7e61055_11 (used : Nat) :
    (∃ r : Int, check_fd11b7e61055_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fd11b7e61055_11 .day 29, check_fd11b7e61055_11 .day 30, check_fd11b7e61055_11 .day 31, check_fd11b7e61055_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文
第十一条　使用计量器具不得有下列行为：
（一）破坏计量器具准确度，改变计量器具的控制系统或者设置其他作弊装置；
（二）使用无检定合格印、合格证或者超检定周期的计量器具，伪造或者破坏计量检定印、检定证；
（三）利用计量器具损害国家、消费者或者相关者利益；
（四）伪造计量数据；
（五）其他违法使用计量器具的行为。
禁止行为 · 「使用计量器具不得有下列行为：」
-/
def check_ecb8dece76b6_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ecb8dece76b6_11 (x1 x2 x3 x4 x5 : Bool) :
    check_ecb8dece76b6_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ecb8dece76b6_11, and_assoc]
example : (check_ecb8dece76b6_11 false false false false false, check_ecb8dece76b6_11 false false false false true, check_ecb8dece76b6_11 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文
第十九条　县以上市场监督管理部门根据需要，可以授权有关计量检定机构或者技术机构，在规定的范围内执行强制检定和其他检定、测试任务。
申请计量授权的单位应当具备下列条件：
（一）计量标准经市场监督管理部门考核合格；
（二）具有与开展业务相适应的计量保证体系和公正性保证措施；
（三）配备经考核合格的计量检定、测试人员。
全部条件 · 「申请计量授权的单位应当具备下列条件：」
-/
def check_ecb8dece76b6_19 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_ecb8dece76b6_19 (x1 x2 x3 : Bool) :
    check_ecb8dece76b6_19 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_ecb8dece76b6_19, and_assoc]
example : (check_ecb8dece76b6_19 true true true, check_ecb8dece76b6_19 true true false, check_ecb8dece76b6_19 false true true) =
    (true, false, false) := by decide

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文
第二十五条　计量检定机构或者校准机构应当在接到送检计量器具之日起十五日内完成检定、校准工作；确需延长时间的，应当向送检者说明原因。
日数余量 · 「十五日内」
-/
def check_ecb8dece76b6_25 := remaining .day 15
theorem rule_ecb8dece76b6_25 (used : Nat) :
    (∃ r : Int, check_ecb8dece76b6_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ecb8dece76b6_25 .day 14, check_ecb8dece76b6_25 .day 15, check_ecb8dece76b6_25 .day 16, check_ecb8dece76b6_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文
第二十七条　市场监督管理部门接到计量认证申请，应当在十日内作出是否受理的决定。对决定受理的，应当在受理之日起二十日内实施考核；对决定不予受理的，应当书面告知理由。
日数余量 · 「二十日内」
-/
def check_ecb8dece76b6_27 := remaining .day 20
theorem rule_ecb8dece76b6_27 (used : Nat) :
    (∃ r : Int, check_ecb8dece76b6_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_ecb8dece76b6_27 .day 19, check_ecb8dece76b6_27 .day 20, check_ecb8dece76b6_27 .day 21, check_ecb8dece76b6_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文
第二十九条　市场监督管理部门根据已经取得的违法嫌疑证据或者举报，对涉嫌违反本条例的行为进行查处时，可以行使下列职权：
（一）向当事人的法定代表人、主要负责人和其他有关人员调查、了解与生产、销售活动有关的情况；
（二）进入生产、经营场地和产（商）品、原材料存放地进行现场检查、抽取样品；
（三）查阅、复印有关凭证及资料；
（四）使用录音、录像、照相等技术手段取得所需的证据材料；
（五）在证据可能灭失或者以后难以取得的情况下，经行政机关负责人批准，可以依法对违法计量器具及其他有关物品先行登记保存，并应当在7日内及时作出处理决定，在此期间，当事人或者有关人员不得销毁或者转移证据。
日数余量 · 「7日内」
-/
def check_ecb8dece76b6_29 := remaining .day 7
theorem rule_ecb8dece76b6_29 (used : Nat) :
    (∃ r : Int, check_ecb8dece76b6_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_ecb8dece76b6_29 .day 6, check_ecb8dece76b6_29 .day 7, check_ecb8dece76b6_29 .day 8, check_ecb8dece76b6_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文
第三十三条　任何单位或者个人有权对计量违法行为举报、投诉。
市场监督管理部门应当在接到举报、投诉之日起二日内作出是否受理的决定，并通知举报、投诉者；不予受理的，应当向举报、投诉者说明原因，并为举报、投诉者保密。
日数余量 · 「二日内」
-/
def check_ecb8dece76b6_33 := remaining .day 2
theorem rule_ecb8dece76b6_33 (used : Nat) :
    (∃ r : Int, check_ecb8dece76b6_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_ecb8dece76b6_33 .day 1, check_ecb8dece76b6_33 .day 2, check_ecb8dece76b6_33 .day 3, check_ecb8dece76b6_33 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文
第七十九条　违反本条例第三十条第二款规定，在禁止建设规模化畜禽养殖场的区域内建设规模化畜禽养殖场的，责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_346715be7abf_79 := inBand 3000000 10000000
theorem rule_346715be7abf_79 (fen : Nat) :
    check_346715be7abf_79 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_346715be7abf_79 2999999, check_346715be7abf_79 3000000, check_346715be7abf_79 10000000, check_346715be7abf_79 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文
第八十一条　违反本条例第三十三条第二款规定，未采取防护措施的，责令停止违法行为，情节严重的，处二万元以上二十万元以下的罚款；造成水污染事故的，按照有关规定处理。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_346715be7abf_81 := inBand 2000000 20000000
theorem rule_346715be7abf_81 (fen : Nat) :
    check_346715be7abf_81 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_346715be7abf_81 1999999, check_346715be7abf_81 2000000, check_346715be7abf_81 20000000, check_346715be7abf_81 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文
第八十二条　违反本条例第四十条第一款第五项规定的，责令改正；使用者为单位的，处五万元以上十万元以下的罚款，使用者为个人的，处一万元以下的罚款。使用国家明令禁止使用的农药的，还应当没收国家明令禁止使用的农药；使用国家明令禁止使用的农药，被责令改正，拒不改正的，依照有关法律、法规的规定予以处罚，并将案件移送公安机关依法处理。
违反本条例第四十条第一款第六项规定的，责令改正；对生产含磷洗涤剂的，可以处一万元以上十万元以下的罚款；对销售含磷洗涤剂的，可以处一千元以上一万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_346715be7abf_82 := inBand 5000000 10000000
theorem rule_346715be7abf_82 (fen : Nat) :
    check_346715be7abf_82 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_346715be7abf_82 4999999, check_346715be7abf_82 5000000, check_346715be7abf_82 10000000, check_346715be7abf_82 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文
第八十三条　违反本条例第四十九条第二款规定的，责令停止违法行为，限期拆除相关设施，恢复原状，处十万元以上一百万元以下的罚款；逾期不拆除的，依法强制拆除，所需费用由建设单位承担。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_346715be7abf_83 := inBand 10000000 100000000
theorem rule_346715be7abf_83 (fen : Nat) :
    check_346715be7abf_83 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_346715be7abf_83 9999999, check_346715be7abf_83 10000000, check_346715be7abf_83 100000000, check_346715be7abf_83 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文
第四十四条　违反本条例第十五条第二款规定的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款；拒不改正的，处一百万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处五万元以上二十万元以下的罚款；造成重大环境污染、生态破坏的，责令其停止生产、使用，或者报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_8d2333d41077_44 := inBand 20000000 100000000
theorem rule_8d2333d41077_44 (fen : Nat) :
    check_8d2333d41077_44 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_8d2333d41077_44 19999999, check_8d2333d41077_44 20000000, check_8d2333d41077_44 100000000, check_8d2333d41077_44 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文
第四十五条　违反本条例第十八条第二款规定，未经批准，擅自在赤水河流域引进外来物种的，由县级以上人民政府有关部门根据职责分工，没收引进的外来物种，并处五万元以上二十五万元以下的罚款；擅自释放或者丢弃外来物种的，由县级以上人民政府有关部门根据职责分工，责令限期捕回、找回释放或者丢弃的外来物种，处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上二十五万元以下的罚款」
-/
def check_8d2333d41077_45 := inBand 5000000 25000000
theorem rule_8d2333d41077_45 (fen : Nat) :
    check_8d2333d41077_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 20000000 :=
  offset_iff 5000000 25000000 fen (by decide)
example : (check_8d2333d41077_45 4999999, check_8d2333d41077_45 5000000, check_8d2333d41077_45 25000000, check_8d2333d41077_45 25000001) =
    (false, true, true, false) := by decide

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文
第四十六条　违反本条例第二十四条第二款规定的，由县级以上人民政府市场监督管理部门责令停止生产、销售，没收违法所得和违法生产经营的产品，并处违法生产经营产品货值金额百分之五十以上三倍以下的罚款。
违反本条例第二十四条第三款规定的，按照下列规定处罚：
（一）直接或者间接添加非酱香型白酒自身发酵产生的呈香呈味呈色物质为食品原料的，依照第一款规定处罚；
（二）直接或者间接添加非酱香型白酒自身发酵产生的呈香呈味呈色物质为食品添加剂的，由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的产品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的产品货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款；情节严重的，吊销许可证；
（三）直接或者间接添加非酱香型白酒自身发酵产生的呈香呈味呈色物质为非食品原料、食品添加剂以外的化学物质或者其他可能危害人体健康的物质的，由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的产品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的产品货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；情节严重的，吊销许可证。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8d2333d41077_46 := inBand 5000000 10000000
theorem rule_8d2333d41077_46 (fen : Nat) :
    check_8d2333d41077_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8d2333d41077_46 4999999, check_8d2333d41077_46 5000000, check_8d2333d41077_46 10000000, check_8d2333d41077_46 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文
第四十八条　违反本条例第三十七条第二款规定的，由县级人民政府农业农村主管部门责令改正，对单位处五万元以上十万元以下的罚款，对个人处一万元以下的罚款。使用禁用的农药的，县级人民政府农业农村主管部门还应当没收禁用的农药。使用禁用的农药，被责令改正，拒不改正的，由农业农村主管部门依照有关法律、法规的规定予以处罚，并将案件移送公安机关依法处理。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_8d2333d41077_48 := inBand 5000000 10000000
theorem rule_8d2333d41077_48 (fen : Nat) :
    check_8d2333d41077_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8d2333d41077_48 4999999, check_8d2333d41077_48 5000000, check_8d2333d41077_48 10000000, check_8d2333d41077_48 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文
第七条　有下列情形之一的，机动车不得上道路行驶：
（一）倒置号牌或者非法安装两副以上号牌的；
（二）使用残缺号牌或者在号牌上自行安装、喷涂、粘贴反光材料的；
（三）擅自增加搭乘人员座位的；
（四）使用镜面反光遮阳膜的；
（五）擅自安装和使用干扰道路交通技术监控设备装置的。
任一情形 · 「有下列情形之一的，机动车不得上道路行驶：」
-/
def check_38af5d638033_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_38af5d638033_7 (x1 x2 x3 x4 x5 : Bool) :
    check_38af5d638033_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_38af5d638033_7, and_assoc]
example : (check_38af5d638033_7 false false false false false, check_38af5d638033_7 false false false false true, check_38af5d638033_7 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文
第四十条　机动车在高等级公路上行驶，不得有下列行为：
（一）倒车、逆行、穿越中央分隔带掉头或者在车道内停车；
（二）在匝道、加速车道或者减速车道上超车；
（三）骑、压车行道分界线或者在紧急停车带、路肩上行驶；
（四）非紧急情况时在应急车道行驶或者停车；
（五）试车或者学习驾驶机动车；
（六）开启后照灯。
禁止行为 · 「机动车在高等级公路上行驶，不得有下列行为：」
-/
def check_38af5d638033_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_38af5d638033_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_38af5d638033_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_38af5d638033_40, and_assoc]
example : (check_38af5d638033_40 false false false false false false, check_38af5d638033_40 false false false false false true, check_38af5d638033_40 true false false false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第四条　行人有下列行为之一的，处以5元罚款：
（一）不按交通信号指示通行的；
（二）不在人行道内行走的；
（三）在没有划分机动车道、非机动车道和人行道的道路上，不靠路边行走的；
（四）横过道路未走人行横道或者过街设施的；
（五）在无过街设施和人行横道的道路上横过机动车道，在车辆临近时突然加速横穿或者中途倒退、折返的；
（六）不按规定通过铁路道口的；
（七）列队在未实行交通管制的道路上通行时每横列超过2人的。
任一情形 · 「行人有下列行为之一的，处以5元罚款：」
-/
def check_7470114e96e0_4 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7470114e96e0_4 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7470114e96e0_4 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7470114e96e0_4, and_assoc]
example : (check_7470114e96e0_4 false false false false false false false, check_7470114e96e0_4 false false false false false false true, check_7470114e96e0_4 true false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第五条　行人有下列行为之一的，处以10元罚款：
（一）跨越或者倚坐道路隔离设施的；
（二）在道路上使用滑行工具或者在车行道内坐卧、停留、嬉闹的；
（三）进入高速公路的；
（四）不服从交通警察指挥的。
任一情形 · 「行人有下列行为之一的，处以10元罚款：」
-/
def check_7470114e96e0_5 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7470114e96e0_5 (x1 x2 x3 x4 : Bool) :
    check_7470114e96e0_5 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7470114e96e0_5, and_assoc]
example : (check_7470114e96e0_5 false false false false, check_7470114e96e0_5 false false false true, check_7470114e96e0_5 true false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第六条　行人有下列行为之一的，处以50元罚款：
（一）扒车或者强行拦车的；
（二）追车、抛物击车等妨碍道路交通安全行为的。
任一情形 · 「行人有下列行为之一的，处以50元罚款：」
-/
def check_7470114e96e0_6 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7470114e96e0_6 (x1 x2 : Bool) :
    check_7470114e96e0_6 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7470114e96e0_6]
example : (check_7470114e96e0_6 false false, check_7470114e96e0_6 false true, check_7470114e96e0_6 true false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第七条　乘车人有下列行为之一的，处以10元罚款：
（一）向车外抛撒物品的；
（二）在普通公路、城市道路上乘坐车辆未按规定使用安全带的；
（三）影响驾驶人安全驾驶的；
（四）在机动车道上拦乘机动车、从机动车左侧上下车或者开关车门妨碍其他车辆和行人通行的；
（五）在机动车行驶中将身体任何部分伸出车外的。
任一情形 · 「乘车人有下列行为之一的，处以10元罚款：」
-/
def check_7470114e96e0_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7470114e96e0_7 (x1 x2 x3 x4 x5 : Bool) :
    check_7470114e96e0_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7470114e96e0_7, and_assoc]
example : (check_7470114e96e0_7 false false false false false, check_7470114e96e0_7 false false false false true, check_7470114e96e0_7 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第八条　乘车人有下列行为之一的，处以20元罚款：
（一）在高速公路上乘坐车辆未按规定使用安全带的；
（二）乘坐二轮摩托车未正向骑坐的；
（三）乘坐二、三轮摩托车不戴安全头盔的。
任一情形 · 「乘车人有下列行为之一的，处以20元罚款：」
-/
def check_7470114e96e0_8 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7470114e96e0_8 (x1 x2 x3 : Bool) :
    check_7470114e96e0_8 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7470114e96e0_8, and_assoc]
example : (check_7470114e96e0_8 false false false, check_7470114e96e0_8 false false true, check_7470114e96e0_8 true false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第九条　乘车人有下列行为之一的，处以50元罚款：
（一）携带易燃易爆等危险物品的；
（二）在机动车行驶中跳车的。
任一情形 · 「乘车人有下列行为之一的，处以50元罚款：」
-/
def check_7470114e96e0_9 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7470114e96e0_9 (x1 x2 : Bool) :
    check_7470114e96e0_9 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7470114e96e0_9]
example : (check_7470114e96e0_9 false false, check_7470114e96e0_9 false true, check_7470114e96e0_9 true false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第十条　驾驶非机动车有下列行为之一的，处以10元罚款：
（一）非机动车通过路口不按规定行驶的；
（二）不在非机动车道内行驶的；
（三）在没有非机动车道的道路上，不靠车行道右侧行驶的；
（四）违反规定进入专用车道行驶的；
（五）电动自行车、残疾人机动轮椅车超速行驶的；
（六）不按规定载物的；
（七）不在规定地点停放的；
（八）未设停放地点停放时妨碍其他车辆和行人通行的；
（九）违反规定驾驭畜力车的。
任一情形 · 「驾驶非机动车有下列行为之一的，处以10元罚款：」
-/
def check_7470114e96e0_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7470114e96e0_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7470114e96e0_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7470114e96e0_10, and_assoc]
example : (check_7470114e96e0_10 false false false false false false false false false, check_7470114e96e0_10 false false false false false false false false true, check_7470114e96e0_10 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第十一条　驾驶非机动车有下列行为之一的，处以20元罚款：
（一）不按交通信号指示通行的；
（二）行经无灯控或者交警指挥的交叉路口，不按规定通行的；
（三）驾驶自行车、电动自行车、三轮车在路段上横过机动车道不按规定通行的；
（四）借道行驶后未迅速驶回非机动车道的；
（五）不按规定转弯或者超车的；
（六）牵引、攀扶其他车辆或者被其他车辆牵引的；
（七）双手离把或者手中持物的；
（八）扶身并行、互相追逐或者曲折竞驶的；
（九）在道路上骑独轮自行车或者2人以上骑行的自行车的；
（十）非下肢残疾的人驾驶残疾人机动轮椅车的；
（十一）自行车、三轮车加装动力装置的；
（十二）在道路上学习驾驶非机动车的。
任一情形 · 「驾驶非机动车有下列行为之一的，处以20元罚款：」
-/
def check_7470114e96e0_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_7470114e96e0_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_7470114e96e0_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_7470114e96e0_11, and_assoc]
example : (check_7470114e96e0_11 false false false false false false false false false false false false, check_7470114e96e0_11 false false false false false false false false false false false true, check_7470114e96e0_11 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第十二条　驾驶非机动车有下列行为之一的，处以50元罚款：
（一）逆向行驶的；
（二）醉酒驾驶的；
（三）不避让盲人的；
（四）进入高速公路的；
（五）遇有交通警察现场指挥时，不服从指挥的。
任一情形 · 「驾驶非机动车有下列行为之一的，处以50元罚款：」
-/
def check_7470114e96e0_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7470114e96e0_12 (x1 x2 x3 x4 x5 : Bool) :
    check_7470114e96e0_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7470114e96e0_12, and_assoc]
example : (check_7470114e96e0_12 false false false false false, check_7470114e96e0_12 false false false false true, check_7470114e96e0_12 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第十四条　驾驶机动车有下列行为之一的，处以20元罚款：
（一）驾驶摩托车未按规定戴安全头盔的；
（二）未随车携带行驶证或者驾驶证的；
（三）拖拉机驶入省人民政府规定禁止通行道路的；
（四）不按规定放置已取得的机动车检验合格标志或者保险标志的；
（五）驾驶机动车未按规定粘贴、悬挂实习标志或者残疾人机动车专用标志的。
任一情形 · 「驾驶机动车有下列行为之一的，处以20元罚款：」
-/
def check_7470114e96e0_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7470114e96e0_14 (x1 x2 x3 x4 x5 : Bool) :
    check_7470114e96e0_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7470114e96e0_14, and_assoc]
example : (check_7470114e96e0_14 false false false false false, check_7470114e96e0_14 false false false false true, check_7470114e96e0_14 true false false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第十七条　驾驶机动车有下列行为之一的，处以150元罚款：
（一）违反规定临时停车且驾驶人不在现场的；
（二）在铁路道口、交叉路口、窄桥、弯道、陡坡、隧道、人行横道、交通流量大的路段等没有超车条件超车的；
（三）前车左转弯、掉头或者超车时超车的；
（四）与对面来车有会车可能时超车的；
（五）从右侧超车的；
（六）不按指挥灯信号规定通行的；
（七）违反规定临时停车拒绝立即驶离的；
（八）不在规定地点停放车辆并妨碍其他车辆、行人通行的。
任一情形 · 「驾驶机动车有下列行为之一的，处以150元罚款：」
-/
def check_7470114e96e0_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_7470114e96e0_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_7470114e96e0_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_7470114e96e0_17, and_assoc]
example : (check_7470114e96e0_17 false false false false false false false false, check_7470114e96e0_17 false false false false false false false true, check_7470114e96e0_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第十八条　驾驶机动车有下列行为之一的，处以200元罚款：
（一）逆向行驶的；
（二）超越执行紧急任务的警车、消防车、救护车、工程救险车的；
（三）不避让执行紧急任务的特种车辆的；
（四）违法记分达到12分仍驾驶其他机动车的；
（五）运载危险物品未办理通行手续的；
（六）上道路行驶未取得机动车检验合格标志的；
（七）不按规定掉头的；
（八）拖拉机驶入高速公路的；
（九）驾驶证超过有效期仍驾驶机动车的。
任一情形 · 「驾驶机动车有下列行为之一的，处以200元罚款：」
-/
def check_7470114e96e0_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7470114e96e0_18 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7470114e96e0_18 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7470114e96e0_18, and_assoc]
example : (check_7470114e96e0_18 false false false false false false false false false, check_7470114e96e0_18 false false false false false false false false true, check_7470114e96e0_18 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第二十二条　机动车驾驶人有下列行为之一的，处以1000元罚款：
（一）造成交通事故后逃逸，尚不构成犯罪的；
（二）违反交通管制规定强行通行，不听劝阻的；
（三）非法安装警报器或者标志灯具的。
任一情形 · 「机动车驾驶人有下列行为之一的，处以1000元罚款：」
-/
def check_7470114e96e0_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7470114e96e0_22 (x1 x2 x3 : Bool) :
    check_7470114e96e0_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7470114e96e0_22, and_assoc]
example : (check_7470114e96e0_22 false false false, check_7470114e96e0_22 false false true, check_7470114e96e0_22 true false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第二十九条　有下列行为之一的，处以1000元至4000元罚款：
（一）驾驶摩托车、拖拉机使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，处以2000元罚款；使用伪造、变造的机动车检验合格标志、保险标志的，处以1000元罚款；
（二）驾驶摩托车、拖拉机使用其他车辆的机动车登记证书、号牌、行驶证、检验合格标志、保险标志的，处以2000元罚款；
（三）驾驶非营运载客汽车使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，处以2500元罚款；使用伪造、变造的机动车检验合格标志、保险标志的，处以2000元罚款
；
（四）驾驶非营运载客汽车使用其他车辆的机动车登记证书、号牌、行驶证、检验合格标志、保险标志的，处以2500元罚款；
（五）驾驶货运机动车使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，处以3000元罚款；使用伪造、变造的机动车检验合格标志、保险标志的，处以2000元罚款；
（六）驾驶货运机动车使用其他车辆的机动车登记证书、号牌、行驶证、检验合格标志、保险标志的，处以3000元罚款；
（七）驾驶营运载客汽车使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，处以4000元罚款；使用伪造、变造的机动车检验合格标志、保险标志的，处以2500元罚款；
（八）驾驶营运载客汽车使用其他车辆的机动车登记证书、号牌、行驶证、检验合格标志、保险标志的，处以4000元罚款；
（九）驾驶其他类型机动车使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，处以3500元罚款；使用伪造、变造的机动车检验合格标志、保险标志的，处以2000元罚款；
（十）驾驶其他类型机动车使用其他车辆的机动车登记证书、号牌、行驶证、检验合格标志、保险标志的，处以3500元罚款。
任一情形 · 「有下列行为之一的，处以1000元至4000元罚款：」
-/
def check_7470114e96e0_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_7470114e96e0_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_7470114e96e0_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_7470114e96e0_29, and_assoc]
example : (check_7470114e96e0_29 false false false false false false false false false false, check_7470114e96e0_29 false false false false false false false false false true, check_7470114e96e0_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第三十条　有下列行为之一，尚不构成犯罪的，处以1000元罚款：
（一）强迫驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成交通事故的；
（二）故意损毁、移动、涂改交通设施，造成危害后果的。
任一情形 · 「有下列行为之一，尚不构成犯罪的，处以1000元罚款：」
-/
def check_7470114e96e0_30 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7470114e96e0_30 (x1 x2 : Bool) :
    check_7470114e96e0_30 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7470114e96e0_30]
example : (check_7470114e96e0_30 false false, check_7470114e96e0_30 false true, check_7470114e96e0_30 true false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第三十一条　有下列行为之一的，处以1000元罚款：
（一）在道路两侧及隔离带上种植树木、其他植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距拒不排除妨碍的；
（二）非法拦截、扣留机动车辆，不听劝阻，造成交通严重阻塞或者较大财产损失的。
任一情形 · 「有下列行为之一的，处以1000元罚款：」
-/
def check_7470114e96e0_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7470114e96e0_31 (x1 x2 : Bool) :
    check_7470114e96e0_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7470114e96e0_31]
example : (check_7470114e96e0_31 false false, check_7470114e96e0_31 false true, check_7470114e96e0_31 true false) =
    (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第三十三条　有下列行为之一的，处以100元罚款：
（一）其他机动车喷涂警车、消防车、救护车、工程救险车特定标志图案的；
（二）机动车未按规定喷涂放大的牌号的。
任一情形 · 「有下列行为之一的，处以100元罚款：」
-/
def check_7470114e96e0_33 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7470114e96e0_33 (x1 x2 : Bool) :
    check_7470114e96e0_33 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7470114e96e0_33]
example : (check_7470114e96e0_33 false false, check_7470114e96e0_33 false true, check_7470114e96e0_33 true false) =
    (false, true, true) := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文
第十条　客运班线的经营期限为六年，经营期届满需要延续客运班线经营许可的，应当按照国家规定重新提出申请。
客运班线经营者应当在许可的经营期限内向公众提供连续、规范的道路旅客运输服务。
客运班线经营者需要终止客运班线经营的，应当提前三十日向原许可机关提出，经同意后方可终止经营。原许可机关应当在十日内予以答复。
日数余量 · 「十日内」
-/
def check_af7c70afe5e8_10 := remaining .day 10
theorem rule_af7c70afe5e8_10 (used : Nat) :
    (∃ r : Int, check_af7c70afe5e8_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_af7c70afe5e8_10 .day 9, check_af7c70afe5e8_10 .day 10, check_af7c70afe5e8_10 .day 11, check_af7c70afe5e8_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文
第四十七条　违反本条例第十四条第三项、第四项、第五项、第六项规定的，由县级以上人民政府道路运输管理机构责令改正，处一千元以上三千元以下罚款；情节严重的，由原许可机关吊销道路运输经营许可证、道路运输证、从业资格证。
违反本条例第十四条第二款规定的，按照下列规定对客运经营者进行处罚：
（一）具有超员百分之二十以上、在高速公路和城市快速路上超速百分之二十以上百分之五十以下、在其他道路上超速百分之五十以上违法行为之一的，经查实，责令客运经营者整改并对违法车辆停业整顿（停班）七天；经处罚后，当年内再发生的，责令客运经营者整改并对违法车辆停业整顿（停班）三十天；经再次处罚后，当年内再发生的，由原许可机关吊销违法班车的班线经营许可或者违法包车的车辆经营许可。
（二）在高速公路或者城市快速路上超速百分之五十以上的，经查实，由原许可机关吊销违法班车的班线经营许可或者违法包车的车辆经营许可，吊销违法驾驶人从业资格证。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_af7c70afe5e8_47 := inBand 100000 300000
theorem rule_af7c70afe5e8_47 (fen : Nat) :
    check_af7c70afe5e8_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_af7c70afe5e8_47 99999, check_af7c70afe5e8_47 100000, check_af7c70afe5e8_47 300000, check_af7c70afe5e8_47 300001) =
    (false, true, true, false) := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文
第五十条　违反本条例第十九条第一款规定的，由县级以上人民政府道路运输管理机构责令改正，处警告或者二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_af7c70afe5e8_50 := inBand 2000 20000
theorem rule_af7c70afe5e8_50 (fen : Nat) :
    check_af7c70afe5e8_50 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_af7c70afe5e8_50 1999, check_af7c70afe5e8_50 2000, check_af7c70afe5e8_50 20000, check_af7c70afe5e8_50 20001) =
    (false, true, true, false) := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文
第五十一条　违反本条例第二十九条规定的，由县级以上人民政府道路运输管理机构按照下列规定处罚：
（一）违反第一款规定的，责令改正，处警告或者二十元以上二百元以下罚款；
（二）违反第二款规定，机动车维修经营者承修机动车未按照规定签订维修合同或者建立维修档案的，责令改正，处一千元以上三千元以下罚款；
（三）违反第四款规定的，责令改正，处五千元以上二万元以下罚款；情节严重的，吊销道路运输经营许可证。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_af7c70afe5e8_51 := inBand 2000 20000
theorem rule_af7c70afe5e8_51 (fen : Nat) :
    check_af7c70afe5e8_51 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_af7c70afe5e8_51 1999, check_af7c70afe5e8_51 2000, check_af7c70afe5e8_51 20000, check_af7c70afe5e8_51 20001) =
    (false, true, true, false) := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文
第五十二条　违反本条例第三十一条第一款规定的，由县级以上人民政府道路运输管理机构责令驾驶培训机构限期改正，处二千元以上五千元以下罚款；拒不改正的，由原许可机关吊销道路运输经营许可证。
违反本条例第三十一条第二款规定，未与参加培训学员签订培训合同的，由县级以上人民政府道路运输管理机构责令驾驶培训机构改正，处实际收取培训费用一倍以上二倍以下罚款。
违反本条例第三十二条第一款规定的，由县级以上人民政府道路运输管理机构责令限期改正；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足一万元的，处二万元以上五万元以下的罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_af7c70afe5e8_52 := inBand 200000 500000
theorem rule_af7c70afe5e8_52 (fen : Nat) :
    check_af7c70afe5e8_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_af7c70afe5e8_52 199999, check_af7c70afe5e8_52 200000, check_af7c70afe5e8_52 500000, check_af7c70afe5e8_52 500001) =
    (false, true, true, false) := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文
第五十三条　违反本条例第三十八条第二款规定的，由县级以上人民政府道路运输管理机构责令停止违法行为，收缴有关牌证，处二千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_af7c70afe5e8_53 := inBand 200000 1000000
theorem rule_af7c70afe5e8_53 (fen : Nat) :
    check_af7c70afe5e8_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_af7c70afe5e8_53 199999, check_af7c70afe5e8_53 200000, check_af7c70afe5e8_53 1000000, check_af7c70afe5e8_53 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文
第二十三条　邮政企业及其从业人员不得有下列行为：
（一）私拆、隐匿、毁弃、盗窃邮件，贪污、侵占、挪用用户款项；
（二）故意延误寄递邮件；
（三）拒绝办理依法应当办理的邮政业务；
（四）擅自中止提供邮政服务；
（五）强迫用户使用邮政业务；
（六）拒绝用户使用有效邮资凭证交寄邮件；
（七）转让、出租、出借邮政专用车辆、邮政专用标志、邮政专用品；
（八）违法泄漏或者向他人提供用户使用邮政服务的信息；
（九）利用带有邮政专用标志的邮政车、船从事邮件运递以外的经营性活动；
（十）擅自变更邮政业务收费标准或者增加收费项目；
（十一）违反法律、法规的其他行为。
禁止行为 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_9f258ebe6e1e_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_9f258ebe6e1e_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_9f258ebe6e1e_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_9f258ebe6e1e_23, and_assoc]
example : (check_9f258ebe6e1e_23 false false false false false false false false false false false, check_9f258ebe6e1e_23 false false false false false false false false false false true, check_9f258ebe6e1e_23 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文
第四十五条　任何单位或者个人不得有下列行为：
（一）交寄、夹寄国家规定禁止寄递的物品；
（二）未经批准仿印邮票图案；
（三）伪造、变造邮资凭证；
（四）擅自使用邮政专用名称，伪造或者冒用邮政专用标志、专用工具、专用品，伪造或者冒用快递专用车辆标志牌；
（五）损毁或者擅自迁移邮筒、邮政报刊亭、信报箱、邮政编码牌等邮政设施，擅自开启和封闭邮筒、信报箱；
（六）非法检查、截留邮件或者非法拦截、检查、扣留运邮车辆，妨碍邮政企业生产经营活动；
（七）向邮筒、信报箱内投掷杂物、污物；
（八）法律、法规禁止的其他行为。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_9f258ebe6e1e_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9f258ebe6e1e_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9f258ebe6e1e_45 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9f258ebe6e1e_45, and_assoc]
example : (check_9f258ebe6e1e_45 false false false false false false false false, check_9f258ebe6e1e_45 false false false false false false false true, check_9f258ebe6e1e_45 true false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文
第四十九条　违反本条例第十条第三款规定的，由城乡规划主管部门或者邮政管理部门责令改正，有违法所得的，没收违法所得，并可以处违法所得一倍以上二倍以下的罚款；没有违法所得的，可以处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_9f258ebe6e1e_49 := inBand 500000 2000000
theorem rule_9f258ebe6e1e_49 (fen : Nat) :
    check_9f258ebe6e1e_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_9f258ebe6e1e_49 499999, check_9f258ebe6e1e_49 500000, check_9f258ebe6e1e_49 2000000, check_9f258ebe6e1e_49 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文
第五十一条　企业在申请办理经营快递业务许可、备案、变更等手续时，隐瞒有关情况或者提供虚假材料的，处一万元以上三万元以下罚款；以欺骗、贿赂等不正当手段取得经营许可的，邮政管理部门依法撤销经营许可。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_9f258ebe6e1e_51 := inBand 1000000 3000000
theorem rule_9f258ebe6e1e_51 (fen : Nat) :
    check_9f258ebe6e1e_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9f258ebe6e1e_51 999999, check_9f258ebe6e1e_51 1000000, check_9f258ebe6e1e_51 3000000, check_9f258ebe6e1e_51 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文
第五十二条　伪造、涂改、冒用、租借、买卖和转让《快递业务经营许可证》，情节轻微的，责令改正；情节严重或者拒不改正的，邮政管理部门可以处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_9f258ebe6e1e_52 := inBand 1000000 3000000
theorem rule_9f258ebe6e1e_52 (fen : Nat) :
    check_9f258ebe6e1e_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_9f258ebe6e1e_52 999999, check_9f258ebe6e1e_52 1000000, check_9f258ebe6e1e_52 3000000, check_9f258ebe6e1e_52 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文
第四十一条　违反本条例规定，以野生动物收容救护为名私自占有野生动物及其制品的，由县级以上人民政府野生动物保护主管部门责令改正；拒不改正的，没收野生动物及其制品，可以并处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_e5c89c2fbe26_41 := inBand 50000 500000
theorem rule_e5c89c2fbe26_41 (fen : Nat) :
    check_e5c89c2fbe26_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e5c89c2fbe26_41 49999, check_e5c89c2fbe26_41 50000, check_e5c89c2fbe26_41 500000, check_e5c89c2fbe26_41 500001) =
    (false, true, true, false) := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文
第四十二条　违反本条例第二十六条规定的，由县级以上人民政府野生动物保护主管部门按照下列规定给予处罚：
（一）违反第一款规定的，责令停止违法行为，恢复原状或者采取补救措施，处一百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款；
（二）违反第二款规定的，责令停止违法行为；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_e5c89c2fbe26_42 := inBand 10000 100000
theorem rule_e5c89c2fbe26_42 (fen : Nat) :
    check_e5c89c2fbe26_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_e5c89c2fbe26_42 9999, check_e5c89c2fbe26_42 10000, check_e5c89c2fbe26_42 100000, check_e5c89c2fbe26_42 100001) =
    (false, true, true, false) := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文
第四十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_e5c89c2fbe26_44 := reached 20260101
theorem rule_e5c89c2fbe26_44 (d : Nat) (h : check_e5c89c2fbe26_44 d) (later : Nat) (le : d ≤ later) :
    check_e5c89c2fbe26_44 later := reached_later h le
example : ¬ check_e5c89c2fbe26_44 20251231 ∧ check_e5c89c2fbe26_44 20260101 := by
  unfold check_e5c89c2fbe26_44 reached
  decide

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文
第五十二条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_19b0f537fac5_52 := reached 20210701
theorem rule_19b0f537fac5_52 (d : Nat) (h : check_19b0f537fac5_52 d) (later : Nat) (le : d ≤ later) :
    check_19b0f537fac5_52 later := reached_later h le
example : ¬ check_19b0f537fac5_52 20210630 ∧ check_19b0f537fac5_52 20210701 := by
  unfold check_19b0f537fac5_52 reached
  decide

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文
第三十七条　县级以上人民政府水行政部门或者其他国家机关的工作人员，滥用职权、玩忽职守、徇私舞弊，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）不履行防汛抗洪职责或者发现违法行为不予查处的；
（二）不按照规定编制防洪规划，不将防洪规划纳入土地利用总体规划、城市总体规划等相关规划，擅自修改防洪规划的；
（三）不按照规定划定护堤地管理范围的；
（四）违法审批、修建阻碍行洪的建筑物、构筑物的；
（五）未按照职责对水库大坝、尾矿坝、灰坝、拦沙坝进行监督管理的；
（六）对山洪多发区、易发区、危险区和受山洪威胁的地区不进行监视、监测和预警预报，不采取防御措施的；
（七）不按照规定执行防汛期24小时值班的；
（八）拒不执行防御洪水方案、防汛抢险指令、防汛期调度运用计划、不及时排除和报告险情的；
（九）不按照规定及时通报汛情的；
（十）违反规定征收河道工程修建维护管理费的；
（十一）截留、挤占、挪用防汛、救灾资金和物资的。
任一情形 · 「县级以上人民政府水行政部门或者其他国家机关的工作人员，滥用职权、玩忽职守、徇私舞弊，有下列行为之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_a817a50ad380_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_a817a50ad380_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_a817a50ad380_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_a817a50ad380_37, and_assoc]
example : (check_a817a50ad380_37 false false false false false false false false false false false, check_a817a50ad380_37 false false false false false false false false false false true, check_a817a50ad380_37 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文
第三十八条　有下列行为之一，尚不构成犯罪的，由公安机关依法给予处罚：
（一）抗拒、阻碍人民政府防汛指挥机构、水行政部门的工作人员依法执行公务的；
（二）紧急防汛期谎报险情，制造混乱的。
任一情形 · 「有下列行为之一，尚不构成犯罪的，由公安机关依法给予处罚：」
-/
def check_a817a50ad380_38 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a817a50ad380_38 (x1 x2 : Bool) :
    check_a817a50ad380_38 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a817a50ad380_38]
example : (check_a817a50ad380_38 false false, check_a817a50ad380_38 false true, check_a817a50ad380_38 true false) =
    (false, true, true) := by decide

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文
第三十六条　违反本条例规定，未依法进行地震安全性评价或者地震动参数复核的；或者未按照确定的抗震设防要求进行抗震设防的，由县级以上人民政府防震减灾工作主管部门或者机构责令改正，逾期不改正的，根据下列不同情况予以罚款：
(一)总投资额1000万元以下的，处以3万元以上10万元以下罚款；
(二)总投资额1000万元以上5000万元以下的，处以10万元以上15万元以下罚款；
(三)总投资额5000万元以上1亿元以下的，处以15万元以上20万元以下罚款；
(四)总投资额1亿元以上的，处以20万元以上30万元以下罚款。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_b1002372d816_36 := inBand 3000000 10000000
theorem rule_b1002372d816_36 (fen : Nat) :
    check_b1002372d816_36 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_b1002372d816_36 2999999, check_b1002372d816_36 3000000, check_b1002372d816_36 10000000, check_b1002372d816_36 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文
第十条　中华人民共和国境外的组织或者个人在本省进行非物质文化遗产调查，应当向省人民政府文化主管部门提出申请，载明调查的内容、对象、时间、地点、调查组织或者人员等情况；省人民政府文化主管部门应当自受理申请后15日内作出是否批准的书面决定；获得批准的申请人应当将批准文件送交调查所在地县级人民政府文化主管部门后，方可开展调查活动。
中华人民共和国境外的组织在本省进行非物质文化遗产调查，应当与境内非物质文化遗产学术研究机构合作进行。
日数余量 · 「15日内」
-/
def check_7fb59c48724e_10 := remaining .day 15
theorem rule_7fb59c48724e_10 (used : Nat) :
    (∃ r : Int, check_7fb59c48724e_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7fb59c48724e_10 .day 14, check_7fb59c48724e_10 .day 15, check_7fb59c48724e_10 .day 16, check_7fb59c48724e_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文
第十三条　县级以上人民政府文化主管部门和其他有关部门对在调查中取得的非物质文化遗产实物和资料，应当妥善保存，防止损毁、流失；其他有关部门取得的实物图片、资料复制件及电子档案，应当在30日内汇交给同级人民政府文化主管部门。
县级以上人民政府文化主管部门对捐赠非物质文化遗产相关资料和实物的单位和个人应当予以奖励。
日数余量 · 「30日内」
-/
def check_7fb59c48724e_13 := remaining .day 30
theorem rule_7fb59c48724e_13 (used : Nat) :
    (∃ r : Int, check_7fb59c48724e_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7fb59c48724e_13 .day 29, check_7fb59c48724e_13 .day 30, check_7fb59c48724e_13 .day 31, check_7fb59c48724e_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文
第十七条　列入非物质文化遗产代表性项目名录的，应当符合下列条件：
（一）具有突出的历史、文学、艺术、科学价值；
（二）具有优秀传统文化的典型性、代表性；
（三）具有在一定群体或者地域范围内世代传承传播的特点；
（四）具有地域和民族特色，在本行政区域内有较大影响力。
全部条件 · 「列入非物质文化遗产代表性项目名录的，应当符合下列条件：」
-/
def check_7fb59c48724e_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_7fb59c48724e_17 (x1 x2 x3 x4 : Bool) :
    check_7fb59c48724e_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_7fb59c48724e_17, and_assoc]
example : (check_7fb59c48724e_17 true true true true, check_7fb59c48724e_17 true true true false, check_7fb59c48724e_17 false true true true) =
    (true, false, false) := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文
第二十条　县级以上人民政府文化主管部门应当将拟列入本级非物质文化遗产代表性项目名录的项目予以公示，征求公众意见。公示时间不得少于20日。
公示期间，单位和个人可以书面提出异议。县级以上人民政府文化主管部门经过调查，认为异议不成立的，应当在30日内书面告知异议人并说明理由；异议成立的，应当重新组织专家按照规定的程序进行评审。
日数余量 · 「30日内」
-/
def check_7fb59c48724e_20 := remaining .day 30
theorem rule_7fb59c48724e_20 (used : Nat) :
    (∃ r : Int, check_7fb59c48724e_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7fb59c48724e_20 .day 29, check_7fb59c48724e_20 .day 30, check_7fb59c48724e_20 .day 31, check_7fb59c48724e_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文
第四十八条　违反本条例规定，在申报非物质文化遗产代表性项目、代表性传承人过程中弄虚作假的，由县级以上人民政府文化主管部门给予警告；被列入非物质文化遗产代表性项目名录或者取得代表性传承人资格的，由县级以上人民政府文化主管部门予以撤销，责令返还项目保护经费或者传承补贴，处以1000元以上1万元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_7fb59c48724e_48 := inBand 100000 1000000
theorem rule_7fb59c48724e_48 (fen : Nat) :
    check_7fb59c48724e_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7fb59c48724e_48 99999, check_7fb59c48724e_48 100000, check_7fb59c48724e_48 1000000, check_7fb59c48724e_48 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文
第四十九条　违反本条例第十一条规定的，由县级以上人民政府文化主管部门对考察、调查、采访、实物征集等活动者予以警告，责令改正；情节严重的，处以1000元以上1万元以下罚款。造成不良影响的，责令消除影响；损毁非物质文化遗产的资料、实物的，依法承担赔偿责任。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_7fb59c48724e_49 := inBand 100000 1000000
theorem rule_7fb59c48724e_49 (fen : Nat) :
    check_7fb59c48724e_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7fb59c48724e_49 99999, check_7fb59c48724e_49 100000, check_7fb59c48724e_49 1000000, check_7fb59c48724e_49 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文
第五十条　违反本条例第十九条规定，项目保护责任单位不履行职责的，由县级以上人民政府文化主管部门责令限期改正；导致非物质文化遗产实物、资料损毁、流失的，对项目保护责任单位和直接责任人处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_7fb59c48724e_50 := inBand 1000000 3000000
theorem rule_7fb59c48724e_50 (fen : Nat) :
    check_7fb59c48724e_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7fb59c48724e_50 999999, check_7fb59c48724e_50 1000000, check_7fb59c48724e_50 3000000, check_7fb59c48724e_50 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文
第五十一条　违反本条例第三十二条第二款规定，情节轻微的，由县级以上人民政府文化、住房和城乡建设等有关部门给予警告，责令限期改正；拒不改正，情节严重的，处以2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_7fb59c48724e_51 := inBand 200000 2000000
theorem rule_7fb59c48724e_51 (fen : Nat) :
    check_7fb59c48724e_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7fb59c48724e_51 199999, check_7fb59c48724e_51 200000, check_7fb59c48724e_51 2000000, check_7fb59c48724e_51 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文
第十七条　县级以上人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构应当在收到预算草案初步方案之日起15日内完成初审或者研究，提出初审意见或者研究意见交由财政部门研究处理。财政部门应当在7日内反馈处理情况。
日数余量 · 「15日内」
-/
def check_143ab9313683_17 := remaining .day 15
theorem rule_143ab9313683_17 (used : Nat) :
    (∃ r : Int, check_143ab9313683_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_143ab9313683_17 .day 14, check_143ab9313683_17 .day 15, check_143ab9313683_17 .day 16, check_143ab9313683_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文
第三十二条　县级以上人民政府财政部门应当在本级人民代表大会常务委员会举行会议的30日前将预算调整初步方案送交本级人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构初步审查、征求意见。
县级以上人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构应在收到预算调整初步方案之日起7日内提出审查结果报告或者初步审查意见。
日数余量 · 「7日内」
-/
def check_143ab9313683_32 := remaining .day 7
theorem rule_143ab9313683_32 (used : Nat) :
    (∃ r : Int, check_143ab9313683_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_143ab9313683_32 .day 6, check_143ab9313683_32 .day 7, check_143ab9313683_32 .day 8, check_143ab9313683_32 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文
第四十二条　经本级政府财政部门批复的部门预算、决算以及报表，由各部门在批复后20日内依法向社会公开，并依照规定公开基本支出、项目支出、机关运行经费，以及重点支出和重大投资项目的相关政策、程序和绩效情况等。
日数余量 · 「20日内」
-/
def check_143ab9313683_42 := remaining .day 20
theorem rule_143ab9313683_42 (used : Nat) :
    (∃ r : Int, check_143ab9313683_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_143ab9313683_42 .day 19, check_143ab9313683_42 .day 20, check_143ab9313683_42 .day 21, check_143ab9313683_42 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文
第二十一条　未成年人有下列情形之一的，经专门教育指导委员会评估同意后，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：
（一）实施严重危害社会的行为，情节恶劣或者造成严重后果；
（二）多次实施严重危害社会的行为；
（三）拒不接受或者配合公安机关依法采取的矫治教育措施；
（四）法律、行政法规规定的其他情形。
任一情形 · 「未成年人有下列情形之一的，经专门教育指导委员会评估同意后，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：」
-/
def check_6cdc7d1cd61b_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6cdc7d1cd61b_21 (x1 x2 x3 x4 : Bool) :
    check_6cdc7d1cd61b_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6cdc7d1cd61b_21, and_assoc]
example : (check_6cdc7d1cd61b_21 false false false false, check_6cdc7d1cd61b_21 false false false true, check_6cdc7d1cd61b_21 true false false false) =
    (false, true, true) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文
第二十八条　建设单位或者个人应当持经批准的建设项目选址意见书、设计方案和建设项目的有关批准文件，向风景名胜区管理机构申请定点，核定用地位置和界限后，依法办理有关审批手续。
风景名胜区管理机构应当在10日内完成定点工作。
日数余量 · 「10日内」
-/
def check_5398ec2875e1_28 := remaining .day 10
theorem rule_5398ec2875e1_28 (used : Nat) :
    (∃ r : Int, check_5398ec2875e1_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5398ec2875e1_28 .day 9, check_5398ec2875e1_28 .day 10, check_5398ec2875e1_28 .day 11, check_5398ec2875e1_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文
第四十五条　特许经营者在经营期内不得有下列行为：
（一）擅自处分特许经营权、风景名胜资源或者变更特许经营内容；
（二）擅自停业、歇业影响公共利益和公共安全；
（三）经营活动违反法律、法规规定，或者经营设施、项目危及公共安全、违反风景名胜区规划。
禁止行为 · 「特许经营者在经营期内不得有下列行为：」
-/
def check_5398ec2875e1_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5398ec2875e1_45 (x1 x2 x3 : Bool) :
    check_5398ec2875e1_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5398ec2875e1_45, and_assoc]
example : (check_5398ec2875e1_45 false false false, check_5398ec2875e1_45 false false true, check_5398ec2875e1_45 true false false) =
    (false, true, true) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文
第五十一条　违反本条例第二十一条规定，在风景名胜区内采挖花草苗木或者在景区内砍柴、放牧的，由风景名胜区管理机构给予警告，责令停止违法行为；情节严重的，并处以50元以上500元以下罚款。
违反本条例第二十一条规定，在禁火区内吸烟、燃放烟花爆竹、用火的，由风景名胜区管理机构给予警告，责令停止违法行为；情节严重或者造成严重后果的，并处以1000元以上1万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十一条规定，擅自建造、设立宗教活动场所或者塑造佛像、神像等以及毁坏风景林木或者进行抚育、更新以外的采伐的，由风景名胜区管理机构责令停止违法行为，有违法所得的，没收违法所得，并处以1万元以上5万元以下罚款；情节严重的，并处以5万元以上10万元以下罚款；造成损失的，依法承担赔偿责任。
上列违法行为，有关部门依照法律、法规的规定已经处罚的，风景名胜区管理机构不再处罚。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_5398ec2875e1_51 := inBand 5000 50000
theorem rule_5398ec2875e1_51 (fen : Nat) :
    check_5398ec2875e1_51 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_5398ec2875e1_51 4999, check_5398ec2875e1_51 5000, check_5398ec2875e1_51 50000, check_5398ec2875e1_51 50001) =
    (false, true, true, false) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文
第五十二条　违反本条例第三十条规定，未经风景名胜区管理机构审核并依法报批，在风景名胜区内进行临时建设的或者在风景名胜区内临时使用的土地上建设永久性建筑物的，由风景名胜区管理机构责令停止建设；已经建设的，责令限期拆除，逾期未拆除的，依法强制拆除，拆除费用和由此引起的财产损失由违法行为人承担。对个人处以2万元以上5万元以下的罚款，对单位处以20万元以上50万元以下的罚款。
罚款区间 · 「2万元以上5万元以下的罚款」
-/
def check_5398ec2875e1_52 := inBand 2000000 5000000
theorem rule_5398ec2875e1_52 (fen : Nat) :
    check_5398ec2875e1_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_5398ec2875e1_52 1999999, check_5398ec2875e1_52 2000000, check_5398ec2875e1_52 5000000, check_5398ec2875e1_52 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文
第五十三条　车辆、船只进入风景名胜区不按照规定的线路、地点行驶、停放的，个人不遵守景区游览秩序或者安全制度的，由风景名胜区管理机构予以警告，不听劝阻的，处以100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_5398ec2875e1_53 := inBand 10000 50000
theorem rule_5398ec2875e1_53 (fen : Nat) :
    check_5398ec2875e1_53 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5398ec2875e1_53 9999, check_5398ec2875e1_53 10000, check_5398ec2875e1_53 50000, check_5398ec2875e1_53 50001) =
    (false, true, true, false) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文
第五十四条　未经批准或者不按照指定的地点从事经营活动的以及在景物周围圈占拍摄位置或者向自行拍摄的游客收取费用的，由风景名胜区管理机构责令改正、没收违法所得，可以处以100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def check_5398ec2875e1_54 := inBand 10000 50000
theorem rule_5398ec2875e1_54 (fen : Nat) :
    check_5398ec2875e1_54 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5398ec2875e1_54 9999, check_5398ec2875e1_54 10000, check_5398ec2875e1_54 50000, check_5398ec2875e1_54 50001) =
    (false, true, true, false) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文
第五十五条　特许经营者违反本条例第四十五条规定的，由风景名胜区管理机构责令限期改正，有违法所得的，没收违法所得，并处以5万元以上20万元以下罚款；情节严重的，撤销特许经营权。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_5398ec2875e1_55 := inBand 5000000 20000000
theorem rule_5398ec2875e1_55 (fen : Nat) :
    check_5398ec2875e1_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5398ec2875e1_55 4999999, check_5398ec2875e1_55 5000000, check_5398ec2875e1_55 20000000, check_5398ec2875e1_55 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文
第五十六条　特许经营者违反本条例，有下列行为之一的，由风景名胜区管理机构或者其他有关部门责令限期改正，并处以5万元以上20万元以下罚款；情节严重的，撤销特许经营权：
（一）自取得特许经营权之日起2年内没有实施投资、经营方案的；
（二）不按规定缴纳风景名胜资源有偿使用费的。
罚款区间 · 「5万元以上20万元以下罚款」
-/
def check_5398ec2875e1_56 := inBand 5000000 20000000
theorem rule_5398ec2875e1_56 (fen : Nat) :
    check_5398ec2875e1_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5398ec2875e1_56 4999999, check_5398ec2875e1_56 5000000, check_5398ec2875e1_56 20000000, check_5398ec2875e1_56 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第二十一条　餐饮服务提供者不得有下列行为：
（一）经营生食畜禽血及生食畜禽肉；
（二）贮存、使用亚硝酸钠、亚硝酸钾等亚硝酸盐；
（三）法律、法规规定的其他行为。
禁止行为 · 「餐饮服务提供者不得有下列行为：」
-/
def check_fe71c29d6ed8_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fe71c29d6ed8_21 (x1 x2 x3 : Bool) :
    check_fe71c29d6ed8_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fe71c29d6ed8_21, and_assoc]
example : (check_fe71c29d6ed8_21 false false false, check_fe71c29d6ed8_21 false false true, check_fe71c29d6ed8_21 true false false) =
    (false, true, true) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第三十条　设立食品生产加工小作坊，应当符合下列条件：
（一）有与生产经营规模相适应的生产经营场所，生产经营场所建于住宅等非经营性用房内改变物业使用性质的，应当符合有关法律、法规的规定；
（二）生产经营场所内外环境整洁，并与有毒、有害场所以及其他污染源保持规定距离；
（三）生产加工设施、设备及生产工艺、流程能够满足食品安全要求和条件；
（四）生活区、生产区及库房能够按照保障食品安全的要求相隔离；
（五）法律、法规以及食品安全标准规定的其他条件。
全部条件 · 「设立食品生产加工小作坊，应当符合下列条件：」
-/
def check_fe71c29d6ed8_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_fe71c29d6ed8_30 (x1 x2 x3 x4 x5 : Bool) :
    check_fe71c29d6ed8_30 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_fe71c29d6ed8_30, and_assoc]
example : (check_fe71c29d6ed8_30 true true true true true, check_fe71c29d6ed8_30 true true true true false, check_fe71c29d6ed8_30 false true true true true) =
    (true, false, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第三十一条　设立小餐饮，应当符合下列条件：
（一）有固定经营场所，并与有毒、有害场所以及其他污染源保持规定的距离；
（二）配备有效的冷藏、洗涤、消毒、排烟、防蝇、防尘、防鼠、防虫、存放垃圾或者废弃物等容器、设施；
（三）法律、法规规定的其他条件。
全部条件 · 「设立小餐饮，应当符合下列条件：」
-/
def check_fe71c29d6ed8_31 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_fe71c29d6ed8_31 (x1 x2 x3 : Bool) :
    check_fe71c29d6ed8_31 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_fe71c29d6ed8_31, and_assoc]
example : (check_fe71c29d6ed8_31 true true true, check_fe71c29d6ed8_31 true true false, check_fe71c29d6ed8_31 false true true) =
    (true, false, false) := by decide

end LocalLaw.Supplement
