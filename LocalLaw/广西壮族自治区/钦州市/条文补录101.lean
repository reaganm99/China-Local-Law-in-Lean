import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文
第九条　编制城市绿地系统规划，应当合理安排同城市人口和面积相适应的绿地面积。城市建成区绿化覆盖率不低于百分之四十，绿地率不低于百分之三十五，人均公园绿地面积不低于十二平方米。
比例下限 · 「不低于百分之四十」
-/
def check_e36e2f459f74_9 := fractionMin 40 100
theorem rule_e36e2f459f74_9 (total part : Nat) :
    check_e36e2f459f74_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_e36e2f459f74_9 100 39, check_e36e2f459f74_9 100 40, check_e36e2f459f74_9 100 41, check_e36e2f459f74_9 0 0, check_e36e2f459f74_9 100 101) =
    (false, true, true, false, false) := by decide

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文
第十二条　传统村落保护发展规划报送审批前，编制单位应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
传统村落保护发展规划报送审批前，应当由市自然资源部门会同市住房城乡建设、文化广电体育旅游和财政等部门组织专家进行技术审查。
编制单位应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况以及理由。
数量下限 · 「不得少于三十日」
-/
def check_7e4f1afb9755_12 := floorMet 30
theorem rule_7e4f1afb9755_12 (actual : Nat) : check_7e4f1afb9755_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_7e4f1afb9755_12 29, check_7e4f1afb9755_12 30, check_7e4f1afb9755_12 31) = (false, true, true) := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文
第二十四条　公安机关交通管理部门负责道路车行道车辆停车泊位的设置和管理。
城市管理部门负责道路人行道车辆停车泊位的设置和管理。
设置道路停车泊位的方案草案应当在网络、电视、广播、报纸等媒体平台公示，征求公众的意见。公示期不得少于五个工作日。必要时依法组织听证。
其他任何单位和个人不得设置、撤除、占用停车泊位或者设置地桩、地锁等停车障碍。
数量下限 · 「不得少于五个工作日」
-/
def check_4110ab6fce75_24 := floorMet 5
theorem rule_4110ab6fce75_24 (actual : Nat) : check_4110ab6fce75_24 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_4110ab6fce75_24 4, check_4110ab6fce75_24 5, check_4110ab6fce75_24 6) = (false, true, true) := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文
第二十九条　车辆停放者在道路停车泊位停放车辆应当遵守下列规定：
（一）在泊位标线内按照停车标示方向停放车辆；
（二）按照规定的停车时段、停车种类停放车辆；
（三）按照规定支付道路停车泊位停车费；
（四）不得损坏道路停车泊位设施、设备等；
（五）不得停放装载有易燃、易爆、有毒、有害等危险物品或者其他违禁物品的车辆；
（六）法律、法规规定的其他事项。
在免费道路车行道停车泊位上，车辆持续停放时间不得超过四十八小时。
数量上限 · 「不得超过四十八小时」
-/
def check_4110ab6fce75_29 := ceilingMet 48
theorem rule_4110ab6fce75_29 (actual : Nat) : check_4110ab6fce75_29 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_4110ab6fce75_29 47, check_4110ab6fce75_29 48, check_4110ab6fce75_29 49) = (true, true, false) := by decide

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文
第二十一条　经营者应当依法经营、文明经营，服从开办者的管理，爱护农贸市场设备设施，并遵守下列规定：
（一）在营业场所的显著位置公示营业执照以及相关许可证件或者张挂食品摊贩备案凭证，销售自产自销食用农产品的经营者除外；
（二）如实记录食品名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证。记录和凭证保存期限不得少于六个月；
（三）遵守食品安全法律、法规的规定，不得销售不符合食品安全标准的农产品，按照保证质量安全的要求贮存食用农产品，并配备与之相适应的贮存设施；
（四）销售直接入口食品、熟食制品的，应当规范使用防尘、防蝇、防鼠、防虫等设施设备，穿戴符合有关规定的工作衣、帽、手套、口罩，并持有有效健康证明；
（五）从事动物、动物产品经营或者提供宰杀加工服务的，应当符合动物疫病防控以及环境保护的相关要求；
（六）使用经检定合格的计量器具，不得破坏其准确度或者利用计量器具作弊；
（七）在划定的区域内经营，不得占道经营、扩摊经营、流动经营；
（八）保持摊位周边环境整洁、干净、卫生，不得乱泼乱倒，乱扔垃圾；
（九）及时清理摊位内的积水、废弃物和易引发病媒生物孳生的其他污染物；
（十）遵守消防安全管理规定，落实消防安全自查自改责任；
（十一）实行明码标价、诚信经营，不得有价格欺诈、囤积居奇、缺斤少两、以假充真、以次充好等行为；
（十二）法律、法规规定的其他义务。
数量下限 · 「不得少于六个月」
-/
def check_9e8259f8f749_21 := floorMet 6
theorem rule_9e8259f8f749_21 (actual : Nat) : check_9e8259f8f749_21 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_9e8259f8f749_21 5, check_9e8259f8f749_21 6, check_9e8259f8f749_21 7) = (false, true, true) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文
第三十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_43791976b6d3_31 := moreThanHalf
theorem rule_43791976b6d3_31 (total yes : Nat) :
    check_43791976b6d3_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_43791976b6d3_31 6 3, check_43791976b6d3_31 6 4, check_43791976b6d3_31 5 3, check_43791976b6d3_31 5 6, check_43791976b6d3_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文
第三十七条　法规草案修改稿经三次常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，法制委员会向全体会议作法规草案修改稿修改情况的说明。
过半数 · 「过半数」
-/
def check_43791976b6d3_37 := moreThanHalf
theorem rule_43791976b6d3_37 (total yes : Nat) :
    check_43791976b6d3_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_43791976b6d3_37 6 3, check_43791976b6d3_37 6 4, check_43791976b6d3_37 5 3, check_43791976b6d3_37 5 6, check_43791976b6d3_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文
第五十八条　地方性法规解释草案表决稿，由主任会议决定提请常务委员会全体会议表决，常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_43791976b6d3_58 := moreThanHalf
theorem rule_43791976b6d3_58 (total yes : Nat) :
    check_43791976b6d3_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_43791976b6d3_58 6 3, check_43791976b6d3_58 6 4, check_43791976b6d3_58 5 3, check_43791976b6d3_58 5 6, check_43791976b6d3_58 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
