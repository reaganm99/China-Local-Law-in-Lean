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

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文
第二十八条　违反本规定第六条第二款，未经批准占用、征收流域内生态公益林地，或者变更生态公益林地用途的，由县级以上人民政府林业主管部门责令限期恢复原状；按照非法改变用途林地面积，对个人处每平方米十元以上三十元以下的罚款，对单位处每平方米五十元以上一百五十元以下的罚款。
罚款区间 · 「十元以上三十元以下的罚款」
-/
def check_d858a1088755_28 := inBand 1000 3000
theorem rule_d858a1088755_28 (fen : Nat) :
    check_d858a1088755_28 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_d858a1088755_28 999, check_d858a1088755_28 1000, check_d858a1088755_28 3000, check_d858a1088755_28 3001) =
    (false, true, true, false) := by decide

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文
第三十条　违反本规定第九条，在万泉河的河道管理范围内建设妨碍行洪的建筑物、构筑物，或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动的，由县级以上人民政府水行政主管部门依据职权，责令停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d858a1088755_30 := inBand 1000000 10000000
theorem rule_d858a1088755_30 (fen : Nat) :
    check_d858a1088755_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d858a1088755_30 999999, check_d858a1088755_30 1000000, check_d858a1088755_30 10000000, check_d858a1088755_30 10000001) =
    (false, true, true, false) := by decide

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文
第三十二条　违反本规定第十一条第一款，在万泉河干流、支流投放饲料、使用药物从事渔业养殖，造成水污染的，由县级以上人民政府渔业行政主管部门责令限期改正，并可以处一千元以上一万元以下的罚款。
违反本规定第十一条第一款，炸鱼、毒鱼、电鱼的，由县级以上人民政府渔业行政主管部门没收渔获物和违法所得，处五百元以上五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_d858a1088755_32 := inBand 100000 1000000
theorem rule_d858a1088755_32 (fen : Nat) :
    check_d858a1088755_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d858a1088755_32 99999, check_d858a1088755_32 100000, check_d858a1088755_32 1000000, check_d858a1088755_32 1000001) =
    (false, true, true, false) := by decide

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文
第三十四条　违反本规定第二十条第一款，在禁止建设规模化畜禽养殖场的区域内建设规模化畜禽养殖场的，由县级以上人民政府责令其限期搬迁或者关闭，拆除相关设施，并由县级以上人民政府环境保护行政主管部门处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_d858a1088755_34 := inBand 1000000 5000000
theorem rule_d858a1088755_34 (fen : Nat) :
    check_d858a1088755_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d858a1088755_34 999999, check_d858a1088755_34 1000000, check_d858a1088755_34 5000000, check_d858a1088755_34 5000001) =
    (false, true, true, false) := by decide

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文
第三十五条　违反本规定第二十四条第一款，未按照规定设置排污口的，由县级以上人民政府环境保护主管部门责令限期拆除，处二万元以上十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处十万元以上五十万元以下的罚款；情节严重的，可以责令停产整治。
违反本规定第二十四条第二款，未按照规定对所排放的水污染物自行监测，或者未保存原始监测记录，或者未按照规定安装水污染物排放自动监测设备，或者未按照规定与环境保护主管部门的监控设备联网，或者未保证监测设备正常运行的，由县级以上人民政府环境保护主管部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_d858a1088755_35 := inBand 2000000 10000000
theorem rule_d858a1088755_35 (fen : Nat) :
    check_d858a1088755_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d858a1088755_35 1999999, check_d858a1088755_35 2000000, check_d858a1088755_35 10000000, check_d858a1088755_35 10000001) =
    (false, true, true, false) := by decide

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文
第二十一条　本规定自2026年3月1日起施行。
施行日 · 「本规定自2026年3月1日起施行。」
-/
def check_bdd693a2f082_21 := reached 20260301
theorem rule_bdd693a2f082_21 (d : Nat) (h : check_bdd693a2f082_21 d) (later : Nat) (le : d ≤ later) :
    check_bdd693a2f082_21 later := reached_later h le
example : ¬ check_bdd693a2f082_21 20260228 ∧ check_bdd693a2f082_21 20260301 := by
  unfold check_bdd693a2f082_21 reached
  decide

/- 《海南省乡村振兴促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7e0846432937
原文
第二十九条　本规定自2024年4月1日起施行。
施行日 · 「本规定自2024年4月1日起施行。」
-/
def check_06db1280a219_29 := reached 20240401
theorem rule_06db1280a219_29 (d : Nat) (h : check_06db1280a219_29 d) (later : Nat) (le : d ≤ later) :
    check_06db1280a219_29 later := reached_later h le
example : ¬ check_06db1280a219_29 20240331 ∧ check_06db1280a219_29 20240401 := by
  unfold check_06db1280a219_29 reached
  decide

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文
第五十三条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_3763467d367c_53 := reached 20230801
theorem rule_3763467d367c_53 (d : Nat) (h : check_3763467d367c_53 d) (later : Nat) (le : d ≤ later) :
    check_3763467d367c_53 later := reached_later h le
example : ¬ check_3763467d367c_53 20230731 ∧ check_3763467d367c_53 20230801 := by
  unfold check_3763467d367c_53 reached
  decide

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文
第十七条　省市场监督管理部门接到有关产品质量检验机构的考核申请后，应当在七日内作出是否受理的决定。
对已受理考核申请的，应当在两个月内作出考核结论。逾期不作出决定或者对决定、考核结论不服的，当事人可以依法申请复议或者向人民法院起诉。
日数余量 · 「七日内」
-/
def check_817c99c75cae_17 := remaining .day 7
theorem rule_817c99c75cae_17 (used : Nat) :
    (∃ r : Int, check_817c99c75cae_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_817c99c75cae_17 .day 6, check_817c99c75cae_17 .day 7, check_817c99c75cae_17 .day 8, check_817c99c75cae_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文
第十九条　质量监督检查部门或者其他报检机构抽取样品时，必须出示有效文件、证件，并按技术标准和有关规定抽取样品。
检验机构应当按送检或者责令送检的法律文书所规定的内容收验样品和检验，一般产品应当在十日内，不易储存的食品类产品应当在储存有效期内，出具检验报告（技术上对检验时间有特殊要求的除外），并及时将检验结果分送送检单位和当地市场监督管理部门。
样品在检验后仍有使用价值的应当予以退还，复检样品在留样期满后退还。
日数余量 · 「十日内」
-/
def check_817c99c75cae_19 := remaining .day 10
theorem rule_817c99c75cae_19 (used : Nat) :
    (∃ r : Int, check_817c99c75cae_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_817c99c75cae_19 .day 9, check_817c99c75cae_19 .day 10, check_817c99c75cae_19 .day 11, check_817c99c75cae_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文
第十一条　代表建议、批评和意见有下列情形之一的，交办机关及承办单位应当予以保密：
（一）涉及国家秘密的；
（二）代表要求为其本人或者当事人保密的；
（三）代表所提建议、批评和意见有可能使代表或者当事人遭受打击报复等行为侵害的。
任一情形 · 「代表建议、批评和意见有下列情形之一的，交办机关及承办单位应当予以保密：」
-/
def check_a51730f02f87_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a51730f02f87_11 (x1 x2 x3 : Bool) :
    check_a51730f02f87_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a51730f02f87_11, and_assoc]
example : (check_a51730f02f87_11 false false false, check_a51730f02f87_11 false false true, check_a51730f02f87_11 true false false) =
    (false, true, true) := by decide

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文
第十五条　承办单位对代表建议、批评和意见应当及时研究，对不属于本单位职责范围内的代表建议、批评和意见，应当自收到之日起10个工作日内，书面向交办机关说明情况，经交办机关同意后退回，由交办机关重新确定承办单位办理。
工作日数余量 · 「自收到之日起10个工作日内」
-/
def check_a51730f02f87_15 := remaining .workday 10
theorem rule_a51730f02f87_15 (used : Nat) :
    (∃ r : Int, check_a51730f02f87_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_a51730f02f87_15 .workday 9, check_a51730f02f87_15 .workday 10, check_a51730f02f87_15 .workday 11, check_a51730f02f87_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文
第二十七条　承办单位答复代表时，应当给提出建议、批评和意见的代表或领衔代表附寄办理情况征询意见表，征求代表对办理工作的意见。
代表或领衔代表应当自收到承办单位答复之日起30日内填写办理情况征询意见表，分别寄送承办单位和省人大常委会代表工作机构；承办单位为政府工作部门的，还应当寄送省人民政府办公厅。
代表对答复不满意的，应当说明理由，并提出具体的意见和要求。承办单位收到代表不满意意见后，应当联系代表，听取代表意见，在2个月内再次研究并答复代表。省人大常委会代表工作机构应当督办，并可以组织承办单位与代表当面商议处理；属于政府部门办理的，省人民政府办公厅应当做好协调工作。
日数余量 · 「自收到承办单位答复之日起30日内」
-/
def check_a51730f02f87_27 := remaining .day 30
theorem rule_a51730f02f87_27 (used : Nat) :
    (∃ r : Int, check_a51730f02f87_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a51730f02f87_27 .day 29, check_a51730f02f87_27 .day 30, check_a51730f02f87_27 .day 31, check_a51730f02f87_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文
第十五条　政府有关监督管理部门对企业生产经营的产品和提供的服务进行检查、检验、检疫、检测的，应当依照法律、法规的规定进行，并不得收取费用。抽取样品不得超过技术标准、标准规范要求的数量。
经检验、检疫、检测证明合格的产品，应当在结束后五日内返还；不能返还或者不能足额返还、不能恢复原状的，应当按照原价值给予补偿。依照国家有关规定应当购买抽取样品的，从其规定。但违法产品和法律、法规另有规定的除外。
日数余量 · 「五日内」
-/
def check_a1b660aa61e4_15 := remaining .day 5
theorem rule_a1b660aa61e4_15 (used : Nat) :
    (∃ r : Int, check_a1b660aa61e4_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a1b660aa61e4_15 .day 4, check_a1b660aa61e4_15 .day 5, check_a1b660aa61e4_15 .day 6, check_a1b660aa61e4_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文
第十八条　具有下列情形之一的人员，不得招聘为辅警：
（一）受过刑事处罚、依据刑法被免予刑事处罚或者涉嫌犯罪尚未结案的；
（二）受过司法拘留、行政拘留处罚的；
（三）因赌博、吸毒、卖淫、嫖娼受过治安管理处罚的；
（四）被开除公职、开除军籍或者因违法违规被辞退、解聘的；
（五）被依法列入严重失信主体名单的；
（六）参加非法组织、邪教组织或者从事其他危害国家安全活动的；
（七）从事警务辅助工作合同期未满擅自离职的；
（八）国家和本省规定不适合从事警务辅助工作的其他情形。
任一情形 · 「具有下列情形之一的人员，不得招聘为辅警：」
-/
def check_1f63e24732fc_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1f63e24732fc_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1f63e24732fc_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1f63e24732fc_18, and_assoc]
example : (check_1f63e24732fc_18 false false false false false false false false, check_1f63e24732fc_18 false false false false false false false true, check_1f63e24732fc_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文
第三十三条　辅警有下列情形之一，公安机关可以依法解除劳动合同：
（一）在试用期内被证明不符合聘用条件的；
（二）不能胜任工作，经过培训或者调整工作岗位，仍不能胜任工作的；
（三）严重违反公安机关纪律要求或者辅警管理规定的；
（四）严重失职造成重大损害的；
（五）被依法追究刑事责任的；
（六）法律、行政法规规定的其他情形。
任一情形 · 「辅警有下列情形之一，公安机关可以依法解除劳动合同：」
-/
def check_1f63e24732fc_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1f63e24732fc_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1f63e24732fc_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1f63e24732fc_33, and_assoc]
example : (check_1f63e24732fc_33 false false false false false false, check_1f63e24732fc_33 false false false false false true, check_1f63e24732fc_33 true false false false false false) =
    (false, true, true) := by decide

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文
第四十条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_1f63e24732fc_40 := reached 20250701
theorem rule_1f63e24732fc_40 (d : Nat) (h : check_1f63e24732fc_40 d) (later : Nat) (le : d ≤ later) :
    check_1f63e24732fc_40 later := reached_later h le
example : ¬ check_1f63e24732fc_40 20250630 ∧ check_1f63e24732fc_40 20250701 := by
  unfold check_1f63e24732fc_40 reached
  decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文
第四十六条　种植公路绿化植物或者设置广告等非公路标志牌，遮挡公路标志、妨碍安全视距、影响公路通行安全的，由公路管理机构责令排除妨碍；拒不执行的，处二百元以上二千元以下罚款，并强制排除妨碍，所需费用由违法行为人承担。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_d41770e9370c_46 := inBand 20000 200000
theorem rule_d41770e9370c_46 (fen : Nat) :
    check_d41770e9370c_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_d41770e9370c_46 19999, check_d41770e9370c_46 20000, check_d41770e9370c_46 200000, check_d41770e9370c_46 200001) =
    (false, true, true, false) := by decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文
第四十七条　未及时整修、清洗、更换破损、污浊的非公路标志牌，或者未及时加固、拆除有安全隐患的非公路标志牌的，由公路管理机构责令改正，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_d41770e9370c_47 := inBand 20000 200000
theorem rule_d41770e9370c_47 (fen : Nat) :
    check_d41770e9370c_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_d41770e9370c_47 19999, check_d41770e9370c_47 20000, check_d41770e9370c_47 200000, check_d41770e9370c_47 200001) =
    (false, true, true, false) := by decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文
第四十八条　在公路建筑控制区范围内修建建筑物和地面构筑物的，由公路管理机构责令限期拆除，可以处五千元以上五万元以下罚款。逾期不拆除的，由公路管理机构拆除，有关费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_d41770e9370c_48 := inBand 500000 5000000
theorem rule_d41770e9370c_48 (fen : Nat) :
    check_d41770e9370c_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d41770e9370c_48 499999, check_d41770e9370c_48 500000, check_d41770e9370c_48 5000000, check_d41770e9370c_48 5000001) =
    (false, true, true, false) := by decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文
第四十九条　超过公路、公路桥梁、公路隧道限载、限高、限宽、限长标准的车辆在公路上行驶的，由公路管理机构责令改正，处五百元以上五千元以下的罚款；情节严重的，处五千元以上三万元以下的罚款；对公路造成损害的，应当依法承担赔偿责任。
对1年内违法超限运输超过3次的货运车辆，由道路运输管理机构吊销其车辆营运证；对1年内违法超限运输超过3次的货运车辆驾驶人，由道路运输管理机构责令其停止从事营业性运输；道路运输企业1年内违法超限运输的货运车辆超过本单位货运车辆总数10%的，由道路运输管理机构责令道路运输企业停业整顿；情节严重的，依法吊销其道路运输经营许可证，并向社会公告。
超限车辆驾驶人违反《中华人民共和国道路交通安全法》的，由公安机关交通管理部门依法给予记分。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_d41770e9370c_49 := inBand 50000 500000
theorem rule_d41770e9370c_49 (fen : Nat) :
    check_d41770e9370c_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_d41770e9370c_49 49999, check_d41770e9370c_49 50000, check_d41770e9370c_49 500000, check_d41770e9370c_49 500001) =
    (false, true, true, false) := by decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文
第五十条　水泥、沙石等货物集散地、建筑工地以及货运站经营管理者允许超限车辆出场（站）的，由道路运输管理机构责令改正，处一万元以上三万元以下的罚款。
违反本条例的规定，指使、强令车辆驾驶人超限运输货物的，由道路运输管理机构责令改正，处三千元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_d41770e9370c_50 := inBand 1000000 3000000
theorem rule_d41770e9370c_50 (fen : Nat) :
    check_d41770e9370c_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d41770e9370c_50 999999, check_d41770e9370c_50 1000000, check_d41770e9370c_50 3000000, check_d41770e9370c_50 3000001) =
    (false, true, true, false) := by decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文
第五十一条　车辆装载物触地拖行、掉落、遗洒或者飘散，造成公路路面损坏、污染的，由公路管理机构责令改正，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_d41770e9370c_51 := inBand 50000 500000
theorem rule_d41770e9370c_51 (fen : Nat) :
    check_d41770e9370c_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_d41770e9370c_51 49999, check_d41770e9370c_51 50000, check_d41770e9370c_51 500000, check_d41770e9370c_51 500001) =
    (false, true, true, false) := by decide

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文
第三十二条　养老服务从业人员不得有下列行为：
（一）谩骂、侮辱、虐待、殴打老年人；
（二）偷盗、骗取、强行索要或者故意损毁老年人的财物；
（三）泄露老年人的隐私；
（四）诱导、欺骗老年人消费和投资；
（五）其他违反法律法规、公序良俗和职业道德的行为。
禁止行为 · 「养老服务从业人员不得有下列行为：」
-/
def check_0fd56186d8c8_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0fd56186d8c8_32 (x1 x2 x3 x4 x5 : Bool) :
    check_0fd56186d8c8_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0fd56186d8c8_32, and_assoc]
