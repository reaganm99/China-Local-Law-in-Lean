import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文
第三十九条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_36c6976a8d08_39 := moreThanHalf
theorem rule_36c6976a8d08_39 (total yes : Nat) :
    check_36c6976a8d08_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_36c6976a8d08_39 6 3, check_36c6976a8d08_39 6 4, check_36c6976a8d08_39 5 3, check_36c6976a8d08_39 5 6, check_36c6976a8d08_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文
第五十七条　列入常务委员会会议议程的地方性法规案，一般应当在第一次常务委员会会议后将法规草案及起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五日。征求意见的采纳情况以适当形式向社会反馈。
数量下限 · 「不少于十五日」
-/
def check_36c6976a8d08_57 := floorMet 15
theorem rule_36c6976a8d08_57 (actual : Nat) : check_36c6976a8d08_57 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_36c6976a8d08_57 14, check_36c6976a8d08_57 15, check_36c6976a8d08_57 16) = (false, true, true) := by decide

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文
第六十一条　地方性法规草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_36c6976a8d08_61 := moreThanHalf
theorem rule_36c6976a8d08_61 (total yes : Nat) :
    check_36c6976a8d08_61 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_36c6976a8d08_61 6 3, check_36c6976a8d08_61 6 4, check_36c6976a8d08_61 5 3, check_36c6976a8d08_61 5 6, check_36c6976a8d08_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文
第八条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_212099df0f53_8 := fractionMin 2 3
theorem rule_212099df0f53_8 (total part : Nat) :
    check_212099df0f53_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_212099df0f53_8 3 1, check_212099df0f53_8 3 2, check_212099df0f53_8 3 3, check_212099df0f53_8 0 0, check_212099df0f53_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文
第十六条　主席团的主要职责是：
（一）主持市人民代表大会会议；
（二）领导市人民代表大会各委员会的工作；
（三）向会议提出议案和各项决议草案；
（四）组织审议列入会议议程的议案和有关报告；
（五）依法提出市级国家机关领导人员的人选；
（六）主持会议选举，提出选举的具体办法草案；
（七）按照规定组织宪法宣誓；
（八）决定议案、罢免案、质询案的审议程序和处理意见；
（九）发布公告；
（十）其他需要由主席团决定的事项。
主席团会议有三分之二以上的主席团成员出席，始得举行。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_212099df0f53_16 := moreThanHalf
theorem rule_212099df0f53_16 (total yes : Nat) :
    check_212099df0f53_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_212099df0f53_16 6 3, check_212099df0f53_16 6 4, check_212099df0f53_16 5 3, check_212099df0f53_16 5 6, check_212099df0f53_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文
第四十六条　市人民代表大会会议选举时，依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》有关规定进行差额选举的，如果提名的候选人数超过本次大会选举办法规定的差额数或者超过法律规定的最高差额比例，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
市人民代表大会换届选举本级国家机关领导人员和本市出席省人民代表大会代表时，提名、酝酿候选人的时间不得少于两天。补选本级国家机关领导人员时，提名、酝酿候选人的时间不得少于一天。
数量下限 · 「不得少于两天」
-/
def check_212099df0f53_46 := floorMet 2
theorem rule_212099df0f53_46 (actual : Nat) : check_212099df0f53_46 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_212099df0f53_46 1, check_212099df0f53_46 2, check_212099df0f53_46 3) = (false, true, true) := by decide

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文
第六十四条　市人民代表大会表决议案、决议、决定，以全体代表的过半数通过。
表决结果由主持人当场公布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_212099df0f53_64 := moreThanHalf
theorem rule_212099df0f53_64 (total yes : Nat) :
    check_212099df0f53_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_212099df0f53_64 6 3, check_212099df0f53_64 6 4, check_212099df0f53_64 5 3, check_212099df0f53_64 5 6, check_212099df0f53_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文
第八条　单位因严重亏损或者处于停产、半停产状态等原因，缴存住房公积金确有困难，需要降低缴存比例或者缓缴的，应当经职工代表大会或者工会讨论通过；未建立职工代表大会或者工会组织的，经全体职工三分之二以上同意，并经住房公积金管理中心审核，报住房公积金管理委员会批准。
降低缴存比例或者缓缴的期限为一年；超过一年仍需降低缴存比例或者缓缴的，应当在期满三十日前按照前款规定报请审核、批准。
比例下限 · 「三分之二以上」
-/
def check_13fe8609b061_8 := fractionMin 2 3
theorem rule_13fe8609b061_8 (total part : Nat) :
    check_13fe8609b061_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_13fe8609b061_8 3 1, check_13fe8609b061_8 3 2, check_13fe8609b061_8 3 3, check_13fe8609b061_8 0 0, check_13fe8609b061_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文
