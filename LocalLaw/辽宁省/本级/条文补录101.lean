import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文
第十二条　以师承方式学习中医或者经多年实践，医术确有专长的人员，由至少二名中医医师推荐，经省中医药主管部门组织实践技能和效果考核合格后，即可取得中医（专长）医师资格。
中医（专长）医师应当在注册的执业范围内开展中医医疗活动。中医（专长）医师开展中医医疗活动时，应当在诊疗场所明显位置公示执业范围以及可以采用的治疗方法。
中医药主管部门应当加强对中医（专长）医师执业行为的监督检查。
数量下限 · 「至少二名」
-/
def check_83c1cf6cfbdb_12 := floorMet 2
theorem rule_83c1cf6cfbdb_12 (actual : Nat) : check_83c1cf6cfbdb_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_83c1cf6cfbdb_12 1, check_83c1cf6cfbdb_12 2, check_83c1cf6cfbdb_12 3) = (false, true, true) := by decide

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文
第七条　乡、镇人民代表大会会议一般每年举行二次，每次会期不少于一天。
乡、镇人民代表大会主席团认为必要，或者经过五分之一以上代表提议，可以临时召集本级人民代表大会会议。
乡、镇的人民代表大会会议有三分之二以上的代表出席，始得举行。
数量下限 · 「不少于一天」
-/
def check_645dd113abd4_7 := floorMet 1
theorem rule_645dd113abd4_7 (actual : Nat) : check_645dd113abd4_7 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_645dd113abd4_7 0, check_645dd113abd4_7 1, check_645dd113abd4_7 2) = (false, true, true) := by decide

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文
第九条　乡、镇人民代表大会举行会议的时候，由上届或者本届上一次人民代表大会主席团在本级人民代表大会代表中提名，选举主席团。主席团由五至九人组成，人口较多的乡、镇最多不得超过十一人。乡、镇人民代表大会主席、副主席为主席团的成员。乡、镇人民政府领导人员和工作人员不得担任主席团成员。
主席团会议通过决定以主席团全体成员的过半数通过。
数量上限 · 「不得超过十一人」
-/
def check_645dd113abd4_9 := ceilingMet 11
theorem rule_645dd113abd4_9 (actual : Nat) : check_645dd113abd4_9 actual = true ↔ actual - 11 = 0 :=
  ceiling_excess 11 actual
example : (check_645dd113abd4_9 10, check_645dd113abd4_9 11, check_645dd113abd4_9 12) = (true, true, false) := by decide

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文
第十四条　乡、镇人民代表大会进行选举和通过决议，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_645dd113abd4_14 := moreThanHalf
theorem rule_645dd113abd4_14 (total yes : Nat) :
    check_645dd113abd4_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_645dd113abd4_14 6 3, check_645dd113abd4_14 6 4, check_645dd113abd4_14 5 3, check_645dd113abd4_14 5 6, check_645dd113abd4_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文
第三十条　乡、镇人民代表大会代表受选民的监督。
乡、镇人民代表大会代表的选区的选民有权随时罢免自己选出的代表。代表的罢免应当由原选区以选民的过半数通过。
过半数 · 「过半数」
-/
def check_645dd113abd4_30 := moreThanHalf
theorem rule_645dd113abd4_30 (total yes : Nat) :
    check_645dd113abd4_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_645dd113abd4_30 6 3, check_645dd113abd4_30 6 4, check_645dd113abd4_30 5 3, check_645dd113abd4_30 5 6, check_645dd113abd4_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文
第三十条　人力资源服务机构开展人力资源服务，不得有下列行为：
（一）提供虚假就业信息；
（二）为无合法证照的用人单位提供职业中介服务；
（三）伪造、涂改、转让人力资源服务许可证；
（四）扣押劳动者的居民身份证和其他证件；
（五）向劳动者收取押金或者以担保等名义变相收取押金；
（六）介绍未满十六周岁的未成年人就业；
（七）为无合法身份证件的劳动者提供职业中介服务；
（八）介绍劳动者从事法律、法规禁止从事的职业；
（九）介绍用人单位、劳动者从事违法活动；
（十）以欺诈、暴力、胁迫等方式开展相关服务活动；
（十一）以开展相关服务为名牟取不正当利益；
（十二）以欺诈、伪造证明材料等手段骗取社会保险基金支出、社会保险待遇；
（十三）其他违反法律、法规规定的行为。
未满周岁 · 「未满十六周岁」
-/
def check_7dddee3249dd_30 := younger 16
theorem rule_7dddee3249dd_30 (actual : Nat) : check_7dddee3249dd_30 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_7dddee3249dd_30 15, check_7dddee3249dd_30 16, check_7dddee3249dd_30 17) = (true, false, false) := by decide

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文
第十九条　办理代表建议、批评和意见，承办单位应当遵守有关法律、法规的规定，保证办理质量。
（一）对代表建议从交办之日起三个月内，至迟不超过六个月，予以答复。对急需办理的，应当急事快办，及时答复；对个别比较复杂问题，在限期内不能办理完的，应当先向代表说明情况，待办完后再作答复。
（二）对代表联名提出的建议、批评和意见，应当分别答复代表。
（三）对内容相同的建议、批评和意见，可以并案办理，分别答复。
（四）答复代表建议、批评和意见的复文应当按统一的格式行文，应当经承办单位负责人审核并加盖单位公章，列入文件管理。
（五）办理代表建议、批评和意见的复文除直接答复代表外，应当抄报省人大常委会代表工作机构；属于省人民政府所属部门的，还应当抄报省人民政府办公厅。
（六）承办单位应当加强同代表的联系，主动与代表沟通情况，共商解决办法，征求代表对办理落实情况的意见。
（七）凡属重要的和代表要求当面答复的，承办单位应当向代表作面对面答复。
数量上限 · 「不超过六个月」
-/
def check_e9a340d2d2fb_19 := ceilingMet 6
theorem rule_e9a340d2d2fb_19 (actual : Nat) : check_e9a340d2d2fb_19 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e9a340d2d2fb_19 5, check_e9a340d2d2fb_19 6, check_e9a340d2d2fb_19 7) = (true, true, false) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文
第二十二条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_98337048664b_22 := moreThanHalf
theorem rule_98337048664b_22 (total yes : Nat) :
    check_98337048664b_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_98337048664b_22 6 3, check_98337048664b_22 6 4, check_98337048664b_22 5 3, check_98337048664b_22 5 6, check_98337048664b_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文
第四十一条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五日。征求意见的采纳情况以适当形式向社会反馈。
数量下限 · 「不少于十五日」
-/
def check_98337048664b_41 := floorMet 15
theorem rule_98337048664b_41 (actual : Nat) : check_98337048664b_41 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_98337048664b_41 14, check_98337048664b_41 15, check_98337048664b_41 16) = (false, true, true) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文
第四十五条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿。法规草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_98337048664b_45 := moreThanHalf
theorem rule_98337048664b_45 (total yes : Nat) :
    check_98337048664b_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_98337048664b_45 6 3, check_98337048664b_45 6 4, check_98337048664b_45 5 3, check_98337048664b_45 5 6, check_98337048664b_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文
第五十六条　报请省人民代表大会常务委员会批准的地方性法规、自治条例、单行条例，经常务委员会会议审议后，就批准该法规的决定草案进行表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_98337048664b_56 := moreThanHalf
theorem rule_98337048664b_56 (total yes : Nat) :
    check_98337048664b_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_98337048664b_56 6 3, check_98337048664b_56 6 4, check_98337048664b_56 5 3, check_98337048664b_56 5 6, check_98337048664b_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文
第六十三条　地方性法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_98337048664b_63 := moreThanHalf
theorem rule_98337048664b_63 (total yes : Nat) :
    check_98337048664b_63 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_98337048664b_63 6 3, check_98337048664b_63 6 4, check_98337048664b_63 5 3, check_98337048664b_63 5 6, check_98337048664b_63 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文
第三十二条　常务委员会会议表决任免案、通过人选、推选或者决定代理人选、接受辞职、撤职撤换等人事任免事项，以常务委员会全体组成人员的过半数通过，表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成、反对或者弃权。
表决采用无记名按表决器方式。如表决器系统在使用中发生故障，采用举手方式或者其他方式。撤职案的表决采用无记名投票方式或者无记名按表决器方式。
常务委员会组成人员通过网络视频方式出席会议的，采用举手方式或者其他方式表决。
过半数 · 「过半数」
-/
def check_8b1f4985a375_32 := moreThanHalf
theorem rule_8b1f4985a375_32 (total yes : Nat) :
    check_8b1f4985a375_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8b1f4985a375_32 6 3, check_8b1f4985a375_32 6 4, check_8b1f4985a375_32 5 3, check_8b1f4985a375_32 5 6, check_8b1f4985a375_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文
第八条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_fce6857bffaa_8 := moreThanHalf
theorem rule_fce6857bffaa_8 (total yes : Nat) :
    check_fce6857bffaa_8 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fce6857bffaa_8 6 3, check_fce6857bffaa_8 6 4, check_fce6857bffaa_8 5 3, check_fce6857bffaa_8 5 6, check_fce6857bffaa_8 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文
第四十三条　表决议案由常务委员会全体组成人员的过半数通过，表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成、反对或者弃权。
过半数 · 「过半数」
-/
def check_fce6857bffaa_43 := moreThanHalf
theorem rule_fce6857bffaa_43 (total yes : Nat) :
    check_fce6857bffaa_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fce6857bffaa_43 6 3, check_fce6857bffaa_43 6 4, check_fce6857bffaa_43 5 3, check_fce6857bffaa_43 5 6, check_fce6857bffaa_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文
第八条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_43e1d2b81e64_8 := fractionMin 2 3
theorem rule_43e1d2b81e64_8 (total part : Nat) :
    check_43e1d2b81e64_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_43e1d2b81e64_8 3 1, check_43e1d2b81e64_8 3 2, check_43e1d2b81e64_8 3 3, check_43e1d2b81e64_8 0 0, check_43e1d2b81e64_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文
第十三条　主席团主持省人民代表大会会议。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_43e1d2b81e64_13 := moreThanHalf
theorem rule_43e1d2b81e64_13 (total yes : Nat) :
    check_43e1d2b81e64_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_43e1d2b81e64_13 6 3, check_43e1d2b81e64_13 6 4, check_43e1d2b81e64_13 5 3, check_43e1d2b81e64_13 5 6, check_43e1d2b81e64_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文
第十六条　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
以代表团名义提出的议案、质询案、罢免案，由代表团全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_43e1d2b81e64_16 := moreThanHalf
theorem rule_43e1d2b81e64_16 (total yes : Nat) :
    check_43e1d2b81e64_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_43e1d2b81e64_16 6 3, check_43e1d2b81e64_16 6 4, check_43e1d2b81e64_16 5 3, check_43e1d2b81e64_16 5 6, check_43e1d2b81e64_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文
第四十五条　省人民代表大会选举，如果所提本省出席全国人民代表大会代表候选人的人数超过《选举法》规定的最高差额比例，所提本级国家机关领导人员候选人的人数超过本次大会选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
省人民代表大会换届选举本级国家机关领导人员和全国人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_43e1d2b81e64_45 := floorMet 2
theorem rule_43e1d2b81e64_45 (actual : Nat) : check_43e1d2b81e64_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_43e1d2b81e64_45 1, check_43e1d2b81e64_45 2, check_43e1d2b81e64_45 3) = (false, true, true) := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文
第六十四条　大会全体会议表决议案和通过决议，以全体代表的过半数通过。
表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_43e1d2b81e64_64 := moreThanHalf
theorem rule_43e1d2b81e64_64 (total yes : Nat) :
    check_43e1d2b81e64_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_43e1d2b81e64_64 6 3, check_43e1d2b81e64_64 6 4, check_43e1d2b81e64_64 5 3, check_43e1d2b81e64_64 5 6, check_43e1d2b81e64_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文