example : (check_0fd56186d8c8_32 false false false false false, check_0fd56186d8c8_32 false false false false true, check_0fd56186d8c8_32 true false false false false) =
    (false, true, true) := by decide

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文
第五十一条　养老服务机构歧视、侮辱、虐待、遗弃老年人或者有其他侵犯老年人合法权益行为的，由县级以上人民政府民政部门责令改正；有违法所得的，没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得的，处三千元以上三万元以下罚款；构成犯罪的，依法追究刑事责任。
养老服务从业人员违反本条例规定，侵犯老年人合法权益的，应当依法承担民事责任；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_0fd56186d8c8_51 := inBand 300000 3000000
theorem rule_0fd56186d8c8_51 (fen : Nat) :
    check_0fd56186d8c8_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_0fd56186d8c8_51 299999, check_0fd56186d8c8_51 300000, check_0fd56186d8c8_51 3000000, check_0fd56186d8c8_51 3000001) =
    (false, true, true, false) := by decide

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文
第五十四条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_0fd56186d8c8_54 := reached 20230701
theorem rule_0fd56186d8c8_54 (d : Nat) (h : check_0fd56186d8c8_54 d) (later : Nat) (le : d ≤ later) :
    check_0fd56186d8c8_54 later := reached_later h le
example : ¬ check_0fd56186d8c8_54 20230630 ∧ check_0fd56186d8c8_54 20230701 := by
  unfold check_0fd56186d8c8_54 reached
  decide

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文
第十条　设立养老机构，应当符合下列条件：
（一）有名称、住所、机构章程和管理制度；
（二）有符合养老机构相关规范和技术标准的基本生活用房、设施设备和活动场地；
（三）有与开展服务相适应的管理人员、专业技术人员和服务人员；
（四）有与服务内容和规模相适应的资金；
（五）床位数在10张以上；
（六）法律、法规规定的其他条件。
全部条件 · 「设立养老机构，应当符合下列条件：」
-/
def check_0d894aa28dd8_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_0d894aa28dd8_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0d894aa28dd8_10 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_0d894aa28dd8_10, and_assoc]
example : (check_0d894aa28dd8_10 true true true true true true, check_0d894aa28dd8_10 true true true true true false, check_0d894aa28dd8_10 false true true true true true) =
    (true, false, false) := by decide

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文
第十二条　省和市、县、自治县民政部门应当自受理申请之日起20个工作日内，依照本条例第十条规定的条件进行审查。符合条件的，颁发养老机构设立许可证；不符合条件的，应当书面通知申请人并说明理由。
工作日数余量 · 「自治县民政部门应当自受理申请之日起20个工作日内」
-/
def check_0d894aa28dd8_12 := remaining .workday 20
theorem rule_0d894aa28dd8_12 (used : Nat) :
    (∃ r : Int, check_0d894aa28dd8_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_0d894aa28dd8_12 .workday 19, check_0d894aa28dd8_12 .workday 20, check_0d894aa28dd8_12 .workday 21, check_0d894aa28dd8_12 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文
第三十九条　养老机构有下列行为之一的，由民政部门责令限期改正，处以5000元以上1万元以下罚款；情节严重的，处以1万元以上3万元以下罚款。
（一）未依法履行变更和终止手续的；
（二）隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况真实材料的。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def check_0d894aa28dd8_39 := inBand 500000 1000000
theorem rule_0d894aa28dd8_39 (fen : Nat) :
    check_0d894aa28dd8_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0d894aa28dd8_39 499999, check_0d894aa28dd8_39 500000, check_0d894aa28dd8_39 1000000, check_0d894aa28dd8_39 1000001) =
    (false, true, true, false) := by decide

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文
第四十条　养老机构有下列行为之一的，由民政部门责令限期改正，没收违法所得，并处违法所得1倍以上5倍以下罚款；没有违法所得的，处以3000元以上3万元以下罚款；情节严重的，吊销许可证；构成犯罪的，依法追究刑事责任。
（一）未与入住老年人签订服务协议，或者协议内容不符合规定的；
（二）歧视、侮辱、虐待或者遗弃入住老年人以及其他侵犯老年人合法权益行为的；
（三）违反规定暂停服务或者终止的；
（四）未按照国家有关标准和规范提供服务的。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def check_0d894aa28dd8_40 := inBand 300000 3000000
theorem rule_0d894aa28dd8_40 (fen : Nat) :
    check_0d894aa28dd8_40 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_0d894aa28dd8_40 299999, check_0d894aa28dd8_40 300000, check_0d894aa28dd8_40 3000000, check_0d894aa28dd8_40 3000001) =
    (false, true, true, false) := by decide

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文
第十五条　支持推广的农业机械应当符合下列条件：
（一）通过农业机械试验鉴定机构进行的先进性、适用性、安全性和可靠性鉴定；
（二）经试验证明在推广地区具有先进性、适用性和安全性。
全部条件 · 「支持推广的农业机械应当符合下列条件：」
-/
def check_3f7d5215997a_15 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_3f7d5215997a_15 (x1 x2 : Bool) :
    check_3f7d5215997a_15 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_3f7d5215997a_15]
example : (check_3f7d5215997a_15 true true, check_3f7d5215997a_15 true false, check_3f7d5215997a_15 false true) =
    (true, false, false) := by decide

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文
第二十五条　拖拉机、联合收割机投入使用前，其所有人应当持本人身份证明和机具来源证明，向所在地市、县（区）、自治县人民政府农业机械化主管部门申请登记。拖拉机、联合收割机经安全检验合格的，农业机械化主管部门应当在二个工作日内予以登记并核发相应的证书和牌照。
农业机械在道路上发生的交通事故，由公安机关交通管理部门依照道路交通安全法律、法规处理；拖拉机在道路以外通行时发生的事故，公安机关交通管理部门接到报案的，参照道路交通安全法律、法规处理。农业机械事故造成公路及其附属设施损坏的，由交通主管部门依照公路法律、法规处理。
工作日数余量 · 「二个工作日内」
-/
def check_3f7d5215997a_25 := remaining .workday 2
theorem rule_3f7d5215997a_25 (used : Nat) :
    (∃ r : Int, check_3f7d5215997a_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_3f7d5215997a_25 .workday 1, check_3f7d5215997a_25 .workday 2, check_3f7d5215997a_25 .workday 3, check_3f7d5215997a_25 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文
第二十四条　违反本规定，农产品生产企业、农民专业合作社、家庭农场、农业社会化服务组织未按照规定开具承诺达标合格证的，或者销售省重点监管农产品未按照规定提供承诺达标合格证及其他质量合格证明的，由县级以上人民政府农业农村主管部门按照职责给予批评教育，责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。法律法规另有规定的，从其规定。
违反本规定，货主以外的承运人不执行凭承诺达标合格证或者其他质量安全合格证明运输省重点监管农产品的，由县级以上人民政府农业农村主管部门责令改正，处运输费用三倍以下罚款。法律法规另有规定的，从其规定。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_bd1d39290ad4_24 := inBand 10000 100000
theorem rule_bd1d39290ad4_24 (fen : Nat) :
    check_bd1d39290ad4_24 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_bd1d39290ad4_24 9999, check_bd1d39290ad4_24 10000, check_bd1d39290ad4_24 100000, check_bd1d39290ad4_24 100001) =
    (false, true, true, false) := by decide

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文
第二十五条　违反本规定，农产品批发市场、农贸市场等集中交易市场以及经营农产品商场（超市）开办者未对场地及使用器械定期消毒、未在固定摊位悬挂农产品信息标示牌的，由县级以上人民政府商务部门责令改正，处一千元以上五千元以下罚款。
违反本规定，农产品批发市场、农贸市场等集中交易市场以及经营农产品商场（超市）开办者未与进场的农产品销售者签订农产品质量安全协议、未查验进场销售的农产品承诺达标合格证或者其他质量安全合格证明的，由县级以上人民政府市场监督管理部门责令改正，拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_bd1d39290ad4_25 := inBand 100000 500000
theorem rule_bd1d39290ad4_25 (fen : Nat) :
    check_bd1d39290ad4_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_bd1d39290ad4_25 99999, check_bd1d39290ad4_25 100000, check_bd1d39290ad4_25 500000, check_bd1d39290ad4_25 500001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第十条　农作物种质资源保护区和农作物种质资源保护地内禁止下列行为：
（一）非法采集或者采伐农作物种质资源；
（二）狩猎、放牧、开垦、烧荒、采矿等；
（三）倾倒废弃物、排放污水或者有毒有害物质；
（四）引进外来物种；
（五）其他危害农作物种质资源的行为。
禁止行为 · 「农作物种质资源保护区和农作物种质资源保护地内禁止下列行为：」
-/
def check_d9e6a14006ed_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d9e6a14006ed_10 (x1 x2 x3 x4 x5 : Bool) :
    check_d9e6a14006ed_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d9e6a14006ed_10, and_assoc]
example : (check_d9e6a14006ed_10 false false false false false, check_d9e6a14006ed_10 false false false false true, check_d9e6a14006ed_10 true false false false false) =
    (false, true, true) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第十六条　主要农作物品种在推广应用前应当通过国家级或者省级审定，未经审定的，不得发布广告、推广、销售。
通过省级审定的主要农作物品种，由省人民政府农业农村主管部门公告，可以在本行政区域内适宜的生态区域推广。
在本省通过审定的主要农作物品种有下列情形之一的，经省农作物品种审定委员会审核后，应当撤销审定，由省人民政府农业农村主管部门公告，并停止推广、销售：
（一）在使用过程中出现不可克服的严重缺陷的；
（二）种性严重退化或者失去生产利用价值的；
（三）未按要求提供品种标准样品或者标准样品不真实的；
（四）以欺骗、伪造试验数据等不正当方式通过审定的。
任一情形 · 「在本省通过审定的主要农作物品种有下列情形之一的，经省农作物品种审定委员会审核后，应当撤销审定，由省人民政府农业农村主管部门公告，并停止推广、销售：」
-/
def check_d9e6a14006ed_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d9e6a14006ed_16 (x1 x2 x3 x4 : Bool) :
    check_d9e6a14006ed_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d9e6a14006ed_16, and_assoc]
example : (check_d9e6a14006ed_16 false false false false, check_d9e6a14006ed_16 false false false true, check_d9e6a14006ed_16 true false false false) =
    (false, true, true) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第三十三条　从事南繁活动的单位和个人应当向所在地市、县、自治县南繁管理机构进行登记。南繁登记具体办法由省南繁管理机构制定。
南繁单位和个人委托其他单位或者个人代繁代制种子的，应当签订书面委托协议，并自书面委托协议签订之日起三十日内，将书面委托协议向所在地市、县、自治县南繁管理机构备案。
日数余量 · 「自书面委托协议签订之日起三十日内」
-/
def check_d9e6a14006ed_33 := remaining .day 30
theorem rule_d9e6a14006ed_33 (used : Nat) :
    (∃ r : Int, check_d9e6a14006ed_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d9e6a14006ed_33 .day 29, check_d9e6a14006ed_33 .day 30, check_d9e6a14006ed_33 .day 31, check_d9e6a14006ed_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第五十五条　违反本条例第九条第二款规定，擅自移动或者破坏农作物种质资源保护区、种质资源保护地保护设施、保护标志的，由县级以上人民政府农业农村主管部门责令停止违法行为，并可根据不同情节处五百元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第九条第三款规定，擅自占用农作物种质资源保护区、种质资源保护地，未改变土地用途的，由县级以上人民政府农业农村主管部门责令停止违法行为，处五千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任；擅自占用农作物种质资源保护区、种质资源保护地，改变土地用途的，由县级以上人民政府自然资源主管部门按照有关法律、法规规定给予处罚。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_d9e6a14006ed_55 := inBand 50000 500000
theorem rule_d9e6a14006ed_55 (fen : Nat) :
    check_d9e6a14006ed_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_d9e6a14006ed_55 49999, check_d9e6a14006ed_55 50000, check_d9e6a14006ed_55 500000, check_d9e6a14006ed_55 500001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第五十六条　违反本条例第十条规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令停止违法行为，处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任：
（一）在农作物种质资源保护区或者种质资源保护地内狩猎、放牧、开垦、烧荒、采矿的；
（二）向农作物种质资源保护区或者种质资源保护地引进外来物种的；
（三）其他危害农作物种质资源的行为。
违反本条例第十条第三项规定，在农作物种质资源保护区或者种质资源保护地内倾倒废弃物、排放污水或者有毒有害物质的，由县级以上人民政府生态环境主管部门按照有关法律、法规规定给予处罚。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d9e6a14006ed_56 := inBand 100000 1000000
theorem rule_d9e6a14006ed_56 (fen : Nat) :
    check_d9e6a14006ed_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d9e6a14006ed_56 99999, check_d9e6a14006ed_56 100000, check_d9e6a14006ed_56 1000000, check_d9e6a14006ed_56 1000001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第五十七条　违反本条例第十四条规定，从省外或者境外引进农作物种质资源，不按规定进行隔离试种的，由省人民政府农业农村主管部门没收种质资源，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d9e6a14006ed_57 := inBand 1000000 5000000
theorem rule_d9e6a14006ed_57 (fen : Nat) :
    check_d9e6a14006ed_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d9e6a14006ed_57 999999, check_d9e6a14006ed_57 1000000, check_d9e6a14006ed_57 5000000, check_d9e6a14006ed_57 5000001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第五十八条　违反本条例第十七条规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法所得和种子，并处二万元以上二十万元以下罚款：
（一）对通过引种备案但不在适宜种植区域内推广、销售主要农作物品种的；
（二）对已撤销引种备案的农作物品种进行推广、销售的。
任一情形 · 「违反本条例第十七条规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法所得和种子，并处二万元以上二十万元以下罚款：」
-/
def check_d9e6a14006ed_58 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d9e6a14006ed_58 (x1 x2 : Bool) :
    check_d9e6a14006ed_58 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d9e6a14006ed_58]
example : (check_d9e6a14006ed_58 false false, check_d9e6a14006ed_58 false true, check_d9e6a14006ed_58 true false) =
    (false, true, true) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第五十九条　违反本条例第二十条规定，在生产、销售、推广过程中擅自更改经审定、引种备案、登记和认定的品种名称的，由县级以上人民政府农业农村主管部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d9e6a14006ed_59 := inBand 200000 2000000
theorem rule_d9e6a14006ed_59 (fen : Nat) :
    check_d9e6a14006ed_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d9e6a14006ed_59 199999, check_d9e6a14006ed_59 200000, check_d9e6a14006ed_59 2000000, check_d9e6a14006ed_59 2000001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第六十条　违反本条例第二十三条规定，受委托生产、代销种子的单位或者个人，超出委托协议范围生产、代销种子的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得和种子；违法生产经营的货值金额不足一万元的，并处三千元以上三万元以下罚款；货值金额一万元以上的，并处货值金额三倍以上五倍以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_d9e6a14006ed_60 := inBand 300000 3000000
theorem rule_d9e6a14006ed_60 (fen : Nat) :
    check_d9e6a14006ed_60 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_d9e6a14006ed_60 299999, check_d9e6a14006ed_60 300000, check_d9e6a14006ed_60 3000000, check_d9e6a14006ed_60 3000001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第六十一条　违反本条例第二十五条规定，有下列行为之一的，由省人民政府农业农村主管部门责令停止违法行为，没收违法生产或者加工的产品及违法所得；没有违法所得或者违法所得不足十万元的，并处十万元以上二十万元以下罚款；违法所得十万元以上的，并处违法所得二倍以上五倍以下罚款：
（一）种植、生产、加工或者经营未经批准的转基因农作物的；
（二）为种植者提供未经批准的转基因农作物种子的。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_d9e6a14006ed_61 := inBand 10000000 20000000
theorem rule_d9e6a14006ed_61 (fen : Nat) :
    check_d9e6a14006ed_61 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_d9e6a14006ed_61 9999999, check_d9e6a14006ed_61 10000000, check_d9e6a14006ed_61 20000000, check_d9e6a14006ed_61 20000001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第六十二条　违反本条例第二十六条规定，种子生产经营者未按规定保存生产经营的种子样品的，由县级以上人民政府农业农村主管部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d9e6a14006ed_62 := inBand 200000 2000000
theorem rule_d9e6a14006ed_62 (fen : Nat) :
    check_d9e6a14006ed_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d9e6a14006ed_62 199999, check_d9e6a14006ed_62 200000, check_d9e6a14006ed_62 2000000, check_d9e6a14006ed_62 2000001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第六十三条　违反本条例第三十三条第一款规定，在本省从事南繁活动不按规定办理南繁登记的，由南繁管理机构责令改正，处一万元以上五万元以下罚款，两年内不得在本省从事南繁活动。
违反本条例第三十三条第二款规定，南繁单位和个人未将代繁代制种子的书面委托协议进行备案的，由南繁管理机构责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d9e6a14006ed_63 := inBand 1000000 5000000
theorem rule_d9e6a14006ed_63 (fen : Nat) :
    check_d9e6a14006ed_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d9e6a14006ed_63 999999, check_d9e6a14006ed_63 1000000, check_d9e6a14006ed_63 5000000, check_d9e6a14006ed_63 5000001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第六十四条　违反本条例第三十四条、第五十一条规定，从事转基因农作物种子研究与试验不向省人民政府农业农村主管部门或者省南繁管理机构备案的，由省人民政府农业农村主管部门或者省南繁管理机构责令停止研究与试验，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d9e6a14006ed_64 := inBand 1000000 5000000
theorem rule_d9e6a14006ed_64 (fen : Nat) :
    check_d9e6a14006ed_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d9e6a14006ed_64 999999, check_d9e6a14006ed_64 1000000, check_d9e6a14006ed_64 5000000, check_d9e6a14006ed_64 5000001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第六十五条　违反本条例第三十六条规定，有下列行为之一的，由南繁管理机构责令改正，处十万元以上二十万元以下罚款，五年内不得在本省从事南繁活动：