第十三条　职工符合下列情形之一的，可以提取本人住房公积金账户内的部分或全部存储余额：
（一）购买、建造、翻建、大修自住住房的；
（二）退休的；
（三）完全丧失劳动能力，并与单位终止劳动关系的；
（四）出国或者赴港、澳、台定居的；
（五）偿还购买自住住房贷款本息的；
（六）房租超出家庭工资收入的规定比例的；
（七）与单位终止劳动关系，且户口迁出本市或户口不在本市的；
（八）享受城市居民最低生活保障待遇的；
（九）男职工年满55周岁、女职工年满45周岁，连续失业两年以上且家庭生活困难的；
（十）部分、全部丧失劳动能力或者遇到突发性事件，造成家庭生活严重困难的；
（十一）本人或者配偶因患有重大疾病造成家庭生活严重困难的；
（十二）符合公积金管委会规定的其他情形的。
符合前款第（一）（五）（六）项情形之一，提取本人住房公积金账户内的存储余额不能满足使用时，其配偶可以提取自身住房公积金账户内的存储余额；符合前款第（八）（十）项情形之一的，其配偶可以提取自身住房公积金账户内的存储余额。
年满周岁 · 「年满55周岁」
-/
def check_13fe8609b061_13 := floorMet 55
theorem rule_13fe8609b061_13 (actual : Nat) : check_13fe8609b061_13 actual = true ↔ 55 - actual = 0 :=
  floor_gap 55 actual
example : (check_13fe8609b061_13 54, check_13fe8609b061_13 55, check_13fe8609b061_13 56) = (false, true, true) := by decide

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文
第三十六条　用水不能正常计量的，按照下列规定交纳水费：
水表自然损坏，按照用户前六个月的平均用水量交纳；
用户违反第三十二条第一项至第四项规定，以及使用其他手段干扰水表运行使其减少计量或者不计量的，按照技术推定交纳。技术推定的方法为：单位时间管径流量×盗水时间×用水价格。在对盗水时间无法认定时，按照不少于180日不多于360日计算；餐饮、洗浴场所用户每日按十小时计算；其他生产经营用户每日按六小时计算；居民用户每日按二小时计算。
数量下限 · 「不少于180日」
-/
def check_eebe28fada6e_36 := floorMet 180
theorem rule_eebe28fada6e_36 (actual : Nat) : check_eebe28fada6e_36 actual = true ↔ 180 - actual = 0 :=
  floor_gap 180 actual
