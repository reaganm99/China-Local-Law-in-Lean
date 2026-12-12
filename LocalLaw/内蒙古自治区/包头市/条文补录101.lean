import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文
第十八条　被授予专利权的单位应当按照下列规定，对发明人或者设计人给予奖金和报酬：
（一） 自专利权公告之日起三个月内发给发明人或者设计人奖金，一项发明专利的奖金不低于三千元，一项实用新型专利的奖金不低于一千元，一项外观设计专利的奖金不低于五百元；
（二） 在专利权有效期内实施专利的，每年从实施该项发明或者实用新型专利所得税后利润提取不低于百分之五或者从实施该项外观设计专利所得税后利润提取不低于百分之零点五，作为报酬支付发明人或者设计人；或者参照上述比例，一次性发给发明人或者设计人报酬；
（三） 转让或者许可他人实施专利的，自收到转让、许可收益之日起三个月内，从该收益税后部分提取不低于百分之十五的比例作为报酬支付发明人或者设计人；
（四） 以专利权作价入股的，至少将该专利股份的百分之二十，作为发明人、设计人的股份，或者将该股份折价给付发明人、设计人。
前款规定的奖金、报酬和提取的股份，单位与发明人、设计人另有约定的，从其约定。
比例下限 · 「不低于百分之五」
-/
def check_511dfeb2afa4_18 := fractionMin 5 100
theorem rule_511dfeb2afa4_18 (total part : Nat) :
    check_511dfeb2afa4_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_511dfeb2afa4_18 100 4, check_511dfeb2afa4_18 100 5, check_511dfeb2afa4_18 100 6, check_511dfeb2afa4_18 0 0, check_511dfeb2afa4_18 100 101) =
    (false, true, true, false, false) := by decide

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文
第三十五条　违反本条例第二十条第（二）项、第（三）项规定假冒专利的，除依法承担民事责任外，由市管理专利工作的部门责令改正并予以公告，没收违法所得，可以并处违法所得四倍以下的罚款；没有违法所得的，可以处二十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二十万元以下的罚款」
-/
def check_511dfeb2afa4_35 := ceilingMet 20000000
theorem rule_511dfeb2afa4_35 (actual : Nat) : check_511dfeb2afa4_35 actual = true ↔ actual - 20000000 = 0 :=
  ceiling_excess 20000000 actual
example : (check_511dfeb2afa4_35 19999999, check_511dfeb2afa4_35 20000000, check_511dfeb2afa4_35 20000001) = (true, true, false) := by decide

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文
第三条　本市行政区域内的适龄公民，除丧失劳动能力者外，应当参加义务植树。
前款所称适龄公民，是指十八周岁至六十周岁的男性公民和十八周岁至五十五周岁的女性公民。
已满十一周岁未满十八周岁的未成年人，应当根据实际情况，有组织的参加以保护生态环境为主的绿化活动或者力所能及的义务植树。
其他公民自愿参加义务植树的，应当予以鼓励。
年满周岁 · 「已满十一周岁」
-/
def check_f22c9cd98c73_3 := floorMet 11
theorem rule_f22c9cd98c73_3 (actual : Nat) : check_f22c9cd98c73_3 actual = true ↔ 11 - actual = 0 :=
  floor_gap 11 actual
example : (check_f22c9cd98c73_3 10, check_f22c9cd98c73_3 11, check_f22c9cd98c73_3 12) = (false, true, true) := by decide

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文
第二十四条　违反本条例第七条规定，移动或者破坏保护标志和界桩的，由公安机关责令改正或者限期恢复原状，给予警告，可以并处200元以下罚款；造成损失的，依法予以赔偿。
罚款上限 · 「200元以下罚款」
-/
def check_4028106d266e_24 := ceilingMet 20000
theorem rule_4028106d266e_24 (actual : Nat) : check_4028106d266e_24 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_4028106d266e_24 19999, check_4028106d266e_24 20000, check_4028106d266e_24 20001) = (true, true, false) := by decide

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文
第十二条　年满十六周岁，有劳动能力且有就业愿望，符合法律规定条件的择业求职者，可以凭本人合法有效身份证件，通过公共职业介绍机构、职业中介机构或者直接联系用人单位等方式求职。
年满周岁 · 「年满十六周岁」
-/
def check_114b03176ccc_12 := floorMet 16
theorem rule_114b03176ccc_12 (actual : Nat) : check_114b03176ccc_12 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_114b03176ccc_12 15, check_114b03176ccc_12 16, check_114b03176ccc_12 17) = (false, true, true) := by decide

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文
第二十八条　地方性法规草案修改稿经各代表团审议，由市人民代表大会法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_3cb1c0258161_28 := moreThanHalf
theorem rule_3cb1c0258161_28 (total yes : Nat) :
    check_3cb1c0258161_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3cb1c0258161_28 6 3, check_3cb1c0258161_28 6 4, check_3cb1c0258161_28 5 3, check_3cb1c0258161_28 5 6, check_3cb1c0258161_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文
