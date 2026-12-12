import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第二十四条　物业管理区域内的业主人数较多的，业主大会可以决定成立业主代表大会，履行业主大会职责。
业主代表大会由业主按楼（幢）、单元或者楼层为单位推选业主代表组成，每楼（幢）至少有一名业主代表，业主代表总人数一般不少于三十人且不超过八十人。
业主代表大会的议事规则，由业主大会制定。
数量下限 · 「不少于三十人」
-/
def check_59faf37ad97a_24 := floorMet 30
theorem rule_59faf37ad97a_24 (actual : Nat) : check_59faf37ad97a_24 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_59faf37ad97a_24 29, check_59faf37ad97a_24 30, check_59faf37ad97a_24 31) = (false, true, true) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第三十一条　业主委员会的印章由专人负责保管，根据业主（代表）大会的决定使用；业主委员会会议讨论职责范围内事项需要使用印章的，经半数以上成员签字同意作出决定后方可使用。
比例下限 · 「半数以上」
-/
def check_59faf37ad97a_31 := fractionMin 1 2
theorem rule_59faf37ad97a_31 (total part : Nat) :
    check_59faf37ad97a_31 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_59faf37ad97a_31 2 0, check_59faf37ad97a_31 2 1, check_59faf37ad97a_31 2 2, check_59faf37ad97a_31 0 0, check_59faf37ad97a_31 2 3) =
    (false, true, true, false, false) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第五十九条　物业管理区域内规划用于停放汽车的车位、车库，应当首先满足本区域内业主的需要。在满足业主的需要后，将车位、车库出租给业主以外的单位或者个人的，每次租赁期限不得超过六个月，并在物业管理区域内公示，接受业主查询和监督。
物业管理区域内如需占用业主共有的道路或者其他公共场地增设车位的，应当由业主（代表）大会决定，并确保消防通道和道路畅通。增设的车位归全体业主所有，是否收取车辆停放费由业主（代表）大会决定。
物业管理区域内，业主、物业使用人未按照规定停放汽车，影响道路通行的，由业主委员会或者物业服务企业通知改正；拒不改正的，移送公安机关交通管理部门按照有关规定处理。
市人民政府可以根据需要制定物业管理区域内的停车管理办法。
数量上限 · 「不得超过六个月」
-/
def check_59faf37ad97a_59 := ceilingMet 6
theorem rule_59faf37ad97a_59 (actual : Nat) : check_59faf37ad97a_59 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_59faf37ad97a_59 5, check_59faf37ad97a_59 6, check_59faf37ad97a_59 7) = (true, true, false) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第六十二条　物业服务企业承接物业后，负责对二次供水水箱（水池）的日常管理，定期进行清洗、消毒，并采取措施防止异物进入水箱（水池）。
二次供水水箱（水池）的清洗、消毒周期由当事人在物业服务合同中约定，但每年不得少于两次。负责清洗、消毒的工作人员应当持有健康证，操作符合卫生要求。
数量下限 · 「不得少于两次」
-/
def check_59faf37ad97a_62 := floorMet 2
theorem rule_59faf37ad97a_62 (actual : Nat) : check_59faf37ad97a_62 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_59faf37ad97a_62 1, check_59faf37ad97a_62 2, check_59faf37ad97a_62 3) = (false, true, true) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第六十四条　物业管理区域内依法配建的人民防空工程，应当按照设计文件在实地标注。人民防空工程平时用作停车位的，经人民防空主管部门同意后，可以以出租方式向全体业主开放，每次租赁期限不得超过五年。
建设单位或者其他投资人在物业管理区域内投资建设的人民防空工程，其用作停车位所收取的租金应当优先提取一部分用于该人民防空工程的维护和管理。
禁止出售或者变相出售物业管理区域内人民防空工程停车位。
数量上限 · 「不得超过五年」
-/
def check_59faf37ad97a_64 := ceilingMet 5
theorem rule_59faf37ad97a_64 (actual : Nat) : check_59faf37ad97a_64 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_59faf37ad97a_64 4, check_59faf37ad97a_64 5, check_59faf37ad97a_64 6) = (true, true, false) := by decide

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文
第十二条　公共体育设施应当向公众免费或者低收费开放。公共体育设施管理单位应当在设施所在场所公示服务项目、开放时间、收费标准和联系方式等事项。公共体育设施因维修、保养等原因需要暂时停止开放的，应当提前七日向社会公告停止开放原因、停止开放时间等；因突发事件等特殊原因需要停止开放的，应当及时公告。公共体育设施开放时间应当与当地公众的工作时间、学习时间适当错开，在公休日、法定节假日、学校寒暑假期间延长开放时间。
提前量 · 「提前七日」
-/
def check_1d4c3836d242_12 := leadDifference 7
theorem rule_1d4c3836d242_12 (actual : Nat) : check_1d4c3836d242_12 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_1d4c3836d242_12 6, check_1d4c3836d242_12 7, check_1d4c3836d242_12 8) = (-1, 0, 1) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文
第二十六条　法规草案修改稿经各代表团审议后，由市人民代表大会法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_fd807b6b9127_26 := moreThanHalf
theorem rule_fd807b6b9127_26 (total yes : Nat) :
    check_fd807b6b9127_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fd807b6b9127_26 6 3, check_fd807b6b9127_26 6 4, check_fd807b6b9127_26 5 3, check_fd807b6b9127_26 5 6, check_fd807b6b9127_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文