第三十三条　参加行业工资集体协商的职工方协商代表由行业工会根据所辖企业工会会员人数分配候选人名额，企业工会根据候选人名额组织职工推选产生。候选人经职工大会或者职工代表大会半数以上代表同意方可当选职工方协商代表。
首席协商代表由行业工会主席担任，也可以由行业工会主席书面指派其他职工方协商代表担任。
比例下限 · 「半数以上」
-/
def check_872e9c994410_33 := fractionMin 1 2
theorem rule_872e9c994410_33 (total part : Nat) :
    check_872e9c994410_33 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_872e9c994410_33 2 0, check_872e9c994410_33 2 1, check_872e9c994410_33 2 2, check_872e9c994410_33 0 0, check_872e9c994410_33 2 3) =
    (false, true, true, false, false) := by decide

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文
第十条　政府有关部门应当简化企业开办程序，除国家法律、法规等另有规定的，自受理企业设立申请起到办结，不得超过3个工作日。
优化企业注销办理流程，精简企业注销申请材料，压缩办理时间，降低注销成本。对设立后未开业企业和无债权债务企业的注销，按照简易程序办理。
数量上限 · 「不得超过3个工作日」
-/
def check_40647c718fb4_10 := ceilingMet 3
theorem rule_40647c718fb4_10 (actual : Nat) : check_40647c718fb4_10 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_40647c718fb4_10 2, check_40647c718fb4_10 3, check_40647c718fb4_10 4) = (true, true, false) := by decide

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文
第二十三条　技防系统使用单位应当采取技术手段，加强对采获信息的管理，保障信息安全。
社会公共区域和技术防范重点单位技防系统的采获信息留存时间不得少于三十日。国家另有规定的，从其规定。留存期满，公安机关没有要求提取的，即可以自行封存或者消除。
数量下限 · 「不得少于三十日」
-/
def check_e126017d3aba_23 := floorMet 30
theorem rule_e126017d3aba_23 (actual : Nat) : check_e126017d3aba_23 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e126017d3aba_23 29, check_e126017d3aba_23 30, check_e126017d3aba_23 31) = (false, true, true) := by decide

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文
第二十四条　具有法定刑事侦查权和依法具有公共突发事件事故调查权的国家机关，其工作人员依法履行职务时可以查看、复制、使用采获信息。查看、复制、使用采获信息时应当遵守下列规定：
（一）工作人员不得少于两人；
（二）出示单位证明和工作证件；
（三）履行相关登记手续；
（四）获取的信息只限于执行职务需要范围，并承担保密义务。
为了国家利益、社会公共利益，在紧急情况下，公安机关、国家安全机关可以直接使用相关的技防系统，也可以将该系统接入其指定的技防系统或者其他技术平台。
数量下限 · 「不得少于两人」
-/
def check_e126017d3aba_24 := floorMet 2
theorem rule_e126017d3aba_24 (actual : Nat) : check_e126017d3aba_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e126017d3aba_24 1, check_e126017d3aba_24 2, check_e126017d3aba_24 3) = (false, true, true) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第七条　规划和新建村镇、开发区等建筑群，应当避免在公路两侧对应进行，其边缘与公路边沟（截水沟、坡脚护坡道）外缘的最小间距为：国道、省道不少于100米；县道不少于60米；乡道、村道不少于30米。
数量下限 · 「不少于100米」
-/
def check_fd7c93069473_7 := floorMet 100
theorem rule_fd7c93069473_7 (actual : Nat) : check_fd7c93069473_7 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_fd7c93069473_7 99, check_fd7c93069473_7 100, check_fd7c93069473_7 101) = (false, true, true) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第十一条　公路建筑控制区范围，由省、市、县人民政府根据保障公路运行安全和节约用地的原则以及公路发展的需要，组织交通运输、自然资源等部门按照下列标准划定：
（一）从公路用地外缘起向外的距离，国道不少于20米，省道不少于15米，县道不少于10米，乡道不少于5米，村道不少于3米。法律、行政法规另有规定的，从其规定；
（二）公路弯道内侧、互通立交以及平面交叉道口的建筑控制区范围，根据改作立体交叉、安全视距等要求确定。
公路建筑控制区范围划定后，省、市、县人民政府应当依法向社会公告。
数量下限 · 「不少于20米」
-/
def check_fd7c93069473_11 := floorMet 20
theorem rule_fd7c93069473_11 (actual : Nat) : check_fd7c93069473_11 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_fd7c93069473_11 19, check_fd7c93069473_11 20, check_fd7c93069473_11 21) = (false, true, true) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第十七条　改建、维修公路时，施工单位应当按照规定在距离施工地点来车方向安全距离外设置明显、规范的安全警示标志和安全防护设施。
需要车辆绕行的，应当在绕行路口设置标志；不能绕行的，必须修建临时道路，保证车辆和行人正常通行。需要封闭公路中断交通的，除紧急情况外，应当提前5日向社会公告。
对未中断交通的施工作业公路，公安机关交通管理部门应当加强交通安全监督检查，维护道路交通秩序。
提前量 · 「提前5日」
-/
def check_fd7c93069473_17 := leadDifference 5
theorem rule_fd7c93069473_17 (actual : Nat) : check_fd7c93069473_17 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_fd7c93069473_17 4, check_fd7c93069473_17 5, check_fd7c93069473_17 6) = (-1, 0, 1) := by decide

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文
第八条　县兵役机关应当在每年六月三十日以前，组织基层单位对当年十二月三十一日前年满十八周岁的男性公民进行兵役登记，依法确定应当服兵役、免服兵役和不得服兵役的人员。实施兵役登记的具体时间，由省兵役机关根据实际情况确定。
年满周岁 · 「年满十八周岁」
-/
def check_766e483c27e4_8 := floorMet 18
theorem rule_766e483c27e4_8 (actual : Nat) : check_766e483c27e4_8 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_766e483c27e4_8 17, check_766e483c27e4_8 18, check_766e483c27e4_8 19) = (false, true, true) := by decide

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文
第三十六条　养老机构因变更或者终止等原因暂停、终止服务的，应当提前六十日书面通知老年人或者其代理人，并书面告知民政部门。
养老机构应当根据服务协议约定与老年人或者其代理人协商确定安置事宜，制定书面安置方案，并将有关情况书面告知民政部门。民政部门应当全程监督养老机构落实安置方案，为养老机构妥善安置老年人提供帮助。
提前量 · 「提前六十日」
-/
def check_a83ad8cdf931_36 := leadDifference 60
theorem rule_a83ad8cdf931_36 (actual : Nat) : check_a83ad8cdf931_36 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_a83ad8cdf931_36 59, check_a83ad8cdf931_36 60, check_a83ad8cdf931_36 61) = (-1, 0, 1) := by decide

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文
第八十条　违反本条例规定，单位或者个人采用虚报、隐瞒、伪造等手段，骗取政府养老服务补助、补贴等资金的，由民政部门责令退回，给予警告，并处骗取资金数额一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_a83ad8cdf931_80 := scaledBand 1 3
theorem rule_a83ad8cdf931_80 (base paid : Nat) :
    check_a83ad8cdf931_80 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a83ad8cdf931_80 101 100, check_a83ad8cdf931_80 101 101, check_a83ad8cdf931_80 101 303, check_a83ad8cdf931_80 101 304, check_a83ad8cdf931_80 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文
第二十一条　向本省输入乳用、种用动物及其精液、胚胎、种蛋的，货主应当提前二十五日，凭以下证明材料向本省省动物卫生监督机构提出申请，办理审批手续：
（一）跨省引进乳用种用动物检疫审批表；
（二）输入和输出动物饲养场的动物防疫条件合格证复印件；
（三）输入动物相关动物疫病免疫记录和检测报告；输入精液、胚胎、种蛋的供体相关动物疫病免疫记录和检测报告。
提前量 · 「提前二十五日」
-/
def check_5f807ff1a5ba_21 := leadDifference 25
theorem rule_5f807ff1a5ba_21 (actual : Nat) : check_5f807ff1a5ba_21 actual = 0 ↔ actual = 25 :=
  lead_exact 25 actual
example : (check_5f807ff1a5ba_21 24, check_5f807ff1a5ba_21 25, check_5f807ff1a5ba_21 26) = (-1, 0, 1) := by decide

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文
第十一条　医疗废物集中处置单位收集、运送、贮存和处置医疗废物应当执行下列规定：
（一）委派专门人员，使用专用车辆和工具前往医疗卫生机构收集医疗废物，不得接收无专用包装物、容器以及标识不清的医疗废物；
（二）运送医疗废物的车辆应当合理规划行车路线，避开人口密集区域、交通拥堵的道路或者时段；
（三）贮存设施应当符合国家有关标准和规范要求；
（四）对处置场所周围环境质量实施定期监测，并将数据存档备查；
（五）对处置设施污染物排放情况及处理处置效果实施定期检测；
（六）依法及时公开环境信息；
（七）法律、法规及国家标准的相关规定。
重大传染病疫情期间，医疗废物集中处置单位应当安排固定专用车辆单独运送医疗卫生机构产生的涉疫情医疗废物，设置医疗废物处置隔离区。医疗废物在集中处置单位暂时贮存时间不得超过12小时。
数量上限 · 「不得超过12小时」
-/
def check_fe19e983ddc7_11 := ceilingMet 12
theorem rule_fe19e983ddc7_11 (actual : Nat) : check_fe19e983ddc7_11 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_fe19e983ddc7_11 11, check_fe19e983ddc7_11 12, check_fe19e983ddc7_11 13) = (true, true, false) := by decide

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文
第十二条　医疗废物集中处置单位到同一医疗卫生机构收集、运送医疗废物的间隔时间不得超过48小时；重大传染病疫情期间，到同一传染病定点救治医疗卫生机构、传染病专用门诊收集、运送涉疫情医疗废物的间隔时间不得超过24小时，并根据卫生健康或者生态环境主管部门的要求提高医疗废物转运频次。
数量上限 · 「不得超过48小时」
-/
def check_fe19e983ddc7_12 := ceilingMet 48
theorem rule_fe19e983ddc7_12 (actual : Nat) : check_fe19e983ddc7_12 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_fe19e983ddc7_12 47, check_fe19e983ddc7_12 48, check_fe19e983ddc7_12 49) = (true, true, false) := by decide

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文
第十四条　人民解放军和人民武装警察部队驻辽部队选举出席县、区人民代表大会的代表名额，一般不超过四名。具体名额由县、区选举委员会同当地驻军的领导机关协商分配。
数量上限 · 「不超过四名」
-/
def check_d2e74a1f21c2_14 := ceilingMet 4
theorem rule_d2e74a1f21c2_14 (actual : Nat) : check_d2e74a1f21c2_14 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_d2e74a1f21c2_14 3, check_d2e74a1f21c2_14 4, check_d2e74a1f21c2_14 5) = (true, true, false) := by decide

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文
第十七条　选民登记按选区进行，经登记确认的选民资格长期有效。每次选举前只对上次选民登记以后迁入本选区的、新满十八周岁的和被剥夺政治权利期满后恢复政治权利的选民，予以登记。对迁出选区的、死亡的和依照法律被剥夺政治权利的人，从选民名单上除名。
计算年满十八周岁和被剥夺政治权利期满后恢复政治权利的选民的时间，以当地规定的选举日为准。
年满周岁 · 「年满十八周岁」
-/
def check_d2e74a1f21c2_17 := floorMet 18
theorem rule_d2e74a1f21c2_17 (actual : Nat) : check_d2e74a1f21c2_17 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_d2e74a1f21c2_17 17, check_d2e74a1f21c2_17 18, check_d2e74a1f21c2_17 19) = (false, true, true) := by decide

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文
第三十三条　投票前的准备工作：
（一）在选举日的七日以前，各选区公布投票选举的时间、地点；
（二）核实选民人数。对选民登记后迁入、迁出、死亡、恢复或者被剥夺政治权利的选民，应当予以补登或者除名。如因特殊情况推迟选举日期的，对新增加的年满十八周岁的选民，应当予以补登；
（三）制作投票箱，布置好投票站或者选举大会会场，统一印制选票。选票上的正式代表候选人名次以姓名笔画为序排列，经过预选的，根据预选时得票多少的顺序排列；
（四）办理书面委托投票手续。选民在选举期间临时在外地工作、学习、就医或者居住的，经选举委员会同意，由选区选举工作小组发给委托书，委托其他选民代为投票，每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票；
（五）由选民推选监票人、计票人。正式代表候选人及其近亲属不得主持选举和担任监票人、计票人；
（六）在投票站张贴本选区正式代表候选人名单、应选名额以及投票注意事项。
年满周岁 · 「年满十八周岁」
-/
def check_d2e74a1f21c2_33 := floorMet 18
theorem rule_d2e74a1f21c2_33 (actual : Nat) : check_d2e74a1f21c2_33 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_d2e74a1f21c2_33 17, check_d2e74a1f21c2_33 18, check_d2e74a1f21c2_33 19) = (false, true, true) := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文
第二十八条　人民法院受理申请后，应当在七十二小时内作出人身安全保护令或者驳回申请；情况紧急的，应当在二十四小时内作出。
人身安全保护令的有效期不超过六个月，自作出之日起生效。人身安全保护令失效前，人民法院可以根据申请人的申请撤销、变更或者延长。
数量上限 · 「不超过六个月」
-/
def check_d7cc887e46a1_28 := ceilingMet 6
theorem rule_d7cc887e46a1_28 (actual : Nat) : check_d7cc887e46a1_28 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_d7cc887e46a1_28 5, check_d7cc887e46a1_28 6, check_d7cc887e46a1_28 7) = (true, true, false) := by decide

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文
第十二条　进口商品的经营者，应当具有进口货物报关单、进口关税专用缴款书、进货发票、拍卖发票或者行政处罚决定书等进口商品合法来源凭证。经营国家规定实施检验检疫进出境商品目录内商品的，还应当具有出入境检验检疫机构签发的《入境检验检疫证明》等相关检验检疫证单。对无合法来源凭证的进口商品，不得购进和销售。
进口商品的经营者应当建立进口商品合法来源凭证档案管理制度，前款规定的进口商品合法来源凭证的保存期限不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_cbac84cf4eac_12 := floorMet 2
theorem rule_cbac84cf4eac_12 (actual : Nat) : check_cbac84cf4eac_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cbac84cf4eac_12 1, check_cbac84cf4eac_12 2, check_cbac84cf4eac_12 3) = (false, true, true) := by decide

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文
第二十一条　违反本条例规定，有下列行为之一的，由工商行政管理部门没收违法所得、非法经营的化石，违法经营额五万元以上的，并处以违法经营额一倍以上三倍以下的罚款；违法经营额不足五万元的，并处以五万元以下的罚款；情节严重的，由原发证机关吊销许可证书：
（一）未经批准擅自经营非重点保护化石的；
（二）未在指定的场所销售非重点保护化石的。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_936531c486b1_21 := scaledBand 1 3
theorem rule_936531c486b1_21 (base paid : Nat) :
    check_936531c486b1_21 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_936531c486b1_21 101 100, check_936531c486b1_21 101 101, check_936531c486b1_21 101 303, check_936531c486b1_21 101 304, check_936531c486b1_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第二十五条　鉴定机构受理委托后，对同一鉴定事项，应当指定至少二名具有该鉴定事项执业资格的鉴定人进行鉴定。
