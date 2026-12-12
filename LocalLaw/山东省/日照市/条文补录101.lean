import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文
第五十一条　违反本条例第四十二条第二款规定，旅游经营者不标明价格的，不按照规定的内容和方式明码标价的，在标价之外加价出售商品或者收取未标明的费用的，由市场监督管理部门责令改正，没收违法所得，可以并处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_6d8022041311_51 := ceilingMet 500000
theorem rule_6d8022041311_51 (actual : Nat) : check_6d8022041311_51 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_6d8022041311_51 499999, check_6d8022041311_51 500000, check_6d8022041311_51 500001) = (true, true, false) := by decide

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文
第二十二条　公共体育设施应当免费或者低收费向公众开放，其所属户外健身步道、健身广场、健身路径等应当免费开放，开放时间应当与当地公众的工作时间、学习时间适当错开。
公共体育设施因维修、保养、训练、赛事等原因，不能向社会开放或需调整开放时间，应当提前七日向社会公告，涉及天气、安全等紧急情况的除外。
市、县（区）人民政府体育主管部门应当每年对公共体育设施免费开放、开放时间、举办体育活动数量、服务人次、开放服务对象满意度等情况进行评估。
鼓励国家机关、企事业单位和其他组织将其所属的体育设施向公众开放，实现资源共享。
提前量 · 「提前七日」
-/
def check_786d8fad970a_22 := leadDifference 7
theorem rule_786d8fad970a_22 (actual : Nat) : check_786d8fad970a_22 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_786d8fad970a_22 6, check_786d8fad970a_22 7, check_786d8fad970a_22 8) = (-1, 0, 1) := by decide

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文
第四十四条　违反本条例规定，在公园内游商兜售，发放商业广告传单、宣传品的，由综合行政执法部门责令改正，拒不改正的，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_d3134a3c0314_44 := ceilingMet 20000
theorem rule_d3134a3c0314_44 (actual : Nat) : check_d3134a3c0314_44 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_d3134a3c0314_44 19999, check_d3134a3c0314_44 20000, check_d3134a3c0314_44 20001) = (true, true, false) := by decide

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文
第四十六条　违反本条例规定，有下列行为之一的，由综合行政执法部门给予警告，责令改正；拒不改正的，处二百元以下罚款:
（一）在非开放时间进园，在非指定区域游泳、垂钓、宿营的；
（二）未经公园管理单位允许，放生动物或者种植植物的。
罚款上限 · 「二百元以下罚款」
-/
def check_d3134a3c0314_46 := ceilingMet 20000
theorem rule_d3134a3c0314_46 (actual : Nat) : check_d3134a3c0314_46 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_d3134a3c0314_46 19999, check_d3134a3c0314_46 20000, check_d3134a3c0314_46 20001) = (true, true, false) := by decide

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文
第十九条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_7c2358d84109_19 := moreThanHalf
theorem rule_7c2358d84109_19 (total yes : Nat) :
    check_7c2358d84109_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7c2358d84109_19 6 3, check_7c2358d84109_19 6 4, check_7c2358d84109_19 5 3, check_7c2358d84109_19 5 6, check_7c2358d84109_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文
第三十七条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_7c2358d84109_37 := moreThanHalf
theorem rule_7c2358d84109_37 (total yes : Nat) :
    check_7c2358d84109_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7c2358d84109_37 6 3, check_7c2358d84109_37 6 4, check_7c2358d84109_37 5 3, check_7c2358d84109_37 5 6, check_7c2358d84109_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文
第四十六条　地方性法规解释草案由常务委员会全体组成人员过半数通过，报请省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_7c2358d84109_46 := moreThanHalf
theorem rule_7c2358d84109_46 (total yes : Nat) :
    check_7c2358d84109_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7c2358d84109_46 6 3, check_7c2358d84109_46 6 4, check_7c2358d84109_46 5 3, check_7c2358d84109_46 5 6, check_7c2358d84109_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文
