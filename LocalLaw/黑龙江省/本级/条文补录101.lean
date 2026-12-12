import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文
第二十八条　展览会、洽谈会、博览会等会展活动的举办者未查验参展者专利证书或者专利许可合同的，由专利管理部门给予警告、没收违法所得，并处以五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_5798946539f6_28 := ceilingMet 500000
theorem rule_5798946539f6_28 (actual : Nat) : check_5798946539f6_28 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_5798946539f6_28 499999, check_5798946539f6_28 500000, check_5798946539f6_28 500001) = (true, true, false) := by decide

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文
第六十条　违反本条例规定，未经省人民政府药品监督管理部门批准，擅自调剂使用医疗机构配制的中药制剂的，由县级以上人民政府药品监督管理部门责令改正，没收违法调剂的中药制剂和违法所得，并处调剂中药制剂货值金额二倍以上五倍以下罚款；情节严重的，处调剂中药制剂货值金额五倍以上十五倍以下罚款，货值金额不足五万元的，按五万元计算，其主要负责人员和其他直接责任人员五年内不得从事中医药相关活动。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_ff926fcc50f5_60 := scaledBand 2 5
theorem rule_ff926fcc50f5_60 (base paid : Nat) :
    check_ff926fcc50f5_60 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_ff926fcc50f5_60 101 201, check_ff926fcc50f5_60 101 202, check_ff926fcc50f5_60 101 505, check_ff926fcc50f5_60 101 506, check_ff926fcc50f5_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文
第八条　乡镇人民代表大会会议每年至少举行一次。没有选举事项时，会期不少于一天；有选举事项时，会期不少于两天。
经过五分之一以上代表提议，可以临时召集本级人民代表大会会议。
数量下限 · 「不少于一天」
-/
def check_a5e50f10c443_8 := floorMet 1
theorem rule_a5e50f10c443_8 (actual : Nat) : check_a5e50f10c443_8 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a5e50f10c443_8 0, check_a5e50f10c443_8 1, check_a5e50f10c443_8 2) = (false, true, true) := by decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文
第十二条　乡镇人民代表大会进行选举和通过决议，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a5e50f10c443_12 := moreThanHalf
theorem rule_a5e50f10c443_12 (total yes : Nat) :
    check_a5e50f10c443_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a5e50f10c443_12 6 3, check_a5e50f10c443_12 6 4, check_a5e50f10c443_12 5 3, check_a5e50f10c443_12 5 6, check_a5e50f10c443_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文
第二十四条　主席团每个季度至少召开一次会议。主席团会议须全体成员的过半数出席，方能举行。
过半数 · 「过半数」
-/
def check_a5e50f10c443_24 := moreThanHalf
theorem rule_a5e50f10c443_24 (total yes : Nat) :
    check_a5e50f10c443_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a5e50f10c443_24 6 3, check_a5e50f10c443_24 6 4, check_a5e50f10c443_24 5 3, check_a5e50f10c443_24 5 6, check_a5e50f10c443_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文
第三十四条　乡镇人民代表大会代表受选民的监督，选民有权随时罢免自己选出的代表。罢免乡镇人民代表大会代表由原选区选民三十人以上联名，向县级人民代表大会常务委员会书面提出罢免要求。
罢免要求应当写明罢免理由。被提出罢免的代表有权在选民会议上提出申辩意见，也可以书面提出申辩意见。
表决罢免要求，由县级的人民代表大会常务委员会派有关负责人员主持。
罢免代表采用无记名投票的表决方式。
罢免代表，须经原选区过半数的选民通过。
过半数 · 「过半数」
-/
def check_a5e50f10c443_34 := moreThanHalf
theorem rule_a5e50f10c443_34 (total yes : Nat) :
    check_a5e50f10c443_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a5e50f10c443_34 6 3, check_a5e50f10c443_34 6 4, check_a5e50f10c443_34 5 3, check_a5e50f10c443_34 5 6, check_a5e50f10c443_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文
第三十五条　乡镇人民代表大会代表可以向本级人民代表大会书面提出辞职。乡镇人民代表大会接受辞职，须经人民代表大会过半数的代表通过；接受辞职的，应当予以公告。
过半数 · 「过半数」
-/
def check_a5e50f10c443_35 := moreThanHalf
theorem rule_a5e50f10c443_35 (total yes : Nat) :
    check_a5e50f10c443_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a5e50f10c443_35 6 3, check_a5e50f10c443_35 6 4, check_a5e50f10c443_35 5 3, check_a5e50f10c443_35 5 6, check_a5e50f10c443_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文
第二十九条　召开专门委员会会议的日期、议题应当提前五个工作日通知专门委员会组成人员，同时送达相关材料。
提前量 · 「提前五个工作日」
-/
def check_0637f9d1bc83_29 := leadDifference 5
theorem rule_0637f9d1bc83_29 (actual : Nat) : check_0637f9d1bc83_29 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_0637f9d1bc83_29 4, check_0637f9d1bc83_29 5, check_0637f9d1bc83_29 6) = (-1, 0, 1) := by decide

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文
第十七条　对代表建议、批评和意见应当按照以下规定办理：
（一）在省人民代表大会举行会议前收集的代表建议、批评和意见，一般应在会议期间办结并答复代表，对问题比较复杂，会议期间确实难以作出答复的，可以在会后一个月内答复;
（二）对代表提出的建议、批评和意见，承办单位应当在交办之日起三个月内，至迟不超过六个月，予以答复，对情况比较复杂，在限期内办理答复有困难的，应当先向代表说明情况，待办理工作结束后，再作正式答复，但延期最长不超过一个月;
（三）对代表直通建议，承办单位应当在交办之日起一个月内，予以答复；
（四）对代表联名提出的建议、批评和意见，应逐人答复代表;
（五）对内容相同的代表建议、批评和意见，可以并案办理，分别答复代表;
（六）答复代表建议、批评和意见的复文应当做到格式规范、表达准确、文字精炼、态度诚恳，并经承办单位负责人审核签发;
（七）办理代表建议、批评和意见的复文应当抄报省人大人事委员会，属于省人民政府所属承办部门的，还应当抄报省人民政府办公厅;
（八）承办单位应当加强同代表的联系，主动与代表沟通情况，并通过走访、座谈、信函等形式，征询代表对办理情况的意见。
数量上限 · 「不超过六个月」
-/
def check_9ec88050963a_17 := ceilingMet 6
theorem rule_9ec88050963a_17 (actual : Nat) : check_9ec88050963a_17 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_9ec88050963a_17 5, check_9ec88050963a_17 6, check_9ec88050963a_17 7) = (true, true, false) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文
第四十五条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
审议中意见较多的，经主席团决定，表决前由法制委员会在全体会议上汇报审议修改情况并提出法规草案表决稿。
过半数 · 「过半数」
-/
def check_56ec4f7d4708_45 := moreThanHalf
theorem rule_56ec4f7d4708_45 (total yes : Nat) :
    check_56ec4f7d4708_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_56ec4f7d4708_45 6 3, check_56ec4f7d4708_45 6 4, check_56ec4f7d4708_45 5 3, check_56ec4f7d4708_45 5 6, check_56ec4f7d4708_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文
第五十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议初次审议后，将法规草案修改文稿向相关领域的全国和省人民代表大会代表征求意见，并向社会公布，但经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于15个工作日。
数量下限 · 「不少于15个工作日」
-/
def check_56ec4f7d4708_59 := floorMet 15
theorem rule_56ec4f7d4708_59 (actual : Nat) : check_56ec4f7d4708_59 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_56ec4f7d4708_59 14, check_56ec4f7d4708_59 15, check_56ec4f7d4708_59 16) = (false, true, true) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文
第七十二条　常务委员会表决法规案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_56ec4f7d4708_72 := moreThanHalf
theorem rule_56ec4f7d4708_72 (total yes : Nat) :
    check_56ec4f7d4708_72 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_56ec4f7d4708_72 6 3, check_56ec4f7d4708_72 6 4, check_56ec4f7d4708_72 5 3, check_56ec4f7d4708_72 5 6, check_56ec4f7d4708_72 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文
第九十四条　地方性法规解释草案表决稿由常务委员会组成人员的过半数通过，以常务委员会公告形式公布并按规定备案。
过半数 · 「过半数」
-/
def check_56ec4f7d4708_94 := moreThanHalf
theorem rule_56ec4f7d4708_94 (total yes : Nat) :
    check_56ec4f7d4708_94 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_56ec4f7d4708_94 6 3, check_56ec4f7d4708_94 6 4, check_56ec4f7d4708_94 5 3, check_56ec4f7d4708_94 5 6, check_56ec4f7d4708_94 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文
第二十一条　省人大常委会对人事任免案、撤职案、人事委员会的审议报告，采用无记名按表决器等方式逐人表决，根据情况也可以合并表决，以常委会全体组成人员的过半数通过。任职、免职和撤职的时间以常委会会议通过之日为准，并记入本人档案。
省人大常委会会议通过的任免和撤职的决定应当公开发布，并书面通知提请机关。任命的国家机关工作人员，在未经常委会会议通过之前，不得到职。
过半数 · 「过半数」
-/
def check_95416d903dba_21 := moreThanHalf
theorem rule_95416d903dba_21 (total yes : Nat) :
    check_95416d903dba_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_95416d903dba_21 6 3, check_95416d903dba_21 6 4, check_95416d903dba_21 5 3, check_95416d903dba_21 5 6, check_95416d903dba_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6
原文
第二条　凡在本省行政区域内年满十八周岁并具有完全民事行为能力的中国公民，均可申请旁听省人大常委会会议。依法被限制人身自由或者被剥夺政治权利的人除外。
年满周岁 · 「年满十八周岁」
-/
def check_1dfa7aa0849b_2 := floorMet 18
theorem rule_1dfa7aa0849b_2 (actual : Nat) : check_1dfa7aa0849b_2 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_1dfa7aa0849b_2 17, check_1dfa7aa0849b_2 18, check_1dfa7aa0849b_2 19) = (false, true, true) := by decide

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文
第五条　地区人大工委实行民主集中制原则，充分发扬民主，集体行使职权。
地区人大工委决定事项以全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_4327833460a0_5 := moreThanHalf
theorem rule_4327833460a0_5 (total yes : Nat) :
    check_4327833460a0_5 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4327833460a0_5 6 3, check_4327833460a0_5 6 4, check_4327833460a0_5 5 3, check_4327833460a0_5 5 6, check_4327833460a0_5 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文
第七条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_7e6495edd671_7 := moreThanHalf
theorem rule_7e6495edd671_7 (total yes : Nat) :
    check_7e6495edd671_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7e6495edd671_7 6 3, check_7e6495edd671_7 6 4, check_7e6495edd671_7 5 3, check_7e6495edd671_7 5 6, check_7e6495edd671_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文
第五十一条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_7e6495edd671_51 := moreThanHalf
theorem rule_7e6495edd671_51 (total yes : Nat) :
    check_7e6495edd671_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7e6495edd671_51 6 3, check_7e6495edd671_51 6 4, check_7e6495edd671_51 5 3, check_7e6495edd671_51 5 6, check_7e6495edd671_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文
第六条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_812790524f39_6 := fractionMin 2 3
theorem rule_812790524f39_6 (total part : Nat) :
    check_812790524f39_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_812790524f39_6 3 1, check_812790524f39_6 3 2, check_812790524f39_6 3 3, check_812790524f39_6 0 0, check_812790524f39_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文
第十五条　省人民代表大会会议举行前，召开预备会议，选举主席团和秘书长、通过会议议程和关于会议其他准备事项的决定。
预备会议由省人民代表大会常务委员会主持。省人民代表大会第一次会议的预备会议，由上届省人民代表大会常务委员会主持。
预备会议选举主席团和秘书长、通过有关事项的决定，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_812790524f39_15 := moreThanHalf
theorem rule_812790524f39_15 (total yes : Nat) :
    check_812790524f39_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_812790524f39_15 6 3, check_812790524f39_15 6 4, check_812790524f39_15 5 3, check_812790524f39_15 5 6, check_812790524f39_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文
