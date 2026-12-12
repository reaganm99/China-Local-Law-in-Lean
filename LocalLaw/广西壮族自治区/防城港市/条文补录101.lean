import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第十一条　市、县（市）交通运输主管部门组织编制公共汽车客运发展规划，应当向社会公示规划草案，并采取论证会、听证会或者其他方式广泛征求社会各方面意见。规划草案公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_3ef4a50c3a1c_11 := floorMet 30
theorem rule_3ef4a50c3a1c_11 (actual : Nat) : check_3ef4a50c3a1c_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3ef4a50c3a1c_11 29, check_3ef4a50c3a1c_11 30, check_3ef4a50c3a1c_11 31) = (false, true, true) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第十六条　交通运输主管部门会同规划、城市管理、公安机关交通管理等主管部门共同负责公共汽车客运站点的设置和命名。
公共汽车客运站点设置，应当综合考虑道路条件、场站规划、沿线单位和居住区分布情况等因素。同一线路站点的间距，一般在五百米至一千米；同一站名的上、下行站点间距一般不超过一百米；城市郊区、乡镇、村屯公共汽车站点，可以根据当地情况设置。
公共汽车客运站点命名应当遵循同站同名原则，一般以道路街道、传统地名、标志性建筑、公共设施、历史文化景点或者公共服务机构的名称命名。
数量上限 · 「不超过一百米」
-/
def check_3ef4a50c3a1c_16 := ceilingMet 100
theorem rule_3ef4a50c3a1c_16 (actual : Nat) : check_3ef4a50c3a1c_16 actual = true ↔ actual - 100 = 0 :=
  ceiling_excess 100 actual
