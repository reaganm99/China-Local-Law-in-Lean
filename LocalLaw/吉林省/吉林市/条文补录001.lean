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

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文
第四条　建立健全社区党组织、居（村）民委员会、业主委员会和物业服务人议事协调机制，协商解决物业管理相关问题。对于未能解决的物业管理重大问题，街道办事处、乡镇人民政府应当在七日内组织召开物业管理联席会议研究，县（市、区）人民政府物业主管部门及相关行政管理部门应当参加。
日数余量 · 「七日内」
-/
def check_8b1d0031dabf_4 := remaining .day 7
theorem rule_8b1d0031dabf_4 (used : Nat) :
    (∃ r : Int, check_8b1d0031dabf_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8b1d0031dabf_4 .day 6, check_8b1d0031dabf_4 .day 7, check_8b1d0031dabf_4 .day 8, check_8b1d0031dabf_4 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文
第十八条　建设单位应当自确定中标人之日起十五日内，向物业项目所在地的县（市、区）人民政府物业主管部门备案。备案资料应当包括开标评标过程、确定中标人的方式及理由、评标委员会的评标报告、中标人的投标文件等资料。委托代理招标的，还应当附招标代理委托合同。
日数余量 · 「自确定中标人之日起十五日内」
-/
def check_8b1d0031dabf_18 := remaining .day 15
theorem rule_8b1d0031dabf_18 (used : Nat) :
    (∃ r : Int, check_8b1d0031dabf_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8b1d0031dabf_18 .day 14, check_8b1d0031dabf_18 .day 15, check_8b1d0031dabf_18 .day 16, check_8b1d0031dabf_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文
第二十一条　业主可以自行管理物业，也可以委托他人管理。业主大会成立后，应当根据业主大会的决定选择物业管理方式。决定选聘物业服务人的，应当由业主委员会与物业服务人签订物业服务合同，并于签订之日起七日内送达每一位业主。
日数余量 · 「七日内」
-/
def check_8b1d0031dabf_21 := remaining .day 7
theorem rule_8b1d0031dabf_21 (used : Nat) :
    (∃ r : Int, check_8b1d0031dabf_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8b1d0031dabf_21 .day 6, check_8b1d0031dabf_21 .day 7, check_8b1d0031dabf_21 .day 8, check_8b1d0031dabf_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文
第二十二条　物业服务人应当在物业管理区域内显著位置向业主公开物业服务人基本情况、物业服务投诉电话、物业服务内容和标准、物业收费标准、专业经营单位和专业维护保养单位的名称及联系方式等信息，并及时更新。
物业服务人应当于每年一季度利用小区公共宣传栏、电子显示屏或者通过互联网等方式，向业主公开上一年度物业服务合同履行情况、上一年度专项维修资金使用情况、公共水电费用及分摊情况、利用共用部位或者共用设施设备经营收益及使用情况，公开时间不少于十五日。业主对公开内容有异议的，物业服务人应当在七日内予以答复。
日数余量 · 「七日内」
-/
def check_8b1d0031dabf_22 := remaining .day 7
theorem rule_8b1d0031dabf_22 (used : Nat) :
    (∃ r : Int, check_8b1d0031dabf_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8b1d0031dabf_22 .day 6, check_8b1d0031dabf_22 .day 7, check_8b1d0031dabf_22 .day 8, check_8b1d0031dabf_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文
第十条　未建立住房公积金的单位及新设立的单位应自本条例施行之日或单位设立之日起三十日内到管理中心办理住房公积金缴存登记，领取《住房公积金缴存登记证》，并自缴存登记之日起二十日内到受委托银行为职工办理住房公积金账户设立手续。
日数余量 · 「自本条例施行之日或单位设立之日起三十日内」
-/
def check_47b0e6591889_10 := remaining .day 30
theorem rule_47b0e6591889_10 (used : Nat) :
    (∃ r : Int, check_47b0e6591889_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_47b0e6591889_10 .day 29, check_47b0e6591889_10 .day 30, check_47b0e6591889_10 .day 31, check_47b0e6591889_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文
第十一条　单位发生合并、分立、撤销、破产或者解散等情况，应自上述情况发生之日起三十日内由单位或清算组织持《住房公积金缴存登记证》办理变更、注销住房公积金登记手续，并自办妥变更登记或者注销登记之日起二十日内为职工办理住房公积金账户转移或者封存手续。
单位名称、法定代表人等发生变更的，应当自变更之日起三十日内持《住房公积金缴存登记证》办理变更手续。
单位人员变更的，应当自变更之日起三十日内持《职工住房公积金变更清册》办理职工账户设立、注销、封存手续。
日数余量 · 「自上述情况发生之日起三十日内」
-/
def check_47b0e6591889_11 := remaining .day 30
theorem rule_47b0e6591889_11 (used : Nat) :
    (∃ r : Int, check_47b0e6591889_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_47b0e6591889_11 .day 29, check_47b0e6591889_11 .day 30, check_47b0e6591889_11 .day 31, check_47b0e6591889_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文
第十五条　职工缴存的住房公积金，由所在单位在其每月工资收入中代为扣缴。
单位为职工缴存和代扣的住房公积金，由单位自发放工资之日起五个工作日内，汇缴到管理中心在受委托银行开立的住房公积金存款专户内，由受委托银行计入职工住房公积金账户。
工作日数余量 · 「自发放工资之日起五个工作日内」
-/
def check_47b0e6591889_15 := remaining .workday 5
theorem rule_47b0e6591889_15 (used : Nat) :
    (∃ r : Int, check_47b0e6591889_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_47b0e6591889_15 .workday 4, check_47b0e6591889_15 .workday 5, check_47b0e6591889_15 .workday 6, check_47b0e6591889_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文
第十八条　职工与单位终止劳动关系的，单位应在三十日内办理职工住房公积金封存手续，封存期限为两年。封存期内，职工重新就业的，须办理住房公积金转移手续。
日数余量 · 「三十日内」
-/
def check_47b0e6591889_18 := remaining .day 30
theorem rule_47b0e6591889_18 (used : Nat) :
    (∃ r : Int, check_47b0e6591889_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_47b0e6591889_18 .day 29, check_47b0e6591889_18 .day 30, check_47b0e6591889_18 .day 31, check_47b0e6591889_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文
第二十三条　申请提取住房公积金账户内的存储余额的职工，应向管理中心出具所在单位的有关手续及证明材料。管理中心应当自受理申请之日起三个工作日内作出是否准予提取的决定，并书面通知申请人；准予提取的，由管理中心办理相关审批手续，到受委托银行办理支付手续。任何单位和个人不得出具虚假证明材料。
工作日数余量 · 「自受理申请之日起三个工作日内」
-/
def check_47b0e6591889_23 := remaining .workday 3
theorem rule_47b0e6591889_23 (used : Nat) :
    (∃ r : Int, check_47b0e6591889_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_47b0e6591889_23 .workday 2, check_47b0e6591889_23 .workday 3, check_47b0e6591889_23 .workday 4, check_47b0e6591889_23 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文
第九条　房屋征收部门应当对房屋征收范围内房屋的权属、区位、用途、建筑面积等情况组织调查登记。调查结果应当在房屋征收范围内向被征收人公布。
被征收人对调查结果有异议的，应当在调查结果公布之日起三日内，向房屋征收部门书面提出复核申请。房屋征收部门应当组织复核，并公布复核结果。
日数余量 · 「三日内」
-/
def check_8504fb5c92d5_9 := remaining .day 3
theorem rule_8504fb5c92d5_9 (used : Nat) :
    (∃ r : Int, check_8504fb5c92d5_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8504fb5c92d5_9 .day 2, check_8504fb5c92d5_9 .day 3, check_8504fb5c92d5_9 .day 4, check_8504fb5c92d5_9 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文
第十一条　房屋征收范围内未经登记的建筑有下列情形之一的，认定为合法建筑：
（一）1984年1月5日（国务院《城市规划条例》施行时间）前建造的，有市、县级人民政府及其有关部门出具的合法有效的历史文件（包括审批文件、规划批件附图、处罚文书、文字档案、测绘资料等）；
（二）1984年1月5日以后建造的，已依法取得建设工程规划许可证并按照其规定建造的建筑；
（三）由铁路部门、解放军和武警部队自行管理的合法建筑。
任一情形 · 「房屋征收范围内未经登记的建筑有下列情形之一的，认定为合法建筑：」
-/
def check_8504fb5c92d5_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8504fb5c92d5_11 (x1 x2 x3 : Bool) :
    check_8504fb5c92d5_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8504fb5c92d5_11, and_assoc]
example : (check_8504fb5c92d5_11 false false false, check_8504fb5c92d5_11 false false true, check_8504fb5c92d5_11 true false false) =
    (false, true, true) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文
第十六条　房屋征收部门应当将拟征收项目的名称、范围、户数、建筑面积、联系方式等相关情况通过吉林市住房和城乡建设局网站予以公布。具有相应资质的房地产价格评估机构自公布之日起十五日内，可以向房屋征收部门报名参加房屋征收评估活动。
报名之后，房屋征收部门应当在吉林市住房和城乡建设局网站和房屋征收范围内，公布申请参加该项目评估的具有相应资质评估机构名单、基本情况。
日数余量 · 「自公布之日起十五日内」
-/
def check_8504fb5c92d5_16 := remaining .day 15
theorem rule_8504fb5c92d5_16 (used : Nat) :
    (∃ r : Int, check_8504fb5c92d5_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8504fb5c92d5_16 .day 14, check_8504fb5c92d5_16 .day 15, check_8504fb5c92d5_16 .day 16, check_8504fb5c92d5_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文
第二十五条　被征收人或者房屋征收部门对原房地产价格评估机构的复核结果有异议的，应当自得知复核结果之日起十日内，向市房地产价格评估专家委员会申请鉴定。
房地产价格评估专家委员会应当自收到鉴定申请之日起十日内，对申请鉴定评估报告的评估技术问题进行审核，并出具书面鉴定意见。经评估专家委员会鉴定，评估报告不存在技术问题的，应当维持原评估报告；评估报告存在技术问题的，出具评估报告的评估机构应当改正错误，重新出具评估报告。
鉴定后，被征收人对补偿仍有异议的，可以依法申请行政复议或者提起行政诉讼。被征收人或者房屋征收部门在规定时限内未申请复核评估或者未对复核结果申请鉴定的，视同对评估结果或者复核结果无异议。
日数余量 · 「自得知复核结果之日起十日内」
-/
def check_8504fb5c92d5_25 := remaining .day 10
theorem rule_8504fb5c92d5_25 (used : Nat) :
    (∃ r : Int, check_8504fb5c92d5_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8504fb5c92d5_25 .day 9, check_8504fb5c92d5_25 .day 10, check_8504fb5c92d5_25 .day 11, check_8504fb5c92d5_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文
第四十一条　征收属于国有委托产、国有拨用产、执行政府规定租金标准的单位自管产的住宅房屋，房屋承租人可以在房屋征收决定公告之日起十五日内按照房改政策购置被征收房屋并在补偿协议签订前办结房改手续后，由房屋征收部门对其补偿。
前款所述房屋的承租人未在规定期限内按照房改政策购房的，实行房屋产权调换。用于产权调换的房屋所有权归被征收人所有；因产权调换发生相关费用由被征收人承担；产权调换房屋交付使用后，被征收人应当与承租人重新签订租赁合同。
日数余量 · 「十五日内」
-/
def check_8504fb5c92d5_41 := remaining .day 15
theorem rule_8504fb5c92d5_41 (used : Nat) :
    (∃ r : Int, check_8504fb5c92d5_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8504fb5c92d5_41 .day 14, check_8504fb5c92d5_41 .day 15, check_8504fb5c92d5_41 .day 16, check_8504fb5c92d5_41 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文
第五十五条　签订补偿协议时，被征收人应当将被征收房屋权属证书或者国有拨用房屋使用证以及土地使用权证等交付房屋征收部门。房屋征收部门应当在房屋拆除后三十日内，持征收决定、征收补偿协议或者征收补偿决定，到房屋、土地登记机构依法办理注销手续。
有关行政管理部门应当依据被征收人的申请将物业专项维修资金的结余款退还被征收人。
日数余量 · 「三十日内」
-/
def check_8504fb5c92d5_55 := remaining .day 30
theorem rule_8504fb5c92d5_55 (used : Nat) :
    (∃ r : Int, check_8504fb5c92d5_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8504fb5c92d5_55 .day 29, check_8504fb5c92d5_55 .day 30, check_8504fb5c92d5_55 .day 31, check_8504fb5c92d5_55 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文
第五十三条　法规解释草案表决稿由常务委员会全体组成人员过半数通过。法规解释报省人民代表大会常务委员会审查批准后，由市人民代表大会常务委员会发布公告予以公布，并在三十日内报省人民代表大会常务委员会，并由省人大常委会报全国人民代表大会常务委员会和国务院备案。
法规解释同法规具有同等效力。
日数余量 · 「三十日内」
-/
def check_e18200e5f990_53 := remaining .day 30
theorem rule_e18200e5f990_53 (used : Nat) :
    (∃ r : Int, check_e18200e5f990_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e18200e5f990_53 .day 29, check_e18200e5f990_53 .day 30, check_e18200e5f990_53 .day 31, check_e18200e5f990_53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文
第三十条　供热经营企业应当与热源生产企业签订用热合同，并于合同签订后十五日内报市供热主管部门备案。
日数余量 · 「十五日内」
-/
def check_2e87e7ba3a0c_30 := remaining .day 15
theorem rule_2e87e7ba3a0c_30 (used : Nat) :
    (∃ r : Int, check_2e87e7ba3a0c_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2e87e7ba3a0c_30 .day 14, check_2e87e7ba3a0c_30 .day 15, check_2e87e7ba3a0c_30 .day 16, check_2e87e7ba3a0c_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文
第三十七条　热用户可以申请停止或者恢复整个供热期用热。办理停止或者恢复用热应当在每年九月三十日前到供热经营企业办理相关手续。对无法停止或者恢复供热的，供热经营企业应当在五日内书面给予答复。
有下列情形之一的，不予办理停止用热：
（一）非分户供热的；
（二）新建建筑保修期第一年内的；
（三）其他可能危害公共利益的。
任一情形 · 「有下列情形之一的，不予办理停止用热：」
-/
def check_2e87e7ba3a0c_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2e87e7ba3a0c_37 (x1 x2 x3 : Bool) :
    check_2e87e7ba3a0c_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2e87e7ba3a0c_37, and_assoc]
example : (check_2e87e7ba3a0c_37 false false false, check_2e87e7ba3a0c_37 false false true, check_2e87e7ba3a0c_37 true false false) =
    (false, true, true) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文
第四十条　热用户不得有下列行为：
（一）擅自改动供热设施，影响供热质量；
（二）擅自连接公共供热设施；
（三）安装热水循环泵装置；
（四）排放、取用供热设施内的循环水或者蒸汽；
（五）改变热用途或者擅自扩大用热面积；
（六）阻碍供热经营企业对公共供热设施进行维护、管理；
（七）其他影响供热系统正常运行和其他热用户用热质量的行为。
禁止行为 · 「热用户不得有下列行为：」
-/
def check_2e87e7ba3a0c_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2e87e7ba3a0c_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2e87e7ba3a0c_40 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2e87e7ba3a0c_40, and_assoc]
example : (check_2e87e7ba3a0c_40 false false false false false false false, check_2e87e7ba3a0c_40 false false false false false false true, check_2e87e7ba3a0c_40 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文
第五十四条　违反本条例规定，未取得供热经营许可证擅自经营供热的，由市供热主管部门责令停止经营，并处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_2e87e7ba3a0c_54 := inBand 300000 1000000
theorem rule_2e87e7ba3a0c_54 (fen : Nat) :
    check_2e87e7ba3a0c_54 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_2e87e7ba3a0c_54 299999, check_2e87e7ba3a0c_54 300000, check_2e87e7ba3a0c_54 1000000, check_2e87e7ba3a0c_54 1000001) =
    (false, true, true, false) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文
第五十六条　违反本条例规定，供热经营企业有下列情形之一的，由市供热主管部门予以处罚：
（一）擅自变更供热区域、供热方式的，责令改正，并处一万元以上三万元以下罚款；
（二）擅自对供热区域推迟供热、提前停热、中途停热的，处应当供热而未供热期间热费总额二倍以上五倍以下罚款；
（三）未按照有关规定配套建设调峰锅炉的，责令按规定建设，并处一万元以上三万元以下罚款；
（四）超负荷供热的，责令其增加相匹配的供热能力，并处一万元以上三万元以下罚款；逾期未改正的，应当相应调减其供热区域；
（五）抢修供热设施造成停止供热八小时以上未通知热用户的，给予警告，并处五千元以上二万元以下罚款；
（六）未在规定时间内进行现场免费测温的，给予警告，按每次并处五百元以上一千元以下罚款；
（七）未在规定时间内向热用户退还热费的，按每户处一千元罚款。
任一情形 · 「违反本条例规定，供热经营企业有下列情形之一的，由市供热主管部门予以处罚：」
-/
def check_2e87e7ba3a0c_56 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2e87e7ba3a0c_56 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2e87e7ba3a0c_56 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2e87e7ba3a0c_56, and_assoc]
example : (check_2e87e7ba3a0c_56 false false false false false false false, check_2e87e7ba3a0c_56 false false false false false false true, check_2e87e7ba3a0c_56 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文
第五十七条　违反本条例规定，建设单位有下列情形之一的,由市供热主管部门责令改正，并处一万元以上三万元以下罚款：
（一）未按照市供热主管部门确定的供热方案配套建设供热设施的；
（二）未对供热设施进行验收或者验收不合格交付使用的。
任一情形 · 「违反本条例规定，建设单位有下列情形之一的,由市供热主管部门责令改正，并处一万元以上三万元以下罚款：」
-/
def check_2e87e7ba3a0c_57 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_2e87e7ba3a0c_57 (x1 x2 : Bool) :
    check_2e87e7ba3a0c_57 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_2e87e7ba3a0c_57]
example : (check_2e87e7ba3a0c_57 false false, check_2e87e7ba3a0c_57 false true, check_2e87e7ba3a0c_57 true false) =
    (false, true, true) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文
第五十八条　违反本条例规定，在供热设施安全保护范围内有下列行为之一的，由供热主管部门责令停止危害行为，未造成供热设施损坏但拒不停止危害行为的，处两千元罚款；造成供热设施损坏的，除责令赔偿外，处五千元以上三万元以下罚款：
（一）修建建（构）筑物的；
（二）挖掘、取土、打桩、植树、爆破、钻探的；
（三）向供热管线地沟排放污水、倾倒垃圾杂物和各种废弃物的；
（四）压埋供热线、井盖，破坏或者擅自移动、拆除供热管线、阀门、热计量装置及其他供热设施的；
（五）利用供热管线及支架架设线路或者悬挂物体的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_2e87e7ba3a0c_58 := inBand 500000 3000000
theorem rule_2e87e7ba3a0c_58 (fen : Nat) :
    check_2e87e7ba3a0c_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_2e87e7ba3a0c_58 499999, check_2e87e7ba3a0c_58 500000, check_2e87e7ba3a0c_58 3000000, check_2e87e7ba3a0c_58 3000001) =
    (false, true, true, false) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文
第五十九条　违反本条例规定，热用户有下列行为之一的，由供热主管部门予以警告，并责令改正；逾期未改正的，处五百元以上三千元以下罚款：
（一）擅自改动供热设施，影响供热质量的；
（二）擅自连接公共供热设施的；
（三）安装热水循环泵装置的；
（四）排放、取用供热设施内的循环水或者蒸汽的；
（五）改变热用途或者擅自扩大用热面积的；
（六）阻碍供热经营企业对公共供热设施进行维护、管理的。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_2e87e7ba3a0c_59 := inBand 50000 300000
theorem rule_2e87e7ba3a0c_59 (fen : Nat) :
    check_2e87e7ba3a0c_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_2e87e7ba3a0c_59 49999, check_2e87e7ba3a0c_59 50000, check_2e87e7ba3a0c_59 300000, check_2e87e7ba3a0c_59 300001) =
    (false, true, true, false) := by decide

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文
第十八条　在城市园林绿化范围内禁止下列行为：
（一）挖坑、采石（砂）、取土、埋坟、狩猎、放牧、种植农作物、行车及停放车辆、堆放物料、乱扔垃圾、向绿地和树木排放或者倾倒各种废弃物和污染物；
（二）碾压践踏花卉和草坪、攀折树枝、扒树皮，在树上拴牲畜、悬挂物品、倚树搭棚和盖房、钉刻树木；
（三）携带各种动物进入公园、游园、广场绿地；
（四）破坏园林绿化设施或者将园林绿化设施改作它用；
（五）法律、法规禁止的其它行为。
禁止行为 · 「在城市园林绿化范围内禁止下列行为：」
-/
def check_64316005f936_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_64316005f936_18 (x1 x2 x3 x4 x5 : Bool) :
    check_64316005f936_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_64316005f936_18, and_assoc]
example : (check_64316005f936_18 false false false false false, check_64316005f936_18 false false false false true, check_64316005f936_18 true false false false false) =
    (false, true, true) := by decide

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文
第九条　取得客运出租汽车经营权的企业，应当具备下列条件：
（一）有符合规定数量和质量要求的客运车辆和相应的资金；
（二）有符合规定要求的停车场地和经营场所；
（三）有达到规定标准的管理人员和驾驶员；
（四）有与经营方式相适应的经营管理制度；
（五）能独立承担民事责任；
（六）符合其他有关规定的条件。
全部条件 · 「取得客运出租汽车经营权的企业，应当具备下列条件：」
-/
def check_0c7313950453_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_0c7313950453_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0c7313950453_9 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_0c7313950453_9, and_assoc]
example : (check_0c7313950453_9 true true true true true true, check_0c7313950453_9 true true true true true false, check_0c7313950453_9 false true true true true true) =
    (true, false, false) := by decide

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文
第十条　取得客运出租汽车经营权的个体业户，应当具备下列条件：
（一）有符合规定要求的客运车辆和相应的资金；
（二）有符合规定要求的停车场地；
（三）有达到规定标准的驾驶员；
（四）符合其他有关规定的条件。
全部条件 · 「取得客运出租汽车经营权的个体业户，应当具备下列条件：」
-/
def check_0c7313950453_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_0c7313950453_10 (x1 x2 x3 x4 : Bool) :
    check_0c7313950453_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_0c7313950453_10, and_assoc]
example : (check_0c7313950453_10 true true true true, check_0c7313950453_10 true true true false, check_0c7313950453_10 false true true true) =
    (true, false, false) := by decide

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文
第十二条　取得客运出租汽车经营权的经营者，按下列程序办理经营手续：
（一）企业持营运申请报告，公民持户口簿、居民身份证向客运出租汽车管理机构提出申请；
（二）持市客运出租汽车管理机构核发的《城市出租汽车经营资格证》，到有关部门办理车辆牌照、营业执照、税务登记等；
（三）到客运出租汽车管理机构领取《城市出租汽车车辆运营证》。
未办理以上手续的，不得从事客运出租汽车经营活动。
客运出租汽车管理机构接到客运申请报告后，应当在5日内做出审核决定，并书面通知本人。
日数余量 · 「5日内」
-/
def check_0c7313950453_12 := remaining .day 5
theorem rule_0c7313950453_12 (used : Nat) :
    (∃ r : Int, check_0c7313950453_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_0c7313950453_12 .day 4, check_0c7313950453_12 .day 5, check_0c7313950453_12 .day 6, check_0c7313950453_12 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文
第二十一条　客运出租汽车驾驶员不得拒绝乘客合理的服务要求。有下列行为之一的属拒载的行为：
（一）所驾驶的车辆开启空车标志灯后，遇乘客扬手招车停车后不载客的；
（二）所驾驶的车辆开启空车标志灯后，在停车场（站）内不服从调派的；
（三）在客运集散点或路边待租时不载客的；
（四）载客营运途中无正当理由中断服务的。
任一情形 · 「有下列行为之一的属拒载的行为：」
-/
def check_0c7313950453_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0c7313950453_21 (x1 x2 x3 x4 : Bool) :
    check_0c7313950453_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0c7313950453_21, and_assoc]
example : (check_0c7313950453_21 false false false false, check_0c7313950453_21 false false false true, check_0c7313950453_21 true false false false) =
    (false, true, true) := by decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文
第二十九条　房屋安全鉴定机构应当在受理房屋安全鉴定申请之日起15个工作日内核发房屋鉴定报告书；房屋结构复杂、鉴定难度较大的，应当根据实际情况，提出阶段性房屋鉴定报告书。
工作日数余量 · 「15个工作日内」
-/
def check_2b4bde82e44b_29 := remaining .workday 15
theorem rule_2b4bde82e44b_29 (used : Nat) :
    (∃ r : Int, check_2b4bde82e44b_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_2b4bde82e44b_29 .workday 14, check_2b4bde82e44b_29 .workday 15, check_2b4bde82e44b_29 .workday 16, check_2b4bde82e44b_29 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文
第三十九条　危险房屋采取排险解危措施后，房屋所有权人或者使用人应当在30日内持房屋安全鉴定机构认证合格的相关材料，向县（市）区房屋安全行政主管部门备案。
日数余量 · 「30日内」
-/
def check_2b4bde82e44b_39 := remaining .day 30
theorem rule_2b4bde82e44b_39 (used : Nat) :
    (∃ r : Int, check_2b4bde82e44b_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2b4bde82e44b_39 .day 29, check_2b4bde82e44b_39 .day 30, check_2b4bde82e44b_39 .day 31, check_2b4bde82e44b_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文
第十三条　招标出让须按下列规定办理：
（一）由自然资源主管部门于截标前三十日发布招标公告，公布出让地块的位置、面积、用途、使用年限、用地规划要求和招标的时间、地点及有关资料，或者直接向投标对象发出邀请招标通知书；
（二）投标者应在规定时间内投标；
（三）自然资源主管部门会同有关部门组成评标小组，对有效标书进行评审，决定中标者后，由自然资源主管部门向中标者和未中标者分别发出通知书；
（四）中标者接到中标通知书后十五日内到自然资源主管部门签订土地使用权出让合同；
（五）中标者缴纳土地使用权出让金等土地有偿使用费用和其他费用后，依法办理土地登记，领取国有土地使用证。
日数余量 · 「十五日内」
-/
def check_a7efacf4f037_13 := remaining .day 15
theorem rule_a7efacf4f037_13 (used : Nat) :
    (∃ r : Int, check_a7efacf4f037_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a7efacf4f037_13 .day 14, check_a7efacf4f037_13 .day 15, check_a7efacf4f037_13 .day 16, check_a7efacf4f037_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文
第十五条　协议出让须按下列规定办理：
（一）土地使用者向自然资源主管部门提出书面用地申请，并递交有关资料证明和文件；
（二）自然资源主管部门对土地使用者提交的申请、文件等进行审查论证，并于十五日内作出答复；
（三）自然资源主管部门与土地使用者协商达成协议后，双方签订土地使用权出让合同，并由土地使用者向自然资源主管部门预交土地使用权出让金总额百分之二十的定金；
（四）土地使用者须缴纳全部土地使用权出让金等土地有偿使用费和其他费用后，依法办理土地登记，领取国有土地使用证。
日数余量 · 「十五日内」
-/
def check_a7efacf4f037_15 := remaining .day 15
theorem rule_a7efacf4f037_15 (used : Nat) :
    (∃ r : Int, check_a7efacf4f037_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a7efacf4f037_15 .day 14, check_a7efacf4f037_15 .day 15, check_a7efacf4f037_15 .day 16, check_a7efacf4f037_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文
第二十条　土地使用权出让合同约定的土地使用年限届满，土地使用权及其地上建筑物、其它附着物所有权由政府无偿取得，土地使用者应当在土地使用权出让届满后三十日内到自然资源主管部门交回土地使用证或不动产权证，并到不动产登记部门办理房屋产权的注销登记。
日数余量 · 「三十日内」
-/
def check_a7efacf4f037_20 := remaining .day 30
theorem rule_a7efacf4f037_20 (used : Nat) :
    (∃ r : Int, check_a7efacf4f037_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a7efacf4f037_20 .day 29, check_a7efacf4f037_20 .day 30, check_a7efacf4f037_20 .day 31, check_a7efacf4f037_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文
第三十四条　土地使用权转让，须按下列规定办理：
（一）由转让人提出申请；
（二）由转让双方签订转让合同；
（三）由转让双方依法缴纳税费；
（四）转让双方在合同签订后十五日内，持有关证件到自然资源主管部门办理土地使用权变更登记，由受让人交纳变更登记费，换领国有土地使用证。
日数余量 · 「十五日内」
-/
def check_a7efacf4f037_34 := remaining .day 15
theorem rule_a7efacf4f037_34 (used : Nat) :
    (∃ r : Int, check_a7efacf4f037_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a7efacf4f037_34 .day 14, check_a7efacf4f037_34 .day 15, check_a7efacf4f037_34 .day 16, check_a7efacf4f037_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文
第三十九条　土地使用权出租须按下列规定办理：
（一）由出租人提出申请；
（二）由出租人与承租人签订出租合同；
（三）出租人与承租人在合同签订后十五日内，持有关证件到自然资源主管部门办理土地使用权登记手续，领取他项权利证明书。
日数余量 · 「十五日内」
-/
def check_a7efacf4f037_39 := remaining .day 15
theorem rule_a7efacf4f037_39 (used : Nat) :
    (∃ r : Int, check_a7efacf4f037_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a7efacf4f037_39 .day 14, check_a7efacf4f037_39 .day 15, check_a7efacf4f037_39 .day 16, check_a7efacf4f037_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文
第四十三条　土地使用权抵押须按下列规定办理：
（一）由抵押人提出申请；
（二）由抵押双方签订抵押合同，并经公证机关公证；
（三）抵押合同签订后十五日内，抵押双方持被抵押土地的土地使用证、抵押合同、地价评估及确认报告、身份证件共同到自然资源主管部门办理土地使用权抵押登记。
日数余量 · 「十五日内」
-/
def check_a7efacf4f037_43 := remaining .day 15
theorem rule_a7efacf4f037_43 (used : Nat) :
    (∃ r : Int, check_a7efacf4f037_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a7efacf4f037_43 .day 14, check_a7efacf4f037_43 .day 15, check_a7efacf4f037_43 .day 16, check_a7efacf4f037_43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文
第四十七条　划拨土地使用权转让、出租、抵押的，必须符合下列条件：
（一）土地使用者为公民、法人或者其他组织；
（二）持有国有土地使用证；
（三）具有合法的地上建筑物、其它附着物产权证明；
（四）依照本条例的规定签订土地使用权出让或者租赁合同，向政府交付土地使用权出让金或者租金。
全部条件 · 「划拨土地使用权转让、出租、抵押的，必须符合下列条件：」
-/
def check_a7efacf4f037_47 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_a7efacf4f037_47 (x1 x2 x3 x4 : Bool) :
    check_a7efacf4f037_47 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_a7efacf4f037_47, and_assoc]
example : (check_a7efacf4f037_47 true true true true, check_a7efacf4f037_47 true true true false, check_a7efacf4f037_47 false true true true) =
    (true, false, false) := by decide

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文
第五十六条　违反本条例规定，未经批准或者采取欺骗手段骗取批准，非法占用土地的，由县级以上自然资源主管部门责令退还非法占用的土地，对违反土地利用总体规划擅自将农用地改为建设用地的，限期拆除在非法占用的土地上新建的建筑物和其他设施，恢复土地原状，对符合土地利用总体规划的，没收在非法占用的土地上新建的建筑物和其他设施，可以并处非法占用土地每平方米一百元以上一千元以下罚款；对非法占用土地单位的直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_a7efacf4f037_56 := inBand 10000 100000
theorem rule_a7efacf4f037_56 (fen : Nat) :
    check_a7efacf4f037_56 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_a7efacf4f037_56 9999, check_a7efacf4f037_56 10000, check_a7efacf4f037_56 100000, check_a7efacf4f037_56 100001) =
    (false, true, true, false) := by decide

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文
第十四条　市级工业遗产所有权人承担市级工业遗产的保护责任，应当监测遗产的保存状况，采取有效保护措施，保持遗产格局、结构、样式和风貌特征，确保核心物项不被破坏。市级工业遗产格局、结构、样式和风貌特征出现较大改变的，市级工业遗产所有权人应当及时恢复，核心物项如有损毁的应当及时修复。有关情况应当在二十五个工作日内向市人民政府工业和信息化主管部门报告。
市级工业遗产所有权人下落不明的，使用权人或者管理人承担保护责任。
工作日数余量 · 「二十五个工作日内」
-/
def check_a215fae0fbd1_14 := remaining .workday 25
theorem rule_a215fae0fbd1_14 (used : Nat) :
    (∃ r : Int, check_a215fae0fbd1_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 25 :=
  remaining_iff .workday 25 used
example : (check_a215fae0fbd1_14 .workday 24, check_a215fae0fbd1_14 .workday 25, check_a215fae0fbd1_14 .workday 26, check_a215fae0fbd1_14 .day 25) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文
第十九条　市级工业遗产权属发生变更的，市级工业遗产所有权人应当在三十个工作日内书面向市人民政府工业和信息化主管部门报告。
工作日数余量 · 「三十个工作日内」
-/
def check_a215fae0fbd1_19 := remaining .workday 30
theorem rule_a215fae0fbd1_19 (used : Nat) :
    (∃ r : Int, check_a215fae0fbd1_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_a215fae0fbd1_19 .workday 29, check_a215fae0fbd1_19 .workday 30, check_a215fae0fbd1_19 .workday 31, check_a215fae0fbd1_19 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文
第二十八条　禁止对工业遗产实施下列行为：
（一）损毁或者擅自改造、迁移、拆除工业遗产核心物项；
（二）在改造、迁移、拆除工业遗产核心物项过程中造成工业遗产价值降低或者丧失；
（三）在工业遗产核心物项上涂写、刻划、张贴、攀爬；
（四）损坏或者擅自移动、拆除工业遗产保护设施、保护标志；
（五）其他违反法律法规规定的行为。
禁止行为 · 「禁止对工业遗产实施下列行为：」
-/
def check_a215fae0fbd1_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a215fae0fbd1_28 (x1 x2 x3 x4 x5 : Bool) :
    check_a215fae0fbd1_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a215fae0fbd1_28, and_assoc]
example : (check_a215fae0fbd1_28 false false false false false, check_a215fae0fbd1_28 false false false false true, check_a215fae0fbd1_28 true false false false false) =
    (false, true, true) := by decide

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文
第三十条　违反本条例第二十八条规定的，由文物部门责令改正，并按照下列规定予以处罚：
（一）损毁或者擅自改造、迁移、拆除工业遗产核心物项，或者在改造、迁移、拆除工业遗产核心物项过程中造成工业遗产价值降低或者丧失的，责令限期恢复原状或者采取其他补救措施，造成严重后果的，处五万元以上二十万元以下罚款；
（二）在工业遗产核心物项上涂写、刻划、张贴、攀爬，或者损坏、擅自移动、擅自拆除工业遗产保护设施、保护标志的，责令改正；逾期不改正的，处二百元以上五百元以下罚款；情节严重的，处一千元以上两千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_a215fae0fbd1_30 := inBand 5000000 20000000
theorem rule_a215fae0fbd1_30 (fen : Nat) :
    check_a215fae0fbd1_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_a215fae0fbd1_30 4999999, check_a215fae0fbd1_30 5000000, check_a215fae0fbd1_30 20000000, check_a215fae0fbd1_30 20000001) =
    (false, true, true, false) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文
第三十条　城市道路设施管理范围内，禁止下列行为：
（一）擅自搭建建（构）筑物和悬挂广告牌等悬挂物；
（二）焚烧垃圾、祭祀用品及其他物品；
（三）堆放、倾倒、撒漏易燃、易爆、有毒、有放射性、有强烈异味、粉尘飞扬的物品；
（四）在路面上搅拌混凝土、水泥砂浆及其他拌合物；
（五）擅自修筑或者封闭道路出入口或者在车行道和人行道间设置接坡；
（六）其他侵占、损坏城市道路及其附属设施的行为。
禁止行为 · 「城市道路设施管理范围内，禁止下列行为：」
-/
def check_0ecadfda04d0_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0ecadfda04d0_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0ecadfda04d0_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0ecadfda04d0_30, and_assoc]
example : (check_0ecadfda04d0_30 false false false false false false, check_0ecadfda04d0_30 false false false false false true, check_0ecadfda04d0_30 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文
第三十六条　城市桥涵设施安全保护区域内，禁止下列行为：
（一）擅自占用城市桥涵及其附属设施；
（二）损坏、移动城市桥涵附属设施及测量标志；
（三）擅自采集砂石、取土、施工作业、堆放物料、装置设施或者进行经营活动；
（四）擅自在桥梁设施管理范围内进行牵拉、吊装、打桩、顶进、爆破等作业；
（五）擅自设置、悬挂、张贴广告；
（六）修建影响城市桥涵设施功能与安全的建（构）筑物；
（七）在桥涵上架设压力四公斤/平方厘米（零点四兆帕）以上的煤气（天然气）管道，十千伏以上的高压电力线和其他易燃易爆管线；
（八）其他侵占、损害城市桥涵设施的行为。
禁止行为 · 「城市桥涵设施安全保护区域内，禁止下列行为：」
-/
def check_0ecadfda04d0_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_0ecadfda04d0_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_0ecadfda04d0_36 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_0ecadfda04d0_36, and_assoc]
example : (check_0ecadfda04d0_36 false false false false false false false false, check_0ecadfda04d0_36 false false false false false false false true, check_0ecadfda04d0_36 true false false false false false false false) =
    (false, true, true) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文
第四十一条　申领排水许可证，应当符合下列条件：
（一）污水排放口的设置符合排水规划的要求，自建排水设施经验收合格；
（二）向排水设施排放的污水水质、水量符合相关标准；
（三）已按照规定建设相应的污水处理设施；
（四）已按照规定在排放口设置专用检测设施；
（五）排放污水可能对排水设施正常运行造成危害的排水户，具备相应的水量、水质检测能力并建立相关的检测制度。
全部条件 · 「申领排水许可证，应当符合下列条件：」
-/
def check_0ecadfda04d0_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_0ecadfda04d0_41 (x1 x2 x3 x4 x5 : Bool) :
    check_0ecadfda04d0_41 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_0ecadfda04d0_41, and_assoc]
example : (check_0ecadfda04d0_41 true true true true true, check_0ecadfda04d0_41 true true true true false, check_0ecadfda04d0_41 false true true true true) =
    (true, false, false) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文
第四十四条　排水户禁止有下列行为：
（一）擅自或者超过城市排水许可证有效期限、规定内容，向城市排水管网及其附属设施排放污水；
（二）擅自向城市排水管网及其附属设施加压排放污水；
（三）向城市排水管网及其附属设施超标排放污水及排放剧毒物质、易燃易爆物质和有害气体等；
（四）其他损害城市排水管网及其附属设施正常运行的行为。
禁止行为 · 「排水户禁止有下列行为：」
-/
def check_0ecadfda04d0_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0ecadfda04d0_44 (x1 x2 x3 x4 : Bool) :
    check_0ecadfda04d0_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0ecadfda04d0_44, and_assoc]
example : (check_0ecadfda04d0_44 false false false false, check_0ecadfda04d0_44 false false false true, check_0ecadfda04d0_44 true false false false) =
    (false, true, true) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文
第五十二条　禁止对城市排水设施实施下列行为：
（一）损坏、盗用或者擅自移动排水设施及其附属物；
（二）擅自在排水管道及附属设施上圈占用地或者建设构筑物；
（三）向排水设施内倾倒粪便及易燃、易爆液体和积雪、垃圾、渣土、建筑砂浆等杂物；
（四）在排水设施内设闸堵水或者安泵抽水；
（五）在采用分流制的排水管网系统中将雨水和污水管道混接；
（六）擅自连接或者更改排水管线；
（七）其他妨碍排水设施正常使用或者影响其安全的行为。
禁止行为 · 「禁止对城市排水设施实施下列行为：」
-/
def check_0ecadfda04d0_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0ecadfda04d0_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0ecadfda04d0_52 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0ecadfda04d0_52, and_assoc]
example : (check_0ecadfda04d0_52 false false false false false false false, check_0ecadfda04d0_52 false false false false false false true, check_0ecadfda04d0_52 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文
第十七条　房屋有下列情形之一的，不予登记：
（一）违法建筑、临时建筑；
（二）在拆迁行政主管部门书面通知的拆迁范围、暂停期限内新建、改建、扩建、改变设计用途的;
（三）对不得设定他项权利的房屋申请他项权利登记的；
（四）对不具备分割条件的房屋申请分割登记的；
（五）权属纠纷尚未解决的；
（六）对依法限制权利的房屋申请该项权利登记的；
（七）法律、法规规定的其他情形。
登记机关决定不予登记的，应当在7个工作日内书面告知申请人，并且说明理由。
工作日数余量 · 「7个工作日内」
-/
def check_eb81c31c59b4_17 := remaining .workday 7
theorem rule_eb81c31c59b4_17 (used : Nat) :
    (∃ r : Int, check_eb81c31c59b4_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_eb81c31c59b4_17 .workday 6, check_eb81c31c59b4_17 .workday 7, check_eb81c31c59b4_17 .workday 8, check_eb81c31c59b4_17 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文
第三十条　有下列情形之一的，权利人应当申请变更登记：
（一）权利人称谓变化的；
（二）房屋用途发生变化的；
（三）房屋翻建、改建、扩建的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，权利人应当申请变更登记：」
-/
def check_eb81c31c59b4_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eb81c31c59b4_30 (x1 x2 x3 x4 : Bool) :
    check_eb81c31c59b4_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eb81c31c59b4_30, and_assoc]
example : (check_eb81c31c59b4_30 false false false false, check_eb81c31c59b4_30 false false false true, check_eb81c31c59b4_30 true false false false) =
    (false, true, true) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文
第三十二条　房屋抵押、典当的，权利人应当申请房屋他项权利登记。
房屋他项权利登记，应当自事实发生之日起30日内申请。
日数余量 · 「自事实发生之日起30日内」
-/
def check_eb81c31c59b4_32 := remaining .day 30
theorem rule_eb81c31c59b4_32 (used : Nat) :
    (∃ r : Int, check_eb81c31c59b4_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eb81c31c59b4_32 .day 29, check_eb81c31c59b4_32 .day 30, check_eb81c31c59b4_32 .day 31, check_eb81c31c59b4_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文
第十四条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_2c90b9e5672d_14 := reached 20230101
theorem rule_2c90b9e5672d_14 (d : Nat) (h : check_2c90b9e5672d_14 d) (later : Nat) (le : d ≤ later) :
    check_2c90b9e5672d_14 later := reached_later h le
example : ¬ check_2c90b9e5672d_14 20221231 ∧ check_2c90b9e5672d_14 20230101 := by
  unfold check_2c90b9e5672d_14 reached
  decide

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文
第五十七条　旅游者合法权益受到侵害或者与旅游经营者发生争议时，可以通过下列途径解决：
（一）与旅游经营者协商；
（二）在第三方主持下进行调解；
（三）发生旅游争议之日起六十日内，向损害其合法权益的旅游经营者住所地、侵权行为发生地或者侵权结果发生地的旅游管理部门投诉；
（四）旅游合同中约定有仲裁条款或者事后达成书面仲裁协议的，申请仲裁机构仲裁；
（五）向人民法院提起诉讼。
日数余量 · 「六十日内」
-/
def check_ef06595ad1cd_57 := remaining .day 60
theorem rule_ef06595ad1cd_57 (used : Nat) :
    (∃ r : Int, check_ef06595ad1cd_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_ef06595ad1cd_57 .day 59, check_ef06595ad1cd_57 .day 60, check_ef06595ad1cd_57 .day 61, check_ef06595ad1cd_57 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文
第十四条　有下列情形之一的，有关单位应当事前通知档案行政主管部门，办理档案事前备案，并在档案行政主管部门监督、指导下开展档案资料的收集、整理、归档工作：
（一）党和国家领导人检查、视察、考察、指导工作，外国元首、政府首脑参观、访问的；
（二）承办国际性、全国性会议和举办重要经济、文化等活动的；
（三）实施列入市、县级重点建设工程项目、普查项目及财政投资的重大科学技术研究和技术改造项目的；
（四）举办或者承办在市、县（市、区）内具有重大影响活动的；
（五）其他应当实行档案事前备案的活动或者项目。
任一情形 · 「有下列情形之一的，有关单位应当事前通知档案行政主管部门，办理档案事前备案，并在档案行政主管部门监督、指导下开展档案资料的收集、整理、归档工作：」
-/
def check_b19f1ba95a1e_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b19f1ba95a1e_14 (x1 x2 x3 x4 x5 : Bool) :
    check_b19f1ba95a1e_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b19f1ba95a1e_14, and_assoc]
example : (check_b19f1ba95a1e_14 false false false false false, check_b19f1ba95a1e_14 false false false false true, check_b19f1ba95a1e_14 true false false false false) =
    (false, true, true) := by decide

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文
第十五条　有下列情形之一的，有关单位应当及时通知档案行政主管部门，办理档案事后备案，并在档案行政主管部门监督、指导下开展档案资料的收集、整理、归档工作：
（一）行政区划调整的；
（二）市、县级人民政府批准设立、变更和撤销机构的；
（三）国有企业产权变动的；
（四）发生重大自然灾害、突发公共卫生事件和重特大事故及其他重大事件的；
（五）发现重要、珍贵档案和资料的；
（六）其他应当实行档案事后备案的活动或者项目。
任一情形 · 「有下列情形之一的，有关单位应当及时通知档案行政主管部门，办理档案事后备案，并在档案行政主管部门监督、指导下开展档案资料的收集、整理、归档工作：」
-/
def check_b19f1ba95a1e_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b19f1ba95a1e_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b19f1ba95a1e_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b19f1ba95a1e_15, and_assoc]
example : (check_b19f1ba95a1e_15 false false false false false false, check_b19f1ba95a1e_15 false false false false false true, check_b19f1ba95a1e_15 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文
第三十一条　擅自运送、邮寄、携带或者通过互联网传输禁止出境的档案或者其复制件出境的，由海关或者有关部门予以没收、阻断传输，并对单位处一万元以上十万元以下的罚款，对个人处五百元以上五千元以下的罚款；并将没收、阻断传输的档案或者其复制件移交档案主管部门。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b19f1ba95a1e_31 := inBand 1000000 10000000
theorem rule_b19f1ba95a1e_31 (fen : Nat) :
    check_b19f1ba95a1e_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b19f1ba95a1e_31 999999, check_b19f1ba95a1e_31 1000000, check_b19f1ba95a1e_31 10000000, check_b19f1ba95a1e_31 10000001) =
    (false, true, true, false) := by decide

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文
第二十三条　从事人工影响天气作业的单位，必须具备下列条件：
（一）有统一购置并经技术鉴定合格的人工影响天气专用设备；
（二）有可靠的通讯设施；
（三）有取得上岗资格证书的作业人员，并按规定保证作业人员数量；
（四）作业点建设要符合省气象主管机构规定的要求。
全部条件 · 「从事人工影响天气作业的单位，必须具备下列条件：」
-/
def check_bc61d3ffe012_23 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_bc61d3ffe012_23 (x1 x2 x3 x4 : Bool) :
    check_bc61d3ffe012_23 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_bc61d3ffe012_23, and_assoc]
example : (check_bc61d3ffe012_23 true true true true, check_bc61d3ffe012_23 true true true false, check_bc61d3ffe012_23 false true true true) =
    (true, false, false) := by decide

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文
第四十条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_1730cf77969b_40 := reached 20200501
theorem rule_1730cf77969b_40 (d : Nat) (h : check_1730cf77969b_40 d) (later : Nat) (le : d ≤ later) :
    check_1730cf77969b_40 later := reached_later h le
example : ¬ check_1730cf77969b_40 20200430 ∧ check_1730cf77969b_40 20200501 := by
  unfold check_1730cf77969b_40 reached
  decide

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文
第十条　违反本条例第八条第一款规定的，由当地民族事务主管部门会同工商等有关部门责令其改正；拒不改正的收回清真标识，并处1000元以上5000  元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_fb00f18dead6_10 := inBand 100000 500000
theorem rule_fb00f18dead6_10 (fen : Nat) :
    check_fb00f18dead6_10 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fb00f18dead6_10 99999, check_fb00f18dead6_10 100000, check_fb00f18dead6_10 500000, check_fb00f18dead6_10 500001) =
    (false, true, true, false) := by decide

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文
第十二条　违反本条例第九条第（二）项、第（三）项规定的，由当地民族事务主管部门会同工商等有关部门责令其改正；拒不改正的，收缴其清真标识， 并可由工商行政管理部门 处以200元以上 2000元以下罚款。
罚款区间 · 「200元以上2000元以下罚款」
-/
def check_fb00f18dead6_12 := inBand 20000 200000
theorem rule_fb00f18dead6_12 (fen : Nat) :
    check_fb00f18dead6_12 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_fb00f18dead6_12 19999, check_fb00f18dead6_12 20000, check_fb00f18dead6_12 200000, check_fb00f18dead6_12 200001) =
    (false, true, true, false) := by decide

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文
第十五条　违反本规定，有下列行为之一的，可由烟草专卖行政主管部门取消其从事烟草专卖业务的资格：
（一）取得烟草专卖零售许可证的单位和个人销售非法生产的烟草制品或者在当地的烟草专卖批发企业以外渠道进货的；
（二）未在烟草专卖零售许可证注明的地点经营的；
（三）拒绝接受烟草专卖行政主管部门依法检查，拒不改正的。
任一情形 · 「违反本规定，有下列行为之一的，可由烟草专卖行政主管部门取消其从事烟草专卖业务的资格：」
-/
def check_6625d9a90b9b_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6625d9a90b9b_15 (x1 x2 x3 : Bool) :
    check_6625d9a90b9b_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6625d9a90b9b_15, and_assoc]
example : (check_6625d9a90b9b_15 false false false, check_6625d9a90b9b_15 false false true, check_6625d9a90b9b_15 true false false) =
    (false, true, true) := by decide

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文
第三十九条　本条例自2024年8月15日起施行。
施行日 · 「本条例自2024年8月15日起施行。」
-/
def check_331f7a43daa4_39 := reached 20240815
theorem rule_331f7a43daa4_39 (d : Nat) (h : check_331f7a43daa4_39 d) (later : Nat) (le : d ≤ later) :
    check_331f7a43daa4_39 later := reached_later h le
example : ¬ check_331f7a43daa4_39 20240814 ∧ check_331f7a43daa4_39 20240815 := by
  unfold check_331f7a43daa4_39 reached
  decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文
第十四条　首次业主大会会议筹备组应当拟定《业主大会议事规则》（草案）和《管理规约》（草案）、确认业主身份、确定业主在首次业主大会会议上的投票权数、确定业主委员会委员候选人产生办法及名单后，在首次业主大会会议召开15日前以书面形式在物业管理区域内公告。
首次业主大会会议筹备组应当自组成之日起30日内，在街道办事处（乡镇人民政府）组织下，召开首次业主大会会议，并选举产生业主委员会。
日数余量 · 「自组成之日起30日内」
-/
def check_eb7a7c354e0f_14 := remaining .day 30
theorem rule_eb7a7c354e0f_14 (used : Nat) :
    (∃ r : Int, check_eb7a7c354e0f_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eb7a7c354e0f_14 .day 29, check_eb7a7c354e0f_14 .day 30, check_eb7a7c354e0f_14 .day 31, check_eb7a7c354e0f_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文
第二十六条　物业服务企业取得资质证书后，应当在资质等级范围内从事物业管理活动。
物业服务企业的名称、法定代表人等事项发生变更的，应当在营业执照变更后15日内办理资质变更手续。
物业服务企业资质证书必须在物业服务企业办公场所明示。任何单位和个人不得伪造、涂改、出租、出借、转让资质证书。
日数余量 · 「15日内」
-/
def check_eb7a7c354e0f_26 := remaining .day 15
theorem rule_eb7a7c354e0f_26 (used : Nat) :
    (∃ r : Int, check_eb7a7c354e0f_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eb7a7c354e0f_26 .day 14, check_eb7a7c354e0f_26 .day 15, check_eb7a7c354e0f_26 .day 16, check_eb7a7c354e0f_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文
第三十八条　开发建设单位确定中标的物业服务企业后，应当在与中标的物业服务企业签订前期物业服务合同后30日内，持下列资料到市、县（市）物业管理行政主管部门备案：
（一）评标委员会的评标报告；
（二）中标人的投标文件等资料；
（三）前期物业服务合同；
（四）临时管理规约；
（五）招标代理委托合同；
（六）物业服务保证金交纳证明；
（七）物业专项维修资金代交代收保证书；
（八）法律、法规规定的其他材料。
市、县（市）物业行政主管部门备案后，向开发建设单位出具《实施物业管理证明》。
开发建设单位销售物业时，须向买受人明示前期物业服务合同。
日数余量 · 「30日内」
-/
def check_eb7a7c354e0f_38 := remaining .day 30
theorem rule_eb7a7c354e0f_38 (used : Nat) :
    (∃ r : Int, check_eb7a7c354e0f_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eb7a7c354e0f_38 .day 29, check_eb7a7c354e0f_38 .day 30, check_eb7a7c354e0f_38 .day 31, check_eb7a7c354e0f_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文
第四十二条　开发建设单位确定中标或者协议选聘的物业服务企业后30日内应当持下列资料到县（市）、区物业行政主管部门办理实施物业管理证明。
（一）《协议选聘物业服务企业批准书》；
（二）前期物业服务合同；
（三）物业服务保证金交纳证明；
（四）物业专项维修资金代交代收保证书。
符合条件的，县（市）、区物业行政主管部门向开发建设单位核发《实施物业管理证明》。
日数余量 · 「30日内」
-/
def check_eb7a7c354e0f_42 := remaining .day 30
theorem rule_eb7a7c354e0f_42 (used : Nat) :
    (∃ r : Int, check_eb7a7c354e0f_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eb7a7c354e0f_42 .day 29, check_eb7a7c354e0f_42 .day 30, check_eb7a7c354e0f_42 .day 31, check_eb7a7c354e0f_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文
第四十四条　开发建设单位与物业服务企业承接验收后，向物业服务企业移交下列资料：
（一）物业管理区域的竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等验收资料；
（二）设施设备的安装、使用和维护保养等技术资料；
（三）物业质量保修文件和物业使用说明文件；
（四）开发建设单位代收的专项维修资金的明细资料。
开发建设单位在与物业服务企业签订承接验收协议之日起30日内，向县（市）区物业行政主管部门备案。
日数余量 · 「30日内」
-/
def check_eb7a7c354e0f_44 := remaining .day 30
theorem rule_eb7a7c354e0f_44 (used : Nat) :
    (∃ r : Int, check_eb7a7c354e0f_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eb7a7c354e0f_44 .day 29, check_eb7a7c354e0f_44 .day 30, check_eb7a7c354e0f_44 .day 31, check_eb7a7c354e0f_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文
第六十三条　物业使用禁止下列行为：
（一）改变原建筑设计损坏房屋承重结构；
（二）违法搭建建筑物、构筑物；
（三）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险物品或者存放、铺设超负荷物品；
（四）油烟无组织排放；
（五）法律、法规和管理规约禁止的其他行为。
禁止行为 · 「物业使用禁止下列行为：」
-/
def check_eb7a7c354e0f_63 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_eb7a7c354e0f_63 (x1 x2 x3 x4 x5 : Bool) :
    check_eb7a7c354e0f_63 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_eb7a7c354e0f_63, and_assoc]
example : (check_eb7a7c354e0f_63 false false false false false, check_eb7a7c354e0f_63 false false false false true, check_eb7a7c354e0f_63 true false false false false) =
    (false, true, true) := by decide

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文
第三十三条　违反本条例规定，有下列情形之一的，由市场监督管理部门按照下列规定予以处罚：
（一）违反本条例第十条第二款规定，将国家明令淘汰、报废、不合格的零部件用于电梯安装、改造、修理的，依照《中华人民共和国产品质量法》等法律、法规的规定予以处罚。
（二）违反本条例第十条第一款、第十八条第八项规定，安装、改造、修理单位或者维护保养单位设置影响电梯正常运行技术障碍的，责令限期改正；逾期未改正的，处二万元以上十万元以下罚款。
（三）违反本条例第十一条第一款规定，受委托单位转委托或者变相转委托电梯安装、改造、修理业务的，责令停止违法行为，处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
（四）违反本条例第十四条第四项规定，电梯使用单位未在电梯轿厢显著位置标明相应标志、安全注意事项的，责令限期改正；逾期未改正的，处五千元以上二万元以下罚款。
（五）违反本条例第十八条第五项规定，电梯维护保养单位未全程进行音像记录的，责令改正，处一万元以上十万元以下罚款，有违法所得的，没收违法所得。
（六）违反本条例第十八条第六项规定，将电梯日常维护保养业务转包、分包的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
（七）违反本条例第二十五条规定，电梯检验、检测单位未全程进行音像记录的，责令改正，对机构处五万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款，情节严重的，吊销机构资质和有关人员的资格。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_757531087719_33 := inBand 500000 2000000
theorem rule_757531087719_33 (fen : Nat) :
    check_757531087719_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_757531087719_33 499999, check_757531087719_33 500000, check_757531087719_33 2000000, check_757531087719_33 2000001) =
    (false, true, true, false) := by decide

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文
第三十五条　本条例自2026年4月1日起施行。
施行日 · 「本条例自2026年4月1日起施行。」
-/
def check_757531087719_35 := reached 20260401
theorem rule_757531087719_35 (d : Nat) (h : check_757531087719_35 d) (later : Nat) (le : d ≤ later) :
    check_757531087719_35 later := reached_later h le
example : ¬ check_757531087719_35 20260331 ∧ check_757531087719_35 20260401 := by
  unfold check_757531087719_35 reached
  decide

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文
第二十五条　禁止下列损害绿地、树木和绿化设施的行为：
（一）毁林开垦、采石、采砂、采土以及其他毁林行为；
（二）在幼林地内砍柴、毁苗、放牧；
（三）在绿地上堆放物料、倾倒废弃物、停放车辆；
（四）攀折树木、采摘花草、践踏草坪；
（五）损害绿化设施；
（六）其它损害树木、绿地的行为。
禁止行为 · 「禁止下列损害绿地、树木和绿化设施的行为：」
-/
def check_97a3e3e7b107_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_97a3e3e7b107_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_97a3e3e7b107_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_97a3e3e7b107_25, and_assoc]
example : (check_97a3e3e7b107_25 false false false false false false, check_97a3e3e7b107_25 false false false false false true, check_97a3e3e7b107_25 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文
第十一条　申请从事餐厨垃圾收运特许经营的，应当具备下列条件：
（一）具有企业法人资格；
（二）有防臭味扩散、防遗撒、防滴漏功能的餐厨垃圾专用密闭运输车辆，并按规定安装管理信息系统等相关设施、设备；
（三）依法取得道路运输经营、货运汽车城区道路行驶等许可证件；
（四）具有固定的办公及机械设备、车辆停放场所；
（五）负责在餐厨垃圾排放单位设置餐厨垃圾收集容器；
（六）法律、法规、规章规定的其他条件。
全部条件 · 「申请从事餐厨垃圾收运特许经营的，应当具备下列条件：」
-/
def check_dd1d8ebdf679_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_dd1d8ebdf679_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_dd1d8ebdf679_11 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_dd1d8ebdf679_11, and_assoc]
example : (check_dd1d8ebdf679_11 true true true true true true, check_dd1d8ebdf679_11 true true true true true false, check_dd1d8ebdf679_11 false true true true true true) =
    (true, false, false) := by decide

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文
第十三条　申请从事餐厨垃圾处置特许经营的，应当具备下列条件：
（一）具有企业法人资格；
（二）处置设施厂房规划建设符合城乡规划、土地利用规划和市容与环境卫生事业发展规划；
（三）餐厨垃圾处置工艺和技术应当符合国家有关规定和技术规范；
（四）具有健全的工艺运行、设备管理、环境监测与保护、生产安全、计量统计等方面的管理制度；
（五）具有可行的废水、废气、废渣处理技术和达标排放方案，并按规定安装管理信息系统等相关设施、设备；
（六）法律、法规、规章规定的其他条件。
全部条件 · 「申请从事餐厨垃圾处置特许经营的，应当具备下列条件：」
-/
def check_dd1d8ebdf679_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_dd1d8ebdf679_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_dd1d8ebdf679_13 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_dd1d8ebdf679_13, and_assoc]
example : (check_dd1d8ebdf679_13 true true true true true true, check_dd1d8ebdf679_13 true true true true true false, check_dd1d8ebdf679_13 false true true true true true) =
    (true, false, false) := by decide

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文
第五条　高危体育经营活动实行行政许可制度。
经营高危体育活动应当具备下列条件：
（一）经营者是已经登记注册的企业、社团法人单位、个体工商户；
（二）相关体育设施符合国家标准；
（三）具有达到规定数量的取得相应国家职业资格证书或者职业技能等级证书的社会体育指导人员和救助人员；
（四）具有相应的安全保障、应急救援制度和措施。
全部条件 · 「经营高危体育活动应当具备下列条件：」
-/
def check_d67817f844a9_5 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_d67817f844a9_5 (x1 x2 x3 x4 : Bool) :
    check_d67817f844a9_5 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_d67817f844a9_5, and_assoc]
example : (check_d67817f844a9_5 true true true true, check_d67817f844a9_5 true true true false, check_d67817f844a9_5 false true true true) =
    (true, false, false) := by decide

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文
第十二条　违反本条例规定的，由市、县（市）体育行政主管部门按照下列规定予以处罚：
（一）违反第五条第一款规定，未经许可从事高危体育经营活动的，由县级以上地方人民政府体育行政部门会同有关部门责令限期关闭；逾期未关闭的，处以10万元以上50万元以下的罚款；有违法所得的，没收违法所得。
（二）违反第七条规定，未配备救护人员和救护设施的，责令其限期改正；逾期未改正的，责令其立即停止营业，并处以2000元至5000元的罚款。
（三）违反第九条第二款规定，未公示注意事项、未设置安全警示标志、未采取必要的安全防范措施的，责令其限期改正；逾期未改正的，处以2000元至5000元的罚款；情节严重的，责令其停止营业。
（四）违反第十一条规定，聘用未取得职业资格证书的人员从事体育专业技术工作的，责令其限期改正；逾期未改正的，处以2000元至5000元的罚款；情节严重的，责令其停止营业。
罚款区间 · 「10万元以上50万元以下的罚款」
-/
def check_d67817f844a9_12 := inBand 10000000 50000000
theorem rule_d67817f844a9_12 (fen : Nat) :
    check_d67817f844a9_12 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d67817f844a9_12 9999999, check_d67817f844a9_12 10000000, check_d67817f844a9_12 50000000, check_d67817f844a9_12 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