example : (check_eebe28fada6e_36 179, check_eebe28fada6e_36 180, check_eebe28fada6e_36 181) = (false, true, true) := by decide

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文
第十五条　劳动保障监察机构办理案件，应自立案之曰起30日内结案。特殊情况下，不得超过60日结案。
数量上限 · 「不得超过60日」
-/
def check_2b221d147d5a_15 := ceilingMet 60
theorem rule_2b221d147d5a_15 (actual : Nat) : check_2b221d147d5a_15 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_2b221d147d5a_15 59, check_2b221d147d5a_15 60, check_2b221d147d5a_15 61) = (true, true, false) := by decide

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文
第十四条　医疗卫生设施规划草案应当予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告时间不得少于三十日。
市卫生计生主管部门应当充分听取专家、公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_4aac768808f1_14 := floorMet 30
theorem rule_4aac768808f1_14 (actual : Nat) : check_4aac768808f1_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4aac768808f1_14 29, check_4aac768808f1_14 30, check_4aac768808f1_14 31) = (false, true, true) := by decide

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文
第十七条　本市建立历史文化名城预先保护制度。符合下列条件之一的，可以作为预先保护对象先行保护：
（一）符合法律、法规及本条例规定的申报条件，尚未得以认定的；
（二）历史文化资源普查、城市开发建设活动以及单位或者个人提供的线索中发现的具有一定保护价值，经专家评估论证，并由名城保护委员会审议通过的。
预先保护对象应当划定保护范围，预保护期最长不得超过一年。
数量上限 · 「最长不得超过一年」
-/
def check_2028b2c6187d_17 := ceilingMet 1
theorem rule_2028b2c6187d_17 (actual : Nat) : check_2028b2c6187d_17 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_2028b2c6187d_17 0, check_2028b2c6187d_17 1, check_2028b2c6187d_17 2) = (true, true, false) := by decide

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文
第三十八条　审批本条例第三十六条、第三十七条规定的建设活动，审批机关应当组织专家论证，并将审批事项予以公示，征求公众意见。公示时间不得少于20日。
数量下限 · 「不得少于20日」
-/
def check_2028b2c6187d_38 := floorMet 20
theorem rule_2028b2c6187d_38 (actual : Nat) : check_2028b2c6187d_38 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_2028b2c6187d_38 19, check_2028b2c6187d_38 20, check_2028b2c6187d_38 21) = (false, true, true) := by decide

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文
第十一条　市场实际营业场所应当与市场设立注册地址相一致。市场开办者在其注册地址以外的其他场所另行设立市场的，应申请办理企业法人或者分支机构登记。
市场登记事项改变的，市场开办者应当依法向工商行政管理部门办理变更登记。
市场终止经营的，市场开办者应当提前三个月通知场内经营者，并与场内经营者结清财务账目后，依法办理市场注销登记。
提前量 · 「提前三个月」
-/
def check_ba7d9dd75abb_11 := leadDifference 3
theorem rule_ba7d9dd75abb_11 (actual : Nat) : check_ba7d9dd75abb_11 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_ba7d9dd75abb_11 2, check_ba7d9dd75abb_11 3, check_ba7d9dd75abb_11 4) = (-1, 0, 1) := by decide

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文
第五十二条　在已经取得建设用地使用权的国土空间范围内进行建设的，建设单位或者个人应当向市、县（市）人民政府自然资源主管部门申请办理建设工程规划许可证。市、县（市）人民政府自然资源主管部门应当提出建设工程设计方案审查意见，进行工程现场规划验线，核发建设工程规划许可证。建设单位或者个人可以申请分期核发建设工程规划许可证。
建设工程规划许可证期满需要延期的，建设单位或者个人应当在期限届满前三十日内向自然资源主管部门申请延期，经批准后只能延期一次，延期的期限不得超过一年。
市、县（市）人民政府自然资源主管部门应当按照相关规定，在本级政府门户网站和项目现场将经审定的建设工程设计方案的总平面图予以审批前公示，接受社会监督。公示期限不得少于七个工作日。依法不予公开的除外。
数量上限 · 「不得超过一年」
-/
def check_a10de80f26eb_52 := ceilingMet 1
theorem rule_a10de80f26eb_52 (actual : Nat) : check_a10de80f26eb_52 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_a10de80f26eb_52 0, check_a10de80f26eb_52 1, check_a10de80f26eb_52 2) = (true, true, false) := by decide

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文
第二十五条　在建工地应当设立不低于四米的封闭围挡，拆迁工地、待建工地应当设立不低于二米的封闭围挡。靠近围挡的临时工棚及堆放物品高度不得超过围挡顶端，围挡外侧不得堆放物料、机具等杂物。
施工现场出入口大门一般应当避开城市主干道两侧，并采用不透明材料。
数量下限 · 「不低于四米」
-/
def check_9298c057eda6_25 := floorMet 4
theorem rule_9298c057eda6_25 (actual : Nat) : check_9298c057eda6_25 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_9298c057eda6_25 3, check_9298c057eda6_25 4, check_9298c057eda6_25 5) = (false, true, true) := by decide

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文
第二十二条　个人违反本条例第八条、第九条规定，在禁止吸烟场所（区域）吸烟，且不听劝阻的，由相关监督执法部门责令改正，给予警告，可以并处一百元罚款。
在学校、幼儿园和其他未成年人集中活动的公共场所吸烟的，由相关监督执法部门责令改正，给予警告，可以并处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_5201e509f8de_22 := ceilingMet 50000
theorem rule_5201e509f8de_22 (actual : Nat) : check_5201e509f8de_22 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_5201e509f8de_22 49999, check_5201e509f8de_22 50000, check_5201e509f8de_22 50001) = (true, true, false) := by decide

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文
第二十三条　禁止吸烟场所（区域）的经营者、管理者违反本条例第十二条第一项至第三项规定的，由相关监督执法部门责令改正；拒不改正的，给予警告，可以并处二千元以下罚款。禁止吸烟场所（区域）的经营者、管理者违反本条例第十二条第四项规定的，处五千元以下罚款。
在学校、幼儿园和其他未成年人集中活动的公共场所吸烟，场所经营者、管理者未及时制止的，由相关监督执法部门给予警告，并处一万元以下罚款。
违反本条例规定，室内吸烟室的设置不符合要求的，由相关监督执法部门责令改正；拒不改正的，处一万元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_5201e509f8de_23 := ceilingMet 200000
theorem rule_5201e509f8de_23 (actual : Nat) : check_5201e509f8de_23 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_5201e509f8de_23 199999, check_5201e509f8de_23 200000, check_5201e509f8de_23 200001) = (true, true, false) := by decide

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文
第十一条　综合督导和专项督导按下列程序进行：
（一）确定督导内容，提前15个工作日向被督导单位发出书面通知；
（二）指导被督导单位根据要求自查自评并写出报告；
（三）对被督导单位进行督导评估；
（四）向被督导单位通报督导结论；
（五）对被督导单位的整改情况进行复查。
提前量 · 「提前15个工作日」
-/
def check_d7e5847b1a5c_11 := leadDifference 15
theorem rule_d7e5847b1a5c_11 (actual : Nat) : check_d7e5847b1a5c_11 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_d7e5847b1a5c_11 14, check_d7e5847b1a5c_11 15, check_d7e5847b1a5c_11 16) = (-1, 0, 1) := by decide

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文
第三十五条　违反本条例第十一条第二款规定，新建墓位占地面积超过标准的，由民政部门责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下罚款；墓碑高度超过标准的，由民政部门责令限期改正，并处每一墓碑一千元罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_e2dbbb55ca39_35 := scaledBand 1 3
theorem rule_e2dbbb55ca39_35 (base paid : Nat) :
    check_e2dbbb55ca39_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e2dbbb55ca39_35 101 100, check_e2dbbb55ca39_35 101 101, check_e2dbbb55ca39_35 101 303, check_e2dbbb55ca39_35 101 304, check_e2dbbb55ca39_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文