example : (check_3ef4a50c3a1c_16 99, check_3ef4a50c3a1c_16 100, check_3ef4a50c3a1c_16 101) = (true, true, false) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第二十二条　公共汽车线路运营权实行期限制，每期不超过六年。
因城市公共交通发展、公共汽车客运改制等公共利益需要，交通运输主管部门有权与运营企业协商或者单方提前终止线路特许经营协议，单方提前终止的应当依法予以补偿。
数量上限 · 「不超过六年」
-/
def check_3ef4a50c3a1c_22 := ceilingMet 6
theorem rule_3ef4a50c3a1c_22 (actual : Nat) : check_3ef4a50c3a1c_22 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_3ef4a50c3a1c_22 5, check_3ef4a50c3a1c_22 6, check_3ef4a50c3a1c_22 7) = (true, true, false) := by decide

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文
第四十五条　乘坐公共汽车的乘客违反本条例第二十九条第三项至第六项规定，有下列行为之一的，由交通运输主管部门责令改正，并处二百元以下罚款；造成公共汽车客运车辆以及相关客运服务设施损坏的，应当依法承担赔偿责任：
（一）在公共汽车内饮酒、吸烟、乞讨或者乱扔废弃物的；
（二）携带犬、猫等宠物乘车的；
（三）损坏车内设施或者在车内躺卧、蹬踏座位的；
（四）携带易污染物品乘车造成车厢环境污染的。
违反社会治安管理规定的，由公安机关依照《中华人民共和国治安管理处罚法》相关规定进行处罚。
罚款上限 · 「二百元以下罚款」
-/
def check_3ef4a50c3a1c_45 := ceilingMet 20000
theorem rule_3ef4a50c3a1c_45 (actual : Nat) : check_3ef4a50c3a1c_45 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_3ef4a50c3a1c_45 19999, check_3ef4a50c3a1c_45 20000, check_3ef4a50c3a1c_45 20001) = (true, true, false) := by decide

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文
第十九条　重点管理区内个人携带犬只出户的，应当遵守下列规范：
（一）为犬只佩戴犬只标识牌，由具有完全民事行为能力的人牵引或者将犬只装入犬笼（袋），小型犬只用长度不超过2米的犬绳（链）牵引，大型犬只用长度不超过1.5米的犬绳（链）牵引并佩戴嘴套；
（二）乘坐电梯避开高峰时段，采取收紧犬绳（链）或者将犬只装入犬笼（袋）等措施；
（三）主动避让他人，防止犬只攻击行为；
（四）及时清理犬只排泄物；
（五）携带犬只乘坐出租汽车的，应当征得驾驶员和其他搭乘人员同意；
（六）法律、法规的其他规定。
数量上限 · 「不超过2米」
-/
def check_e51e5c80cafb_19 := ceilingMet 2
theorem rule_e51e5c80cafb_19 (actual : Nat) : check_e51e5c80cafb_19 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e51e5c80cafb_19 1, check_e51e5c80cafb_19 2, check_e51e5c80cafb_19 3) = (true, true, false) := by decide

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文
第十八条　农贸市场开办者不得擅自停业或者终止经营。因市场升级改造、设施维修等情形需要整体停业的，应当提前三十日向社会公示，并向市场监督管理部门备案；需要终止经营的，应当提前三个月书面报告商务、市场监督管理部门，并向社会公示。
提前量 · 「提前三十日」
-/
def check_46ffe9ea3ee1_18 := leadDifference 30
theorem rule_46ffe9ea3ee1_18 (actual : Nat) : check_46ffe9ea3ee1_18 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_46ffe9ea3ee1_18 29, check_46ffe9ea3ee1_18 30, check_46ffe9ea3ee1_18 31) = (-1, 0, 1) := by decide

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文
第三十四条　餐饮服务提供者应当将餐厨垃圾交由专门单位收集、运输，不得将餐厨垃圾排入城市排水管道、公共厕所，不得与其他垃圾混倒。
餐饮服务提供者应当建立餐厨垃圾收集处理情况台账，记录餐厨垃圾每日产生数量、处理时间和收集单位的名称、地址、联系方式等信息，并保存至少二年。
数量下限 · 「至少二年」
-/
def check_4ea739918036_34 := floorMet 2
theorem rule_4ea739918036_34 (actual : Nat) : check_4ea739918036_34 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4ea739918036_34 1, check_4ea739918036_34 2, check_4ea739918036_34 3) = (false, true, true) := by decide

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文
第二十六条　建筑垃圾消纳场容量即将达到原设计容量或者因其他原因无法继续消纳建筑垃圾的，建筑垃圾消纳场业主应当提前三个月书面告知城市管理主管部门，由城市管理主管部门依法办理注销手续并向社会公告。未经批准，不得擅自关闭或者拒绝消纳建筑垃圾。
建筑垃圾消纳场封场后，建筑垃圾消纳场的经营管理者应当根据封场方案采取平整、复垦、绿化等综合治理措施。
提前量 · 「提前三个月」
-/
def check_896600d8b3fc_26 := leadDifference 3
theorem rule_896600d8b3fc_26 (actual : Nat) : check_896600d8b3fc_26 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_896600d8b3fc_26 2, check_896600d8b3fc_26 3, check_896600d8b3fc_26 4) = (-1, 0, 1) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文
第十五条　公安机关交通管理部门会同城市道路主管部门，依法在城市道路施划、调整、撤除道路停车泊位，并规定停车泊位的使用时段。
设置道路停车泊位应当与城区停车泊位供求状况、机动车和行人通行条件、道路承载能力和业态分布相适应。设置方案应当在网络、电视、广播、报纸等媒体平台公示，征求公众的意见。公示期不得少于五个工作日。
数量下限 · 「不得少于五个工作日」
-/
def check_834900aadf97_15 := floorMet 5
theorem rule_834900aadf97_15 (actual : Nat) : check_834900aadf97_15 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_834900aadf97_15 4, check_834900aadf97_15 5, check_834900aadf97_15 6) = (false, true, true) := by decide

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文
第二十八条　在公共停车场和道路停车泊位内停放机动车应当遵守下列规定：
（一）在划定的停车泊位、区域内停放；
（二）在道路停车泊位内按照规定的停放方向、时段、准停车型停放；
（三）在道路停车泊位和免费的公共停车场，一车不得占用两个以上停车泊位；
（四）在同一免费道路停车泊位，机动车持续停放时间不得超过四十八小时；
（五）按照规定支付停车费用；
（六）因交通管制、突发事件处置、应急抢险、市政维修等需要机动车立即驶离的，按照管理要求驶离；
（七）法律、法规规定的其他情形。
数量上限 · 「不得超过四十八小时」
-/
def check_834900aadf97_28 := ceilingMet 48
theorem rule_834900aadf97_28 (actual : Nat) : check_834900aadf97_28 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_834900aadf97_28 47, check_834900aadf97_28 48, check_834900aadf97_28 49) = (true, true, false) := by decide

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文
第三十七条　单位和个人违反本条例第二十四条第二款规定，非法圈占海域的，依照《中华人民共和国海域使用管理法》的规定予以处罚。非法圈占沙滩、礁石等近海区域，限制他人正常通行和开展亲近海洋相关活动的，由自然资源、海洋、农业农村、城市管理等主管部门按照管理权限责令改正，有违法所得的，没收违法所得；可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_dde4cba85065_37 := ceilingMet 1000000
theorem rule_dde4cba85065_37 (actual : Nat) : check_dde4cba85065_37 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_dde4cba85065_37 999999, check_dde4cba85065_37 1000000, check_dde4cba85065_37 1000001) = (true, true, false) := by decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文
第三十一条　法规草案修改稿经各代表团审议，由市人民代表大会法制和监察司法委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_738e59bdae18_31 := moreThanHalf
theorem rule_738e59bdae18_31 (total yes : Nat) :
    check_738e59bdae18_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_738e59bdae18_31 6 3, check_738e59bdae18_31 6 4, check_738e59bdae18_31 5 3, check_738e59bdae18_31 5 6, check_738e59bdae18_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文
