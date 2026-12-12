import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文
第十一条　山体保护专项规划按照以下程序编制和审批：
（一）在山体保护专项规划编制过程中，市自然资源和规划主管部门应当依法将规划草案向社会公示，并采取论证会、听证会或者其他方式征求专家和公众的意见，公示的时间不得少于三十日；
（二）山体保护专项规划经市规划委员会审议后，报市人民政府审批；
（三）经市人民政府审批通过的山体保护专项规划，报市人民代表大会常务委员会备案后，由市人民政府向社会公布并组织实施。
数量下限 · 「不得少于三十日」
-/
def check_a770aac2e55d_11 := floorMet 30
theorem rule_a770aac2e55d_11 (actual : Nat) : check_a770aac2e55d_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a770aac2e55d_11 29, check_a770aac2e55d_11 30, check_a770aac2e55d_11 31) = (false, true, true) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文
第三十二条　起草地方性法规草案应当加强调查研究，广泛听取有关机关、组织、市人民代表大会代表和社会公众的意见。
向社会征求意见的时间不少于三十日，并应当全文公布地方性法规草案文本。
对地方性法规起草过程中的重大分歧意见，提案人应当做好协调工作。
数量下限 · 「不少于三十日」
-/
def check_463c8cd5aa99_32 := floorMet 30
theorem rule_463c8cd5aa99_32 (actual : Nat) : check_463c8cd5aa99_32 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_463c8cd5aa99_32 29, check_463c8cd5aa99_32 30, check_463c8cd5aa99_32 31) = (false, true, true) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文
第四十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出修改情况说明和地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_463c8cd5aa99_45 := moreThanHalf
theorem rule_463c8cd5aa99_45 (total yes : Nat) :
    check_463c8cd5aa99_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_463c8cd5aa99_45 6 3, check_463c8cd5aa99_45 6 4, check_463c8cd5aa99_45 5 3, check_463c8cd5aa99_45 5 6, check_463c8cd5aa99_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文