第三十八条　违反本条例第十七条第二款规定，在散坟分布区域从事墓位销售活动的，由民政部门责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_e2dbbb55ca39_38 := scaledBand 1 3
theorem rule_e2dbbb55ca39_38 (base paid : Nat) :
    check_e2dbbb55ca39_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e2dbbb55ca39_38 101 100, check_e2dbbb55ca39_38 101 101, check_e2dbbb55ca39_38 101 303, check_e2dbbb55ca39_38 101 304, check_e2dbbb55ca39_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文
第四十二条　违反本条例第三十二条第二款规定，制造、销售封建迷信殡葬用品及棺材等土葬用品的，由民政部门会同市场监督管理部门予以没收，可以并处制造、销售金额一倍以上三倍以下罚款。
运输封建迷信殡葬用品及棺材等土葬用品的，由民政部门会同交通、公安部门没收违法物品；涉及非法营运的，由交通部门依法查处。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_e2dbbb55ca39_42 := scaledBand 1 3
theorem rule_e2dbbb55ca39_42 (base paid : Nat) :
    check_e2dbbb55ca39_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e2dbbb55ca39_42 101 100, check_e2dbbb55ca39_42 101 101, check_e2dbbb55ca39_42 101 303, check_e2dbbb55ca39_42 101 304, check_e2dbbb55ca39_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文
第三十条　律师事务所违反本条例，有下列情形之一的，由司法行政部门视其情节给予警告、停业整顿一个月以上六个月以下的处罚，可以处十万元以下的罚款；有违法所得的，没收违法所得：
（一）无正当理由拒绝接受法律援助机构指派的法律援助案件的；
（二）接受指派后，不按照规定及时安排本所律师承办法律援助案件或者拒绝为法律援助案件的办理提供条件和便利的；
（三）纵容或者放任本所律师拒绝履行法律援助义务的。
罚款上限 · 「十万元以下的罚款」
-/
def check_ba7f9f4980ba_30 := ceilingMet 10000000
theorem rule_ba7f9f4980ba_30 (actual : Nat) : check_ba7f9f4980ba_30 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_ba7f9f4980ba_30 9999999, check_ba7f9f4980ba_30 10000000, check_ba7f9f4980ba_30 10000001) = (true, true, false) := by decide

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文
第三十一条　律师有下列情形之一的，由司法行政部门给予警告、责令改正；情节严重的，给予一个月以上三个月以下停止执业的处罚：
（一）无正当理由拒绝接受、擅自终止法律援助案件的；
（二）办理法律援助案件收取财物的。
有前款第（二）项违法行为的，由司法行政部门责令退还违法所得的财物，可以并处所收财物价值一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_ba7f9f4980ba_31 := scaledBand 1 3
theorem rule_ba7f9f4980ba_31 (base paid : Nat) :
    check_ba7f9f4980ba_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ba7f9f4980ba_31 101 100, check_ba7f9f4980ba_31 101 101, check_ba7f9f4980ba_31 101 303, check_ba7f9f4980ba_31 101 304, check_ba7f9f4980ba_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文