第二十条　排放大气污染物的企业事业单位和其他生产经营者，应当配套建设大气污染物防治设施，并保持大气污染物防治设施的正常使用。
工业企业大气污染物防治设施拆除、闲置或者因检修暂停使用的，应当提前五个工作日书面报告当地生态环境部门。
工业企业大气污染物防治设施因突发故障不能正常使用的，应当立即抢修，采取应急措施确保排放达标。
提前量 · 「提前五个工作日」
-/
def check_0246cfbb068a_20 := leadDifference 5
theorem rule_0246cfbb068a_20 (actual : Nat) : check_0246cfbb068a_20 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_0246cfbb068a_20 4, check_0246cfbb068a_20 5, check_0246cfbb068a_20 6) = (-1, 0, 1) := by decide

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文
第三十一条　在住宅小区内擅自占用业主共用的道路、场地停放机动车、设置地锁等，妨碍其他车辆、行人通行的，由物业主管部门责令改正；拒不改正的，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_bae0ef3174bd_31 := ceilingMet 20000
theorem rule_bae0ef3174bd_31 (actual : Nat) : check_bae0ef3174bd_31 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_bae0ef3174bd_31 19999, check_bae0ef3174bd_31 20000, check_bae0ef3174bd_31 20001) = (true, true, false) := by decide

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文
第三十三条　在城市道路及两侧、公园等公共场所抛撒冥纸，焚烧冥纸、逝者遗物和其他丧葬祭奠物品的，由综合行政执法部门责令停止违法行为，恢复原状；拒不改正的，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_bae0ef3174bd_33 := ceilingMet 20000
theorem rule_bae0ef3174bd_33 (actual : Nat) : check_bae0ef3174bd_33 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_bae0ef3174bd_33 19999, check_bae0ef3174bd_33 20000, check_bae0ef3174bd_33 20001) = (true, true, false) := by decide

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文
第三十九条　违反本条例规定，攀爬、踩踏、刻划、涂污、损坏不可移动文物情节轻微的，或者损毁、擅自移动文物保护单位保护标志和保护界桩，未造成严重后果的，由公安机关或者文物所在单位责令恢复原状，给予警告，可以并处二百元以下罚款；造成严重后果的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚；造成损失的，依法赔偿损失。
罚款上限 · 「二百元以下罚款」
-/
def check_02008b6a3c1d_39 := ceilingMet 20000
theorem rule_02008b6a3c1d_39 (actual : Nat) : check_02008b6a3c1d_39 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_02008b6a3c1d_39 19999, check_02008b6a3c1d_39 20000, check_02008b6a3c1d_39 20001) = (true, true, false) := by decide

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文
第十五条　市、县（区）人民政府农业农村主管部门应当加强对茶树种植过程中农药、肥料等农业投入品使用的管理和指导，推广使用有机肥，保障茶叶质量安全。
鼓励开展测土配方施肥，增施土杂肥、饼肥以及生物有机肥等，提高土壤有机质，提升茶叶品质。
茶叶生产经营者在生产管理过程中应当建立农药、肥料等农业投入品使用记录制度，如实记录茶园使用农药、肥料的名称、来源、用法、对象、使用日期和停用日期等信息。记录的保存期限不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_c8919a5c769c_15 := floorMet 2
theorem rule_c8919a5c769c_15 (actual : Nat) : check_c8919a5c769c_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c8919a5c769c_15 1, check_c8919a5c769c_15 2, check_c8919a5c769c_15 3) = (false, true, true) := by decide

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文
第二十七条　日照绿茶防伪溯源专用标识使用人应当按照规定规范使用日照绿茶防伪溯源专用标识，不得转让、赠与、借用日照绿茶防伪溯源专用标识，不得故意遮挡、污损日照绿茶防伪溯源专用标识。
日照绿茶防伪溯源专用标识使用人应当建立日照绿茶交易和日照绿茶防伪溯源专用标识使用台账。台账的保存期限不少于六个月。
数量下限 · 「不少于六个月」
-/
def check_c8919a5c769c_27 := floorMet 6
theorem rule_c8919a5c769c_27 (actual : Nat) : check_c8919a5c769c_27 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_c8919a5c769c_27 5, check_c8919a5c769c_27 6, check_c8919a5c769c_27 7) = (false, true, true) := by decide

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文
第四十四条　违反本条例第十五条规定，在港口水域内从事养殖、种植、捕捞等影响海上交通安全的作业或者活动的，由海事管理机构责令限期改正；逾期不改正的，强制拆除养殖、种植、捕捞设施，拆除费用由违法行为人承担；可以处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_7d936bc43c44_44 := ceilingMet 1000000
theorem rule_7d936bc43c44_44 (actual : Nat) : check_7d936bc43c44_44 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_7d936bc43c44_44 999999, check_7d936bc43c44_44 1000000, check_7d936bc43c44_44 1000001) = (true, true, false) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第十七条　新建住宅物业交付使用十五日前，建设单位应当按照前期物业服务合同约定与物业服务人完成物业共用部位、共用设施设备的承接查验。物业与竣工验收资料不符的，由建设单位负责整修。
建设单位应当在县（区）人民政府物业主管部门、乡镇人民政府、街道办事处的监督下，按照规定向物业服务人移交物业服务用房和下列资料：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图以及分户验收等竣工验收资料；
（二）设施设备的安装、使用和维护保养等技术资料；
（三）电梯等特种设备和消防设施的设计、制造、安装合格证、质量证明书、监督检验报告等安全技术档案；
（四）物业质量保修文件和物业使用说明文件；
（五）业主名册；
（六）物业服务必需的其他资料。
未能全部移交前款所列资料的，建设单位应当列出未移交资料的详细清单，并书面承诺补交的具体期限，最长不超过十日。
数量上限 · 「不超过十日」
-/
def check_72c390d7a7aa_17 := ceilingMet 10
theorem rule_72c390d7a7aa_17 (actual : Nat) : check_72c390d7a7aa_17 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_72c390d7a7aa_17 9, check_72c390d7a7aa_17 10, check_72c390d7a7aa_17 11) = (true, true, false) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第三十一条　业主委员会由业主大会依法选举产生，履行业主大会赋予的职责，执行业主大会决定的事项，接受业主监督。
业主委员会应当由五人以上的单数组成，委员只能由业主担任，每届任期不超过五年，可以连选连任。
业主委员会的活动经费以及委员报酬，从业主共有部分的收益中提取，或者由全体业主承担，具体办法与标准由业主大会决定。
数量上限 · 「不超过五年」
-/
def check_72c390d7a7aa_31 := ceilingMet 5
theorem rule_72c390d7a7aa_31 (actual : Nat) : check_72c390d7a7aa_31 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_72c390d7a7aa_31 4, check_72c390d7a7aa_31 5, check_72c390d7a7aa_31 6) = (true, true, false) := by decide

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文
第四十条　物业管理委员会由乡镇人民政府、街道办事处组织成立，由业主代表以及乡镇人民政府或者街道办事处、村民委员会或者居民委员会、建设单位等派员组成。建设单位不参加的，不影响物业管理委员会的成立。
物业管理委员会由七人以上的单数组成。其中，业主成员不少于百分之五十，由乡镇人民政府、街道办事处在业主中推荐产生。
物业管理委员会成员名单应当在物业服务区域内显著位置公告。
比例下限 · 「不少于百分之五十」
-/
def check_72c390d7a7aa_40 := fractionMin 50 100
theorem rule_72c390d7a7aa_40 (total part : Nat) :
    check_72c390d7a7aa_40 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_72c390d7a7aa_40 100 49, check_72c390d7a7aa_40 100 50, check_72c390d7a7aa_40 100 51, check_72c390d7a7aa_40 0 0, check_72c390d7a7aa_40 100 101) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