（一）携带列入农业植物检疫性有害生物名单的种子进入南繁基地的；
（二）在南繁基地内进行检疫性病、虫接种和其他可能危及南繁基地农业生产安全的试验研究的；
（三）从省外或者境外引进可能潜伏有危险性病、虫、杂草及其他有害生物的种子，未进行隔离试种的。
任一情形 · 「违反本条例第三十六条规定，有下列行为之一的，由南繁管理机构责令改正，处十万元以上二十万元以下罚款，五年内不得在本省从事南繁活动：」
-/
def check_d9e6a14006ed_65 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d9e6a14006ed_65 (x1 x2 x3 : Bool) :
    check_d9e6a14006ed_65 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d9e6a14006ed_65, and_assoc]
example : (check_d9e6a14006ed_65 false false false, check_d9e6a14006ed_65 false false true, check_d9e6a14006ed_65 true false false) =
    (false, true, true) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第六十七条　违反本条例第四十八条、第四十九条规定，有下列情形之一的，由县级以上人民政府农业农村主管部门责令改正，处一万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款：
（一）引进种子或者种质资源，未按规定进行产地检疫的；
（二）调运、推广或者销售所繁育的农作物种子，未向所在地植物检疫机构申请检疫的；
（三）农业科研单位和院校试验、示范、推广的农作物种子未经检疫，进行区域性试验、示范、推广的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d9e6a14006ed_67 := inBand 1000000 10000000
theorem rule_d9e6a14006ed_67 (fen : Nat) :
    check_d9e6a14006ed_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d9e6a14006ed_67 999999, check_d9e6a14006ed_67 1000000, check_d9e6a14006ed_67 10000000, check_d9e6a14006ed_67 10000001) =
    (false, true, true, false) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文
第六十九条　本条例自2018年11月1日起施行。
施行日 · 「本条例自2018年11月1日起施行。」
-/
def check_d9e6a14006ed_69 := reached 20181101
theorem rule_d9e6a14006ed_69 (d : Nat) (h : check_d9e6a14006ed_69 d) (later : Nat) (le : d ≤ later) :
    check_d9e6a14006ed_69 later := reached_later h le
example : ¬ check_d9e6a14006ed_69 20181031 ∧ check_d9e6a14006ed_69 20181101 := by
  unfold check_d9e6a14006ed_69 reached
  decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文
第六十四条　地方性法规和自治条例、单行条例应当在公布后的三十日内依照下列规定报有关机关备案：
（一）省级地方性法规由省人大常委会报全国人民代表大会常务委员会和国务院备案。海南经济特区法规、海南自由贸易港法规对法律或者行政法规作变通规定的，报送备案时应当说明变通的情况；
（二）设区的市的地方性法规由省人大常委会报全国人民代表大会常务委员会和国务院备案；
（三）自治条例、单行条例由省人大常委会报全国人民代表大会常务委员会和国务院备案。自治条例、单行条例对法律、行政法规或者省级地方性法规作变通规定的，报送备案时应当说明变通的情况。
设区的市的地方性法规和自治条例、单行条例，应当自公布之日起十日内，将有关备案材料送省人大常委会法制工作机构。
日数余量 · 「三十日内」
-/
def check_f96c7ddec92d_64 := remaining .day 30
theorem rule_f96c7ddec92d_64 (used : Nat) :
    (∃ r : Int, check_f96c7ddec92d_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f96c7ddec92d_64 .day 29, check_f96c7ddec92d_64 .day 30, check_f96c7ddec92d_64 .day 31, check_f96c7ddec92d_64 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文
第六十九条　有下列情形之一的，制定机关应当根据维护法制统一的原则和改革发展的需要组织进行法规清理：
（一）全国人民代表大会常务委员会、国务院或者法律、行政法规要求进行清理的；
（二）国家制定、修改或者废止法律、行政法规，需要对法规进行清理的；
（三）法规不适应经济社会发展需要的；
（四）其他需要进行清理的情形。
任一情形 · 「有下列情形之一的，制定机关应当根据维护法制统一的原则和改革发展的需要组织进行法规清理：」
-/
def check_f96c7ddec92d_69 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f96c7ddec92d_69 (x1 x2 x3 x4 : Bool) :
    check_f96c7ddec92d_69 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f96c7ddec92d_69, and_assoc]
example : (check_f96c7ddec92d_69 false false false false, check_f96c7ddec92d_69 false false false true, check_f96c7ddec92d_69 true false false false) =
    (false, true, true) := by decide

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文
第十三条　劳动保障行政部门实施劳动保障监察，有权采取下列措施：
（一）进入用人单位的劳动场所进行检查、调查；
（二）就调查、检查事项询问有关人员，必要时可以发出调查询问书；
（三）以记录、录音、录像、照相、复制等方式收集与监察事项相关的情况和资料；
（四）对事实清楚、证据确凿的违反劳动保障法律、法规的行为，当场予以纠正；
（五）在证据可能被转移、隐匿、伪造、变造、灭失或者事后难以取得的情况下，经劳动保障行政部门负责人批准，可以先行登记保存或者封存；
（六）委托专业机构对监察事项或者专业性问题进行审计或者鉴定；
（七）依法申请人民法院强制执行或者采取财产保全措施；
（八）建议有关行政主管部门、单位依法吊销相关责任单位或者人员的营业执照、执业资格或者责令责任单位停业整顿等；
（九）法律、法规规定可以采取的其他措施。
劳动保障行政部门采取前款第五项措施的，应当在七日内依法作出处理决定，期限届满后应当解除证据登记保存或者封存措施。
劳动保障行政部门实施检查、调查时，被检查的单位和个人不得拒绝、阻挠调查人员进入劳动场所，应当如实陈述和提供相关资料，并在调查笔录上签名或者盖章；拒绝签名或者盖章的，由调查人员注明拒签事由。
日数余量 · 「七日内」
-/
def check_5222498be841_13 := remaining .day 7
theorem rule_5222498be841_13 (used : Nat) :
    (∃ r : Int, check_5222498be841_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5222498be841_13 .day 6, check_5222498be841_13 .day 7, check_5222498be841_13 .day 8, check_5222498be841_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文
第十四条　劳动保障行政部门应当自接到举报、投诉之日起五个工作日内作出是否受理的决定，并答复署名举报人、投诉人。
对符合下列条件的举报、投诉，劳动保障行政部门应当受理，并于受理之日立案查处：
（一）有明确的被举报、投诉用人单位；
（二）有具体的违反劳动保障法律、法规或者规章的事实；
（三）属于劳动保障监察的事项；
（四）属于接受举报、投诉的劳动保障行政部门管辖的。
劳动保障行政部门对投诉人存在投诉事实不清或者提供基本信息不全的，应当一次性告知投诉人补正投诉信息；对属于劳动争议纠纷的举报、投诉，应当告知举报、投诉人可以依法申请调解、仲裁或者提起诉讼；对不属于本部门管辖的举报、投诉，应当告知举报、投诉人向有处理权的机关反映。
劳动保障监察的举报投诉具体办法由省人民政府劳动保障行政部门负责制定。
工作日数余量 · 「自接到举报、投诉之日起五个工作日内」
-/
def check_5222498be841_14 := remaining .workday 5
theorem rule_5222498be841_14 (used : Nat) :
    (∃ r : Int, check_5222498be841_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5222498be841_14 .workday 4, check_5222498be841_14 .workday 5, check_5222498be841_14 .workday 6, check_5222498be841_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文
第十七条　劳动保障行政部门调查劳动保障违法案件期间有下列情形之一的，经劳动保障行政部门负责人批准，中止案件调查：
（一）涉及法律、法规适用问题需要有关机关作出解释或者确认的；
（二）认定主要事实依法需要有关部门提供处理结果为依据，而有关部门未提供的；
（三）因不可抗力无法调查取证的；
（四）投诉人不能提供合法有效的证据，而被调查人逃匿不能取得相关证据的；
（五）被调查的用人单位或者组织因撤销、解散、宣告破产等，暂未确定权利义务承受人的；
（六）案件所涉及材料需要进行鉴定的；
（七）其他依法应当中止调查的情形。
中止调查的情形消除后，应当恢复调查，办案期限自恢复之日起连续计算。
中止调查或者恢复调查案件，应当自决定之日起五个工作日内告知有关单位和人员。
工作日数余量 · 「自决定之日起五个工作日内」
-/
def check_5222498be841_17 := remaining .workday 5
theorem rule_5222498be841_17 (used : Nat) :
    (∃ r : Int, check_5222498be841_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5222498be841_17 .workday 4, check_5222498be841_17 .workday 5, check_5222498be841_17 .workday 6, check_5222498be841_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文
第十九条　有下列情形之一的，劳动保障行政部门可以结案：
（一）符合本规定第十八条规定，决定撤销案件的；
（二）已履行行政处罚或者行政处理决定的；
（三）申请强制执行，人民法院已受理或者终结执行的；
（四）自愿撤回投诉申请、投诉人死亡并无继承人且不需要继续调查处理的；
（五）法律、法规规定可以结案的其他情形。
任一情形 · 「有下列情形之一的，劳动保障行政部门可以结案：」
-/
def check_5222498be841_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5222498be841_19 (x1 x2 x3 x4 x5 : Bool) :
    check_5222498be841_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5222498be841_19, and_assoc]
example : (check_5222498be841_19 false false false false false, check_5222498be841_19 false false false false true, check_5222498be841_19 true false false false false) =
    (false, true, true) := by decide

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文
第二十九条　本规定自2023年6月1日起施行。
施行日 · 「本规定自2023年6月1日起施行。」
-/
def check_5222498be841_29 := reached 20230601
theorem rule_5222498be841_29 (d : Nat) (h : check_5222498be841_29 d) (later : Nat) (le : d ≤ later) :
    check_5222498be841_29 later := reached_later h le
example : ¬ check_5222498be841_29 20230531 ∧ check_5222498be841_29 20230601 := by
  unfold check_5222498be841_29 reached
  decide

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文
第二十二条　挪用、侵占或者贪污受赠款物，构成犯罪的，依法追究刑事责任；情节轻微，尚未构成犯罪的，由县级以上人民政府有关部门责令退还，并处以3000元以上3万元以下的罚款，并对直接责任人员依据有关规定处理。
罚款区间 · 「3000元以上3万元以下的罚款」
-/
def check_cd9f468901c0_22 := inBand 300000 3000000
theorem rule_cd9f468901c0_22 (fen : Nat) :
    check_cd9f468901c0_22 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_cd9f468901c0_22 299999, check_cd9f468901c0_22 300000, check_cd9f468901c0_22 3000000, check_cd9f468901c0_22 3000001) =
    (false, true, true, false) := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文
第二十九条　违反本规定第七条第一款，向南渡江超标准排放污染物或者超过重点污染物排放总量控制指标排放污染物的，由县级以上人民政府生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_85a1932dad39_29 := inBand 10000000 100000000
theorem rule_85a1932dad39_29 (fen : Nat) :
    check_85a1932dad39_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_85a1932dad39_29 9999999, check_85a1932dad39_29 10000000, check_85a1932dad39_29 100000000, check_85a1932dad39_29 100000001) =
    (false, true, true, false) := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文
第三十一条　违反本规定第十三条第一款，在禁止建设规模化畜禽养殖场的区域内建设规模化畜禽养殖场的，由县级以上人民政府责令其限期搬迁或者关闭，拆除相关设施，并由县级以上人民政府生态环境主管部门处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_85a1932dad39_31 := inBand 1000000 5000000
theorem rule_85a1932dad39_31 (fen : Nat) :
    check_85a1932dad39_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_85a1932dad39_31 999999, check_85a1932dad39_31 1000000, check_85a1932dad39_31 5000000, check_85a1932dad39_31 5000001) =
    (false, true, true, false) := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文
第三十二条　 违反本规定第十六条第一款，在南渡江的干流、支流投放饲料、使用药物从事渔业养殖，造成水污染的，由县级以上人民政府农业农村主管部门责令限期改正，并处一千元以上一万元以下的罚款。
违反本规定第十六条第二款，在南渡江的干流、支流及水库、湖泊等其他水体内炸鱼、毒鱼、电鱼的，由县级以上人民政府农业农村主管部门没收渔获物和违法所得，处五百元以上五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_85a1932dad39_32 := inBand 100000 1000000
theorem rule_85a1932dad39_32 (fen : Nat) :
    check_85a1932dad39_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_85a1932dad39_32 99999, check_85a1932dad39_32 100000, check_85a1932dad39_32 1000000, check_85a1932dad39_32 1000001) =
    (false, true, true, false) := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文
第三十三条　违反本规定第十九条第一款，未按照规定设置排污口的，由县级以上人民政府生态环境主管部门责令限期拆除，处二万元以上十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处十万元以上五十万元以下的罚款；情节严重的，可以责令停产整治。
违反本规定第十九条第二款，未按照规定对所排放的水污染物自行监测，或者未保存原始监测记录，或者未按照规定安装水污染物排放自动监测设备，或者未按照规定与生态环境主管部门的监控设备联网，或者未保证监测设备正常运行的，由县级以上人民政府生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_85a1932dad39_33 := inBand 2000000 10000000
theorem rule_85a1932dad39_33 (fen : Nat) :
    check_85a1932dad39_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_85a1932dad39_33 1999999, check_85a1932dad39_33 2000000, check_85a1932dad39_33 10000000, check_85a1932dad39_33 10000001) =
    (false, true, true, false) := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文
第三十五条　违反本规定第二十三条，在南渡江的河道管理范围内建设妨碍行洪的建筑物、构筑物，或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动的，由县级以上人民政府水行政主管部门依据职权，责令停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_85a1932dad39_35 := inBand 1000000 10000000
theorem rule_85a1932dad39_35 (fen : Nat) :
    check_85a1932dad39_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_85a1932dad39_35 999999, check_85a1932dad39_35 1000000, check_85a1932dad39_35 10000000, check_85a1932dad39_35 10000001) =
    (false, true, true, false) := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文
第三十七条　 违反本规定第二十六条第一款，未经批准占用、征用流域内生态公益林地，或者变更生态公益林地用途的，由县级以上人民政府林业主管部门责令限期恢复原状；按照非法改变用途林地面积，对个人处每平方米十元以上三十元以下的罚款，对单位处每平方米五十元以上一百五十元以下的罚款。
罚款区间 · 「十元以上三十元以下的罚款」
-/
def check_85a1932dad39_37 := inBand 1000 3000
theorem rule_85a1932dad39_37 (fen : Nat) :
    check_85a1932dad39_37 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_85a1932dad39_37 999, check_85a1932dad39_37 1000, check_85a1932dad39_37 3000, check_85a1932dad39_37 3001) =
    (false, true, true, false) := by decide

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文
第十二条　不设区的市、市辖区、县、自治县、乡、镇的人民代表大会代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照本实施细则的规定重新确定。
依照前款规定重新确定代表名额的，省人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_0c99e12c1a6d_12 := remaining .day 30
theorem rule_0c99e12c1a6d_12 (used : Nat) :
    (∃ r : Int, check_0c99e12c1a6d_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c99e12c1a6d_12 .day 29, check_0c99e12c1a6d_12 .day 30, check_0c99e12c1a6d_12 .day 31, check_0c99e12c1a6d_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文
第十三条　驻外机构或者驻外人员的派出单位应当制定反间谍安全防范工作方案，落实情况通报、安全巡查、突发事件应急处置等反间谍安全防范措施。国家安全机关应当依法给予指导。
驻外人员有下列情形之一的，派出单位应当立即向国家安全机关报告，及时采取补救措施，并配合国家安全机关依法查处：
（一）被境外机构、组织或者个人策动、引诱、胁迫、收买；
（二）为境外窃取、刺探、收买、非法提供国家秘密、情报以及其他关系国家安全和利益的文件、资料、物品、数据；
（三）参加间谍组织、敌对组织、邪教组织、暴恐组织；
（四）在境外擅离职守、滞留不归；
（五）其他涉嫌间谍行为的情形。
任一情形 · 「驻外人员有下列情形之一的，派出单位应当立即向国家安全机关报告，及时采取补救措施，并配合国家安全机关依法查处：」
-/
def check_6023e6f6b01e_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6023e6f6b01e_13 (x1 x2 x3 x4 x5 : Bool) :
    check_6023e6f6b01e_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6023e6f6b01e_13, and_assoc]
example : (check_6023e6f6b01e_13 false false false false false, check_6023e6f6b01e_13 false false false false true, check_6023e6f6b01e_13 true false false false false) =
    (false, true, true) := by decide

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文
第二十六条　国家机关、人民团体、企业事业组织和其他社会组织未依法履行反间谍安全防范义务的，国家安全机关可以责令限期改正；未按照要求改正的，国家安全机关可以约谈相关负责人，必要时可以将约谈情况通报该单位上级主管部门；产生危害后果或者不良影响的，国家安全机关可以予以警告、通报批评；情节严重的，对负有责任的领导人员和直接责任人员，由有关部门依法予以处分。
有下列情形之一的，国家安全机关可以对负有责任的领导人员和直接责任人员向有关部门依法提出处分建议：
（一）因不履行或者不正确履行反间谍安全防范义务，致使本单位发生间谍、叛逃、窃密、泄密等危害国家安全案件、事件；
（二）因拒不改正或者未按照要求改正，导致重大隐患仍然存在；
（三）阻挠、干扰、拒不配合开展反间谍安全防范工作；
（四）拒不接受约谈；
（五）其他严重妨碍反间谍安全防范工作的情形。
任一情形 · 「有下列情形之一的，国家安全机关可以对负有责任的领导人员和直接责任人员向有关部门依法提出处分建议：」
-/
def check_6023e6f6b01e_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6023e6f6b01e_26 (x1 x2 x3 x4 x5 : Bool) :
    check_6023e6f6b01e_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6023e6f6b01e_26, and_assoc]
