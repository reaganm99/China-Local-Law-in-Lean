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

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文
第二十四条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《皖西日报》、六安市人民代表大会网站全文公布，并在《六安市人民代表大会常务委员会公报》上全文刊登。
在《六安市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_db41dffc243e_24 := remaining .day 20
theorem rule_db41dffc243e_24 (used : Nat) :
    (∃ r : Int, check_db41dffc243e_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_db41dffc243e_24 .day 19, check_db41dffc243e_24 .day 20, check_db41dffc243e_24 .day 21, check_db41dffc243e_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文
第五条　全面落实国家市场准入负面清单制度。国家市场准入负面清单以外的领域，各类市场主体均可以依法平等进入。
市场监管和相关部门应当持续优化市场主体登记办理流程，提供市场主体登记、公章刻制、涉税业务办理、银行预约开户、社保登记、住房公积金缴存登记和员工信息采集等一站式集成服务。除涉及前置许可外，对申请材料齐全、符合法定形式的，市场主体开办手续应当在一个工作日内办结。
实施企业住所（经营场所）登记申报承诺制改革和“一照多址”改革，推行住所（经营场所）在线核验。
探索推进“一业一证一码”改革，将行业准入涉及的多张许可证整合为一张行业综合许可证，并加载二维码，实现一证准营、一码查询。
市场监管和相关部门应当优化市场主体一般注销和简易注销办理流程。
工作日数余量 · 「一个工作日内」
-/
def check_48e94eece620_5 := remaining .workday 1
theorem rule_48e94eece620_5 (used : Nat) :
    (∃ r : Int, check_48e94eece620_5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_48e94eece620_5 .workday 0, check_48e94eece620_5 .workday 1, check_48e94eece620_5 .workday 2, check_48e94eece620_5 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文
第二十九条　国家机关及其工作人员在优化营商环境工作中，有下列情形之一的，由有关部门责令改正，依法依规追究责任：
（一）擅自增加或者变相增加办事事项、办事环节、办事材料、办事时限的；
（二）不履行依法作出的政策承诺或者不履行、不完全履行、迟延履行合同的；
（三）违法实施行政检查、行政处罚、行政强制等行政行为，妨碍市场主体正常生产经营活动的；
（四）法律法规规定的其他情形。
任一情形 · 「国家机关及其工作人员在优化营商环境工作中，有下列情形之一的，由有关部门责令改正，依法依规追究责任：」
-/
def check_48e94eece620_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_48e94eece620_29 (x1 x2 x3 x4 : Bool) :
    check_48e94eece620_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_48e94eece620_29, and_assoc]
example : (check_48e94eece620_29 false false false false, check_48e94eece620_29 false false false true, check_48e94eece620_29 true false false false) =
    (false, true, true) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第八条　养犬人（养犬单位、养犬个人）饲养犬只，应当按照规定定期免疫接种狂犬病疫苗，取得动物诊疗机构出具的免疫证明后三十日内向公安机关申请登记。
本条例实施前已经饲养的犬只，养犬人应当持动物诊疗机构出具的免疫证明，在本条例实施后六十日内向公安机关申请登记。
公安机关和农业农村部门应当为养犬登记、犬只免疫提供便民服务，统筹设置场所，逐步实行养犬网上登记。
日数余量 · 「三十日内」
-/
def check_eca105f5abf1_8 := remaining .day 30
theorem rule_eca105f5abf1_8 (used : Nat) :
    (∃ r : Int, check_eca105f5abf1_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eca105f5abf1_8 .day 29, check_eca105f5abf1_8 .day 30, check_eca105f5abf1_8 .day 31, check_eca105f5abf1_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第九条　重点管理区内，个人不得饲养禁养犬。禁养犬名录由市农业农村部门会同市公安机关根据国家有关规定和实际情况确定，并向社会公布。
本条例实施前在重点管理区已经饲养的禁养犬，养犬人在本条例实施后六十日内通过送养等方式合理处置。
日数余量 · 「六十日内」
-/
def check_eca105f5abf1_9 := remaining .day 60
theorem rule_eca105f5abf1_9 (used : Nat) :
    (∃ r : Int, check_eca105f5abf1_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_eca105f5abf1_9 .day 59, check_eca105f5abf1_9 .day 60, check_eca105f5abf1_9 .day 61, check_eca105f5abf1_9 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第十条　重点管理区内，个人饲养犬只的，每户限养一只。本条例实施前超过限养数量的犬只，养犬人在本条例实施后六十日内依法登记的，可以继续饲养。
日数余量 · 「六十日内」
-/
def check_eca105f5abf1_10 := remaining .day 60
theorem rule_eca105f5abf1_10 (used : Nat) :
    (∃ r : Int, check_eca105f5abf1_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_eca105f5abf1_10 .day 59, check_eca105f5abf1_10 .day 60, check_eca105f5abf1_10 .day 61, check_eca105f5abf1_10 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第十一条　个人申请养犬登记的，应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有固定住所；
（三）法律、法规规定的其他条件。
单位申请养犬登记的，应当符合下列条件：
（一）具有健全的养犬管理制度，配备管理人员；
（二）具有犬笼、犬舍等圈养设施；
（三）法律、法规规定的其他条件。
重点管理区内的单位申请养犬登记的，除符合前款规定的条件外，还应当具有护卫或者安全保护等特殊工作需要。
公安机关应当自收到养犬登记申请之日起七个工作日内完成审核。符合条件的，应当予以登记，核发养犬登记证、犬牌；不符合条件的，不予登记并书面说明理由。
工作日数余量 · 「自收到养犬登记申请之日起七个工作日内」
-/
def check_eca105f5abf1_11 := remaining .workday 7
theorem rule_eca105f5abf1_11 (used : Nat) :
    (∃ r : Int, check_eca105f5abf1_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_eca105f5abf1_11 .workday 6, check_eca105f5abf1_11 .workday 7, check_eca105f5abf1_11 .workday 8, check_eca105f5abf1_11 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第十三条　养犬登记证、犬牌遗失或者损毁的，养犬人应当在十五日内申请补办、补发。
补发犬牌的费用由养犬人承担。
日数余量 · 「十五日内」
-/
def check_eca105f5abf1_13 := remaining .day 15
theorem rule_eca105f5abf1_13 (used : Nat) :
    (∃ r : Int, check_eca105f5abf1_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eca105f5abf1_13 .day 14, check_eca105f5abf1_13 .day 15, check_eca105f5abf1_13 .day 16, check_eca105f5abf1_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第十六条　养犬人应当依法养犬、文明养犬，不得有下列行为：
（一）在楼道、楼顶、绿化带等物业共用部位以及城市绿地等公共区域饲养犬只；
（二）放任犬吠干扰他人正常生活；
（三）放任、驱使犬只恐吓、伤害他人；
（四）遗弃、虐待犬只；
（五）随意抛弃或者擅自掩埋病死、死因不明的犬只尸体；
（六）伪造、变造、买卖养犬有关证件；
（七）法律、法规禁止的其他行为。
禁止行为 · 「养犬人应当依法养犬、文明养犬，不得有下列行为：」
-/
def check_eca105f5abf1_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_eca105f5abf1_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_eca105f5abf1_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_eca105f5abf1_16, and_assoc]
example : (check_eca105f5abf1_16 false false false false false false false, check_eca105f5abf1_16 false false false false false false true, check_eca105f5abf1_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第二十七条　违反本条例第八条第一款、第二款规定，养犬未登记的，由公安机关责令养犬人在十日内补办手续；逾期未补办的，对个人处五百元以上一千元以下罚款，对单位处三千元以上五千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_eca105f5abf1_27 := inBand 50000 100000
theorem rule_eca105f5abf1_27 (fen : Nat) :
    check_eca105f5abf1_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_eca105f5abf1_27 49999, check_eca105f5abf1_27 50000, check_eca105f5abf1_27 100000, check_eca105f5abf1_27 100001) =
    (false, true, true, false) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第二十八条　违反本条例第九条第一款规定，重点管理区内，个人饲养禁养犬的，由公安机关责令养犬人在十日内依法处置；逾期不处置的，没收犬只，并处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_eca105f5abf1_28 := inBand 100000 300000
theorem rule_eca105f5abf1_28 (fen : Nat) :
    check_eca105f5abf1_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_eca105f5abf1_28 99999, check_eca105f5abf1_28 100000, check_eca105f5abf1_28 300000, check_eca105f5abf1_28 300001) =
    (false, true, true, false) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第二十九条　违反本条例第十条规定，重点管理区内，个人养犬超过限养数量的，由公安机关责令养犬人在十日内依法处置；逾期不处置的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_eca105f5abf1_29 := inBand 50000 100000
theorem rule_eca105f5abf1_29 (fen : Nat) :
    check_eca105f5abf1_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_eca105f5abf1_29 49999, check_eca105f5abf1_29 50000, check_eca105f5abf1_29 100000, check_eca105f5abf1_29 100001) =
    (false, true, true, false) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第三十条　违反本条例第十二条规定，未按照规定办理延续、变更、注销登记的，由公安机关责令养犬人在十日内改正；逾期未改正的，对个人处一百元以上三百元以下罚款，对单位处一千元以上二千元以下罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_eca105f5abf1_30 := inBand 10000 30000
theorem rule_eca105f5abf1_30 (fen : Nat) :
    check_eca105f5abf1_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_eca105f5abf1_30 9999, check_eca105f5abf1_30 10000, check_eca105f5abf1_30 30000, check_eca105f5abf1_30 30001) =
    (false, true, true, false) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第三十一条　违反本条例第十四条第一款规定，携带禁养犬进入重点管理区的，由公安机关责令改正，拒不改正的，处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_eca105f5abf1_31 := inBand 100000 200000
theorem rule_eca105f5abf1_31 (fen : Nat) :
    check_eca105f5abf1_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_eca105f5abf1_31 99999, check_eca105f5abf1_31 100000, check_eca105f5abf1_31 200000, check_eca105f5abf1_31 200001) =
    (false, true, true, false) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第三十二条　违反本条例第十六条第一项规定，在楼道、楼顶、绿化带等物业共用部位以及城市绿地等公共区域饲养犬只的，由城市管理部门责令改正，拒不改正的，对个人处二百元以上五百元以下罚款，对单位处五百元以上一千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_eca105f5abf1_32 := inBand 20000 50000
theorem rule_eca105f5abf1_32 (fen : Nat) :
    check_eca105f5abf1_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_eca105f5abf1_32 19999, check_eca105f5abf1_32 20000, check_eca105f5abf1_32 50000, check_eca105f5abf1_32 50001) =
    (false, true, true, false) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第三十三条　违反本条例第十七条第一款第二项、第三项规定，携带犬只外出未佩戴犬牌或者未用犬链（绳）牵引的，由公安机关责令改正，拒不改正的，处五十元以上一百元以下罚款。
