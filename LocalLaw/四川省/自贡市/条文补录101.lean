import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文
第十一条　保护名录由市住房城乡建设行政主管部门会同有关部门组织编制。
市住房城乡建设行政主管部门应当组织专家论证、征求利害关系人的意见，依据有关认定标准，提出保护名录初选名单，向社会公示。公示时间不得少于三十日。公示期结束后，市住房城乡建设行政主管部门应当将保护名录初选名单、专家论证意见和公示结果报送历史文化名城保护委员会复审，并报市人民政府批准后向社会公布。市人民政府应当将保护名录报市人民代表大会常务委员会备案。
保护名录应当载明保护对象的名称、位置、历史沿革、历史价值、保护级别和保护范围等内容。
经国务院、省人民政府批准公布的保护对象，直接列入保护名录。
数量下限 · 「不得少于三十日」
-/
def check_336cf44b95eb_11 := floorMet 30
theorem rule_336cf44b95eb_11 (actual : Nat) : check_336cf44b95eb_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_336cf44b95eb_11 29, check_336cf44b95eb_11 30, check_336cf44b95eb_11 31) = (false, true, true) := by decide

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文
第十八条　保护规划应当按照有关法律法规的规定报送审批和备案。
报送审批前，组织编制机关应当将保护规划草案向社会公示，并采取论证会、听证会或者其他方式征求专家和社会公众意见。公示时间不得少于三十日。
保护规划应当经专家委员会评审、历史文化名城保护委员会审查后按程序报送审批。经批准的保护规划应当通过政府网站和主要新闻媒体向社会公布。
数量下限 · 「不得少于三十日」
-/
def check_336cf44b95eb_18 := floorMet 30
theorem rule_336cf44b95eb_18 (actual : Nat) : check_336cf44b95eb_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_336cf44b95eb_18 29, check_336cf44b95eb_18 30, check_336cf44b95eb_18 31) = (false, true, true) := by decide

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文
第十条　保护规划是实施山体土地用途管制、统筹山体保护与利用活动的重要依据，应当包括下列内容：
（一）山体保护名录；
（二）山体保护范围及界线；
（三）建（构）筑物空间形态要求；
（四）与山体保护、管理和利用有关的公共基础设施及配套服务设施；
（五）修复治理要求；
（六）法定图则。
保护规划草案应当通过论证会、听证会等方式征求专家和公众意见，并向社会公示，公示时间不得少于三十日。
保护规划经市人民政府批准后，应当通过政府网站和本地主要新闻媒体向社会公布。
数量下限 · 「不得少于三十日」
-/
def check_4fb45ad8b517_10 := floorMet 30
theorem rule_4fb45ad8b517_10 (actual : Nat) : check_4fb45ad8b517_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4fb45ad8b517_10 29, check_4fb45ad8b517_10 30, check_4fb45ad8b517_10 31) = (false, true, true) := by decide

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文
第三十三条　违反本条例规定，损毁井盐历史文化资源保护标识的，由公安机关给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_15d61d2c412f_33 := ceilingMet 20000
theorem rule_15d61d2c412f_33 (actual : Nat) : check_15d61d2c412f_33 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_15d61d2c412f_33 19999, check_15d61d2c412f_33 20000, check_15d61d2c412f_33 20001) = (true, true, false) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文
第三十二条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ae10cae5e257_32 := moreThanHalf
theorem rule_ae10cae5e257_32 (total yes : Nat) :
    check_ae10cae5e257_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ae10cae5e257_32 6 3, check_ae10cae5e257_32 6 4, check_ae10cae5e257_32 5 3, check_ae10cae5e257_32 5 6, check_ae10cae5e257_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文
