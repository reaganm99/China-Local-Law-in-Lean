import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文
第十八条　传统村落保护发展规划由县（区）人民政府报市人民政府审批。保护发展规划报批前，应当经村（居）民会议或者村民代表会议讨论通过，并由县（区）人民政府依法公告，公告时间不少于三十日。
保护发展规划批准前，由市人民政府组织住房和城乡建设、自然资源和规划、文化广电和旅游、生态环境等主管部门进行审查。
数量下限 · 「不少于三十日」
-/
def check_26db3c0682d0_18 := floorMet 30
theorem rule_26db3c0682d0_18 (actual : Nat) : check_26db3c0682d0_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_26db3c0682d0_18 29, check_26db3c0682d0_18 30, check_26db3c0682d0_18 31) = (false, true, true) := by decide

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文
第十九条　农贸市场开办者因市场升级改造、设施维修等情形需要整体暂停经营农贸市场的，应当提前三十日向社会公示，但发生不可抗力或者突发事件的除外。
农贸市场开办者需要终止经营农贸市场的，应当提前三个月书面告知市场监督管理部门和场内经营者。
提前量 · 「提前三十日」
-/
def check_6182c57cd7c0_19 := leadDifference 30
theorem rule_6182c57cd7c0_19 (actual : Nat) : check_6182c57cd7c0_19 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_6182c57cd7c0_19 29, check_6182c57cd7c0_19 30, check_6182c57cd7c0_19 31) = (-1, 0, 1) := by decide

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文
第四十三条　发现有保护价值但尚未确定为历史文化街区、历史地段或者历史建筑的，经市住房和城乡建设主管部门会同文物主管部门、城乡规划主管部门初步确认，并经市人民政府同意后，可以参照本条例的有关规定依法采取必要的预先保护措施。
预先保护期限为自发出预先保护通知之日起最长不超过十二个月，逾期则预先保护自行失效。
数量上限 · 「不超过十二个月」
-/
def check_9134ee6f3886_43 := ceilingMet 12
theorem rule_9134ee6f3886_43 (actual : Nat) : check_9134ee6f3886_43 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_9134ee6f3886_43 11, check_9134ee6f3886_43 12, check_9134ee6f3886_43 13) = (true, true, false) := by decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文
第十条　编制城市绿地系统规划，城市建成区绿化覆盖率不低于百分之四十三，绿地率不低于百分之三十八点九，人均公园绿地面积不低于十四点六平方米，生产绿地面积不低于城市建成区总面积的百分之二。
比例下限 · 「不低于百分之四十三」
-/
def check_ee089d6b8452_10 := fractionMin 43 100
theorem rule_ee089d6b8452_10 (total part : Nat) :
    check_ee089d6b8452_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 43 * total - 100 * part = 0 :=
  fraction_min_gap 43 100 total part