第十六条　主席团主持省人民代表大会会议。
主席团会议应当有三分之二以上的主席团成员出席，始得举行。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_812790524f39_16 := moreThanHalf
theorem rule_812790524f39_16 (total yes : Nat) :
    check_812790524f39_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_812790524f39_16 6 3, check_812790524f39_16 6 4, check_812790524f39_16 5 3, check_812790524f39_16 5 6, check_812790524f39_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文
第三十五条　在省人民代表大会闭会期间，向省人民代表大会提出法规案，依据《黑龙江省人民代表大会及其常务委员会立法条例》进行。
省人民代表大会常务委员会对准备提请会议审议的法规案，应当将法规草案向社会公布，广泛征求意见，经主任会议决定不予公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_812790524f39_35 := floorMet 30
theorem rule_812790524f39_35 (actual : Nat) : check_812790524f39_35 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_812790524f39_35 29, check_812790524f39_35 30, check_812790524f39_35 31) = (false, true, true) := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文
第四十八条　省人民代表大会换届选举本级国家机关领导人员、选举全国人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_812790524f39_48 := floorMet 2
theorem rule_812790524f39_48 (actual : Nat) : check_812790524f39_48 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_812790524f39_48 1, check_812790524f39_48 2, check_812790524f39_48 3) = (false, true, true) := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文
第六十五条　大会全体会议进行表决，由全体代表的过半数通过。 
表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_812790524f39_65 := moreThanHalf
theorem rule_812790524f39_65 (total yes : Nat) :
    check_812790524f39_65 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_812790524f39_65 6 3, check_812790524f39_65 6 4, check_812790524f39_65 5 3, check_812790524f39_65 5 6, check_812790524f39_65 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文
第九条　召开职工代表大会会议应当有三分之二以上的职工代表出席。
职工代表大会进行表决和选举时，应当采用无记名投票方式，并获得全体职工代表过半数赞成票通过。
过半数 · 「过半数」
-/
def check_6093593b1cdf_9 := moreThanHalf
theorem rule_6093593b1cdf_9 (total yes : Nat) :
    check_6093593b1cdf_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6093593b1cdf_9 6 3, check_6093593b1cdf_9 6 4, check_6093593b1cdf_9 5 3, check_6093593b1cdf_9 5 6, check_6093593b1cdf_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文
第十七条　职工代表的选举，以分公司或者分厂、车间或者工段、班组或者科室等为选区进行，选举时应当有本选区三分之二以上的职工参加。
职工代表候选人由本选区职工直接提名，候选人应当多于本选区应选人数并根据得票多少的顺序当选为职工代表。
职工代表候选人可以发表竞选演说，回答职工提出的问题，但其内容不得违背国家的政策、法律和法规。
比例下限 · 「三分之二以上」
-/
def check_6093593b1cdf_17 := fractionMin 2 3
theorem rule_6093593b1cdf_17 (total part : Nat) :
    check_6093593b1cdf_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_6093593b1cdf_17 3 1, check_6093593b1cdf_17 3 2, check_6093593b1cdf_17 3 3, check_6093593b1cdf_17 0 0, check_6093593b1cdf_17 3 4) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第二十二条　经业主大会同意，业主委员会可以聘用专职人员负责办理业主委员会日常事务和财务工作，协调解决业主投诉等工作。
聘用的专职人员应当接受业主委员会领导、监督和管理，在业主委员会授权范围内开展工作。
聘用专职人员的薪酬标准不得低于当地最低工资标准；业主委员会按照合同约定，决定对聘用的专职人员减薪或者解聘的，应当经半数以上成员同意。
比例下限 · 「半数以上」
-/
def check_e2ed5c52b1e0_22 := fractionMin 1 2
theorem rule_e2ed5c52b1e0_22 (total part : Nat) :
    check_e2ed5c52b1e0_22 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_e2ed5c52b1e0_22 2 0, check_e2ed5c52b1e0_22 2 1, check_e2ed5c52b1e0_22 2 2, check_e2ed5c52b1e0_22 0 0, check_e2ed5c52b1e0_22 2 3) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第二十三条　除首次业主大会会议外，业主大会、业主委员会的工作经费和业主委员会成员的工作补贴以及聘用专职人员的薪酬，从物业共用部位、共用设施设备经营收益中列支，或者由全体业主分摊，具体办法和标准由业主大会决定。
业主委员会应当在物业管理区域显著位置公示工作经费和工作补贴的筹集、使用和管理情况，每年不少于两次，每次公示期不少于十日。公示期满后，业主可以在业主委员会办公场所随时查阅。
数量下限 · 「不少于两次」
-/
def check_e2ed5c52b1e0_23 := floorMet 2
theorem rule_e2ed5c52b1e0_23 (actual : Nat) : check_e2ed5c52b1e0_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e2ed5c52b1e0_23 1, check_e2ed5c52b1e0_23 2, check_e2ed5c52b1e0_23 3) = (false, true, true) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第二十八条　有下列情形之一的，街道办事处或者乡镇人民政府负责组建物业管理委员会，业主自行管理的除外：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但因各种原因未成立的；
（三）业主大会会议召开后，未能选举产生业主委员会的；
（四）需要重新选举业主委员会，经物业所在地街道办事处或者乡镇人民政府指导、协助后仍不能选举产生业主委员会的。
物业管理委员会作为临时机构，依据本条例承担业主委员会相关职责，组织业主共同决定物业管理事项。在征求业主意见的基础上，组织业主选聘、解聘物业服务人，代表业主与物业服务人订立期限一般不超过三年的书面物业服务合同，并推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
物业管理委员会自业主大会依法选举产生业主委员会之日起停止履行职责，并在与业主委员会办理移交手续后解散。
数量上限 · 「不超过三年」
-/
def check_e2ed5c52b1e0_28 := ceilingMet 3
theorem rule_e2ed5c52b1e0_28 (actual : Nat) : check_e2ed5c52b1e0_28 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_e2ed5c52b1e0_28 2, check_e2ed5c52b1e0_28 3, check_e2ed5c52b1e0_28 4) = (true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第四十四条　业主应当按照物业服务合同的约定交纳物业费，物业服务人应当按照物业服务合同的约定提供相应的服务。物业服务人已经按照约定和有关规定提供服务的，业主不得以未接受或者无需接受相关物业服务为由拒绝支付物业费。
业主违反约定逾期不支付物业费的，物业服务人可以催告其在合理期限内支付；合理期限届满仍不支付的，物业服务人可以申请街道办事处、乡镇人民政府进行调解，也可以依法提起诉讼或者申请仲裁。物业服务人不得采取停止供电、供水、供热、供气的方式，也不得采取限制业主进出小区、入户、使用电梯以及车辆进出车位等其他方式催交物业费。
业主违反约定逾期不支付物业费超过三个月，且经两次以上催告仍不支付的，物业服务人可以根据管理规约的规定对相关业主，在物业管理区域显著位置公示。
物业服务人可以根据物业服务合同约定预收物业费，预收期限最长不得超过一年。
业主转让物业时，转让双方应当对物业费的结算作出约定，并告知物业服务人。
数量上限 · 「最长不得超过一年」
-/
def check_e2ed5c52b1e0_44 := ceilingMet 1
theorem rule_e2ed5c52b1e0_44 (actual : Nat) : check_e2ed5c52b1e0_44 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e2ed5c52b1e0_44 0, check_e2ed5c52b1e0_44 1, check_e2ed5c52b1e0_44 2) = (true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第五十二条　物业管理区域出现突发失管、弃管状态时，街道办事处或者乡镇人民政府应当组织确定应急物业服务单位，提供维持业主基本生活服务事项的应急服务，并公示应急服务的内容、期限、费用等相关情况。应急服务期限不得超过十二个月，费用由全体业主承担。
在应急服务期间，街道办事处、乡镇人民政府应当推动成立或者改选业主委员会；应急服务期满后仍未成立或者改选业主委员会的，街道办事处、乡镇人民政府应当组建物业管理委员会。
数量上限 · 「不得超过十二个月」
-/
def check_e2ed5c52b1e0_52 := ceilingMet 12
theorem rule_e2ed5c52b1e0_52 (actual : Nat) : check_e2ed5c52b1e0_52 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_e2ed5c52b1e0_52 11, check_e2ed5c52b1e0_52 12, check_e2ed5c52b1e0_52 13) = (true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第五十八条　物业管理区域内，规划用于停放汽车的车位、车库应当首先满足业主的需要。用于出售的，应当出售给本物业管理区域内的业主；不能出售或者尚未售出的，应当提供给本物业管理区域内的业主使用。满足业主需要后仍有空余的，可以出租给物业管理区域外的其他人，每次期限不超过六个月。
物业管理区域内依法配建的人防工程，用作车位、车库或者储藏室的，应当按照设计文件实地标注，并向全体业主开放。建设单位不得将其出售、附赠，收取的停车费、租金应当保障人防工程的维护管理和停车管理的必要支出。法律、法规另有规定的，从其规定。
同一物业管理区域内全部建设项目竣工验收五年后未售出的地下车位、车库，可以整体转让给专业资产管理公司，由其统一出租经营或者出售给业主。
数量上限 · 「不超过六个月」
-/
def check_e2ed5c52b1e0_58 := ceilingMet 6
theorem rule_e2ed5c52b1e0_58 (actual : Nat) : check_e2ed5c52b1e0_58 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e2ed5c52b1e0_58 5, check_e2ed5c52b1e0_58 6, check_e2ed5c52b1e0_58 7) = (true, true, false) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第七十二条　违反本条例规定，业主未交存首期维修资金，建设单位将房屋交付买受人的，由市、县级物业行政主管部门责令限期改正；逾期不改正的，处以三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_e2ed5c52b1e0_72 := ceilingMet 3000000
theorem rule_e2ed5c52b1e0_72 (actual : Nat) : check_e2ed5c52b1e0_72 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_e2ed5c52b1e0_72 2999999, check_e2ed5c52b1e0_72 3000000, check_e2ed5c52b1e0_72 3000001) = (true, true, false) := by decide

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文
第二十二条　普通中小学、职业中学应当每天安排1次课间操和眼保健操。学生课外体育活动每天不得少于1小时（含体育课）。学校应当组织住校生出早操。学校应当创造条件组织残疾学生开展适合其特点的体育活动。学校在冬季应当开设以冰雪运动为主要内容的体育课，每周不少于2课时。
数量下限 · 「不得少于1小时」
-/
def check_bb38994544c2_22 := floorMet 1
theorem rule_bb38994544c2_22 (actual : Nat) : check_bb38994544c2_22 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_bb38994544c2_22 0, check_bb38994544c2_22 1, check_bb38994544c2_22 2) = (false, true, true) := by decide

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文
第三十九条　违反本条例第三十一条第二款规定，水泥生产企业未缴纳专项资金或者建设单位在办理施工许可证前未预缴专项资金的，由散装水泥行政主管部门委托其所属的散装水泥管理机构责令补缴，并按日加收应缴未缴专项资金万分之五的滞纳金；拒缴专项资金的，处以拒缴专项资金一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_7511d632e827_39 := scaledBand 1 3
theorem rule_7511d632e827_39 (base paid : Nat) :
    check_7511d632e827_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_7511d632e827_39 101 100, check_7511d632e827_39 101 101, check_7511d632e827_39 101 303, check_7511d632e827_39 101 304, check_7511d632e827_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文
