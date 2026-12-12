import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文
第二十七条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_10332f7df3b4_27 := moreThanHalf
theorem rule_10332f7df3b4_27 (total yes : Nat) :
    check_10332f7df3b4_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_10332f7df3b4_27 6 3, check_10332f7df3b4_27 6 4, check_10332f7df3b4_27 5 3, check_10332f7df3b4_27 5 6, check_10332f7df3b4_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文
第三十八条　列入常务委员会会议议程的法规案，实行一次常务委员会会议审议的，应当在常务委员会会议审议前将法规草案征求意见稿向社会公布征求意见。实行两次或者三次常务委员会会议审议的，应当在常务委员会会议第一次审议后，将法规草案修改稿征求意见稿向社会公布征求意见。但是经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于十五个工作日。
数量下限 · 「不少于十五个工作日」
-/
def check_10332f7df3b4_38 := floorMet 15
theorem rule_10332f7df3b4_38 (actual : Nat) : check_10332f7df3b4_38 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_10332f7df3b4_38 14, check_10332f7df3b4_38 15, check_10332f7df3b4_38 16) = (false, true, true) := by decide

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文
第四十二条　常务委员会会议表决法规案，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决，再根据单独表决的情况，将法规草案表决稿交付表决或者交法制委员会、有关专门委员会进一步审议。
对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，也可以分别表决。
过半数 · 「过半数」
-/
def check_10332f7df3b4_42 := moreThanHalf
theorem rule_10332f7df3b4_42 (total yes : Nat) :
    check_10332f7df3b4_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_10332f7df3b4_42 6 3, check_10332f7df3b4_42 6 4, check_10332f7df3b4_42 5 3, check_10332f7df3b4_42 5 6, check_10332f7df3b4_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文
第七条　常务委员会会议有常务委员会全体组成人员过半数出席，始得举行。遇有特殊情况，经常务委员会主任会议（以下简称主任会议）决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_1d64eb3027bf_7 := moreThanHalf
theorem rule_1d64eb3027bf_7 (total yes : Nat) :
    check_1d64eb3027bf_7 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1d64eb3027bf_7 6 3, check_1d64eb3027bf_7 6 4, check_1d64eb3027bf_7 5 3, check_1d64eb3027bf_7 5 6, check_1d64eb3027bf_7 0 0) =
    (false, true, true, false, false) := by decide

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文
第三十三条　表决议案由常务委员会以全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_1d64eb3027bf_33 := moreThanHalf
theorem rule_1d64eb3027bf_33 (total yes : Nat) :
    check_1d64eb3027bf_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_1d64eb3027bf_33 6 3, check_1d64eb3027bf_33 6 4, check_1d64eb3027bf_33 5 3, check_1d64eb3027bf_33 5 6, check_1d64eb3027bf_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文
