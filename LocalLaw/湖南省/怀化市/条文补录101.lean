import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文
第十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_11f709295a9f_15 := moreThanHalf
theorem rule_11f709295a9f_15 (total yes : Nat) :
    check_11f709295a9f_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_11f709295a9f_15 6 3, check_11f709295a9f_15 6 4, check_11f709295a9f_15 5 3, check_11f709295a9f_15 5 6, check_11f709295a9f_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文
第二十七条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_11f709295a9f_27 := moreThanHalf
theorem rule_11f709295a9f_27 (total yes : Nat) :
    check_11f709295a9f_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_11f709295a9f_27 6 3, check_11f709295a9f_27 6 4, check_11f709295a9f_27 5 3, check_11f709295a9f_27 5 6, check_11f709295a9f_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文
第三十二条　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议提请常务委员会会议审议。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_11f709295a9f_32 := moreThanHalf
theorem rule_11f709295a9f_32 (total yes : Nat) :
    check_11f709295a9f_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_11f709295a9f_32 6 3, check_11f709295a9f_32 6 4, check_11f709295a9f_32 5 3, check_11f709295a9f_32 5 6, check_11f709295a9f_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《怀化市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921
原文
第三条　有下列情形之一的，街道办事处或者乡镇人民政府可以组建物业管理委员会：
（一）暂不具备成立业主大会条件；
（二）具备成立业主大会条件，但是确有困难未成立；
（三）业主大会成立后，未能选举产生业主委员会。
物业管理委员会由居（村）民委员会、业主和物业使用人代表等七人以上单数组成，其中业主代表不少于物业管理委员会成员的三分之二。物业管理委员会会议应当有过半数成员且过半数业主成员参加。
业主代表由五人以上业主推荐产生，并应当和物业管理委员会其他成员一同向业主公示，公示期不少于十日。
物业管理委员会作为临时机构，组织业主共同决定物业管理事项，推动成立业主大会，选举产生业主委员会。物业管理委员会自业主委员会产生之日起解散。物业管理委员会的工作要求和其他职责参照业主委员会的有关规定执行。
数量下限 · 「不少于十日」
-/
def check_6ec543ecdfa1_3 := floorMet 10
theorem rule_6ec543ecdfa1_3 (actual : Nat) : check_6ec543ecdfa1_3 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_6ec543ecdfa1_3 9, check_6ec543ecdfa1_3 10, check_6ec543ecdfa1_3 11) = (false, true, true) := by decide

/- 《怀化市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921
原文
第九条　物业服务人在物业服务合同期限内违反约定提前退出物业服务的，应当提前九十日向业主委员会或者物业管理委员会书面提出，并向业主公告，但是法律法规另有规定或者合同另有约定的除外。
提前量 · 「提前九十日」
-/
def check_6ec543ecdfa1_9 := leadDifference 90
theorem rule_6ec543ecdfa1_9 (actual : Nat) : check_6ec543ecdfa1_9 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_6ec543ecdfa1_9 89, check_6ec543ecdfa1_9 90, check_6ec543ecdfa1_9 91) = (-1, 0, 1) := by decide

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文
第十四条　经营快递业务的企业未按规定配合快递业主管部门处理用户申诉的，由快递业主管部门责令改正，予以警告或者通报批评；情节严重的，并处三千元以下的罚款。
冒领、私自开拆、隐匿、毁弃、倒卖或者非法检查他人快件，尚不构成犯罪的，依法给予治安管理处罚。
罚款上限 · 「三千元以下的罚款」
-/
def check_9aa399e23cf7_14 := ceilingMet 300000
theorem rule_9aa399e23cf7_14 (actual : Nat) : check_9aa399e23cf7_14 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_9aa399e23cf7_14 299999, check_9aa399e23cf7_14 300000, check_9aa399e23cf7_14 300001) = (true, true, false) := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第十一条　城市公园专项规划应当经过论证、听证等方式征求专家和社会公众的意见，专项规划草案公示时间不得少于三十日。
城市公园专项规划在批准前，应当先提请本级人民代表大会常务委员会审议。市、县（市）人民政府对审议意见进行研究处理，并向本级人民代表大会常务委员会报告处理情况后批准执行。
数量下限 · 「不得少于三十日」
-/
def check_946653ca0774_11 := floorMet 30
theorem rule_946653ca0774_11 (actual : Nat) : check_946653ca0774_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_946653ca0774_11 29, check_946653ca0774_11 30, check_946653ca0774_11 31) = (false, true, true) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第十七条　除临时公共停车场以外，经营性停车场管理者应当遵守下列规定:
（一）在出入口显著位置设置醒目的停车设施标志，标明停车设施名称、服务时间、泊位数量、收费标准、免费情形以及监督电话等;
（二）规范设置交通标志、标线，配置消防、通风、照明、排水等设施设备，监控设备做到全覆盖，并保证其正常使用;
（三）制定经营服务、车辆停放、安全保卫、消防、卫生、防汛、防噪等管理制度，并且在场所显著位置明示；
（四）妥善保管车辆进出和停放信息，信息保存期不得少于三十日;
（五）不得在停车区域进行有碍车辆通行和停放的活动；
（六）配备相应的工作人员，维护停车秩序；
（七）法律、法规、规章规定的其他事项。
数量下限 · 「不得少于三十日」
-/
def check_30470bf9a6cb_17 := floorMet 30
theorem rule_30470bf9a6cb_17 (actual : Nat) : check_30470bf9a6cb_17 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_30470bf9a6cb_17 29, check_30470bf9a6cb_17 30, check_30470bf9a6cb_17 31) = (false, true, true) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第二十七条　建设单位违反本条例第九条第一款或者第十条规定，由自然资源和规划主管部门和城市管理主管部门，依照管理权限，责令限期改正；逾期未改正的，处停车设施工程造价一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_30470bf9a6cb_27 := scaledBand 1 3
theorem rule_30470bf9a6cb_27 (base paid : Nat) :
    check_30470bf9a6cb_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_30470bf9a6cb_27 101 100, check_30470bf9a6cb_27 101 101, check_30470bf9a6cb_27 101 303, check_30470bf9a6cb_27 101 304, check_30470bf9a6cb_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第三十条　停车设施经营者或者管理者违反本条例第十九条免费停车规定的，由市场监督管理部门责令改正，没收违法所得，可以并处三千元以下的罚款。
