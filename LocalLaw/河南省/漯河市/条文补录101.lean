import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文
第九条　中小学校、幼儿园布局专项规划报送审批前，市、县教育主管部门应当依法将专项规划文本草案予以公告，并采取论证会、听证会或者其他方式征求相关单位、专家和公众的意见。公告的时间不得少于三十日。
市、县教育主管部门应当充分考虑相关单位、专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_582952536ed1_9 := floorMet 30
theorem rule_582952536ed1_9 (actual : Nat) : check_582952536ed1_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_582952536ed1_9 29, check_582952536ed1_9 30, check_582952536ed1_9 31) = (false, true, true) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第二十一条　城乡规划主管部门作出许可前，应当将许可内容、申请人和利害关系人享有的权利等事项在政府网站或者建设项目现场等进行公示，公示时间不得少于七个工作日。许可后，修建性详细规划、建设工程设计方案总平面图应当公示到建设项目规划核实合格后为止。
申请人、利害关系人对许可事项提出异议的，许可机关应当及时处理，并回复处理结果。规划许可机关认为必要时，可以采取听证会或者论证会等方式听取各方意见。
数量下限 · 「不得少于七个工作日」
-/
def check_a828623c4362_21 := floorMet 7
theorem rule_a828623c4362_21 (actual : Nat) : check_a828623c4362_21 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_a828623c4362_21 6, check_a828623c4362_21 7, check_a828623c4362_21 8) = (false, true, true) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第二十五条　建设项目选址意见书的有效期为十二个月，期间未取得建设项目审批或者核准文件的，应当在有效期届满前向核发机关提出延期申请，核发机关应当作出是否准予延期的决定，延长期限不得超过六个月。未提出延期申请或者核发机关决定不予延期的，选址意见书期满自行失效。
建设项目所依据的审批或者核准文件被依法撤销、撤回、吊销，或者土地使用权被依法收回的，相应项目的选址意见书自行失效。
数量上限 · 「不得超过六个月」
-/
def check_a828623c4362_25 := ceilingMet 6
theorem rule_a828623c4362_25 (actual : Nat) : check_a828623c4362_25 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a828623c4362_25 5, check_a828623c4362_25 6, check_a828623c4362_25 7) = (true, true, false) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第二十七条　建设用地规划条件的有效期为十二个月，确需延期的，应当在有效期届满前向城乡规划主管部门提出延期，延长期限不得超过六个月。逾期仍未纳入国有土地使用权出让合同的，建设用地规划条件自行失效。
数量上限 · 「不得超过六个月」
-/
def check_a828623c4362_27 := ceilingMet 6
theorem rule_a828623c4362_27 (actual : Nat) : check_a828623c4362_27 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a828623c4362_27 5, check_a828623c4362_27 6, check_a828623c4362_27 7) = (true, true, false) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第三十条　建设用地规划许可证的有效期为十二个月，期间未取得土地使用权属证明文件的，应当在有效期届满前向核发机关提出延期申请，核发机关应当作出是否准予延期的决定，延长期限不得超过六个月。未提出延期申请或者核发机关决定不予延期的，建设用地规划许可证期满自行失效。
数量上限 · 「不得超过六个月」
-/
def check_a828623c4362_30 := ceilingMet 6
theorem rule_a828623c4362_30 (actual : Nat) : check_a828623c4362_30 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a828623c4362_30 5, check_a828623c4362_30 6, check_a828623c4362_30 7) = (true, true, false) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第三十六条　市中心城区新建套型住宅每套至少应当有一个客厅或者卧室，在大寒日有效日照时间不低于二小时；旧区改建项目的新建住宅区，确因现状条件限制，日照标准可以酌情降低，但不得低于大寒日日照一小时的标准。
数量下限 · 「不低于二小时」
-/
def check_a828623c4362_36 := floorMet 2
theorem rule_a828623c4362_36 (actual : Nat) : check_a828623c4362_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a828623c4362_36 1, check_a828623c4362_36 2, check_a828623c4362_36 3) = (false, true, true) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第四十二条　建设工程规划许可证的有效期为十二个月，期间未依法办理相关开工手续的，应当在有效期届满前向核发机关提出延期申请，核发机关应当作出是否准予延期的决定，延长期限不得超过六个月。未提出延期申请或者核发机关决定不予延期的，建设工程规划许可证期满自行失效。
数量上限 · 「不得超过六个月」
-/
def check_a828623c4362_42 := ceilingMet 6
theorem rule_a828623c4362_42 (actual : Nat) : check_a828623c4362_42 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a828623c4362_42 5, check_a828623c4362_42 6, check_a828623c4362_42 7) = (true, true, false) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第四十四条　临时建设的建筑物、构筑物使用期限一般不超过二年。使用期限确需延期的，建设单位或者个人应当在有效期届满前向原批准机关申请办理延期使用手续，延长期限不得超过十二个月。
因实施城乡规划，需要提前拆除临时建筑物、构筑物的，建设单位或者个人应当服从城乡规划，在规定期限内无条件自行拆除并清理场地。当事人合法权益受到损害的，应当由批准机关给予适当补偿。
使用期满，建设单位或者个人应当自行及时拆除临时建筑物、构筑物并清理场地。
临时建设的建筑物、构筑物不得转让、出租、抵押；临时建设工程规划许可证不得作为房屋不动产产权登记的依据。
数量上限 · 「不超过二年」
-/
def check_a828623c4362_44 := ceilingMet 2
theorem rule_a828623c4362_44 (actual : Nat) : check_a828623c4362_44 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a828623c4362_44 1, check_a828623c4362_44 2, check_a828623c4362_44 3) = (true, true, false) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第四十七条　乡村建设规划许可证的有效期为十二个月，期间未开工建设的，应当在有效期届满前向核发机关提出延期申请，核发机关应当作出是否准予延期的决定，延长期限不得超过十二个月。未提出延期申请或者核发机关不予延期的，乡村建设规划许可证期满自行失效。
数量上限 · 「不得超过十二个月」
-/
def check_a828623c4362_47 := ceilingMet 12
theorem rule_a828623c4362_47 (actual : Nat) : check_a828623c4362_47 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_a828623c4362_47 11, check_a828623c4362_47 12, check_a828623c4362_47 13) = (true, true, false) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文
第五十八条　未按照规划许可要求建设配套设施，在限定期限内仍未补建或者无法补建的，处欠建配套设施工程造价二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_a828623c4362_58 := scaledBand 2 5
theorem rule_a828623c4362_58 (base paid : Nat) :
    check_a828623c4362_58 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_a828623c4362_58 101 201, check_a828623c4362_58 101 202, check_a828623c4362_58 101 505, check_a828623c4362_58 101 506, check_a828623c4362_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文