第十三条　国家设立的研究开发机构、高等学校对其持有的科技成果可以自主决定科技成果的使用、处置和收益，但法律、行政法规另有规定的除外。
前款规定的科技成果，不得涉及国防、国家安全、国家利益和重大社会公共利益。
国家设立的研究开发机构、高等学校持有的科技成果，应当通过协议定价、在技术交易市场挂牌交易、拍卖等方式确定价格；通过协议定价的，应当在本单位公示有关科技成果的名称等拟交易信息和拟交易价格，公示时间不得少于十五日，并公开异议处理程序和办法。
数量下限 · 「不得少于十五日」
-/
def check_e2406d99cb28_13 := floorMet 15
theorem rule_e2406d99cb28_13 (actual : Nat) : check_e2406d99cb28_13 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_e2406d99cb28_13 14, check_e2406d99cb28_13 15, check_e2406d99cb28_13 16) = (false, true, true) := by decide

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文
第三十六条　职务科技成果转化后，科技成果完成单位应当按照本单位规定或者与科技人员约定的奖励、报酬的方式和数额，对完成、转化该项科技成果做出重要贡献的人员给予奖励和报酬。无规定且未与科技人员约定奖励、报酬的方式和数额的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：
（一）将该项职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；
（二）利用该项职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；
（三）将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之五的比例；
（四）在科技成果转化工作中开展技术开发、技术服务、技术咨询的，从技术合同净收入中提取不低于百分之七十的比例。
国家设立的研究开发机构、高等学校规定或者与科技人员约定奖励和报酬的方式和数额应当符合前款第一项至第四项规定的标准。
国有企业、事业单位依照本条例规定对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额，但不受当年本单位工资总额限制、不纳入本单位工资总额基数。
比例下限 · 「不低于百分之五」
-/
def check_e2406d99cb28_36 := fractionMin 5 100
theorem rule_e2406d99cb28_36 (total part : Nat) :
    check_e2406d99cb28_36 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_e2406d99cb28_36 100 4, check_e2406d99cb28_36 100 5, check_e2406d99cb28_36 100 6, check_e2406d99cb28_36 0 0, check_e2406d99cb28_36 100 101) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文
第四条　本省行政区域内，年满十八周岁至六十周岁的男性适龄公民和年满十八周岁至五十五周岁的女性适龄公民，除丧失劳动能力外，应当按照本条例的规定履行植树义务。
年满十一周岁不满十八周岁的未成年人，可以根据实际情况，有组织地就近参加力所能及的义务植树活动。
其他人员自愿参加义务植树的，应当予以鼓励。
年满周岁 · 「年满十一周岁」
-/
def check_b4b01a578af5_4 := floorMet 11
theorem rule_b4b01a578af5_4 (actual : Nat) : check_b4b01a578af5_4 actual = true ↔ 11 - actual = 0 :=
  floor_gap 11 actual
example : (check_b4b01a578af5_4 10, check_b4b01a578af5_4 11, check_b4b01a578af5_4 12) = (false, true, true) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文
第四十四条　违反本条例的限期整改的期限，不得超过十五日；停业整顿的期限为十五日以上六个月以下。
数量上限 · 「不得超过十五日」
-/
def check_864f6caba34a_44 := ceilingMet 15
theorem rule_864f6caba34a_44 (actual : Nat) : check_864f6caba34a_44 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_864f6caba34a_44 14, check_864f6caba34a_44 15, check_864f6caba34a_44 16) = (true, true, false) := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文
第二十三条　安全技术防范系统获取的视频、音频信息资料留存时限不得少于三十日。国家另有规定的，从其规定。
数量下限 · 「不得少于三十日」
-/
def check_4291c2ce2b84_23 := floorMet 30
theorem rule_4291c2ce2b84_23 (actual : Nat) : check_4291c2ce2b84_23 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4291c2ce2b84_23 29, check_4291c2ce2b84_23 30, check_4291c2ce2b84_23 31) = (false, true, true) := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文
第二十六条　县级以上人民政府公安机关等有关部门工作人员在查看、复制、调取安全技术防范系统信息时，应当遵守下列规定：
（一）工作人员不得少于二人；
（二）出示工作证件和单位证明文件；
（三）履行相关登记手续。
数量下限 · 「不得少于二人」
-/
def check_4291c2ce2b84_26 := floorMet 2
theorem rule_4291c2ce2b84_26 (actual : Nat) : check_4291c2ce2b84_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4291c2ce2b84_26 1, check_4291c2ce2b84_26 2, check_4291c2ce2b84_26 3) = (false, true, true) := by decide

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文
第九条　规划和新建村镇、开发区、学校和货物集散地、大型商业网点、农贸市场等公共场所，与公路建筑控制区边界外缘的距离应符合下列标准，并尽可能在公路一侧建设：
（一）国道、省道不少于五十米；
（二）县道、乡道不少于二十米。
数量下限 · 「不少于五十米」
-/
def check_847340ced319_9 := floorMet 50
theorem rule_847340ced319_9 (actual : Nat) : check_847340ced319_9 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_847340ced319_9 49, check_847340ced319_9 50, check_847340ced319_9 51) = (false, true, true) := by decide

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文
第二十一条　县级以上人民政府应根据保障公路运行安全和节约用地的原则以及公路发展的需要，组织有关部门划定公路建筑控制区的范围。
公路建筑控制区的范围，从公路用地外缘起向外的距离标准为：
（一）国道不少于二十米；
（二）省道不少于十五米；
（三）县道不少于十米；
（四）乡道不少于五米。
属于高速公路的，公路建筑控制区的范围从公路用地外缘起向外的距离标准不少于三十米。
公路弯道内侧、互通立交以及平面交叉道口的建筑控制区范围根据安全视距等要求确定。
数量下限 · 「不少于二十米」
-/
def check_847340ced319_21 := floorMet 20
theorem rule_847340ced319_21 (actual : Nat) : check_847340ced319_21 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_847340ced319_21 19, check_847340ced319_21 20, check_847340ced319_21 21) = (false, true, true) := by decide

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文
第三十八条　违反本条例规定，有下列行为之一的，由交通主管部门责令停止违法行为，限期改正并给予下列处罚:
（一）承包单位将承包的工程转包或违法分包的，责令改正，没收违法所得，对勘察、设计单位处合同约定的勘察费、设计费百分之二十五以上百分之五十以下的罚款；对施工单位处工程合同价款百分之零点五以上百分之一以下的罚款；可责令停业整顿，降低资质等级；情节严重的，吊销资质证书；
（二） 工程监理单位转让工程监理业务的，责令改正，没收违法所得，处合同约定的监理酬金百分之二十五以上百分之五十以下的罚款；可责令停业整顿，降低资质等级；情节严重的，吊销资质证书；
（三）施工单位不服从监理，违章作业，偷工减料或采用不合格的材料，造成工程质量和人身伤亡事故的，除按国家有关规定处罚外，应依照法律规定赔偿建设单位的经济损失；
（四）违反法律或国务院有关规定，擅自在公路上设卡、收费的，由交通主管部门责令停止违法行为，没收违法所得，可处违法所得三倍以下的罚款，没有违法所得的，可处二万元以下的罚款;对负有直接责任的主管人员和其他直接责任人员，依法给予处分。
罚款上限 · 「二万元以下的罚款」
-/
def check_847340ced319_38 := ceilingMet 2000000
theorem rule_847340ced319_38 (actual : Nat) : check_847340ced319_38 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_847340ced319_38 1999999, check_847340ced319_38 2000000, check_847340ced319_38 2000001) = (true, true, false) := by decide

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文
第十一条　设立内部审计机构的单位，审计人员不得少于二人。
资产总额一亿元以上的单位，应当设立审计委员会。审计委员会主任由单位负责人或者总审计师担任。审计委员会主要负责审理、审定审计事项的结论性意见、内部处理决定和建议等。
数量下限 · 「不得少于二人」
-/
def check_b8a8b0246b34_11 := floorMet 2
theorem rule_b8a8b0246b34_11 (actual : Nat) : check_b8a8b0246b34_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b8a8b0246b34_11 1, check_b8a8b0246b34_11 2, check_b8a8b0246b34_11 3) = (false, true, true) := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文
第二十四条　农村公路养护工程和改建工程，应当由农村公路管理机构按照规范和标准进行设计，履行建设程序，并按照有关规定进行验收。
农村公路养护工程，应当按照路段或者区域通过招标或者其他竞争方式，择优选择专业化施工单位。
农村公路养护工程，应当实行工程监理制度和质量保修制度，保修期限不少于一年。
数量下限 · 「不少于一年」
-/
def check_9f51e910a6a9_24 := floorMet 1
theorem rule_9f51e910a6a9_24 (actual : Nat) : check_9f51e910a6a9_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_9f51e910a6a9_24 0, check_9f51e910a6a9_24 1, check_9f51e910a6a9_24 2) = (false, true, true) := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文
第二十九条　村道两侧自公路用地外缘起按照不少于5米划定农村公路建筑控制区，具体范围由县级人民政府依法划定并公告。
数量下限 · 「不少于5米」
-/
def check_9f51e910a6a9_29 := floorMet 5
theorem rule_9f51e910a6a9_29 (actual : Nat) : check_9f51e910a6a9_29 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_9f51e910a6a9_29 4, check_9f51e910a6a9_29 5, check_9f51e910a6a9_29 6) = (false, true, true) := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文
第四十三条　违反本条例规定，有下列行为之一的，由农村公路管理机构责令限期拆除，处以一万元以下罚款；逾期不拆除的，由农村公路管理机构拆除，有关费用由建筑者、构筑者承担：
（一）在村道建筑控制区内修建建筑物或者地面构筑物的；
（二）擅自在村道用地范围内设置公路标志以外的其他标志的。
罚款上限 · 「一万元以下罚款」
-/
def check_9f51e910a6a9_43 := ceilingMet 1000000
theorem rule_9f51e910a6a9_43 (actual : Nat) : check_9f51e910a6a9_43 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_9f51e910a6a9_43 999999, check_9f51e910a6a9_43 1000000, check_9f51e910a6a9_43 1000001) = (true, true, false) := by decide

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文
第三十七条　违反本条例第九条、第二十条规定，从事农村可再生能源产品的生产经营或者引进省外农村可再生能源开发利用的新技术未予备案的，由农业行政主管部门责令限期改正；逾期不改正的，处以一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_fbffbd5cd8bd_37 := ceilingMet 100000
theorem rule_fbffbd5cd8bd_37 (actual : Nat) : check_fbffbd5cd8bd_37 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_fbffbd5cd8bd_37 99999, check_fbffbd5cd8bd_37 100000, check_fbffbd5cd8bd_37 100001) = (true, true, false) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第十二条　股权设置可以分为集体股和成员股。集体股占农村集体经济组织总股权的比例不超过百分之三十。是否设置集体股以及集体股占农村集体经济组织总股权的具体比例，由本集体经济组织成员民主讨论决定。
集体股的收益主要用于发展集体经济、社会保障支出、必要的公益性支出和增加集体积累以及处置遗留问题、化解村级债务。
比例上限 · 「不超过百分之三十」
-/
def check_dfdb2f762c2a_12 := fractionMax 30 100
theorem rule_dfdb2f762c2a_12 (total part : Nat) :
    check_dfdb2f762c2a_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 30 * total = 0 :=
  fraction_max_excess 30 100 total part
example : (check_dfdb2f762c2a_12 100 29, check_dfdb2f762c2a_12 100 30, check_dfdb2f762c2a_12 100 31, check_dfdb2f762c2a_12 0 0, check_dfdb2f762c2a_12 100 101) =
    (true, true, false, false, false) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第十五条　成员较多的，可以由成员大会选举产生成员代表，组成成员代表大会。是否成立成员代表大会由章程规定。
