import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第三十八条　矿区范围划定后，自然资源主管部门在该区域内不再受理新的申请，并对采矿权申请人保留两年的期限。申请人逾期不申请办理采矿权登记的，视为自动放弃。因政府原因导致不能按期申请采矿权的除外。
采矿权申请人应当在保留期内向自然资源主管部门提交下列文件：
（一）申请登记书和矿区范围图；
（二）经自然资源主管部门批准的矿产资源开发利用方案；
（三）经自然资源主管部门审查、公告的矿山地质环境保护与土地复垦方案；
（四）经依法批准的项目环境影响评价文件；
（五）法律、法规规定应当提交的其他文件。
自然资源主管部门应当自受理采矿权申请之日起四十日内，作出准予批准或者不予批准的决定。准予批准的，自然资源主管部门予以登记，颁发采矿许可证。
日数余量 · 「自然资源主管部门应当自受理采矿权申请之日起四十日内」
-/
def check_06c0be1e6aae_38 := remaining .day 40
theorem rule_06c0be1e6aae_38 (used : Nat) :
    (∃ r : Int, check_06c0be1e6aae_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_06c0be1e6aae_38 .day 39, check_06c0be1e6aae_38 .day 40, check_06c0be1e6aae_38 .day 41, check_06c0be1e6aae_38 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第四十三条　采矿权人应当自实施开采之日起十日内向省人民政府和所在地市、县、自治县人民政府自然资源主管部门书面报告施工情况。
采矿权人应当按照有关规定填报和公示矿产资源开采年度信息。
日数余量 · 「自实施开采之日起十日内」
-/
def check_06c0be1e6aae_43 := remaining .day 10
theorem rule_06c0be1e6aae_43 (used : Nat) :
    (∃ r : Int, check_06c0be1e6aae_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_06c0be1e6aae_43 .day 9, check_06c0be1e6aae_43 .day 10, check_06c0be1e6aae_43 .day 11, check_06c0be1e6aae_43 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第四十六条　采矿权人申请延续采矿期限的，应当符合下列条件：
（一）符合矿产资源规划和国家、本省产业政策；
（二）符合安全生产、环境保护、土地和森林管理等有关法律、法规的规定；
（三）已履行缴纳矿产资源开采有关税费等法定和约定义务；
（四）按照矿产资源开发利用方案进行开采；
（五）矿山建设符合绿色矿山建设有关要求；
（六）法律、法规规定的其他条件。
自然资源主管部门应当自受理延续申请之日起四十日内作出准予延续或者不予延续的决定。准予延续的，延续期限从采矿许可证有效期届满次日起计算。
日数余量 · 「自然资源主管部门应当自受理延续申请之日起四十日内」
-/
def check_06c0be1e6aae_46 := remaining .day 40
theorem rule_06c0be1e6aae_46 (used : Nat) :
    (∃ r : Int, check_06c0be1e6aae_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_06c0be1e6aae_46 .day 39, check_06c0be1e6aae_46 .day 40, check_06c0be1e6aae_46 .day 41, check_06c0be1e6aae_46 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第四十九条　有下列情形之一的，采矿权人应当办理采矿许可证注销登记手续：
（一）采矿许可证有效期届满，不申请延续采矿期限或者申请未获批准的；
（二）采矿许可证有效期内停办、关闭矿山的。
采矿权人应当自前款注销情形发生之日起二十日内向颁发采矿许可证的自然资源主管部门提出注销申请。逾期未提出申请的，自然资源主管部门可以直接注销其采矿许可证。
日数余量 · 「自前款注销情形发生之日起二十日内」
-/
def check_06c0be1e6aae_49 := remaining .day 20
theorem rule_06c0be1e6aae_49 (used : Nat) :
    (∃ r : Int, check_06c0be1e6aae_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_06c0be1e6aae_49 .day 19, check_06c0be1e6aae_49 .day 20, check_06c0be1e6aae_49 .day 21, check_06c0be1e6aae_49 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第五十条　探矿权转让应当符合下列条件：
（一）自颁发勘查许可证之日起满两年，或者在勘查作业区范围内发现可供进一步勘查或者开采的矿产资源；
（二）完成规定的最低勘查投入；
（三）已按规定缴纳探矿权出让收益和探矿权占用费；
（四）探矿权属无争议；
（五）法律、法规规定的其他条件。
全部条件 · 「探矿权转让应当符合下列条件：」
-/
def check_06c0be1e6aae_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_06c0be1e6aae_50 (x1 x2 x3 x4 x5 : Bool) :
    check_06c0be1e6aae_50 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_06c0be1e6aae_50, and_assoc]
example : (check_06c0be1e6aae_50 true true true true true, check_06c0be1e6aae_50 true true true true false, check_06c0be1e6aae_50 false true true true true) =
    (true, false, false) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第五十一条　采矿权转让应当符合下列条件：
（一）投入采矿生产满一年以上；
（二）已按规定缴纳采矿权出让收益、采矿权占用费和资源税；
（三）采矿权属无争议；
（四）法律、法规规定的其他条件。
全部条件 · 「采矿权转让应当符合下列条件：」
-/
def check_06c0be1e6aae_51 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_06c0be1e6aae_51 (x1 x2 x3 x4 : Bool) :
    check_06c0be1e6aae_51 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_06c0be1e6aae_51, and_assoc]
example : (check_06c0be1e6aae_51 true true true true, check_06c0be1e6aae_51 true true true false, check_06c0be1e6aae_51 false true true true) =
    (true, false, false) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第五十四条　颁发勘查许可证、采矿许可证的自然资源主管部门应当自受理探矿权、采矿权转让申请之日起四十日内，作出准予转让或者不予转让的决定。
准予转让的，转让人和受让人应当自收到通知之日起六十日内，办理探矿权、采矿权变更登记手续。受让人自变更登记之日起取得探矿权、采矿权。
日数余量 · 「自然资源主管部门应当自受理探矿权、采矿权转让申请之日起四十日内」
-/
def check_06c0be1e6aae_54 := remaining .day 40
theorem rule_06c0be1e6aae_54 (used : Nat) :
    (∃ r : Int, check_06c0be1e6aae_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_06c0be1e6aae_54 .day 39, check_06c0be1e6aae_54 .day 40, check_06c0be1e6aae_54 .day 41, check_06c0be1e6aae_54 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第六十八条　违反本条例有关矿产资源勘查活动规定的，由自然资源主管部门依照下列规定予以处罚：
（一）未取得勘查许可证擅自进行勘查活动的，责令停止违法行为，并可处一万元以上十万元以下的罚款；
（二）超越批准的勘查区块范围进行勘查活动的，责令停止违法行为，并可处一万元以上十万元以下的罚款；
（三）未完成最低勘查投入的，责令限期改正；逾期不改正的，按未完成勘查投入的比例缩减相应比例的勘查区块范围，并可处一万元以上五万元以下的罚款；情节严重的，吊销勘查许可证；
（四）应当办理勘查许可证变更登记而未办理的，责令限期改正；逾期不改正的，吊销勘查许可证。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_06c0be1e6aae_68 := inBand 1000000 5000000
theorem rule_06c0be1e6aae_68 (fen : Nat) :
    check_06c0be1e6aae_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_06c0be1e6aae_68 999999, check_06c0be1e6aae_68 1000000, check_06c0be1e6aae_68 5000000, check_06c0be1e6aae_68 5000001) =
    (false, true, true, false) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第六十九条　违反本条例有关开采活动规定的，由自然资源主管部门依照下列规定予以处罚：
（一）未取得采矿许可证擅自采矿的，责令停止开采，没收开采的矿产品和违法所得，赔偿损失，并处违法所得百分之十以上百分之五十以下的罚款；
（二）未编制矿产资源开发利用方案并报经自然资源主管部门批准或者未编制矿山地质环境保护与土地复垦方案并报经自然资源主管部门审查、公告即实施开采的，责令停止开采和限期改正，没收开采的矿产品和违法所得，并处违法所得百分之十以上百分之三十以下的罚款；逾期不改正的，吊销采矿许可证；
（三）超越批准的开采范围采矿的，责令停止开采和限期改正，没收越界开采的矿产品和违法所得，赔偿损失，并处违法所得百分之十以上百分之三十以下的罚款；逾期不改正的，吊销采矿许可证；
（四）不按已批准的矿产资源开发利用方案实施开采的，责令停止开采和限期改正，没收违法开采的矿产品和违法所得，并处违法所得百分之十以上百分之三十以下的罚款；逾期不改正的，吊销采矿许可证；
（五）应当办理采矿许可证变更登记而未办理的，责令限期改正；逾期不改正的，吊销采矿许可证；
（六）采取破坏性开采方法开采矿产资源，责令限期改正，并处矿产资源破坏价值百分之十以上百分之五十以下的罚款；逾期不改正的，吊销采矿许可证。
前款第一项至第四项没有违法所得的，由自然资源主管部门处一万元以上三十万元以下的罚款。存在前款违法采矿情形造成矿山地质环境破坏的，责任人还应当履行矿山地质环境治理恢复义务。
罚款区间 · 「一万元以上三十万元以下的罚款」
-/
def check_06c0be1e6aae_69 := inBand 1000000 30000000
theorem rule_06c0be1e6aae_69 (fen : Nat) :
    check_06c0be1e6aae_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 29000000 :=
  offset_iff 1000000 30000000 fen (by decide)
example : (check_06c0be1e6aae_69 999999, check_06c0be1e6aae_69 1000000, check_06c0be1e6aae_69 30000000, check_06c0be1e6aae_69 30000001) =
    (false, true, true, false) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第七十二条　违反本条例规定，未经批准擅自转让探矿权、采矿权的，由自然资源主管部门责令改正，没收违法所得，并处一万元以上十万元以下的罚款；情节严重的，吊销勘查许可证、采矿许可证。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_06c0be1e6aae_72 := inBand 1000000 10000000
theorem rule_06c0be1e6aae_72 (fen : Nat) :
    check_06c0be1e6aae_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_06c0be1e6aae_72 999999, check_06c0be1e6aae_72 1000000, check_06c0be1e6aae_72 10000000, check_06c0be1e6aae_72 10000001) =
    (false, true, true, false) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第七十四条　采矿权人未按照规定设立矿山地质环境治理恢复基金，列入生产成本的，由自然资源主管部门责令限期改正；逾期不改正的，处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_06c0be1e6aae_74 := inBand 10000000 50000000
theorem rule_06c0be1e6aae_74 (fen : Nat) :
    check_06c0be1e6aae_74 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_06c0be1e6aae_74 9999999, check_06c0be1e6aae_74 10000000, check_06c0be1e6aae_74 50000000, check_06c0be1e6aae_74 50000001) =
    (false, true, true, false) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第七十五条　违反本条例规定，有下列情形之一的，由自然资源主管部门责令采矿权人限期履行矿山地质环境治理恢复义务，或者组织代行治理，治理资金由采矿权人承担，并可处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，并依法吊销采矿许可证，五年内不受理其新的探矿权、采矿权申请：