example : (check_6023e6f6b01e_26 false false false false false, check_6023e6f6b01e_26 false false false false true, check_6023e6f6b01e_26 true false false false false) =
    (false, true, true) := by decide

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文
第三十条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_6023e6f6b01e_30 := reached 20250701
theorem rule_6023e6f6b01e_30 (d : Nat) (h : check_6023e6f6b01e_30 d) (later : Nat) (le : d ≤ later) :
    check_6023e6f6b01e_30 later := reached_later h le
example : ¬ check_6023e6f6b01e_30 20250630 ∧ check_6023e6f6b01e_30 20250701 := by
  unfold check_6023e6f6b01e_30 reached
  decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第十五条　古树名木保护实行养护责任制，市、县、自治县古树名木主管部门应当按照下列规定确定古树名木的日常养护责任人：
（一）生长在部队、机关、团体、企业事业单位、文物保护单位、农场、林场、茶场、宗教活动场所等范围内的古树名木，由所在单位负责养护；
（二）生长在铁路、公路、江河堤坝和水库湖渠用地范围内的古树名木，分别由铁路、公路和水利工程管理单位负责养护；
（三）生长在自然保护区、风景名胜区、森林公园、地质公园、湿地公园范围内的古树名木，由其管理机构负责养护；
（四）生长在城市街巷、绿地、公园以及其他公共设施用地范围内的古树名木，由城市园林绿化管理单位负责养护；
（五）生长在城镇居住区内的古树名木，实行物业管理的，由物业服务企业负责养护；未实行物业管理的，由乡镇人民政府或者街道办事处负责养护；
（六）生长在乡镇街道、绿地范围内的古树名木，由乡镇人民政府负责养护；
（七）生长在承包土地上的古树名木，由该承包人负责养护；
（八）生长在第（七）项规定范围以外农村土地范围内的古树名木，由该村民委员会或者村民小组负责养护；
（九）生长在第（一）项至第（八）项规定范围以外的古树名木，由市、县、自治县古树名木主管部门负责养护。
个人所有的古树名木，由个人负责养护。
有关单位和个人对确定的养护责任有异议的，可以申请市、县、自治县古树名木主管部门复核。古树名木主管部门应当自收到申请之日起10个工作日内作出决定。
工作日数余量 · 「自收到申请之日起10个工作日内」
-/
def check_615757c8efba_15 := remaining .workday 10
theorem rule_615757c8efba_15 (used : Nat) :
    (∃ r : Int, check_615757c8efba_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_615757c8efba_15 .workday 9, check_615757c8efba_15 .workday 10, check_615757c8efba_15 .workday 11, check_615757c8efba_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第二十三条　有下列情形之一的，可以采取移植古树名木的措施：
（一）生长环境已不适宜古树名木继续生长，可能导致古树名木死亡的；
（二）省级以上重点工程项目或者大型基础设施建设项目无法避让的；
（三）科学研究等特殊需要的。
任一情形 · 「有下列情形之一的，可以采取移植古树名木的措施：」
-/
def check_615757c8efba_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_615757c8efba_23 (x1 x2 x3 : Bool) :
    check_615757c8efba_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_615757c8efba_23, and_assoc]
example : (check_615757c8efba_23 false false false, check_615757c8efba_23 false false true, check_615757c8efba_23 true false false) =
    (false, true, true) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第二十五条　市、县、自治县古树名木主管部门应当明确申请移植古树名木必须提交的申请书、移植方案、建设项目批准书或者可行性研究报告等相关材料。
市、县、自治县古树名木主管部门应当自受理古树名木移植申请之日起20个工作日内，就移植方案的可行性组织召开专家论证会或者听证会，对符合移植条件的，按照第二十四条的规定报请批准；对不符合移植条件的，应当书面告知申请人并说明理由。
市、县、自治县古树名木主管部门在提出初审意见前，应当将移植原因在移植现场公示，接受公众监督。
工作日数余量 · 「自治县古树名木主管部门应当自受理古树名木移植申请之日起20个工作日内」
-/
def check_615757c8efba_25 := remaining .workday 20
theorem rule_615757c8efba_25 (used : Nat) :
    (∃ r : Int, check_615757c8efba_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_615757c8efba_25 .workday 19, check_615757c8efba_25 .workday 20, check_615757c8efba_25 .workday 21, check_615757c8efba_25 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第二十七条　古树名木死亡的，日常养护责任人应当及时报告市、县、自治县古树名木主管部门。市、县、自治县古树名木主管部门应当自接到报告之日起10个工作日内组织专业技术人员进行确认，查明原因和责任后注销档案，并报省人民政府绿化委员会备案。
单位和个人不得擅自处理未经古树名木主管部门确认死亡的古树名木。
工作日数余量 · 「自治县古树名木主管部门应当自接到报告之日起10个工作日内」
-/
def check_615757c8efba_27 := remaining .workday 10
theorem rule_615757c8efba_27 (used : Nat) :
    (∃ r : Int, check_615757c8efba_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_615757c8efba_27 .workday 9, check_615757c8efba_27 .workday 10, check_615757c8efba_27 .workday 11, check_615757c8efba_27 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第三十条　违反本规定第十三条第三款，擅自移动或者损毁古树名木保护牌及保护设施的，由县级以上古树名木主管部门责令停止侵害、恢复原状，处500元以上1000元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def check_615757c8efba_30 := inBand 50000 100000
theorem rule_615757c8efba_30 (fen : Nat) :
    check_615757c8efba_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_615757c8efba_30 49999, check_615757c8efba_30 50000, check_615757c8efba_30 100000, check_615757c8efba_30 100001) =
    (false, true, true, false) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第三十一条　违反本规定第十七条第一款，日常养护责任人未按规定进行养护，致使古树名木损伤的，由县级以上古树名木主管部门责令改正并采取相应的救治措施；拒不采取救治措施的，处以1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_615757c8efba_31 := inBand 100000 500000
theorem rule_615757c8efba_31 (fen : Nat) :
    check_615757c8efba_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_615757c8efba_31 99999, check_615757c8efba_31 100000, check_615757c8efba_31 500000, check_615757c8efba_31 500001) =
    (false, true, true, false) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第三十三条　违反本规定第二十一条第（一）、（二）项的，由县级以上古树名木主管部门责令停止违法行为，没收违法砍伐或者移植的古树名木和违法所得，按照下列规定处以罚款；造成损失的，依法承担赔偿责任：
（一）砍伐名木或者一级保护古树的，每株处20万元以上40万元以下的罚款；砍伐二级保护古树的，每株处10万元以上20万元以下的罚款；
（二）擅自移植名木或者一级保护古树的，每株处10万元以上20万元以下的罚款；造成古树名木死亡的，每株处20万元以上40万元以下的罚款。擅自移植二级保护古树的，每株处5万元以上10万元以下的罚款；造成古树死亡的，每株处10万元以上20万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_615757c8efba_33 := inBand 5000000 10000000
theorem rule_615757c8efba_33 (fen : Nat) :
    check_615757c8efba_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_615757c8efba_33 4999999, check_615757c8efba_33 5000000, check_615757c8efba_33 10000000, check_615757c8efba_33 10000001) =
    (false, true, true, false) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第三十四条　违反本规定第二十一条第（三）项至第（五）项的，由县级以上古树名木主管部门给予警告，责令停止侵害、限期恢复原状，根据情节按照下列规定处以罚款；造成损失的，依法承担赔偿责任：
（一）剥损树皮、掘根的，处5000元以上5万元以下的罚款；
（二）在古树名木树冠垂直投影向外五米范围内修建建筑物或者构筑物的，处2000元以上2万元以下的罚款；
（三）在古树名木树冠垂直投影向外五米范围内敷设管线、架设电线、硬化地面、挖坑取土、淹渍或者封死地面、使用明火、倾倒废渣废水等有害物质的，处500元以上5000元以下的罚款；
（四）刻画钉钉、缠绕绳索铁丝、攀树折枝，使用树干作支撑物或者悬挂物体的，处500元以上1000元以下的罚款。
违反本规定第二十一条第（三）项至第（六）项，造成古树名木死亡的，按照本规定第三十三条第一款第（一）项的规定进行处罚。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def check_615757c8efba_34 := inBand 500000 5000000
theorem rule_615757c8efba_34 (fen : Nat) :
    check_615757c8efba_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_615757c8efba_34 499999, check_615757c8efba_34 500000, check_615757c8efba_34 5000000, check_615757c8efba_34 5000001) =
    (false, true, true, false) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第三十五条　违反本规定第二十二条第二款，建设单位未采取避让和保护措施的，由县级以上古树名木主管部门责令其限期改正，处1万元以上3万元以下的罚款；造成古树名木死亡的，按照本规定第三十三条第一款第（一）项的规定进行处罚。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_615757c8efba_35 := inBand 1000000 3000000
theorem rule_615757c8efba_35 (fen : Nat) :
    check_615757c8efba_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_615757c8efba_35 999999, check_615757c8efba_35 1000000, check_615757c8efba_35 3000000, check_615757c8efba_35 3000001) =
    (false, true, true, false) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文
第三十六条　违反本规定第二十七条，古树名木死亡未经市、县、自治县古树名木主管部门确认、注销而擅自处理的，没收其违法所得，并处违法所得3倍以上5倍以下的罚款；没有违法所得的，每株处2000元以上1万元以下的罚款。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def check_615757c8efba_36 := inBand 200000 1000000
theorem rule_615757c8efba_36 (fen : Nat) :
    check_615757c8efba_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_615757c8efba_36 199999, check_615757c8efba_36 200000, check_615757c8efba_36 1000000, check_615757c8efba_36 1000001) =
    (false, true, true, false) := by decide

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文
第十一条　信访工作人员有下列行为之一者，各级人大常委会可以给予批评教育、行政处分，构成犯罪的，依法追究刑事责任：
(一)对来信不及时阅办、对应当接访而拒不接访的；
(二)对有理有据的申诉、控告案件推诿、拖延或者拒不办理的；
(三)对交办的信访件拖延不办，又不说明理由的；
(四)将附有上级单位或者领导批示的信件转给当事人的；
(五)将控告、检举材料转交被控告、被检举人的；
(六)丢失、隐匿或者擅自销毁信访材料的；
(七)受贿索贿、徇私枉法、打击报复当事人的；
(八)利用职权引诱、恐吓、胁迫当事人的；
(九)其他违法违纪行为。
任一情形 · 「信访工作人员有下列行为之一者，各级人大常委会可以给予批评教育、行政处分，构成犯罪的，依法追究刑事责任：」
-/
def check_c556b32112ac_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c556b32112ac_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c556b32112ac_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c556b32112ac_11, and_assoc]
example : (check_c556b32112ac_11 false false false false false false false false false, check_c556b32112ac_11 false false false false false false false false true, check_c556b32112ac_11 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文
第十二条　来信来访人员中有下列行为之一者，各级人大常委会可以责成有关部门给予批评教育、行政处分、收容遣送、治安处罚或者劳动教养，构成犯罪的，依法追究刑事责任：
(一)不听劝告、妨碍地方国家机关工作人员执行公务的；
(二)聚众闹事，影响地方国家机关正常工作秩序，冲击人民代表大会及其常务委员会的；
(三)侮辱、威胁、伤害信访工作人员的；
(四)捏造事实诬告他人的；
(五)其他违法违纪行为的。
任一情形 · 「来信来访人员中有下列行为之一者，各级人大常委会可以责成有关部门给予批评教育、行政处分、收容遣送、治安处罚或者劳动教养，构成犯罪的，依法追究刑事责任：」
-/
def check_c556b32112ac_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c556b32112ac_12 (x1 x2 x3 x4 x5 : Bool) :
    check_c556b32112ac_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c556b32112ac_12, and_assoc]
example : (check_c556b32112ac_12 false false false false false, check_c556b32112ac_12 false false false false true, check_c556b32112ac_12 true false false false false) =
    (false, true, true) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文