成员代表应当为年满十八周岁，人数为二十一人至六十一人的单数。代表构成应当兼顾年龄、性别、近亲属等因素，每户最多一名，保证成员代表的广泛性。成员代表出现空缺时，应当及时补选。
年满周岁 · 「年满十八周岁」
-/
def check_dfdb2f762c2a_15 := floorMet 18
theorem rule_dfdb2f762c2a_15 (actual : Nat) : check_dfdb2f762c2a_15 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_dfdb2f762c2a_15 17, check_dfdb2f762c2a_15 18, check_dfdb2f762c2a_15 19) = (false, true, true) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第四十二条　农村集体经济组织应当采取设置固定的公示栏等多种方式，每季度公开一次财务情况，重大事项随时公开，公开期限不得少于七日，接受成员监督。
财务公开信息应当由理事长、监事长和会计签字确认。
数量下限 · 「不得少于七日」
-/
def check_dfdb2f762c2a_42 := floorMet 7
theorem rule_dfdb2f762c2a_42 (actual : Nat) : check_dfdb2f762c2a_42 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_dfdb2f762c2a_42 6, check_dfdb2f762c2a_42 7, check_dfdb2f762c2a_42 8) = (false, true, true) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文
第四十三条　监事会应当对本集体经济组织的经济活动进行监督，年终形成监督报告并向全体成员公开，公开期限不得少于七日。
监事开展监督时，不得借审查财务之机隐匿、篡改、毁损财务资料，不得擅自公布财务信息。
监事会行使监督权与理事会发生争议时，有权召集成员大会或者成员代表大会讨论决定。
数量下限 · 「不得少于七日」
-/
def check_dfdb2f762c2a_43 := floorMet 7
theorem rule_dfdb2f762c2a_43 (actual : Nat) : check_dfdb2f762c2a_43 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_dfdb2f762c2a_43 6, check_dfdb2f762c2a_43 7, check_dfdb2f762c2a_43 8) = (false, true, true) := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文
第三十九条　违反本条例规定，货主在运输途中未按照《动物检疫合格证明》要求，擅自转运、销售、更换动物或者动物产品的，由县级以上人民政府农业农村主管部门责令改正，处同类检疫合格动物、动物产品货值金额百分之十以上百分之五十以下罚款；对货主以外的运输人处运输费用一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_d327951cded6_39 := scaledBand 1 3
theorem rule_d327951cded6_39 (base paid : Nat) :
    check_d327951cded6_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d327951cded6_39 101 100, check_d327951cded6_39 101 101, check_d327951cded6_39 101 303, check_d327951cded6_39 101 304, check_d327951cded6_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第二十条　劳动保障监察人员进行调查、检查时，不得少于二人，着装整齐并应当佩戴劳动保障监察标志，出示有效的行政执法证件。
数量下限 · 「不得少于二人」
-/
def check_87247e0a3ac6_20 := floorMet 2
theorem rule_87247e0a3ac6_20 (actual : Nat) : check_87247e0a3ac6_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_87247e0a3ac6_20 1, check_87247e0a3ac6_20 2, check_87247e0a3ac6_20 3) = (false, true, true) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第二十五条　实施查封、扣押的期限不得超过十五个工作日；案情复杂的，经人力资源和社会保障行政部门负责人批准，可以延长十五个工作日。
数量上限 · 「不得超过十五个工作日」
-/
def check_87247e0a3ac6_25 := ceilingMet 15
theorem rule_87247e0a3ac6_25 (actual : Nat) : check_87247e0a3ac6_25 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_87247e0a3ac6_25 14, check_87247e0a3ac6_25 15, check_87247e0a3ac6_25 16) = (true, true, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第三十二条　用人单位招（聘）用劳动者后，未按照规定办理招用备案手续和就业登记的，由人力资源和社会保障行政部门责令改正，并处一千元以下的罚款。前款规定的劳动者不包括外国人和台、港、澳人员。
罚款上限 · 「一千元以下的罚款」
-/
def check_87247e0a3ac6_32 := ceilingMet 100000
theorem rule_87247e0a3ac6_32 (actual : Nat) : check_87247e0a3ac6_32 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_87247e0a3ac6_32 99999, check_87247e0a3ac6_32 100000, check_87247e0a3ac6_32 100001) = (true, true, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第四十四条　医疗保险定点医疗机构、工伤保险协议医疗机构有下列骗取医疗、工伤保险基金支出行为之一的，由人力资源和社会保障行政部门责令退回骗取的医疗、工伤保险金，处骗取金额二倍以上五倍以下的罚款；解除服务协议；直接负责的主管人员和其他直接责任人员有执业资格的，依法吊销其执业资格：
（一）将非参保人员的医疗费用由医疗、工伤保险基金支付的；
（二）将应当由参保人员承担的医疗费用计入医疗、工伤保险基金支付范围的；
（三）任意延长参保人员住院时间或者违规将一次连续住院行为分段计帐的；
（四）虚假挂名住院或者接受参保人员挂床住院的；
（五）采取串换病种、串换药品等违法手段将不属于《国家基本医疗保险诊疗项目范围》和《国家基本医疗保险和工伤保险药品目录》的医疗项目和药品列入医疗、工伤保险基金支付的；
（六）使用虚假医疗病历、医疗报销凭证、票据等套取医疗、工伤保险基金支出的；
（七）采取其他违法手段骗取医疗、工伤保险基金支付的。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_87247e0a3ac6_44 := scaledBand 2 5
theorem rule_87247e0a3ac6_44 (base paid : Nat) :
    check_87247e0a3ac6_44 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_87247e0a3ac6_44 101 201, check_87247e0a3ac6_44 101 202, check_87247e0a3ac6_44 101 505, check_87247e0a3ac6_44 101 506, check_87247e0a3ac6_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文
第四十五条　医疗保险定点零售药店有下列骗取医疗、工伤保险基金支出行为之一的，由人力资源和社会保障行政部门责令退回骗取的医疗、工伤保险金，处骗取金额二倍以上五倍以下的罚款；解除服务协议；直接负责的主管人员和其他直接责任人员有执业资格的，依法吊销其执业资格：
（一） 采用以药易药、以药易物等违法手段销售未列入《国家基本医疗保险和工伤保险药品目录》范围内的药品或者其他物品的；
（二） 采用其他违法手段骗取医疗、工伤保险基金支出的。
倍数罚款 · 「二倍以上五倍以下的罚款」
-/
def check_87247e0a3ac6_45 := scaledBand 2 5
theorem rule_87247e0a3ac6_45 (base paid : Nat) :
    check_87247e0a3ac6_45 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_87247e0a3ac6_45 101 201, check_87247e0a3ac6_45 101 202, check_87247e0a3ac6_45 101 505, check_87247e0a3ac6_45 101 506, check_87247e0a3ac6_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文
第十八条　劳动合同期限三个月以上不满一年的，试用期不得超过一个月；劳动合同期限一年以上不满三年的，试用期不得超过两个月；三年以上固定期限和无固定期限的劳动合同，试用期不得超过六个月。
试用期包括在劳动合同期限内。劳动者在试用期间未被证明不符合招用条件的，用人单位不得单方解除劳动合同。用人单位对同一个被招用人员只能试用一次。
用人单位在劳动者试用期间应当向其支付报酬，支付的报酬不得低于当地最低工资标准。
数量上限 · 「不得超过一个月」
-/
def check_84da2867285b_18 := ceilingMet 1
theorem rule_84da2867285b_18 (actual : Nat) : check_84da2867285b_18 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_84da2867285b_18 0, check_84da2867285b_18 1, check_84da2867285b_18 2) = (true, true, false) := by decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文
第二十八条　职业中介机构变更名称、地址或者停办，应当提前 30 日向原批准机关申请，办理相应手续，并同时到有关登记部门办理变更或者注销手续。
职业中介机构从事境外职业中介服务活动，应当按照有关规定办理批准手续。
提前量 · 「提前30日」
-/
def check_84da2867285b_28 := leadDifference 30
theorem rule_84da2867285b_28 (actual : Nat) : check_84da2867285b_28 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_84da2867285b_28 29, check_84da2867285b_28 30, check_84da2867285b_28 31) = (-1, 0, 1) := by decide

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文
第六十条　违反本条例规定，侵占、挪用医疗保障基金的，医疗保障经办机构、定点医药机构及其工作人员和参保人员等人员骗取医疗保障基金或者造成医疗保障基金损失的，按照《医疗保障基金使用监督管理条例》有关规定处理。
违反本条例规定，医疗保障经办机构、定点医药机构以外的单位骗取医疗保障基金的，由县级以上人民政府医疗保障行政部门责令退回，处以骗取金额二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_afcbd31cdcbd_60 := scaledBand 2 5
theorem rule_afcbd31cdcbd_60 (base paid : Nat) :
    check_afcbd31cdcbd_60 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_afcbd31cdcbd_60 101 201, check_afcbd31cdcbd_60 101 202, check_afcbd31cdcbd_60 101 505, check_afcbd31cdcbd_60 101 506, check_afcbd31cdcbd_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文
第十八条　县级人民代表大会的代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；人口不足五万的，代表总名额可以少于一百四十名。
乡级人民代表大会的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
聚居的少数民族多或者人口居住分散的县、乡，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不得超过四百五十名」
-/
def check_187968d4aeae_18 := ceilingMet 450
theorem rule_187968d4aeae_18 (actual : Nat) : check_187968d4aeae_18 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_187968d4aeae_18 449, check_187968d4aeae_18 450, check_187968d4aeae_18 451) = (true, true, false) := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文
第三十九条　县、乡两级人民代表大会代表，应当具有广泛的代表性，应当有适当数量的基层代表，特别是工人、农民和知识分子代表。应当有适当数量的妇女代表，并逐步提高妇女代表的比例。换届选举时，妇女代表候选人的比例应不低于百分之二十五。
比例下限 · 「不低于百分之二十五」
-/
def check_187968d4aeae_39 := fractionMin 25 100
theorem rule_187968d4aeae_39 (total part : Nat) :
    check_187968d4aeae_39 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_187968d4aeae_39 100 24, check_187968d4aeae_39 100 25, check_187968d4aeae_39 100 26, check_187968d4aeae_39 0 0, check_187968d4aeae_39 100 101) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文
第四十七条　选举一律采用无记名投票的方式。选举时应当设有秘密写票处。每一选民在一次选举中只有一个投票权。选民应当亲自参加选举大会或者到投票站投票。对确因病残或者其他原因不能参加选举大会或者到投票站投票的选民，可利用流动票箱投票选举。
对因事外出不能回原选区参加选举的，经选举委员会认可，可以书面委托其他选民在原选区代为投票。但每一选民接受的委托不得超过三人。
选民如果是文盲或者因残疾不能写选票的，可以委托他信任的选民，按照本人意愿代写选票。
数量上限 · 「不得超过三人」
-/
def check_187968d4aeae_47 := ceilingMet 3
theorem rule_187968d4aeae_47 (actual : Nat) : check_187968d4aeae_47 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_187968d4aeae_47 2, check_187968d4aeae_47 3, check_187968d4aeae_47 4) = (true, true, false) := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文
第五十四条　对于县级的人民代表大会代表，原选区选民五十人以上联名，对于乡级的人民代表大会代表，原选区选民三十人以上联名，可以向县级的人民代表大会常务委员会书面提出罢免要求。
罢免要求应当写明罢免理由。被提出罢免的代表有权在选民会议上提出申辩意见，也可以书面提出申辩意见。
县级的人民代表大会常务委员会应当将罢免要求和被提出罢免的代表的书面申辩意见印发原选区选民。
表决罢免要求，由县级的人民代表大会常务委员会派有关负责人员主持。
罢免代表采用无记名投票的表决方式。
罢免代表，须经原选区过半数的选民通过。
过半数 · 「过半数」
-/
def check_187968d4aeae_54 := moreThanHalf
theorem rule_187968d4aeae_54 (total yes : Nat) :
    check_187968d4aeae_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_187968d4aeae_54 6 3, check_187968d4aeae_54 6 4, check_187968d4aeae_54 5 3, check_187968d4aeae_54 5 6, check_187968d4aeae_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文
第二十三条　工商行政管理部门在监督检查不正当竞争行为时，可以行使下列职权:
（一）按照规定程序询问被检查的经营者、利害关系人、证明人，并要求提供证明材料或者与不正当竞争行为有关的其他资料;
（二）查询、复制与不正当竞争行为有关的协议、账册、单据、文件、记录、业务函电和其他资料;
（三）检查与本条例第七条、第八条、第九条、第十条、第十一条规定的不正当竞争行为有关的财物、场所，可以责令被检查的经营者暂停销售该商品，听候检查，不得转移、隐匿、销毁该财物;
（四）对可能转移、隐匿、销毁的与不正当竞争有关的财物，采取先行登记保存、封存、扣留措施，封存、扣留的期限不得超过30日；情况复杂的，经批准可延长30日。法律、行政法规另有规定的除外。
数量上限 · 「不得超过30日」
-/
def check_edfff2d48ad5_23 := ceilingMet 30
theorem rule_edfff2d48ad5_23 (actual : Nat) : check_edfff2d48ad5_23 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_edfff2d48ad5_23 29, check_edfff2d48ad5_23 30, check_edfff2d48ad5_23 31) = (true, true, false) := by decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文
第二十八条　违反本条例规定，擅自使用知名商品特有的名称、包装、装潢，或者使用与知名商品近似的名称、包装、装潢，造成和他人的知名商品相混淆，使购买者误认为是该知名商品的，工商行政管理部门应当责令停止违法行为，没收违法所得，可以根据情节处以违法所得1倍以上3倍以下罚款;情节严重的，可以吊销营业执照。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_edfff2d48ad5_28 := scaledBand 1 3
theorem rule_edfff2d48ad5_28 (base paid : Nat) :
    check_edfff2d48ad5_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_edfff2d48ad5_28 101 100, check_edfff2d48ad5_28 101 101, check_edfff2d48ad5_28 101 303, check_edfff2d48ad5_28 101 304, check_edfff2d48ad5_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文