第六十条　地方性法规应当明确规定施行日期。
地方性法规涉及公民、法人和其他组织重要权益或者需要作必要的实施准备工作的，从公布到施行的日期一般不少于两个月。
数量下限 · 「不少于两个月」
-/
def check_ae10cae5e257_60 := floorMet 2
theorem rule_ae10cae5e257_60 (actual : Nat) : check_ae10cae5e257_60 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ae10cae5e257_60 1, check_ae10cae5e257_60 2, check_ae10cae5e257_60 3) = (false, true, true) := by decide

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文
第十条　彩灯文化保护实行保护名录制度。
彩灯文化保护名录由市人民政府文化主管部门负责编制，按照下列程序进行：
（一）公民、法人和其他组织可以向县级人民政府文化主管部门提出列入彩灯文化保护名录的申请或者建议；
（二）县级人民政府应当组织对公民、法人和其他组织提出的申请或者建议以及调查发现的本辖区彩灯文化资源进行初审，并向市人民政府文化主管部门提出列入保护名录的推荐意见；
（三）市人民政府文化主管部门应当组织专家对推荐意见进行评审，提出保护名录初选名单，并向社会公示。公示时间不少于二十日；
（四）市人民政府文化主管部门拟定彩灯文化保护名录，报市人民政府批准。经批准的彩灯文化保护名录应当向社会公布。
经国务院、省人民政府和市人民政府及其有关部门批准公布为文物、非物质文化遗产和历史建筑的彩灯文化资源，直接列入保护名录。
列入保护名录的彩灯文化资源因不可抗力损毁、灭失或者类别、层级发生变化的，或者新发现的彩灯文化资源经认定须列入保护名录的，应当及时调整保护名录。保护名录的调整依据本条规定的程序进行。
数量下限 · 「不少于二十日」
-/
def check_0c4a4018ba94_10 := floorMet 20
theorem rule_0c4a4018ba94_10 (actual : Nat) : check_0c4a4018ba94_10 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_0c4a4018ba94_10 19, check_0c4a4018ba94_10 20, check_0c4a4018ba94_10 21) = (false, true, true) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第十七条　业主委员会由业主大会依法选举产生，是业主大会的执行机构，履行业主大会赋予的职责，执行业主大会决定的事项，接受业主的监督。
业主委员会由五至十五人单数组成，每届任期不超过五年，可以连选连任，具体人数、任期由业主大会议事规则规定。业主委员会主任、副主任从业主委员会成员中推选产生。
业主委员会可以设置候补委员，业主委员会候补委员人数不得超过业主委员会正式成员人数的百分之五十。候补委员的任职资格、选举产生规则和职务终止规则等内容在业主大会议事规则中规定。业主委员会候补委员的选举产生应当参照业主委员会成员的选举方式。设立候补委员的，应当与业主委员会一并在物业服务区域显著位置公告并备案，同时通过互联网等方式告知业主。
业主委员会成员出现缺额的，由候补委员按照得票多者依次递补。
数量上限 · 「不超过五年」
-/
def check_7e556fc8ed1b_17 := ceilingMet 5
theorem rule_7e556fc8ed1b_17 (actual : Nat) : check_7e556fc8ed1b_17 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_7e556fc8ed1b_17 4, check_7e556fc8ed1b_17 5, check_7e556fc8ed1b_17 6) = (true, true, false) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第二十八条　前期物业服务合同期满，业主没有依法作出续聘或者另聘物业服务人的决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。
业主和前期物业服务人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
提前量 · 「提前六十日」
-/
def check_7e556fc8ed1b_28 := leadDifference 60
theorem rule_7e556fc8ed1b_28 (actual : Nat) : check_7e556fc8ed1b_28 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_7e556fc8ed1b_28 59, check_7e556fc8ed1b_28 60, check_7e556fc8ed1b_28 61) = (-1, 0, 1) := by decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文
第三十条　业主依照法定程序共同决定解聘物业服务人的，可以解除物业服务合同。决定解聘的，应当提前六十日书面通知物业服务人。物业服务期限届满前，物业服务人不同意续聘的，应当在合同期限届满前九十日书面通知业主或者业主委员会。合同对通知期限另有约定的除外。
产生争议的，业主委员会、物业服务人可以请求街道办事处、乡镇人民政府协调处理有关事项。双方的争议，可以通过诉讼或者仲裁解决。
提前量 · 「提前六十日」
-/
def check_7e556fc8ed1b_30 := leadDifference 60
theorem rule_7e556fc8ed1b_30 (actual : Nat) : check_7e556fc8ed1b_30 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_7e556fc8ed1b_30 59, check_7e556fc8ed1b_30 60, check_7e556fc8ed1b_30 61) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