违反本条例第十七条第一款第六项规定，养犬人未即时清除犬只粪便，影响环境卫生的，由城市管理部门处五十元以上二百元以下罚款。
违反本条例第十七条第二款规定，重点管理区内，携带单位饲养的禁养犬外出遛犬的，放任单位饲养的禁养犬离开本单位的，因登记、免疫、诊疗等原因确需离开本单位未佩戴嘴套或者未装入犬笼犬袋的，由公安机关责令改正，拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_eca105f5abf1_33 := inBand 5000 10000
theorem rule_eca105f5abf1_33 (fen : Nat) :
    check_eca105f5abf1_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_eca105f5abf1_33 4999, check_eca105f5abf1_33 5000, check_eca105f5abf1_33 10000, check_eca105f5abf1_33 10001) =
    (false, true, true, false) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文
第三十四条　违反本条例第十八条第一款规定，携带犬只进入犬只禁入场所的，由城市管理部门责令改正，拒不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_eca105f5abf1_34 := inBand 5000 10000
theorem rule_eca105f5abf1_34 (fen : Nat) :
    check_eca105f5abf1_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_eca105f5abf1_34 4999, check_eca105f5abf1_34 5000, check_eca105f5abf1_34 10000, check_eca105f5abf1_34 10001) =
    (false, true, true, false) := by decide

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文
第十六条　城市管理行政执法部门在证据可能灭失或者以后难以取得的情况下，经负责人批准，可以先行登记保存。
对先行登记保存的证据，应当在七日内及时作出处理决定；不能作出处理决定的，应当解除先行登记保存措施；逾期未作出处理决定的，视为自动解除先行登记保存措施。
实施先行登记保存，应当当场制作清单并交付当事人。清单应当由城市管理执法人员和当事人签名或者盖章。
先行登记保存的清单应当载明下列事项：
（一）当事人姓名或者名称、地址、联系方式；
（二）先行登记保存的工具和其他物品的名称、种类、规格、数量和表面完好程度；
（三）当事人领回工具和其他物品的条件；
（四）行政执法机关的名称、印章和日期；
（五）其他应当载明的事项。
日数余量 · 「七日内」
-/
def check_dd412df72c76_16 := remaining .day 7
theorem rule_dd412df72c76_16 (used : Nat) :
    (∃ r : Int, check_dd412df72c76_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_dd412df72c76_16 .day 6, check_dd412df72c76_16 .day 7, check_dd412df72c76_16 .day 8, check_dd412df72c76_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文
第二十七条　有下列情形之一的，城市管理行政执法部门可以书面请求有关行政管理部门给予协助：
（一）需要的文书、资料、信息为其他行政管理部门所掌握，自行收集难以取得的；
（二）需要出具专业认定意见的；
（三）其他需要协助的情形。
城市管理行政执法部门调取文书、资料、信息的，有关行政管理部门应当在五个工作日内提供；情况复杂的，经有关行政管理部门负责人批准，可以延长五个工作日。不能提供协助的，应当书面说明理由。
需要出具专业认定意见的，有关行政管理部门应当在十个工作日内出具认定意见；情况复杂的，经有关行政管理部门负责人批准，可以延长十个工作日。出具专业认定意见需要检验、检测、检疫或者鉴定的，所需时间不计算在期限内。法律法规另有规定的，从其规定。
工作日数余量 · 「五个工作日内」
-/
def check_dd412df72c76_27 := remaining .workday 5
theorem rule_dd412df72c76_27 (used : Nat) :
    (∃ r : Int, check_dd412df72c76_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_dd412df72c76_27 .workday 4, check_dd412df72c76_27 .workday 5, check_dd412df72c76_27 .workday 6, check_dd412df72c76_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文
第三十四条　有关行政管理部门及其工作人员有下列情形之一的，责令改正，可以对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）继续行使已经集中行使的行政处罚权以及相应行政强制权的；
（二）拒不履行部门监管责任的；
（三）拒绝或者拖延通报有关行政管理信息的；
（四）拒绝、拖延提供有关资料或者出具专业认定意见的；
（五）应当移送而不移送、不应当移送而移送，或者推诿、拖延办理移送案件的；
（六）其他不履行职责的情形。
任一情形 · 「有关行政管理部门及其工作人员有下列情形之一的，责令改正，可以对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_dd412df72c76_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_dd412df72c76_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_dd412df72c76_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_dd412df72c76_34, and_assoc]
example : (check_dd412df72c76_34 false false false false false false, check_dd412df72c76_34 false false false false false true, check_dd412df72c76_34 true false false false false false) =
    (false, true, true) := by decide

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文
第十四条　城市绿化工程完工后，建设单位应当依法组织验收，验收合格的，应当在十五个工作日内将竣工资料报送城市绿化行政主管部门。
工作日数余量 · 「十五个工作日内」
-/
def check_82f56865cb01_14 := remaining .workday 15
theorem rule_82f56865cb01_14 (used : Nat) :
    (∃ r : Int, check_82f56865cb01_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_82f56865cb01_14 .workday 14, check_82f56865cb01_14 .workday 15, check_82f56865cb01_14 .workday 16, check_82f56865cb01_14 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文
第二十二条　有下列情形之一，确需大修剪城市树木的，应当向园林绿化管理机构报告并接受技术指导：
（一）影响房屋采光、通风和居住安全的；
（二）影响交通、电力、通信以及其他设施安全的；
（三）其他影响城市建设和管理的情形。
任一情形 · 「有下列情形之一，确需大修剪城市树木的，应当向园林绿化管理机构报告并接受技术指导：」
-/
def check_82f56865cb01_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_82f56865cb01_22 (x1 x2 x3 : Bool) :
    check_82f56865cb01_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_82f56865cb01_22, and_assoc]
example : (check_82f56865cb01_22 false false false, check_82f56865cb01_22 false false true, check_82f56865cb01_22 true false false) =
    (false, true, true) := by decide

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文
第二十五条　禁止下列损坏城市绿化及其设施的行为：
（一）攀折、钉栓、刻划树木，剥取树皮、掘取树根等；
（二）损坏花卉、灌木、草坪等；
（三）在城市绿地内倾倒污水、垃圾等有害物质；
（四）在城市绿地内耕种农作物、饲养家禽家畜；
（五）在城市绿地内挖土取石、焚烧物品、堆放物料；
（六）擅自在城市绿地内摆摊设点、停放车辆；
（七）损坏花坛、栏杆、座椅、健身器材、雕塑小品等；
（八）其他损坏城市绿化及其设施的行为。
禁止行为 · 「禁止下列损坏城市绿化及其设施的行为：」
-/
def check_82f56865cb01_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_82f56865cb01_25 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_82f56865cb01_25 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_82f56865cb01_25, and_assoc]
example : (check_82f56865cb01_25 false false false false false false false false, check_82f56865cb01_25 false false false false false false false true, check_82f56865cb01_25 true false false false false false false false) =
    (false, true, true) := by decide

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文
第二十六条　违反本条例第二十一条规定，擅自占用城市绿地或者临时占用城市绿地超过批准期限的，由城市管理部门责令限期退还、恢复原状，可以并处所占绿地面积每平方米五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_82f56865cb01_26 := inBand 50000 100000
theorem rule_82f56865cb01_26 (fen : Nat) :
    check_82f56865cb01_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_82f56865cb01_26 49999, check_82f56865cb01_26 50000, check_82f56865cb01_26 100000, check_82f56865cb01_26 100001) =
    (false, true, true, false) := by decide

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文
第二十八条　违反本条例第二十五条第一项、第二项规定，由城市管理部门责令停止侵害、恢复原状或者采取其他补救措施，可以并处五十元以上二百元以下的罚款；情节严重的，可以并处二百元以上一千元以下的罚款。
违反本条例第二十五条第三项至第七项规定，由城市管理部门责令停止侵害、恢复原状或者采取其他补救措施，可以并处二百元以上一千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_82f56865cb01_28 := inBand 5000 20000
theorem rule_82f56865cb01_28 (fen : Nat) :
    check_82f56865cb01_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_82f56865cb01_28 4999, check_82f56865cb01_28 5000, check_82f56865cb01_28 20000, check_82f56865cb01_28 20001) =
    (false, true, true, false) := by decide

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文
第三十一条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_82f56865cb01_31 := reached 20240101
theorem rule_82f56865cb01_31 (d : Nat) (h : check_82f56865cb01_31 d) (later : Nat) (le : d ≤ later) :
    check_82f56865cb01_31 later := reached_later h le
