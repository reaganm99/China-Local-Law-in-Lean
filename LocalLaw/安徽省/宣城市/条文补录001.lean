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

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文
第二十五条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《宣城日报》上全文公布，并在《宣城市人民代表大会常务委员会公报》上全文刊登。
在《宣城市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_abeffa6fad7c_25 := remaining .day 20
theorem rule_abeffa6fad7c_25 (used : Nat) :
    (∃ r : Int, check_abeffa6fad7c_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_abeffa6fad7c_25 .day 19, check_abeffa6fad7c_25 .day 20, check_abeffa6fad7c_25 .day 21, check_abeffa6fad7c_25 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文
第三十二条　本规定自2016年5月1日起施行。
施行日 · 「本规定自2016年5月1日起施行。」
-/
def check_abeffa6fad7c_32 := reached 20160501
theorem rule_abeffa6fad7c_32 (d : Nat) (h : check_abeffa6fad7c_32 d) (later : Nat) (le : d ≤ later) :
    check_abeffa6fad7c_32 later := reached_later h le
example : ¬ check_abeffa6fad7c_32 20160430 ∧ check_abeffa6fad7c_32 20160501 := by
  unfold check_abeffa6fad7c_32 reached
  decide

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文
第十九条　传统村落保护范围内，禁止下列行为：
（一）开山、采石、开矿、毁林开荒等破坏传统格局和传统风貌的行为；
（二）破坏、占用保护发展规划确定保留的园林绿地、河塘水系、路桥涵垣等；
（三）修建或者利用现有设施生产、储存易燃、易爆、剧毒、放射性、腐蚀性和高致病性物品；
（四）违反国家有关规定，拆除、迁建传统建筑；
（五）违反国家有关规定，拆卸或者损坏传统建筑构件；
（六）在传统建筑上刻划、涂污；
（七）破坏、侵占与非物质文化遗产直接关联的实物、场所；
（八）法律、法规禁止的其他行为。
禁止行为 · 「传统村落保护范围内，禁止下列行为：」
-/
def check_e9ff96859dd0_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e9ff96859dd0_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e9ff96859dd0_19 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e9ff96859dd0_19, and_assoc]
example : (check_e9ff96859dd0_19 false false false false false false false false, check_e9ff96859dd0_19 false false false false false false false true, check_e9ff96859dd0_19 true false false false false false false false) =
    (false, true, true) := by decide

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文
第三十二条　违反本条例第十四条规定，擅自设置、移动、涂改或者损毁标志牌的，由县（市、区）人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，对单位处两千元以上一万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「两千元以上一万元以下的罚款」
-/
def check_e9ff96859dd0_32 := inBand 200000 1000000
theorem rule_e9ff96859dd0_32 (fen : Nat) :
    check_e9ff96859dd0_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e9ff96859dd0_32 199999, check_e9ff96859dd0_32 200000, check_e9ff96859dd0_32 1000000, check_e9ff96859dd0_32 1000001) =
    (false, true, true, false) := by decide

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文
第三十三条　违反本条例第十七条、第十八条规定，在传统村落核心保护范围和建设控制地带内外装修、外装饰和修缮建筑物、构筑物，或者在核心保护范围内设置标识、户外广告，不符合传统村落保护发展规划要求，与传统村落整体风貌不相协调的，由县（市、区）人民政府住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，对单位处五百元以上两千元以下的罚款，对个人处一百元以上五百元以下的罚款；造成严重后果的，对单位处两千元以上一万元以下的罚款，对个人处五百元以上两千元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_e9ff96859dd0_33 := inBand 10000 50000
theorem rule_e9ff96859dd0_33 (fen : Nat) :
    check_e9ff96859dd0_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_e9ff96859dd0_33 9999, check_e9ff96859dd0_33 10000, check_e9ff96859dd0_33 50000, check_e9ff96859dd0_33 50001) =
    (false, true, true, false) := by decide

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文
第三十四条　违反本条例第十九条第四项、第五项规定，擅自拆除、迁建传统建筑，拆卸或者损坏传统建筑构件的，由县（市、区）人民政府住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，对单位处两千元以上一万元以下的罚款，对个人处五百元以上两千元以下的罚款；造成严重后果的，对单位处一万元以上五万元以下的罚款，对个人处两千元以上一万元以下的罚款。
违反本条例第十九条第六项规定，在传统建筑上刻划、涂污的，由县（市、区）人民政府住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，处五十元的罚款。
罚款区间 · 「五百元以上两千元以下的罚款」
-/
def check_e9ff96859dd0_34 := inBand 50000 200000
theorem rule_e9ff96859dd0_34 (fen : Nat) :
    check_e9ff96859dd0_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e9ff96859dd0_34 49999, check_e9ff96859dd0_34 50000, check_e9ff96859dd0_34 200000, check_e9ff96859dd0_34 200001) =
    (false, true, true, false) := by decide

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文
第三十五条　违反本条例规定，市、县（市、区）人民政府及其相关部门、乡（镇）人民政府及其工作人员在传统村落保护中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照法定程序组织编制或者擅自修改传统村落保护发展规划的；
（二）不依法履行审批职责的；
（三）不依法履行监督管理职责的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，市、县（市、区）人民政府及其相关部门、乡（镇）人民政府及其工作人员在传统村落保护中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_e9ff96859dd0_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e9ff96859dd0_35 (x1 x2 x3 x4 : Bool) :
    check_e9ff96859dd0_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e9ff96859dd0_35, and_assoc]
