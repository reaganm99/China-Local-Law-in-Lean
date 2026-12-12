import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文
第十九条　违反本条例第七条第二款规定,附属绿化用地面积未达到《辽宁省城镇绿化条例》规定标准的，由自然资源主管部门责令限期改正；逾期未改正的，对建设单位按照所缺绿地面积处以所在区域当年基准地价一倍以上两倍以下罚款。
倍数罚款 · 「一倍以上两倍以下罚款」
-/
def check_31bcd5be220a_19 := scaledBand 1 2
theorem rule_31bcd5be220a_19 (base paid : Nat) :
    check_31bcd5be220a_19 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_31bcd5be220a_19 101 100, check_31bcd5be220a_19 101 101, check_31bcd5be220a_19 101 202, check_31bcd5be220a_19 101 203, check_31bcd5be220a_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文
第十三条　公墓运营单位一次性收取公墓管理维护费用周期不超过二十年。在缴费期限届满前六个月内，公墓运营单位应当以事后可查证的方式书面告知用户，用户需要保留墓位的，应当办理续用手续。逾期三个月不办理，且没有合同约定的，由公墓运营单位按无主墓穴处理。
经营性公墓的运营单位提取的公墓管理维护费用，应当单立账户，专项用于墓位和骨灰存放格位的日常维修与保养，不得挪作他用。公墓管理维护费用提取、使用和管理的具体办法，由市民政部门制定。
数量上限 · 「不超过二十年」
-/
def check_dad7e0fe9aa0_13 := ceilingMet 20
theorem rule_dad7e0fe9aa0_13 (actual : Nat) : check_dad7e0fe9aa0_13 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_dad7e0fe9aa0_13 19, check_dad7e0fe9aa0_13 20, check_dad7e0fe9aa0_13 21) = (true, true, false) := by decide

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文
第二十条　禁止制造、销售封建迷信殡葬用品和超标棺木。
禁止在下列区域设置殡葬设备、无照经营丧葬用品:
（一）城市主干道两侧；
（二）居民住宅小区；
（三）火车站、客运站、码头等交通枢纽；
（四）风景名胜区、公园、城市景观设施和旅游景点；
（五）法律、法规规定的其他场所。
违反第一款规定，由民政部门会同市场监管部门予以没收，可以并处制造、销售金额一倍以上三倍以下罚款。
违反第二款规定，由民政部门会同市场监管部门按照有关法律、法规予以处罚。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_dad7e0fe9aa0_20 := scaledBand 1 3
theorem rule_dad7e0fe9aa0_20 (base paid : Nat) :
    check_dad7e0fe9aa0_20 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_dad7e0fe9aa0_20 101 100, check_dad7e0fe9aa0_20 101 101, check_dad7e0fe9aa0_20 101 303, check_dad7e0fe9aa0_20 101 304, check_dad7e0fe9aa0_20 0 0) =
    (false, true, true, false, false) := by decide

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文
第三十二条　违反本条例规定，有下列行为之一的，由市、县（区）气象主管机构责令改正，给予警告，可以处5万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）擅自向社会发布灾害性天气警报、气象灾害预警信号的；
（二）广播、电视、报纸、电信等媒体未按照要求播发、刊登灾害性天气警报和气象灾害预警信号的；
（三）传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的。
罚款上限 · 「5万元以下的罚款」
-/
def check_5f91d40d7d95_32 := ceilingMet 5000000
theorem rule_5f91d40d7d95_32 (actual : Nat) : check_5f91d40d7d95_32 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_5f91d40d7d95_32 4999999, check_5f91d40d7d95_32 5000000, check_5f91d40d7d95_32 5000001) = (true, true, false) := by decide

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文
第二条　本条例适用于本市行政区域内的湿地规划、保护、利用和管理等相关活动。
本条例所称湿地是指常年或者季节性积水地带、水域和低潮时水深不超过六米的海域，包括沼泽湿地、湖泊湿地、河流湿地、滨海湿地等自然湿地，以及重点保护野生动物栖息地或者重点保护野生植物的原生地等人工湿地。
本条例所称湿地资源是指湿地及依附湿地栖息、繁衍、生存的野生生物资源。
数量上限 · 「不超过六米」
-/
def check_5cacc39e9402_2 := ceilingMet 6
theorem rule_5cacc39e9402_2 (actual : Nat) : check_5cacc39e9402_2 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_5cacc39e9402_2 5, check_5cacc39e9402_2 6, check_5cacc39e9402_2 7) = (true, true, false) := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第十三条　物业管理委员会由街道办事处（镇人民政府）组织成立，由业主以及街道办事处（镇人民政府）、公安派出所、居(村)民委员会、建设单位等派员组成。
物业管理委员会人数应当为九至十三人的单数，其中业主成员不少于百分之五十，由街道办事处（镇人民政府）在业主中推荐产生。
物业管理委员会成员名单应当在物业管理区域内显著位置进行不少于七日的公示。
数量下限 · 「不少于七日」
-/
def check_7ec2117abf3f_13 := floorMet 7
theorem rule_7ec2117abf3f_13 (actual : Nat) : check_7ec2117abf3f_13 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_7ec2117abf3f_13 6, check_7ec2117abf3f_13 7, check_7ec2117abf3f_13 8) = (false, true, true) := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第三十一条　物业保修期满后，发生下列危及安全情形之一，需要立即使用住宅专项维修资金的，由业主委员会或者居（村）民委员会、相关业主提出应急处置方案；或者由物业服务企业提出建议，经业主委员会或者居（村）民委员会、相关业主同意，报送市、区（县）住房和城乡建设行政主管部门于三个工作日内审核同意后使用：
（一）屋面、外墙体防水损坏造成渗漏的；
（二）电梯故障危及人身安全的；
（三）消防、监控设施损坏的；
（四）公共护（围）栏破损严重，危及人身、财产安全的；
（五）楼体外立面（含屋檐、阳台）有空鼓、开裂、脱落危险的；
（六）共用排水设施因坍塌、堵塞、爆裂等造成功能障碍，危及人身、财产安全的；
（七）其他危及房屋安全的情形。
应急维修费用应当从相关业主的住宅专项维修资金分户账中按照专有部分面积分摊列支，使用情况在物业管理区域内显著位置向相关业主进行不少于七日的公示；涉及已售公有住房的，从公有住房住宅专项维修资金中列支。
数量下限 · 「不少于七日」
-/
def check_7ec2117abf3f_31 := floorMet 7
theorem rule_7ec2117abf3f_31 (actual : Nat) : check_7ec2117abf3f_31 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_7ec2117abf3f_31 6, check_7ec2117abf3f_31 7, check_7ec2117abf3f_31 8) = (false, true, true) := by decide

end LocalLaw.Supplement