第三十一条　政府及其所属部门违反本条例规定，限制公平竞争的，由上级机关责令改正;情节严重的，由其所在单位或者其上级主管部门对直接责任人员给予行政处分。
被指定的经营者借此销售质次价高商品或者滥收费用的，工商行政管理部门应当没收违法所得，可以根据情节处以违法所得1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_edfff2d48ad5_31 := scaledBand 1 3
theorem rule_edfff2d48ad5_31 (base paid : Nat) :
    check_edfff2d48ad5_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_edfff2d48ad5_31 101 100, check_edfff2d48ad5_31 101 101, check_edfff2d48ad5_31 101 303, check_edfff2d48ad5_31 101 304, check_edfff2d48ad5_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文
第三十四条　经营者被责令暂停销售后，继续销售或者转移、隐匿、销毁与不正当竞争行为有关财物的，工商行政管理部门可以根据情节处以被销售、转移、隐匿、销毁的财物价款的1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_edfff2d48ad5_34 := scaledBand 1 3
theorem rule_edfff2d48ad5_34 (base paid : Nat) :
    check_edfff2d48ad5_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_edfff2d48ad5_34 101 100, check_edfff2d48ad5_34 101 101, check_edfff2d48ad5_34 101 303, check_edfff2d48ad5_34 101 304, check_edfff2d48ad5_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文
第二十七条　人民法院受理申请后，应当依法在七十二小时内作出人身安全保护令或者驳回申请；情况紧急的，应当依法在二十四小时内作出。
人身安全保护令的有效期不超过六个月，自作出之日起生效。人身安全保护令失效前，人民法院可以根据申请人的申请予以撤销、变更或者延长。
数量上限 · 「不超过六个月」
-/
def check_b1f945b5241f_27 := ceilingMet 6
theorem rule_b1f945b5241f_27 (actual : Nat) : check_b1f945b5241f_27 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_b1f945b5241f_27 5, check_b1f945b5241f_27 6, check_b1f945b5241f_27 7) = (true, true, false) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第十八条　窃电日数和日窃电时间应当按照实际查明的日数和时间计算。
窃电日数无法查明时，以本条例第十五条第三项、第四项、第五项所列方法窃电的，应当自定期现场检定周期内最近一次检定时间起计算窃电日数，但最长不得超过一百八十日；以第十五条第一项、第二项、第八项、第九项、第十项所列方法窃电的，窃电日数按照一百八十日计算，但有证据证明实际用电日数不足一百八十日的按照实际用电日数计算。
日窃电时间无法查明的，生产经营性用电户的日窃电时间每日按照十二小时计算，其他用电户每日按照六小时计算。
数量上限 · 「最长不得超过一百八十日」
-/
def check_ad98c66443ab_18 := ceilingMet 180
theorem rule_ad98c66443ab_18 (actual : Nat) : check_ad98c66443ab_18 actual = true ↔ actual - 180 = 0 :=
  ceiling_excess 180 actual
example : (check_ad98c66443ab_18 179, check_ad98c66443ab_18 180, check_ad98c66443ab_18 181) = (true, true, false) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第二十五条　用电检查人员到用电现场实施检查时，不得少于两人，并应当出示用电检查证件。
用电检查人员进行用电检查时，可以采取下列措施：
（一）进入用电户的用电现场进行检查；
（二）查阅、复制有关资料；
（三）采用录音、录相、拍照等手段保存证据。
用电检查人员依法收集的证据材料，有关部门应当予以审查、认定。
数量下限 · 「不得少于两人」
-/
def check_ad98c66443ab_25 := floorMet 2
theorem rule_ad98c66443ab_25 (actual : Nat) : check_ad98c66443ab_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ad98c66443ab_25 1, check_ad98c66443ab_25 2, check_ad98c66443ab_25 3) = (false, true, true) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文
第四十一条　违反本条例规定窃电，尚未构成犯罪的，由电力行政管理部门责令其停止违法行为、补交电费；对居民用电户并处窃电金额一倍罚款，对非居民用电户并处二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_ad98c66443ab_41 := scaledBand 2 5
theorem rule_ad98c66443ab_41 (base paid : Nat) :
    check_ad98c66443ab_41 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_ad98c66443ab_41 101 201, check_ad98c66443ab_41 101 202, check_ad98c66443ab_41 101 505, check_ad98c66443ab_41 101 506, check_ad98c66443ab_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文
第四十二条　违反本条例规定，擅自将政府财政投资建设的可以用于哲学社会科学普及活动的场馆、设施改变用途的，由有关主管部门责令限期改正；情节严重的，对负有责任的主管人员和其他直接责任人员依法给予处分。
擅自将政府财政投资建设的可以用于哲学社会科学普及活动的场馆、设施向公众收费开放的，由有关主管部门责令改正，没收违法所得，并处违法所得一倍以上五倍以下罚款；情节严重的，对负有责任的主管人员和其他直接责任人员依法给予处分。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_0f36afe8b8b3_42 := scaledBand 1 5
theorem rule_0f36afe8b8b3_42 (base paid : Nat) :
    check_0f36afe8b8b3_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_0f36afe8b8b3_42 101 100, check_0f36afe8b8b3_42 101 101, check_0f36afe8b8b3_42 101 505, check_0f36afe8b8b3_42 101 506, check_0f36afe8b8b3_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文
第二十四条　从事收集、贮存、利用、处置危险废物经营活动的单位，应当按照国家有关规定贮存危险废物，贮存期限不得超过一年；确需延长期限的，应当依法报批；法律、行政法规另有规定的除外。
数量上限 · 「不得超过一年」
-/
def check_9e85cf7fb87a_24 := ceilingMet 1
theorem rule_9e85cf7fb87a_24 (actual : Nat) : check_9e85cf7fb87a_24 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_9e85cf7fb87a_24 0, check_9e85cf7fb87a_24 1, check_9e85cf7fb87a_24 2) = (true, true, false) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文
第五十条　对于无法确定建设单位或者个人的违法建设工程，建设工程所在地城市、县城乡规划主管部门应当通过公告送达或者现场发布公告等形式告知违法建设所有人，公告期限不得少于三十日。公告期满后，由城乡规划主管部门依法处理。
数量下限 · 「不得少于三十日」
-/
def check_2f5df1a2147b_50 := floorMet 30
theorem rule_2f5df1a2147b_50 (actual : Nat) : check_2f5df1a2147b_50 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_2f5df1a2147b_50 29, check_2f5df1a2147b_50 30, check_2f5df1a2147b_50 31) = (false, true, true) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第二十九条　采用分散锅炉间歇式供热的，每天锅炉供热运行时间不得少于16小时。
数量下限 · 「不得少于16小时」
-/
def check_4e963ceef32e_29 := floorMet 16
theorem rule_4e963ceef32e_29 (actual : Nat) : check_4e963ceef32e_29 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_4e963ceef32e_29 15, check_4e963ceef32e_29 16, check_4e963ceef32e_29 17) = (false, true, true) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文
第三十九条　热价由市、县价格主管部门核定，报当地人民政府批准后公布实施。
市、县价格主管部门应当会同同级供热主管部门按照国家有关规定，根据煤炭市场价格变动情况，建立煤热价格联动机制。
实行热电联产的供热单位，热电联产机组应当合理分摊热、电成本。
市、县价格主管部门应当定期开展供热成本监审，间隔周期不得少于一年，根据成本监审结果适时调整热价。调整热价时，应当公布热费价格组成，组织召开定价听证会广泛听取社会各界意见。
数量下限 · 「不得少于一年」
-/
def check_4e963ceef32e_39 := floorMet 1
theorem rule_4e963ceef32e_39 (actual : Nat) : check_4e963ceef32e_39 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_4e963ceef32e_39 0, check_4e963ceef32e_39 1, check_4e963ceef32e_39 2) = (false, true, true) := by decide

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文
第三十七条　违反本条例情节轻微的，产权单位应给予批评、教育;经教育不改或情节较重的，产权单位可向当地主管部门提出申请，由房产主管部门处以五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_3cb78e362f64_37 := ceilingMet 50000
theorem rule_3cb78e362f64_37 (actual : Nat) : check_3cb78e362f64_37 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_3cb78e362f64_37 49999, check_3cb78e362f64_37 50000, check_3cb78e362f64_37 50001) = (true, true, false) := by decide

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文
第十四条　用人单位给予哺乳（含人工喂养）未满一周岁婴儿的女职工保护，应当遵守下列规定：
（一）不得安排从事国家规定的哺乳期禁忌的劳动；
（二）不得延长劳动时间或者安排夜班劳动；
（三）实行劳动定额的，相应减少劳动量；
（四）产假期满上班的，给予一至二周的适应时间。
支持和鼓励用人单位为职工提供托育服务，可以单独、联合或者依托社会专业机构建立婴幼儿活动场所和服务设施。所需费用，企业从职工福利费中列支；机关事业单位按照现行经费渠道列入预算。
建立托育机构的用人单位，应当每日给予女职工两次哺乳（含人工喂养）时间，每次不少于三十分钟；未建立托育机构的用人单位，应当给予女职工每日不少于两小时的哺乳时间。生育多胞胎的，每多哺乳一个婴儿每日增加一小时哺乳时间。每日哺乳时间可以灵活使用。哺乳时间计入劳动时间。
鼓励用人单位为哺乳期女职工安排居家办公时间。对居家办公的女职工，用人单位不重复给予前款规定的哺乳时间。
未满周岁 · 「未满一周岁」
-/
def check_5fdd8cd342ff_14 := younger 1
theorem rule_5fdd8cd342ff_14 (actual : Nat) : check_5fdd8cd342ff_14 actual = true ↔ 0 < 1 - actual :=
  younger_gap 1 actual