example : (check_e9ff96859dd0_35 false false false false, check_e9ff96859dd0_35 false false false true, check_e9ff96859dd0_35 true false false false) =
    (false, true, true) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第十七条　业主委员会委员应当符合下列条件：
（一）本物业管理区域内的自然人业主或者单位业主代表；
（二）具有完全民事行为能力；
（三）遵守业主大会的决定、管理规约、业主大会议事规则，履行业主义务；
（四）热心公益事业，责任心强，公正廉洁；
（五）身体健康，具有一定的组织协调能力和必要的工作时间；
（六）本人、配偶及其直系亲属未在为本物业管理区域提供物业服务的企业任职或者有其他利害关系。
全部条件 · 「业主委员会委员应当符合下列条件：」
-/
def check_dab41733de86_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_dab41733de86_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_dab41733de86_17 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_dab41733de86_17, and_assoc]
example : (check_dab41733de86_17 true true true true true true, check_dab41733de86_17 true true true true true false, check_dab41733de86_17 false true true true true true) =
    (true, false, false) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第二十五条　业主认为业主大会、业主委员会作出的决定违反法律、法规规定的，可以向县（市、区）人民政府物业管理行政主管部门或者乡镇人民政府、街道办事处书面提出撤销申请。
县（市、区）人民政府物业管理行政主管部门、乡镇人民政府、街道办事处应当在接到申请之日起十五个工作日内将审查结果书面告知申请人；业主大会、业主委员会作出的决定违反法律、法规的，应当责令其限期改正或者撤销其决定并通告全体业主。
工作日数余量 · 「十五个工作日内」
-/
def check_dab41733de86_25 := remaining .workday 15
theorem rule_dab41733de86_25 (used : Nat) :
    (∃ r : Int, check_dab41733de86_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_dab41733de86_25 .workday 14, check_dab41733de86_25 .workday 15, check_dab41733de86_25 .workday 16, check_dab41733de86_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第三十五条　物业服务企业应当严格遵守法律、法规的规定和物业服务合同的约定，提供相应的服务，不得有下列行为：
（一）擅自改变物业服务用房或者共用部位、场地以及共用设施设备的用途；
（二）擅自占用、挖掘物业管理区域内道路或者场地，损害业主共同利益；
（三）擅自利用物业共用部位、场地和共用设施设备进行经营；
（四）物业服务合同终止时，拒不退出或者不按照规定交接查验或者移交有关财物、资料；
（五）违反物业服务合同约定降低物业服务标准或者减少服务项目；
（六）以强制停水、停电等方式催交物业费；
（七）擅自扩大收费范围、提高收费标准、重复收费；
（八）其他损害业主权益的情形。
禁止行为 · 「物业服务企业应当严格遵守法律、法规的规定和物业服务合同的约定，提供相应的服务，不得有下列行为：」
-/
def check_dab41733de86_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_dab41733de86_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_dab41733de86_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_dab41733de86_35, and_assoc]
example : (check_dab41733de86_35 false false false false false false false false, check_dab41733de86_35 false false false false false false false true, check_dab41733de86_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第五十三条　发生下列危及安全情形之一，需要使用物业专项维修资金的，由业主委员会、相关业主提出应急处置方案，或者物业服务企业提出建议，经业主委员会、相关业主同意，并报物业专项维修资金代管或者监管部门审核后，直接申请使用：
（一）屋面、外墙体防水损坏造成渗漏的；
（二）电梯故障危及人身安全的；
（三）消防设施损坏的；
（四）公共护（围）栏破损严重，危及人身、财产安全的；
（五）楼体外立面有脱落危险的；
（六）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍，危及人身、财产安全的；
（七）二次供水设施损坏的；
（八）其他危及房屋安全的情形。
应急维修费用应当向业主公示，并从相关业主的物业专项维修资金分户账中按照专有面积分摊列支。
物业所在地县（市、区）物业专项维修资金代管或者监管部门应当在收到申请后两个工作日内完成审核工作。
工作日数余量 · 「两个工作日内」
-/
def check_dab41733de86_53 := remaining .workday 2
theorem rule_dab41733de86_53 (used : Nat) :
    (∃ r : Int, check_dab41733de86_53 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_dab41733de86_53 .workday 1, check_dab41733de86_53 .workday 2, check_dab41733de86_53 .workday 3, check_dab41733de86_53 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第五十五条　物业管理相关部门应当在物业管理区域内显著位置公布投诉、举报受理方式。单位和个人可以通过公布的投诉、举报受理方式，对物业管理的违法违规行为投诉、举报。
有关单位在接到投诉、举报后应当登记，属于本单位职权范围的事项，应当受理，并在五个工作日内回复处理情况；不属于本单位职权范围的事项，应当及时移交有权单位。接受移交单位对管辖权有异议的，由物业所在地市、县（市、区）人民政府指定管辖，不得再移交。对于十名以上业主联名、业主委员会、居（村）民委员会或者物业服务企业投诉、举报的违法违规行为，有关部门应当自收到投诉之日起十五日内进行调查、处理，并将调查或者处理结果答复投诉人。
行政执法单位进入物业管理区域开展执法工作的，物业服务企业、业主委员会应当提供便利。
工作日数余量 · 「五个工作日内」
-/
def check_dab41733de86_55 := remaining .workday 5
theorem rule_dab41733de86_55 (used : Nat) :
    (∃ r : Int, check_dab41733de86_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_dab41733de86_55 .workday 4, check_dab41733de86_55 .workday 5, check_dab41733de86_55 .workday 6, check_dab41733de86_55 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第五十六条　违反本条例第二十八条规定，建设单位未按照要求配置物业服务用房的，由物业管理行政主管部门责令限期改正，给予警告，没收违法所得，并处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_dab41733de86_56 := inBand 20000000 50000000
theorem rule_dab41733de86_56 (fen : Nat) :
    check_dab41733de86_56 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_dab41733de86_56 19999999, check_dab41733de86_56 20000000, check_dab41733de86_56 50000000, check_dab41733de86_56 50000001) =
    (false, true, true, false) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第五十七条　违反本条例第三十五条第一项、第二项、第三项规定，由物业管理行政主管部门责令限期改正，给予警告，并处五万元以上二十万元以下罚款；有收益的，所得收益用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_dab41733de86_57 := inBand 5000000 20000000
theorem rule_dab41733de86_57 (fen : Nat) :
    check_dab41733de86_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_dab41733de86_57 4999999, check_dab41733de86_57 5000000, check_dab41733de86_57 20000000, check_dab41733de86_57 20000001) =
    (false, true, true, false) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第五十八条　违反本条例第三十七条第三项、第四项、第五项规定，物业服务企业未公示相关信息的，由物业管理行政主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_dab41733de86_58 := inBand 100000 500000
theorem rule_dab41733de86_58 (fen : Nat) :
    check_dab41733de86_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_dab41733de86_58 99999, check_dab41733de86_58 100000, check_dab41733de86_58 500000, check_dab41733de86_58 500001) =
    (false, true, true, false) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第六十条　违反本条例第四十九条第二款规定，建设单位不履行保修义务或者拖延履行保修义务的，由建设行政主管部门责令改正，处十万元以上二十万元以下罚款，并对在保修期内因质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_dab41733de86_60 := inBand 10000000 20000000