第十三条　有批准权的人民政府所属海洋行政主管部门对申请材料，应当按照下列程序办理：
（一）审验海域使用论证报告表或者组织评审海域使用论证报告书；
（二）向社会公示申请人的名称、地址，申请使用海域的位置、面积、坐标、用途和期限，对公示内容提出异议的期限、方式以及受理部门；
（三）听取利害关系人的意见或者组织听证；
（四）征求与海域使用项目有关的同级有关部门的意见，涉及海上交通安全或者国家安全、国防建设、军事设施保护项目的，征求海事管理机构或者军队主管部门意见；
（五）对有关材料进行审核，提出建议本级人民政府批准或者不予批准的意见。
海洋行政主管部门履行前款规定的期限，不得超过20个工作日，但听证、海籍调查和评审时间不包括在内。20个工作日内不能作出决定的，经本部门负责人批准，可以延长10个工作日，并应当将延长期限的理由告知申请人。
数量上限 · 「不得超过20个工作日」
-/
def check_b0d9c219fc9c_13 := ceilingMet 20
theorem rule_b0d9c219fc9c_13 (actual : Nat) : check_b0d9c219fc9c_13 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_b0d9c219fc9c_13 19, check_b0d9c219fc9c_13 20, check_b0d9c219fc9c_13 21) = (true, true, false) := by decide

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文
第三十二条　违反本条例规定，未经批准或者骗取批准非法占用海域，以及擅自扩大用海范围的，责令退还非法占用的海域，限期恢复海域原状，没收违法所得，并处非法占用海域期间内该海域面积应缴纳的海域使用金5倍以上15倍以下罚款；对未经批准或者骗取批准，进行围海、填海活动的，并处非法占用海域期间内该海域面积应缴纳的海域使用金10倍以上20倍以下的罚款。逾期不恢复原状的，由海洋行政主管部门或者其所属的中国海监机构委托有关单位恢复原状，所需费用由非法占用海域者承担。
倍数罚款 · 「5倍以上15倍以下罚款」
-/
def check_b0d9c219fc9c_32 := scaledBand 5 15
theorem rule_b0d9c219fc9c_32 (base paid : Nat) :
    check_b0d9c219fc9c_32 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 10 * base :=
  scaled_offset 5 15 base paid (by decide)