第十七条　未经市、县人民政府同意，运营企业不得擅自终止运营服务。确因破产、解散等终止运营服务的，应当提前三十日向交通运输主管部门报告，交通运输主管部门应当及时采取指定临时运营企业等有效措施，确保运营服务不中断；需要重新确定运营企业的，市、县人民政府应当按照规定及时确定。
提前量 · 「提前三十日」
-/
def check_897f0c3823e0_17 := leadDifference 30
theorem rule_897f0c3823e0_17 (actual : Nat) : check_897f0c3823e0_17 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_897f0c3823e0_17 29, check_897f0c3823e0_17 30, check_897f0c3823e0_17 31) = (-1, 0, 1) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文
第十三条　业主委员会经业主大会会议依法选举产生，由主任、副主任及委员组成，人数应当为单数，每届任期不超过五年，可以连选连任。街道办事处、乡镇人民政府应当对业主委员会成员候选人任职条件、提名进行审查。
鼓励业主中符合条件的中国共产党党员、公职人员以及其他热心公益事业的人员通过法定程序成为业主委员会成员。
数量上限 · 「不超过五年」
-/
def check_4a578a5cf8b0_13 := ceilingMet 5
theorem rule_4a578a5cf8b0_13 (actual : Nat) : check_4a578a5cf8b0_13 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_4a578a5cf8b0_13 4, check_4a578a5cf8b0_13 5, check_4a578a5cf8b0_13 6) = (true, true, false) := by decide

end LocalLaw.Supplement