theorem rule_dab41733de86_60 (fen : Nat) :
    check_dab41733de86_60 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_dab41733de86_60 9999999, check_dab41733de86_60 10000000, check_dab41733de86_60 20000000, check_dab41733de86_60 20000001) =
    (false, true, true, false) := by decide

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文
第六十三条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_dab41733de86_63 := reached 20191001
theorem rule_dab41733de86_63 (d : Nat) (h : check_dab41733de86_63 d) (later : Nat) (le : d ≤ later) :
    check_dab41733de86_63 later := reached_later h le
example : ¬ check_dab41733de86_63 20190930 ∧ check_dab41733de86_63 20191001 := by
  unfold check_dab41733de86_63 reached
  decide

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文
第十三条　养犬依法实行登记制度，未办理登记手续的不得养犬。养犬人应当按照规定定期免疫接种狂犬病疫苗，在取得狂犬病免疫证明后三十日内携带免疫证明，到养犬登记服务场所办理犬只登记。
公安机关对犬只实行犬牌管理制度。
公安机关和农业农村部门应当为犬只登记和狂犬病免疫提供便民服务，实现犬只登记和免疫在同一场所办理。
公安机关应当建立养犬管理信息平台，与相关部门实行信息共享，实现养犬网上登记。
日数余量 · 「三十日内」
-/
def check_0785eb40962d_13 := remaining .day 30
theorem rule_0785eb40962d_13 (used : Nat) :
    (∃ r : Int, check_0785eb40962d_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0785eb40962d_13 .day 29, check_0785eb40962d_13 .day 30, check_0785eb40962d_13 .day 31, check_0785eb40962d_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文
第十九条　违反本条例规定，有下列行为之一的，由公安机关按照下列规定处理：
（一）违反本条例第十条第一款，饲养犬只超过一只的，责令限期改正，给予警告；逾期未改正的，按照超过的养犬数量，处每只五百元以上一千元以下罚款；
（二）违反本条例第十条第二款，饲养列入禁养名录的烈性犬、大型犬的，责令限期改正，给予警告；逾期未改正的，没收禁养犬只；
（三）违反本条例第十三条第一款，未办理养犬登记的，责令限期改正，给予警告；逾期未改正的，对个人处二百元以上五百元以下罚款；对单位处一千元以上五千元以下罚款；
（四）违反本条例第十六条第二款，携带烈性犬、大型犬进入重点管理区或者携带单位饲养的烈性犬、大型犬离开饲养场所的，责令立即改正，拒不改正的，对个人处一百元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关按照下列规定处理：」
-/
def check_0785eb40962d_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0785eb40962d_19 (x1 x2 x3 x4 : Bool) :
    check_0785eb40962d_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0785eb40962d_19, and_assoc]