第四十七条　地方性法规草案表决稿和修改、废止地方性法规决定草案，由常务委员会主任会议决定提请常务委员会全体会议表决。
地方性法规草案表决稿和修改地方性法规决定草案交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款或者常务委员会组成人员五人以上联名提出的修正案提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决情况，可以决定将地方性法规草案表决稿和修改地方性法规决定草案交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步研究。
常务委员会会议表决地方性法规草案表决稿和修改、废止地方性法规决定草案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_3cb1c0258161_47 := moreThanHalf
theorem rule_3cb1c0258161_47 (total yes : Nat) :
    check_3cb1c0258161_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3cb1c0258161_47 6 3, check_3cb1c0258161_47 6 4, check_3cb1c0258161_47 5 3, check_3cb1c0258161_47 5 6, check_3cb1c0258161_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文
第五十六条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_3cb1c0258161_56 := moreThanHalf
theorem rule_3cb1c0258161_56 (total yes : Nat) :
    check_3cb1c0258161_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3cb1c0258161_56 6 3, check_3cb1c0258161_56 6 4, check_3cb1c0258161_56 5 3, check_3cb1c0258161_56 5 6, check_3cb1c0258161_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文
第六条　市人民代表大会会议必须有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_d46332588422_6 := fractionMin 2 3
theorem rule_d46332588422_6 (total part : Nat) :
    check_d46332588422_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_d46332588422_6 3 1, check_d46332588422_6 3 2, check_d46332588422_6 3 3, check_d46332588422_6 0 0, check_d46332588422_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文
第十条　提交市人民代表大会预备会议审议决定的事项，由市人民代表大会常务委员会提出。提交每届市人民代表大会第一次会议预备会议审议决定的事项，由上届市人民代表大会常务委员会提出。
预备会议选举和决定事项，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d46332588422_10 := moreThanHalf
theorem rule_d46332588422_10 (total yes : Nat) :
    check_d46332588422_10 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d46332588422_10 6 3, check_d46332588422_10 6 4, check_d46332588422_10 5 3, check_d46332588422_10 5 6, check_d46332588422_10 0 0) =
    (false, true, true, false, false) := by decide

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文
第十五条　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
以代表团名义提出的议案、质询案，由代表团全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d46332588422_15 := moreThanHalf
theorem rule_d46332588422_15 (total yes : Nat) :
    check_d46332588422_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d46332588422_15 6 3, check_d46332588422_15 6 4, check_d46332588422_15 5 3, check_d46332588422_15 5 6, check_d46332588422_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文
第十八条　主席团主持市人民代表大会会议。主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_d46332588422_18 := moreThanHalf
theorem rule_d46332588422_18 (total yes : Nat) :
    check_d46332588422_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d46332588422_18 6 3, check_d46332588422_18 6 4, check_d46332588422_18 5 3, check_d46332588422_18 5 6, check_d46332588422_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文