（一）采矿权人不履行矿山地质环境治理恢复义务的；
（二）采矿权人履行矿山地质环境治理恢复义务未达到矿山地质环境保护与土地复垦方案要求的。
自然资源主管部门责令采矿权人限期履行矿山地质环境治理恢复义务，采矿权人仍拒不履行矿山地质环境治理恢复义务的，或者履行矿山地质环境治理恢复义务未达到矿山地质环境保护与土地复垦方案要求的，自然资源主管部门可以将采矿权人作为失信人进行联合惩戒。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_06c0be1e6aae_75 := inBand 10000000 50000000
theorem rule_06c0be1e6aae_75 (fen : Nat) :
    check_06c0be1e6aae_75 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_06c0be1e6aae_75 9999999, check_06c0be1e6aae_75 10000000, check_06c0be1e6aae_75 50000000, check_06c0be1e6aae_75 50000001) =
    (false, true, true, false) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第七十六条　违反本条例规定，有下列情形之一的，由自然资源主管部门责令限期改正；逾期不改正的，处五千元以上五万元以下的罚款；情节严重的，吊销勘查许可证、采矿许可证：
（一）拒绝自然资源主管部门监督检查或者在被检查时不如实提供情况的；
（二）未按照规定填报和公示矿产资源勘查开采年度信息的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_06c0be1e6aae_76 := inBand 500000 5000000
theorem rule_06c0be1e6aae_76 (fen : Nat) :
    check_06c0be1e6aae_76 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_06c0be1e6aae_76 499999, check_06c0be1e6aae_76 500000, check_06c0be1e6aae_76 5000000, check_06c0be1e6aae_76 5000001) =
    (false, true, true, false) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第七十七条　供电及供水企业违反本条例规定未对违法勘查、开采的施工现场及用于违法行为的机具、设备停止供电、供水的，由自然资源主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_06c0be1e6aae_77 := inBand 1000000 10000000