example : (check_0785eb40962d_19 false false false false, check_0785eb40962d_19 false false false true, check_0785eb40962d_19 true false false false) =
    (false, true, true) := by decide

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文
第二十条　违反本条例规定，有下列行为之一的，由城市管理部门按照下列规定处理：
（一）违反本条例第十五条第一项，在居民区楼道、架空层、绿地、非经营性车场车库等业主共有部位、设施养犬的，责令限期改正；逾期未改正的，处二百元以上五百元以下罚款；
（二）违反本条例第十五条第五项，携带犬只外出未佩戴犬牌，未使用犬绳牵引，未为烈性犬、大型犬佩戴嘴套的，责令改正；拒不改正的，可以处五十元以上二百元以下罚款；
（三）违反本条例第十五条第五项，未即时清除犬只粪便的，处五十元以上二百元以下罚款；
（四）违反本条例第十五条第七项、第八项，携带犬只进入室内公共场所和设置有犬只禁入标志的室外公共场所、乘坐公共交通工具的，处五十元以上一百元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理部门按照下列规定处理：」
-/
def check_0785eb40962d_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0785eb40962d_20 (x1 x2 x3 x4 : Bool) :
    check_0785eb40962d_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0785eb40962d_20, and_assoc]
example : (check_0785eb40962d_20 false false false false, check_0785eb40962d_20 false false false true, check_0785eb40962d_20 true false false false) =
    (false, true, true) := by decide

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文
第二十二条　本条例施行前重点管理区内饲养的属于禁养名录的烈性犬、大型犬，已办理登记的，可以继续饲养，但应当遵守本条例规定；未办理登记的，养犬人应当自本条例施行之日起三十日内妥善处置或者送交犬只收留场所。
本条例实施前重点管理区内饲养的超过限养数量的犬只，在本条例实施之日起三十日内凭有效的狂犬病免疫证明，依法补办养犬登记后，可以继续饲养。
日数余量 · 「自本条例施行之日起三十日内」
-/
def check_0785eb40962d_22 := remaining .day 30
theorem rule_0785eb40962d_22 (used : Nat) :
    (∃ r : Int, check_0785eb40962d_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0785eb40962d_22 .day 29, check_0785eb40962d_22 .day 30, check_0785eb40962d_22 .day 31, check_0785eb40962d_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文
第二十三条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_0785eb40962d_23 := reached 20240301
theorem rule_0785eb40962d_23 (d : Nat) (h : check_0785eb40962d_23 d) (later : Nat) (le : d ≤ later) :
    check_0785eb40962d_23 later := reached_later h le
example : ¬ check_0785eb40962d_23 20240229 ∧ check_0785eb40962d_23 20240301 := by
  unfold check_0785eb40962d_23 reached
  decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第五十二条　违反本条例第十五条第二项、第三项、第四项规定的，由城市管理部门责令改正，可以处一千元以上五千元以下罚款；情节严重的，可以处五千元以上两万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_48202f8019e7_52 := inBand 100000 500000
theorem rule_48202f8019e7_52 (fen : Nat) :
    check_48202f8019e7_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_48202f8019e7_52 99999, check_48202f8019e7_52 100000, check_48202f8019e7_52 500000, check_48202f8019e7_52 500001) =
    (false, true, true, false) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第五十三条　违反本条例第十八条第一项、第二项规定的，由城市管理部门责令改正，对单位处一万元以上三万元以下罚款；对个人处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十八条第三项规定的，由城市管理部门责令改正，可以处一万元以上三万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_48202f8019e7_53 := inBand 20000 100000
theorem rule_48202f8019e7_53 (fen : Nat) :
    check_48202f8019e7_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_48202f8019e7_53 19999, check_48202f8019e7_53 20000, check_48202f8019e7_53 100000, check_48202f8019e7_53 100001) =
    (false, true, true, false) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第五十五条　违反本条例第二十三条第一款规定，擅自占用城市绿化用地的，由城市管理部门责令限期退还、恢复原状，可以并处所占绿地面积每平方米五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十三条第二款规定，擅自砍伐树木的，由城市管理部门责令停止违法行为，按照规定补植树木或者采取其他补救措施，可以并处每棵一千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_48202f8019e7_55 := inBand 50000 100000
theorem rule_48202f8019e7_55 (fen : Nat) :
    check_48202f8019e7_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_48202f8019e7_55 49999, check_48202f8019e7_55 50000, check_48202f8019e7_55 100000, check_48202f8019e7_55 100001) =
    (false, true, true, false) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第五十六条　违反本条例第二十四条规定行为之一的，由城市管理部门责令改正；拒不改正的，可以处五十元以上二百元以下罚款；属于集体活动的，对活动的组织者可以处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_48202f8019e7_56 := inBand 5000 20000