example : ¬ check_82f56865cb01_31 20231231 ∧ check_82f56865cb01_31 20240101 := by
  unfold check_82f56865cb01_31 reached
  decide

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文
第二十一条　禁止下列影响交通秩序的不文明行为：
（一）驾驶机动车乱停放、乱穿插、乱鸣笛，不规范使用灯光，行经斑马线不礼让行人；
（二）驾驶机动车、非机动车不按照交通信号灯、标志、标线行驶，逆向行驶，超速行驶，违法占用人行道、消防通道、应急车道；
（三）以私装地锁、地桩,堆放物品等方式占用公共停车位；
（四）驾驶和乘坐机动车不按照规定使用安全带，驾驶和乘坐摩托车不佩戴安全头盔；
（五）从车辆中向外抛物；
（六）违反规定为摩托车、非机动车加装遮阳篷（伞）；
（七）乘坐公共交通工具干扰驾驶员正常驾驶；
（八）行人不按照交通信号灯通行，乱穿马路，翻越交通护栏；
（九）其他影响交通秩序的不文明行为。
禁止行为 · 「禁止下列影响交通秩序的不文明行为：」
-/
def check_31e7b31fb763_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_31e7b31fb763_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_31e7b31fb763_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_31e7b31fb763_21, and_assoc]
example : (check_31e7b31fb763_21 false false false false false false false false false, check_31e7b31fb763_21 false false false false false false false false true, check_31e7b31fb763_21 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文
第二十三条　禁止下列网络不文明行为：
（一）编造、发布和传播虚假、低俗、迷信等不良信息；
（二）擅自泄露他人信息和隐私；
（三）以发帖、跟帖、转发、评论等方式侮辱、诽谤他人；
（四）其他网络不文明行为。
禁止行为 · 「禁止下列网络不文明行为：」
-/
def check_31e7b31fb763_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_31e7b31fb763_23 (x1 x2 x3 x4 : Bool) :
    check_31e7b31fb763_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_31e7b31fb763_23, and_assoc]