第五十条　本市出席自治区人民代表大会代表候选人的名额，应当多于应选代表名额五分之一至二分之一，实行差额选举。
在选举本市出席自治区人民代表大会代表和市人民代表大会换届选举本级国家机关领导人员时，提名、酝酿候选人的时间均不得少于两日。
数量下限 · 「不得少于两日」
-/
def check_d46332588422_50 := floorMet 2
theorem rule_d46332588422_50 (actual : Nat) : check_d46332588422_50 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d46332588422_50 1, check_d46332588422_50 2, check_d46332588422_50 3) = (false, true, true) := by decide

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文
第六十七条　市人民代表大会代表提出的建议、批评和意见，由市人民代表大会常务委员会代表工作机构交有关机关和组织研究处理，负责答复代表，并抄送大会秘书处。
有关机关和组织对代表提出的建议、批评和意见未能答复的，应当自交办之日起三个月内，至迟不超过六个月，答复代表，并抄送市人民代表大会常务委员会代表工作机构。
有关机关和组织应当认真研究代表提出的建议、批评和意见，必要时可以邀请有关代表参加。
数量上限 · 「不超过六个月」
-/
def check_d46332588422_67 := ceilingMet 6
theorem rule_d46332588422_67 (actual : Nat) : check_d46332588422_67 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_d46332588422_67 5, check_d46332588422_67 6, check_d46332588422_67 7) = (true, true, false) := by decide

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文
第七十七条　市人民代表大会全体会议表决议案、罢免案，以全体代表的过半数通过。
表决结果，由大会主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_d46332588422_77 := moreThanHalf
theorem rule_d46332588422_77 (total yes : Nat) :
    check_d46332588422_77 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d46332588422_77 6 3, check_d46332588422_77 6 4, check_d46332588422_77 5 3, check_d46332588422_77 5 6, check_d46332588422_77 0 0) =
    (false, true, true, false, false) := by decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文