theorem rule_48202f8019e7_56 (fen : Nat) :
    check_48202f8019e7_56 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_48202f8019e7_56 4999, check_48202f8019e7_56 5000, check_48202f8019e7_56 20000, check_48202f8019e7_56 20001) =
    (false, true, true, false) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第五十七条　违反本条例第二十五条第一款规定，不履行卫生责任区清扫保洁义务的，由城市管理部门责令纠正违法行为，采取补救措施，可以给予警告，并可以处两百元以上一千元以下罚款。
罚款区间 · 「两百元以上一千元以下罚款」
-/
def check_48202f8019e7_57 := inBand 20000 100000
theorem rule_48202f8019e7_57 (fen : Nat) :
    check_48202f8019e7_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_48202f8019e7_57 19999, check_48202f8019e7_57 20000, check_48202f8019e7_57 100000, check_48202f8019e7_57 100001) =
    (false, true, true, false) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第五十八条　违反本条例第二十七条第一款规定的，由城市管理部门责令改正；拒不改正的，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_48202f8019e7_58 := inBand 5000 20000
theorem rule_48202f8019e7_58 (fen : Nat) :
    check_48202f8019e7_58 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_48202f8019e7_58 4999, check_48202f8019e7_58 5000, check_48202f8019e7_58 20000, check_48202f8019e7_58 20001) =
    (false, true, true, false) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第五十九条　建筑垃圾运输企业有下列情形之一的，由城市管理部门吊销其建筑垃圾处置核准资质证书：
（一）运输车辆在作业过程中严重违法，发生重大事故，致人重伤、死亡或者使公私财产遭受重大损失的；
（二）伪造建筑垃圾处置核准证件的；
（三）承接未办理建筑垃圾处置核准手续的项目，擅自运输建筑垃圾，情节严重的；
（四）将建筑垃圾倾倒在规定场地之外，情节严重的；
（五）在运输中不配合执法人员的检查和管理，有暴力抗法行为，情节严重的。
任一情形 · 「建筑垃圾运输企业有下列情形之一的，由城市管理部门吊销其建筑垃圾处置核准资质证书：」
-/
def check_48202f8019e7_59 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_48202f8019e7_59 (x1 x2 x3 x4 x5 : Bool) :
    check_48202f8019e7_59 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_48202f8019e7_59, and_assoc]
example : (check_48202f8019e7_59 false false false false false, check_48202f8019e7_59 false false false false true, check_48202f8019e7_59 true false false false false) =
    (false, true, true) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第六十一条　违反本条例第三十四条第二项规定的，由公安机关消防机构责令改正，对单位处五千元以上五万元以下罚款；对个人处警告或者五百元以下罚款。
违反本条例第三十四条第三项规定的，由公安机关给予警告或者处五十元以下罚款。
违反本条例第三十四条第四项规定的，由城市管理部门责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_48202f8019e7_61 := inBand 500000 5000000
theorem rule_48202f8019e7_61 (fen : Nat) :
    check_48202f8019e7_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_48202f8019e7_61 499999, check_48202f8019e7_61 500000, check_48202f8019e7_61 5000000, check_48202f8019e7_61 5000001) =
    (false, true, true, false) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第六十二条　违反本条例第三十五条第一款规定，将批准建成或者投入使用的停车场停止使用或者改作他用的，由城市管理部门责令改正；拒不改正的，可以处二万元以上十万元以下罚款。
违反本条例第三十五条第二款规定，未将停车信息纳入城市公共停车信息系统的，由城市管理部门责令改正；拒不改正的，可以处五千元以上二万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_48202f8019e7_62 := inBand 2000000 10000000
theorem rule_48202f8019e7_62 (fen : Nat) :
    check_48202f8019e7_62 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_48202f8019e7_62 1999999, check_48202f8019e7_62 2000000, check_48202f8019e7_62 10000000, check_48202f8019e7_62 10000001) =
    (false, true, true, false) := by decide

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文
第六十三条　违反本条例第三十七条第一款规定，在禁止的区域燃放烟花爆竹的，由公安机关责令停止燃放，处二百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
违反本条例第三十七条第二款规定，未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_48202f8019e7_63 := inBand 20000 50000
theorem rule_48202f8019e7_63 (fen : Nat) :
    check_48202f8019e7_63 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_48202f8019e7_63 19999, check_48202f8019e7_63 20000, check_48202f8019e7_63 50000, check_48202f8019e7_63 50001) =
    (false, true, true, false) := by decide

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文
第三十条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_045075261cb0_30 := reached 20230301
theorem rule_045075261cb0_30 (d : Nat) (h : check_045075261cb0_30 d) (later : Nat) (le : d ≤ later) :
    check_045075261cb0_30 later := reached_later h le