theorem rule_06c0be1e6aae_77 (fen : Nat) :
    check_06c0be1e6aae_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_06c0be1e6aae_77 999999, check_06c0be1e6aae_77 1000000, check_06c0be1e6aae_77 10000000, check_06c0be1e6aae_77 10000001) =
    (false, true, true, false) := by decide

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文
第二十一条　有下列行为之一的，由上级人民政府、本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报：
（一）将政府统计机构作为完成地方经济社会发展相关指标目标的牵头单位、责任单位等；
（二）向统计调查对象分解统计数据任务；
（三）以工作考核等方式干扰影响统计人员或者统计调查对象独立填报数据、要求政府统计机构或者统计调查对象按照指定数值或者数值区间填报数据、要求统计调查对象报送数据必须经过有关部门审核同意等；
（四）违反有关法律法规调用统计机构在统计调查中获得的个体统计资料作为各项评比表彰、资格认定、争取优惠政策的依据；
（五）法律、法规禁止的其他行为。
任一情形 · 「有下列行为之一的，由上级人民政府、本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报：」
-/
def check_e80af3bbafce_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e80af3bbafce_21 (x1 x2 x3 x4 x5 : Bool) :
    check_e80af3bbafce_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e80af3bbafce_21, and_assoc]
example : (check_e80af3bbafce_21 false false false false false, check_e80af3bbafce_21 false false false false true, check_e80af3bbafce_21 true false false false false) =
    (false, true, true) := by decide

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文
第二十五条　本规定自2023年8月1日起施行。
施行日 · 「本规定自2023年8月1日起施行。」
-/
def check_e80af3bbafce_25 := reached 20230801
theorem rule_e80af3bbafce_25 (d : Nat) (h : check_e80af3bbafce_25 d) (later : Nat) (le : d ≤ later) :
    check_e80af3bbafce_25 later := reached_later h le
example : ¬ check_e80af3bbafce_25 20230731 ∧ check_e80af3bbafce_25 20230801 := by
  unfold check_e80af3bbafce_25 reached
  decide

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文
第十五条　业务主管部门在行业日常监督管理中发现职责范围内违法行为的，应当予以制止，依法下达责令停止违法行为通知书，要求当事人限期改正或者补办相关手续；需要给予行政处罚的，应当在十日内将涉嫌行政违法问题线索移送综合行政执法部门；情况紧急或者认为可以适用简易程序当场作出行政处罚决定的，应当即时移送。
为防止证据可能灭失或者以后难以取得的，业务主管部门可以依法采取先行登记保存、查封扣押、全过程录音录像等措施固定证据。
日数余量 · 「十日内」
-/
def check_bd65ed9b2f8e_15 := remaining .day 10
theorem rule_bd65ed9b2f8e_15 (used : Nat) :
    (∃ r : Int, check_bd65ed9b2f8e_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_bd65ed9b2f8e_15 .day 9, check_bd65ed9b2f8e_15 .day 10, check_bd65ed9b2f8e_15 .day 11, check_bd65ed9b2f8e_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文
第二十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_bd65ed9b2f8e_24 := reached 20240101
theorem rule_bd65ed9b2f8e_24 (d : Nat) (h : check_bd65ed9b2f8e_24 d) (later : Nat) (le : d ≤ later) :
    check_bd65ed9b2f8e_24 later := reached_later h le
example : ¬ check_bd65ed9b2f8e_24 20231231 ∧ check_bd65ed9b2f8e_24 20240101 := by
  unfold check_bd65ed9b2f8e_24 reached
  decide

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文
第四十条　违反本条例，其他参建单位有下列情形之一的，由县级以上人民政府住房和城乡建设主管部门责令限期改正，逾期未改正的，按以下规定予以处罚：
（一）设计单位未按照绿色专篇关于绿色建筑等级及相关要求设计的，处十万元以上三十万元以下的罚款；
（二）施工图审查机构未按照绿色专篇关于绿色建筑等级及相关要求进行审查或者将不符合绿色建筑等级及相关要求的施工图设计文件交付使用的，处三万元罚款；
（三）施工单位未按照施工图设计文件和绿色专篇关于绿色建筑等级及相关要求组织施工的，处项目合同价款百分之二以上百分之四以下的罚款；
（四）监理单位未按照施工图设计文件和绿色专篇关于绿色建筑等级及相关要求实施监理的，处十万元以上三十万元以下的罚款。
任一情形 · 「违反本条例，其他参建单位有下列情形之一的，由县级以上人民政府住房和城乡建设主管部门责令限期改正，逾期未改正的，按以下规定予以处罚：」
-/
def check_6f95e019e52d_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6f95e019e52d_40 (x1 x2 x3 x4 : Bool) :
    check_6f95e019e52d_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6f95e019e52d_40, and_assoc]
example : (check_6f95e019e52d_40 false false false false, check_6f95e019e52d_40 false false false true, check_6f95e019e52d_40 true false false false) =
    (false, true, true) := by decide

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文
第四十一条　按照国家及本省有关规定，单位和个人在绿色建筑活动中，被县级以上人民政府住房和城乡建设主管部门认定存在失信行为，有下列情形之一的，列入严重失信主体名单：
（一）未按照绿色建筑等级及相关要求进行工程建设，情节严重的；
（二）串通投标、以行贿的手段谋取中标或者以弄虚作假的方式参与招标投标，情节较重的；
（三）两年内发生两次以上违法发包、转包、出借资质、挂靠、违法分包的；
（四）承建项目发生重大及以上质量、安全责任事故，或者一年内发生两次以上一般或者较大质量、安全责任事故的；
（五）一年内两次以上在办理许可、备案、证明等事项中提供虚假承诺或者不履行承诺的；
（六）一年内两次以上出具虚假检测、鉴定报告或者因出具虚假报告导致发生质量安全事故的；
（七）法律法规和国家规定应当列入严重失信主体名单的其他行为。
任一情形 · 「按照国家及本省有关规定，单位和个人在绿色建筑活动中，被县级以上人民政府住房和城乡建设主管部门认定存在失信行为，有下列情形之一的，列入严重失信主体名单：」
-/
def check_6f95e019e52d_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6f95e019e52d_41 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6f95e019e52d_41 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6f95e019e52d_41, and_assoc]
example : (check_6f95e019e52d_41 false false false false false false false, check_6f95e019e52d_41 false false false false false false true, check_6f95e019e52d_41 true false false false false false false) =
    (false, true, true) := by decide

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文
第十条　网格员在履行职责过程中不得有下列行为：
（一）泄露国家秘密或者网格内采集的商业秘密、工作秘密、个人信息以及其他不宜公开的信息；
（二）利用工作之便为自己或者他人谋取利益；
（三）在工作中弄虚作假、推诿塞责；
（四）态度蛮横、行为粗暴或者故意刁难服务管理对象；
（五）其他违反法律、法规规定的行为。
禁止行为 · 「网格员在履行职责过程中不得有下列行为：」
-/
def check_60bfad2c2212_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_60bfad2c2212_10 (x1 x2 x3 x4 x5 : Bool) :
    check_60bfad2c2212_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_60bfad2c2212_10, and_assoc]