example : (check_b0d9c219fc9c_32 101 504, check_b0d9c219fc9c_32 101 505, check_b0d9c219fc9c_32 101 1515, check_b0d9c219fc9c_32 101 1516, check_b0d9c219fc9c_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文
第三十三条　违反本条例第二十五条规定，擅自改变海域用途的，责令限期改正，没收违法所得，并处罚款；逾期不改正的，由颁发海域使用权证书的人民政府注销海域使用权证书，收回海域使用权。罚款按照下列规定执行：
（一）将海域用途改为填海型项目用海的，处非法改变海域用途期间内该海域面积应当缴纳的海域使用金10倍以上15倍以下罚款；
（二）将海域用途改为围海型项目用海的，处非法改变海域用途期间内该海域面积应当缴纳海域使用金8倍以上12倍以下罚款；
（三）其他擅自改变海域用途的，处非法改变海域用途期间内该海域面积应当缴纳的海域使用金5倍以上10倍以下罚款。
倍数罚款 · 「10倍以上15倍以下罚款」
-/
def check_b0d9c219fc9c_33 := scaledBand 10 15
theorem rule_b0d9c219fc9c_33 (base paid : Nat) :
    check_b0d9c219fc9c_33 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 5 * base :=
  scaled_offset 10 15 base paid (by decide)
example : (check_b0d9c219fc9c_33 101 1009, check_b0d9c219fc9c_33 101 1010, check_b0d9c219fc9c_33 101 1515, check_b0d9c219fc9c_33 101 1516, check_b0d9c219fc9c_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文
第五十八条　本条例中下列用语的含义：
（一）自然岸线，是指由海陆相互作用形成的海岸线，包括砂质岸线、淤泥质岸线、基岩岸线、生物岸线等原生岸线；
（二）海岸线，是指平均大潮高潮时水陆分界的痕迹线；
（三）海岸带，是指以海岸线为准，分别向陆域、海域延伸一定区域的海洋与陆地的交汇地带；
（四）海岸建筑退缩线，是指为保证海岸生态系统完整性、景观资源美学价值和公众亲海空间，考虑海岸灾害、环境污染等因素划定的由海岸线向陆地的建筑物限定线；
（五）滨海湿地，是指低潮时水深浅于六米的水域及其沿岸浸湿地带，包括水深不超过六米的永久性水域、潮间带（或洪泛地带）和沿海低地等；
（六）沿海陆域，是指与海岸相连，或者通过管道、沟渠、设施，直接或者间接向海洋排放污染物及其相关活动的一带区域。
数量上限 · 「不超过六米」
-/
def check_5dad91f0e2d5_58 := ceilingMet 6
theorem rule_5dad91f0e2d5_58 (actual : Nat) : check_5dad91f0e2d5_58 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_5dad91f0e2d5_58 5, check_5dad91f0e2d5_58 6, check_5dad91f0e2d5_58 7) = (true, true, false) := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文
第二十五条　单位设置消防控制室的，应当实行具有职业资格的人员每日二十四小时值班制度，每班不少于二人，并保证消防设施正常运行，不得将应当处于自动状态的消防设施设在手动状态。
数量下限 · 「不少于二人」
-/
def check_f8dcfaf8042b_25 := floorMet 2
theorem rule_f8dcfaf8042b_25 (actual : Nat) : check_f8dcfaf8042b_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f8dcfaf8042b_25 1, check_f8dcfaf8042b_25 2, check_f8dcfaf8042b_25 3) = (false, true, true) := by decide

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文
第二条　本市行政区域和管辖海域（以下统称管辖区域）内湿地的保护、利用、修复及相关管理活动，适用本条例。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，包括低潮时水深不超过六米的海域，但是水田以及用于养殖的人工的水域和滩涂除外。
河流、水库、海域等的湿地保护、利用及相关管理活动还应当适用水资源管理、防洪、水污染防治、海洋环境保护、渔业、海域使用等有关法律法规的规定。
数量上限 · 「不超过六米」
-/
def check_417873be954a_2 := ceilingMet 6
theorem rule_417873be954a_2 (actual : Nat) : check_417873be954a_2 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_417873be954a_2 5, check_417873be954a_2 6, check_417873be954a_2 7) = (true, true, false) := by decide

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文
第十六条　本市严格控制一般湿地的占用，确需占用一般湿地的，应当按照管理权限征求有关部门的意见。
建设项目选址、选线应当避让湿地，确实无法避让的，应当尽量减少占用，并采取必要措施减轻对湿地生态功能的不利影响。
建设项目确需临时占用一般湿地的，应当按照有关法律法规的规定办理。临时占用期限一般不得超过两年，并不得在湿地上修建永久性建筑物。临时占用期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过两年」
-/
def check_417873be954a_16 := ceilingMet 2
theorem rule_417873be954a_16 (actual : Nat) : check_417873be954a_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_417873be954a_16 1, check_417873be954a_16 2, check_417873be954a_16 3) = (true, true, false) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第二十三条　业主大会定期会议由业主委员会按照议事规则的规定组织召开。有下列情形之一的，应当及时组织召开业主大会临时会议:
（一）业主委员会半数以上委员或者百分之二十以上业主提议召开的；
（二）需要提前解除物业服务合同或者重新选聘物业服务人的；
（三）发生重大事故或者紧急事件需要及时处理的；
（四）业主委员会委员缺额人数超过总人数三分之一但尚未超过半数且无候补委员递补的；
（五）管理规约或者业主大会议事规则规定的其他情形。
业主委员会未按照前款规定组织召开业主大会会议的，街道办事处或者乡镇人民政府应当责令业主委员会三十日内组织召开；逾期仍不组织召开或者无法召开的，由街道办事处或者乡镇人民政府指导、监督居（村）民委员会组织召开。
比例下限 · 「半数以上」
-/
def check_588eaf6617b7_23 := fractionMin 1 2
theorem rule_588eaf6617b7_23 (total part : Nat) :
    check_588eaf6617b7_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_588eaf6617b7_23 2 0, check_588eaf6617b7_23 2 1, check_588eaf6617b7_23 2 2, check_588eaf6617b7_23 0 0, check_588eaf6617b7_23 2 3) =
    (false, true, true, false, false) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第二十七条　业主大会会议应当由业主委员会作出书面记录并存档。