example : ¬ check_045075261cb0_30 20230228 ∧ check_045075261cb0_30 20230301 := by
  unfold check_045075261cb0_30 reached
  decide

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文
第二十九条　违反本条例第十三条的规定，施工单位在施工过程中，对周围景物、水体、林草植被和地形地貌造成破坏的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上五万元以下罚款；情节严重的，并处五万元以上十万元以下罚款；逾期未恢复原状或者采取有效措施的，由风景区管理机构责令停止施工。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_44669932dc69_29 := inBand 2000000 5000000
theorem rule_44669932dc69_29 (fen : Nat) :
    check_44669932dc69_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_44669932dc69_29 1999999, check_44669932dc69_29 2000000, check_44669932dc69_29 5000000, check_44669932dc69_29 5000001) =
    (false, true, true, false) := by decide

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文
第三十条　违反本条例第十六条第二款的规定，有下列行为之一的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处罚款：
（一）擅自采伐林木的，处所伐林木价值三倍以上五倍以下罚款；
（二）擅自采挖苗木、药材，情节严重的，处所采挖苗木、药材价值二倍以上五倍以下罚款。
任一情形 · 「违反本条例第十六条第二款的规定，有下列行为之一的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处罚款：」
-/
def check_44669932dc69_30 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_44669932dc69_30 (x1 x2 : Bool) :
    check_44669932dc69_30 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_44669932dc69_30]
example : (check_44669932dc69_30 false false, check_44669932dc69_30 false true, check_44669932dc69_30 true false) =
    (false, true, true) := by decide

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文
第三十二条　违反本条例第二十五条第一款、第二款的规定，不遵守风景区游览秩序、安全制度等有关管理规定，或者擅自进入未开发开放区域进行游览、探险等影响风景区资源安全和人身安全的活动的，由风景区管理机构责令改正；拒不改正的，给予警告或者二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_44669932dc69_32 := inBand 20000 100000
theorem rule_44669932dc69_32 (fen : Nat) :
    check_44669932dc69_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_44669932dc69_32 19999, check_44669932dc69_32 20000, check_44669932dc69_32 100000, check_44669932dc69_32 100001) =
    (false, true, true, false) := by decide

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文
第三十三条　违反本条例第二十六条第（一）（三）（四）项的规定，有下列行为之一的，由风景区管理机构责令改正、恢复原状或者采取其他补救措施，按照以下规定处罚：
（一）攀折林木，损坏绿地，擅自挖掘竹笋、树根或者采摘花果的，处五十元以上二百元以下罚款；情节严重的，处二百元以上五百元以下罚款；
（二）损毁园林建筑、雕塑以及界桩、标牌、座椅、垃圾箱等公共设施的，处一百元以上五百元以下罚款；情节严重的，处五百元以上二千元以下罚款；
（三）倾倒建筑垃圾、工程渣土的，对单位处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款；对个人处二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_44669932dc69_33 := inBand 5000 20000
theorem rule_44669932dc69_33 (fen : Nat) :
    check_44669932dc69_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_44669932dc69_33 4999, check_44669932dc69_33 5000, check_44669932dc69_33 20000, check_44669932dc69_33 20001) =
    (false, true, true, false) := by decide

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文
第三十四条　违反本条例第二十六条第（六）（七）（八）（九）项的规定，有下列行为之一的，由风景区管理机构责令改正，给予警告，可以并处罚款；造成损失的，应当依法予以赔偿：
（一）乱扔瓜果皮核、食品包装物和其他杂物的，处五十元罚款；
（二）垂钓或者破坏水生植物的，处五十元以上二百元以下罚款；
（三）在非指定区域吸烟、烧香燃烛的，处五十元以上二百元以下罚款；
（四）擅自在林区内野外用火的，对个人处二百元以上一千元以下罚款；情节严重的，处一千元以上三千元以下罚款；对单位处一万元以上五万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_44669932dc69_34 := inBand 20000 100000
theorem rule_44669932dc69_34 (fen : Nat) :
    check_44669932dc69_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_44669932dc69_34 19999, check_44669932dc69_34 20000, check_44669932dc69_34 100000, check_44669932dc69_34 100001) =
    (false, true, true, false) := by decide

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文
第三十五条　违反本条例第二十七条第一款的规定，个人在风景区内进行私埋乱葬、修坟立碑等破坏景观、植被、地形地貌的活动的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_44669932dc69_35 := inBand 200000 1000000
theorem rule_44669932dc69_35 (fen : Nat) :
    check_44669932dc69_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_44669932dc69_35 199999, check_44669932dc69_35 200000, check_44669932dc69_35 1000000, check_44669932dc69_35 1000001) =
    (false, true, true, false) := by decide

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文
第三十九条　违反本条例第七条第四项规定，开展广场舞、露天演唱等户外活动制造噪声干扰他人正常生活、工作和学习的，由公安机关对组织者给予警告；警告后不改正的，处二百元以上五百元以下罚款。
违反本条例第七条第五项规定，从建筑物、构筑物内向外抛掷物品的，由城市管理部门或者县（市、区）人民政府确定的其他行政主管部门给予警告；警告后不改正的，处五十元以上二百元以下罚款；情节严重的，处二百元以上一千元以下罚款。
违反本条例第七条第七项规定，携带犬只（导盲犬除外）乘坐公共交通工具、进入室内公共场所和设有禁入标志的室外公共场所的，由城市管理部门处五十元以上一百元以下罚款；携犬等宠物出户未能及时清除粪便，影响环境卫生的，由城市管理部门处五十元以上二百元以下罚款；携犬出户未使用束犬链（绳）牵领的，由城市管理部门责令改正；拒不改正的，可以处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_ee2f43aacf4d_39 := inBand 20000 50000
theorem rule_ee2f43aacf4d_39 (fen : Nat) :
    check_ee2f43aacf4d_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_ee2f43aacf4d_39 19999, check_ee2f43aacf4d_39 20000, check_ee2f43aacf4d_39 50000, check_ee2f43aacf4d_39 50001) =
    (false, true, true, false) := by decide

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文
第二十二条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_ceaa559ef4f6_22 := reached 20250301
theorem rule_ceaa559ef4f6_22 (d : Nat) (h : check_ceaa559ef4f6_22 d) (later : Nat) (le : d ≤ later) :
    check_ceaa559ef4f6_22 later := reached_later h le