example : (check_31e7b31fb763_23 false false false false, check_31e7b31fb763_23 false false false true, check_31e7b31fb763_23 true false false false) =
    (false, true, true) := by decide

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文
第二十六条　禁止下列养犬不文明行为：
（一）携犬出户不束犬链（绳）牵引；
（二）携犬出户不及时清除犬便；
（三）携犬（除导盲犬外）乘坐公共交通工具、进入室内公共场所和设有禁入标志的室外公共场所；
（四）干扰他人正常生活。
禁止行为 · 「禁止下列养犬不文明行为：」
-/
def check_31e7b31fb763_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_31e7b31fb763_26 (x1 x2 x3 x4 : Bool) :
    check_31e7b31fb763_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_31e7b31fb763_26, and_assoc]
example : (check_31e7b31fb763_26 false false false false, check_31e7b31fb763_26 false false false true, check_31e7b31fb763_26 true false false false) =
    (false, true, true) := by decide

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文
第三十七条　违反本条例第二十六条第一项规定，携犬出户不束犬链（绳）牵引的，由公安机关责令改正，拒不改正的，处五十元以上一百元以下罚款。
违反本条例第二十六条第二项规定，携犬出户不及时清除犬便，影响环境卫生的，由城市管理部门处五十元以上二百元以下罚款。
违反本条例第二十六条第四项规定，饲养犬只干扰他人正常生活的，由公安机关给予警告；警告后不改正的，或者放任犬只恐吓他人的，处二百元以上五百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_31e7b31fb763_37 := inBand 5000 10000
theorem rule_31e7b31fb763_37 (fen : Nat) :
    check_31e7b31fb763_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_31e7b31fb763_37 4999, check_31e7b31fb763_37 5000, check_31e7b31fb763_37 10000, check_31e7b31fb763_37 10001) =
    (false, true, true, false) := by decide

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文
第四十条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_31e7b31fb763_40 := reached 20201101
theorem rule_31e7b31fb763_40 (d : Nat) (h : check_31e7b31fb763_40 d) (later : Nat) (le : d ≤ later) :
    check_31e7b31fb763_40 later := reached_later h le