example : (check_5fdd8cd342ff_14 0, check_5fdd8cd342ff_14 1, check_5fdd8cd342ff_14 2) = (true, false, false) := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文
第二十三条　宗教活动场所的筹备设立期限，由批准机关根据申请建设情况确定，一般不超过五年。
宗教活动场所筹备设立事项，应当在筹备设立期限内完成；未完成的，报经批准机关同意后可以适当延长，但延长期限不得超过二年。
在筹备设立期限内或者延长期限内无法完成筹备设立事项的，该筹备设立许可失效。提出筹备设立申请的宗教团体应当做好相关善后事宜。
数量上限 · 「不超过五年」
-/
def check_38e54e2cbd06_23 := ceilingMet 5
theorem rule_38e54e2cbd06_23 (actual : Nat) : check_38e54e2cbd06_23 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_38e54e2cbd06_23 4, check_38e54e2cbd06_23 5, check_38e54e2cbd06_23 6) = (true, true, false) := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文
第二十六条　宗教活动场所管理组织成员应当是具有中国国籍的内地居民，符合国家规定的基本条件，每届任期不超过五年，并按期换届；提前或者延期换届的，按照国家有关规定办理。
宗教活动场所管理组织应当履行下列职责：
（一）团结和教育信教公民热爱祖国，拥护中国共产党的领导，践行社会主义核心价值观，坚持我国宗教中国化方向，遵守宪法、法律、法规、规章以及宗教事务管理的相关规定；
（二）落实本宗教的宗教团体制定的规章制度；
（三）建立健全本场所人员、财务、资产、会计、档案、治安、消防、文物保护、食品安全、卫生防疫、突发事件应对、场所建筑物安全、互联网宗教信息服务等管理制度并组织落实；
（四）组织开展宗教活动，处理日常事务，维护本场所的正常秩序；
（五）管理本场所宗教教职人员和其他人员；
（六）依照法律和国家有关规定管理使用本场所的财产；
（七）协调本场所与社会其他方面的关系，维护本场所及其人员的合法权益；
（八）法律、法规和规章规定的其他职责。
宗教活动场所应当在每年第一季度向登记管理机关报告上一年度场所管理情况。
数量上限 · 「不超过五年」
-/
def check_38e54e2cbd06_26 := ceilingMet 5
theorem rule_38e54e2cbd06_26 (actual : Nat) : check_38e54e2cbd06_26 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_38e54e2cbd06_26 4, check_38e54e2cbd06_26 5, check_38e54e2cbd06_26 6) = (true, true, false) := by decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文
第六十九条　撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_4c1bc09cc0a7_69 := moreThanHalf
theorem rule_4c1bc09cc0a7_69 (total yes : Nat) :
    check_4c1bc09cc0a7_69 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4c1bc09cc0a7_69 6 3, check_4c1bc09cc0a7_69 6 4, check_4c1bc09cc0a7_69 5 3, check_4c1bc09cc0a7_69 5 6, check_4c1bc09cc0a7_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文
第二十条　实验动物生产与使用的各项操作过程和检测数据应当有完整、准确的记录，保存时间不得少于三年。有关单位和个人应当对记录的真实性负责。
数量下限 · 「不得少于三年」
-/
def check_ba49bb382bdf_20 := floorMet 3
theorem rule_ba49bb382bdf_20 (actual : Nat) : check_ba49bb382bdf_20 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_ba49bb382bdf_20 2, check_ba49bb382bdf_20 3, check_ba49bb382bdf_20 4) = (false, true, true) := by decide

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文
第四十五条　违反本条例规定，居家和社区养老服务组织或者个人骗取政府居家和社区养老服务补贴、补助、奖励的，县级以上人民政府民政等有关部门责令退回，并处以骗取资金数额一倍以上三倍以下罚款；情节严重的，处以骗取资金数额三倍以上五倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_fce799a30c2e_45 := scaledBand 1 3
theorem rule_fce799a30c2e_45 (base paid : Nat) :
    check_fce799a30c2e_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_fce799a30c2e_45 101 100, check_fce799a30c2e_45 101 101, check_fce799a30c2e_45 101 303, check_fce799a30c2e_45 101 304, check_fce799a30c2e_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文
第三十八条　勘察、设计人员违反本条例规定，转让、出借、涂改、伪造执业人员注册证书、执业印章、施工图审查人员资格证书的，由县以上建设行政主管部门责令停止违法行为，没收违法所得，并处违法所得一倍以上两倍以下罚款；情节严重的，由发证机关吊销从业资格证书。
倍数罚款 · 「一倍以上两倍以下罚款」
-/
def check_c2c080fa5a85_38 := scaledBand 1 2
theorem rule_c2c080fa5a85_38 (base paid : Nat) :
    check_c2c080fa5a85_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c2c080fa5a85_38 101 100, check_c2c080fa5a85_38 101 101, check_c2c080fa5a85_38 101 202, check_c2c080fa5a85_38 101 203, check_c2c080fa5a85_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文
第二十八条　教育督导采取专项督导、综合督导的方式。县级以上教育督导机构可以根据需要联合有关部门实施督导，也可以聘请相关专业人员参加。
县级以上人民政府应当每年对下一级人民政府组织一次专项督导或者综合督导；县级教育督导机构应当每三年对本行政区域内的学校实施一次综合督导，可以根据教育发展需要或者本级人民政府的要求适时开展专项督导。
督学对责任区内学校实施经常性督导，每学期不得少于两次。
数量下限 · 「不得少于两次」
-/
def check_48947e66ee34_28 := floorMet 2
theorem rule_48947e66ee34_28 (actual : Nat) : check_48947e66ee34_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_48947e66ee34_28 1, check_48947e66ee34_28 2, check_48947e66ee34_28 3) = (false, true, true) := by decide

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文
第四十四条　县级以上人民政府应当每年对中小学校校舍进行至少一次安全检查，对需要维修和改造的危险校舍，应当及时拨付资金予以维修、改造，并保障学校的用电、取暖等需求。
数量下限 · 「至少一次」
-/
def check_8e306630cda0_44 := floorMet 1
theorem rule_8e306630cda0_44 (actual : Nat) : check_8e306630cda0_44 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_8e306630cda0_44 0, check_8e306630cda0_44 1, check_8e306630cda0_44 2) = (false, true, true) := by decide

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文
第五十四条　民办学校有下列情形之一的，由价格主管部门或者审批机关责令限期改正，并予以警告；有违法所得的，责令退还所收费用后，没收违法所得；拒不退还或者逾期没有退还的，可以并处违法所得一倍以上三倍以下的罚款；情节严重的，责令停止招生、吊销办学许可证：
（一）擅自增加收费项目、提高收费标准的；
（二）无正当理由拒不向受教育者退费或者不按规定退费的；
（三）采取支付或者变相支付生源组织费的形式组织生源的；
（四）在组织学生参加意外伤害保险过程中收取费用的。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_22f965fc617c_54 := scaledBand 1 3
theorem rule_22f965fc617c_54 (base paid : Nat) :
    check_22f965fc617c_54 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_22f965fc617c_54 101 100, check_22f965fc617c_54 101 101, check_22f965fc617c_54 101 303, check_22f965fc617c_54 101 304, check_22f965fc617c_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文
第十六条　基础测绘成果实行定期更新制度。基础测绘成果更新应当与国民经济和社会发展的需要、测绘科学技术水平和测绘生产能力、基础地理信息变化情况等因素相适应：
（一）测绘基准复测周期不超过十年；
（二）基础地理信息数据及时更新；
（三）地理信息公共服务数据动态更新；
（四）自然灾害多发地区以及经济建设、国防建设、社会发展和生态保护急需的基础测绘成果应当及时更新；
（五）实景三维数据、政府工作用图、标准地图等其他基础测绘成果按照相关要求更新。
数量上限 · 「不超过十年」
-/
def check_e6885318f8d5_16 := ceilingMet 10
theorem rule_e6885318f8d5_16 (actual : Nat) : check_e6885318f8d5_16 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_e6885318f8d5_16 9, check_e6885318f8d5_16 10, check_e6885318f8d5_16 11) = (true, true, false) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第二十四条　经营者应当保存进货时的各种原始发票、单据等能够证明进货来源的文件资料，并依法建立台账。文件资料的保存期限不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_5f56872ff003_24 := floorMet 2
theorem rule_5f56872ff003_24 (actual : Nat) : check_5f56872ff003_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5f56872ff003_24 1, check_5f56872ff003_24 2, check_5f56872ff003_24 3) = (false, true, true) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第二十五条　经营者对其售出的商品应当承担修理的义务，承担修理义务的期限不得少于六个月;国家另有规定或者当事人另有约定的，从其规定或者约定。更换后的商品，修理、更换、退货期限自更换之日起重新计算。
经营者未在规定或者约定的期限内修复商品，按照商品性质能够提供替代品的，在逾期维修期间，应当提供同类商品供消费者在维修期间使用。
经营者承担维修责任的商品，不能按承诺条件完成修理的，应当按照消费者的要求更换或者退货。
数量下限 · 「不得少于六个月」
-/
def check_5f56872ff003_25 := floorMet 6
theorem rule_5f56872ff003_25 (actual : Nat) : check_5f56872ff003_25 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_5f56872ff003_25 5, check_5f56872ff003_25 6, check_5f56872ff003_25 7) = (false, true, true) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文
第四十一条　经营者以预收款方式提供商品或者服务，应当与消费者约定经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任、争议解决方式等事项。消费者要求订立书面合同的，应当订立书面合同。
经营者应当保存合同以及合同履行情况的相关资料，方便消费者查询、复制；相关资料至少应当保存至合同履行完毕后两年。
经营者以预收款方式提供商品或者服务，应当按照同期银行定期存款利率支付消费者利息，但消费者已享受到预付款优惠的除外。
经营者以预收款方式提供商品或者服务，未如约履行的，应当按照消费者的要求履行约定或者退回预付款及其利息，并承担消费者必须支付的合理费用；对退款无约定的，按照有利于消费者的计算方式折算退款金额。
以预收款方式提供商品或者服务的经营者，停业、歇业或者变更经营场所的，应当提前一个月通知已交预付款的消费者。
工商行政管理部门可以制定预付款合同范本，并鼓励经营者使用。
提前量 · 「提前一个月」
-/
def check_5f56872ff003_41 := leadDifference 1
theorem rule_5f56872ff003_41 (actual : Nat) : check_5f56872ff003_41 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_5f56872ff003_41 0, check_5f56872ff003_41 1, check_5f56872ff003_41 2) = (-1, 0, 1) := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文
第二十九条　设置火灾自动报警系统和需要联动控制消防设备的建筑应当设置消防控制室，实行每日二十四小时专人值班制度，每班不少于两人。能够通过城市消防远程监控系统实现远程操作消防控制室所有控制功能的，可以单人值班。
消防控制室的自动消防系统操作人员应当取得相应消防职业资格证书，掌握火警处置程序和消防设施设备操作方法。
数量下限 · 「不少于两人」
-/
def check_b3b514684164_29 := floorMet 2
theorem rule_b3b514684164_29 (actual : Nat) : check_b3b514684164_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b3b514684164_29 1, check_b3b514684164_29 2, check_b3b514684164_29 3) = (false, true, true) := by decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文
第三十五条　收购、运输废旧电信设施的单位和个人，应当查验并留存出售单位、交运单位开具的出售、交运证明，并如实登记经办人、出售人的姓名、住址、身份证号码以及物品的名称、数量、规格等信息。有关证明和登记资料保存期限不得少于两年。
禁止出售、运输、收购无合法来源证明的废旧电信设施。
数量下限 · 「不得少于两年」
-/
def check_dd381af9db56_35 := floorMet 2
theorem rule_dd381af9db56_35 (actual : Nat) : check_dd381af9db56_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_dd381af9db56_35 1, check_dd381af9db56_35 2, check_dd381af9db56_35 3) = (false, true, true) := by decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文
第四十条　电信设施建设单位违反本条例规定，有下列行为之一的，由省电信管理机构按照下列规定给予处罚：
（一）违反规划或者在规划之外擅自建设电信设施的，责令限期改正。
（二）对施工过程中损坏的建筑物、小区绿地、道路等未恢复原状，也未给予补偿的，责令限期改正，并处以损坏金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_dd381af9db56_40 := scaledBand 1 3
theorem rule_dd381af9db56_40 (base paid : Nat) :
    check_dd381af9db56_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_dd381af9db56_40 101 100, check_dd381af9db56_40 101 101, check_dd381af9db56_40 101 303, check_dd381af9db56_40 101 304, check_dd381af9db56_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文