example : ¬ check_ceaa559ef4f6_22 20250228 ∧ check_ceaa559ef4f6_22 20250301 := by
  unfold check_ceaa559ef4f6_22 reached
  decide

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文
第十九条　违反本条例第七条第一款第三项、第十五条第二款规定，通过更改软件程序、变动硬件设施、设置密码等手段设置技术障碍，影响电梯正常运行、修理、维护保养、检验、检测的，由市场监督管理部门责令限期改正；逾期未改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_4bb4480c8135_19 := inBand 2000000 10000000
theorem rule_4bb4480c8135_19 (fen : Nat) :
    check_4bb4480c8135_19 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_4bb4480c8135_19 1999999, check_4bb4480c8135_19 2000000, check_4bb4480c8135_19 10000000, check_4bb4480c8135_19 10000001) =
    (false, true, true, false) := by decide

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文
第二十条　违反本条例第十三条第三款规定，电梯安全评估机构出具虚假评估结论的，由市场监督管理部门责令改正，处五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_4bb4480c8135_20 := inBand 5000000 20000000
theorem rule_4bb4480c8135_20 (fen : Nat) :
    check_4bb4480c8135_20 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_4bb4480c8135_20 4999999, check_4bb4480c8135_20 5000000, check_4bb4480c8135_20 20000000, check_4bb4480c8135_20 20000001) =
    (false, true, true, false) := by decide

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文
第二十一条　违反本条例第十五条第一款第六项规定，未告知电梯使用单位在故障排除前停用电梯的，由市场监督管理部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_4bb4480c8135_21 := inBand 1000000 3000000
theorem rule_4bb4480c8135_21 (fen : Nat) :
    check_4bb4480c8135_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4bb4480c8135_21 999999, check_4bb4480c8135_21 1000000, check_4bb4480c8135_21 3000000, check_4bb4480c8135_21 3000001) =
    (false, true, true, false) := by decide

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文
第十八条　禁止在灌区渠道内从事下列行为：
（一）放养畜禽、旅游、游泳、人工养殖等可能污染水体的；
（二）电鱼、毒鱼、炸鱼等破坏水生态和污染水体的；
（三）其他影响渠道水质安全的行为。
禁止行为 · 「禁止在灌区渠道内从事下列行为：」
-/
def check_0ce4f9a2b610_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0ce4f9a2b610_18 (x1 x2 x3 : Bool) :
    check_0ce4f9a2b610_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0ce4f9a2b610_18, and_assoc]
