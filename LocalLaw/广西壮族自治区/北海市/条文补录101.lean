import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文
第十三条　开办农贸市场、入场经营应当向市场监督管理部门或者行政审批部门申请登记注册，取得营业执照。
农贸市场因迁移、合并、分立、扩建、转让、负责人变更等原因变更营业执照登记注册事项的，应当依法办理变更登记。
农贸市场确需终止经营的，市场开办者应当提前三个月书面告知市场监督管理部门和经营者，并进行公示。
提前量 · 「提前三个月」
-/
def check_1ceda34ac6d6_13 := leadDifference 3
theorem rule_1ceda34ac6d6_13 (actual : Nat) : check_1ceda34ac6d6_13 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_1ceda34ac6d6_13 2, check_1ceda34ac6d6_13 3, check_1ceda34ac6d6_13 4) = (-1, 0, 1) := by decide

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文
第二十条　经营者应当依法经营、文明经营，服从市场开办者的管理，爱护农贸市场设备设施，履行合同义务并遵守下列规定：
（一）在营业场所的显著位置悬挂营业执照和其他许可证照。销售少量自产自销食用农产品的农民除外；
（二）在划定的区域内经营，不得超出摊位堆放，保持摊位周边环境卫生，不得乱泼乱倒，乱扔垃圾；
（三）遵守食品安全法律、法规的规定，不得销售不符合食品安全管理规定的农产品及非法添加、残留超标的水产品，从事熟食行业应当配置相应的设施，达到防尘、防蝇、防鼠、防虫效果；
（四）如实记录食用农产品名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证。记录和凭证保存期限不得少于六个月；
（五）不得销售法律、法规禁止交易的野生动物及其制品；
（六）明码标价经营，不得销售假冒伪劣产品、虚假宣传、使用不合格的计量器具或者使用计量器具作弊；
（七）法律、法规规定的其他义务。
数量下限 · 「不得少于六个月」
-/
def check_1ceda34ac6d6_20 := floorMet 6
theorem rule_1ceda34ac6d6_20 (actual : Nat) : check_1ceda34ac6d6_20 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_1ceda34ac6d6_20 5, check_1ceda34ac6d6_20 6, check_1ceda34ac6d6_20 7) = (false, true, true) := by decide

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文
第十一条　城市绿地系统规划应当根据本市滨海城市的特点，充分发掘本市人文元素和历史文脉，合理安排同城市人口和面积相适应的城市绿地面积。城市建成区绿化覆盖率不低于百分之四十，绿地率不低于百分之三十五，人均公园绿地面积不低于十二平方米。
工程建设项目应当按照下列绿地率标准安排附属绿化用地：
（一）居住类工程建设项目不低于百分之三十；
（二）交通枢纽、商业中心类工程建设项目不低于百分之二十；
（三）机关、事业单位、中小学校、医院、部队、公共文化设施等工程建设项目不低于百分之三十五；
（四）高等院校、中职学校、星级宾馆、疗养院类工程建设项目不低于百分之四十；
（五）其他类工程建设项目由市人民政府按照不低于国家、自治区有关标准确定具体比例。
改建、扩建工程建设项目不得降低原配套城市绿地标准。
法律、法规对工程建设项目的绿地率标准另有规定的，从其规定。
比例下限 · 「不低于百分之二十」
-/
def check_5beb8b9688e2_11 := fractionMin 20 100
theorem rule_5beb8b9688e2_11 (total part : Nat) :
    check_5beb8b9688e2_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_5beb8b9688e2_11 100 19, check_5beb8b9688e2_11 100 20, check_5beb8b9688e2_11 100 21, check_5beb8b9688e2_11 0 0, check_5beb8b9688e2_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文
第四十六条　违反本条例第三十六条第一款规定，运输新增燃油机动车上岛的，由涠洲岛保护管理机构责令限期改正，逾期不改正的，由涠洲岛保护管理机构对承运者没收运费，并处运费一倍以上三倍以下的罚款；对驾驶禁止在岛上行驶的燃油机动车的，由公安机关交通管理部门对驾驶人处二百元罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_f3bf2095b7ad_46 := scaledBand 1 3
theorem rule_f3bf2095b7ad_46 (base paid : Nat) :
    check_f3bf2095b7ad_46 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_f3bf2095b7ad_46 101 100, check_f3bf2095b7ad_46 101 101, check_f3bf2095b7ad_46 101 303, check_f3bf2095b7ad_46 101 304, check_f3bf2095b7ad_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文
第三十一条　法规草案修改稿经各代表团审议，由监察和司法法律委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_321b9ca12ad7_31 := moreThanHalf
theorem rule_321b9ca12ad7_31 (total yes : Nat) :
    check_321b9ca12ad7_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_321b9ca12ad7_31 6 3, check_321b9ca12ad7_31 6 4, check_321b9ca12ad7_31 5 3, check_321b9ca12ad7_31 5 6, check_321b9ca12ad7_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文
第三十八条　法规草案修改稿经常务委员会会议审议，由监察和司法法律委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_321b9ca12ad7_38 := moreThanHalf
theorem rule_321b9ca12ad7_38 (total yes : Nat) :
    check_321b9ca12ad7_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_321b9ca12ad7_38 6 3, check_321b9ca12ad7_38 6 4, check_321b9ca12ad7_38 5 3, check_321b9ca12ad7_38 5 6, check_321b9ca12ad7_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文
第十四条　在重点历史文化街区核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。在重点历史文化街区核心保护范围内，新建、扩建必要的基础设施和公共服务设施的，市、县人民政府城乡规划主管部门核发建设工程规划许可证、乡村建设规划许可证前，应当征求同级文物主管部门的意见。
审批前款规定的建设活动，审批机关应当组织专家论证，并将审批事项予以公示，征求公众意见，告知利害关系人有要求举行听证的权利。公示时间不得少于20日，利害关系人要求听证的，应当在公示期间提出，审批机关应当在公示期满后及时举行听证。
数量下限 · 「不得少于20日」
-/
def check_8ac48433caf4_14 := floorMet 20
theorem rule_8ac48433caf4_14 (actual : Nat) : check_8ac48433caf4_14 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_8ac48433caf4_14 19, check_8ac48433caf4_14 20, check_8ac48433caf4_14 21) = (false, true, true) := by decide

end LocalLaw.Supplement