第十九条　市农业技术推广部门和市、县（市）区农业技术推广机构应当有计划地组织农业技术推广人员进行专业进修和岗位培训，每年需经有关学校相关专业进行培训，时间不少于15天。培训资金由市、县（市）区财政拨付。
数量下限 · 「不少于15天」
-/
def check_d819d76c342a_19 := floorMet 15
theorem rule_d819d76c342a_19 (actual : Nat) : check_d819d76c342a_19 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_d819d76c342a_19 14, check_d819d76c342a_19 15, check_d819d76c342a_19 16) = (false, true, true) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文
第十七条　城市、镇总体规划，乡规划，控制性详细规划在报送审批前，组织编制机关应当将城乡规划草案予以公告，征求专家和公众的意见。公告时间不得少于三十个工作日。
可能对相邻居住环境或者公共利益产生影响的建设项目，其修建性详细规划、建设工程设计方案总平面图在审定前应当进行公示，公示时间不得少于七个工作日。
国家规定不得公开的内容除外。
数量下限 · 「不得少于三十个工作日」
-/
def check_50564963874a_17 := floorMet 30
theorem rule_50564963874a_17 (actual : Nat) : check_50564963874a_17 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_50564963874a_17 29, check_50564963874a_17 30, check_50564963874a_17 31) = (false, true, true) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文
第四十条　建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的有效期限为二年，期限届满前应当取得后续批准文件。期满未取得后续批准文件需要延续的，应当在期满三十日前向城乡规划行政主管部门提出申请，经批准可以延续一次，延续期限不得超过一年。
建设单位或者个人在前款规定期限内未取得后续批准文件又未申请延期的，已取得的选址意见书、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_50564963874a_40 := ceilingMet 1
theorem rule_50564963874a_40 (actual : Nat) : check_50564963874a_40 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_50564963874a_40 0, check_50564963874a_40 1, check_50564963874a_40 2) = (true, true, false) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文
第四十三条　临时建设用地规划许可、临时建设工程规划许可期限不得超过两年；确需延期的，建设单位或者个人应当在期限届满三十日前向城乡规划行政主管部门提出申请，经批准可以延续一次，延续期限不得超过一年。
数量上限 · 「不得超过两年」
-/
def check_50564963874a_43 := ceilingMet 2
theorem rule_50564963874a_43 (actual : Nat) : check_50564963874a_43 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_50564963874a_43 1, check_50564963874a_43 2, check_50564963874a_43 3) = (true, true, false) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文
第五十九条　城乡规划行政主管部门作出责令停止建设的决定后，当事人不停止建设的，建设工程所在地市、县（市）、区人民政府可以责成有关部门采取查封施工现场等措施。
城乡规划行政主管部门作出责令限期拆除的决定后，当事人逾期不拆除的，建设工程所在地市、县（市）人民政府可以责成有关部门采取依法拆除等措施。
对无法确定建设单位或者所有人的，可以通过在公共媒体或者建设工程所在地发布公告的方式督促建设单位或者所有人依法接受处理，公告时间不得少于三十日。公告期满，仍无法确定建设单位或者所有人的，建设工程所在地市、县（市）人民政府可以责成有关部门在采取证据保全措施后依法拆除。
数量下限 · 「不得少于三十日」
-/
def check_50564963874a_59 := floorMet 30
theorem rule_50564963874a_59 (actual : Nat) : check_50564963874a_59 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_50564963874a_59 29, check_50564963874a_59 30, check_50564963874a_59 31) = (false, true, true) := by decide

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文
第二十九条　城市供水单位、二次供水运行维护单位应当保持不间断供水，不得擅自停止供水。由于工程施工、供水设施维修等原因确需暂停供水的，经城市供水行政主管部门批准后，提前二十四小时通知用水单位和个人。
因发生水污染事故或者其他可能影响供水安全的突发性事件，导致大面积停止供水的，应当立即组织抢修并同时报告城市供水行政主管部门，及时通知相关用户，在抢修完成后立即恢复正常供水。
任何单位和个人无权停止他人依法用水。
提前量 · 「提前二十四小时」
-/
def check_1245f874bc44_29 := leadDifference 24
theorem rule_1245f874bc44_29 (actual : Nat) : check_1245f874bc44_29 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_1245f874bc44_29 23, check_1245f874bc44_29 24, check_1245f874bc44_29 25) = (-1, 0, 1) := by decide

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文
第三十三条　盗用城市供水的应当补缴水费。损失水量无法认定的，按照用户入户管或者在城市供水管道及其附属设施擅自接管管径的平均流量乘以损失水时间计算；损失水日数无法认定的，按照不少于一百八十日不多于三百六十日计算。每日损失水时间，非居民用户按照每日营业时间计算；居民用户按照每日三小时计算。
数量下限 · 「不少于一百八十日」
-/
def check_1245f874bc44_33 := floorMet 180
theorem rule_1245f874bc44_33 (actual : Nat) : check_1245f874bc44_33 actual = true ↔ 180 - actual = 0 :=
  floor_gap 180 actual
example : (check_1245f874bc44_33 179, check_1245f874bc44_33 180, check_1245f874bc44_33 181) = (false, true, true) := by decide

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文
第十九条　违反本条例第七条第一款规定，工程建设项目绿地面积占工程建设项目用地总面积的比例未达到有关强制性规定和标准的，由城市绿化行政主管部门责令限期改正，并对建设单位按照所缺绿地面积处所在区域当年基准地价一倍以上两倍以下罚款。
倍数罚款 · 「一倍以上两倍以下罚款」
-/
def check_cfa8b89b2fd6_19 := scaledBand 1 2
theorem rule_cfa8b89b2fd6_19 (base paid : Nat) :
    check_cfa8b89b2fd6_19 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_cfa8b89b2fd6_19 101 100, check_cfa8b89b2fd6_19 101 101, check_cfa8b89b2fd6_19 101 202, check_cfa8b89b2fd6_19 101 203, check_cfa8b89b2fd6_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文