第五十条　市人民代表大会常务委员会会议表决法规草案表决稿，由全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_fd807b6b9127_50 := moreThanHalf
theorem rule_fd807b6b9127_50 (total yes : Nat) :
    check_fd807b6b9127_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fd807b6b9127_50 6 3, check_fd807b6b9127_50 6 4, check_fd807b6b9127_50 5 3, check_fd807b6b9127_50 5 6, check_fd807b6b9127_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文
第五十七条　法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据市人民代表大会常务委员会组成人员的意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过，由市人民代表大会常务委员会报省人民代表大会常务委员会批准生效后，发布公告予以公布。
过半数 · 「过半数」
-/
def check_fd807b6b9127_57 := moreThanHalf
theorem rule_fd807b6b9127_57 (total yes : Nat) :
    check_fd807b6b9127_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_fd807b6b9127_57 6 3, check_fd807b6b9127_57 6 4, check_fd807b6b9127_57 5 3, check_fd807b6b9127_57 5 6, check_fd807b6b9127_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第三十四条　在道路上进行养护、维修、清扫、绿化等作业的机动车及作业人员，应当遵守下列规定：
（一）除执行特殊或者紧急维修、养护外，作业时间避开交通流量高峰期；
（二）车辆喷涂或者粘贴反光材料，开启示警灯和危险报警闪光灯；
（三）在车行道停车作业时，划出作业区，设置围挡，在作业区来车方向白天不少于五十米、夜间不少于一百米的地点设置反光的施工标志或者危险警示标志；
（四）作业人员按照规定穿戴反光服饰，注意避让来往车辆；
（五）道路清洗和洒水作业根据气象条件，合理安排作业时间，遇低温易结冰天气时，停止道路清洗和洒水作业；
（六）法律、法规的其他规定。
数量下限 · 「不少于五十米」
-/
def check_5d7f81370d13_34 := floorMet 50
theorem rule_5d7f81370d13_34 (actual : Nat) : check_5d7f81370d13_34 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_5d7f81370d13_34 49, check_5d7f81370d13_34 50, check_5d7f81370d13_34 51) = (false, true, true) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第三十五条　在道路停车泊位上停放机动车[，]{.mark}应当遵守下列规定：
（一）按照泊位设定车型停放；
（二）按照顺行方向或者停车泊位标示的方向停车；
（三）车身不得超出停车泊位；
（四）有停放时段规定的，在规定的时段停放车辆；
（五）在没有停放时段规定的免费停车泊位上，持续停放时间不得超过七日；
（六）法律、法规的其他规定。
数量上限 · 「不得超过七日」
-/
def check_5d7f81370d13_35 := ceilingMet 7
theorem rule_5d7f81370d13_35 (actual : Nat) : check_5d7f81370d13_35 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_5d7f81370d13_35 6, check_5d7f81370d13_35 7, check_5d7f81370d13_35 8) = (true, true, false) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第五十六条　违反本条例第十三条规定的，由公安机关交通管理部门责令恢复原状，可以处五十元以下罚款。
罚款上限 · 「五十元以下罚款」
-/
def check_5d7f81370d13_56 := ceilingMet 5000
theorem rule_5d7f81370d13_56 (actual : Nat) : check_5d7f81370d13_56 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_5d7f81370d13_56 4999, check_5d7f81370d13_56 5000, check_5d7f81370d13_56 5001) = (true, true, false) := by decide

end LocalLaw.Supplement