example : ¬ check_31e7b31fb763_40 20201031 ∧ check_31e7b31fb763_40 20201101 := by
  unfold check_31e7b31fb763_40 reached
  decide

/- 《六安市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537
原文
第十六条　违反本条例第七条第一款，第八条第一款，第九条第一款，第十条的规定，在禁止燃放烟花爆竹的时间、区域、地点燃放烟花爆竹的，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处三百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「三百元以上五百元以下的罚款」
-/
def check_3dffe9e86d10_16 := inBand 30000 50000
theorem rule_3dffe9e86d10_16 (fen : Nat) :
    check_3dffe9e86d10_16 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_3dffe9e86d10_16 29999, check_3dffe9e86d10_16 30000, check_3dffe9e86d10_16 50000, check_3dffe9e86d10_16 50001) =
    (false, true, true, false) := by decide

/- 《六安市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537
原文
第十七条　批发企业违反本条例第十二条第一款的规定，在烟花爆竹经营许可证载明的储存场所以外储存烟花爆竹的，由安全生产监督管理部门责令其限期改正，处一万元以上三万元以下的罚款。
零售经营者违反本条例第十二条第二款的规定，存放烟花爆竹数量超过零售许可证载明数量的，由安全生产监督管理部门责令其限期改正，处二千元以上五千元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_3dffe9e86d10_17 := inBand 200000 500000
theorem rule_3dffe9e86d10_17 (fen : Nat) :
    check_3dffe9e86d10_17 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_3dffe9e86d10_17 199999, check_3dffe9e86d10_17 200000, check_3dffe9e86d10_17 500000, check_3dffe9e86d10_17 500001) =
    (false, true, true, false) := by decide

/- 《六安市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537
原文
第十九条　有关行政管理部门及其工作人员在燃放烟花爆竹管理工作中违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人依法给予处分：
（一）未按照规定落实燃放烟花爆竹行政管理主体责任的；
（二）对非法经营、燃放烟花爆竹的行为不依法查处的；
（三）未设置禁止或者限制燃放警示标识的；
（四）对举报人的举报不受理、不及时处理的；
（五）泄露举报人身份信息的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「有关行政管理部门及其工作人员在燃放烟花爆竹管理工作中违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人依法给予处分：」
-/
def check_3dffe9e86d10_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3dffe9e86d10_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3dffe9e86d10_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3dffe9e86d10_19, and_assoc]
example : (check_3dffe9e86d10_19 false false false false false false, check_3dffe9e86d10_19 false false false false false true, check_3dffe9e86d10_19 true false false false false false) =
    (false, true, true) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第十二条　业主筹备成立业主大会的，应当在街道办事处、乡镇人民政府的指导下，成立业主大会会议筹备组。县级人民政府物业管理行政主管部门可以对筹备组成员进行培训。