example : (check_60bfad2c2212_10 false false false false false, check_60bfad2c2212_10 false false false false true, check_60bfad2c2212_10 true false false false false) =
    (false, true, true) := by decide

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文
第四十五条　有下列行为之一的单位和个人，由自然保护区管理机构责令改正，视情节轻重给予五百元以上五千元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）违反本条例规定，擅自改变自然保护区区界或者移动、破坏自然保护区界标的；
（二）违反本条例规定，未经批准进入自然保护区的；
（三）违反本条例规定，进行科学研究、教学实习等活动的单位和个人，不按照约定向自然保护区管理机构提交活动成果副本的。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_91fccf5c65b4_45 := inBand 50000 500000
theorem rule_91fccf5c65b4_45 (fen : Nat) :
    check_91fccf5c65b4_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_91fccf5c65b4_45 49999, check_91fccf5c65b4_45 50000, check_91fccf5c65b4_45 500000, check_91fccf5c65b4_45 500001) =
    (false, true, true, false) := by decide

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文
第四十六条　违反本条例第三十一条第三款、第三十二条第三款规定，在自然保护区违法建设设施的，由有关自然保护区主管部门限期拆除，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_91fccf5c65b4_46 := inBand 2000000 20000000
theorem rule_91fccf5c65b4_46 (fen : Nat) :
    check_91fccf5c65b4_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_91fccf5c65b4_46 1999999, check_91fccf5c65b4_46 2000000, check_91fccf5c65b4_46 20000000, check_91fccf5c65b4_46 20000001) =
    (false, true, true, false) := by decide

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文
第四十七条　违反本条例第三十二条第三款、第三十五条规定，有下列行为之一的单位和个人，由县级以上人民政府环境保护主管部门责令停止违法行为，限期采取治理措施，消除污染，处以罚款，并可按照原处罚数额按日连续处罚，由公安机关依法予以拘留；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；构成犯罪的，依法追究刑事责任：
（一）在自然保护区的实验区经批准建设的设施，超过国家和本省规定的污染物排放标准的，处一万元以上十万元以下的罚款；
（二）向自然保护区倾倒固体废弃物，排放有害、有毒的污水和废气的，责令停止违法行为，处二万元以上二十万元以下的罚款；
（三）在自然保护区内新设排污口的，责令限期拆除，处二万元以上十万元以下的罚款。
违反前款规定的单位和个人，逾期不采取治理措施的，环境保护主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_91fccf5c65b4_47 := inBand 1000000 10000000
theorem rule_91fccf5c65b4_47 (fen : Nat) :
    check_91fccf5c65b4_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_91fccf5c65b4_47 999999, check_91fccf5c65b4_47 1000000, check_91fccf5c65b4_47 10000000, check_91fccf5c65b4_47 10000001) =
    (false, true, true, false) := by decide

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文
第四十八条　违反本条例第三十四条规定，除可以依照有关法律、行政法规规定给予处罚的以外，由自然保护区管理机构责令停止违法行为，限期恢复原状或者采取其他补救措施，没收其违法所得及从事违法活动的工具；对自然保护区造成破坏的，可以处一千元以上一万元以下的罚款；情节严重的，由有关自然保护区主管部门处一万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_91fccf5c65b4_48 := inBand 100000 1000000
theorem rule_91fccf5c65b4_48 (fen : Nat) :
    check_91fccf5c65b4_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_91fccf5c65b4_48 99999, check_91fccf5c65b4_48 100000, check_91fccf5c65b4_48 1000000, check_91fccf5c65b4_48 1000001) =
    (false, true, true, false) := by decide

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文
第四十九条　违反本条例第三十六条规定，在自然保护区内擅自引进、释放或者丢弃外来物种的单位和个人，由有关主管部门责令停止违法行为，没收擅自引进、释放或者丢弃的外来物种，并处五万元以上二十五万元以下的罚款；在自然保护区内的红树林湿地投放、种植妨碍红树林生长物种的，依照《中华人民共和国湿地保护法》的有关规定处罚。
罚款区间 · 「五万元以上二十五万元以下的罚款」
-/
def check_91fccf5c65b4_49 := inBand 5000000 25000000
theorem rule_91fccf5c65b4_49 (fen : Nat) :
    check_91fccf5c65b4_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 20000000 :=
  offset_iff 5000000 25000000 fen (by decide)
example : (check_91fccf5c65b4_49 4999999, check_91fccf5c65b4_49 5000000, check_91fccf5c65b4_49 25000000, check_91fccf5c65b4_49 25000001) =
    (false, true, true, false) := by decide

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文
第二十条　海事管理机构对以下船舶排污设备实施铅封或者盲断管理：
（一）在琼州海峡水域内航行、停泊、作业的客船、滚装客船的含油污水排放管路、阀门；
（二）租赁游艇及仅在港口水域范围内航行、停泊、作业的船舶的含油污水和生活污水排放管路、阀门。
在危及船舶、生命和财产安全等紧急情况下，船舶必须启封管路或者阀门时，可自行启封，做好相应的记录，并在启封后五日内向实施铅封或者盲断的海事管理机构报告。
日数余量 · 「五日内」
-/
def check_3ea86ae5dc84_20 := remaining .day 5
theorem rule_3ea86ae5dc84_20 (used : Nat) :
    (∃ r : Int, check_3ea86ae5dc84_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_3ea86ae5dc84_20 .day 4, check_3ea86ae5dc84_20 .day 5, check_3ea86ae5dc84_20 .day 6, check_3ea86ae5dc84_20 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文
第四十四条　违反本条例，船舶向依法划定的海洋自然保护区、海滨风景名胜区、重要渔业海域以及其他需要特别保护的海域排放压载水和沉积物的，由海事管理机构责令改正，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_3ea86ae5dc84_44 := inBand 2000000 10000000
theorem rule_3ea86ae5dc84_44 (fen : Nat) :
    check_3ea86ae5dc84_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3ea86ae5dc84_44 1999999, check_3ea86ae5dc84_44 2000000, check_3ea86ae5dc84_44 10000000, check_3ea86ae5dc84_44 10000001) =
    (false, true, true, false) := by decide

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文
第四十六条　违反本条例，船舶不符合条件擅自启封的，或者符合条件启封后不按照规定向海事管理机构报告的，由海事管理机构责令改正，拒不改正的，处二千元以上二万元以下的罚款。
有前款行为、造成违法向海洋和水体排放污染物的，依照相关法律、法规规定进行处罚。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_3ea86ae5dc84_46 := inBand 200000 2000000
theorem rule_3ea86ae5dc84_46 (fen : Nat) :
    check_3ea86ae5dc84_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3ea86ae5dc84_46 199999, check_3ea86ae5dc84_46 200000, check_3ea86ae5dc84_46 2000000, check_3ea86ae5dc84_46 2000001) =
    (false, true, true, false) := by decide

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文
第四十八条　违反本条例，船舶在航行中持续向大气排放黑烟的，由海事管理机构责令停止，处一千元以上一万元以下的罚款；情节严重或者拒不停止的，处一万元以上五万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_3ea86ae5dc84_48 := inBand 100000 1000000
theorem rule_3ea86ae5dc84_48 (fen : Nat) :
    check_3ea86ae5dc84_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3ea86ae5dc84_48 99999, check_3ea86ae5dc84_48 100000, check_3ea86ae5dc84_48 1000000, check_3ea86ae5dc84_48 1000001) =
    (false, true, true, false) := by decide

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文
第三十五条　重点用能单位违反本条例第二十五条第（二）项，未建立能耗监测端系统，向省能耗在线监测系统传输数据的，由县级以上人民政府节能主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
重点用能单位违反本条例第二十五条第（五）项规定，未设立能源管理岗位，聘任能源管理负责人，并报节能主管部门和行业主管部门备案的，由县级以上人民政府节能主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2eb23fab9946_35 := inBand 1000000 5000000
theorem rule_2eb23fab9946_35 (fen : Nat) :
    check_2eb23fab9946_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2eb23fab9946_35 999999, check_2eb23fab9946_35 1000000, check_2eb23fab9946_35 5000000, check_2eb23fab9946_35 5000001) =
    (false, true, true, false) := by decide

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文
第八条　禁止在贸易结算、医疗卫生、安全防护、环境监测中使用有下列情形之一的计量器具：
（一）未按法律、法规规定进行检定的；
（二）本条例第七条所列情形之一的。
任一情形 · 「禁止在贸易结算、医疗卫生、安全防护、环境监测中使用有下列情形之一的计量器具：」
-/
def check_80853f44d315_8 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_80853f44d315_8 (x1 x2 : Bool) :
    check_80853f44d315_8 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_80853f44d315_8]