第二十五条　违反本条例第十三条、第十四条规定，逾期未补办养犬登记证、犬牌或者补植电子身份标识，或者变更住所地、养犬人后逾期未办理变更登记的，由公安机关责令限期改正；拒不改正的，处200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_b1f6bf4449de_25 := ceilingMet 20000
theorem rule_b1f6bf4449de_25 (actual : Nat) : check_b1f6bf4449de_25 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_b1f6bf4449de_25 19999, check_b1f6bf4449de_25 20000, check_b1f6bf4449de_25 20001) = (true, true, false) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第二十七条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家、公众的意见。公告的时间不得少于三十日。
嘎查村庄规划在报送审批前应当经嘎查村民会议或者嘎查村民代表会议讨论同意。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_4bcc27febdad_27 := floorMet 30
theorem rule_4bcc27febdad_27 (actual : Nat) : check_4bcc27febdad_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4bcc27febdad_27 29, check_4bcc27febdad_27 30, check_4bcc27febdad_27 31) = (false, true, true) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第四十九条　选址意见书、规划条件书、建设用地规划许可证有效期为一年，建设工程规划许可证、乡村建设规划许可证有效期为二年。确需延期的，建设单位或者个人应当在期满前三十日内向城乡规划主管部门提出申请，经批准可以延期一次，期限不得超过一年。
数量上限 · 「不得超过一年」
-/
def check_4bcc27febdad_49 := ceilingMet 1
theorem rule_4bcc27febdad_49 (actual : Nat) : check_4bcc27febdad_49 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_4bcc27febdad_49 0, check_4bcc27febdad_49 1, check_4bcc27febdad_49 2) = (true, true, false) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第五十一条　住宅建筑除应当满足大寒日不低于两小时的日照要求外，还应当符合以下规定：
（一）南北向多层住宅（二十四米以下）的建筑间距，不低于遮挡建筑高度（从散水起算）的1.5倍；
（二）南北向多层以上住宅的建筑间距，建筑高度在二十四米至四十米（含）间，不低于遮挡建筑高度的1.3倍；建筑高度在四十米至七十五米（含）间，不低于遮挡建筑高度的1.1倍；建筑高度在七十五米以上，不低于遮挡建筑高度的0.9倍；
（三）其他朝向的，按照国家、自治区和包头市的有关技术标准（规范）执行。
前款规定的具体实施办法由市人民政府制定。
数量下限 · 「不低于两小时」
-/
def check_4bcc27febdad_51 := floorMet 2
theorem rule_4bcc27febdad_51 (actual : Nat) : check_4bcc27febdad_51 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4bcc27febdad_51 1, check_4bcc27febdad_51 2, check_4bcc27febdad_51 3) = (false, true, true) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第六十四条　经依法审定的修建性详细规划、建设工程设计方案的总平面图不得随意调整。有下列情形之一的，方可调整：
（一）因控制性详细规划的修改导致无法按照修建性详细规划、建设工程设计方案建设的；
（二）因生态工程保护、地质灾害和其他涉及公共利益原因致使无法按照修建性详细规划、建设工程设计方案建设的；
（三）法律、法规规定的其他情形。
确需调整的，城乡规划主管部门应当将修建性详细规划、建设工程设计方案的调整原因、调整草案依法予以公示，公示时间不得少于七日；还应当采取听证会等形式，听取利害关系人的意见。因调整给利害关系人合法权益造成损失的，应当依法给予补偿。
数量下限 · 「不得少于七日」
-/
def check_4bcc27febdad_64 := floorMet 7
theorem rule_4bcc27febdad_64 (actual : Nat) : check_4bcc27febdad_64 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_4bcc27febdad_64 6, check_4bcc27febdad_64 7, check_4bcc27febdad_64 8) = (false, true, true) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第二十四条　本市城市公共汽车线路运营权实行期限制，每期不超过八年。
数量上限 · 「不超过八年」
-/
def check_843d252c2bb0_24 := ceilingMet 8
theorem rule_843d252c2bb0_24 (actual : Nat) : check_843d252c2bb0_24 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_843d252c2bb0_24 7, check_843d252c2bb0_24 8, check_843d252c2bb0_24 9) = (true, true, false) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第三十六条　因市政工程建设等特殊情况，需要临时变更运营线路或者站点的，运营企业应当提前五天在站点张贴公告和变更线路图，报公安机关交通管理部门和城市公共交通主管部门备案并向社会公告。
临时变更后的运营线路、站点，与正式运营线路、站点实行同等管理和保护。
提前量 · 「提前五天」
-/
def check_843d252c2bb0_36 := leadDifference 5
theorem rule_843d252c2bb0_36 (actual : Nat) : check_843d252c2bb0_36 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_843d252c2bb0_36 4, check_843d252c2bb0_36 5, check_843d252c2bb0_36 6) = (-1, 0, 1) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第四十八条　违反本条例第十八条规定，影响城市公共汽车客运服务设施正常使用的，由城市公共交通主管部门责令限期改正，对个人处1000元以下罚款，对单位处5000元以下罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「1000元以下罚款」
-/
def check_843d252c2bb0_48 := ceilingMet 100000
theorem rule_843d252c2bb0_48 (actual : Nat) : check_843d252c2bb0_48 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_843d252c2bb0_48 99999, check_843d252c2bb0_48 100000, check_843d252c2bb0_48 100001) = (true, true, false) := by decide

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文
第四十四条　利用存量土地、房产资源发展国家支持产业、行业的，可以享受一定年期内不改变用地主体和规划条件的过渡期政策，过渡期原则上不超过五年。过渡期届满时，符合产业发展方向和履约监管要求的，依法依约定按照新用途办理用地手续；不符合的，按照约定退出过渡期支持政策，维持原有土地用途。过渡期满办理土地有偿使用手续的，可以采取租赁或者协议出让方式。
数量上限 · 「不超过五年」
-/
def check_ece0151f5db6_44 := ceilingMet 5
theorem rule_ece0151f5db6_44 (actual : Nat) : check_ece0151f5db6_44 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_ece0151f5db6_44 4, check_ece0151f5db6_44 5, check_ece0151f5db6_44 6) = (true, true, false) := by decide

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文
第四十一条　违反本条例第二十六条规定，城市绿地管护单位未在植物死亡后及时清理，在第一个绿化季节进行补植更新的，由区人民政府城市管理部门责令限期清理、补植；逾期仍未补植更新的，处应补植更新植物价值三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_fb6ea4ccd338_41 := scaledBand 3 5
theorem rule_fb6ea4ccd338_41 (base paid : Nat) :
    check_fb6ea4ccd338_41 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_fb6ea4ccd338_41 101 302, check_fb6ea4ccd338_41 101 303, check_fb6ea4ccd338_41 101 505, check_fb6ea4ccd338_41 101 506, check_fb6ea4ccd338_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文