业主大会的决定、决议应当报送街道办事处或者乡镇人民政府，并在物业管理区域内显著位置进行不少于十五日的公告。
数量下限 · 「不少于十五日」
-/
def check_588eaf6617b7_27 := floorMet 15
theorem rule_588eaf6617b7_27 (actual : Nat) : check_588eaf6617b7_27 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_588eaf6617b7_27 14, check_588eaf6617b7_27 15, check_588eaf6617b7_27 16) = (false, true, true) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第二十八条　业主委员会由业主大会会议依法选举产生，具体人数、任期由业主大会议事规则确定，每届任期不超过五年，可以连选连任。
业主委员会委员候选人应当奉公守法、品行良好、热心公益、责任心强、有一定组织能力。候选人的选举材料应当载明候选人是否受过刑事处罚，是否有不良信用记录，是否有违反临时管理规约、管理规约以及业主大会议事规则规定的情况等信息，并向业主公开。
街道办事处或者乡镇人民政府应当对业主委员会委员候选人的任职条件和提名进行审查。
数量上限 · 「不超过五年」
-/
def check_588eaf6617b7_28 := ceilingMet 5
theorem rule_588eaf6617b7_28 (actual : Nat) : check_588eaf6617b7_28 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_588eaf6617b7_28 4, check_588eaf6617b7_28 5, check_588eaf6617b7_28 6) = (true, true, false) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第五十五条　物业管理区域内禁止下列行为：
（一）擅自变动房屋建筑主体和承重结构；
（二）擅自将住宅改变为经营性用房或者擅自改变建筑物及其附属设施用途；
（三）擅自改变房屋外观或者违法搭建建筑物、构筑物；
（四）堆放易燃、易爆、剧毒或者含有放射性物质的物品，排放有毒、有害物质或者发出超过规定标准的噪声；
（五）使用地锁、石墩、栅栏等障碍物占用公共道路、公共停车泊位停放车辆；
（六）占用、堵塞、封闭疏散通道、安全出口、消防通道、消防登高面；
（七）侵占、损坏物业的共用部位、共用设施设备；
（八）侵占、损坏公共绿地或者绿化设施；
（九）违反规定在建筑物、构筑物上涂写、刻画或者悬挂、张贴宣传品；
（十）违反规定种植果树、蔬菜；
（十一）高空抛物，违反规定倾倒垃圾、污水和杂物，焚烧垃圾；
（十二）违反规定摆摊设点、占道经营；
（十三）违反规定饲养犬、鸡等宠物和家畜家禽；
（十四）法律、法规和管理规约禁止的其他行为。
发现前款所列行为的，业主和物业使用人有权进行劝阻并通知业主委员会、物业服务人，业主委员会、物业服务人应当予以劝阻、制止。对违反法律、法规的行为制止无效的，物业服务人应当及时报告有关行政主管部门，至迟不得超过二十四小时。
数量上限 · 「不得超过二十四小时」
-/
def check_588eaf6617b7_55 := ceilingMet 24
theorem rule_588eaf6617b7_55 (actual : Nat) : check_588eaf6617b7_55 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_588eaf6617b7_55 23, check_588eaf6617b7_55 24, check_588eaf6617b7_55 25) = (true, true, false) := by decide

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文
第二十一条　违反本条例第十三条第一款规定，未依法取得海域使用权非法占用海域养殖的，由海洋监督管理机构责令其退还非法占用的海域，恢复海域原状，没收非法所得，并处以非法占用海域期间内该海域面积应当缴纳的海域使用金5倍以上15倍以下的罚款。
倍数罚款 · 「5倍以上15倍以下的罚款」
-/
def check_dd30426d3c99_21 := scaledBand 5 15
theorem rule_dd30426d3c99_21 (base paid : Nat) :
    check_dd30426d3c99_21 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 10 * base :=
  scaled_offset 5 15 base paid (by decide)