example : (check_80853f44d315_8 false false, check_80853f44d315_8 false true, check_80853f44d315_8 true false) =
    (false, true, true) := by decide

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文
第九条　使用计量器具不得有下列行为：
（一）破坏计量器具的准确度、防作弊部件（装置）；
（二）擅自启开检定封印或者破坏检定封缄。
禁止行为 · 「使用计量器具不得有下列行为：」
-/
def check_80853f44d315_9 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_80853f44d315_9 (x1 x2 : Bool) :
    check_80853f44d315_9 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_80853f44d315_9]
example : (check_80853f44d315_9 false false, check_80853f44d315_9 false true, check_80853f44d315_9 true false) =
    (false, true, true) := by decide

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文
第三十三条　有下列情形之一的，限期改正，处以二千元的罚款：
（一）违反本条例第十三条规定，未按规定备案的；
（二）违反本条例第十五条第一款规定，未按配备规范配置计量器具的。
任一情形 · 「有下列情形之一的，限期改正，处以二千元的罚款：」
-/
def check_80853f44d315_33 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_80853f44d315_33 (x1 x2 : Bool) :
    check_80853f44d315_33 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_80853f44d315_33]
example : (check_80853f44d315_33 false false, check_80853f44d315_33 false true, check_80853f44d315_33 true false) =
    (false, true, true) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第十四条　新设立的企业、事业单位或者新建居民住宅区，应当由单位或者住宅小区管理单位到当地邮政企业或者分支机构办理邮件投递登记手续；不办理邮件投递登记手续的，邮政企业应通知单位限期办理。邮政企业应当公布登记地点和电话号码。