第三十七条　法规草案修改稿经常务委员会会议审议后，由法制和监察司法委员会根据常务委员会组成人员审议的意见进行修改，提出法规草案表决稿，由主任会议决定交付常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，法制和监察司法委员会向全体会议作法规草案修改稿修改情况的说明。
过半数 · 「过半数」
-/
def check_738e59bdae18_37 := moreThanHalf
theorem rule_738e59bdae18_37 (total yes : Nat) :
    check_738e59bdae18_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_738e59bdae18_37 6 3, check_738e59bdae18_37 6 4, check_738e59bdae18_37 5 3, check_738e59bdae18_37 5 6, check_738e59bdae18_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文
第五十八条　地方性法规解释草案表决稿，由主任会议决定提请市人民代表大会常务委员会全体会议表决，常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_738e59bdae18_58 := moreThanHalf
theorem rule_738e59bdae18_58 (total yes : Nat) :
    check_738e59bdae18_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_738e59bdae18_58 6 3, check_738e59bdae18_58 6 4, check_738e59bdae18_58 5 3, check_738e59bdae18_58 5 6, check_738e59bdae18_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第十四条　下列区域应当列为重点保护区：
（一）干流和主要支流的源头区以及水源涵养区；
（二）大、中型水库及其设计洪水水位线外延不少于二百米的陆域范围。
数量下限 · 「不少于二百米」
-/
def check_dd01acd33b9b_14 := floorMet 200
theorem rule_dd01acd33b9b_14 (actual : Nat) : check_dd01acd33b9b_14 actual = true ↔ 200 - actual = 0 :=
  floor_gap 200 actual
example : (check_dd01acd33b9b_14 199, check_dd01acd33b9b_14 200, check_dd01acd33b9b_14 201) = (false, true, true) := by decide

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文
第十五条　除重点保护区、沿江集镇以外，木头滩拦河坝上游流域下列范围内应当列为一般保护区：
（一）木头滩拦河坝上游干流及其两岸外侧水平外延不少于二百米、支流及其两岸外侧水平外延不少于一百米的陆域范围；
（二）小型水库及其设计洪水水位线外延不少于二百米的陆域范围；
（三）重点保护区水平外延不少于二百米的陆域范围。
数量下限 · 「不少于一百米」
-/
def check_dd01acd33b9b_15 := floorMet 100
theorem rule_dd01acd33b9b_15 (actual : Nat) : check_dd01acd33b9b_15 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_dd01acd33b9b_15 99, check_dd01acd33b9b_15 100, check_dd01acd33b9b_15 101) = (false, true, true) := by decide

end LocalLaw.Supplement
