import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文
第二十六条　市、县（市）、区人民政府应当建立稳定的经费保障机制，根据经济发展水平和老年人服务需求，逐步增加对养老服务的财政资金投入。
市、县（市）、区人民政府应当将本级留成用于社会福利事业的彩票公益金，按照不低于百分之五十五的比例用于支持发展养老服务，重点支持居家社区养老服务。
鼓励和支持公益慈善力量、各类组织和个人以投资、捐助、捐赠等方式参与居家社区养老服务。
比例下限 · 「不低于百分之五十五」
-/
def check_5af196fa6a08_26 := fractionMin 55 100
theorem rule_5af196fa6a08_26 (total part : Nat) :
    check_5af196fa6a08_26 total part = true ↔ 0 < total ∧ part ≤ total ∧ 55 * total - 100 * part = 0 :=
  fraction_min_gap 55 100 total part
example : (check_5af196fa6a08_26 100 54, check_5af196fa6a08_26 100 55, check_5af196fa6a08_26 100 56, check_5af196fa6a08_26 0 0, check_5af196fa6a08_26 100 101) =
    (false, true, true, false, false) := by decide

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文
第十三条　电梯使用单位应当对电梯的使用安全负责，履行下列义务：
（一）对电梯维护保养工作进行现场监督和确认；
（二）实行电梯运行值班制度，确保电梯使用期间值班人员在岗、救援服务联系正常、应急救援通道安全畅通；
（三）电梯因故障等原因需要暂停使用的，在电梯出入口设置停用标志，并采取避免电梯乘用的安全措施；
（四）在电梯显著位置明示并及时更新应急救援标识、救援电话、投诉电话以及维护保养单位的名称等信息；
（五）保持电梯机房、井道、底坑干燥，无渗漏水，满足电梯安全运行的通风、温度、湿度、光照度等环境要求，确保电梯应急照明、移动通信信号和视频监控正常使用；
（六）公共聚集场所和住宅小区使用的电梯视频监控数据的保存期限不少于三十日；
（七）装修电梯轿厢不得影响电梯安全性能，不得改变轿厢、层门的结构；
（八）在电梯轿厢内安装的广告设施不得影响电梯使用安全；
（九）法律、法规以及安全技术规范规定的其他管理义务。
数量下限 · 「不少于三十日」
-/
def check_15acfa3d6f96_13 := floorMet 30
theorem rule_15acfa3d6f96_13 (actual : Nat) : check_15acfa3d6f96_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_15acfa3d6f96_13 29, check_15acfa3d6f96_13 30, check_15acfa3d6f96_13 31) = (false, true, true) := by decide

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文
第十六条　电梯维护保养单位及维护保养人员应当遵守下列规定：
（一）维护保养应当由不少于二名具备相关资格的人员作业；
（二）不得在电梯控制系统中设置或者变相设置技术障碍；
（三）如实记载维护保养和故障处置情况，建立维护保养和故障处置记录，记录可以采取电子化方式，保存期限不少于四年；
（四）法律、法规和安全技术规范规定的其他安全义务。
数量下限 · 「不少于二名」
-/
def check_15acfa3d6f96_16 := floorMet 2
theorem rule_15acfa3d6f96_16 (actual : Nat) : check_15acfa3d6f96_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_15acfa3d6f96_16 1, check_15acfa3d6f96_16 2, check_15acfa3d6f96_16 3) = (false, true, true) := by decide

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文
第十二条　市、县（市）、区联席会议办事机构应当定期组织开展红色资源的征集、调查和整理工作，并组织相关领域专家对调查结果和拟列入红色资源名录的资源进行评审，评审结果应当通过主流媒体向社会公示，征求公众意见，公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_481235dcac19_12 := floorMet 30
theorem rule_481235dcac19_12 (actual : Nat) : check_481235dcac19_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_481235dcac19_12 29, check_481235dcac19_12 30, check_481235dcac19_12 31) = (false, true, true) := by decide

end LocalLaw.Supplement