罚款上限 · 「三千元以下的罚款」
-/
def check_30470bf9a6cb_30 := ceilingMet 300000
theorem rule_30470bf9a6cb_30 (actual : Nat) : check_30470bf9a6cb_30 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_30470bf9a6cb_30 299999, check_30470bf9a6cb_30 300000, check_30470bf9a6cb_30 300001) = (true, true, false) := by decide

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文
第八条　村庄规划中应当以行政村为单元预留不超过百分之五的建设用地机动指标，以供村民建房、农村公共公益设施、零星分散的乡村文化旅游设施及农村新产业新业态等使用。对一时难以明确具体用途的建设用地，可以暂时不明确规划用地性质。
比例上限 · 「不超过百分之五」
-/
def check_b4ed4de3f226_8 := fractionMax 5 100
theorem rule_b4ed4de3f226_8 (total part : Nat) :
    check_b4ed4de3f226_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 5 * total = 0 :=
  fraction_max_excess 5 100 total part
example : (check_b4ed4de3f226_8 100 4, check_b4ed4de3f226_8 100 5, check_b4ed4de3f226_8 100 6, check_b4ed4de3f226_8 0 0, check_b4ed4de3f226_8 100 101) =
    (true, true, false, false, false) := by decide

/- 《怀化市殡葬管理服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8
原文
第五条　办理丧事活动，应当遵守社会公德，不得妨碍公共秩序、危害公共安全和侵害他人的合法权益，不得污染环境。禁止在街道马路、机关企事业单位、城市居民区等场所搭设灵堂开展治丧活动。
市、县（市、区）人民政府应当结合本地实际情况划定集中治丧区域范围，向社会公布。集中治丧区域内办理丧事活动，应当在殡仪馆及其服务网点进行。
市、县（市、区）人民政府民政部门应当加强殡葬服务从业人员的管理和培训；殡葬服务从业人员应当严守操作规程和职业道德。
村（居）民委员会应当组织村（居）民依法将改革丧葬习俗纳入村规民约（居民公约），成立群众性丧事活动管理组织，引导丧事承办人文明节俭治丧。治丧时间一般不超过三日。
数量上限 · 「不超过三日」
-/
def check_433680f31ddc_5 := ceilingMet 3
theorem rule_433680f31ddc_5 (actual : Nat) : check_433680f31ddc_5 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_433680f31ddc_5 2, check_433680f31ddc_5 3, check_433680f31ddc_5 4) = (true, true, false) := by decide

end LocalLaw.Supplement