第十三条　法制工作机构应当自收到备案材料之日起七日内进行形式审查，对符合法定范围和程序、备案材料齐全、符合格式标准和要求的，予以登记并通过海南省人大常委会规范性文件备案审查信息平台发送电子回执；对不符合法定范围和程序、备案材料不齐全或者不符合格式标准和要求的，以电子指令形式予以退回并说明理由。
因备案材料不齐全或者不符合格式标准和要求被退回的，制定机关应当自收到电子指令之日起十日内按照要求补充报送备案材料或者重新报送备案。
日数余量 · 「自收到备案材料之日起七日内」
-/
def check_df5c3177541b_13 := remaining .day 7
theorem rule_df5c3177541b_13 (used : Nat) :
    (∃ r : Int, check_df5c3177541b_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_df5c3177541b_13 .day 6, check_df5c3177541b_13 .day 7, check_df5c3177541b_13 .day 8, check_df5c3177541b_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文
第十八条　审查要求、审查建议应当写明要求或者建议审查的规范性文件名称、审查的事项和理由、审查要求或者审查建议提起人的基本信息等内容，并附上规范性文件文本。
法制工作机构负责接收、登记审查要求和审查建议，对审查要求、审查建议的内容不完整的，应当自收到审查要求、审查建议之日起五个工作日内告知审查要求、审查建议提起人予以补充完整；对不属于规范性文件的，告知审查要求、审查建议提起人不予登记。
工作日数余量 · 「自收到审查要求、审查建议之日起五个工作日内」
-/
def check_df5c3177541b_18 := remaining .workday 5
theorem rule_df5c3177541b_18 (used : Nat) :
    (∃ r : Int, check_df5c3177541b_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_df5c3177541b_18 .workday 4, check_df5c3177541b_18 .workday 5, check_df5c3177541b_18 .workday 6, check_df5c3177541b_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文
第二十一条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前对建议审查的同一事项进行过审查，已有审查结论；
（三）建议审查的规范性文件相关规定已经修改或者废止；
（四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划的；
（五）其他不需启动审查程序的情形。
法制工作机构应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。
日数余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def check_df5c3177541b_21 := remaining .day 10
theorem rule_df5c3177541b_21 (used : Nat) :
    (∃ r : Int, check_df5c3177541b_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_df5c3177541b_21 .day 9, check_df5c3177541b_21 .day 10, check_df5c3177541b_21 .day 11, check_df5c3177541b_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文
第二十九条　对规范性文件进行审查，发现规范性文件存在不合法问题，有下列情形之一的，应当提出审查意见：
（一）违反上位法规定；
（二）超越法定权限，减损公民、法人和其他组织权利、增加其义务，或者违法设定国家机关的权力与责任；
（三）违法设定行政许可、行政处罚、行政强制、行政收费，或者对法律、法规设定的行政许可、行政处罚、行政强制、行政收费违法作出调整和改变；
（四）违反授权决定，超出授权范围；
（五）违反法定程序；
（六）其他违反法律、法规的情形。
任一情形 · 「对规范性文件进行审查，发现规范性文件存在不合法问题，有下列情形之一的，应当提出审查意见：」
-/
def check_df5c3177541b_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_df5c3177541b_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_df5c3177541b_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_df5c3177541b_29, and_assoc]
example : (check_df5c3177541b_29 false false false false false false, check_df5c3177541b_29 false false false false false true, check_df5c3177541b_29 true false false false false false) =
    (false, true, true) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文
第三十条　对规范性文件进行审查，发现规范性文件存在明显不适当问题，有下列情形之一的，应当提出审查意见：
（一）明显违背社会主义核心价值观和公序良俗；
（二）对公民、法人或者其他组织的权利和义务的规定明显不合理；
（三）采取的措施与其目的不符合比例原则；
（四）同一层级的规范性文件之间对同一事项的规定不一致，严重影响规范性文件的适用；
（五）因现实情况发生重大变化而不宜继续施行；
（六）其他明显不适当的情形。
任一情形 · 「对规范性文件进行审查，发现规范性文件存在明显不适当问题，有下列情形之一的，应当提出审查意见：」
-/
def check_df5c3177541b_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_df5c3177541b_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_df5c3177541b_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_df5c3177541b_30, and_assoc]
example : (check_df5c3177541b_30 false false false false false false, check_df5c3177541b_30 false false false false false true, check_df5c3177541b_30 true false false false false false) =
    (false, true, true) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文
第三十七条　经人大常委会会议审议，认为规范性文件存在本条例第三章第二节所列情形之一，予以撤销的，人大常委会作出的撤销决定，应当向社会公布；人大常委会要求撤销或者修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向人大常委会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
日数余量 · 「三十日内」
-/
def check_df5c3177541b_37 := remaining .day 30
theorem rule_df5c3177541b_37 (used : Nat) :
    (∃ r : Int, check_df5c3177541b_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_df5c3177541b_37 .day 29, check_df5c3177541b_37 .day 30, check_df5c3177541b_37 .day 31, check_df5c3177541b_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文
第三十九条　法制工作机构在规范性文件审查结束后的三十日内，应当将审查情况向提出审查要求的国家机关或者提出审查建议的有关机关、组织和公民反馈，并可以适当方式向社会公开。
日数余量 · 「三十日内」
-/
def check_df5c3177541b_39 := remaining .day 30
theorem rule_df5c3177541b_39 (used : Nat) :
    (∃ r : Int, check_df5c3177541b_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_df5c3177541b_39 .day 29, check_df5c3177541b_39 .day 30, check_df5c3177541b_39 .day 31, check_df5c3177541b_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文
第四十一条　县级以上人大常委会应当建立健全人大常委会听取和审议规范性文件备案审查工作情况报告制度。
法制工作机构应当每年向人大常委会专项报告开展规范性文件备案审查工作的情况，由人大常委会会议审议。备案审查工作情况报告应当在门户网站向社会公布。
备案审查工作情况报告的内容一般包括：规范性文件报送备案的情况，开展审查的情况，对规范性文件纠正处理的情况，开展备案审查制度和能力建设的情况，对下级人大常委会备案审查工作进行业务指导的情况，下一步工作建议和安排等。
法制工作机构应当自备案审查工作情况报告审议结束之日起三十日内将本级人大常委会听取和审议备案审查工作报告的情况，报告上一级人大常委会。
日数余量 · 「自备案审查工作情况报告审议结束之日起三十日内」
-/
def check_df5c3177541b_41 := remaining .day 30
theorem rule_df5c3177541b_41 (used : Nat) :
    (∃ r : Int, check_df5c3177541b_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_df5c3177541b_41 .day 29, check_df5c3177541b_41 .day 30, check_df5c3177541b_41 .day 31, check_df5c3177541b_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文
第四十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_df5c3177541b_47 := reached 20250101
theorem rule_df5c3177541b_47 (d : Nat) (h : check_df5c3177541b_47 d) (later : Nat) (le : d ≤ later) :
    check_df5c3177541b_47 later := reached_later h le
example : ¬ check_df5c3177541b_47 20241231 ∧ check_df5c3177541b_47 20250101 := by
  unfold check_df5c3177541b_47 reached
  decide

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文
第三十二条　核定事项完成后，自然资源和规划主管部门应当在5个工作日内将其核定土地权属界线的核定书，送达申请人和相邻人或者其委托代理人，申请人和相邻人无异议的，应当在3个工作日内在核定书上签字盖章送回；有异议的，可以自收到核定书送达书面通知之日起15个工作日内，向自然资源和规划主管部门申请重新核定土地权属界线。申请重新核定的申请书，应当载明申请重新核定的事项、事实、理由和证据等。
自然资源和规划主管部门应当自收到申请人和相邻人提出的重新核定土地权属界线的申请之日起5个工作日内，作出是否重新组织实地核定土地权属界线的决定，送达申请人和相邻人；对决定不予重新核定的，应当说明理由。
申请人和相邻人对自然资源和规划主管部门最终的土地权属界线核定书仍提出异议的，终止土地权属登记程序。申请人和相邻人可以依法向有关部门申请调查处理土地权属争议。
申请人和相邻人或者其委托代理人无正当理由不签字盖章又未提出书面异议的，视为无异议。
工作日数余量 · 「3个工作日内」
-/
def check_21ef2179a007_32 := remaining .workday 3
theorem rule_21ef2179a007_32 (used : Nat) :
    (∃ r : Int, check_21ef2179a007_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_21ef2179a007_32 .workday 2, check_21ef2179a007_32 .workday 3, check_21ef2179a007_32 .workday 4, check_21ef2179a007_32 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文
第三十四条　申请人、相邻人或者利害关系人对公告内容有异议的，应当在公告期间届满前，书面向自然资源和规划主管部门提出土地权属争议处理异议申请，提供具体的处理请求和有关证据材料；没有书面提出土地权属争议处理申请的，视为无异议。
自然资源和规划主管部门自收到异议申请书之日起5个工作日内，作出是否受理异议申请的决定，并书面通知异议人；对决定不予受理的，应当说明理由。
对符合本条例规定，但是不属于本机关受理的土地权属争议申请，应当告知申请人向有权机关提出。
有权机关受理异议申请后，应当依法予以处理。
公告期满，申请人、相邻人或者利害关系人对公告内容没有提出异议或者异议不成立的，自然资源和规划主管部门应当依法办理登记。
工作日数余量 · 「自然资源和规划主管部门自收到异议申请书之日起5个工作日内」
-/
def check_21ef2179a007_34 := remaining .workday 5
theorem rule_21ef2179a007_34 (used : Nat) :
    (∃ r : Int, check_21ef2179a007_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_21ef2179a007_34 .workday 4, check_21ef2179a007_34 .workday 5, check_21ef2179a007_34 .workday 6, check_21ef2179a007_34 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文
第三十九条　申请调查处理土地权属争议具有下列情形之一的，乡镇人民政府和土地权属争议调处机构不予受理：
（一）当事人经协商一致，签订的土地权属调解协议生效后一方又反悔的；
（二）土地权属争议经人民政府调解并作出生效调解书，一方反悔的；
（三）人民政府对土地权属争议作出处理决定后，申请人不在规定期限内申请行政复议或者提起行政诉讼，且无新证据的；
（四）国家法律、法规、规章规定不予受理的其他情形。
任一情形 · 「申请调查处理土地权属争议具有下列情形之一的，乡镇人民政府和土地权属争议调处机构不予受理：」
-/
def check_21ef2179a007_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_21ef2179a007_39 (x1 x2 x3 x4 : Bool) :
    check_21ef2179a007_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_21ef2179a007_39, and_assoc]
example : (check_21ef2179a007_39 false false false false, check_21ef2179a007_39 false false false true, check_21ef2179a007_39 true false false false) =
    (false, true, true) := by decide

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文
第三十三条　单位和个人违反本条例第十六条规定实施危害城乡供水设施行为的，由市、县、自治县人民政府水行政主管部门责令限期改正，处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_f50b929bac03_33 := inBand 100000 1000000
theorem rule_f50b929bac03_33 (fen : Nat) :
    check_f50b929bac03_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f50b929bac03_33 99999, check_f50b929bac03_33 100000, check_f50b929bac03_33 1000000, check_f50b929bac03_33 1000001) =
    (false, true, true, false) := by decide

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文
第三十五条　供水单位违反本条例规定不履行义务的，由市、县、自治县人民政府水行政主管部门责令改正，处二万元以上二十万元以下罚款；情节严重的，报经本级人民政府批准责令停业整顿；对负有直接责任的主管人员和其他直接责任人员，由其所在单位或者上级机关给予处分。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_f50b929bac03_35 := inBand 2000000 20000000
theorem rule_f50b929bac03_35 (fen : Nat) :
    check_f50b929bac03_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_f50b929bac03_35 1999999, check_f50b929bac03_35 2000000, check_f50b929bac03_35 20000000, check_f50b929bac03_35 20000001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第十条　城市主要街道和重点地区临街建筑物外立面设置、安装门窗、空调外机，遮阳篷以及其他改变外立面行为的，应当保证安全、美观，不得违反有关城市设计的要求。违反规定的，责令限期改正，处二百元以上二千元以下的罚款；逾期未改正的，依法强制改造或者拆除，所需费用由违法行为人承担。
城市主要街道和重点地区建筑物、构筑物的外立面和其他设施应当保持整洁、完好，并按照所在地人民政府的规定定期清洗、粉刷和修饰。违反规定的，责令限期改正，处二百元以上二千元以下的罚款。
城市主要街道和重点地区临街建筑物的阳台外、窗外、屋顶，不得吊挂或者堆放影响市容的物品。违反规定的，责令限期改正，处五十元以上三百元以下的罚款。
城市主要街道和重点地区的范围由市、县（区）、自治县人民政府确定并公布。
罚款区间 · 「五十元以上三百元以下的罚款」
-/
def check_062b51c15ee9_10 := inBand 5000 30000
theorem rule_062b51c15ee9_10 (fen : Nat) :
    check_062b51c15ee9_10 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_062b51c15ee9_10 4999, check_062b51c15ee9_10 5000, check_062b51c15ee9_10 30000, check_062b51c15ee9_10 30001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第十四条　在城市设置户外广告以及非广告的霓虹灯、标语、招牌、标牌、电子显示牌、灯箱、画廊、充气装置、实物造型等户外设施（以下统称户外设施），应当内容健康、文字规范、外形美观、安全牢固。
设置单位对破损、污浊、腐蚀、陈旧或者图案、文字显示不全的，应当及时整修、清洗、更换；对有安全隐患的，应当加固或者拆除；在潮汛、台风或者暴雨期间，应当加强对户外设施的安全检查。违反规定的，责令限期改正，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_062b51c15ee9_14 := inBand 20000 200000
theorem rule_062b51c15ee9_14 (fen : Nat) :
    check_062b51c15ee9_14 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_062b51c15ee9_14 19999, check_062b51c15ee9_14 20000, check_062b51c15ee9_14 200000, check_062b51c15ee9_14 200001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第十六条　市、县（区）、自治县城乡容貌和环境卫生行政主管部门或者乡（镇）人民政府、街道办事处应当按照规划设置公共信息栏，满足公众发布信息需要，并负责日常管理和保洁。
禁止擅自在城市建筑物、构筑物、公共设施、路面、树木、电杆上涂写、刻画、喷涂以及张贴广告标语等。违反规定的，责令清除，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_062b51c15ee9_16 := inBand 20000 200000
theorem rule_062b51c15ee9_16 (fen : Nat) :
    check_062b51c15ee9_16 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_062b51c15ee9_16 19999, check_062b51c15ee9_16 20000, check_062b51c15ee9_16 200000, check_062b51c15ee9_16 200001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第十七条　任何单位和个人不得在城市道路、公园绿地和其他公共场所的护栏、电杆、树木上晾晒、吊挂物品。违反规定的，责令改正，处五十元以上三百元以下的罚款。
罚款区间 · 「五十元以上三百元以下的罚款」
-/
def check_062b51c15ee9_17 := inBand 5000 30000
theorem rule_062b51c15ee9_17 (fen : Nat) :
    check_062b51c15ee9_17 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_062b51c15ee9_17 4999, check_062b51c15ee9_17 5000, check_062b51c15ee9_17 30000, check_062b51c15ee9_17 30001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第十八条　任何单位和个人不得在街道两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施。
因建设等特殊需要，在街道两侧和公共场地临时堆放物料，搭建临时建筑物、构筑物或者其他设施的，应当征得市、县（区）、自治县城乡容貌和环境卫生行政主管部门同意后，按照有关规定办理审批手续；影响道路交通安全和通行的，还应当征得所在地公安交通管理部门的同意；建设项目竣工后，应当及时清除或者拆除。
搭建的临时建筑物、构筑物或者其他设施应当保持整洁，不得遮盖路标、街牌等。
违反规定堆放物料的，责令改正；逾期不改正的，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_062b51c15ee9_18 := inBand 20000 200000
theorem rule_062b51c15ee9_18 (fen : Nat) :
    check_062b51c15ee9_18 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_062b51c15ee9_18 19999, check_062b51c15ee9_18 20000, check_062b51c15ee9_18 200000, check_062b51c15ee9_18 200001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第十九条　市、县（区）、自治县、乡（镇）人民政府应当统一规划，合理设置临时排档、临时市场作为便民摊点。摊点经营者应当在规定的路段和时间内有序经营，并保持环境整洁。
任何单位和个人不得擅自占用城市道路、桥梁、地下通道以及其他公共场所设摊经营、兜售物品。违反规定的，责令改正；拒不改正的，处五十元以上五百元以下的罚款，可以对违法行为人的物品、工具实施扣押。
禁止在机动车道散发广告宣传品。违反规定的，由公安交通管理部门依法处理。
城市建成区内的主要街道、广场周边经营者不得违反市、县（区）、自治县人民政府规定，超出其经营店的门、窗进行店外经营、作业或者展示商品。违反规定的，责令改正，处五十元以上三百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_062b51c15ee9_19 := inBand 5000 50000
theorem rule_062b51c15ee9_19 (fen : Nat) :
    check_062b51c15ee9_19 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_062b51c15ee9_19 4999, check_062b51c15ee9_19 5000, check_062b51c15ee9_19 50000, check_062b51c15ee9_19 50001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第二十条　车辆（含机动车辆和非机动车辆，下同）应当在公共停车场所，以及在道路、居民小区、商场等划定的停车区域有序停放，不得影响市容和通行。
任何单位和个人不得在城市道路、公园绿地和其他公共场所放置或者设置影响车辆、行人通行的障碍物。
违反本条规定的，责令改正，处五十元以上一百元以下的罚款。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_062b51c15ee9_20 := inBand 5000 10000
theorem rule_062b51c15ee9_20 (fen : Nat) :
    check_062b51c15ee9_20 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_062b51c15ee9_20 4999, check_062b51c15ee9_20 5000, check_062b51c15ee9_20 10000, check_062b51c15ee9_20 10001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第二十一条　严格控制利用道路设置停车泊位并收取费用。
城市街道两侧经营场所应当利用自有场所合理设置停车场或者停车泊位，不得擅自占用人行道路划定停车泊位并收费，不得占用公共场所划定停车泊位并收费。违反规定的，处一千元以上五千元以下的罚款。
鼓励沿街单位对外开放自有停车场，鼓励社会资金按照规划要求投资建设公共停车场。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_062b51c15ee9_21 := inBand 100000 500000
theorem rule_062b51c15ee9_21 (fen : Nat) :
    check_062b51c15ee9_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_062b51c15ee9_21 99999, check_062b51c15ee9_21 100000, check_062b51c15ee9_21 500000, check_062b51c15ee9_21 500001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第二十四条　在城市道路上行使的机动车应当保持车容整洁。
运输煤炭、垃圾、渣土、砂石、土方、灰浆、水泥、粪便等散装、流体物料的车辆，应当采取密闭或者其他措施防止物料泄露、遗撒。违反规定的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_062b51c15ee9_24 := inBand 200000 2000000
theorem rule_062b51c15ee9_24 (fen : Nat) :
    check_062b51c15ee9_24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_062b51c15ee9_24 199999, check_062b51c15ee9_24 200000, check_062b51c15ee9_24 2000000, check_062b51c15ee9_24 2000001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第二十五条　国道、省道、县道以及铁路的经营管理单位应当对沿线路面、排水沟和绿化带进行日常维护、垃圾清扫，保持环境卫生整洁。
禁止向国道、省道、县道以及铁路安全保护区内倾倒垃圾。违反规定的，责令清理，处三百元以上五百元以下的罚款。
铁路沿线单位、个人应当及时清理和回收所使用的塑料薄膜、稻草等易漂浮物，保证铁路运营安全及沿线环境卫生整洁。违反规定的，责令清理，处五十元以上三百元以下的罚款。
高速公路服务区应当规范设置一定数量的停车泊位，确保停车有序。
罚款区间 · 「三百元以上五百元以下的罚款」
-/
def check_062b51c15ee9_25 := inBand 30000 50000
theorem rule_062b51c15ee9_25 (fen : Nat) :
    check_062b51c15ee9_25 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_062b51c15ee9_25 29999, check_062b51c15ee9_25 30000, check_062b51c15ee9_25 50000, check_062b51c15ee9_25 50001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第二十六条　建筑施工单位应当在批准的用地范围内作业并遵守下列规定：
（一）在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施；
（二）建筑土方、工程渣土、建筑垃圾应当及时清运，在场地内堆存的，应当采用密闭式防尘网遮盖；
（三）破路施工应当设置明显标志和安全防围设施；
（四）施工期间产生的废水、泥浆，不得浸漫路面、堵塞管道；
（五）依照规定在施工工地设置临时厕所和生活垃圾收集容器；
（六）物料、机具应当摆放整齐；
（七）工程竣工时，应当及时拆除临时设施、清除物料并平整场地。
违反前款第（一）项至第（二）项规定的，责令改正，处一万元以上十万元以下的罚款，拒不改正的，责令停工整治；违反前款第（三）项至第（七）项规定的，责令改正，处二千元以上二万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_062b51c15ee9_26 := inBand 1000000 10000000
theorem rule_062b51c15ee9_26 (fen : Nat) :
    check_062b51c15ee9_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_062b51c15ee9_26 999999, check_062b51c15ee9_26 1000000, check_062b51c15ee9_26 10000000, check_062b51c15ee9_26 10000001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第二十七条　海岸、河道、湖泊、沟渠、水库等的管理单位或者使用单位应当依照下列规定管理水域及沿岸容貌：
（一）保持水体清洁，及时清理水面漂浮物；
（二）驳岸、护栏、涵闸、泵站等设施外观应当与周围环境相协调；
（三）重点地区临河驳岸的排水口应当设置在隐蔽处或者采取措施遮挡，保持驳岸立面整洁；
（四）船只应当保持外观容貌整洁，船上物品堆放保持整齐有序，废弃物应集中收集并到岸上指定地点投放。
违反本条规定的，责令改正，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_062b51c15ee9_27 := inBand 20000 200000
theorem rule_062b51c15ee9_27 (fen : Nat) :
    check_062b51c15ee9_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_062b51c15ee9_27 19999, check_062b51c15ee9_27 20000, check_062b51c15ee9_27 200000, check_062b51c15ee9_27 200001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第三十一条　加油站、高速公路服务区、码头、各类船舶、长途客车、旅游客车，应当配置与垃圾、粪便等产生量相适应的收集容器，并保持正常使用。违反规定的，责令改正，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_062b51c15ee9_31 := inBand 20000 200000
theorem rule_062b51c15ee9_31 (fen : Nat) :
    check_062b51c15ee9_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_062b51c15ee9_31 19999, check_062b51c15ee9_31 20000, check_062b51c15ee9_31 200000, check_062b51c15ee9_31 200001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第三十二条　公共环境卫生设施的管理单位应当做好环境卫生设施的维修和保养，保持其整洁、完好。
任何单位和个人不得擅自拆除、迁移、毁损、停用公共环境卫生设施或者改变其用途。违反规定的，责令恢复原状或赔偿损失，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_062b51c15ee9_32 := inBand 200000 2000000
theorem rule_062b51c15ee9_32 (fen : Nat) :
    check_062b51c15ee9_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_062b51c15ee9_32 199999, check_062b51c15ee9_32 200000, check_062b51c15ee9_32 2000000, check_062b51c15ee9_32 2000001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第三十六条　从事车辆清洗、维修经营活动的，应当具备符合规范要求的经营场所和污水、污泥、废油处理设施，防止污水、废油外流，保持周围环境卫生整洁。
违反规定导致污水、废油外流的，责令改正，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_062b51c15ee9_36 := inBand 20000 200000
theorem rule_062b51c15ee9_36 (fen : Nat) :
    check_062b51c15ee9_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_062b51c15ee9_36 19999, check_062b51c15ee9_36 20000, check_062b51c15ee9_36 200000, check_062b51c15ee9_36 200001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第三十七条　从事废旧物品收购的经营者应当对收购的废旧物品采取围挡、遮盖等措施，不得污染周围环境。违反规定的，责令改正，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_062b51c15ee9_37 := inBand 20000 200000
theorem rule_062b51c15ee9_37 (fen : Nat) :
    check_062b51c15ee9_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_062b51c15ee9_37 19999, check_062b51c15ee9_37 20000, check_062b51c15ee9_37 200000, check_062b51c15ee9_37 200001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第四十一条　施工单位应当按照规定及时清运、处置施工过程中产生的建筑垃圾，不得随意丢弃、倾倒。违反规定的，处五千元以上一万元以下的罚款。
居民装修房屋产生的建筑垃圾应当堆放到指定的地点。违反规定的，处二百元以上五百元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_062b51c15ee9_41 := inBand 500000 1000000
theorem rule_062b51c15ee9_41 (fen : Nat) :
    check_062b51c15ee9_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_062b51c15ee9_41 499999, check_062b51c15ee9_41 500000, check_062b51c15ee9_41 1000000, check_062b51c15ee9_41 1000001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第四十二条　从事建筑垃圾和生活垃圾清扫、收集、运输、处置的服务单位，应当按照规定取得服务许可证。违反规定的，责令停止违法行为，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_062b51c15ee9_42 := inBand 500000 5000000
theorem rule_062b51c15ee9_42 (fen : Nat) :
    check_062b51c15ee9_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_062b51c15ee9_42 499999, check_062b51c15ee9_42 500000, check_062b51c15ee9_42 5000000, check_062b51c15ee9_42 5000001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第四十四条　对餐饮经营产生的餐厨垃圾实行统一收运、集中处理。
餐厨垃圾收集、运输、处置经营者应当具备相应资质并获得相关许可。禁止将餐厨垃圾交给未经相关部门许可的餐厨垃圾收集、运输、处置单位或个人处理。
餐厨垃圾产生、收运、处置单位应当建立台账，详细记录餐厨垃圾的种类、数量、去向、用途等情况，接受监管部门检查监督。
禁止将餐厨垃圾排入海域、河道、公共地下排水管网、公厕或者与其他垃圾混倒；禁止用餐厨垃圾喂养畜禽。违反规定的，责令停止违法行为，处一千元以上五千元以下的罚款。
禁止将废弃食用油脂或者其加工产品用于食品加工和销售。违反规定的，责令停止违法行为，处五万元以上十万元以下的罚款，并依法吊销营业执照和相关经营许可证；造成人身伤害的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
餐厨垃圾具体管理办法由省人民政府制定。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_062b51c15ee9_44 := inBand 100000 500000
theorem rule_062b51c15ee9_44 (fen : Nat) :
    check_062b51c15ee9_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_062b51c15ee9_44 99999, check_062b51c15ee9_44 100000, check_062b51c15ee9_44 500000, check_062b51c15ee9_44 500001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第四十八条　乡（镇）人民政府所在地建成区范围内禁止下列行为：
（一）擅自对建筑物进行改建、扩建；
（二）在临街庭院的围墙外擅自搭建厕所、禽畜围栏；
（三）在临街庭院的围墙外堆放垃圾、杂物和粪肥；
（四）在划定的停车区域外停放车辆。
违反前款第（二）项至第（四）项规定的，责令改正；拒不改正的，强制清除，处五十元以上一百元以下罚款；违反第（一）项规定的，按有关规定进行处罚。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_062b51c15ee9_48 := inBand 5000 10000
theorem rule_062b51c15ee9_48 (fen : Nat) :
    check_062b51c15ee9_48 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_062b51c15ee9_48 4999, check_062b51c15ee9_48 5000, check_062b51c15ee9_48 10000, check_062b51c15ee9_48 10001) =
    (false, true, true, false) := by decide

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文
第四十九条　市、县（区）、自治县人民政府应当加强农村集贸市场建设和管理，引导经营者进入农村集贸市场经营。
禁止占用乡镇街道、公路从事经营活动或者晾晒农产品。违反规定的，责令改正；拒不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_062b51c15ee9_49 := inBand 5000 10000
theorem rule_062b51c15ee9_49 (fen : Nat) :
    check_062b51c15ee9_49 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_062b51c15ee9_49 4999, check_062b51c15ee9_49 5000, check_062b51c15ee9_49 10000, check_062b51c15ee9_49 10001) =
    (false, true, true, false) := by decide

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文
第十四条　在城市道路设施范围内，禁止下列行为：
（一）在道路上拌合水泥、砂浆、混凝土等；
（二）在道路上碾压炉灰、铁板等；
（三）在道路上堆积和晒放物品；
（四）在道路上焚烧物品，焊接作业；
（五）在非指定的道路上进行机动车试刹车；
（六）挪动、拴拽、涂改、遮挡、敲击路名牌等道路附属设施；
（七）向道路、路肩和道路两侧边沟倾倒垃圾、污水或其他废弃物；
（八）其他损害城市道路设施的行为。
禁止行为 · 「在城市道路设施范围内，禁止下列行为：」
-/
def check_814bb514de71_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_814bb514de71_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_814bb514de71_14 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_814bb514de71_14, and_assoc]
example : (check_814bb514de71_14 false false false false false false false false, check_814bb514de71_14 false false false false false false false true, check_814bb514de71_14 true false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文
第三十条　在桥涵设施管理范围内，禁止下列行为：
（一）擅自埋设管线、挖沙取土、倾倒废弃物；
（二）在桥梁下停放车辆、停泊船只；
（三）碰撞、拴拉桥墩或纵横梁；
（四）在桥涵设施上乱贴滥画、堆放物料；
（五）其他损坏桥涵设施的行为。
禁止行为 · 「在桥涵设施管理范围内，禁止下列行为：」
-/
def check_814bb514de71_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_814bb514de71_30 (x1 x2 x3 x4 x5 : Bool) :
    check_814bb514de71_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_814bb514de71_30, and_assoc]
example : (check_814bb514de71_30 false false false false false, check_814bb514de71_30 false false false false true, check_814bb514de71_30 true false false false false) =
    (false, true, true) := by decide

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文
第四十三条　在城市道路照明设施范围内，禁止下列行为：
（一）擅自拆除、迁移、改动城市道路照明设施；
（二）在城市道路照明设施附近堆放杂物、挖坑取土、搭建建筑物；
（三）擅自在城市道路照明灯杆上架设通讯线（缆）或者安置其他设施；
（四）私自接用路灯电源；
（五）偷盗城市道路照明设施；
（六）故意打、砸城市道路照明设施；
（七）非法占用城市道路照明设施；
（八）其他侵占和损害城市道路照明设施的行为。
禁止行为 · 「在城市道路照明设施范围内，禁止下列行为：」
-/
def check_814bb514de71_43 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_814bb514de71_43 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_814bb514de71_43 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_814bb514de71_43, and_assoc]
example : (check_814bb514de71_43 false false false false false false false false, check_814bb514de71_43 false false false false false false false true, check_814bb514de71_43 true false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文
第四十六条　用人单位不办理基本医疗保险登记的，由医疗保障行政部门责令限期改正；逾期不改正的，对用人单位处应缴医疗保险费数额一倍以上三倍以下的罚款，对其直接负责的主管人员和其他直接责任人员处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_42f4603e0bfc_46 := inBand 50000 300000
theorem rule_42f4603e0bfc_46 (fen : Nat) :
    check_42f4603e0bfc_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_42f4603e0bfc_46 49999, check_42f4603e0bfc_46 50000, check_42f4603e0bfc_46 300000, check_42f4603e0bfc_46 300001) =
    (false, true, true, false) := by decide

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文
第四十七条　用人单位未按照本条例的规定申报应缴纳的基本医疗保险费数额的，由医疗保障行政部门责令限期改正；逾期不改正的，对用人单位处应缴医疗保险费数额一倍以上三倍以下的罚款，对其直接负责的主管人员和其他直接责任人员处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_42f4603e0bfc_47 := inBand 50000 300000
theorem rule_42f4603e0bfc_47 (fen : Nat) :
    check_42f4603e0bfc_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_42f4603e0bfc_47 49999, check_42f4603e0bfc_47 50000, check_42f4603e0bfc_47 300000, check_42f4603e0bfc_47 300001) =
    (false, true, true, false) := by decide

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文
第十八条　失业人员在领取失业保险金期间有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇：
（一）重新就业的；
（二）应征服兵役的；
（三）移居境外的；
（四）享受基本养老保险待遇的；
（五）无正当理由，超过三次拒不接受所在地人民政府指定部门或者机构介绍的适当工作或者提供的培训的；
（六）被判刑收监执行或者强制隔离戒毒期间内的；
（七）法律、法规规定的其他情形。
任一情形 · 「失业人员在领取失业保险金期间有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇：」
-/
def check_5be887f8ce9a_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5be887f8ce9a_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5be887f8ce9a_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5be887f8ce9a_18, and_assoc]
example : (check_5be887f8ce9a_18 false false false false false false false, check_5be887f8ce9a_18 false false false false false false true, check_5be887f8ce9a_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文
第十九条　用人单位与其从业人员终止或者解除劳动关系的，用人单位应当自终止或者解除劳动关系之日起七个工作日内为失业人员出具终止或者解除劳动关系的证明，告知其享有失业保险待遇的权利，并将失业人员名单自终止或者解除劳动关系之日起十五个工作日内告知失业保险经办机构。
用人单位未按前款规定出具终止或者解除劳动关系的证明，或者未将失业人员名单告知失业保险经办机构，致使失业人员不能及时享受失业保险待遇的，应当补偿失业人员在延误期间应当享受的失业保险金及相关费用。
工作日数余量 · 「自终止或者解除劳动关系之日起七个工作日内」
-/
def check_5be887f8ce9a_19 := remaining .workday 7
theorem rule_5be887f8ce9a_19 (used : Nat) :
    (∃ r : Int, check_5be887f8ce9a_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_5be887f8ce9a_19 .workday 6, check_5be887f8ce9a_19 .workday 7, check_5be887f8ce9a_19 .workday 8, check_5be887f8ce9a_19 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文
第二十条　失业人员应当持本单位为其出具的终止或者解除劳动关系的证明，及时到指定的公共就业服务机构办理失业登记。
失业人员应当自终止或者解除劳动关系之日起六十日内，凭失业登记证明和个人身份证明到失业保险经办机构办理领取失业保险金的手续，也可以通过网上办理。失业保险金领取期限自办理失业登记之日起计算。
失业保险经办机构应当自受理失业人员失业保险金申领登记之日起十个工作日内，对申领者的资格进行审核确认，并将审核结果以及有关事项书面告知申领者本人。
日数余量 · 「自终止或者解除劳动关系之日起六十日内」
-/
def check_5be887f8ce9a_20 := remaining .day 60
theorem rule_5be887f8ce9a_20 (used : Nat) :
    (∃ r : Int, check_5be887f8ce9a_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_5be887f8ce9a_20 .day 59, check_5be887f8ce9a_20 .day 60, check_5be887f8ce9a_20 .day 61, check_5be887f8ce9a_20 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文
第十六条　用人单位从业人员有下列情形之一的，在法定休假期间内，由领取工资变更为享受生育津贴：
（一）女性从业人员生育按照国家规定享受产假的；
（二）从业人员按照国家规定享受计划生育手术休假的；
（三）法律、法规规定的其他情形。
任一情形 · 「用人单位从业人员有下列情形之一的，在法定休假期间内，由领取工资变更为享受生育津贴：」
-/
def check_fb8c9920aa3f_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fb8c9920aa3f_16 (x1 x2 x3 : Bool) :
    check_fb8c9920aa3f_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fb8c9920aa3f_16, and_assoc]
example : (check_fb8c9920aa3f_16 false false false, check_fb8c9920aa3f_16 false false true, check_fb8c9920aa3f_16 true false false) =
    (false, true, true) := by decide

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文
第二十七条　用人单位未按照本条例的规定办理生育保险登记的，由医疗保障行政部门责令限期改正；逾期不改正的，对用人单位处应缴生育保险费数额一倍以上三倍以下的罚款，对其直接负责的主管人员和其他直接责任人员处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_fb8c9920aa3f_27 := inBand 50000 300000
theorem rule_fb8c9920aa3f_27 (fen : Nat) :
    check_fb8c9920aa3f_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_fb8c9920aa3f_27 49999, check_fb8c9920aa3f_27 50000, check_fb8c9920aa3f_27 300000, check_fb8c9920aa3f_27 300001) =
    (false, true, true, false) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文
第三十八条　违反本条例第十八条规定，绿地植物受损或者死亡，建设和养护责任人未及时修护、补种或者更换的，由市、县、自治县人民政府园林绿化主管部门责令限期改正；逾期不改的，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_aeadc4615c3a_38 := inBand 20000 200000
theorem rule_aeadc4615c3a_38 (fen : Nat) :
    check_aeadc4615c3a_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_aeadc4615c3a_38 19999, check_aeadc4615c3a_38 20000, check_aeadc4615c3a_38 200000, check_aeadc4615c3a_38 200001) =
    (false, true, true, false) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文