example : (check_dd30426d3c99_21 101 504, check_dd30426d3c99_21 101 505, check_dd30426d3c99_21 101 1515, check_dd30426d3c99_21 101 1516, check_dd30426d3c99_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文
第二十二条　排放污染物的企业事业单位和其他生产经营者应当按照有关规定建立环境管理台账，并对台账的真实性和完整性负责，台账的保存期限不得少于五年，但法律、法规另有规定的除外。
数量下限 · 「不得少于五年」
-/
def check_320925f3caed_22 := floorMet 5
theorem rule_320925f3caed_22 (actual : Nat) : check_320925f3caed_22 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_320925f3caed_22 4, check_320925f3caed_22 5, check_320925f3caed_22 6) = (false, true, true) := by decide

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文
第八条　经营主体申请办理注册登记的，除法律、法规等另有规定外，自受理设立申请起到办结，一般不得超过一个工作日。
经营主体申请办理注销登记的，提供相关政务服务的部门应当实行分类处置，并通过联审联办、数据共享等方式提升审查效率。简易注销、经强制清算和破产程序终结的注销申请，符合法定条件的，实行注销登记即时办结。
数量上限 · 「不得超过一个工作日」
-/
def check_7ac28435bc4a_8 := ceilingMet 1
theorem rule_7ac28435bc4a_8 (actual : Nat) : check_7ac28435bc4a_8 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_7ac28435bc4a_8 0, check_7ac28435bc4a_8 1, check_7ac28435bc4a_8 2) = (true, true, false) := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文
第十八条　轨道交通建设影响道路通行的，轨道交通建设单位应当提前十五日向公安机关交通管理部门报告。公安机关交通管理部门应当组织制定交通疏解方案，并提前五日向社会公告。
提前量 · 「提前十五日」
-/
def check_146540e08c10_18 := leadDifference 15
theorem rule_146540e08c10_18 (actual : Nat) : check_146540e08c10_18 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_146540e08c10_18 14, check_146540e08c10_18 15, check_146540e08c10_18 16) = (-1, 0, 1) := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文
第十九条　轨道交通建设工程竣工后，应当进行工程初步验收；初步验收合格后，可以进行不少于三个月的试运行；试运行合格并具备基本运营条件的，可以进行不少于一年的试运营；试运营期满后，应当进行竣工验收，并按有关规定备案。经验收合格后，方可交付正式运营。
轨道交通建设工程初步验收、试运行、试运营、竣工验收、备案等具体程序和要求，按照国家有关规定执行。
数量下限 · 「不少于三个月」
-/
def check_146540e08c10_19 := floorMet 3
theorem rule_146540e08c10_19 (actual : Nat) : check_146540e08c10_19 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_146540e08c10_19 2, check_146540e08c10_19 3, check_146540e08c10_19 4) = (false, true, true) := by decide

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文
第十四条　电信业务经营者应当按照国家有关规定在已建成的居民住宅小区建设通信线路或者设置小型天线、移动通信基站等公共通信基础设施，并将下列事项事先以公示方式通知建筑物产权人、使用人：
（一）采用的设备以及安全标准；
（二）符合建筑物安全要求的施工方案；
（三）施工时间、设备安装位置。
电信业务经营者在居民住宅小区显著位置公示时间不得少于十日，并应当根据居民提出的合理意见完善施工方案。
数量下限 · 「不得少于十日」
-/
def check_b27b22a96bca_14 := floorMet 10
theorem rule_b27b22a96bca_14 (actual : Nat) : check_b27b22a96bca_14 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_b27b22a96bca_14 9, check_b27b22a96bca_14 10, check_b27b22a96bca_14 11) = (false, true, true) := by decide

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文
第二十五条　从事废旧物资收购经营的单位和个人在收购废旧通信电缆等通信基础设施时，应当遵守国家有关废旧金属收购、再生资源回收的规定。收购废旧通信基础设施的单位，应当查验并留存出售人开具的出售证明，并如实登记出售人以及出售物品的相关信息。有关证明和登记资料保存期限不得少于二年。
禁止收购、运输、出售无合法来源证明的废旧通信物资。
数量下限 · 「不得少于二年」
-/
def check_b27b22a96bca_25 := floorMet 2
theorem rule_b27b22a96bca_25 (actual : Nat) : check_b27b22a96bca_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b27b22a96bca_25 1, check_b27b22a96bca_25 2, check_b27b22a96bca_25 3) = (false, true, true) := by decide

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文
第八条　在港口规划范围内建设港口设施需要使用港口岸线的，应当依法办理港口岸线使用手续，取得港口岸线使用权，并按照规定投入开发建设。
港口岸线使用权的期限，属于深水岸线的，按照国家有关规定执行；属于非深水岸线的，不得超过三十年。
港口岸线使用人应当按照批准的用途和期限使用港口岸线，需要改变用途或者延续使用的，应当依法办理变更或者延续手续。
数量上限 · 「不得超过三十年」
-/
def check_073d63c669fb_8 := ceilingMet 30
theorem rule_073d63c669fb_8 (actual : Nat) : check_073d63c669fb_8 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_073d63c669fb_8 29, check_073d63c669fb_8 30, check_073d63c669fb_8 31) = (true, true, false) := by decide

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文
第九条　因港口设施建设、货物装卸等需要临时使用港口岸线的，应当依法办理有关手续。
临时使用港口岸线的期限不得超过二年；期满需要延续使用的，应当依法办理延续手续，延续期限不得超过一年。
临时使用港口岸线，不得修建永久性设施；对建设的临时性设施，应当在使用期限届满时自行拆除，恢复岸线原貌。
数量上限 · 「不得超过二年」
-/
def check_073d63c669fb_9 := ceilingMet 2
theorem rule_073d63c669fb_9 (actual : Nat) : check_073d63c669fb_9 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_073d63c669fb_9 1, check_073d63c669fb_9 2, check_073d63c669fb_9 3) = (true, true, false) := by decide

end LocalLaw.Supplement