数量下限 · 「至少二名」
-/
def check_bd4bf52e716e_25 := floorMet 2
theorem rule_bd4bf52e716e_25 (actual : Nat) : check_bd4bf52e716e_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_bd4bf52e716e_25 1, check_bd4bf52e716e_25 2, check_bd4bf52e716e_25 3) = (false, true, true) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第三十三条　司法鉴定意见书出具后，不得擅自更改。
鉴定机构发现司法鉴定意见书有文字表达、笔误等瑕疵的，可以进行补正，但不得改变鉴定意见的原意。补正应当在原司法鉴定意见书上进行，由至少一名该鉴定事项的鉴定人在补正处签名。必要时，由鉴定机构出具补正书予以说明。
鉴定机构发现所出具的司法鉴定意见存在差错的，应当及时向委托人出具书面说明和相关建议。
数量下限 · 「至少一名」
-/
def check_bd4bf52e716e_33 := floorMet 1
theorem rule_bd4bf52e716e_33 (actual : Nat) : check_bd4bf52e716e_33 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_bd4bf52e716e_33 0, check_bd4bf52e716e_33 1, check_bd4bf52e716e_33 2) = (false, true, true) := by decide

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文
第八条　入库的地方储备粮应当达到收储、轮换计划规定的质量要求；粮食储存期间，应当定期对地方储备粮进行质量和品质检验。
承储企业应当建立粮食出库质量安全检验制度，未经质量安全检验的粮食不得出库。
承储企业应当建立地方储备粮质量安全档案，如实记录出入库、储存期间粮食质量安全情况。质量安全档案保存期限自出库之日起，不少于五年。
承储企业应当定期对地方储备粮储存管理状况进行安全检查和隐患整治；发现地方储备粮的数量、质量、品种和储存安全等方面存在问题，应当及时处理并报告粮食和储备行政管理部门。
数量下限 · 「不少于五年」
-/
def check_65ef02f4cd23_8 := floorMet 5
theorem rule_65ef02f4cd23_8 (actual : Nat) : check_65ef02f4cd23_8 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_65ef02f4cd23_8 4, check_65ef02f4cd23_8 5, check_65ef02f4cd23_8 6) = (false, true, true) := by decide

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文
第十条　地方储备粮轮换应当遵循有利于保持粮食市场稳定、保证质量、节约费用、结合加工的原则，以储存品质为依据，以储存年限为参考，实行均衡轮换。
地方储备粮轮换应当按照国家有关规定，主要通过交易批发市场及相关网上平台公开竞价方式进行，也可以采取直接收购、邀标竞价销售等方式进行。
承储企业应当在轮换计划规定时间内完成地方储备粮轮换任务。每批次轮换架空期不得超过四个月。如遇有特殊情况，经本级粮食和储备行政管理部门批准，可适当延长轮换架空期，延长期内承储企业不能享受相应财政保管费用补贴。
数量上限 · 「不得超过四个月」
-/
def check_65ef02f4cd23_10 := ceilingMet 4
theorem rule_65ef02f4cd23_10 (actual : Nat) : check_65ef02f4cd23_10 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_65ef02f4cd23_10 3, check_65ef02f4cd23_10 4, check_65ef02f4cd23_10 5) = (true, true, false) := by decide

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文
第二十条　承储企业有违反本条例规定的违法情形且情节严重的，对其法定代表人、主要负责人、直接负责的主管人员和其他直接责任人员处以其上一年度从本企业取得收入的一倍以上十倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上十倍以下罚款」
-/
def check_65ef02f4cd23_20 := scaledBand 1 10
theorem rule_65ef02f4cd23_20 (base paid : Nat) :
    check_65ef02f4cd23_20 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 9 * base :=
  scaled_offset 1 10 base paid (by decide)
example : (check_65ef02f4cd23_20 101 100, check_65ef02f4cd23_20 101 101, check_65ef02f4cd23_20 101 1010, check_65ef02f4cd23_20 101 1011, check_65ef02f4cd23_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文
第二十四条　在供热期间，供热单位应当实行二十四小时不间断服务，保证安全、稳定、连续供热，并加强巡视检查，对发现的问题和接到的报修应当及时处理，不得擅自停止供热。
采用分散锅炉间歇式供热的，每天锅炉供热运行时间不得少于十六小时。
供热设施发生故障不能正常供热，需要停热八小时以上的，供热单位应当及时通知用户，并立即组织抢修，及时恢复供热，同时报告所在地供热行政主管部门。连续停热超过二十四小时的，供热单位应当自停热之日起至恢复供热之日止，按日向用户退还日标准热费两倍的热费，退还热费总额不超过用户当期交纳的热费。
数量下限 · 「不得少于十六小时」
-/
def check_0020b69fd860_24 := floorMet 16
theorem rule_0020b69fd860_24 (actual : Nat) : check_0020b69fd860_24 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_0020b69fd860_24 15, check_0020b69fd860_24 16, check_0020b69fd860_24 17) = (false, true, true) := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文
第二十四条　管道燃气经营者因施工、检修、更换设施等原因需要临时调整供气量或者暂停供气时，应当避免对用户的生产、生活造成严重影响或者损失，将作业时间和影响区域提前四十八小时予以公告或者书面通知燃气用户，并按照有关规定及时恢复正常供气；因突发事件影响供气的，应当启动应急预案，采取紧急措施并及时通知燃气用户。
燃气经营者不得擅自停业、歇业。确需停业、歇业的，应当事先对其供应范围内的燃气用户的正常用气作出妥善安排，并提前九十个工作日向所在地燃气管理部门提交书面报告，经批准方可停业、歇业。
提前量 · 「提前四十八小时」
-/
def check_94644be9d427_24 := leadDifference 48
theorem rule_94644be9d427_24 (actual : Nat) : check_94644be9d427_24 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_94644be9d427_24 47, check_94644be9d427_24 48, check_94644be9d427_24 49) = (-1, 0, 1) := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文
第五十六条　违反本条例规定，燃气用户及相关单位和个人有下列行为之一的，由燃气管理部门或者其他相关部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；涉嫌犯罪的，依法移送有关机关处理：
（一）进行危害燃气设施安全的装饰装修活动的；
（二）擅自倾倒燃气气瓶残液的；
（三）改换燃气气瓶检验标志和漆色的；
（四）违规使用气液双相气瓶或者液相瓶的；
（五）在地下或者半地下建筑物内、高层民用建筑内，公共用餐区域和大中型商店建筑内的厨房放置气瓶或者使用瓶装燃气的；
（六）加热、撞击、倒卧、曝晒气瓶的。
罚款上限 · 「十万元以下罚款」
-/
def check_94644be9d427_56 := ceilingMet 10000000
theorem rule_94644be9d427_56 (actual : Nat) : check_94644be9d427_56 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_94644be9d427_56 9999999, check_94644be9d427_56 10000000, check_94644be9d427_56 10000001) = (true, true, false) := by decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文
第十三条　城镇总体规划应当安排与城镇性质、规模和发展需要相适应的绿化用地面积，并应当优化绿地分布结构，实现绿化覆盖的均衡化。城镇建成区绿地率不得低于百分之三十五，绿化覆盖率不得低于百分之四十。
比例下限 · 「不得低于百分之三十五」
-/
def check_6dc80aa549da_13 := fractionMin 35 100
theorem rule_6dc80aa549da_13 (total part : Nat) :
    check_6dc80aa549da_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_6dc80aa549da_13 100 34, check_6dc80aa549da_13 100 35, check_6dc80aa549da_13 100 36, check_6dc80aa549da_13 0 0, check_6dc80aa549da_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文
第十四条　建设项目应当按照规划安排附属绿化用地。
城乡规划行政主管部门在办理相关审批手续时，应当按照绿地系统规划、控制性详细规划和下列标准确定建设项目附属绿化用地：
（一）新建居住区的绿地面积不得低于居住区总用地面积的百分之三十；
（二）城镇道路主干道绿化带用地面积不得低于道路总用地面积的百分之二十，次干道绿化带用地面积不得低于道路总用地面积的百分之十五；
（三）学校、医院、休疗养院所、机关团体、公共文化设施等绿地面积不得低于单位总用地面积的百分之三十五；
（四）交通枢纽、仓储、商业中心等绿地面积不得低于项目总用地面积的百分之二十；
（五）产生有害性气体及污染企业的绿地面积不得低于项目总用地面积的百分之三十，并根据国家标准设立不少于五十米的防护林带；
（六）城镇内河、海、湖等水体及铁路旁的防护林带宽度应当根据水利、铁路等用地范围，条件允许的应当不少于三十米，并符合河道防洪、铁路安全运输等要求；
（七）生产绿地面积不得低于城镇建成区总面积的百分之二。
属于旧城改造区的建设项目附属绿化用地标准，按照国家有关规定执行，并严格履行审批程序。
数量下限 · 「不少于五十米」
-/
def check_6dc80aa549da_14 := floorMet 50
theorem rule_6dc80aa549da_14 (actual : Nat) : check_6dc80aa549da_14 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_6dc80aa549da_14 49, check_6dc80aa549da_14 50, check_6dc80aa549da_14 51) = (false, true, true) := by decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文
第四十二条　违反本条例规定，擅自砍伐、移植城镇树木的，由城镇绿化行政主管部门责令停止违法行为，限期补植树木，并可以处所砍伐、移植树木价值三倍以上五倍以下罚款；造成损失的，应当依法承担赔偿责任。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_6dc80aa549da_42 := scaledBand 3 5
theorem rule_6dc80aa549da_42 (base paid : Nat) :
    check_6dc80aa549da_42 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_6dc80aa549da_42 101 302, check_6dc80aa549da_42 101 303, check_6dc80aa549da_42 101 505, check_6dc80aa549da_42 101 506, check_6dc80aa549da_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文