第十二条　城镇开发边界纳入国土空间总体规划前，应当依法予以公告，并采取论证会、听证会或者其他方式征求专家、公众的意见。公告的时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_6b6085fcc2d8_12 := floorMet 30
theorem rule_6b6085fcc2d8_12 (actual : Nat) : check_6b6085fcc2d8_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6b6085fcc2d8_12 29, check_6b6085fcc2d8_12 30, check_6b6085fcc2d8_12 31) = (false, true, true) := by decide

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文
第三十五条　排放油烟污染物的餐饮服务业经营者应当对所安装的油烟净化设施定期进行清洗维护，清洗维护记录保存期限不得少于一年。
餐饮服务业经营者不得将油烟排入地下管网。
数量下限 · 「不得少于一年」
-/
def check_c5a1cc5473a8_35 := floorMet 1
theorem rule_c5a1cc5473a8_35 (actual : Nat) : check_c5a1cc5473a8_35 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_c5a1cc5473a8_35 0, check_c5a1cc5473a8_35 1, check_c5a1cc5473a8_35 2) = (false, true, true) := by decide

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文
第二十一条　用人单位在录用职工时，除不适合妇女的工种或者岗位外，不得以性别或者变相以性别为由拒绝录用妇女或者提高妇女的录用标准。除国家另有规定外，禁止录用未满十六周岁的女性未成年人。
未满周岁 · 「未满十六周岁」
-/
def check_a0e9d924ed5c_21 := younger 16
theorem rule_a0e9d924ed5c_21 (actual : Nat) : check_a0e9d924ed5c_21 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_a0e9d924ed5c_21 15, check_a0e9d924ed5c_21 16, check_a0e9d924ed5c_21 17) = (true, false, false) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第二十九条　市政设施以及其他在城市道路上施工的建设单位应当在施工现场醒目位置设置标明工程内容及期限的工程公示牌、安全防护设施和明显标志；在距离施工作业地点来车方向安全距离处设置明显的安全警示标志，采取防护措施。施工时间应当避开交通高峰时段和居民正常休息时段。施工期间应当为车辆和行人提供必要的通行便利。道路施工需要车辆绕行的，施工单位应当在绕行处设置标志；不能绕行的，应当修建临时通道，保证车辆和行人通行。需要封闭道路中断交通的，除紧急情况外，应当提前五日向社会公告。施工作业影响道路通行的，公安交通管理部门应当采取疏导分流措施。
提前量 · 「提前五日」
-/
def check_2adbdcce9b70_29 := leadDifference 5
theorem rule_2adbdcce9b70_29 (actual : Nat) : check_2adbdcce9b70_29 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_2adbdcce9b70_29 4, check_2adbdcce9b70_29 5, check_2adbdcce9b70_29 6) = (-1, 0, 1) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第六十六条　违反本条例规定，有下列行为之一的，责令限期改正，可以处以2万元以下罚款；造成损失的，依法承担赔偿责任：
（一）在城市道路和桥涵范围内埋设地锚，焊接、切割、破碎金属；
（二）在城市道路和桥涵范围内直接搅拌水泥砂浆、混凝土及其他拌合物；
（三）擅自在城市道路和桥涵范围内开设通道或者设置坡道；
（四）在城市道路和桥涵范围内从事各类经营活动；
（五）擅自在城市道路范围、桥涵及安全保护区域内设置隔离护栏、隔离桩、墩，移动附属设施（交通安全管理设施除外）；
（六）损坏、增设、变更或者移动桥涵及其附属设施；
（七）在城市桥涵范围内挖坑取土、施工作业、堆放物品；
（八）利用桥涵设施进行牵拉、吊装。
罚款上限 · 「2万元以下罚款」
-/
def check_2adbdcce9b70_66 := ceilingMet 2000000
theorem rule_2adbdcce9b70_66 (actual : Nat) : check_2adbdcce9b70_66 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_2adbdcce9b70_66 1999999, check_2adbdcce9b70_66 2000000, check_2adbdcce9b70_66 2000001) = (true, true, false) := by decide

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文
第二条　本条例所称未成年人是指未满十八周岁的公民。
未满周岁 · 「未满十八周岁」
-/
def check_99d6c6655cee_2 := younger 18
theorem rule_99d6c6655cee_2 (actual : Nat) : check_99d6c6655cee_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_99d6c6655cee_2 17, check_99d6c6655cee_2 18, check_99d6c6655cee_2 19) = (true, false, false) := by decide

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文
第四十七条　犯罪的时候不满十八周岁，被判处五年有期徒刑以下刑罚的，应当对相关犯罪记录予以封存。
犯罪记录被封存的，不得向任何单位和个人提供，但司法机关为办案需要或者有关单位根据国家规定查询的除外。依法进行查询的单位，应当对被封存的犯罪记录的情况予以保密。
未满周岁 · 「不满十八周岁」
-/
def check_99d6c6655cee_47 := younger 18
theorem rule_99d6c6655cee_47 (actual : Nat) : check_99d6c6655cee_47 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_99d6c6655cee_47 17, check_99d6c6655cee_47 18, check_99d6c6655cee_47 19) = (true, false, false) := by decide

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文
第三十四条　违反本条例第十一条规定，在非黄河流域十五度以上坡地开垦种植农作物的，由市和旗县区人民政府水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施，并按照开垦或者开发面积，可以对个人处每平方米2元以下的罚款、对单位处每平方米10元以下的罚款。
罚款上限 · 「2元以下的罚款」
-/
def check_c36a0377ffda_34 := ceilingMet 200
theorem rule_c36a0377ffda_34 (actual : Nat) : check_c36a0377ffda_34 actual = true ↔ actual - 200 = 0 :=
  ceiling_excess 200 actual