第十四条　驾驶电动自行车上道路行驶，应当遵守下列规定：
（一）驾驶人和乘坐人员佩戴符合国家规定的安全头盔；
（二）使用符合国家规定的儿童安全座椅搭载儿童；
（三）不得牵引动物、手持物品或者浏览电子设备；
（四）不得驾驶拼装、非法加装、非法改装的电动自行车；
（五）按照规定悬挂号牌，不得使用伪造、变造的电动自行车号牌以及其他车辆的号牌；
（六）不得超速行驶、逆向行驶、违反交通信号灯指示通行；
（七）不得进入城市快速路、高架路、专供机动车通行的立交桥或者其他机动车专用道路；
（八）法律、法规、规章关于非机动车通行的其他规定。
驾驶电动摩托车、低速电动车上道路行驶，应当遵守法律、法规、规章关于机动车通行的规定。
未成年人不得驾驶电动摩托车、低速电动车，不满16周岁的未成年人不得驾驶电动自行车。
未满周岁 · 「不满16周岁」
-/
def check_687c4032369b_14 := younger 16
theorem rule_687c4032369b_14 (actual : Nat) : check_687c4032369b_14 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_687c4032369b_14 15, check_687c4032369b_14 16, check_687c4032369b_14 17) = (true, false, false) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文
第三十条　电梯维护保养单位对其维护保养的电梯的安全性能负责，并履行下列职责：
（一）在业务所在地有固定的经营场所，配备相应维护保养作业人员、仪器设备，并将相关信息书面告知所在地负责特种设备安全监督管理的部门，相关信息改变时，应当及时书面告知；
（二）按照安全技术规范、相关标准、使用维护保养说明的要求，制订电梯维护保养计划与方案；
（三）按照维护保养计划与方案维护保养，保证电梯至少每十五天进行一次日常维护保养，每年度至少进行一次自行检查；
（四）如实记录电梯的维护保养、故障和自行检查情况，记录保存期不少于四年；
（五）实施电梯维护保养和救援时，现场维护保养作业人员不得少于二人；
（六）维护保养人员在实施维护保养时应当落实现场安全防护措施，保证施工安全；
（七）设立二十四小时值班电话，保证接到故障通知后及时予以排除；
（八）更换的电梯零部件应当满足设计、使用要求，具有产品质量合格证书，安全部件具有型式试验证书；
（九）法律、法规和安全技术规范规定的其他职责。
数量下限 · 「不少于四年」
-/
def check_d706d33accc0_30 := floorMet 4
theorem rule_d706d33accc0_30 (actual : Nat) : check_d706d33accc0_30 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_d706d33accc0_30 3, check_d706d33accc0_30 4, check_d706d33accc0_30 5) = (false, true, true) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第十七条　畜禽定点屠宰厂（场）应当建立畜禽进厂（场）
查验登记制度，对经动物卫生监督机构检疫合格并附有检疫证明等文件的畜禽，方可屠宰。
畜禽定点屠宰厂（场）接受委托屠宰的，应当与委托人签订委托屠宰协议，明确畜禽产品质量安全责任。委托屠宰协议自协议期满后保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_3ad135230c5a_17 := floorMet 2
theorem rule_3ad135230c5a_17 (actual : Nat) : check_3ad135230c5a_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3ad135230c5a_17 1, check_3ad135230c5a_17 2, check_3ad135230c5a_17 3) = (false, true, true) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第十九条　畜禽定点屠宰厂（场）应当建立严格的肉品品质检验管理制度。肉品品质检验应当遵守畜禽屠宰肉品品质检验规程，与畜禽屠宰同步进行，并如实记录检验结果。检验结果记录保存期限不得少于二年。
肉品品质检验内容包括：
（一）健康状况；
（二）传染病和寄生虫病以外的疾病；
（三）注水或者注入其他物质；
（四）有害物质；
（五）有害腺体；
（六）屠宰加工质量；
（七）白肌肉（PSE 肉）或者黑干肉（DFD 肉）；
（八）种猪及晚阉猪、奶公牛犊；
（九）国家规定的其他检验项目。
数量下限 · 「不得少于二年」
-/
def check_3ad135230c5a_19 := floorMet 2
theorem rule_3ad135230c5a_19 (actual : Nat) : check_3ad135230c5a_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3ad135230c5a_19 1, check_3ad135230c5a_19 2, check_3ad135230c5a_19 3) = (false, true, true) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第二十条　经肉品品质检验合格的畜禽产品，畜禽定点屠宰厂（场）应当加盖肉品品质检验合格验讫印章或者附具肉品品质检验合格证（标志）。其中，猪肉应当加盖肉品品质检验合格验讫印章，并附具肉品品质检验合格证。
未经肉品品质检验或者经肉品品质检验不合格的畜禽产品，不得出厂（场）。经检验不合格的畜禽产品，应当在兽医卫生检验人员的监督下，按照国家有关规定处理，并如实记录处理情况；处理情况记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_3ad135230c5a_20 := floorMet 2
theorem rule_3ad135230c5a_20 (actual : Nat) : check_3ad135230c5a_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3ad135230c5a_20 1, check_3ad135230c5a_20 2, check_3ad135230c5a_20 3) = (false, true, true) := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文
第二十六条　畜禽定点屠宰厂（场）应当建立畜禽产品质量可追溯制度。
畜禽定点屠宰厂（场）应当如实记录其屠宰的畜禽来源和畜禽产品流向等信息，记录保存期限不得少于二年。
生猪定点屠宰厂（场）应当按照国家有关规定建立并执行生猪产品出厂（场）记录制度。
数量下限 · 「不得少于二年」
-/
def check_3ad135230c5a_26 := floorMet 2
theorem rule_3ad135230c5a_26 (actual : Nat) : check_3ad135230c5a_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3ad135230c5a_26 1, check_3ad135230c5a_26 2, check_3ad135230c5a_26 3) = (false, true, true) := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文
第十八条　易制毒化学品单位进行内部调剂、调拨易制毒化学品的，应当建立流转台账，如实记录调剂、调拨易制毒化学品的种类、数量、原因和库存等。相关资料应当留存备查，保存期限不少于二年。
数量下限 · 「不少于二年」
-/
def check_f2c9fc2b78f2_18 := floorMet 2
theorem rule_f2c9fc2b78f2_18 (actual : Nat) : check_f2c9fc2b78f2_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f2c9fc2b78f2_18 1, check_f2c9fc2b78f2_18 2, check_f2c9fc2b78f2_18 3) = (false, true, true) := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文
第十九条　邮政、快递、物流寄递企业应当建立健全禁毒管理制度，配置必要的技术检验设备，提高查验技术，防止寄递毒品和非法寄递麻醉药品、精神药品、易制毒化学品。
邮政、快递、物流寄递企业应当依照国家有关规定实行寄递实名登记制度和收寄验视制度，发现寄递疑似毒品或者非法寄递精神药品、麻醉药品、易制毒化学品的，应当向公安机关报告。
邮政、快递、物流寄递企业对寄递详情单、物流提取单据留存期限应当不少于一年，电子信息档案的留存期限应当不少于三年。
数量下限 · 「不少于一年」
-/
def check_f2c9fc2b78f2_19 := floorMet 1
theorem rule_f2c9fc2b78f2_19 (actual : Nat) : check_f2c9fc2b78f2_19 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f2c9fc2b78f2_19 0, check_f2c9fc2b78f2_19 1, check_f2c9fc2b78f2_19 2) = (false, true, true) := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文
第二十三条　汽车租赁企业在办理汽车租赁业务时，应当如实登记承租人身份证件资料、联系电话等相应信息。信息保存期限应当不少于二年。
汽车租赁企业发现承租人利用租赁汽车进行涉毒违法犯罪活动的，应当立即报告公安机关并协助、配合调查取证。
数量下限 · 「不少于二年」
-/
def check_f2c9fc2b78f2_23 := floorMet 2
theorem rule_f2c9fc2b78f2_23 (actual : Nat) : check_f2c9fc2b78f2_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f2c9fc2b78f2_23 1, check_f2c9fc2b78f2_23 2, check_f2c9fc2b78f2_23 3) = (false, true, true) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第六十条　在城市道路上进行清扫、养护或者其他作业的机动车及作业人员，应当遵守下列规定：
（一）作业时间避开交通流量高峰期；
（二）车辆开启示警灯和危险报警闪光灯；
（三）在车行道停车作业时，划出作业区，设置围挡，白天在作业区来车方向不少于五十米、夜间在不少于一百米的地点设置反光的施工标志或者危险警告标志；
（四）作业人员按照规定穿戴反光服饰，横穿车行道时直行通过。遇有交通阻塞或者其他紧急情况，公安机关交通管理部门可以要求暂时停止道路施工、作业，临时恢复交通。
数量下限 · 「不少于五十米」
-/
def check_d3f68cd1e21b_60 := floorMet 50
theorem rule_d3f68cd1e21b_60 (actual : Nat) : check_d3f68cd1e21b_60 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_d3f68cd1e21b_60 49, check_d3f68cd1e21b_60 50, check_d3f68cd1e21b_60 51) = (false, true, true) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文
第一百一十五条　因交通事故当事人处于抢救或者昏迷状态等特殊原因，无法收集当事人证据，并且无其他证据佐证交通事故事实时，经上一级公安机关交通管理部门批准，交通事故认定的时限可以中止计算，但中止的时间最长不得超过二个月。中止原因消除或者中止时间期满后，公安机关交通管理部门应当制作或者出具交通事故认定书或者证明，分别送达当事人。
数量上限 · 「最长不得超过二个月」
-/
def check_d3f68cd1e21b_115 := ceilingMet 2
theorem rule_d3f68cd1e21b_115 (actual : Nat) : check_d3f68cd1e21b_115 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_d3f68cd1e21b_115 1, check_d3f68cd1e21b_115 2, check_d3f68cd1e21b_115 3) = (true, true, false) := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文
第四十条　在处理突发事件过程中，邮政企业、快递企业应当对有关的资料进行记录和保存，保存期限至少一年。
数量下限 · 「至少一年」
-/
def check_1189bf0ba1b8_40 := floorMet 1
theorem rule_1189bf0ba1b8_40 (actual : Nat) : check_1189bf0ba1b8_40 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_1189bf0ba1b8_40 0, check_1189bf0ba1b8_40 1, check_1189bf0ba1b8_40 2) = (false, true, true) := by decide

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文
第二十八条　 
未按照规定的采集期采集国家和省重点保护野生植物药材物种的，由县级以上负责野生药材资源保护工作的部门没收其野生药材，可以并处野生药材价值一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_37a3203e9b91_28 := scaledBand 1 3
theorem rule_37a3203e9b91_28 (base paid : Nat) :
    check_37a3203e9b91_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_37a3203e9b91_28 101 100, check_37a3203e9b91_28 101 101, check_37a3203e9b91_28 101 303, check_37a3203e9b91_28 101 304, check_37a3203e9b91_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文
第四十二条　违反本条例第十七条第一款、第十八条第一款规定，破坏沙化土地植被的，由县级以上林业或者其他有关行政主管部门按照各自职责，责令停止违法行为，没收违法所得，限期恢复植被，可以并处破坏沙化土地植被面积每平方米
10 元以下的罚款。
罚款上限 · 「10元以下的罚款」
-/
def check_f772b2d3d01d_42 := ceilingMet 1000
theorem rule_f772b2d3d01d_42 (actual : Nat) : check_f772b2d3d01d_42 actual = true ↔ actual - 1000 = 0 :=
  ceiling_excess 1000 actual
example : (check_f772b2d3d01d_42 999, check_f772b2d3d01d_42 1000, check_f772b2d3d01d_42 1001) = (true, true, false) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第七条　职工一方和用人单位各方的协商代表人数不得少于三人，用人单位一方的协商代表不得多于职工一方的协商代表，并且双方都应当确定一名首席代表。
职工一方和用人单位可以委托本单位以外的专业人员担任本方协商代表，但委托人数不得超过本方协商代表人数的三分之一。  
数量下限 · 「不得少于三人」
-/
def check_13379cd1c1cf_7 := floorMet 3
theorem rule_13379cd1c1cf_7 (actual : Nat) : check_13379cd1c1cf_7 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_13379cd1c1cf_7 2, check_13379cd1c1cf_7 3, check_13379cd1c1cf_7 4) = (false, true, true) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第八条　职工协商代表由用人单位工会征求职工意见后选派，首席代表应当由工会主席或者由其书面委托的本单位协商代表担任。未建立工会的，职工协商代表由本单位职工民主推荐，并经半数以上职工同意产生，首席代表由协商代表在其中推选产生。 
女职工较多的用人单位，职工协商代表中应当有女职工代表。
比例下限 · 「半数以上」
-/
def check_13379cd1c1cf_8 := fractionMin 1 2
theorem rule_13379cd1c1cf_8 (total part : Nat) :
    check_13379cd1c1cf_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_13379cd1c1cf_8 2 0, check_13379cd1c1cf_8 2 1, check_13379cd1c1cf_8 2 2, check_13379cd1c1cf_8 0 0, check_13379cd1c1cf_8 2 3) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第十五条　职工协商代表有下列情形之一的，工会可以撤销其代表资格；未建立工会的，经半数以上职工同意，可以撤销其代表资格：