第六十五条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出修改情况的说明和地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_463c8cd5aa99_65 := moreThanHalf
theorem rule_463c8cd5aa99_65 (total yes : Nat) :
    check_463c8cd5aa99_65 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_463c8cd5aa99_65 6 3, check_463c8cd5aa99_65 6 4, check_463c8cd5aa99_65 5 3, check_463c8cd5aa99_65 5 6, check_463c8cd5aa99_65 0 0) =
    (false, true, true, false, false) := by decide

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文
第十五条　规划建设的农贸市场，不得擅自终止经营。确需终止的，农贸市场开办者应当提前三个月向县（区）人民政府商务部门提交书面报告，同时通知场内经营者，并向社会公布。县级人民政府商务部门应当将农贸市场终止经营的情况向同级人民政府市场监管部门通报。
农贸市场终止经营的，县（区）人民政府应当依法做好农贸市场承接经营的相关工作。
提前量 · 「提前三个月」
-/
def check_7783ed141a44_15 := leadDifference 3
theorem rule_7783ed141a44_15 (actual : Nat) : check_7783ed141a44_15 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_7783ed141a44_15 2, check_7783ed141a44_15 3, check_7783ed141a44_15 4) = (-1, 0, 1) := by decide

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文
第二十二条　场内经营者应当履行下列责任：
（一）场内经营者的营业执照和相关许可信息，应当在商位显著位置或者市场开办者指定位置公示；
（二）使用合格计量器具，并按照规定明码标价；
（三）如实记录食用农产品的名称、数量、进货日期以及供货者名称、地址、联系方式等信息，并保存相关凭证，记录和凭证保存期限不得少于六个月；
（四）销售应当检疫、检验的食用农产品，应当在摊位明显位置公示检疫、检验合格证明；
（五）销售物品陈列整齐有序，不得有违规占道经营以及其他有碍市容市貌和环境卫生等行为；
（六）自觉遵守消防安全规定，按照消防安全要求使用电器产品和燃气用具，不得堵塞消防通道；
（七）不得使用或者提供不符合国家标准的塑料购物袋；
（八）接触直接入口食品、熟食品的，应当持有效健康证明，保持个人卫生，佩戴口罩，遵守食品安全操作规范；
（九）法律、法规规定的其他责任。
数量下限 · 「不得少于六个月」
-/
def check_7783ed141a44_22 := floorMet 6
theorem rule_7783ed141a44_22 (actual : Nat) : check_7783ed141a44_22 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_7783ed141a44_22 5, check_7783ed141a44_22 6, check_7783ed141a44_22 7) = (false, true, true) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第三十一条　物业服务人应当在物业服务区域显著位置如实公示、及时更新下列信息，并向业主大会、业主委员会书面报告：
（一）物业服务人营业执照（执业证照）、项目负责人以及从业人员基本情况、联系方式、服务投诉电话；
（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式和合同履行情况等；
（三）电梯、消防等专项设施设备的日常维修保养单位名称、资质、联系方式、应急处置方案及安全运行情况等；
（四）供水二次加压调节水箱清洗记录及水箱水质检测报告；
（五）房屋装饰装修及使用过程中应当注意的安全事项；
（六）实施酬金制收费的，公布物业服务合同履行及物业服务项目收支情况、物业服务项目收支预算；
（七）建筑物及其附属设施的维修资金使用情况、共有部分和共用设施设备经营的收支情况；
（八）物业服务用房使用情况；
（九）法律法规规定和合同约定其他应该公示的信息。
前款第一项至第四项应当在本物业服务区域内显著位置持续公示；其他事项，应当每半年至少公示一次，公示期不少于三十日。
业主对公示内容提出异议的，物业服务人应当及时答复。
数量下限 · 「不少于三十日」
-/
def check_8a1feecfd901_31 := floorMet 30
theorem rule_8a1feecfd901_31 (actual : Nat) : check_8a1feecfd901_31 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8a1feecfd901_31 29, check_8a1feecfd901_31 30, check_8a1feecfd901_31 31) = (false, true, true) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第三十二条　已竣工验收但尚未出售或者未交付给买受人的物业，物业费由建设单位承担；建设单位与业主按照约定交付方式已交付物业的，物业费按照约定承担；已交付业主的物业未达到该物业买卖合同约定的交付条件，整改期间的物业费由建设单位承担；已按照约定书面通知交房，业主无正当理由拖延接房的，物业费按照约定承担。
物业费应当按照物业服务合同的约定支付。预收物业费的，不得超过十二个月且不得超过合同有效期的剩余期限。不定期物业服务合同，不得预收物业费。
数量上限 · 「不得超过十二个月」
-/
def check_8a1feecfd901_32 := ceilingMet 12
theorem rule_8a1feecfd901_32 (actual : Nat) : check_8a1feecfd901_32 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_8a1feecfd901_32 11, check_8a1feecfd901_32 12, check_8a1feecfd901_32 13) = (true, true, false) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第四十三条　有下列情形之一的，业主委员会或者业主大会可以委托专业机构对共有部分经营收益与开支、业主委员会工作经费等收支情况进行审计：
（一）经专有部分面积占物业建筑物总面积百分之二十以上或者占总人数百分之二十以上的业主提议的；
（二）业主委员会任期届满的；
（三）业主委员会主任在任期内离职的；
（四）街道办事处（乡镇人民政府）根据监督情况或者居（村）民委员会的提议认为需要审计的；
（五）管理规约、业主大会议事规则约定的其他情形。
保管财务账簿、原始凭证、会计资料的个人或者单位应当依法配合审计。
审计结果应当向全体业主公示，公示期不少于三十日，审计费用可以在共有收入中列支或者由全体业主承担。
数量下限 · 「不少于三十日」
-/
def check_8a1feecfd901_43 := floorMet 30
theorem rule_8a1feecfd901_43 (actual : Nat) : check_8a1feecfd901_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8a1feecfd901_43 29, check_8a1feecfd901_43 30, check_8a1feecfd901_43 31) = (false, true, true) := by decide

end LocalLaw.Supplement