example : (check_c36a0377ffda_34 199, check_c36a0377ffda_34 200, check_c36a0377ffda_34 201) = (true, true, false) := by decide

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文
第二十五条　投入使用路面动态检测技术监控设备，应当提前七个工作日向社会公告。公告包括设置地点、启用时间、配属卸载点名称、违法行为处罚机关和地址等内容。
提前量 · 「提前七个工作日」
-/
def check_9192bddd54e8_25 := leadDifference 7
theorem rule_9192bddd54e8_25 (actual : Nat) : check_9192bddd54e8_25 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_9192bddd54e8_25 6, check_9192bddd54e8_25 7, check_9192bddd54e8_25 8) = (-1, 0, 1) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第二十条　管道燃气经营企业因施工、检修等原因需要临时调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告或者书面通知燃气用户；因突发事件影响供气的，应当采取紧急措施，及时通知燃气用户，并按照规定向燃气主管部门报告。
停止供气的原因消除后，管道燃气经营企业应当尽快恢复供气。恢复供气之前应当及时通知用户，但不得在22时至次日6时之间向居民用户恢复供气。
提前量 · 「提前四十八小时」
-/
def check_7ab5320e6888_20 := leadDifference 48
theorem rule_7ab5320e6888_20 (actual : Nat) : check_7ab5320e6888_20 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_7ab5320e6888_20 47, check_7ab5320e6888_20 48, check_7ab5320e6888_20 49) = (-1, 0, 1) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第十八条　业主委员会讨论、决定物业管理事项，应当召开委员会会议，并于会议召开七日前在物业管理区域内以书面形式公告会议研究事项，公告时间不少于五个工作日。
数量下限 · 「不少于五个工作日」
-/
def check_e2279b50fbf3_18 := floorMet 5
theorem rule_e2279b50fbf3_18 (actual : Nat) : check_e2279b50fbf3_18 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_e2279b50fbf3_18 4, check_e2279b50fbf3_18 5, check_e2279b50fbf3_18 6) = (false, true, true) := by decide

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文
第十七条　违反本条例第八条第一项规定，在禁牧区域、休牧期间的休牧区域放牧的，由苏木乡镇人民政府或者街道办事处责令改正，处每个违法放牧羊单位120元的罚款。
违反本条例第八条第二项规定，擅自移动或者毁坏禁牧、休牧标志和界桩等设施的，由苏木乡镇人民政府或者街道办事处责令停止违法行为，限期恢复原状；逾期不恢复的，处被破坏设施原有价值一倍以上五倍以下的罚款。
本条第一款所称羊单位是指牲畜的计算单位。一只羊等于一个羊单位，一头牛等于五个羊单位，一匹马等于六个羊单位，一头驴等于三个羊单位，一匹骡等于五个羊单位，一峰驼等于七个羊单位。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_c10702ffd8f8_17 := scaledBand 1 5
theorem rule_c10702ffd8f8_17 (base paid : Nat) :
    check_c10702ffd8f8_17 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_c10702ffd8f8_17 101 100, check_c10702ffd8f8_17 101 101, check_c10702ffd8f8_17 101 505, check_c10702ffd8f8_17 101 506, check_c10702ffd8f8_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文
第四十二条　违反本条例第二十一条规定，举办损坏植被的活动的，由城中草原行政主管部门依据职权责令停止违法行为，没收非法财物和违法所得，可以并处违法所得一倍以上五倍以下罚款；没有违法所得的，可以并处5万元以下罚款；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_36e36358ffd1_42 := scaledBand 1 5
theorem rule_36e36358ffd1_42 (base paid : Nat) :
    check_36e36358ffd1_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_36e36358ffd1_42 101 100, check_36e36358ffd1_42 101 101, check_36e36358ffd1_42 101 505, check_36e36358ffd1_42 101 506, check_36e36358ffd1_42 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