符合首次业主大会会议召开条件，但未及时召开大会的，街道办事处、乡镇人民政府应当在接到建设单位、前期物业服务企业或者业主书面报告之日起四十五日内组建业主大会会议筹备组。未按照规定组建筹备组的，县级人民政府物业管理行政主管部门督促限期组建。
日数余量 · 「四十五日内」
-/
def check_f884e4c798b8_12 := remaining .day 45
theorem rule_f884e4c798b8_12 (used : Nat) :
    (∃ r : Int, check_f884e4c798b8_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_f884e4c798b8_12 .day 44, check_f884e4c798b8_12 .day 45, check_f884e4c798b8_12 .day 46, check_f884e4c798b8_12 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第二十条　前期物业管理期间，建设单位不得擅自终止前期物业服务合同。
前期物业管理期间，有下列情形之一的，建设单位应当依法重新选聘物业服务企业：
（一）因物业服务企业严重违约而解除合同的；
（二）物业服务企业提前解除合同的；
（三）物业服务企业终止的；
（四）不能达成续聘协议的；
（五）法律、法规规定的其他情形。
建设单位重新选聘物业服务企业的，物业服务标准不得低于首次合同约定。
建设单位应当自新的物业服务企业确定后十日内，将更换物业服务企业的情况在物业管理区域内显著位置公示，并告知物业买受人。
日数余量 · 「十日内」
-/
def check_f884e4c798b8_20 := remaining .day 10
theorem rule_f884e4c798b8_20 (used : Nat) :
    (∃ r : Int, check_f884e4c798b8_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f884e4c798b8_20 .day 9, check_f884e4c798b8_20 .day 10, check_f884e4c798b8_20 .day 11, check_f884e4c798b8_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第二十六条　业主委员会应当与业主大会选聘的物业服务企业订立书面物业服务合同。
物业服务企业应当自物业服务合同签订之日起三十日内，将物业服务合同报送县级人民政府物业管理行政主管部门、街道办事处或者乡镇人民政府。
日数余量 · 「自物业服务合同签订之日起三十日内」
-/
def check_f884e4c798b8_26 := remaining .day 30
theorem rule_f884e4c798b8_26 (used : Nat) :
    (∃ r : Int, check_f884e4c798b8_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f884e4c798b8_26 .day 29, check_f884e4c798b8_26 .day 30, check_f884e4c798b8_26 .day 31, check_f884e4c798b8_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第二十七条　物业服务企业不得有下列行为：
（一）擅自提高物业服务收费标准、增设收费项目；
（二）擅自处分属于业主的物业共用部位、共用设施设备；
（三）擅自改变物业服务用房的用途；
（四）擅自撤离物业管理区域；
（五）低于物业服务合同约定的标准提供服务；
（六）不按照规定移交资料和财物；
（七）挪用专项维修资金；
（八）侵占属于业主共有的公共收益；
（九）泄露业主个人信息；
（十）法律、法规禁止的其他情形。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_f884e4c798b8_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_f884e4c798b8_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_f884e4c798b8_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_f884e4c798b8_27, and_assoc]
example : (check_f884e4c798b8_27 false false false false false false false false false false, check_f884e4c798b8_27 false false false false false false false false false true, check_f884e4c798b8_27 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第四十九条　违反本条例第二十一条的规定，建设单位在物业管理区域内未按照规定配置物业服务用房的，由县级以上人民政府房地产行政主管部门责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_f884e4c798b8_49 := inBand 10000000 50000000
theorem rule_f884e4c798b8_49 (fen : Nat) :
    check_f884e4c798b8_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_f884e4c798b8_49 9999999, check_f884e4c798b8_49 10000000, check_f884e4c798b8_49 50000000, check_f884e4c798b8_49 50000001) =
    (false, true, true, false) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第五十条　违反本条例第三十七条第一款第三项的规定，将没有防水要求的房间或者阳台改为卫生间、厨房间的，由县级以上人民政府房地产行政主管部门责令改正，恢复原状，对装修人处五百元以上一千元以下的罚款，对装修企业处一千元以上一万元以下的罚款。
违反本条例第三十七条第一款第四项的规定，擅自改变业主自有建筑物及其附属设施用途的，由业主委员会根据管理规约约定进行协调、处理；协调处理不成的，由物业管理行政主管部门或者其他依法行使监督管理权的部门责令改正，恢复原状；情节严重的，可以处五千元以上二万元以下的罚款。
违反本条例第三十七条第一款第十二项的规定，在公共绿地内种植蔬菜等侵占和损坏公共绿化及其附属设施的，由城市管理部门责令停止侵害、限期改正、恢复原状；拒不改正的，可以处二百元以上一千元以下的罚款，造成损失的，依法承担赔偿责任。
违反本条例第三十七条第一款第十三项的规定，饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜，影响市容和环境卫生的，由城市管理部门责令限期处理或者予以没收，可以并处五十元以上二百元以下的罚款。
违反本条例第三十七条第二款的规定，物业服务企业对物业管理区域内违法行为不劝阻，或者劝阻无效后不报告的，由物业管理行政主管部门责令改正。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_f884e4c798b8_50 := inBand 50000 100000
theorem rule_f884e4c798b8_50 (fen : Nat) :
    check_f884e4c798b8_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f884e4c798b8_50 49999, check_f884e4c798b8_50 50000, check_f884e4c798b8_50 100000, check_f884e4c798b8_50 100001) =
    (false, true, true, false) := by decide

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文
第二十三条　违反本条例第十七条第一款第二项规定，未按照环境卫生作业标准和作业规范，在规定时间内分类收集、运输生活垃圾的，由生活垃圾分类监督管理部门责令立即改正；拒不改正的，处五千元以上三万元以下罚款。
违反本条例第十七条第一款第三项规定，未实行密闭运输的，由生活垃圾分类监督管理部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。在运输途中，丢弃、遗撒生活垃圾的，由生活垃圾分类监督管理部门按照《中华人民共和国生态环境法典》的规定予以处罚。
违反本条例第十七条第一款第四项规定，未及时复位收集设施，清理作业场地，保持收集设施、运输车辆和周边环境干净整洁的，由生活垃圾分类监督管理部门责令立即改正；拒不改正的，处五千元以上三万元以下罚款。
违反本条例第十七条第一款第七项规定，未经批准擅自停业、歇业的，由生活垃圾分类监督管理部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_fd6373e643ed_23 := inBand 200000 2000000
theorem rule_fd6373e643ed_23 (fen : Nat) :
    check_fd6373e643ed_23 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_fd6373e643ed_23 199999, check_fd6373e643ed_23 200000, check_fd6373e643ed_23 2000000, check_fd6373e643ed_23 2000001) =
    (false, true, true, false) := by decide

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文
第二十四条　违反本条例第十八条第一项规定，未按照国家有关规定和技术标准处理生活垃圾的，由生活垃圾分类监督管理部门责令限期改正；逾期不改正的，处三万元以上十万元以下罚款。
违反本条例第十八条第二项规定，未按照要求配备生活垃圾处理设施设备，保持设施设备正常运行的，由生活垃圾分类监督管理部门责令限期改正；逾期不改正的，处三万元以上十万元以下罚款。
违反本条例第十八条第五项规定，未经批准擅自停业、歇业的，由生活垃圾分类监督管理部门责令限期改正，处十万元以上一百万元以下罚款，并没收违法所得。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_fd6373e643ed_24 := inBand 10000000 100000000
theorem rule_fd6373e643ed_24 (fen : Nat) :
    check_fd6373e643ed_24 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_fd6373e643ed_24 9999999, check_fd6373e643ed_24 10000000, check_fd6373e643ed_24 100000000, check_fd6373e643ed_24 100000001) =
    (false, true, true, false) := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第十条　电梯维护保养单位首次在本市开展维护保养业务前，应当将单位名称、主要负责人、许可信息、办公场所、持证作业人员、联系电话（应急救援电话）等信息报市市场监督管理部门。