example : (check_0ce4f9a2b610_18 false false false, check_0ce4f9a2b610_18 false false true, check_0ce4f9a2b610_18 true false false) =
    (false, true, true) := by decide

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文
第二十七条　违反本条例第十七条第一款第一项、第二项、第三项、第四项规定的，责令停止违法行为，限期清除障碍或者采取其他补救措施；逾期不清障的，处一万元以上五万元以下的罚款;有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_0ce4f9a2b610_27 := inBand 1000000 5000000
theorem rule_0ce4f9a2b610_27 (fen : Nat) :
    check_0ce4f9a2b610_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0ce4f9a2b610_27 999999, check_0ce4f9a2b610_27 1000000, check_0ce4f9a2b610_27 5000000, check_0ce4f9a2b610_27 5000001) =
    (false, true, true, false) := by decide

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文
第二十八条　违反本条例第十八条第一项规定，放养畜禽、旅游、游泳、人工养殖等可能污染水体的，责令停止违法行为，恢复原状或者采取其他补救措施，可以处二百元以上一千元以下的罚款；既不恢复原状也不采取其他补救措施的，处一千元以上五千元以下的罚款。
违反本条例第十八条第二项规定,电鱼、毒鱼、炸鱼等破坏水生态和污染水体的，没收渔获物和违法所得，并处二千元以上一万元以下的罚款；情节严重的，并处一万元以上五万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_0ce4f9a2b610_28 := inBand 20000 100000
theorem rule_0ce4f9a2b610_28 (fen : Nat) :
    check_0ce4f9a2b610_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0ce4f9a2b610_28 19999, check_0ce4f9a2b610_28 20000, check_0ce4f9a2b610_28 100000, check_0ce4f9a2b610_28 100001) =
    (false, true, true, false) := by decide

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文
第二十九条　违反本条例第十九条规定，干扰和阻碍水利工程管理单位正常工作或者非水利工程管理单位人员操作水利工程设备的，责令其纠正违法行为、赔偿损失、采取补救措施。属于非经营性行为的，可以处二百元以上一千元以下的罚款；属于经营性行为的，可以处五百元以上二千元以下的罚款，情节严重的，处二千元以上一万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_0ce4f9a2b610_29 := inBand 20000 100000
theorem rule_0ce4f9a2b610_29 (fen : Nat) :
    check_0ce4f9a2b610_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0ce4f9a2b610_29 19999, check_0ce4f9a2b610_29 20000, check_0ce4f9a2b610_29 100000, check_0ce4f9a2b610_29 100001) =
    (false, true, true, false) := by decide

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文
第十六条　在宣纸文化生态保护区内，禁止从事下列行为：
（一）擅自采石、挖砂、取土、采矿；
（二）擅自砍伐林木，毁林开垦；
（三）建设畜禽养殖场、养殖小区；
（四）擅自设置排污口；
（五）擅自占用、填堵、围圈、覆盖水域或者挖掘河道；
（六）其他影响宣纸制作水源水质的行为。
禁止行为 · 「在宣纸文化生态保护区内，禁止从事下列行为：」
-/
def check_408092141103_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_408092141103_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_408092141103_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_408092141103_16, and_assoc]
example : (check_408092141103_16 false false false false false false, check_408092141103_16 false false false false false true, check_408092141103_16 true false false false false false) =
    (false, true, true) := by decide

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文
第三十四条　宣纸生产者，有下列情形之一的，依法注销地理标志产品专用标志使用资格，停止其使用专用标志，并对外公告：
（一）未按照宣纸国家标准组织生产的；
（二）存在制假、售假重大违法行为的；
（三）两年内未使用宣纸地理标志产品专用标志的；
（四）企业已经倒闭或者注销的；
（五）其他依法应当注销的情形。
任一情形 · 「宣纸生产者，有下列情形之一的，依法注销地理标志产品专用标志使用资格，停止其使用专用标志，并对外公告：」
-/
def check_408092141103_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_408092141103_34 (x1 x2 x3 x4 x5 : Bool) :
    check_408092141103_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_408092141103_34, and_assoc]
example : (check_408092141103_34 false false false false false, check_408092141103_34 false false false false true, check_408092141103_34 true false false false false) =
    (false, true, true) := by decide

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文
第三十五条　宣纸生产、经营活动中禁止下列行为：
（一）以假充真，以次充好；
（二）侵犯他人的专利权和商标权；
（三）冒用或者伪造地理标志产品专用标志；
（四）伪造产地，伪造或者冒用他人的厂名、厂址；
（五）其他违反法律、法规的行为。
禁止行为 · 「宣纸生产、经营活动中禁止下列行为：」
-/
def check_408092141103_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_408092141103_35 (x1 x2 x3 x4 x5 : Bool) :
    check_408092141103_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_408092141103_35, and_assoc]
example : (check_408092141103_35 false false false false false, check_408092141103_35 false false false false true, check_408092141103_35 true false false false false) =
    (false, true, true) := by decide

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文
第三十七条　工商行政管理和质量技术监督、公安、海关、出入境检验检疫、企业征信等部门及行业协会等有关组织应当建立信息共享机制，发现宣纸生产经营者违反本条例规定情形的，应当在十个工作日内互相书面通报，接到通报的部门及行业协会等有关组织应当依法及时作出处理。
工作日数余量 · 「十个工作日内」
-/
def check_408092141103_37 := remaining .workday 10
theorem rule_408092141103_37 (used : Nat) :
    (∃ r : Int, check_408092141103_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_408092141103_37 .workday 9, check_408092141103_37 .workday 10, check_408092141103_37 .workday 11, check_408092141103_37 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文
第四十三条　负有管理监督职责的有关主管部门、组织及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他责任人员依法给予处分：
（一）未按规定履行监督检查等职能的；
（二）未按规定相互通报信息的；
（三）未按规定公布检查结果或者有关信息的；
（四）发现违法行为或者对违法行为的举报不及时查处，或者包庇、纵容违法行为的；
（五）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「负有管理监督职责的有关主管部门、组织及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他责任人员依法给予处分：」
-/
def check_408092141103_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_408092141103_43 (x1 x2 x3 x4 x5 : Bool) :
    check_408092141103_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_408092141103_43, and_assoc]
example : (check_408092141103_43 false false false false false, check_408092141103_43 false false false false true, check_408092141103_43 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