第十七条　失业人员失业前所在单位和本人按照规定累计缴费时间满1年不足5年的，领取失业保险金的期限最长为12个月，其中累计缴费时间满1年的，可领取3个月的失业保险金。累计缴费时间每增加1年，增加3个月的失业保险金；累计缴费时间满5年不足10年的，从第5年开始，累计缴费时间每增加1年，增加1个月的失业保险金，领取失业保险金的期限最长为18个月；累计缴费时间满10年及其以上的，领取失业保险金的期限最长为24个月。
失业人员就业后再次失业的，缴费时间按重新就业后的缴费时间计算。领取失业保险金的期限可以与前次失业应领取而尚未领取的失业保险金的期限合并计算，但最长不超过24个月。
数量上限 · 「最长为12个月」
-/
def check_3aadb7c6210c_17 := ceilingMet 12
theorem rule_3aadb7c6210c_17 (actual : Nat) : check_3aadb7c6210c_17 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_3aadb7c6210c_17 11, check_3aadb7c6210c_17 12, check_3aadb7c6210c_17 13) = (true, true, false) := by decide

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文
第二十三条　用人单位招用的农民合同制工人连续工作满1年，用人单位已为其缴纳失业保险费，劳动合同期满未续签或者提前解除劳动合同的，可向失业保险经办机构申请一次性生活补助。月生活补助的标准等同用人单位为其年缴纳失业保险费标准；补助金领取期限为连续工作每满1年且用人单位累计缴费满1年的，补助1个月，但最长不超过12个月。
数量上限 · 「不超过12个月」
-/
def check_3aadb7c6210c_23 := ceilingMet 12
theorem rule_3aadb7c6210c_23 (actual : Nat) : check_3aadb7c6210c_23 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_3aadb7c6210c_23 11, check_3aadb7c6210c_23 12, check_3aadb7c6210c_23 13) = (true, true, false) := by decide

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文
第八条　见义勇为行为人及其近亲属可以向见义勇为行为发生地的见义勇为基金会（协会）申报见义勇为行为；居民委员会、村民委员会以及行为人所在单位，应当主动及时地向见义勇为行为发生地的见义勇为基金会（协会）申报见义勇为行为。
公安机关在处理治安案件和刑事案件时发现见义勇为行为的，应当告知见义勇为行为人享有申报的权利。
申报时限为见义勇为行为发生之日起六个月内；情况复杂的，可以延长，但最长不得超过一年。
数量上限 · 「最长不得超过一年」
-/
def check_d780a4c143d3_8 := ceilingMet 1
theorem rule_d780a4c143d3_8 (actual : Nat) : check_d780a4c143d3_8 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_d780a4c143d3_8 0, check_d780a4c143d3_8 1, check_d780a4c143d3_8 2) = (true, true, false) := by decide

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文
第二十七条　幼儿园应当执行国家和省有关托幼机构卫生保健的规定，建立健全卫生保健制度，提供符合食品安全和卫生标准的食物和饮用水，合理安排睡眠、进餐、盥洗等一日生活活动。
全日制幼儿园户外活动时间每日不少于二小时，寄宿制幼儿园户外活动时间每日不少于三小时，寒冷、炎热季节或者不适合户外活动的天气，应当科学调整。
未经家长事前同意，幼儿园不得给儿童服用任何药品。但儿童突发疾病且可能出现不良后果的，经园长批准，可以由保健医按处方喂药，并及时告知家长。
数量下限 · 「不少于二小时」
-/
def check_c9f258317277_27 := floorMet 2
theorem rule_c9f258317277_27 (actual : Nat) : check_c9f258317277_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c9f258317277_27 1, check_c9f258317277_27 2, check_c9f258317277_27 3) = (false, true, true) := by decide

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文
第三十条　学校每学期应当进行不少于两次的内部安全检查。对检查中发现的安全问题或者隐患，应当及时采取措施解决；学校不能解决的，应当及时报告学校主管部门和举办者，由学校主管部门或者举办者予以解决。
数量下限 · 「不少于两次」
-/
def check_343cf70ce6f5_30 := floorMet 2
theorem rule_343cf70ce6f5_30 (actual : Nat) : check_343cf70ce6f5_30 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_343cf70ce6f5_30 1, check_343cf70ce6f5_30 2, check_343cf70ce6f5_30 3) = (false, true, true) := by decide

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文
第十三条　宗教团体和寺院、宫观、清真寺、教堂（以下称寺观教堂）开展宗教教职人员教育培训，学习时间在三个月以上的，应当按照国家规定报市宗教事务部门审批；不超过三个月的，应当将培训内容、人数、地点、授课人员等情况报培训举办地县宗教事务部门备案。
数量上限 · 「不超过三个月」
-/
def check_882c7199b59d_13 := ceilingMet 3
theorem rule_882c7199b59d_13 (actual : Nat) : check_882c7199b59d_13 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_882c7199b59d_13 2, check_882c7199b59d_13 3, check_882c7199b59d_13 4) = (true, true, false) := by decide

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文
第十四条　筹备设立宗教活动场所，由宗教团体向拟设立场所所在地的县宗教事务部门提出申请。筹备设立申请获得批准后，宗教团体组建的筹备组织方可办理筹建事项。
宗教活动场所的筹备设立事项应当在批准的筹备设立期限内完成，筹备设立期限一般不超过五年。未在批准期限内完成的，经筹备设立批准机关批准，可以适当延长，但延长期限不得超过二年。
筹备设立事项在延长期限内仍然无法完成的，该筹备设立许可失效。提出筹备设立申请的宗教团体应当做好相关善后事宜。
数量上限 · 「不超过五年」
-/
def check_882c7199b59d_14 := ceilingMet 5
theorem rule_882c7199b59d_14 (actual : Nat) : check_882c7199b59d_14 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_882c7199b59d_14 4, check_882c7199b59d_14 5, check_882c7199b59d_14 6) = (true, true, false) := by decide

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文
第十六条　代表在闭会期间的活动以集体活动为主，以代表小组活动为基本形式。
代表在本级或者下级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团协助下，可以按照便于组织和开展活动的原则，根据地域、领域等组成代表小组。代表小组组长、副组长由代表推选，代表小组活动由组长、副组长召集。代表小组应当建立完善活动制度，制定年度活动计划。代表小组活动一年不少于两次。县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当重视代表小组长的履职学习，充分发挥代表小组长的作用。
县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，应当为代表小组开展活动提供相对固定的活动场所，其建设和运行经费纳入本级人民政府财政预算。
县级以上的地方各级人民代表大会代表，可以参加下级人民代表大会代表的代表小组活动。
数量下限 · 「不少于两次」
-/
def check_fb49ccef8641_16 := floorMet 2
theorem rule_fb49ccef8641_16 (actual : Nat) : check_fb49ccef8641_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fb49ccef8641_16 1, check_fb49ccef8641_16 2, check_fb49ccef8641_16 3) = (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文
第二十二条　县级以上的地方各级人民代表大会常务委员会设立代表工作委员会，作为常务委员会的工作机构。
县级以上的地方各级人民代表大会常务委员会制定年度代表工作计划，依法统筹组织和安排代表履职活动，增强代表履职活动的计划性、组织性和规范性。
代表参加由各级人民代表大会、专门委员会、人民代表大会常务委员会办事机构、工作机构或者乡、民族乡、镇的人民代表大会主席团召开的各类会议、组织的各项履职活动以及代表小组活动的时间，省人民代表大会代表一年不少于二十天，市人民代表大会代表一年不少于十五天，县、乡人民代表大会代表一年不少于十天。
数量下限 · 「不少于二十天」
-/
def check_fb49ccef8641_22 := floorMet 20
theorem rule_fb49ccef8641_22 (actual : Nat) : check_fb49ccef8641_22 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_fb49ccef8641_22 19, check_fb49ccef8641_22 20, check_fb49ccef8641_22 21) = (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文
第四条　下列土地应当用于承包给新增人口或者用于《土地承包法》第二十八条规定个别调整承包地的特殊情形：
（一）集体经济组织依法预留的机动地；
（二）通过依法开垦等方式增加的；
（三）承包方依法、自愿交回的；
（四）发包方依法收回的。
前款所列土地在未用于承包给新增人口或者个别调整承包地之前，应当通过招标、公开协商等方式承包，承包期不得超过3年。
数量上限 · 「不得超过3年」
-/
def check_06a8b8388e5b_4 := ceilingMet 3
theorem rule_06a8b8388e5b_4 (actual : Nat) : check_06a8b8388e5b_4 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_06a8b8388e5b_4 2, check_06a8b8388e5b_4 3, check_06a8b8388e5b_4 4) = (true, true, false) := by decide

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文
第十一条　以其他方式承包农村土地的，发包方应当拟订承包方案，并向全体村民公示。公示时间不得少于15日。集体经济组织成员要求听证的，发包方应当组织听证。
承包方案应当包括承包土地的名称、坐落、面积、用途、承包方式、承包主体范围、承包期限、起止日期、双方权利义务、违约责任、支付方式以及其他应当注明的事项。
数量下限 · 「不得少于15日」
-/
def check_06a8b8388e5b_11 := floorMet 15
theorem rule_06a8b8388e5b_11 (actual : Nat) : check_06a8b8388e5b_11 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_06a8b8388e5b_11 14, check_06a8b8388e5b_11 15, check_06a8b8388e5b_11 16) = (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文
第九条　农民专业合作社成员可以用货币出资，也可以用实物、知识产权、土地承包经营权等能够用货币估价并可以依法转让的非货币财产作价出资。以非货币财产出资的，由农民专业合作社组成的评估组评估作价或者委托专门机构评估作价，经成员大会三分之二以上人数通过认可。以土地承包经营权出资的，出资年限不得超过土地承包剩余年限。
农民专业合作社成员不得以劳务、信用、自然人姓名、商誉、特许经营权或者设定担保的财产等作价出资。
比例下限 · 「三分之二以上」
-/
def check_7ce4974ab7a9_9 := fractionMin 2 3
theorem rule_7ce4974ab7a9_9 (total part : Nat) :
    check_7ce4974ab7a9_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_7ce4974ab7a9_9 3 1, check_7ce4974ab7a9_9 3 2, check_7ce4974ab7a9_9 3 3, check_7ce4974ab7a9_9 0 0, check_7ce4974ab7a9_9 3 4) =
    (false, true, true, false, false) := by decide

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文
第六十八条　常务委员会会议审议撤职案时，被提出撤职的人员所在机关的负责人应当到会听取审议情况，回答询问。
撤职案提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票或者无记名按表决器方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_2f9819b82902_68 := moreThanHalf
theorem rule_2f9819b82902_68 (total yes : Nat) :
    check_2f9819b82902_68 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2f9819b82902_68 6 3, check_2f9819b82902_68 6 4, check_2f9819b82902_68 5 3, check_2f9819b82902_68 5 6, check_2f9819b82902_68 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第三十八条　建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的有效期限为1年。期满需要延期的，应当在有效期满30日内依法办理延期手续。延期只能进行1次，延期的期限不得超过1年。有效期满未办理延期手
续的，上述许可证书自行失效。
建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证以及核实规划证明，由省城乡规划主管部门统一印制，不得买卖或者转让。
数量上限 · 「不得超过1年」
-/
def check_13dc0411ae5a_38 := ceilingMet 1
theorem rule_13dc0411ae5a_38 (actual : Nat) : check_13dc0411ae5a_38 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_13dc0411ae5a_38 0, check_13dc0411ae5a_38 1, check_13dc0411ae5a_38 2) = (true, true, false) := by decide

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文
第十四条　基层工会非专职委员，因工会工作需要占用工作时间，工会应当事先通知所在单位；占用工作时间每月不超过3个工作日，可以与所在单位协商在本年度累计使用，其工资照发，其他待遇不受影响。
数量上限 · 「不超过3个工作日」
-/
def check_d70e081f13f4_14 := ceilingMet 3
theorem rule_d70e081f13f4_14 (actual : Nat) : check_d70e081f13f4_14 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d70e081f13f4_14 2, check_d70e081f13f4_14 3, check_d70e081f13f4_14 4) = (true, true, false) := by decide

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文
第十条　村民会议由本村十八周岁以上的村民组成。
召开村民会议，应当有本村十八周岁以上村民的过半数参加，或者有本村三分之二以上的户的代表参加，所作决定应当经到会人员的过半数通过。
村民会议由村民委员会召集，每年至少召开一次。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议。召集村民会议，应当在十日前通知村民。
比例下限 · 「三分之二以上」
-/
def check_c28e43681fd5_10 := fractionMin 2 3
theorem rule_c28e43681fd5_10 (total part : Nat) :
    check_c28e43681fd5_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_c28e43681fd5_10 3 1, check_c28e43681fd5_10 3 2, check_c28e43681fd5_10 3 3, check_c28e43681fd5_10 0 0, check_c28e43681fd5_10 3 4) =
    (false, true, true, false, false) := by decide

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文
第十五条　村民代表会议由村民委员会召集。村民代表会议每季度举行一次。有五分之一以上的村民代表提议，应当召集村民代表会议。召集村民代表会议，应当在五日前通知村民代表。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意。村民代表会议的决定不得与村民会议的决定相抵触。
过半数 · 「过半数」
-/
def check_c28e43681fd5_15 := moreThanHalf
theorem rule_c28e43681fd5_15 (total yes : Nat) :
    check_c28e43681fd5_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c28e43681fd5_15 6 3, check_c28e43681fd5_15 6 4, check_c28e43681fd5_15 5 3, check_c28e43681fd5_15 5 6, check_c28e43681fd5_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文
第十六条　村民代表由村民选举委员会在选民登记前组织村民按相邻居住的每五至十五户推选一人，或者由各村民小组推选若干人。但代表的总数不得少于三十五人。村民代表的推选方式和数量由村民会议决定。村民代表的任期与村民委员会的任期相同。村民代表可以连选连任。
村民代表应当向其推选户或者村民小组负责，接受村民监督。村民代表不履行职责的，由原推选户或者村民小组取消其代表资格，另行推选他人。
村民代表出现空缺时，随时推选。
数量下限 · 「不得少于三十五人」
-/
def check_c28e43681fd5_16 := floorMet 35
theorem rule_c28e43681fd5_16 (actual : Nat) : check_c28e43681fd5_16 actual = true ↔ 35 - actual = 0 :=
  floor_gap 35 actual