第三十九条　违反本条例第二十一条规定，按照下列规定予以处罚：
（一）未取得相应资质，擅自从事园林绿化设计和监理的，由园林绿化主管部门责令停止设计和监理，没收违法所得，并可处一万元以上三万元以下的罚款；
（二）出租、出借、出卖资质证书的单位，由园林绿化主管部门予以警告；情节严重的，依法吊销其资质证书。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_aeadc4615c3a_39 := inBand 1000000 3000000
theorem rule_aeadc4615c3a_39 (fen : Nat) :
    check_aeadc4615c3a_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_aeadc4615c3a_39 999999, check_aeadc4615c3a_39 1000000, check_aeadc4615c3a_39 3000000, check_aeadc4615c3a_39 3000001) =
    (false, true, true, false) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文
第四十条　违反本条例第二十五条规定，擅自占用城镇绿地的，由市、县、自治县人民政府园林绿化主管部门责令限期退还、恢复原状，可以并处每日每平方米五十元以上一百元以下的罚款；造成损失的，依法承担赔偿责任。
临时占用城镇绿地期满后不归还的，由市、县、自治县人民政府园林绿化主管部门责令限期退还、恢复原状，并依照有关法律行政法规规定处以罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_aeadc4615c3a_40 := inBand 5000 10000
theorem rule_aeadc4615c3a_40 (fen : Nat) :
    check_aeadc4615c3a_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_aeadc4615c3a_40 4999, check_aeadc4615c3a_40 5000, check_aeadc4615c3a_40 10000, check_aeadc4615c3a_40 10001) =
    (false, true, true, false) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文
第四十一条　违反本条例第二十六条规定，擅自减少居民区、商业中心、学校、文化体育场馆、机关、团体单位的绿地面积的，由市、县、自治县人民政府园林绿化主管部门责令限期恢复原状，并按照减少的绿地面积处每平方米五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_aeadc4615c3a_41 := inBand 50000 100000
theorem rule_aeadc4615c3a_41 (fen : Nat) :
    check_aeadc4615c3a_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_aeadc4615c3a_41 49999, check_aeadc4615c3a_41 50000, check_aeadc4615c3a_41 100000, check_aeadc4615c3a_41 100001) =
    (false, true, true, false) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文
