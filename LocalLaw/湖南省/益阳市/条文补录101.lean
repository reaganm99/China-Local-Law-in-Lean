import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《益阳市中心城区资江两岸风貌管控若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d
原文
第四条　中心城区资江两岸高层建筑项目应当加强规划设计和控制引导，形成高低错落、层次丰富的天际轮廓线。
相邻等高的高层建筑不得超过三栋。高层居住建筑面宽不得超过六十米。临江第一排、第二排高层建筑应当前低后高，且建筑高度之间的差值应当不少于百分之二十。
科举山、小边鱼山、大边鱼山、落帆山、占蓉山、邵义山临江一侧的建筑高度应当控制在山体高度的三分之二以下。
数量上限 · 「不得超过六十米」
-/
def check_f82e0f3bdfe6_4 := ceilingMet 60
theorem rule_f82e0f3bdfe6_4 (actual : Nat) : check_f82e0f3bdfe6_4 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_f82e0f3bdfe6_4 59, check_f82e0f3bdfe6_4 60, check_f82e0f3bdfe6_4 61) = (true, true, false) := by decide

/- 《益阳市中心城区资江两岸风貌管控若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d
原文
第五条　中心城区资江两岸应当进行视线通廊控制，视线通廊内应当以绿化景观功能为主，重点对益阳故城城墙遗址至会龙山幸福塔、石码头堤岸观景平台至会龙山幸福塔等视线通廊进行保护。
临江、临山一侧长度大于二百米的街坊至少设置一个宽度不少于二十米的视线通廊。
数量下限 · 「不少于二十米」
-/
def check_f82e0f3bdfe6_5 := floorMet 20
theorem rule_f82e0f3bdfe6_5 (actual : Nat) : check_f82e0f3bdfe6_5 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_f82e0f3bdfe6_5 19, check_f82e0f3bdfe6_5 20, check_f82e0f3bdfe6_5 21) = (false, true, true) := by decide

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文
第十六条　地方性法规草案修改稿经市人民代表大会各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_239aa8b2b51d_16 := moreThanHalf
theorem rule_239aa8b2b51d_16 (total yes : Nat) :
    check_239aa8b2b51d_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_239aa8b2b51d_16 6 3, check_239aa8b2b51d_16 6 4, check_239aa8b2b51d_16 5 3, check_239aa8b2b51d_16 5 6, check_239aa8b2b51d_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文
第二十九条　在市人民代表大会常务委员会审议地方性法规案后，应当将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_239aa8b2b51d_29 := floorMet 30
theorem rule_239aa8b2b51d_29 (actual : Nat) : check_239aa8b2b51d_29 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_239aa8b2b51d_29 29, check_239aa8b2b51d_29 30, check_239aa8b2b51d_29 31) = (false, true, true) := by decide

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文
第三十五条　地方性法规草案修改稿经市人民代表大会常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_239aa8b2b51d_35 := moreThanHalf
theorem rule_239aa8b2b51d_35 (total yes : Nat) :
    check_239aa8b2b51d_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_239aa8b2b51d_35 6 3, check_239aa8b2b51d_35 6 4, check_239aa8b2b51d_35 5 3, check_239aa8b2b51d_35 5 6, check_239aa8b2b51d_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文
第九条　在公路沿线建设住房的，其房屋边缘与公路边沟外缘的间距为：国道不少于二十米，省道不少于十五米，县道不少于十米，乡道不少于五米。在高速公路沿线建设住房的，其房屋边缘与高速公路隔离栅栏的间距不少于三十米。在铁路沿线两侧建设住房的，其房屋边缘与最外侧轨道的中心线的距离不少于五十米。
数量下限 · 「不少于二十米」
-/
def check_22518f8f11f9_9 := floorMet 20
theorem rule_22518f8f11f9_9 (actual : Nat) : check_22518f8f11f9_9 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_22518f8f11f9_9 19, check_22518f8f11f9_9 20, check_22518f8f11f9_9 21) = (false, true, true) := by decide

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文
第二十一条　农村村民申请异地新建住房的，应当根据承诺书在承诺的期限内自行拆除原宅基地上的建筑物；承诺期限为新房入住之日起不超过三个月。
数量上限 · 「不超过三个月」
-/
def check_22518f8f11f9_21 := ceilingMet 3
theorem rule_22518f8f11f9_21 (actual : Nat) : check_22518f8f11f9_21 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_22518f8f11f9_21 2, check_22518f8f11f9_21 3, check_22518f8f11f9_21 4) = (true, true, false) := by decide

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文
第十四条　经营性停车设施经营者或者管理者应当遵守下列规定：
（一）在停车设施出入口或者显著位置设置统一公示牌，标明停车设施名称、定价形式、收费依据、计费方式、收费时段、收费标准、免费情形和监督投诉电话等内容；
（二）规范配置监控、照明、消防、排水、通风等必要设施，定期维护保养，确保设施正常使用，规范设置交通标志、标线，并保持标志、标线清晰完整；
（三）制定并落实车辆停放、安全防范、文明服务、环境卫生等管理制度和突发事件应急预案；
（四）妥善保管车辆进出和停放信息，信息保存期不得少于六个月；
（五）按照公示标准收费并出具合法有效的收费票据；
（六）法律、法规关于停车设施管理的其他规定。
数量下限 · 「不得少于六个月」
-/
def check_107252bc72e6_14 := floorMet 6
theorem rule_107252bc72e6_14 (actual : Nat) : check_107252bc72e6_14 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_107252bc72e6_14 5, check_107252bc72e6_14 6, check_107252bc72e6_14 7) = (false, true, true) := by decide

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文
第三十九条　违反本条例第二十五条第一款规定，未对染疫和病死或者死因不明的畜禽、鱼及其他水生生物进行无害化处理的，由农业农村主管部门责令无害化处理，所需处理费用由违法行为人承担，处三千元以下的罚款。
罚款上限 · 「三千元以下的罚款」
-/
def check_dde632f7bb66_39 := ceilingMet 300000
theorem rule_dde632f7bb66_39 (actual : Nat) : check_dde632f7bb66_39 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_dde632f7bb66_39 299999, check_dde632f7bb66_39 300000, check_dde632f7bb66_39 300001) = (true, true, false) := by decide

/- 《益阳市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc
原文
第四条　餐饮业经营者应当按照下列规定落实餐饮业油烟污染防治主体责任：
（一）遵守相关法律、法规和油烟排放标准的要求，接受相关部门的监督管理；
（二）按照相关技术规范安装与其经营规模、烹制工艺相匹配的油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放；
（三）将油烟经净化处理后通过专用烟道排放，不得向城镇排水设施排放油烟；
（四）及时清洗、维护油烟净化设施，如实记录清洗、维护信息，信息保存期限不少于一年。
数量下限 · 「不少于一年」
-/
def check_adc1c9c70277_4 := floorMet 1
theorem rule_adc1c9c70277_4 (actual : Nat) : check_adc1c9c70277_4 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_adc1c9c70277_4 0, check_adc1c9c70277_4 1, check_adc1c9c70277_4 2) = (false, true, true) := by decide

end LocalLaw.Supplement