（一）依法被追究刑事责任的;
（二）违反协商纪律，损害职工利益的;
（三）不能胜任其职责或者不能履行其义务的。
比例下限 · 「半数以上」
-/
def check_13379cd1c1cf_15 := fractionMin 1 2
theorem rule_13379cd1c1cf_15 (total part : Nat) :
    check_13379cd1c1cf_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_13379cd1c1cf_15 2 0, check_13379cd1c1cf_15 2 1, check_13379cd1c1cf_15 2 2, check_13379cd1c1cf_15 0 0, check_13379cd1c1cf_15 2 3) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第二十六条　集体合同草案应当提交职工代表大会或者职工大会讨论。
职工代表大会或者职工大会讨论集体合同草案，应当有三分之二以上代表或者职工出席。经全体职工代表半数以上或者全体职工半数以上同意，集体合同草案即获通过。通过的集体合同文本需经双方首席代表签字。
集体合同草案未获通过，双方协商代表应当重新协商修订。
比例下限 · 「三分之二以上」
-/
def check_13379cd1c1cf_26 := fractionMin 2 3
theorem rule_13379cd1c1cf_26 (total part : Nat) :
    check_13379cd1c1cf_26 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_13379cd1c1cf_26 3 1, check_13379cd1c1cf_26 3 2, check_13379cd1c1cf_26 3 3, check_13379cd1c1cf_26 0 0, check_13379cd1c1cf_26 3 4) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文
第二十八条　集体合同有效期由双方协商确定，最短不得少于一年，最长不得超过三年。
数量下限 · 「不得少于一年」
-/
def check_13379cd1c1cf_28 := floorMet 1
theorem rule_13379cd1c1cf_28 (actual : Nat) : check_13379cd1c1cf_28 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_13379cd1c1cf_28 0, check_13379cd1c1cf_28 1, check_13379cd1c1cf_28 2) = (false, true, true) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第四十一条　食品生产经营者应当定期检查库存和待销售食品原料，发现食品原料已经变质或者超过保质期的，应当立即停止用于食品生产销售，进行无害化处理或者销毁，并建立处理或者销毁记录，不得退回供货商或者生产者。记录保存期限不得少于二年。
超市、商场等食品经营者应当对其经营的食品加强日常检查，对临近保质期的食品分类管理，作特别标示或者集中陈列出售。
数量下限 · 「不得少于二年」
-/
def check_0060519ef94d_41 := floorMet 2
theorem rule_0060519ef94d_41 (actual : Nat) : check_0060519ef94d_41 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0060519ef94d_41 1, check_0060519ef94d_41 2, check_0060519ef94d_41 3) = (false, true, true) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第四十三条　在保健食品经营场所内宣传推介保健食品的，其功能和成分宣传应当与保健食品标签、说明书相一致，可以现场销售。
在保健食品经营场所外举办保健食品宣传推介活动的，应当依法取得省人民政府市场监督管理部门核发的保健食品广告批准文件，其宣传内容应当与保健食品广告批准文件一致，不得作虚假或者误导消费者的宣传，不得现场销售。
在保健食品经营场所外举办保健食品宣传推介活动的，应当提前三个工作日告知举办地县级人民政府市场监督管理部门，并对宣传推介活动进行全程录像并保存，录像保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_0060519ef94d_43 := floorMet 2
theorem rule_0060519ef94d_43 (actual : Nat) : check_0060519ef94d_43 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0060519ef94d_43 1, check_0060519ef94d_43 2, check_0060519ef94d_43 3) = (false, true, true) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第四十五条　学校、托育机构、养老机构、儿童福利机构、建筑工地等集中用餐单位以及集体用餐配送单位，实行食品安全法定代表人（负责人）负责制，建立健全食品安全岗位责任制度、突发事件应急制度以及其他管理制度，配备专职或者兼职的食品安全管理人员，加强食品安全日常管理，消除食品安全隐患。
学校、托育机构和养老机构、儿童福利机构等集中用餐单位的食堂以及集体用餐配送单位等，应当严格执行相关食品安全标准和操作规程；建立稳定的食材供应渠道和追溯记录，保证购进原料符合食品安全标准；推行“互联网+明厨亮灶”，通过信息化技术，展示食品加工过程，接受监督，保障用餐安全。
学校、托育机构、养老机构、儿童福利机构、建筑工地等集中用餐单位的食堂以及集体用餐配送单位，应当对每餐食品成品进行留样，并保存留样记录。留样存放时间不得少于四十八小时，留样量应当满足检验检测需要，并符合国家要求。
数量下限 · 「不得少于四十八小时」
-/
def check_0060519ef94d_45 := floorMet 48
theorem rule_0060519ef94d_45 (actual : Nat) : check_0060519ef94d_45 actual = true ↔ 48 - actual = 0 :=
  floor_gap 48 actual
example : (check_0060519ef94d_45 47, check_0060519ef94d_45 48, check_0060519ef94d_45 49) = (false, true, true) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第五十六条　餐具、饮具集中消毒服务单位在生产经营过程中应当符合下列要求：
（一）使用的餐具、饮具、洗涤剂、消毒剂、包装材料应当符合国家标准及有关要求；
（二）已消毒的餐具、饮具和未消毒的餐具、饮具应当分开存放；
（三）生产的餐具、饮具经检验合格后方可出厂；
（四）独立包装上应当标注餐具、饮具集中消毒单位名称、地址、联系电话、消毒日期及保质期等内容；
（五）建立生产经营记录和物料采购验收记录，保存期限不得少于一年；
（六）用水符合国家规定的生活饮用水卫生标准；
（七）设立卫生管理员，建立健全卫生管理制度和卫生管理档案；
（八）法律、法规和食品安全标准规定的其他要求。
数量下限 · 「不得少于一年」
-/
def check_0060519ef94d_56 := floorMet 1
theorem rule_0060519ef94d_56 (actual : Nat) : check_0060519ef94d_56 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_0060519ef94d_56 0, check_0060519ef94d_56 1, check_0060519ef94d_56 2) = (false, true, true) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第七十八条　食品生产加工小作坊在下列情形下，应当提前进行全项检验：
（一）首次出厂销售前；
（二）停产两个月以上重新生产时；
（三）原料和生产工艺发生重大变化时。
全项检验应当做好原始检验记录，不具备检验能力的，应当委托依法取得资质认定的食品检验机构进行全项检验并出具检验报告。每年至少委托全项检验一次。
原始检验记录和检验报告保存期限不得少于产品保质期满后一年；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_0060519ef94d_78 := floorMet 2
theorem rule_0060519ef94d_78 (actual : Nat) : check_0060519ef94d_78 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0060519ef94d_78 1, check_0060519ef94d_78 2, check_0060519ef94d_78 3) = (false, true, true) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第八十七条　食品摊贩应当遵守下列规定：
（一）遵守食品摊区食品安全制度，执行食品摊区食品经营规范；
（二）在指定食品摊位和规定时段内从事食品经营活动；
（三）使用符合国家食品安全标准的食品包装材料、容器、工具；
（四）具有符合卫生条件的销售和制售食品的设施；
（五）保持个人卫生，保持环境整洁；
（六）用水符合国家规定的生活饮用水卫生标准；
（七）食品添加剂按规定使用和存放；
（八）购买符合食品安全要求的原料，保留载有所采购的食品、食品添加剂、食品相关产品的票据凭证，保存期限不得少于一年；
（九）法律、法规和食品安全标准规定的其他要求。
数量下限 · 「不得少于一年」
-/
def check_0060519ef94d_87 := floorMet 1
theorem rule_0060519ef94d_87 (actual : Nat) : check_0060519ef94d_87 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_0060519ef94d_87 0, check_0060519ef94d_87 1, check_0060519ef94d_87 2) = (false, true, true) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第九十五条　食品生产经营者、食用农产品销售者、集中交易市场开办者、网络食品交易平台提供者等有下列情形之一的，县级以上人民政府市场监督管理部门或者其他有关部门可以对其法定代表人或者主要负责人进行责任约谈：
（一）发生食品安全问题，可能引发食品安全风险蔓延的；
（二）生产经营过程存在食品安全隐患，未及时采取有效措施消除的；
（三）未及时处理投诉举报的食品安全问题，造成社会影响的；
（四）市场监督管理部门或者其他有关部门认为需要采取责任约谈的其他情形。
县级以上人民政府市场监督管理部门或者其他有关部门决定采取责任约谈的，应当提前两日通知到被约谈人。无正当理由不按时参加责任约谈或者未按照约谈要求整改的，市场监督管理部门或者其他有关部门应当责令其限期改正。责任约谈情况和整改情况应当纳入食品生产经营者食品安全信用档案，并将其列为重点监督管理对象。
提前量 · 「提前两日」
-/
def check_0060519ef94d_95 := leadDifference 2
theorem rule_0060519ef94d_95 (actual : Nat) : check_0060519ef94d_95 actual = 0 ↔ actual = 2 :=
  lead_exact 2 actual
example : (check_0060519ef94d_95 1, check_0060519ef94d_95 2, check_0060519ef94d_95 3) = (-1, 0, 1) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百一十条　食品生产者生产的食品的实际含量低于企业明示的净含量，其偏差超过国家和省有关规定的，由市场监督管理部门责令限期改正；逾期不改正的，没收违法所得，并处违法所得一倍以上三倍以下罚款。
食品生产加工小作坊有本条前款规定情形的，由市场监督管理部门比照本条规定减轻处罚。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_0060519ef94d_110 := scaledBand 1 3
theorem rule_0060519ef94d_110 (base paid : Nat) :
    check_0060519ef94d_110 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_0060519ef94d_110 101 100, check_0060519ef94d_110 101 101, check_0060519ef94d_110 101 303, check_0060519ef94d_110 101 304, check_0060519ef94d_110 0 0) =
    (false, true, true, false, false) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文
第一百一十一条　违反本条例第二十九条第一款、第二款规定的，由有关主管部门按照各自职责分工，责令限期改正；逾期不改正的，给予警告，可以处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_0060519ef94d_111 := ceilingMet 50000
theorem rule_0060519ef94d_111 (actual : Nat) : check_0060519ef94d_111 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_0060519ef94d_111 49999, check_0060519ef94d_111 50000, check_0060519ef94d_111 50001) = (true, true, false) := by decide

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文
第十条　高速公路管理机构、高速公路经营企业组织实施高速公路大中修工程或者改建工程项目的，应当提前十五日将高速公路保畅方案报送交通运输行政主管部门和公安机关交通管理部门备案，并在工程项目开工五日前向社会公告。
因进行养护作业，需要对高速公路双向全幅封闭、单向全幅封闭借用对向车道分流车辆或者占用单向一个车道作业的路段在两公里以上并且作业期限超过三十日的，除紧急情况外，在养护作业开始五日前将施工路段、施工时间、车辆分流路线等信息通过公共媒体向社会公告。
高速公路维修养护应当保证工程质量，保障行车安全、畅通，并采取措施以最短的时间完成。小修工程应当避开车流高峰。
提前量 · 「提前十五日」
-/
def check_41a05fc83c29_10 := leadDifference 15
theorem rule_41a05fc83c29_10 (actual : Nat) : check_41a05fc83c29_10 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_41a05fc83c29_10 14, check_41a05fc83c29_10 15, check_41a05fc83c29_10 16) = (-1, 0, 1) := by decide

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文
第十三条　高速公路管理机构、高速公路经营企业，对高速公路养护巡查每日不少于一次。
数量下限 · 「不少于一次」
-/
def check_41a05fc83c29_13 := floorMet 1
theorem rule_41a05fc83c29_13 (actual : Nat) : check_41a05fc83c29_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_41a05fc83c29_13 0, check_41a05fc83c29_13 1, check_41a05fc83c29_13 2) = (false, true, true) := by decide

end LocalLaw.Supplement