电梯维护保养单位应当将所维护保养电梯的使用单位、电梯数量、维护保养责任人姓名及联系方式等信息告知电梯所在地县（区）市场监督管理部门。
本条规定的信息发生变更的，应当在变更之日起十日内，告知相应的市场监督管理部门。
日数余量 · 「十日内」
-/
def check_20a50979c7ae_10 := remaining .day 10
theorem rule_20a50979c7ae_10 (used : Nat) :
    (∃ r : Int, check_20a50979c7ae_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_20a50979c7ae_10 .day 9, check_20a50979c7ae_10 .day 10, check_20a50979c7ae_10 .day 11, check_20a50979c7ae_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第十二条　电梯有下列情形之一的，使用单位应当根据实际情况，增加维护保养频次和项目：
（一）在公众聚集场所使用的；
（二）使用年限超过十五年的；
（三）日常监督管理过程中发现问题较多的；
（四）其他应当增加维护保养频次和项目的。
任一情形 · 「电梯有下列情形之一的，使用单位应当根据实际情况，增加维护保养频次和项目：」
-/
def check_20a50979c7ae_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_20a50979c7ae_12 (x1 x2 x3 x4 : Bool) :
    check_20a50979c7ae_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_20a50979c7ae_12, and_assoc]
example : (check_20a50979c7ae_12 false false false false, check_20a50979c7ae_12 false false false true, check_20a50979c7ae_12 true false false false) =
    (false, true, true) := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第十三条　电梯检验、检测机构发现电梯有下列情形之一的，不得实施检验、检测，并向市场监督管理部门报告：
（一）未进行使用登记的；
（二）使用单位未与维护保养单位签订维护保养合同的；
（三）维护保养单位未按照安全技术规范，对所维护保养的电梯提供维护保养记录的。
任一情形 · 「电梯检验、检测机构发现电梯有下列情形之一的，不得实施检验、检测，并向市场监督管理部门报告：」
-/
def check_20a50979c7ae_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_20a50979c7ae_13 (x1 x2 x3 : Bool) :
    check_20a50979c7ae_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_20a50979c7ae_13, and_assoc]
example : (check_20a50979c7ae_13 false false false, check_20a50979c7ae_13 false false true, check_20a50979c7ae_13 true false false) =
    (false, true, true) := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第十八条　违反本条例第七条第一款第六项规定，未保持电梯紧急报警装置有效应答的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