第四十四条　违反本条例第三十三条规定，由市、县、自治县人民政府园林绿化主管部门责令停止侵害，并按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）砍伐名木或者三百年以上古树的，每株处二十万元以上四十万元以下的罚款；砍伐一百年以上三百年以下古树的，每株处十万元以上二十万元以下的罚款；砍伐古树后续资源的，每株处一万元以上五万元以下的罚款；
（二）擅自买卖、转让古树名木和古树后续资源的，没收违法所得，并处违法所得三倍以上五倍以下的罚款；没有违法所得的，每株处五千元以上五万元以下的罚款；
（三）擅自移植名木或者三百年以上古树的，每株处十万元以上二十万元以下的罚款，造成古树名木死亡的，每株处二十万元以上四十万元以下的罚款；擅自移植一百年以上三百年以下古树的，每株处五万元以上十万元以下的罚款，造成古树死亡的，每株处十万元以上二十万元以下的罚款；擅自移植古树后续资源的，每株处五千元以上一万元以下的罚款。
因养护不善致使古树名木受到损伤的，由市、县、自治县人民政府园林绿化主管部门责令改正并采取相应的救治措施；拒不采取救治措施的，由园林绿化主管部门予以救治，并处一千元以上五千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_aeadc4615c3a_44 := inBand 1000000 5000000
theorem rule_aeadc4615c3a_44 (fen : Nat) :
    check_aeadc4615c3a_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_aeadc4615c3a_44 999999, check_aeadc4615c3a_44 1000000, check_aeadc4615c3a_44 5000000, check_aeadc4615c3a_44 5000001) =
    (false, true, true, false) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文
第四十五条　违反本条例第三十四条规定，有下列行为之一的，由市、县、自治县人民政府园林绿化主管部门责令停止侵害、恢复原状，并按照下列规定处以罚款；造成损失的，依法承担赔偿责任：
（一）偷盗、践踏、损毁树木花草，处该树木花草价值三倍的罚款；
（二）擅自在树木上悬挂或者张贴广告的，每处处五十元以上一百元以下的罚款；
（三）在绿地内倾倒垃圾、有害废渣废水、油类或者堆放杂物的，处五百元以上五千元以下的罚款；
（四）在绿地内擅自建设建筑物和构筑物的，处一千元以上五千元以下的罚款；
（五）在绿地内取土或者焚烧的，处一千元以上二千元以下的罚款；
（六）违反规划在绿地内设置各类摊点的，处五百元以上五千元以下的罚款；
（七）损坏城镇园林绿化设施，处该设施价值三倍的罚款；
（八）在古树名木及古树后续资源保护范围内敷设管线、架设电线、硬化地面的，处五百元以上五千元以下的罚款；
（九）在古树名木及古树后续资源保护范围内擅自移动或者破坏标志牌及保护设施的，处五百元以上一千元以下的罚款。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_aeadc4615c3a_45 := inBand 5000 10000
theorem rule_aeadc4615c3a_45 (fen : Nat) :
    check_aeadc4615c3a_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_aeadc4615c3a_45 4999, check_aeadc4615c3a_45 5000, check_aeadc4615c3a_45 10000, check_aeadc4615c3a_45 10001) =
    (false, true, true, false) := by decide

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文
第四十六条　各级人民政府及有关部门、人民法院、人民检察院、人民团体、基层群众性自治组织和其他社会组织在开展多元化解纠纷工作中有下列情形之一的，依法依规追究直接负责的主管人员和其他直接责任人员的责任：
（一）未建立或者未落实化解纠纷工作责任制的；
（二）负有化解纠纷职责，无正当理由，拒不受理化解纠纷申请的；
（三）采取的化解纠纷措施违反法律法规及有关规定的；
（四）化解纠纷不及时，没有采取有效措施的；
（五）未履行本条例规定的其他义务的。
任一情形 · 「各级人民政府及有关部门、人民法院、人民检察院、人民团体、基层群众性自治组织和其他社会组织在开展多元化解纠纷工作中有下列情形之一的，依法依规追究直接负责的主管人员和其他直接责任人员的责任：」
-/
def check_efdd6ec6e3bf_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_efdd6ec6e3bf_46 (x1 x2 x3 x4 x5 : Bool) :
    check_efdd6ec6e3bf_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_efdd6ec6e3bf_46, and_assoc]
example : (check_efdd6ec6e3bf_46 false false false false false, check_efdd6ec6e3bf_46 false false false false true, check_efdd6ec6e3bf_46 true false false false false) =
    (false, true, true) := by decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文
第四十二条　违反本条例第二十六条第二项、第三项、第四项规定，建设单位未履行相关职责的，由县级以上人民政府住房和城乡建设等主管部门责令限期改正；拒不改正的，责令停工整治，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_2d7c3fc23df0_42 := inBand 1000000 10000000
theorem rule_2d7c3fc23df0_42 (fen : Nat) :
    check_2d7c3fc23df0_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2d7c3fc23df0_42 999999, check_2d7c3fc23df0_42 1000000, check_2d7c3fc23df0_42 10000000, check_2d7c3fc23df0_42 10000001) =
    (false, true, true, false) := by decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文
第四十三条　违反本条例第二十七条规定，建设项目监理单位未按监理合同做好扬尘防治的监理工作的，或者对发现的扬尘污染行为，未及时要求施工单位改正、并报告建设单位和有关主管部门的，由县级以上人民政府住房和城乡建设等主管部门责令限期改正；拒不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_2d7c3fc23df0_43 := inBand 1000000 10000000
theorem rule_2d7c3fc23df0_43 (fen : Nat) :
    check_2d7c3fc23df0_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2d7c3fc23df0_43 999999, check_2d7c3fc23df0_43 1000000, check_2d7c3fc23df0_43 10000000, check_2d7c3fc23df0_43 10000001) =
    (false, true, true, false) := by decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文
第四十四条　施工单位违反本条例第二十八条第二项、第五项、第六项、第七项、第八项规定的，由县级以上人民政府住房和城乡建设等主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_2d7c3fc23df0_44 := inBand 1000000 10000000
theorem rule_2d7c3fc23df0_44 (fen : Nat) :
    check_2d7c3fc23df0_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2d7c3fc23df0_44 999999, check_2d7c3fc23df0_44 1000000, check_2d7c3fc23df0_44 10000000, check_2d7c3fc23df0_44 10000001) =
    (false, true, true, false) := by decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文
第四十五条　违反本条例第二十九条第一款规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由县级以上人民政府公安机关交通管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_2d7c3fc23df0_45 := inBand 200000 2000000
theorem rule_2d7c3fc23df0_45 (fen : Nat) :
    check_2d7c3fc23df0_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2d7c3fc23df0_45 199999, check_2d7c3fc23df0_45 200000, check_2d7c3fc23df0_45 2000000, check_2d7c3fc23df0_45 2000001) =
    (false, true, true, false) := by decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文
第四十六条　违反本条例第三十三条第一款规定，未采取有效污染防治措施进行槟榔熏烤的，由县级以上人民政府农业农村主管部门责令改正，拆除熏烤工具，没收违法生产的槟榔，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_2d7c3fc23df0_46 := inBand 1000000 10000000
theorem rule_2d7c3fc23df0_46 (fen : Nat) :
    check_2d7c3fc23df0_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2d7c3fc23df0_46 999999, check_2d7c3fc23df0_46 1000000, check_2d7c3fc23df0_46 10000000, check_2d7c3fc23df0_46 10000001) =
    (false, true, true, false) := by decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文
第四十七条　违反本条例第三十五条第二款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由县级以上人民政府住房和城乡建设、市场监督管理主管部门按照职责责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
违反本条例第三十五条第三款规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由县级以上人民政府市场监督管理主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例第三十五条第四款规定，在县级以上人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由县级以上人民政府住房和城乡建设主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_2d7c3fc23df0_47 := inBand 1000000 10000000
theorem rule_2d7c3fc23df0_47 (fen : Nat) :
    check_2d7c3fc23df0_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2d7c3fc23df0_47 999999, check_2d7c3fc23df0_47 1000000, check_2d7c3fc23df0_47 10000000, check_2d7c3fc23df0_47 10000001) =
    (false, true, true, false) := by decide

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文
第四十八条　违反本条例第三十八条第一款规定，在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的，由县级以上人民政府农业农村主管部门责令改正，可以处五百元以上二千元以下的罚款。
违反本条例第三十八条第二款规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由县级以上人民政府住房和城乡建设主管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_2d7c3fc23df0_48 := inBand 1000000 10000000
theorem rule_2d7c3fc23df0_48 (fen : Nat) :
    check_2d7c3fc23df0_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2d7c3fc23df0_48 999999, check_2d7c3fc23df0_48 1000000, check_2d7c3fc23df0_48 10000000, check_2d7c3fc23df0_48 10000001) =
    (false, true, true, false) := by decide

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文
第二十四条　妇女的人身自由权不受侵犯，任何单位和个人不得有下列行为：
（一）非法剥夺或者限制妇女人身自由；
（二）非法搜查妇女的身体；
（三）胁迫或者诱骗女性未成年人乞讨等摧残其身心健康的行为；
（四）其它侵害妇女人身自由权的行为。
禁止行为 · 「妇女的人身自由权不受侵犯，任何单位和个人不得有下列行为：」
-/
def check_ca28d14acef3_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ca28d14acef3_24 (x1 x2 x3 x4 : Bool) :
    check_ca28d14acef3_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ca28d14acef3_24, and_assoc]
example : (check_ca28d14acef3_24 false false false false, check_ca28d14acef3_24 false false false true, check_ca28d14acef3_24 true false false false) =
    (false, true, true) := by decide

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文
第二十七条　禁止下列侵犯妇女生命健康权的行为：
（一）遗弃、残害、溺死女婴；
（二）虐待或者遗弃生育女婴、残疾婴儿的妇女和不育、已做绝育手术的妇女；
（三）虐待或者遗弃病、残妇女、老年妇女和其他丧失劳动能力的妇女；
（四）以迷信、暴力等手段残害妇女；
（五）其它损害妇女生命健康权的行为。
禁止行为 · 「禁止下列侵犯妇女生命健康权的行为：」
-/
def check_ca28d14acef3_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ca28d14acef3_27 (x1 x2 x3 x4 x5 : Bool) :
    check_ca28d14acef3_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ca28d14acef3_27, and_assoc]
example : (check_ca28d14acef3_27 false false false false false, check_ca28d14acef3_27 false false false false true, check_ca28d14acef3_27 true false false false false) =
    (false, true, true) := by decide

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文
第二十九条　夫妻离婚时，对子女直接抚养发生争议，有下列情形之一，子女随母亲生活无不利影响的，应当优先考虑女方的要求：
（一）子女未满 2 周岁的；
（二）女方已做绝育手术或者因其他原因丧失生育能力的；
（三）子女要求随母生活的；
（四）男方实施家庭暴力或者虐待、遗弃家庭成员的；
（五）男方有赌博、吸毒等恶习的；
（六）男方丧失行为能力或者有其他情形不宜担任监护人的。
任一情形 · 「夫妻离婚时，对子女直接抚养发生争议，有下列情形之一，子女随母亲生活无不利影响的，应当优先考虑女方的要求：」
-/
def check_ca28d14acef3_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ca28d14acef3_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ca28d14acef3_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ca28d14acef3_29, and_assoc]
example : (check_ca28d14acef3_29 false false false false false false, check_ca28d14acef3_29 false false false false false true, check_ca28d14acef3_29 true false false false false false) =
    (false, true, true) := by decide

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文
第三十五条　用人单位违反本规定第十一条规定侵害妇女合法权益的，由劳动主管部门责令限期改正；逾期拒不改正的，处 2000 元以上 2 万元以下的罚款。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_ca28d14acef3_35 := inBand 200000 2000000
theorem rule_ca28d14acef3_35 (fen : Nat) :
    check_ca28d14acef3_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_ca28d14acef3_35 199999, check_ca28d14acef3_35 200000, check_ca28d14acef3_35 2000000, check_ca28d14acef3_35 2000001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文