example : (check_c28e43681fd5_16 34, check_c28e43681fd5_16 35, check_c28e43681fd5_16 36) = (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文
第二十条　违反本办法第七条、第十条规定，有下列行为之一的，由县级以上气象主管机构按照权限责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）在地面气象探测环境保护范围内兴建建筑物、设置遮挡物或者进行其他危害气象探测环境活动的；
（二）在高空气象探测环境保护范围内设置架空电线、高大建筑物和影响探空讯号
干扰源的；
（三）在天气雷达站附近设置影响雷达工作干扰源的；
（四）侵占、损毁或者擅自移动气象设施的。
罚款上限 · 「五万元以下罚款」
-/
def check_65e28550e7d9_20 := ceilingMet 5000000
theorem rule_65e28550e7d9_20 (actual : Nat) : check_65e28550e7d9_20 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_65e28550e7d9_20 4999999, check_65e28550e7d9_20 5000000, check_65e28550e7d9_20 5000001) = (true, true, false) := by decide

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文
第四十一条　矿山企业的职工，每年接受不少于20小时的在职安全教育。
矿山企业必须按照下列规定对生产作业人员进行安全教育、培训：
（一）新进矿的井下工人，接受安全教育、培训时间不得少于72小时，考试合格后，必须在有经验的工人带领下工作4个月，经考核合格，方可独立上岗作业；
（二）新进露天矿的工人和油（气）田工人，接受安全教育、培训时间不得少于40小时，经考试合格，方可上岗作业；
（三）调换工种和采用新工艺作业的人员，必须重新培训，经考试合格，方可上岗作业。
职工安全教育、培训情况和考核结果，应当存档。
数量下限 · 「不少于20小时」
-/
def check_8b7aaf407bf8_41 := floorMet 20
theorem rule_8b7aaf407bf8_41 (actual : Nat) : check_8b7aaf407bf8_41 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_8b7aaf407bf8_41 19, check_8b7aaf407bf8_41 20, check_8b7aaf407bf8_41 21) = (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文
第四十四条　建立健全科学技术工作者继续教育制度。中级技术职称以上的科学技术工作者，每年接受继续教育的时间不少于12个工作日，初级技术职称的科学技术工作者，每年接受继续教育时间不少于7个工作日。
接受继续教育期间，一切待遇不变。
数量下限 · 「不少于12个工作日」
-/
def check_6624395082bc_44 := floorMet 12
theorem rule_6624395082bc_44 (actual : Nat) : check_6624395082bc_44 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_6624395082bc_44 11, check_6624395082bc_44 12, check_6624395082bc_44 13) = (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文
第四十一条　违反本办法第十七条有下列行为之一的，责令停止违法行为，没收非法所得，恢复原状或者采取其他补救措施，既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担，并可按照下列规定处以罚款：
（一）新开河道、改变河势的，处10000元以上100000元以下罚款；
（二）挖沙、采石、取土、淘金，翻动土体对河道有不利影响的，属于经营性的处10000元以上100000元以下罚款；属于非经营性的处5000元以下罚款；
（三）爆破、钻探、打井的，处50000元以下罚款；
（四）挖筑鱼池（塘）、从事水产品养殖、修建设施、存放物资的，处30000元以下罚款；
（五）开垦土地、开采地下资源、进行考古发掘的，处20000元以下罚款。
罚款上限 · 「5000元以下罚款」
-/
def check_74cae7631d21_41 := ceilingMet 500000
theorem rule_74cae7631d21_41 (actual : Nat) : check_74cae7631d21_41 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_74cae7631d21_41 499999, check_74cae7631d21_41 500000, check_74cae7631d21_41 500001) = (true, true, false) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第二十条　客运出租汽车经营者在经营期限内，不得擅自暂停或者终止经营。需要变更许可事项或者暂停、终止经营的，应当提前三十日向原许可机关提出申请，依照有关规定办理相关手续。
客运出租汽车经营者合并、分立或者变更经营主体名称，应当到原许可机关办理相关手续。
提前量 · 「提前三十日」
-/
def check_88b55be550a7_20 := leadDifference 30
theorem rule_88b55be550a7_20 (actual : Nat) : check_88b55be550a7_20 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_88b55be550a7_20 29, check_88b55be550a7_20 30, check_88b55be550a7_20 31) = (-1, 0, 1) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文
第三十四条　对违反本条例第十五、十八、二十、二十四、二十七、三十一条规定，实施损害市政公用设施或者影响市政公用设施使用功能行为的，由市政公用设施行政主管部门或者其他有关行政管理部门责令停止侵害行为。未造成设施损坏但拒不停止侵害行为的，可处2000元以下罚款；造成设施损坏的，除责令赔偿损失外，可处赔偿费1至5倍的罚款；但最高不得超过2万元；构成治安管理处罚的，由公安机关依照《中华
人民共和国治安管理处罚法》处罚；构成犯罪的，由司法机关依法追究刑事责任。
罚款上限 · 「2000元以下罚款」
-/
def check_af4bfef039e4_34 := ceilingMet 200000
theorem rule_af4bfef039e4_34 (actual : Nat) : check_af4bfef039e4_34 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_af4bfef039e4_34 199999, check_af4bfef039e4_34 200000, check_af4bfef039e4_34 200001) = (true, true, false) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文
第三十五条　对违反本条例第十六、十九、二十一、二十六、二十八、二十九、三十二、三十三条规定，擅自从事影响市政公用设施安全的行为的，由市政公用设施行政主管部门或者其他有关行政管理部门责令限期改正，逾期未改正的，责令停止违法行为。对未造成设施损坏的，可处1000元以下罚款；造成设施损坏的，除责令赔偿损失外，可处赔偿费1至3倍的罚款，但最高不得超过2万元。
罚款上限 · 「1000元以下罚款」
-/
def check_af4bfef039e4_35 := ceilingMet 100000
theorem rule_af4bfef039e4_35 (actual : Nat) : check_af4bfef039e4_35 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_af4bfef039e4_35 99999, check_af4bfef039e4_35 100000, check_af4bfef039e4_35 100001) = (true, true, false) := by decide

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文
第十三条　歌舞娱乐场所、互联网上网服务营业场所不得接纳未成年人。除国家法定节假日外，游艺娱乐场所不得向中、小学生和其他不满18周岁的未成年人提供电子游戏服务。
未满周岁 · 「不满18周岁」
-/
def check_808fd3eea8c1_13 := younger 18
theorem rule_808fd3eea8c1_13 (actual : Nat) : check_808fd3eea8c1_13 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_808fd3eea8c1_13 17, check_808fd3eea8c1_13 18, check_808fd3eea8c1_13 19) = (true, false, false) := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文
第五条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
年满周岁 · 「年满十八周岁」
-/
def check_444f7ceef8f3_5 := floorMet 18
theorem rule_444f7ceef8f3_5 (actual : Nat) : check_444f7ceef8f3_5 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_444f7ceef8f3_5 17, check_444f7ceef8f3_5 18, check_444f7ceef8f3_5 19) = (false, true, true) := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文
第二十二条　村民选举委员会在选举日的五日前张榜公布选举时间和投票地点。
因故不能按期进行选举的，村民选举委员会可以重新确定选举日期，但推迟时间不得超过三个月。
数量上限 · 「不得超过三个月」
-/
def check_444f7ceef8f3_22 := ceilingMet 3
theorem rule_444f7ceef8f3_22 (actual : Nat) : check_444f7ceef8f3_22 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_444f7ceef8f3_22 2, check_444f7ceef8f3_22 3, check_444f7ceef8f3_22 4) = (true, true, false) := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文
第二十八条　选民自己不能填写选票的，可以委托其信任的、候选人以外的其他人代写。选民在选举期间外出不能参加投票的，经村民选举委员会同意，可以书面委托本村近亲属选民代为投票。每一选民接受的委托不得超过三人。
村民选举委员会应当核实委托投票的证明材料，在投票选举三日前公布委托人和受委托人名单。
代写和受委托投票的，不能违背委托人的意愿。
数量上限 · 「不得超过三人」
-/
def check_444f7ceef8f3_28 := ceilingMet 3
theorem rule_444f7ceef8f3_28 (actual : Nat) : check_444f7ceef8f3_28 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_444f7ceef8f3_28 2, check_444f7ceef8f3_28 3, check_444f7ceef8f3_28 4) = (true, true, false) := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文
第三十八条　村民委员会成员任期内有下列情形之一的，其职务自行终止：
（一）丧失行为能力的；
（二）被判处刑罚的；
（三）连续两次被村民会议或者村民代表会议评议为不称职的。
连续两次评议的时间间隔，不得少于三个月。
数量下限 · 「不得少于三个月」
-/
def check_444f7ceef8f3_38 := floorMet 3
theorem rule_444f7ceef8f3_38 (actual : Nat) : check_444f7ceef8f3_38 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_444f7ceef8f3_38 2, check_444f7ceef8f3_38 3, check_444f7ceef8f3_38 4) = (false, true, true) := by decide

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文
第十四条　水利工程实行质量保修制度。保修期限按法律法规和合同约定执行。合同约定的水利工程保修期不得低于一年。
在保修期内出现工程质量问题，一般由施工单位负责保修，所需费用由责任方承担。
工程质量出现永久性缺陷的，承担责任的期限不受以上保修期限制。
数量下限 · 「不得低于一年」
-/
def check_9e757a629462_14 := floorMet 1
theorem rule_9e757a629462_14 (actual : Nat) : check_9e757a629462_14 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_9e757a629462_14 0, check_9e757a629462_14 1, check_9e757a629462_14 2) = (false, true, true) := by decide

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文
第二十条　生产建设项目的水土保持方案服务期不超过十年。
水土保持方案服务期满后，生产建设项目仍需继续运行并造成水土流失的，生产建设单位应当对水土保持方案进行重新编制或者补充、修改，并在方案服务期满三十日前，报原审批机关批准。
自水土保持方案批准之日起超过五年开工建设的，应当重新编制水土保持方案，并报原审批机关批准。
数量上限 · 「不超过十年」
-/
def check_f7223c0aa50d_20 := ceilingMet 10
theorem rule_f7223c0aa50d_20 (actual : Nat) : check_f7223c0aa50d_20 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_f7223c0aa50d_20 9, check_f7223c0aa50d_20 10, check_f7223c0aa50d_20 11) = (true, true, false) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第十四条　生态环境主管部门对排污单位开展水污染物排放状况监督性监测。污染源监督性监测数据作为环境执法和环境管理的重要依据。
实行排污许可管理的企业事业单位和其他生产经营者应当按照国家有关规定和监测规范对所排放的水污染物进行自行监测，并建立监测数据台账，原始监测记录保存期限不少于三年；不具备监测能力的，可以委托有资质的环境监测机构进行监测。
数量下限 · 「不少于三年」
-/
def check_759fe2726129_14 := floorMet 3
theorem rule_759fe2726129_14 (actual : Nat) : check_759fe2726129_14 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_759fe2726129_14 2, check_759fe2726129_14 3, check_759fe2726129_14 4) = (false, true, true) := by decide

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文
第二十六条　河道采砂权的出让应当通过招标、拍卖、挂牌等交易方式进行。
河道采砂权出让期限不得超过三年。取得河道采砂权的单位和个人应当缴纳河道采砂权出让价款。
数量上限 · 「不得超过三年」
-/
def check_5f86fcfe0080_26 := ceilingMet 3
theorem rule_5f86fcfe0080_26 (actual : Nat) : check_5f86fcfe0080_26 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_5f86fcfe0080_26 2, check_5f86fcfe0080_26 3, check_5f86fcfe0080_26 4) = (true, true, false) := by decide

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文
第十七条　违反本条例的，由公安机关按下列规定处罚：
（一）不按规定申报暂住登记或者申领《暂住证》经通知仍不申报或者申领的，处50元罚款，限期补办；逾期仍不补办的，责令限期离开暂住地。
（二）骗取、冒领、转借、转让、买卖、伪造、变造《暂住证》的，收缴《暂住证》，处500元以下罚款，行为人有违法所得的，除没收违法所得外，处违法所得一至三倍的罚款；是流动人口的，还应责令限期离开暂住地。
罚款上限 · 「500元以下罚款」
-/
def check_b3c01b660b25_17 := ceilingMet 50000
theorem rule_b3c01b660b25_17 (actual : Nat) : check_b3c01b660b25_17 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_b3c01b660b25_17 49999, check_b3c01b660b25_17 50000, check_b3c01b660b25_17 50001) = (true, true, false) := by decide

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文
第十八条　违反本条例的，由有关部门按下列规定处罚：
（一）雇用流动人口务工集体食宿未向卫生部门报告的，卫生部门责令其限期改正，并处1000元以下罚款。
（二）雇用流动人口或者出租房屋给流动人口，发现流动人口有治安、计划生育问题未向有关部门报告的，由公安、计划生育部门处200元至1000元罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_b3c01b660b25_18 := ceilingMet 100000
theorem rule_b3c01b660b25_18 (actual : Nat) : check_b3c01b660b25_18 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_b3c01b660b25_18 99999, check_b3c01b660b25_18 100000, check_b3c01b660b25_18 100001) = (true, true, false) := by decide

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文
第十四条　基础测绘成果实行定期更新制度。基础测绘成果按照以下规定进行更新：
（一）经济建设、国防建设、社会发展和生态保护急需的基础测绘成果应当及时更新；
（二）全省统一的大地控制网和高程控制网不超过十年复测一次；
（三）省级基础地理信息的遥感影像资料更新周期不超过三年，市、县级基础地理信息的遥感影像资料更新周期不超过两年；
（四）1:10000至1:5000和1:2000至1:500国家基本比例尺地图、影像图和数字化产品更新周期分别不超过三年和四年；
（五）基础地理底图与地图集（册）、标准地图等公益性地图更新周期不超过三年。
有关部门和单位应当按照国家规定，及时向同级自然资源主管部门提供或者共享有关行政区域界线、地名地址、水系、交通、居民地、植被等地理信息的变化情况。
数量上限 · 「不超过十年」
-/
def check_fa85c2912a87_14 := ceilingMet 10
theorem rule_fa85c2912a87_14 (actual : Nat) : check_fa85c2912a87_14 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_fa85c2912a87_14 9, check_fa85c2912a87_14 10, check_fa85c2912a87_14 11) = (true, true, false) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文
第二十五条　经营者停止提供商品或者服务的，应当事先告知消费者，并与消费者协商作出妥善安排；给消费者造成损害的，还应当给予消费者合理的赔偿。
从事公用事业的经营者因自身原因或者消费者未支付费用等停止提供商品或者服务的，应当提前三个工作日告知消费者。
提前量 · 「提前三个工作日」
-/
def check_7a9adcfda7c8_25 := leadDifference 3
theorem rule_7a9adcfda7c8_25 (actual : Nat) : check_7a9adcfda7c8_25 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_7a9adcfda7c8_25 2, check_7a9adcfda7c8_25 3, check_7a9adcfda7c8_25 4) = (-1, 0, 1) := by decide

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文
第二条　本条例适用于本省行政区域内湿地保护、利用、修复及相关管理活动。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域，但是水田以及用于养殖的人工的水域和滩涂除外。
江河、湖泊、海域等的湿地保护、利用、修复及相关管理活动，还应当适用有关法律、法规的规定。
数量上限 · 「不超过六米」
-/
def check_bf7631348d3d_2 := ceilingMet 6
theorem rule_bf7631348d3d_2 (actual : Nat) : check_bf7631348d3d_2 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_bf7631348d3d_2 5, check_bf7631348d3d_2 6, check_bf7631348d3d_2 7) = (true, true, false) := by decide

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文
第十五条　建设项目确需临时占用湿地的，应当依照法律、法规的规定办理。临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。临时占用湿地的审批部门应当对用地单位或者个人恢复湿地的情况进行监督。
数量上限 · 「不得超过二年」
-/
def check_bf7631348d3d_15 := ceilingMet 2
theorem rule_bf7631348d3d_15 (actual : Nat) : check_bf7631348d3d_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_bf7631348d3d_15 1, check_bf7631348d3d_15 2, check_bf7631348d3d_15 3) = (true, true, false) := by decide

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文
第九条　煤矿企业应当依法设置安全生产管理机构或者配备专职安全生产管理人员，煤矿应当按照规定配备矿长、总工程师和分管安全、生产、机电的副矿长，以及负责采煤、掘进、机电运输、通风、地质测量工作的专业技术人员。每班应当配备专职安全检查人员负责井下安全检查。小煤矿企业配备专职安全检查人员不得少于五人。
煤矿企业应当按照国家有关规定建立、健全技术管理体系，为煤矿安全生产提供技术保障。
数量下限 · 「不得少于五人」
-/
def check_80cae21d12f7_9 := floorMet 5
theorem rule_80cae21d12f7_9 (actual : Nat) : check_80cae21d12f7_9 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_80cae21d12f7_9 4, check_80cae21d12f7_9 5, check_80cae21d12f7_9 6) = (false, true, true) := by decide

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文
第十九条　毁坏、拆除或者擅自移动牛河梁遗址保护范围和建设控制地带的保护标志和界桩的，由文物行政部门给予警告，可以并处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_0d324779ffc9_19 := ceilingMet 50000
theorem rule_0d324779ffc9_19 (actual : Nat) : check_0d324779ffc9_19 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_0d324779ffc9_19 49999, check_0d324779ffc9_19 50000, check_0d324779ffc9_19 50001) = (true, true, false) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第十条　已投入使用但尚未划分物业管理区域的或者需要调整物业管理区域的，县物业行政主管部门应当会同街道办事处或者乡镇人民政府，在征求相关业主意见后划分或者调整，并在相应区域内显著位置进行不少于七日的公告。调整物业管理区域的，还应当征得相应区域内专有部分占建筑物总面积过半数的业主且占总人数过半数的业主同意。
数量下限 · 「不少于七日」
-/
def check_c717c743a0b1_10 := floorMet 7
theorem rule_c717c743a0b1_10 (actual : Nat) : check_c717c743a0b1_10 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_c717c743a0b1_10 6, check_c717c743a0b1_10 7, check_c717c743a0b1_10 8) = (false, true, true) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第五十一条　物业服务合同签订前，业主委员会应当将拟签订的物业服务合同在物业管理区域内显著位置公示，充分听取业主意见后，再提交业主大会通过。物业服务合同内容确需调整的，业主委员会应当将调整的内容在物业管理区域内显著位置公示，并按照业主大会规定的程序确认调整。
前款规定的公示时间不得少于十日。
物业服务企业应当按照物业服务合同约定指派项目负责人。
数量下限 · 「不得少于十日」
-/
def check_c717c743a0b1_51 := floorMet 10
theorem rule_c717c743a0b1_51 (actual : Nat) : check_c717c743a0b1_51 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_c717c743a0b1_51 9, check_c717c743a0b1_51 10, check_c717c743a0b1_51 11) = (false, true, true) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第五十二条　物业服务合同期限届满九十日前，业主委员会应当召集业主大会会议，讨论决定物业服务企业的聘用事宜。业主大会决定续聘的，应当与物业服务企业签订新的物业服务合同；不续聘的，应当及时告知物业服务企业。
提前解除物业服务合同的，提出解除合同的一方应当于六十日前书面告知合同另一方，在物业管理区域内显著位置进行不少于七日的公告，并书面告知县物业行政主管部门、街道办事处或者乡镇人民政府。
数量下限 · 「不少于七日」
-/
def check_c717c743a0b1_52 := floorMet 7
theorem rule_c717c743a0b1_52 (actual : Nat) : check_c717c743a0b1_52 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_c717c743a0b1_52 6, check_c717c743a0b1_52 7, check_c717c743a0b1_52 8) = (false, true, true) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第五十七条　物业服务收费可以采取包干制或者酬金制等方式。实行酬金制的，物业服务企业应当按照规定对物业服务各项资金的收支建立台账，定期如实公示并接受业主监督和业主委员会核查。
物业服务企业可以根据物业服务合同预收物业服务费用，预收期限最长不得超过一年。
业主委员会可以根据物业服务合同向物业服务企业收取履约保证金，收取标准由双方协商确定。
数量上限 · 「最长不得超过一年」
-/
def check_c717c743a0b1_57 := ceilingMet 1
theorem rule_c717c743a0b1_57 (actual : Nat) : check_c717c743a0b1_57 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_c717c743a0b1_57 0, check_c717c743a0b1_57 1, check_c717c743a0b1_57 2) = (true, true, false) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第六十二条　物业服务企业应当按照物业服务合同约定和国家有关物业服务标准和规范提供服务，加强物业共用部位、共用设施设备运行状况的日常检查；运行状况应当于每年第四季度向业主委员会书面报告，并在物业管理区域内显著位置进行不少于七日的公告。
物业服务企业不得以业主拖欠物业服务费用、不配合管理等理由，中断或者以限时限量等方式变相中断供水、供电、供气、供热，阻碍业主进入物业管理区域以及实施其他损害业主合法权益的行为。
物业服务企业违反规定以及物业服务合同约定，擅自扩大收费范围、提高收费标准、重复收费，以及合同期满继续服务收费的，业主有权拒绝。
物业服务企业不履行或者不完全履行物业服务合同约定或者法律、法规规定，以及相关行业规范确定的维修、养护、管理和维护义务的，业主委员会可以依法提起诉讼，要求物业服务企业承担继续履行、采取补救措施或者赔偿损失等违约责任。
数量下限 · 「不少于七日」
-/
def check_c717c743a0b1_62 := floorMet 7
theorem rule_c717c743a0b1_62 (actual : Nat) : check_c717c743a0b1_62 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_c717c743a0b1_62 6, check_c717c743a0b1_62 7, check_c717c743a0b1_62 8) = (false, true, true) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第六十九条　物业管理区域内规划用于停放汽车的车位、车库，应当首先满足本物业管理区域内业主的需要，其归属由当事人通过出售、附赠或者出租等方式约定。建设单位未出售或者未附赠的车位、车库，应当公开；业主要求承租的，建设单位不得拒绝。
在满足本物业管理区域内业主的购买和承租需要后还有剩余车位、车库的，可以出租给本物业管理区域外的使用人，但租赁期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_c717c743a0b1_69 := ceilingMet 6
theorem rule_c717c743a0b1_69 (actual : Nat) : check_c717c743a0b1_69 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_c717c743a0b1_69 5, check_c717c743a0b1_69 6, check_c717c743a0b1_69 7) = (true, true, false) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第七十九条　物业保修期满后，发生下列危及安全情形之一，需要立即使用住宅专项维修资金的，由业主委员会或者居（村）民委员会、相关业主提出应急处置方案，或者由物业服务企业提出建议，经业主委员会或者居（村）民委员会、相关业主同意，报送物业行政主管部门于三个工作日内审核同意后使用：
（一）屋面、外墙体防水损坏造成渗漏的；
（二）电梯故障危及人身安全的；
（三）消防设施损坏的；
（四）公共护（围）栏破损严重，危及人身、财产安全的；
（五）楼体外立面有脱落危险的；
（六）共用排水设施因坍塌、堵塞、爆裂等造成功能障碍，危及人身、财产安全的；
（七）其他危及房屋安全的情形。
应急维修费用应当从相关业主的住宅专项维修资金分户账中按照专有部分面积分摊列支，使用情况在物业管理区域内显著位置向相关业主进行不少于七日的公示；涉及已售公有住房的，从公有住房住宅专项维修资金中列支。
数量下限 · 「不少于七日」
-/
def check_c717c743a0b1_79 := floorMet 7
theorem rule_c717c743a0b1_79 (actual : Nat) : check_c717c743a0b1_79 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_c717c743a0b1_79 6, check_c717c743a0b1_79 7, check_c717c743a0b1_79 8) = (false, true, true) := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文
第十二条　供水单位应当建立执行下列卫生管理制度，将执行情况如实记录并按照相关规定保存档案，保存期限不得少于五年：
（一）水质检测、消毒；
（二）供水设备、设施的巡查、保养、维护，储水设备、设施的清洗、消毒；
（三）水质处理设备或者材料的使用、维护、更换；
（四）涉水产品、消毒产品进货查验；
（五）从业人员的健康体检记录、培训记录。
数量下限 · 「不得少于五年」
-/
def check_cbdfd8f27e8b_12 := floorMet 5
theorem rule_cbdfd8f27e8b_12 (actual : Nat) : check_cbdfd8f27e8b_12 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_cbdfd8f27e8b_12 4, check_cbdfd8f27e8b_12 5, check_cbdfd8f27e8b_12 6) = (false, true, true) := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文
第十五条　 **二次供水设施管理单位应当履行设施的日常维护职责，每日对水质进行消毒剂余量检测并记录备查；每半年进行一次常规水质检测，并将检测结果在二十四小时内予以公示；每年自行或者委托专业技术服务机构对贮水设施进行不少于一次的全面清洗、消毒。
清洗、消毒应当符合相关操作流程，保证消毒效果，清洗、消毒后水质经检验合格方可供水。
业主发现二次供水水质疑似受到污染的，可以向业主委员会或者社区报告，也可以直接向所在地人民政府及其有关部门举报；业主委员会或者社区有权要求二次供水设施管理单位对疑似受到污染的水质进行检测，二次供水设施管理单位应当立即进行检测，并将检测结果在二十四小时内予以公示。
数量下限 · 「不少于一次」
-/
def check_cbdfd8f27e8b_15 := floorMet 1
theorem rule_cbdfd8f27e8b_15 (actual : Nat) : check_cbdfd8f27e8b_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_cbdfd8f27e8b_15 0, check_cbdfd8f27e8b_15 1, check_cbdfd8f27e8b_15 2) = (false, true, true) := by decide

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文
第十六条　电信业务经营者因网络维修、改造和建设等原因，影响或者可能造成中断正常电信服务的，必须提前十五日告知用户，并向省电信管理机构报告。
电信业务经营者应当免收在中断电信服务期间电信用户的相关费用；没有及时告知中断电信服务而造成电信用户损失的，应当按照规定给予赔偿。
提前量 · 「提前十五日」
-/
def check_d7c453eee350_16 := leadDifference 15
theorem rule_d7c453eee350_16 (actual : Nat) : check_d7c453eee350_16 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_d7c453eee350_16 14, check_d7c453eee350_16 15, check_d7c453eee350_16 16) = (-1, 0, 1) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第十六条　电梯所有权人委托物业服务企业管理的，电梯运行维护费用的收取由电梯所有权人与物业服务企业在物业服务合同中约定。
电梯运行维护费用应当用于电梯运行维护保养、检验、检测、保险和零部件损耗更换等日常管理费用支出，专款专用。物业服务企业应当每年至少一次公布收支情况，接受业主和业主委员会监督。
数量下限 · 「至少一次」
-/
def check_e5f1bc90fe6c_16 := floorMet 1
theorem rule_e5f1bc90fe6c_16 (actual : Nat) : check_e5f1bc90fe6c_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e5f1bc90fe6c_16 0, check_e5f1bc90fe6c_16 1, check_e5f1bc90fe6c_16 2) = (false, true, true) := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文
第十一条　畜禽养殖场应当依法建立畜禽养殖档案。养殖小区、养殖专业户应当建立完整、真实的兽药、饲料和饲料添加剂等使用情况记录。
养殖档案、使用情况记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_95a90ad40c50_11 := floorMet 2
theorem rule_95a90ad40c50_11 (actual : Nat) : check_95a90ad40c50_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_95a90ad40c50_11 1, check_95a90ad40c50_11 2, check_95a90ad40c50_11 3) = (false, true, true) := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文
第二十一条　畜禽屠宰厂（点）应当建立畜禽来源和畜禽产品流向记录，如实记载畜禽来源和销售对象、时间、品种、规格、数量、检疫证明编号及联系方式等内容。
记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_95a90ad40c50_21 := floorMet 2
theorem rule_95a90ad40c50_21 (actual : Nat) : check_95a90ad40c50_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_95a90ad40c50_21 1, check_95a90ad40c50_21 2, check_95a90ad40c50_21 3) = (false, true, true) := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文
第二十四条　从事畜禽产品运输的单位和个人应当建立流向记录，如实记载关联人、时间、品种、规格、数量、检疫证明编号及联系方式等，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_95a90ad40c50_24 := floorMet 2
theorem rule_95a90ad40c50_24 (actual : Nat) : check_95a90ad40c50_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_95a90ad40c50_24 1, check_95a90ad40c50_24 2, check_95a90ad40c50_24 3) = (false, true, true) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第十七条　畜禽定点屠宰厂、点应当如实记录其屠宰的畜禽来源和畜禽产品流向。畜禽来源和畜禽产品流向记录保存期限不少于两年。
数量下限 · 「不少于两年」
-/
def check_c7178334f4ab_17 := floorMet 2
theorem rule_c7178334f4ab_17 (actual : Nat) : check_c7178334f4ab_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c7178334f4ab_17 1, check_c7178334f4ab_17 2, check_c7178334f4ab_17 3) = (false, true, true) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第十九条　畜禽肉品品质检验应当遵守下列规定：
（一）肉品品质检验应当与畜禽屠宰同步进行；
（二）建立肉品品质检验结果及其处理情况登记制度，记录保存期限不少于两年；
（三）对经肉品品质检验合格的畜禽产品，应当出具肉品品质检验合格证。对畜类胴体或者片鲜肉加盖肉品品质检验合格验讫印章；对禽类产品附加肉品品质检验合格标识；对分割包装未经熟制的肉品，应当在包装物封口处加封肉品品质检验合格标识。
畜禽定点屠宰厂、点屠宰的畜禽产品未经肉品品质检验或者经肉品品质检验不合格的，不得出厂、点。
数量下限 · 「不少于两年」
-/
def check_c7178334f4ab_19 := floorMet 2
theorem rule_c7178334f4ab_19 (actual : Nat) : check_c7178334f4ab_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c7178334f4ab_19 1, check_c7178334f4ab_19 2, check_c7178334f4ab_19 3) = (false, true, true) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第二十二条　畜禽定点屠宰厂、点对检疫、检验出的病害畜禽及其产品，应当按照国家有关规定进行无害化处理，并如实记录处理情况，处理情况记录保存期限不得少于两年。对无害化处理产生的费用和损失，按照国家和省有关规定给予必要的补助。
动物卫生监督机构对无害化处理的过程进行现场监督。
数量下限 · 「不得少于两年」
-/
def check_c7178334f4ab_22 := floorMet 2
theorem rule_c7178334f4ab_22 (actual : Nat) : check_c7178334f4ab_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c7178334f4ab_22 1, check_c7178334f4ab_22 2, check_c7178334f4ab_22 3) = (false, true, true) := by decide

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文
第二十六条　高等院校、科研机构等单位可以依法处置其职务发明创造申请专利的权利和专利权、计算机软件著作权和集成电路布图设计专有权等职务技术成果。
单位拟放弃或者转让前款规定的职务技术成果的，应当提前一个月通知职务技术成果的完成人。单位订立技术合同转让该职务技术成果的，职务技术成果的完成人享有以同等条件优先受让的权利。
鼓励高等院校、科研机构根据国家规定开放专利许可。
提前量 · 「提前一个月」
-/
def check_250f920bf3a6_26 := leadDifference 1
theorem rule_250f920bf3a6_26 (actual : Nat) : check_250f920bf3a6_26 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_250f920bf3a6_26 0, check_250f920bf3a6_26 1, check_250f920bf3a6_26 2) = (-1, 0, 1) := by decide

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文
第十五条　勘查许可证有效期届满，需要继续勘查的，探矿权人应当在勘查许可证有效期届满的30日前，到原登记部门办理延续登记手续，每次延续时间不得超过2年。
数量上限 · 「不得超过2年」
-/
def check_4d35f96b8c0c_15 := ceilingMet 2
theorem rule_4d35f96b8c0c_15 (actual : Nat) : check_4d35f96b8c0c_15 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_4d35f96b8c0c_15 1, check_4d35f96b8c0c_15 2, check_4d35f96b8c0c_15 3) = (true, true, false) := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文
第二十九条　对符合强制隔离戒毒情形的吸毒成瘾人员，公安机关应当依法作出强制隔离戒毒的决定。被强制隔离戒毒的人员在公安机关的强制隔离戒毒场所执行强制隔离戒毒三个月至六个月后，转至司法行政部门的强制隔离戒毒场所继续执行强制隔离戒毒。
执行前款规定不具备条件的市、县，由公安机关和司法行政部门共同提出意见报省人民政府决定具体执行方案，但在公安机关的强制隔离戒毒场所执行强制隔离戒毒的时间不得超过十二个月。
对经由公安机关、司法行政部门共同委托的医疗机构诊断，确认为符合国家和省有关规定的患有严重疾病的强制隔离戒毒人员，公安机关强制隔离戒毒场所不予以转送。
公安机关、司法行政部门应当确定专门的强制隔离戒毒场所，或者在强制隔离戒毒场所内开辟专门区域接收病残吸毒人员。
数量上限 · 「不得超过十二个月」
-/
def check_cb6b65fc9be5_29 := ceilingMet 12
theorem rule_cb6b65fc9be5_29 (actual : Nat) : check_cb6b65fc9be5_29 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_cb6b65fc9be5_29 11, check_cb6b65fc9be5_29 12, check_cb6b65fc9be5_29 13) = (true, true, false) := by decide

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文
第十六条　对国有企业及其负责人的考核，应当将技术研发投入、创新能力建设、知识产权创造和运用等纳入考核范围。国有企业在技术研发、成果转化等方面的投入，考核时视为企业利润。国有企业科技创新投入占同期销售收入总额的比例不低于百分之三。
比例下限 · 「不低于百分之三」
-/
def check_7cb127f765c1_16 := fractionMin 3 100
theorem rule_7cb127f765c1_16 (total part : Nat) :
    check_7cb127f765c1_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 3 * total - 100 * part = 0 :=
  fraction_min_gap 3 100 total part