违反本条例第七条第三款规定，使用单位擅自停用住宅小区电梯的，由市场监督管理部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_20a50979c7ae_18 := inBand 1000000 3000000
theorem rule_20a50979c7ae_18 (fen : Nat) :
    check_20a50979c7ae_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_20a50979c7ae_18 999999, check_20a50979c7ae_18 1000000, check_20a50979c7ae_18 3000000, check_20a50979c7ae_18 3000001) =
    (false, true, true, false) := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第二十条　违反本条例第十一条第一款第五项规定，现场持证作业人员少于一人的，由市场监督管理部门责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_20a50979c7ae_20 := inBand 1000000 10000000
theorem rule_20a50979c7ae_20 (fen : Nat) :
    check_20a50979c7ae_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_20a50979c7ae_20 999999, check_20a50979c7ae_20 1000000, check_20a50979c7ae_20 10000000, check_20a50979c7ae_20 10000001) =
    (false, true, true, false) := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第二十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_20a50979c7ae_22 := reached 20250101
theorem rule_20a50979c7ae_22 (d : Nat) (h : check_20a50979c7ae_22 d) (later : Nat) (le : d ≤ later) :
    check_20a50979c7ae_22 later := reached_later h le
example : ¬ check_20a50979c7ae_22 20241231 ∧ check_20a50979c7ae_22 20250101 := by
  unfold check_20a50979c7ae_22 reached
  decide

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文
第三十二条　国家机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违法决策造成革命遗址遗迹及其历史风貌损毁的；
（二）对发现的违法行为不及时查处或者有其他不依法履行职责行为，造成革命遗址遗迹损坏等严重后果的；
（三）其他滥用职权、玩忽职守、徇私舞弊等行为。
任一情形 · 「国家机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_11cf1ac2f1c6_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_11cf1ac2f1c6_32 (x1 x2 x3 : Bool) :
    check_11cf1ac2f1c6_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_11cf1ac2f1c6_32, and_assoc]
example : (check_11cf1ac2f1c6_32 false false false, check_11cf1ac2f1c6_32 false false true, check_11cf1ac2f1c6_32 true false false) =
    (false, true, true) := by decide

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文
第二十七条　违反本条例第十条第一款第六项规定的，由县级以上人民政府水行政主管部门责令纠正违法行为、采取补救措施，对经营性违法行为处二千元以上一万元以下的罚款；对非经营性违法行为处二百元以上一千元以下的罚款。
违反本条例第十条第一款第七项规定的，由县级以上人民政府林业行政主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木和植被价值一倍以上五倍以下的罚款。
违反本条例第十条第一款第八项和第十一条第一款第五项规定的，由县级以上人民政府国土资源或者水行政主管部门责令停止违法行为，没收违法所得，并处二万元以上五万元以下的罚款。
违反本条例第十条第一款第九项规定的，由县级以上人民政府农业（渔业）行政主管部门没收违法所得，处一万元以上五万元以下的罚款，情节严重的，并处没收渔具，吊销捕捞许可证。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_6db625576631_27 := inBand 200000 1000000
theorem rule_6db625576631_27 (fen : Nat) :
    check_6db625576631_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6db625576631_27 199999, check_6db625576631_27 200000, check_6db625576631_27 1000000, check_6db625576631_27 1000001) =
    (false, true, true, false) := by decide

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文
第二十八条　违反本条例第十一条第一款第六项和第十二条第一款第三项规定的，由县级以上人民政府交通运输（海事）、农业（渔业）行政主管部门责令驶离，处警告；仍不驶离或者多次停泊的，处二千元以上一万元以下的罚款。
违反本条例第十一条第一款第七项规定的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，处警告，可以处一百元以上五百元以下的罚款。
违反本条例第十一条第一款第八项规定的，由动物卫生监督机构责令无害化处理，所需处理费用由违法行为人承担，可以处五百元以上三千元以下的罚款。
违反本条例第十一条第一款第九项规定的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，采取补救措施，对单位处二千元以上一万元以下的罚款，对个人处五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_6db625576631_28 := inBand 10000 50000
theorem rule_6db625576631_28 (fen : Nat) :
    check_6db625576631_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_6db625576631_28 9999, check_6db625576631_28 10000, check_6db625576631_28 50000, check_6db625576631_28 50001) =
    (false, true, true, false) := by decide

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文
第三十条　各级人民政府、环境保护行政主管部门和其他有关部门、机构及其工作人员，在饮用水水源环境保护管理工作中违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人依法给予处分，构成犯罪的，依法追究刑事责任：
（一）违反饮用水水源环境保护规划审批建设项目的；
（二）未依法划定或者调整饮用水水源保护区的；
（三）未依法设置地理界标、警示标志和隔离防护设施的；
（四）未经环境影响评价，颁发重要饮用水水源保护区上游河道采砂许可证的；
（五）未按照规定开展水质监测和发布水质信息的；
（六）未按照规定开展饮用水水源保护区巡查的；
（七）未编制饮用水水源污染事故应急预案的；
（八）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府、环境保护行政主管部门和其他有关部门、机构及其工作人员，在饮用水水源环境保护管理工作中违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人依法给予处分，构成犯罪的，依法追究刑事责任：」
-/
def check_6db625576631_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6db625576631_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6db625576631_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6db625576631_30, and_assoc]
example : (check_6db625576631_30 false false false false false false false false, check_6db625576631_30 false false false false false false false true, check_6db625576631_30 true false false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