单位更改名称、收件人变更地址，应当事先通知当地邮政企业或者分支机构，也可以办理邮件改寄新址手续。
具备下列按址投递条件的，邮政企业应当自办理邮件投递登记手续之日起7日内安排投递：
（一）有地名管理部门统一编制的门牌号码；
（二）有确定的用户名称和固定地址；
（三）已设置接收邮件的信报箱或者接收邮件的场所；
（四）具备邮政车辆和邮政从业人员的通行条件；
（五）按规定需要办理中外文名称登记的，已办妥手续。
不具备按址投递条件的用户，可与邮政企业协商，由邮政企业将邮件投递到双方商定的接收邮件的场所。邮政企业可以根据单位和个人的需求，在营业、投递场所设置用户租用的邮政专用信箱。
日数余量 · 「自办理邮件投递登记手续之日起7日内」
-/
def check_54f7ec134c97_14 := remaining .day 7
theorem rule_54f7ec134c97_14 (used : Nat) :
    (∃ r : Int, check_54f7ec134c97_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_54f7ec134c97_14 .day 6, check_54f7ec134c97_14 .day 7, check_54f7ec134c97_14 .day 8, check_54f7ec134c97_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第三十一条　在本省行政区域内经营快递业务，应当依法取得快递业务经营许可。
快递企业设立分支机构的，应当自取得营业执照之日起20日内向邮政管理部门办理备案手续；撤销分支机构的，应当书面告知邮政管理部门。
已取得快递业务经营许可的企业，应当在取得快递业务经营许可证之日起6个月内开办快递业务，超过时限未开业的，由颁证机关收回快递业务经营许可证。
中止或者终止办理快递业务的，应当提前15日书面告知邮政管理部门，在营业场所及本省主要媒体和政府网站上公告，并按照有关规定妥善处理未投递的快件。
日数余量 · 「自取得营业执照之日起20日内」
-/
def check_54f7ec134c97_31 := remaining .day 20
theorem rule_54f7ec134c97_31 (used : Nat) :
    (∃ r : Int, check_54f7ec134c97_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_54f7ec134c97_31 .day 19, check_54f7ec134c97_31 .day 20, check_54f7ec134c97_31 .day 21, check_54f7ec134c97_31 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第四十六条　邮政企业违反本条例规定，有下列行为之一的，由邮政管理部门责令改正，可以处5000元以上2万元以下的罚款；情节严重的，处2万元以上10万元以下的罚款；对直接负责的主管人员和其他直接责任人员给予处分：
（一）未经省邮政管理部门批准，邮政企业擅自撤销提供邮政普遍服务的营业场所或者将邮政自办营业场所改为代办营业场所；
（二）提供邮政普遍服务的邮政营业场所未办齐本条例第六条第一款规定的业务种类。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_54f7ec134c97_46 := inBand 500000 2000000
theorem rule_54f7ec134c97_46 (fen : Nat) :
    check_54f7ec134c97_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_54f7ec134c97_46 499999, check_54f7ec134c97_46 500000, check_54f7ec134c97_46 2000000, check_54f7ec134c97_46 2000001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第四十七条　代办邮政普遍服务业务的单位和个人，提供的邮政普遍服务不符合邮政普遍服务的规定和资费、服务标准的，由邮政管理部门责令邮政企业改正，可以对邮政企业处5000元以上1万元以下的罚款；逾期不改正的，责令撤销委托，并处1万元以上5万元以下的罚款；对直接负责的主管人员和其他直接责任人员给予处分。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def check_54f7ec134c97_47 := inBand 500000 1000000
theorem rule_54f7ec134c97_47 (fen : Nat) :
    check_54f7ec134c97_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_54f7ec134c97_47 499999, check_54f7ec134c97_47 500000, check_54f7ec134c97_47 1000000, check_54f7ec134c97_47 1000001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第四十八条　邮政企业对符合按址投递条件的用户拒绝办理邮件投递登记手续，或者不按规定时限安排投递的，由邮政管理部门责令改正，可以处1万元以下的罚款；情节严重的，处1万元以上5万元以下的罚款；对直接负责的主管人员和其他直接责任人员给予处分。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_54f7ec134c97_48 := inBand 1000000 5000000
theorem rule_54f7ec134c97_48 (fen : Nat) :
    check_54f7ec134c97_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_54f7ec134c97_48 999999, check_54f7ec134c97_48 1000000, check_54f7ec134c97_48 5000000, check_54f7ec134c97_48 5000001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第五十条　邮政企业从业人员违反本条例第十八条第五、七、八、十项规定的，快递企业从业人员违反本条例第四十一条第五项规定的，由邮政管理部门责令改正，有违法所得的，没收违法所得，并处1000元以上5000元以下的罚款；情节严重的，处5000元以上1万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_54f7ec134c97_50 := inBand 100000 500000
theorem rule_54f7ec134c97_50 (fen : Nat) :
    check_54f7ec134c97_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_54f7ec134c97_50 99999, check_54f7ec134c97_50 100000, check_54f7ec134c97_50 500000, check_54f7ec134c97_50 500001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第五十二条　违反本条例规定，擅自拆除、迁移邮政设施的，由邮政管理部门责令恢复原状，可以处2000元以上1万元以下的罚款。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def check_54f7ec134c97_52 := inBand 200000 1000000
theorem rule_54f7ec134c97_52 (fen : Nat) :
    check_54f7ec134c97_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_54f7ec134c97_52 199999, check_54f7ec134c97_52 200000, check_54f7ec134c97_52 1000000, check_54f7ec134c97_52 1000001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第五十三条　邮政企业、快递企业违反本条例第三十八条第一、二、三款规定的，由邮政管理部门责令改正，并处1万元以上3万元以下的罚款；对邮政企业直接负责的主管人员和其他直接责任人员给予处分；逾期不改正的，对快递企业，可以责令停业整顿直至吊销其快递业务经营许可证。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_54f7ec134c97_53 := inBand 1000000 3000000
theorem rule_54f7ec134c97_53 (fen : Nat) :
    check_54f7ec134c97_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_54f7ec134c97_53 999999, check_54f7ec134c97_53 1000000, check_54f7ec134c97_53 3000000, check_54f7ec134c97_53 3000001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第五十四条　违反本条例规定，邮政企业、快递企业未经核准，擅自在车辆上喷涂专用标志的，由邮政管理部门责令改正，逾期不改正的，处5000元以上2万元以下的罚款；情节严重的，处2万元以上5万元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_54f7ec134c97_54 := inBand 500000 2000000
theorem rule_54f7ec134c97_54 (fen : Nat) :
    check_54f7ec134c97_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_54f7ec134c97_54 499999, check_54f7ec134c97_54 500000, check_54f7ec134c97_54 2000000, check_54f7ec134c97_54 2000001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第五十五条　快递企业违反本条例规定，有下列行为之一的，由邮政管理部门责令改正，可以处1万元以下的罚款；情节严重的，处1万元以上5万元以下的罚款，并可以责令停业整顿：
（一）中止或者终止办理快递业务未事先书面告知邮政管理部门，或者未按照规定妥善处理未投递的快件的；
（二）将快递业务交由未取得快递经营许可的企业或者个人经营的；
（三）接受无合法经营资质委托方的委托提供快递服务的。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_54f7ec134c97_55 := inBand 1000000 5000000
theorem rule_54f7ec134c97_55 (fen : Nat) :
    check_54f7ec134c97_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_54f7ec134c97_55 999999, check_54f7ec134c97_55 1000000, check_54f7ec134c97_55 5000000, check_54f7ec134c97_55 5000001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第五十六条　快递企业违反本条例规定，未将快递服务和安全保障协议报邮政管理部门备案的，由邮政管理部门责令改正，可以处1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_54f7ec134c97_56 := inBand 100000 500000
theorem rule_54f7ec134c97_56 (fen : Nat) :
    check_54f7ec134c97_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_54f7ec134c97_56 99999, check_54f7ec134c97_56 100000, check_54f7ec134c97_56 500000, check_54f7ec134c97_56 500001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第五十八条　快递企业违反本条例规定，未按规定向邮政管理部门报送统计报表、年度报告书等资料的，由邮政管理部门责令改正，可以处3000元以上1万元以下的罚款；情节严重的，处1万元以上3万元以下的罚款。
邮政企业、快递企业违反本条例规定，未按规定与邮政管理部门的信息管理系统联网，由邮政管理部门责令限期改正，可以处1000元以上1万元以下的罚款；逾期不改正的，处1万元以上3万元以下的罚款；对快递企业，还可以责令停业整顿。
罚款区间 · 「3000元以上1万元以下的罚款」
-/
def check_54f7ec134c97_58 := inBand 300000 1000000
theorem rule_54f7ec134c97_58 (fen : Nat) :
    check_54f7ec134c97_58 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_54f7ec134c97_58 299999, check_54f7ec134c97_58 300000, check_54f7ec134c97_58 1000000, check_54f7ec134c97_58 1000001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第五十九条　违反本条例第四十四条规定的，由邮政管理部门给予警告；情节严重的，处5000元以上3万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上3万元以下的罚款」
-/
def check_54f7ec134c97_59 := inBand 500000 3000000
theorem rule_54f7ec134c97_59 (fen : Nat) :
    check_54f7ec134c97_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_54f7ec134c97_59 499999, check_54f7ec134c97_59 500000, check_54f7ec134c97_59 3000000, check_54f7ec134c97_59 3000001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第六十条　违反本条例规定，未经监制生产邮政用品用具，或者冒用他人监制证号生产邮政用品用具的，由邮政管理部门责令其停止生产、销售和使用，处3000元以上1万元以下的罚款；有违法所得的，没收违法所得，并处1万元以上5万元以下的罚款。
罚款区间 · 「3000元以上1万元以下的罚款」
-/
def check_54f7ec134c97_60 := inBand 300000 1000000
theorem rule_54f7ec134c97_60 (fen : Nat) :
    check_54f7ec134c97_60 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_54f7ec134c97_60 299999, check_54f7ec134c97_60 300000, check_54f7ec134c97_60 1000000, check_54f7ec134c97_60 1000001) =
    (false, true, true, false) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文
第六十一条　邮政企业、快递企业违反本条例规定，未按规定向社会公布其服务种类、营业时间、运递时限等服务承诺、提供查询，或者未按规定处理用户投诉的，由邮政管理部门责令限期改正；逾期不改正的，处5000元以上2万元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def check_54f7ec134c97_61 := inBand 500000 2000000
theorem rule_54f7ec134c97_61 (fen : Nat) :
    check_54f7ec134c97_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_54f7ec134c97_61 499999, check_54f7ec134c97_61 500000, check_54f7ec134c97_61 2000000, check_54f7ec134c97_61 2000001) =
    (false, true, true, false) := by decide

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文
第二十六条　违反本规定第十二条第二款规定的，由公安机关责令改正，对单位处一万元以上五万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_bdadb3aadfc6_26 := inBand 1000000 5000000
theorem rule_bdadb3aadfc6_26 (fen : Nat) :
    check_bdadb3aadfc6_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bdadb3aadfc6_26 999999, check_bdadb3aadfc6_26 1000000, check_bdadb3aadfc6_26 5000000, check_bdadb3aadfc6_26 5000001) =
    (false, true, true, false) := by decide

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文
第三十一条　本规定自2022年1月1日起施行。
施行日 · 「本规定自2022年1月1日起施行。」
-/
def check_bdadb3aadfc6_31 := reached 20220101
theorem rule_bdadb3aadfc6_31 (d : Nat) (h : check_bdadb3aadfc6_31 d) (later : Nat) (le : d ≤ later) :
    check_bdadb3aadfc6_31 later := reached_later h le