example : (check_7cb127f765c1_16 100 2, check_7cb127f765c1_16 100 3, check_7cb127f765c1_16 100 4, check_7cb127f765c1_16 0 0, check_7cb127f765c1_16 100 101) =
    (false, true, true, false, false) := by decide

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文
第二十一条　全部或者主要利用财政性资金取得职务科技成果的，高等院校、科研机构应当赋予科技成果完成人或者团队科技成果所有权或者长期使用权，但是可能损害国家安全或者重大社会公共利益的除外。
赋予科技成果完成人或者团队科技成果所有权的，单位与科技成果完成人或者团队可以约定共同共有或者按份共有。约定按份共有的，科技成果完成人或者团队持有的份额不低于百分之七十；赋予科技成果完成人或者团队科技成果长期使用权的，许可使用期限不少于十年。
对于同一职务科技成果，科技人员获得职务科技成果所有权或者长期使用权的，其单位可以不再给予成果转化收益及相关奖励。
数量下限 · 「不少于十年」
-/
def check_7cb127f765c1_21 := floorMet 10
theorem rule_7cb127f765c1_21 (actual : Nat) : check_7cb127f765c1_21 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_7cb127f765c1_21 9, check_7cb127f765c1_21 10, check_7cb127f765c1_21 11) = (false, true, true) := by decide

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文
第二十二条　利用财政性资金设立的高等院校、科研机构获得的职务科技成果，应当依法将不低于百分之七十的转化收入作为对完成、转化职务科技成果做出重要贡献的集体和个人的奖励和报酬。其中，对研发和成果转化做出主要贡献人员的奖励份额不低于奖励总额的百分之七十。
对科技人员在科技成果转化工作中开展技术开发、技术咨询、技术服务等活动给予的奖励，可以按照《中华人民共和国促进科技成果转化法》等有关规定执行。
比例下限 · 「不低于百分之七十」
-/
def check_7cb127f765c1_22 := fractionMin 70 100
theorem rule_7cb127f765c1_22 (total part : Nat) :
    check_7cb127f765c1_22 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_7cb127f765c1_22 100 69, check_7cb127f765c1_22 100 70, check_7cb127f765c1_22 100 71, check_7cb127f765c1_22 0 0, check_7cb127f765c1_22 100 101) =
    (false, true, true, false, false) := by decide

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文
第二十三条　企业与高等院校、科研机构、科技服务机构等科技成果转化合作各方应当签订协议，依法约定股权分配、利润分配、知识产权归属等事项。
利用财政性资金取得的科技成果，以知识产权作价入股或者以科技成果作为合作条件共同实施转化等方式转化科技成果的，原则上高等院校和科研机构股权占比和收益不低于百分之三十，企业股权占比和收益不低于百分之五十，科技服务机构股权占比和收益不低于百分之五，法律法规另有规定的，从其规定。
比例下限 · 「不低于百分之三十」
-/
def check_7cb127f765c1_23 := fractionMin 30 100
theorem rule_7cb127f765c1_23 (total part : Nat) :
    check_7cb127f765c1_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_7cb127f765c1_23 100 29, check_7cb127f765c1_23 100 30, check_7cb127f765c1_23 100 31, check_7cb127f765c1_23 0 0, check_7cb127f765c1_23 100 101) =
    (false, true, true, false, false) := by decide

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文
第二十五条　允许国有以及国有控股（含相对控股）企业在科技成果转化实现盈利后，连续三至五年每年提取当年不超过百分之三十的转化利润，用于奖励核心研发人员、团队成员以及有重大贡献的科技管理人员。
比例上限 · 「不超过百分之三十」
-/
def check_7cb127f765c1_25 := fractionMax 30 100
theorem rule_7cb127f765c1_25 (total part : Nat) :
    check_7cb127f765c1_25 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 30 * total = 0 :=
  fraction_max_excess 30 100 total part