第九条　人民调解委员会应当自设立或者变更之日起三十日内，将组织名称、人员组成、工作地址等情况，报人民政府司法行政部门备案，并由人民政府司法行政部门通报人民法院、人民检察院和公安机关等有关国家机关。
日数余量 · 「自设立或者变更之日起三十日内」
-/
def check_78e0ec4873ab_9 := remaining .day 30
theorem rule_78e0ec4873ab_9 (used : Nat) :
    (∃ r : Int, check_78e0ec4873ab_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_78e0ec4873ab_9 .day 29, check_78e0ec4873ab_9 .day 30, check_78e0ec4873ab_9 .day 31, check_78e0ec4873ab_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文
第十八条　人民调解委员会收到当事人调解纠纷的申请后，应当立即决定是否受理并告知当事人,不符合受理条件的纠纷，应当告知当事人依法通过其他法定途径处理；复杂疑难的纠纷以及接受有关部门移送或者委托调解的纠纷，应当于三日内决定是否受理，并告知当事人和移送或者委托调解的机关。
日数余量 · 「三日内」
-/
def check_78e0ec4873ab_18 := remaining .day 3
theorem rule_78e0ec4873ab_18 (used : Nat) :
    (∃ r : Int, check_78e0ec4873ab_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_78e0ec4873ab_18 .day 2, check_78e0ec4873ab_18 .day 3, check_78e0ec4873ab_18 .day 4, check_78e0ec4873ab_18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文
第二十二条　人民调解员在调解工作中，不得有下列行为：
（一）偏袒一方当事人；
（二）压制、打击、报复、侮辱当事人；
（三）索取、收受财物或者牟取其他不正当利益；
（四）收取费用或者变相收取费用；
（五）隐匿、毁灭当事人的证据材料；
（六） 阻止当事人依法通过仲裁、行政、司法等途径维护自己的权利；
（七）泄露当事人的个人隐私、商业秘密；
（八）其他损害当事人合法权益的行为。
禁止行为 · 「人民调解员在调解工作中，不得有下列行为：」
-/
def check_78e0ec4873ab_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_78e0ec4873ab_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_78e0ec4873ab_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_78e0ec4873ab_22, and_assoc]
example : (check_78e0ec4873ab_22 false false false false false false false false, check_78e0ec4873ab_22 false false false false false false false true, check_78e0ec4873ab_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文
第二十六条　人民调解委员会调解纠纷，一般在受理后三十日内调结；特定行业、专业领域的纠纷应当在受理后六十日内调结。
因特殊情况需要延长调解期限的，人民调解委员会和当事人可以约定延长的期限；不能约定延长期限或者超过约定期限仍未达成调解协议的，视为调解不成。
法律、法规对调解期限另有规定的，从其规定。
日数余量 · 「三十日内」
-/
def check_78e0ec4873ab_26 := remaining .day 30
theorem rule_78e0ec4873ab_26 (used : Nat) :
    (∃ r : Int, check_78e0ec4873ab_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_78e0ec4873ab_26 .day 29, check_78e0ec4873ab_26 .day 30, check_78e0ec4873ab_26 .day 31, check_78e0ec4873ab_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文
第二十八条　有下列情形之一的，人民调解委员会应当终止调解：
（一）查明纠纷不属于人民调解范围的；
（二）一方当事人拒绝或者退出调解的；
（三）已通过仲裁、行政、司法等途径解决的；
（四）发生特定事由使调解不能进行的；
（五）超过调解期限未能达成调解协议的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，人民调解委员会应当终止调解：」
-/
def check_78e0ec4873ab_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_78e0ec4873ab_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_78e0ec4873ab_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_78e0ec4873ab_28, and_assoc]
example : (check_78e0ec4873ab_28 false false false false false false, check_78e0ec4873ab_28 false false false false false true, check_78e0ec4873ab_28 true false false false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文
第三十九条　本办法自2017年9月1日起施行。
施行日 · 「本办法自2017年9月1日起施行。」
-/
def check_78e0ec4873ab_39 := reached 20170901
theorem rule_78e0ec4873ab_39 (d : Nat) (h : check_78e0ec4873ab_39 d) (later : Nat) (le : d ≤ later) :
    check_78e0ec4873ab_39 later := reached_later h le
example : ¬ check_78e0ec4873ab_39 20170831 ∧ check_78e0ec4873ab_39 20170901 := by
  unfold check_78e0ec4873ab_39 reached
  decide

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文
第十二条　人民防空工程建设应当有利于平时的经济建设、群众的生产生活和工程的开发利用。
人民防空主管部门应当建立人民防空工程使用登记制度。人民防空工程的使用权经过批准发生变更时，有关当事人应当在30日内到人民防空主管部门办理变更登记。
依法取得人民防空工程使用权的单位和个人应当遵守维护管理的有关规定，不得影响人民防空工程的防空效能，不得妨碍人民防空工程迅速转入战时状态。
日数余量 · 「30日内」
-/
def check_a51a2802384c_12 := remaining .day 30
theorem rule_a51a2802384c_12 (used : Nat) :
    (∃ r : Int, check_a51a2802384c_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a51a2802384c_12 .day 29, check_a51a2802384c_12 .day 30, check_a51a2802384c_12 .day 31, check_a51a2802384c_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文
第二十一条　任何单位和个人不得有下列行为：
（一）在人民防空工程地面的控制用地范围内设置障碍、堆放物品、建造建筑物和构筑物；
（二）向人民防空工程内排入废水、废气和倾倒废弃物；
（三）在人民防空工程内生产和储存爆炸、剧毒、易燃、放射性和腐蚀性的物品；
（四）在危及人民防空工程安全使用范围内进行采石、挖砂、取土、爆破、钻探、打桩等作业；
（五）其他影响人民防空工程使用或者降低人民防空工程防护能力的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_a51a2802384c_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a51a2802384c_21 (x1 x2 x3 x4 x5 : Bool) :
    check_a51a2802384c_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a51a2802384c_21, and_assoc]
example : (check_a51a2802384c_21 false false false false false, check_a51a2802384c_21 false false false false true, check_a51a2802384c_21 true false false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文
第九条　农村土地采取家庭承包方式承包的，农村集体经济组织成员不分年龄、性别、民族、劳动能力等，享有平等的土地承包经营权，发包方应当按照农村集体经济组织成员人数平均分配，发包到户。
集体经济组织成员自愿放弃承包土地权利的，应当在土地承包方案公布后15日内书面告知发包方。
日数余量 · 「15日内」
-/
def check_12f4262db827_9 := remaining .day 15
theorem rule_12f4262db827_9 (used : Nat) :
    (∃ r : Int, check_12f4262db827_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_12f4262db827_9 .day 14, check_12f4262db827_9 .day 15, check_12f4262db827_9 .day 16, check_12f4262db827_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文
第二十七条　有下列情形之一的，应当变更承包合同和土地承包经营权证或者林权证：
（一）承包方提出书面申请，自愿交回部分承包地的；
（二）承包方的部分承包地被依法征收、征用的；
（三）承包方的部分承包地被乡镇和村公共设施、公益事业建设依法占用的；
（四）承包方的部分承包地通过转让方式流转的；
（五）承包方的承包地通过互换方式流转的；
（六）土地依法调整后，承包方的承包地面积发生变化的；
（七）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，应当变更承包合同和土地承包经营权证或者林权证：」
-/
def check_12f4262db827_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_12f4262db827_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_12f4262db827_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_12f4262db827_27, and_assoc]
example : (check_12f4262db827_27 false false false false false false false, check_12f4262db827_27 false false false false false false true, check_12f4262db827_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文
第三十七条　任何单位、组织和个人均有权投诉、举报违反《农村土地承包法》和本办法的行为。对投诉、举报案件，乡（镇）人民政府或者县级以上人民政府农业、林业等行政主管部门应当在7日内决定是否受理；不予受理的，应当书面告知理由。
日数余量 · 「7日内」
-/
def check_12f4262db827_37 := remaining .day 7
theorem rule_12f4262db827_37 (used : Nat) :
    (∃ r : Int, check_12f4262db827_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_12f4262db827_37 .day 6, check_12f4262db827_37 .day 7, check_12f4262db827_37 .day 8, check_12f4262db827_37 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文
第十四条　人民政府应当于本级人大常委会会议举行30日前，将决算草案及报告、本年度上一阶段国民经济和社会发展计划、预算的执行情况报告送交有关专门委员会或者人大常委会有关工作机构进行初步审查。
人民政府需要提请本级人大常委会审查和批准的计划、预算调整方案，财政超收收入使用方案，应当于人大常委会会议举行30日前送交有关专门委员会或者人大常委会有关工作机构进行初步审查。
有关专门委员会或者人大常委会有关工作机构应当在收到上列报告、草案、方案后5日内进行初审。对财政决算进行初审时，可以要求人民政府同时提交部门决算草案。初审情况应当及时回复本级人民政府。初审报告提交人大常委会审议。
人民政府应当于人大常委会会议举行7日前向人大常委会提交相关报告、草案和方案。
日数余量 · 「5日内」
-/
def check_2bb9efee1002_14 := remaining .day 5
theorem rule_2bb9efee1002_14 (used : Nat) :
    (∃ r : Int, check_2bb9efee1002_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_2bb9efee1002_14 .day 4, check_2bb9efee1002_14 .day 5, check_2bb9efee1002_14 .day 6, check_2bb9efee1002_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文
第三十一条　专门委员会或者人大常委会工作机构经审查认为报送备案审查或者建议审查的规范性文件存在本办法第三十条规定情形之一的，书面报告法制委员会、法制工作委员会审查确认后，作如下处理：
（一）向主任会议提出书面审查报告，经主任会议同意后，书面建议制定机关修改或者废止。制定机关应当在接到书面建议后60日内作出修改或者废止的决定，并将修改或者废止情况书面报告人大常委会。
（二）制定机关拒不修改或者废止的，由人大专门委员会或者人大常委会工作机构向主任会议提出撤销、部分撤销的议案或者建议，由主任会议决定提请本级人大常委会审议作出撤销或者部分撤销的决议、决定。
（三）属于要求审查的，应当将修改、废止或者撤销的情况，书面答复提出审查要求的机关。
日数余量 · 「60日内」
-/
def check_2bb9efee1002_31 := remaining .day 60
theorem rule_2bb9efee1002_31 (used : Nat) :
    (∃ r : Int, check_2bb9efee1002_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_2bb9efee1002_31 .day 59, check_2bb9efee1002_31 .day 60, check_2bb9efee1002_31 .day 61, check_2bb9efee1002_31 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文
第四十条　特定问题调查一般应当在调查委员会成立之日起90日内完成，涉及重大复杂问题的，经主任会议决定，可以延长60日。
特定问题调查委员会应当集体讨论问题，并及时向人大常委会提出调查报告。调查报告的内容应当包括调查过程、调查结论及其依据和处理建议等。调查委员会成员对调查结论和处理建议有不同意见的，可以在调查报告中写明。调查委员会成员应当在调查报告上署名。
日数余量 · 「90日内」
-/
def check_2bb9efee1002_40 := remaining .day 90
theorem rule_2bb9efee1002_40 (used : Nat) :
    (∃ r : Int, check_2bb9efee1002_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_2bb9efee1002_40 .day 89, check_2bb9efee1002_40 .day 90, check_2bb9efee1002_40 .day 91, check_2bb9efee1002_40 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文
第四十一条　人大常委会对监督法第四十四条所列国家机关工作人员，有下列情形之一的，可以行使撤职权：
（一）违法犯罪的；
（二）失职渎职或者滥用职权，造成严重后果的；
（三）拒不执行上级和本级人大及其常委会有关决议、决定的；
（四）其他依法应当撤职的行为。
任一情形 · 「人大常委会对监督法第四十四条所列国家机关工作人员，有下列情形之一的，可以行使撤职权：」
-/
def check_2bb9efee1002_41 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2bb9efee1002_41 (x1 x2 x3 x4 : Bool) :
    check_2bb9efee1002_41 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2bb9efee1002_41, and_assoc]
example : (check_2bb9efee1002_41 false false false false, check_2bb9efee1002_41 false false false true, check_2bb9efee1002_41 true false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文
第四十五条　人大常委会组成人员审议专项工作报告、计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告时提出的意见、建议，由有关专门委员会或者人大常委会有关工作机构在会议结束后10日内汇总整理，形成审议意见。
审议意见经人大常委会主任或者副主任签发后，由人大常委会办事机构书面交由本级人民政府、人民法院、人民检察院研究处理。有关的调研报告，视察报告，执法检查报告一并交办。
日数余量 · 「10日内」
-/
def check_2bb9efee1002_45 := remaining .day 10
theorem rule_2bb9efee1002_45 (used : Nat) :
    (∃ r : Int, check_2bb9efee1002_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2bb9efee1002_45 .day 9, check_2bb9efee1002_45 .day 10, check_2bb9efee1002_45 .day 11, check_2bb9efee1002_45 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文
第五十二条　受监督的国家机关、单位或者工作人员有下列行为之一的，依照本办法第五十三条的规定处理：
（一）拒绝执行上级和本级人大及其常委会决议、决定的；
（二）无正当理由拖延或者拒绝送交有关报告或者作虚假报告的；
（三）不在规定的期限内报告研究处理情况或决议、决定执行情况，或者拒绝研究处理人大常委会审议意见的；
（四）干扰或者拒绝执法检查、视察、调查研究、特定问题调查，或者无正当理由拒绝提供材料或者提供虚假材料的；
（五）不按照规定时限或者拒绝向人大常委会报送应当备案的规范性文件及其相关材料的；
（六）拒绝接受询问、质询，或者接受询问、质询时作虚假答复的；
（七）对质询案、撤职案提起人，或者对特定问题调查委员会成员进行打击报复的；
（八）其他妨碍人大常委会依法行使监督职权的。
任一情形 · 「受监督的国家机关、单位或者工作人员有下列行为之一的，依照本办法第五十三条的规定处理：」
-/
def check_2bb9efee1002_52 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2bb9efee1002_52 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2bb9efee1002_52 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2bb9efee1002_52, and_assoc]
example : (check_2bb9efee1002_52 false false false false false false false false, check_2bb9efee1002_52 false false false false false false false true, check_2bb9efee1002_52 true false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文
第二十二条　报纸、期刊、图书、音像制品等出版物违反本办法规定未使用或者未规范使用国家通用语言文字的，由新闻出版行政管理部门责令限期改正；逾期不改正的，根据情节轻重处以500元以上5000元以下罚款、停业整顿的行政处罚。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_93a2bf78f879_22 := inBand 50000 500000
theorem rule_93a2bf78f879_22 (fen : Nat) :
    check_93a2bf78f879_22 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_93a2bf78f879_22 49999, check_93a2bf78f879_22 50000, check_93a2bf78f879_22 500000, check_93a2bf78f879_22 500001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文
第三十条　本办法自2026年10月1日起施行。
施行日 · 「本办法自2026年10月1日起施行。」
-/
def check_99cf8c9b3150_30 := reached 20261001
theorem rule_99cf8c9b3150_30 (d : Nat) (h : check_99cf8c9b3150_30 d) (later : Nat) (le : d ≤ later) :
    check_99cf8c9b3150_30 later := reached_later h le
example : ¬ check_99cf8c9b3150_30 20260930 ∧ check_99cf8c9b3150_30 20261001 := by
  unfold check_99cf8c9b3150_30 reached
  decide

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文
第二十五条　职业中介机构不得有下列行为：
（一）提供虚假就业信息；
（二）超出许可范围经营；
（三）为无合法证照的用人单位提供职业中介服务；
（四）以暴力、欺诈、胁迫等方式进行职业中介活动；
（五）与用人单位恶意串通损害劳动者合法权益；
（六）伪造、涂改、转让职业中介许可证；
（七）扣押劳动者的居民身份证或者其他证件；
（八）介绍无相应职业资格证书人员从事国家规定实行就业准入制度的特殊工种；
（九）以担保或者其他名义向劳动者收取保证金、抵押金或者其他财物；
（十）其他违反法律、法规的职业中介活动。
禁止行为 · 「职业中介机构不得有下列行为：」
-/
def check_b63f335a2243_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_b63f335a2243_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_b63f335a2243_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_b63f335a2243_25, and_assoc]
example : (check_b63f335a2243_25 false false false false false false false false false false, check_b63f335a2243_25 false false false false false false false false false true, check_b63f335a2243_25 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文
第八条　罢免工会主席、副主席和经费审查委员会主任、副主任，应当提交会员大会或者会员代表大会审议，经全体会员或者全体代表的过半数通过，方可罢免。任何单位和个人不得擅自罢免。
工会会员十人以上联名，可以向同级工会或者上级工会提出罢免工会主席、副主席以及经费审查委员会主任、副主任的书面建议，同级或者上级工会应当在三十日内予以书面答复。
日数余量 · 「三十日内」
-/
def check_b30070b3e33a_8 := remaining .day 30
theorem rule_b30070b3e33a_8 (used : Nat) :
    (∃ r : Int, check_b30070b3e33a_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b30070b3e33a_8 .day 29, check_b30070b3e33a_8 .day 30, check_b30070b3e33a_8 .day 31, check_b30070b3e33a_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文
第三十三条　违反本规定，有下列情形之一的，工会有权提请人民政府或者劳动行政等有关部门依法处理，或者向人民法院提起诉讼：
（一）阻挠、限制和剥夺工会依法享有的民主选举、民主协商、民主决策、民主管理、民主监督权利的；
（二）阻挠工会帮助指导职工签订劳动合同，阻挠上级工会帮助指导下级工会平等协商、签订集体合同的；
（三）妨碍和阻挠上级工会帮助、指导职工筹建工会的；
（四）妨碍和阻挠工会依法行使劳动法律监督权的；
（五）妨碍和阻挠工会依法行使调查权的；
（六）其他侵犯工会合法权益的行为。
劳动行政部门或者其他有关部门接到工会申请后，应当在三十日内给予答复或者作出处理，并将处理结果书面通知工会。
日数余量 · 「三十日内」
-/
def check_b30070b3e33a_33 := remaining .day 30
theorem rule_b30070b3e33a_33 (used : Nat) :
    (∃ r : Int, check_b30070b3e33a_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b30070b3e33a_33 .day 29, check_b30070b3e33a_33 .day 30, check_b30070b3e33a_33 .day 31, check_b30070b3e33a_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第十条　政府采购实行集中采购和分散采购相结合。
集中采购包括通用类目录采购和部门集中类目录采购。属于集中采购通用类目录的项目，采购人可以在全省范围内择优选择集中采购机构委托代理。属于集中采购部门集中类目录的项目，采购人可以在全省范围内选择集中采购机构或者社会代理机构委托代理。
属于集中采购目录以外、采购限额标准以上的项目，可以分散采购。采购人应当依照法律、行政法规和本办法规定的采购方式和程序，自行组织采购或者委托集中采购机构、社会代理机构代理采购，并完整保存采购文件。
集中采购供货价格高于同一地区同期同一品牌，型号货物市场平均价格的，采购人可以向本级人民政府财政部门申请分散采购，但分散采购价格必须低于同一地区同期同一品牌、型号货物市场平均价格。财政部门应当在5个工作日内作出核准或者不予核准的决定。
采购人有权按照本条第二款、第三款的规定自行选择采购代理机构，任何单位和个人不得以任何方式为采购人指定采购代理机构。
工作日数余量 · 「5个工作日内」
-/
def check_fcd4a79e07d1_10 := remaining .workday 5
theorem rule_fcd4a79e07d1_10 (used : Nat) :
    (∃ r : Int, check_fcd4a79e07d1_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_fcd4a79e07d1_10 .workday 4, check_fcd4a79e07d1_10 .workday 5, check_fcd4a79e07d1_10 .workday 6, check_fcd4a79e07d1_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第十四条　采购人应当根据集中采购目录、采购限额标准和批复的政府采购项目及资金预算编制年度政府采购实施计划，报同级人民政府财政部门备案。
采购人编制年度政府采购实施计划，应当明确政府采购项目基本情况、采购方式、组织形式和预计采购时间等具体内容，并符合下列要求：
（一）项目和资金符合政府采购顶算；
（二）相同品目的项目归并编列；
（三）对采购价格、规格及技术要求等相关事项进行市场调查或者论证；
（四）预计采购时间与采购方式程序所需时间基本一致。
年度政府采购实施计划执行过程中，采购人对政府采购实施计划进行调整的，应当将调整后的年度政府采购实施计划重新报同级人民政府财政部门备案。
采购人实施具体采购项目前应当报同级人民政府财政部门核准。财政部门应当在5个工作日内作出核准或者不予核准的决定。
工作日数余量 · 「5个工作日内」
-/
def check_fcd4a79e07d1_14 := remaining .workday 5
theorem rule_fcd4a79e07d1_14 (used : Nat) :
    (∃ r : Int, check_fcd4a79e07d1_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_fcd4a79e07d1_14 .workday 4, check_fcd4a79e07d1_14 .workday 5, check_fcd4a79e07d1_14 .workday 6, check_fcd4a79e07d1_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第二十条　采用公开招标方式采购部门集中类目录和分散采购项目中属于国家、省、市、县、自治县重点项目或者采购金额较大项目的，货物、工程和服务的招标文件编制完成后，采购代理机构应当从专家库中抽取专家对招标文件进行评审，防止采购人以不合理条件限制或者排斥潜在投标人。
对招标文件的评审工作应当在5个工作日内完成。
工作日数余量 · 「5个工作日内」
-/
def check_fcd4a79e07d1_20 := remaining .workday 5
theorem rule_fcd4a79e07d1_20 (used : Nat) :
    (∃ r : Int, check_fcd4a79e07d1_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_fcd4a79e07d1_20 .workday 4, check_fcd4a79e07d1_20 .workday 5, check_fcd4a79e07d1_20 .workday 6, check_fcd4a79e07d1_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第二十一条　采购人采购公开招标限额标准以上的货物或者服务项目，有下列情形之一的，经县级以上人民政府财政部门批准，可以采用非公开招标采购方式：
（一）公开招标未能成立，且招标文件没有不合理条款、招标程序符合规定，重新公开招标将影响采购项目实施的；
（二）采购项目具有特殊性、符合资格条件供应商不足三家的；
（三）法律、法规规定的其他情形。
财政部门应当自收到申请之日起10个工作日内作出是否批准的决定。
工作日数余量 · 「自收到申请之日起10个工作日内」
-/
def check_fcd4a79e07d1_21 := remaining .workday 10
theorem rule_fcd4a79e07d1_21 (used : Nat) :
    (∃ r : Int, check_fcd4a79e07d1_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_fcd4a79e07d1_21 .workday 9, check_fcd4a79e07d1_21 .workday 10, check_fcd4a79e07d1_21 .workday 11, check_fcd4a79e07d1_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第二十四条　参加政府采购评审工作的人员不得有下列行为：
（一）私下接触供应商及有关单位；
（二）向外泄露评审情况和参与政府采购评审活动所获取的国家秘密、商业秘密；
（三）收受供应商及有关单位的财物或者牟取其他利益。
禁止行为 · 「参加政府采购评审工作的人员不得有下列行为：」
-/
def check_fcd4a79e07d1_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fcd4a79e07d1_24 (x1 x2 x3 : Bool) :
    check_fcd4a79e07d1_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fcd4a79e07d1_24, and_assoc]
example : (check_fcd4a79e07d1_24 false false false, check_fcd4a79e07d1_24 false false true, check_fcd4a79e07d1_24 true false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