example : ¬ check_bdadb3aadfc6_31 20211231 ∧ check_bdadb3aadfc6_31 20220101 := by
  unfold check_bdadb3aadfc6_31 reached
  decide

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文
第二十一条　违反本规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法审定地震安全性评价报告或者确定抗震设防要求的；
（二）未依法制定地震、火山应急预案的；
（三）法律、法规规定其他不履行或者不正确履行职责、滥用职权、徇私舞弊的情形。
任一情形 · 「违反本规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_eb04e487786f_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_eb04e487786f_21 (x1 x2 x3 : Bool) :
    check_eb04e487786f_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_eb04e487786f_21, and_assoc]
example : (check_eb04e487786f_21 false false false, check_eb04e487786f_21 false false true, check_eb04e487786f_21 true false false) =
    (false, true, true) := by decide

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文
第二十七条　单位和个人违反本规定，擅自配置使用院前医疗急救救护车或者假冒院前医疗急救救护车提供院前医疗急救服务的，由市、县、自治县人民政府卫生健康主管部门予以取缔，没收违法所得及其药品、器械，并处二万元以上五万元以下罚款；非法安装标志灯具、警报器的，由公安机关交通管理部门强制拆除、收缴，并处五百元以上二千元以下罚款。
院前医疗急救机构违反本规定，擅自将院前医疗急救救护车挪作他用的，由市、县、自治县人民政府卫生健康主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款；造成严重后果的，处二万元以上五万元以下罚款，并对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_8e86b1c274aa_27 := inBand 50000 200000
theorem rule_8e86b1c274aa_27 (fen : Nat) :
    check_8e86b1c274aa_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8e86b1c274aa_27 49999, check_8e86b1c274aa_27 50000, check_8e86b1c274aa_27 200000, check_8e86b1c274aa_27 200001) =
    (false, true, true, false) := by decide

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文
第三十条　本规定自2025年11月1日起施行。
施行日 · 「本规定自2025年11月1日起施行。」
-/
def check_8e86b1c274aa_30 := reached 20251101
theorem rule_8e86b1c274aa_30 (d : Nat) (h : check_8e86b1c274aa_30 d) (later : Nat) (le : d ≤ later) :
    check_8e86b1c274aa_30 later := reached_later h le
example : ¬ check_8e86b1c274aa_30 20251031 ∧ check_8e86b1c274aa_30 20251101 := by
  unfold check_8e86b1c274aa_30 reached
  decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文
第二十条　用人单位与职工方，在对方提出协商要约后，应当自收到要约之日起15日内给予书面答复，无正当理由不得拒绝或拖延协商。有下列行为之一的，属于无正当理由拒绝或拖延协商：
（一）对于一方提出合理适当的协商内容、时间、地点和进行方式予以拒绝的；
（二）拒绝提供协商所需资料的。
任一情形 · 「有下列行为之一的，属于无正当理由拒绝或拖延协商：」
-/
def check_c4ae13643224_20 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c4ae13643224_20 (x1 x2 : Bool) :
    check_c4ae13643224_20 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c4ae13643224_20]
example : (check_c4ae13643224_20 false false, check_c4ae13643224_20 false true, check_c4ae13643224_20 true false) =
    (false, true, true) := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文
第二十一条　有下列情形之一的，用人单位或者职工方不得拒绝或者拖延协商：
（一）需要裁减人员20人以上（含20人）或者占用人单位职工总数10％以上（含10％）的；
（二）劳动纠纷导致5人以上（含5人）的群体性停工、上访的；
（三）生产过程中发现重大事故隐患或者严重职业危害的。
任一情形 · 「有下列情形之一的，用人单位或者职工方不得拒绝或者拖延协商：」
-/
def check_c4ae13643224_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c4ae13643224_21 (x1 x2 x3 : Bool) :
    check_c4ae13643224_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c4ae13643224_21, and_assoc]
example : (check_c4ae13643224_21 false false false, check_c4ae13643224_21 false false true, check_c4ae13643224_21 true false false) =
    (false, true, true) := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文