example : (check_7cb127f765c1_25 100 29, check_7cb127f765c1_25 100 30, check_7cb127f765c1_25 100 31, check_7cb127f765c1_25 0 0, check_7cb127f765c1_25 100 101) =
    (true, true, false, false, false) := by decide

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文
第七条　省、市医疗保障部门应当按照国家有关规定，将精神障碍患者医疗费用纳入基本医疗保险、补充医疗保险、医疗救助保障范围，合理确定支付标准，简化结算程序，减轻精神障碍患者医疗费用负担：
（一）将严重精神障碍患者纳入基本医疗保险门诊慢特病保障范围；
（二）精神障碍患者因精神疾病住院治疗取消起付标准；
（三）特困供养人员、孤儿以及事实无人抚养儿童中的精神障碍患者参加城乡居民基本医疗保险的，其个人缴费部分实施全额资助，其他困难群体中的精神障碍患者参加城乡居民基本医疗保险的，其个人缴费部分实施定额资助；
（四）提高特困供养人员、最低生活保障对象、孤儿以及事实无人抚养儿童中的精神障碍患者大病保险支付比例，起付标准降低至参保居民的百分之五十；
（五）经基本医疗保险、补充医疗保险支付后仍有困难的精神障碍患者，优先给予医疗救助；
（六）合理确定住院治疗按床日付费支付标准；
（七）建立合理超支补偿机制，对精神卫生医疗机构预付不低于一个月的周转金。
数量下限 · 「不低于一个月」
-/
def check_d502d5820df7_7 := floorMet 1
theorem rule_d502d5820df7_7 (actual : Nat) : check_d502d5820df7_7 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d502d5820df7_7 0, check_d502d5820df7_7 1, check_d502d5820df7_7 2) = (false, true, true) := by decide

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文
第四十条　老年人凭居民身份证等有效证件在全省范围内享受以下优惠或者优待：
(一)老年人到公立医疗机构就诊免收普通门诊挂号费；对未参加城乡基本医疗保险的七十周岁以上享受城乡居民最低生活保障待遇的老年人，住院期间的手术费、普通床位费、单项单价（基准价）百元以上的检查费，按不超过70%的价格收取。提倡其他医疗机构对老年人就医给予优惠和照顾；
(二)未满七十周岁的老年人，乘坐城市公共交通工具享受半价优惠，七十周岁以上的老年人享受免费优待；
(三)收费的公共文化、教育、科技、体育设施和公园、园林、旅游景点等公共场所，应当为不满七十周岁的老年人优惠开放，为七十周岁以上的老年人免费开放；
(四)省、市、县人民政府规定的其他优待。
对老年人实行优惠优待所减收的费用，由省、市、县级人民政府财政部门给予保障。具体办法由省人民政府另行规定。
未满周岁 · 「未满七十周岁」
-/
def check_02b3454c6206_40 := younger 70
theorem rule_02b3454c6206_40 (actual : Nat) : check_02b3454c6206_40 actual = true ↔ 0 < 70 - actual :=
  younger_gap 70 actual