第二十一条　违反本条例第十四条规定，擅自占用城市绿化用地的，由城市绿化行政主管部门责令限期退还，恢复原状，可以并处绿地占用挖掘赔偿费一倍以上三倍以下罚款；造成损失的，应当负赔偿责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_cfa8b89b2fd6_21 := scaledBand 1 3
theorem rule_cfa8b89b2fd6_21 (base paid : Nat) :
    check_cfa8b89b2fd6_21 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_cfa8b89b2fd6_21 101 100, check_cfa8b89b2fd6_21 101 101, check_cfa8b89b2fd6_21 101 303, check_cfa8b89b2fd6_21 101 304, check_cfa8b89b2fd6_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文
第二十三条　违反本条例第十六条规定，擅自迁移、砍伐树木的，由城市绿化行政主管部门责令停止侵害，赔偿损失，可以并处树木赔偿费三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_cfa8b89b2fd6_23 := scaledBand 3 5
theorem rule_cfa8b89b2fd6_23 (base paid : Nat) :
    check_cfa8b89b2fd6_23 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_cfa8b89b2fd6_23 101 302, check_cfa8b89b2fd6_23 101 303, check_cfa8b89b2fd6_23 101 505, check_cfa8b89b2fd6_23 101 506, check_cfa8b89b2fd6_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文
第二十二条　临时占用城市道路期限最长为1年。占用期满因特殊情况需要继续占用的，应当在期满前30日内重新办理审批手续。除临时经营服务性设施以及公益设施外，加倍征收城市道路占用费。
数量上限 · 「最长为1年」
-/
def check_a8236ae3b22d_22 := ceilingMet 1
theorem rule_a8236ae3b22d_22 (actual : Nat) : check_a8236ae3b22d_22 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_a8236ae3b22d_22 0, check_a8236ae3b22d_22 1, check_a8236ae3b22d_22 2) = (true, true, false) := by decide

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文
第三十三条　挖掘城市道路进行地下管线施工，横向穿过道路时，应当采用非开挖技术；因特殊情况必须开挖路面的，应当在夜间分半突击挖掘施工，保证当夜回填。
纵向挖掘道路的工程，应当分段开挖，分段回填，分段修复路面，一次开挖长度不得超过100米。
数量上限 · 「不得超过100米」
-/
def check_a8236ae3b22d_33 := ceilingMet 100
theorem rule_a8236ae3b22d_33 (actual : Nat) : check_a8236ae3b22d_33 actual = true ↔ actual - 100 = 0 :=
  ceiling_excess 100 actual
example : (check_a8236ae3b22d_33 99, check_a8236ae3b22d_33 100, check_a8236ae3b22d_33 101) = (true, true, false) := by decide

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文
第二十四条　公益性墓地和骨灰堂安葬本乡（镇）和村以外人员骨灰的，由县（市）、区民政部门责令限期迁出；收取经营性费用的，处1000元以下罚款。
罚款上限 · 「1000元以下罚款」
-/
def check_4c6156388635_24 := ceilingMet 100000
theorem rule_4c6156388635_24 (actual : Nat) : check_4c6156388635_24 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_4c6156388635_24 99999, check_4c6156388635_24 100000, check_4c6156388635_24 100001) = (true, true, false) := by decide

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文
第十三条　违法建设的所有人或者建设单位为违法建设当事人。无法确定或者查找当事人的，违法建设治理机关应当通过公告送达或者现场发布公告等形式告知当事人，公告期限不得少于三十日。公告期满后，由违法建设治理机关依法处理。
数量下限 · 「不得少于三十日」
-/
def check_8245e507c89a_13 := floorMet 30
theorem rule_8245e507c89a_13 (actual : Nat) : check_8245e507c89a_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8245e507c89a_13 29, check_8245e507c89a_13 30, check_8245e507c89a_13 31) = (false, true, true) := by decide

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文
第九条　养犬的公民，须具备下列条件：
（一）持有本市常住户口（暂住证），年满18周岁，具有民事行为能力；
（二）独院或独户居住，养犬不影响他人的正常生活；
（三）具有养犬知识和有关法律知识；
（四）遵守养犬管理规定。
年满周岁 · 「年满18周岁」
-/
def check_4db21f02bdcc_9 := floorMet 18
theorem rule_4db21f02bdcc_9 (actual : Nat) : check_4db21f02bdcc_9 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_4db21f02bdcc_9 17, check_4db21f02bdcc_9 18, check_4db21f02bdcc_9 19) = (false, true, true) := by decide

end LocalLaw.Supplement