example : (check_ee089d6b8452_10 100 42, check_ee089d6b8452_10 100 43, check_ee089d6b8452_10 100 44, check_ee089d6b8452_10 0 0, check_ee089d6b8452_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文
第十二条　建设工程附属绿化用地面积占建设用地总面积的比例应当符合下列标准：
（一）新建住宅小区不低于百分之三十，属于旧城改造的住宅小区不低于百分之二十五；
（二）新建学校、医院、疗养院不低于百分之三十五。
工业、商业以及其他建设项目绿化用地比例指标按照国家有关规定执行。
比例下限 · 「不低于百分之二十五」
-/
def check_ee089d6b8452_12 := fractionMin 25 100
theorem rule_ee089d6b8452_12 (total part : Nat) :
    check_ee089d6b8452_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_ee089d6b8452_12 100 24, check_ee089d6b8452_12 100 25, check_ee089d6b8452_12 100 26, check_ee089d6b8452_12 0 0, check_ee089d6b8452_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文
第九条　举办一百人以上团体性垂钓活动的，主办单位应当提前五个工作日向县（区）渔业行政主管部门书面报备。报备内容包括活动时间、地点、参加人数、垂钓方法、环境保护措施和安全防护措施等事项。
活动举办时，渔业行政主管部门应当到现场监督检查。
提前量 · 「提前五个工作日」
-/
def check_c07b507d3d43_9 := leadDifference 5
theorem rule_c07b507d3d43_9 (actual : Nat) : check_c07b507d3d43_9 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_c07b507d3d43_9 4, check_c07b507d3d43_9 5, check_c07b507d3d43_9 6) = (-1, 0, 1) := by decide

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文
第十一条　除依法履行法律、法规规定的职责以外，村寨所在地的乡镇专职消防队在村寨消防工作中还应当履行下列工作职责：
（一）掌握消防知识和灭火防火技能，负责防火安全巡查，参加火灾扑救以及应急救援工作；
（二）建立健全道路、消防水源、消防设施、消防器材装备、消防安全重点单位、重点部位等档案资料；
（三）熟悉道路、水源等情况，维护、保养消防装备和器材；
（四）制定灭火和应急救援预案，每半年组织不少于一次的演练；
（五）宣传消防法律、法规和消防安全知识，开展消防安全宣传培训；
（六）协助消防救援机构开展火灾原因调查、火灾损失统计、处理投诉举报；
（七）按照要求向消防救援机构报告消防工作情况。
数量下限 · 「不少于一次」
-/
def check_adef084d0f67_11 := floorMet 1
theorem rule_adef084d0f67_11 (actual : Nat) : check_adef084d0f67_11 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_adef084d0f67_11 0, check_adef084d0f67_11 1, check_adef084d0f67_11 2) = (false, true, true) := by decide

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文
第二十九条　机动车驾驶人停放车辆应当遵守下列规定：
（一）在划定的停车泊位或区域内按照规定的停放方向、时段、准停车型停放车辆；
（二）非新能源汽车不得占用新能源汽车专用泊位停放，不充电的新能源汽车不得占用配备有充电设备的泊位停放；
（三）按照规定使用停车场，不得损坏场内设施、设备；
（四）按照规定支付车辆停放服务费用；
（五）在同一免费道路停车泊位上，车辆持续停放时间不得超过四十八小时；
（六）法律法规规定的其他事项。
数量上限 · 「不得超过四十八小时」
-/
def check_892e1d1ea7c3_29 := ceilingMet 48
theorem rule_892e1d1ea7c3_29 (actual : Nat) : check_892e1d1ea7c3_29 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_892e1d1ea7c3_29 47, check_892e1d1ea7c3_29 48, check_892e1d1ea7c3_29 49) = (true, true, false) := by decide

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文
第十六条　农业农村、林业和园林等部门应当加强对柳州螺蛳粉原材料种植养殖过程中农药、肥料等农业投入品使用的管理和指导，推广使用生物有机肥和绿色综合防控技术，保障柳州螺蛳粉原材料质量安全。
柳州螺蛳粉原材料生产经营主体应当按照食品安全标准和国家有关规定规范使用农药、肥料等农业投入品。禁止将剧毒、高毒农药用于柳州螺蛳粉原材料的生产。
柳州螺蛳粉原材料种植养殖基地应当如实记录使用农药、肥料等农业投入品的名称、来源、用法、对象、使用日期和停用日期等信息，记录的保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_5515cb2c5de3_16 := floorMet 2
theorem rule_5515cb2c5de3_16 (actual : Nat) : check_5515cb2c5de3_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5515cb2c5de3_16 1, check_5515cb2c5de3_16 2, check_5515cb2c5de3_16 3) = (false, true, true) := by decide

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文
第二十七条　柳州螺蛳粉生产经营主体应当建立健全食品安全追溯体系，实现从原材料种植养殖、采购、加工、贮存、销售等环节的食品安全信息可追溯。
柳州螺蛳粉生产经营主体应当依法建立进货查验记录和产品出厂检验记录制度，并保存相关凭证。记录和凭证保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_5515cb2c5de3_27 := floorMet 2
theorem rule_5515cb2c5de3_27 (actual : Nat) : check_5515cb2c5de3_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5515cb2c5de3_27 1, check_5515cb2c5de3_27 2, check_5515cb2c5de3_27 3) = (false, true, true) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文
第二十八条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，对法规案进行统一审议，向主席团提出修改情况的报告和法规草案建议表决稿，经主席团审议通过后，将法规草案表决稿提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_625dff11d637_28 := moreThanHalf
theorem rule_625dff11d637_28 (total yes : Nat) :
    check_625dff11d637_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_625dff11d637_28 6 3, check_625dff11d637_28 6 4, check_625dff11d637_28 5 3, check_625dff11d637_28 5 6, check_625dff11d637_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文
第四十五条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_625dff11d637_45 := moreThanHalf
theorem rule_625dff11d637_45 (total yes : Nat) :
    check_625dff11d637_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_625dff11d637_45 6 3, check_625dff11d637_45 6 4, check_625dff11d637_45 5 3, check_625dff11d637_45 5 6, check_625dff11d637_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文
第三十六条　违反本条例第二十六条第二项规定，毁林开垦、毁林采种、违规采脂和其他活动，致使森林、林木受到毁坏的，依法赔偿损失；由林业主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值三倍以上五倍以下的罚款。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_eea38aadb2d2_36 := scaledBand 3 5
theorem rule_eea38aadb2d2_36 (base paid : Nat) :
    check_eea38aadb2d2_36 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_eea38aadb2d2_36 101 302, check_eea38aadb2d2_36 101 303, check_eea38aadb2d2_36 101 505, check_eea38aadb2d2_36 101 506, check_eea38aadb2d2_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文
第十六条　餐厨垃圾收集、运输、处置企业不得擅自停业、歇业。确需停业、歇业的，餐厨垃圾收集、运输、处置企业应当提前六个月向市城市管理执法主管部门报告，经批准后方可停业或者歇业。
市城市管理执法主管部门应当在餐厨垃圾收集、运输、处置企业停业或者歇业前，落实保障及时收集、运输、处置餐厨垃圾的措施。
提前量 · 「提前六个月」
-/
def check_fc52fb5af7e9_16 := leadDifference 6
theorem rule_fc52fb5af7e9_16 (actual : Nat) : check_fc52fb5af7e9_16 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_fc52fb5af7e9_16 5, check_fc52fb5af7e9_16 6, check_fc52fb5af7e9_16 7) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