example : (check_02b3454c6206_40 69, check_02b3454c6206_40 70, check_02b3454c6206_40 71) = (true, false, false) := by decide

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文
第五十条　职业学校、职业培训机构开展校企合作、提供社会服务或者以实习实训为目的举办企业、开展经营活动取得的收入应当用于改善办学条件；扣除必要成本外的净收入，可以提取不低于百分之五十的比例用于支付教师、企业专家、外聘人员和受教育者的劳动报酬，也可以作为绩效工资来源，符合国家规定的可以不受绩效工资总量限制。
比例下限 · 「不低于百分之五十」
-/
def check_b0b24fbeb586_50 := fractionMin 50 100
theorem rule_b0b24fbeb586_50 (total part : Nat) :
    check_b0b24fbeb586_50 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_b0b24fbeb586_50 100 49, check_b0b24fbeb586_50 100 50, check_b0b24fbeb586_50 100 51, check_b0b24fbeb586_50 0 0, check_b0b24fbeb586_50 100 101) =
    (false, true, true, false, false) := by decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文
第三十条　有下列情形之一的，视为用工单位已与被派遣职工建立劳动关系，用工单位应当与其订立劳动合同：
（一）劳务派遣单位未与用工单位续订劳务派遣协议，劳动合同到期一个月后，用工单位继续使用该劳务派遣职工的；
（二）在非临时性、辅助性、替代性岗位使用被派遣职工的；
（三）临时性岗位使用被派遣职工超过六个月期限的；
（四）用工单位或者其所属单位出资或者合伙设立的劳务派遣单位，向本单位或者所属单位派遣职工的；
（五）其他违反法律、法规有关劳务派遣的禁止性规定行为的。
前款第（二）项所称临时性岗位是指存续时间不超过六个月的工作岗位；辅助性岗位是指为主营业务岗位提供服务的非主营业务岗位；替代性岗位是指用工单位的直接用工因休假、培训、服役、工伤等情况不能提供劳动而暂时由被派遣职工代替的工作岗位。
数量上限 · 「不超过六个月」
-/
def check_8c9a21e0286c_30 := ceilingMet 6
theorem rule_8c9a21e0286c_30 (actual : Nat) : check_8c9a21e0286c_30 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_8c9a21e0286c_30 5, check_8c9a21e0286c_30 6, check_8c9a21e0286c_30 7) = (true, true, false) := by decide

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文
第三十八条　生产列入《中华人民共和国实行能源效率标识的产品目录》的产品的单位，不按规定标准注明统一能源效率标识的，由县级以上人民政府市场监督管理部门责令限期改正，可以处5万元以下的罚款；伪造、使用伪造、冒用、隐匿能源效率标识的，责令改正，没收违法所得，可以并处违法所得1倍以上5倍以下罚款。
倍数罚款 · 「1倍以上5倍以下罚款」
-/
def check_4aae65160395_38 := scaledBand 1 5
theorem rule_4aae65160395_38 (base paid : Nat) :
    check_4aae65160395_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_4aae65160395_38 101 100, check_4aae65160395_38 101 101, check_4aae65160395_38 101 505, check_4aae65160395_38 101 506, check_4aae65160395_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文
第二十七条　中介服务机构提供中介服务应当建立执业记录，如实记载执业情况并按照法律、法规、规章规定的期限妥善保存执业记录、原始凭证、账簿、合同等资料；法律、法规、规章未规定的，保存期不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_01a393f85d34_27 := floorMet 2
theorem rule_01a393f85d34_27 (actual : Nat) : check_01a393f85d34_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_01a393f85d34_27 1, check_01a393f85d34_27 2, check_01a393f85d34_27 3) = (false, true, true) := by decide

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文
第三十五条　违反本条例第八条第一项、第二项、第三项、第十条、第十二条规定进行计量检定、检测的，责令停止检定、检测，可并处1000元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_f7b27afeea21_35 := ceilingMet 100000
theorem rule_f7b27afeea21_35 (actual : Nat) : check_f7b27afeea21_35 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_f7b27afeea21_35 99999, check_f7b27afeea21_35 100000, check_f7b27afeea21_35 100001) = (true, true, false) := by decide

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文
第三十七条　违反本条例第十三条规定，伪造、盗用、倒卖强制检定印、证的，没收其非法检定印、证和违法所得，处3000元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第十三条规定，擅自制、印计量器具检定印、证和许可证标志的，没收检定印、证、许可证标；没收从事违法制作所使用的工具、原材料和违法所得，处违法所得1倍至5倍的罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「3000元以下罚款」
-/
def check_f7b27afeea21_37 := ceilingMet 300000
theorem rule_f7b27afeea21_37 (actual : Nat) : check_f7b27afeea21_37 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_f7b27afeea21_37 299999, check_f7b27afeea21_37 300000, check_f7b27afeea21_37 300001) = (true, true, false) := by decide

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文
第三十八条　违反本条例第十四条第一款、第二款、第三款规定，未按照规定申请检定和属于非强制检定范围的计量器具未自行检定或者送其他计量检定机构定期检定的，责令其停止使用，处1000元以下的罚款。
违反本条例第十四条第四款、第十五条规定，破坏检定封缄或者擅自启用计量标准器具的，责令停止使用，可按每台（件）计量器具处100元至5000元罚款；对有关负责人和直接责任者处1000元至1万元罚款。
罚款上限 · 「1000元以下的罚款」
-/
def check_f7b27afeea21_38 := ceilingMet 100000
theorem rule_f7b27afeea21_38 (actual : Nat) : check_f7b27afeea21_38 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_f7b27afeea21_38 99999, check_f7b27afeea21_38 100000, check_f7b27afeea21_38 100001) = (true, true, false) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第二十七条　邮政管理部门的执法人员有权依法进入邮政企业、快递企业、集邮市场以及生产和销售纳入邮政业生产监制范围的用品用具的企业及场所进行检查。
邮政执法人员执行职务时，不得少于两人，并应当出示执法证件；对涉及当事人隐私、商业秘密的，应当予以保密。
数量下限 · 「不得少于两人」
-/
def check_d654b16c1caf_27 := floorMet 2
theorem rule_d654b16c1caf_27 (actual : Nat) : check_d654b16c1caf_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d654b16c1caf_27 1, check_d654b16c1caf_27 2, check_d654b16c1caf_27 3) = (false, true, true) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第二十九条　邮政企业、快递企业对不能确认安全的可疑物品，应当要求用户出具相关部门的安全证明。用户不能出具安全证明的，不予收寄。收寄已出具安全证明的物品时，应当翔实记录收寄物品的名称、规格、数量、重量、收寄时间、寄件人和收件人名址等内容。记录保存期限不少于一年。
数量下限 · 「不少于一年」
-/
def check_d654b16c1caf_29 := floorMet 1
theorem rule_d654b16c1caf_29 (actual : Nat) : check_d654b16c1caf_29 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d654b16c1caf_29 0, check_d654b16c1caf_29 1, check_d654b16c1caf_29 2) = (false, true, true) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第三十四条　邮政企业、快递企业应当建立突发事件应急工作机制，制定邮路安全应急预案。
发生重大服务阻断时，邮政企业、快递企业应当立即启动应急预案，采取必要的应急措施，确保邮件、快件安全，及时告知用户，并将重大服务阻断信息在一小时内向当地人民政府和省邮政管理部门报告。在事故处理过程中，邮政企业、快递企业应当对所有与事故有关的资料进行记录和保存，保存期限至少一年。
数量下限 · 「至少一年」
-/
def check_d654b16c1caf_34 := floorMet 1
theorem rule_d654b16c1caf_34 (actual : Nat) : check_d654b16c1caf_34 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_d654b16c1caf_34 0, check_d654b16c1caf_34 1, check_d654b16c1caf_34 2) = (false, true, true) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第四十一条　非法印制、倒卖伪造变造的邮资凭证，尚不构成犯罪的，依法给予治安管理处罚。
经营国家禁止流通的集邮票品的，由邮政管理部门依法处罚。
先于发行日期出售邮资凭证的，擅自从事集邮票品的进出口业务的，由邮政管理部门给予警告或者处以3万元以下的罚款。
罚款上限 · 「3万元以下的罚款」
-/
def check_d654b16c1caf_41 := ceilingMet 3000000
theorem rule_d654b16c1caf_41 (actual : Nat) : check_d654b16c1caf_41 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_d654b16c1caf_41 2999999, check_d654b16c1caf_41 3000000, check_d654b16c1caf_41 3000001) = (true, true, false) := by decide

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文
第十二条　省、市、县文化主管部门应当将拟列入本级代表性项目名录的项目向社会公示，公示时间不得少于20日。
公示期间，公民、法人和其他组织有异议的，可以向文化主管部门提出书面意见。
文化主管部门应当对异议进行核查，认定异议不成立或者不影响项目评定的，应当书面告知异议人；认定异议成立并影响项目评定的，对该项目不予评定。
数量下限 · 「不得少于20日」
-/
def check_2465e5b3a339_12 := floorMet 20
theorem rule_2465e5b3a339_12 (actual : Nat) : check_2465e5b3a339_12 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_2465e5b3a339_12 19, check_2465e5b3a339_12 20, check_2465e5b3a339_12 21) = (false, true, true) := by decide

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文
第二十一条　代表性传承人应当履行下列义务：
（一）妥善保存、保护与所掌握知识和技艺有关的原始资料、实物、场所；
（二）按照师承形式或者其他方式培养后继人才，常随学徒一般不少于两人；
（三）参与非物质文化遗产公益性宣传、展示、交流、传播等活动；
（四）配合文化主管部门和其他有关部门进行非物质文化遗产调查；
（五）其他与非物质文化遗产保护相关的义务。
数量下限 · 「不少于两人」
-/
def check_2465e5b3a339_21 := floorMet 2
theorem rule_2465e5b3a339_21 (actual : Nat) : check_2465e5b3a339_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_2465e5b3a339_21 1, check_2465e5b3a339_21 2, check_2465e5b3a339_21 3) = (false, true, true) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第十三条　食品生产经营者使用食品添加剂应当符合国家有关规定和食品安全标准。
食品生产经营者应当建立食品添加剂使用记录制度，如实记录使用食品添加剂的名称、使用范围、使用量、使用日期等事项。记录保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
食品生产经营者应当设立专用区域或者使用专用设施贮存食品添加剂，并标示“食品添加剂”字样，盛放的容器应当标明食品添加剂具体名称。
数量下限 · 「不得少于二年」
-/
def check_7eb974fe22eb_13 := floorMet 2
theorem rule_7eb974fe22eb_13 (actual : Nat) : check_7eb974fe22eb_13 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7eb974fe22eb_13 1, check_7eb974fe22eb_13 2, check_7eb974fe22eb_13 3) = (false, true, true) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第四十条　食品小作坊、小餐饮、小食杂店、食品摊贩采购食品原料、食品添加剂以及食品相关产品，应当查验供货者的许可证和产品出厂检验合格或者其他产品合格证明文件，并保存相关凭证。食品小作坊还应当建立食品生产加工记录制度、食品销售记录制度，并保存相关凭证。
相关凭证和记录的保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_7eb974fe22eb_40 := floorMet 2
theorem rule_7eb974fe22eb_40 (actual : Nat) : check_7eb974fe22eb_40 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7eb974fe22eb_40 1, check_7eb974fe22eb_40 2, check_7eb974fe22eb_40 3) = (false, true, true) := by decide

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文
第三十条　违反本条例规定，占用黑土地建窑、建坟或者擅自在黑土地上建房、挖砂、采石、采矿、取土等，破坏种植条件的，由自然资源、农业农村等部门按照职责责令限期改正或者治理，可以并处耕地开垦费的七倍以上十倍以下的罚款。
倍数罚款 · 「七倍以上十倍以下的罚款」
-/
def check_84b33b841b09_30 := scaledBand 7 10
theorem rule_84b33b841b09_30 (base paid : Nat) :
    check_84b33b841b09_30 base paid = true ↔ 0 < base ∧ 7 * base ≤ paid ∧
      paid - 7 * base ≤ 3 * base :=
  scaled_offset 7 10 base paid (by decide)
example : (check_84b33b841b09_30 101 706, check_84b33b841b09_30 101 707, check_84b33b841b09_30 101 1010, check_84b33b841b09_30 101 1011, check_84b33b841b09_30 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