第三十条　劳动行政部门自收到集体合同文本之日起15日内未提出异议的，集体合同即行生效；提出异议的，劳动行政部门应当将审查意见书送达双方协商代表。双方协商代表对异议部分进行协商修改后，重新报送劳动行政部门进行合法性审查。
用人单位工会应当及时将生效的集体合同报送上级工会或者单位所在地的地方工会或行业工会备案。
日数余量 · 「自收到集体合同文本之日起15日内」
-/
def check_c4ae13643224_30 := remaining .day 15
theorem rule_c4ae13643224_30 (used : Nat) :
    (∃ r : Int, check_c4ae13643224_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c4ae13643224_30 .day 14, check_c4ae13643224_30 .day 15, check_c4ae13643224_30 .day 16, check_c4ae13643224_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文
第十八条　本规定自2022年7月1日起施行。
施行日 · 「本规定自2022年7月1日起施行。」
-/
def check_bd265aa28a01_18 := reached 20220701
theorem rule_bd265aa28a01_18 (d : Nat) (h : check_bd265aa28a01_18 d) (later : Nat) (le : d ≤ later) :
    check_bd265aa28a01_18 later := reached_later h le
example : ¬ check_bd265aa28a01_18 20220630 ∧ check_bd265aa28a01_18 20220701 := by
  unfold check_bd265aa28a01_18 reached
  decide

/- 《海南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f882b2f2a2b
原文
第十四条　本规定自2026年3月1日起施行。
施行日 · 「本规定自2026年3月1日起施行。」
-/
def check_9eab14b58129_14 := reached 20260301
theorem rule_9eab14b58129_14 (d : Nat) (h : check_9eab14b58129_14 d) (later : Nat) (le : d ≤ later) :
    check_9eab14b58129_14 later := reached_later h le
example : ¬ check_9eab14b58129_14 20260228 ∧ check_9eab14b58129_14 20260301 := by
  unfold check_9eab14b58129_14 reached
  decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文
第四十条　违反本条例第二十条规定，在饮用水水源准保护区有下列行为之一的，责令改正，并按照下列规定处以罚款；构成犯罪的，依法追究刑事责任：
（一）使用剧毒、高毒农药或者国家和本省禁止使用的其他有毒物质的，对个人处二千元以上三万元以下的罚款；对单位处十万元以上三十万元以下的罚款；
（二）进行毒鱼、炸鱼、电鱼等捕捞活动的，处一千元以上五万元以下的罚款；
（三）取土、采石、采砂或者其他采矿行为的，处五千元以上五万元以下的罚款。
罚款区间 · 「二千元以上三万元以下的罚款」
-/
def check_b5843ebd5bd0_40 := inBand 200000 3000000
theorem rule_b5843ebd5bd0_40 (fen : Nat) :
    check_b5843ebd5bd0_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (check_b5843ebd5bd0_40 199999, check_b5843ebd5bd0_40 200000, check_b5843ebd5bd0_40 3000000, check_b5843ebd5bd0_40 3000001) =
    (false, true, true, false) := by decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文
第四十一条　违反本条例第二十一条规定，在饮用水水源二级保护区有下列行为之一的，责令改正，并按照下列规定处以罚款；构成犯罪的，依法追究刑事责任：
（一）使用剧毒、高毒农药或者国家和本省禁止使用的其他有毒物质的，对个人处五千元以上五万元以下的罚款；对单位处二十万元以上五十万元以下的罚款；
（二）使用国家和本省限制使用农药的，对个人处二千元以上三万元以下的罚款；对单位处十万元以上三十万元以下的罚款；
（三）使用除本条第一项、第二项规定以外农药的，对个人处一万元以下的罚款；对单位处五万元以上十万元以下的罚款；
（四）进行毒鱼、炸鱼、电鱼等捕捞活动的，处二千元以上五万元以下的罚款；
（五）取土、采石、采砂或者其他采矿行为的，处二万元以上十万元以下的罚款；
（六）建造坟墓的，处每个墓穴五千元的罚款；
（七）丢弃或者掩埋动物尸体的，处一千元以上五千元以下的罚款；情节严重的，处五千元以上五万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_b5843ebd5bd0_41 := inBand 20000000 50000000
theorem rule_b5843ebd5bd0_41 (fen : Nat) :
    check_b5843ebd5bd0_41 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_b5843ebd5bd0_41 19999999, check_b5843ebd5bd0_41 20000000, check_b5843ebd5bd0_41 50000000, check_b5843ebd5bd0_41 50000001) =
    (false, true, true, false) := by decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文
第四十二条　违反本条例第二十二条规定，在饮用水水源一级保护区有下列行为之一的，责令改正，并按照下列规定处以罚款；构成犯罪的，依法追究刑事责任：
（一）使用剧毒、高毒农药或者国家和本省禁止使用的其他有毒物质的，对个人处一万元以上十万元以下的罚款；对单位处三十万元以上一百万元以下的罚款；
（二）使用国家和本省限制使用农药的，对个人处五千元以上五万元以下的罚款；对单位处二十万元以上四十万元以下的罚款；
（三）使用除本条第一项、第二项规定以外农药的，对个人处二千元以上三万元以下的罚款；对单位处十万元以上二十万元以下的罚款；
（四）进行毒鱼、炸鱼、电鱼等捕捞活动的，处五千元以上五万元以下的罚款；
（五）取土、采石、采砂或者其他采矿行为的，处五万元以上三十万元以下的罚款；
（六）建造坟墓的，处每个墓穴一万元的罚款；
（七）丢弃或者掩埋动物尸体，处二千元以上二万元以下的罚款；情节严重的，处二万元以上二十万元以下的罚款；
（八）使用化肥或者其他可能污染饮用水水体的化学物品的，处二千元以上二万元以下的罚款；
（九）放养畜禽、洗涤的，处五百元以上五千元以下的罚款；
（十）从事网箱养殖或者组织进行旅游、垂钓的，处二万元以上十万元以下的罚款；个人游泳、垂钓的，处五百元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b5843ebd5bd0_42 := inBand 1000000 10000000
theorem rule_b5843ebd5bd0_42 (fen : Nat) :
    check_b5843ebd5bd0_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b5843ebd5bd0_42 999999, check_b5843ebd5bd0_42 1000000, check_b5843ebd5bd0_42 10000000, check_b5843ebd5bd0_42 10000001) =
    (false, true, true, false) := by decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文
第四十三条　违反本条例第二十一条、第二十二条规定，船舶向饮用水水源保护区内的水体排放残油、废油、垃圾或者违反规定排放含油污水、生活污水等污染物的，责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b5843ebd5bd0_43 := inBand 1000000 10000000
theorem rule_b5843ebd5bd0_43 (fen : Nat) :
    check_b5843ebd5bd0_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b5843ebd5bd0_43 999999, check_b5843ebd5bd0_43 1000000, check_b5843ebd5bd0_43 10000000, check_b5843ebd5bd0_43 10000001) =
    (false, true, true, false) := by decide

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文
第十五条　有下列情形之一的，国际船舶登记机构不予登记并书面告知理由：
（一）申请人不能提供权利取得证明文件或者申请登记事项与权利取得证明文件不一致的；
（二）第三人主张存在尚未解决的权属争议且能提供证据的；
（三）申请登记事项与已签发的登记证书内容相冲突的；
（四）违反法律、行政法规规定的。
任一情形 · 「有下列情形之一的，国际船舶登记机构不予登记并书面告知理由：」
-/
def check_b4a055744cc3_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b4a055744cc3_15 (x1 x2 x3 x4 : Bool) :
    check_b4a055744cc3_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b4a055744cc3_15, and_assoc]
example : (check_b4a055744cc3_15 false false false false, check_b4a055744cc3_15 false false false true, check_b4a055744cc3_15 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
