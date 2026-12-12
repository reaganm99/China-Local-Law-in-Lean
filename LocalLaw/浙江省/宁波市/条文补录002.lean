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

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文
第二十七条　评估机构应当按照委托协议的约定，向市、区（县、市）人民政府和被补偿人提供分户评估结果，并在拟征收土地所在的村、村民小组范围内公示，公示时间不少于十日。
被补偿人对分户评估结果有异议的，可以在公示期内，向出具评估结果的评估机构书面申请复核。评估机构收到书面复核申请后，应当在十日内出具书面复核结果。
被补偿人对复核结果仍有异议的，可以自收到复核结果之日起十日内，向市房地产价格评估专家委员会书面申请鉴定。鉴定费用由申请人承担；鉴定撤销原评估结果的，鉴定费用由原评估机构承担。
日数余量 · 「自收到复核结果之日起十日内」
-/
def check_1c9aab94460e_27 := remaining .day 10
theorem rule_1c9aab94460e_27 (used : Nat) :
    (∃ r : Int, check_1c9aab94460e_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1c9aab94460e_27 .day 9, check_1c9aab94460e_27 .day 10, check_1c9aab94460e_27 .day 11, check_1c9aab94460e_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文
第三十一条　被补偿人及其家庭人员具有下列情形之一的，在适用低限安置标准时，应当合并计算其住宅用房建筑面积：
（一）有多处集体所有土地住宅用房，包括1982年2月13日国务院《村镇建房用地管理条例》施行后已出卖、赠与、继承或者析产的原集体所有土地住宅用房；
（二）有以宅基地审批形式取得国有土地住宅用房。
任一情形 · 「被补偿人及其家庭人员具有下列情形之一的，在适用低限安置标准时，应当合并计算其住宅用房建筑面积：」
-/
def check_1c9aab94460e_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1c9aab94460e_31 (x1 x2 : Bool) :
    check_1c9aab94460e_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1c9aab94460e_31]
example : (check_1c9aab94460e_31 false false, check_1c9aab94460e_31 false true, check_1c9aab94460e_31 true false) =
    (false, true, true) := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文
第五十条　违反本条例规定，市和区（县、市）人民政府、有关部门、征收机构、镇（乡）人民政府、街道办事处及其工作人员未履行法定职责，在征地房屋补偿工作中有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反法定权限和程序进行征地房屋补偿；
（二）违反规定确定评估机构；
（三）未按照征地房屋补偿安置协议给予补偿；
（四）违反规定提高、降低补偿标准或者在规定的范围外实施补偿；
（五）其他玩忽职守、滥用职权、徇私舞弊行为。
任一情形 · 「违反本条例规定，市和区（县、市）人民政府、有关部门、征收机构、镇（乡）人民政府、街道办事处及其工作人员未履行法定职责，在征地房屋补偿工作中有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_1c9aab94460e_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1c9aab94460e_50 (x1 x2 x3 x4 x5 : Bool) :
    check_1c9aab94460e_50 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1c9aab94460e_50, and_assoc]
example : (check_1c9aab94460e_50 false false false false false, check_1c9aab94460e_50 false false false false true, check_1c9aab94460e_50 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文
第四十五条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_47fe2886eb36_45 := reached 20220301
theorem rule_47fe2886eb36_45 (d : Nat) (h : check_47fe2886eb36_45 d) (later : Nat) (le : d ≤ later) :
    check_47fe2886eb36_45 later := reached_later h le
example : ¬ check_47fe2886eb36_45 20220228 ∧ check_47fe2886eb36_45 20220301 := by
  unfold check_47fe2886eb36_45 reached
  decide

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文
第三十一条　慈善组织、慈善信托的受托人有下列情形之一的，市和区（县、市）民政部门应当将其纳入重点监管范围，可以实施约谈、责令报告、限期整改等措施：
（一）募捐活动收支或者募捐成本明显异常；
（二）信息公开不及时或者不完整；
（三）未按规定公开重要关联方和关联交易行为；
（四）将受益人及其利害关系人向慈善组织先行捐赠作为给予受益人资助的前提条件；
（五）受到投诉举报较多或者造成不良社会影响；
（六）法律、法规规定的其他情形。
任一情形 · 「慈善组织、慈善信托的受托人有下列情形之一的，市和区（县、市）民政部门应当将其纳入重点监管范围，可以实施约谈、责令报告、限期整改等措施：」
-/
def check_f432637d663b_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f432637d663b_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f432637d663b_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f432637d663b_31, and_assoc]
example : (check_f432637d663b_31 false false false false false false, check_f432637d663b_31 false false false false false true, check_f432637d663b_31 true false false false false false) =
    (false, true, true) := by decide

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文
第三十六条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_f432637d663b_36 := reached 20250301
theorem rule_f432637d663b_36 (d : Nat) (h : check_f432637d663b_36 d) (later : Nat) (le : d ≤ later) :
    check_f432637d663b_36 later := reached_later h le
example : ¬ check_f432637d663b_36 20250228 ∧ check_f432637d663b_36 20250301 := by
  unfold check_f432637d663b_36 reached
  decide

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文
第三十四条　违反本条例第十八条规定，未经有关主管部门批准，擅自对传统建筑进行外部修缮装饰等活动的，由慈城古县城保护管理机构责令停止违法行为、限期改正或者恢复原状；逾期不改正或者不恢复原状的，可处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_8d7238f19493_34 := inBand 500000 5000000
theorem rule_8d7238f19493_34 (fen : Nat) :
    check_8d7238f19493_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8d7238f19493_34 499999, check_8d7238f19493_34 500000, check_8d7238f19493_34 5000000, check_8d7238f19493_34 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文
第七条　申请设立法人中介服务机构（含兼营）的，应当具备下列条件：
（一）有自己的名称和组织机构；
（二）有固定的经营场所；
（三）十万元以上的注册资金；
（四）符合企业法人登记管理的其他有关规定。
全部条件 · 「申请设立法人中介服务机构（含兼营）的，应当具备下列条件：」
-/
def check_985123821291_7 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_985123821291_7 (x1 x2 x3 x4 : Bool) :
    check_985123821291_7 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_985123821291_7, and_assoc]
example : (check_985123821291_7 true true true true, check_985123821291_7 true true true false, check_985123821291_7 false true true true) =
    (true, false, false) := by decide

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文
第九条　中介服务机构歇业或因其他原因终止中介服务活动的，应当在十五日内向工商行政管理部门办理有关手续，同时报当地房地产管理部门备案。
日数余量 · 「十五日内」
-/
def check_985123821291_9 := remaining .day 15
theorem rule_985123821291_9 (used : Nat) :
    (∃ r : Int, check_985123821291_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_985123821291_9 .day 14, check_985123821291_9 .day 15, check_985123821291_9 .day 16, check_985123821291_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文
第十九条　中介服务机构和中介人员在房地产中介服务活动中禁止下列行为：
（一）中介人员同时在两家或两家以上的中介服务机构执行业务；
（二）为权属不清或法律、法规禁止转让、抵押、出租的房地产提供中介服务；
（三）超越核准的中介服务业务范围经营；
（四）弄虚作假或采取欺诈、胁迫、贿赂、串通等非法手段，损害当事人权益；
（五）索取、收受合同规定以外的酬金或其他财物，或利用工作之便索取其他不正当利益；
（六）超过核定标准收费；
（七）违反法律、法规规定，进行不正当竞争。
禁止行为 · 「中介服务机构和中介人员在房地产中介服务活动中禁止下列行为：」
-/
def check_985123821291_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_985123821291_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_985123821291_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_985123821291_19, and_assoc]
example : (check_985123821291_19 false false false false false false false, check_985123821291_19 false false false false false false true, check_985123821291_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文
第二十条　中介服务机构或中介人员有下列违法行为的，由当地房地产管理部门或工商行政管理部门进行处罚：
（一）有本条例第十九条第（一）、（五）项规定情形的，没收违法所得，并可处五百元以上一万元以下罚款；
（二）有本条例第十九条第（二）、（四）项规定情形的，没收违法所得，并可处一千元以上五万元以下罚款；情节严重的，责令停业整顿。
中介服务机构有本条例第十九条第（三）、（七）项规定情形的，由当地工商行政管理部门依法处罚。
罚款区间 · 「五百元以上一万元以下罚款」
-/
def check_985123821291_20 := inBand 50000 1000000
theorem rule_985123821291_20 (fen : Nat) :
    check_985123821291_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (check_985123821291_20 49999, check_985123821291_20 50000, check_985123821291_20 1000000, check_985123821291_20 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文
第二十九条　自然人、法人和非法人组织应当依法开展数据交易活动，确保交易数据的合法性、真实性、准确性、完整性、时效性。
数据交易活动有下列情形之一的，不得交易：
（一）危害国家安全、公共利益，侵犯他人合法权益的；
（二）未经合法权利人授权同意的；
（三）法律、法规禁止交易的其他情形。
任一情形 · 「数据交易活动有下列情形之一的，不得交易：」
-/
def check_17a0f069791d_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_17a0f069791d_29 (x1 x2 x3 : Bool) :
    check_17a0f069791d_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_17a0f069791d_29, and_assoc]
example : (check_17a0f069791d_29 false false false, check_17a0f069791d_29 false false true, check_17a0f069791d_29 true false false) =
    (false, true, true) := by decide

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文
第四十七条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_17a0f069791d_47 := reached 20260701
theorem rule_17a0f069791d_47 (d : Nat) (h : check_17a0f069791d_47 d) (later : Nat) (le : d ≤ later) :
    check_17a0f069791d_47 later := reached_later h le
example : ¬ check_17a0f069791d_47 20260630 ∧ check_17a0f069791d_47 20260701 := by
  unfold check_17a0f069791d_47 reached
  decide

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文
第三十三条　违反本条例第八条第一项规定，在室内公共场所、公共交通工具、公共电梯间和法律法规规定的其他禁止吸烟的场所内吸烟的，由卫生健康主管部门处五十元罚款；情节较重的，处五十元以上二百元以下罚款；情节严重的，处二百元以上五百元以下罚款。
前款规定的相关场所的经营管理单位对违反规定的吸烟行为不予劝阻、制止，不及时告知有关行政主管部门的，由卫生健康主管部门予以警告，并处五百元以上五千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c76c2ac3b521_33 := inBand 5000 20000
theorem rule_c76c2ac3b521_33 (fen : Nat) :
    check_c76c2ac3b521_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c76c2ac3b521_33 4999, check_c76c2ac3b521_33 5000, check_c76c2ac3b521_33 20000, check_c76c2ac3b521_33 20001) =
    (false, true, true, false) := by decide

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文
第三十四条　违反本条例第八条第二项规定，在建筑物、构筑物的外墙、楼道、楼梯和树木、电线杆、户外管线及其他户外设施上非法张贴、涂写、刻画及挂置宣传物品的，由城市管理主管部门或者区（县、市）人民政府确定的其他行政主管部门责令限期清除；逾期不清除的，处五十元以上三百元以下罚款。
罚款区间 · 「五十元以上三百元以下罚款」
-/
def check_c76c2ac3b521_34 := inBand 5000 30000
theorem rule_c76c2ac3b521_34 (fen : Nat) :
    check_c76c2ac3b521_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_c76c2ac3b521_34 4999, check_c76c2ac3b521_34 5000, check_c76c2ac3b521_34 30000, check_c76c2ac3b521_34 30001) =
    (false, true, true, false) := by decide

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文
第三十五条　违反本条例第九条第二项规定，在建筑物的阳台外、窗外、屋顶、平台、外走廊等空间堆放或者吊挂危害安全物品的，由城市管理主管部门或者区（县、市）人民政府确定的其他行政主管部门责令限期改正；逾期不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_c76c2ac3b521_35 := inBand 5000 50000
theorem rule_c76c2ac3b521_35 (fen : Nat) :
    check_c76c2ac3b521_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_c76c2ac3b521_35 4999, check_c76c2ac3b521_35 5000, check_c76c2ac3b521_35 50000, check_c76c2ac3b521_35 50001) =
    (false, true, true, false) := by decide

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文
第三十八条　采取威胁、侮辱、殴打等方式打击报复劝阻人、投诉人、举报人的，由公安机关责令改正，处二百元以上五百元以下罚款；构成违反治安管理处罚行为的，依照《中华人民共和国治安管理处罚法》的规定处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_c76c2ac3b521_38 := inBand 20000 50000
theorem rule_c76c2ac3b521_38 (fen : Nat) :
    check_c76c2ac3b521_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c76c2ac3b521_38 19999, check_c76c2ac3b521_38 20000, check_c76c2ac3b521_38 50000, check_c76c2ac3b521_38 50001) =
    (false, true, true, false) := by decide

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文
第十三条　文物保护点不得擅自迁移或者拆除。确需迁移或者拆除的，应当依法报经批准，并由实施单位将迁移或者拆除方案报公布该文物保护点的文物行政部门审批。报文物行政部门审批时应当提供以下资料：
（一）申请书和可行性论证报告；
（二）设计施工方案；
（三）测绘图纸、文字记录、摄影或摄像资料。
文物行政部门应当自受理申请资料之日起十五个工作日内作出审批决定。
工作日数余量 · 「自受理申请资料之日起十五个工作日内」
-/
def check_d78dbc6c625a_13 := remaining .workday 15
theorem rule_d78dbc6c625a_13 (used : Nat) :
    (∃ r : Int, check_d78dbc6c625a_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_d78dbc6c625a_13 .workday 14, check_d78dbc6c625a_13 .workday 15, check_d78dbc6c625a_13 .workday 16, check_d78dbc6c625a_13 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文
第二十四条　违反本条例第十二条规定，文物保护点保护管理责任人不履行保护管理责任书确定的义务的，由县级以上文物行政部门责令限期改正；造成文物保护点损毁的，责令恢复原状，并可根据损毁程度对单位处五千元以上二万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d78dbc6c625a_24 := inBand 500000 2000000
theorem rule_d78dbc6c625a_24 (fen : Nat) :
    check_d78dbc6c625a_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d78dbc6c625a_24 499999, check_d78dbc6c625a_24 500000, check_d78dbc6c625a_24 2000000, check_d78dbc6c625a_24 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文
第二十五条　违反本条例第十三条、第十四条、第十九条规定，有下列行为之一的，由县级以上文物行政部门责令停止违法行为、恢复原状：
（一）擅自迁移、拆除文物保护点的；
（二）擅自修缮文物保护点，改变原状的；
（三）在建筑类文物保护点装修和装饰工程施工中，改变文物原状、建筑主体结构和外观的。
有前款第（一）、（二）项行为，造成文物保护点损毁的，根据损毁程度处五万元以上五十万元以下罚款；有前款第（三）项行为，造成文物保护点损毁的，根据损毁程度处一万元以上十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_d78dbc6c625a_25 := inBand 5000000 50000000
theorem rule_d78dbc6c625a_25 (fen : Nat) :
    check_d78dbc6c625a_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d78dbc6c625a_25 4999999, check_d78dbc6c625a_25 5000000, check_d78dbc6c625a_25 50000000, check_d78dbc6c625a_25 50000001) =
    (false, true, true, false) := by decide

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文
第二十六条　违反本条例第十七条规定，未经文物行政部门组织勘探，擅自在古文化遗址、古墓葬和地下、水下文物埋藏区等文物保护点的保护范围内进行工程建设的，由县级以上文物行政部门责令限期改正；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_d78dbc6c625a_26 := inBand 5000000 50000000
theorem rule_d78dbc6c625a_26 (fen : Nat) :
    check_d78dbc6c625a_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_d78dbc6c625a_26 4999999, check_d78dbc6c625a_26 5000000, check_d78dbc6c625a_26 50000000, check_d78dbc6c625a_26 50000001) =
    (false, true, true, false) := by decide

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文
第二十六条　违反本条例第十三条第二款规定，建设单位不按期提交资料的，由文物行政部门责令限期提交资料；逾期不提交的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_0620c51a80d2_26 := inBand 500000 2000000
theorem rule_0620c51a80d2_26 (fen : Nat) :
    check_0620c51a80d2_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0620c51a80d2_26 499999, check_0620c51a80d2_26 500000, check_0620c51a80d2_26 2000000, check_0620c51a80d2_26 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文
第二十七条　违反本条例第十五条第一款规定，文物保护单位保护管理责任人不履行保护管理责任书确定的责任的，由文物行政部门责令限期改正；造成文物保护单位损毁的，责令恢复原状，并可根据损毁程度对单位处五千元以上二万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_0620c51a80d2_27 := inBand 500000 2000000
theorem rule_0620c51a80d2_27 (fen : Nat) :
    check_0620c51a80d2_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0620c51a80d2_27 499999, check_0620c51a80d2_27 500000, check_0620c51a80d2_27 2000000, check_0620c51a80d2_27 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文
第二十八条　违反本条例第十七条第二款规定，擅自更改文物保护单位的名称或级别的，由文物行政部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
违反本条例第十七条第三款规定，在古文化遗址文物保护单位的保护范围内种植根系生长有损古文化遗址的植物的，由文物行政部门责令限期改正，恢复原状；造成严重后果的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_0620c51a80d2_28 := inBand 500000 2000000
theorem rule_0620c51a80d2_28 (fen : Nat) :
    check_0620c51a80d2_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0620c51a80d2_28 499999, check_0620c51a80d2_28 500000, check_0620c51a80d2_28 2000000, check_0620c51a80d2_28 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文
第十四条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_ded307e0fa1f_14 := reached 20260101
theorem rule_ded307e0fa1f_14 (d : Nat) (h : check_ded307e0fa1f_14 d) (later : Nat) (le : d ≤ later) :
    check_ded307e0fa1f_14 later := reached_later h le
example : ¬ check_ded307e0fa1f_14 20251231 ∧ check_ded307e0fa1f_14 20260101 := by
  unfold check_ded307e0fa1f_14 reached
  decide

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文
第十三条　旅游景区建设中禁止下列行为：
（一）未经许可进行开山、采矿、采石、砍伐、取水、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）未按规定倾倒废弃物、排放污水；
（四）违法引进或者带入外来物种及未经依法检疫的动植物；
（五）法律、法规规定的其他影响景区周围环境、造成环境污染或者资源破坏的行为。
禁止行为 · 「旅游景区建设中禁止下列行为：」
-/
def check_3973bc4a6843_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3973bc4a6843_13 (x1 x2 x3 x4 x5 : Bool) :
    check_3973bc4a6843_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3973bc4a6843_13, and_assoc]
example : (check_3973bc4a6843_13 false false false false false, check_3973bc4a6843_13 false false false false true, check_3973bc4a6843_13 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文
第二十一条　禁止在无居民海岛从事下列行为：
（一）损坏观测台站、导航设施、界碑、领海基线标志、通讯设施；
（二）破坏岛上的军事设施；
（三）烧山、烧荒，炸鱼或挖礁；
（四）将生活垃圾和其他固体废弃物运入岛内倾倒、堆放、填埋和处置；
（五）违反规定向海域排放污染物、倾倒废弃物；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止在无居民海岛从事下列行为：」
-/
def check_f9bcf2b6665a_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f9bcf2b6665a_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f9bcf2b6665a_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f9bcf2b6665a_21, and_assoc]
example : (check_f9bcf2b6665a_21 false false false false false false, check_f9bcf2b6665a_21 false false false false false true, check_f9bcf2b6665a_21 true false false false false false) =
    (false, true, true) := by decide

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文
第二十六条　违反本条例第十条、第十一条和第十七条规定，擅自利用无居民海岛或擅自改变无居民海岛用途的，由海洋行政主管部门责令限期改正，恢复原状，没收违法所得，并可处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_f9bcf2b6665a_26 := inBand 1000000 10000000
theorem rule_f9bcf2b6665a_26 (fen : Nat) :
    check_f9bcf2b6665a_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f9bcf2b6665a_26 999999, check_f9bcf2b6665a_26 1000000, check_f9bcf2b6665a_26 10000000, check_f9bcf2b6665a_26 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文
第二十八条　违反本条例第二十一条第（三）项规定的，由海洋行政主管部门责令停止违法行为，并处一千元以上五万元以下罚款。
违反本条例第二十一条第（四）项规定的，由海洋行政主管部门责令停止违法行为，限期改正，并处二千元以上二万元以下罚款。
违反本条例第二十一条第（五）项规定的，由海洋行政主管部门依照《中华人民共和国海洋环境保护法》和《浙江省海洋环境保护条例》的有关规定予以处罚。
罚款区间 · 「一千元以上五万元以下罚款」
-/
def check_f9bcf2b6665a_28 := inBand 100000 5000000
theorem rule_f9bcf2b6665a_28 (fen : Nat) :
    check_f9bcf2b6665a_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_f9bcf2b6665a_28 99999, check_f9bcf2b6665a_28 100000, check_f9bcf2b6665a_28 5000000, check_f9bcf2b6665a_28 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文
第二十九条　违反本条例第二十二条第一款规定的，由海洋行政主管部门责令限期改正，恢复原状，没收违法所得；情节严重的，处五万元以上十万元以下罚款。
违反本条例第二十二条第二款规定，拒不清除其使用的无居民海岛的生活垃圾和其他固体废弃物的，由海洋行政主管部门代为清除，所需费用由无居民海岛利用人承担，并可处一千元以上五千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f9bcf2b6665a_29 := inBand 5000000 10000000
theorem rule_f9bcf2b6665a_29 (fen : Nat) :
    check_f9bcf2b6665a_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f9bcf2b6665a_29 4999999, check_f9bcf2b6665a_29 5000000, check_f9bcf2b6665a_29 10000000, check_f9bcf2b6665a_29 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文
第三十八条　违反本条例有下列行为之一的，由市或者区县（市）档案行政管理部门、有关主管部门责令限期改正，并可对直接负责的主管人员或者其他直接责任人员给予行政处分：
（一）对单位档案没有实行统一管理，未按时立卷归档，档案管理混乱的；
（二）不按规定办理重点收集和保管档案的登记手续的；
（三）不按规定报送档案统计报表的；
（四）不按规定开放档案的；
（五）不按规定归档或者不按期移交档案的；
（六）不按规定期限向市或者区县（市）国家综合档案馆送交行政规范性文件的；
（七）不按规定办理档案工作交接手续的。
任一情形 · 「违反本条例有下列行为之一的，由市或者区县（市）档案行政管理部门、有关主管部门责令限期改正，并可对直接负责的主管人员或者其他直接责任人员给予行政处分：」
-/
def check_3cae32e0732e_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3cae32e0732e_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3cae32e0732e_38 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3cae32e0732e_38, and_assoc]
example : (check_3cae32e0732e_38 false false false false false false false, check_3cae32e0732e_38 false false false false false false true, check_3cae32e0732e_38 true false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文
第二十六条　违反本条例第十二条、第十三条规定，在丧事活动中使用棺木等土葬用品，在殡仪馆或殡仪服务站使用封建迷信的丧葬用品，或者在广场、公路、街道、学校、医院等公共场所举行丧事活动的，由民政部门或者由民政部门会同有关部门予以制止，并可处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_75aea8d96bfc_26 := inBand 50000 500000
theorem rule_75aea8d96bfc_26 (fen : Nat) :
    check_75aea8d96bfc_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_75aea8d96bfc_26 49999, check_75aea8d96bfc_26 50000, check_75aea8d96bfc_26 500000, check_75aea8d96bfc_26 500001) =
    (false, true, true, false) := by decide

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文
第三十八条　本条例自2017年7月1日起施行。
施行日 · 「本条例自2017年7月1日起施行。」
-/
def check_ef22c24a3374_38 := reached 20170701
theorem rule_ef22c24a3374_38 (d : Nat) (h : check_ef22c24a3374_38 d) (later : Nat) (le : d ≤ later) :
    check_ef22c24a3374_38 later := reached_later h le
example : ¬ check_ef22c24a3374_38 20170630 ∧ check_ef22c24a3374_38 20170701 := by
  unfold check_ef22c24a3374_38 reached
  decide

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文
第二十六条　房地产开发、市政设施建设、村镇改造、工矿企业建设等工程项目利用河道岸线或者建设项目地块跨越河段的，建设单位应当根据规划条件和土地使用权出让合同要求，将有关河道岸线利用工程、地块内的河段整治工程纳入建设项目计划，并与建设项目同步施工、同步验收。
河道岸线利用工程、河段整治工程竣工验收合格后的三十日内，建设工程所有权人或者工程管理单位应当将该工程的权属、主管部门、管理单位、规模、功能等情况报具有相应监督管理权限的水行政主管部门。
日数余量 · 「三十日内」
-/
def check_4b613b7f200e_26 := remaining .day 30
theorem rule_4b613b7f200e_26 (used : Nat) :
    (∃ r : Int, check_4b613b7f200e_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4b613b7f200e_26 .day 29, check_4b613b7f200e_26 .day 30, check_4b613b7f200e_26 .day 31, check_4b613b7f200e_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文
第三十七条　违反本条例第二十一条第一款第二项规定，非法采挖河道砂石，谋取非法利益的，由市和区县（市）水行政主管部门责令停止违法行为，没收违法所得，可以并处违法所得一至二倍的罚款；情节严重的，处违法所得二至三倍的罚款，可以并处没收非法采砂作业设施设备。
违反本条例第二十一条第一款第五项规定，利用船舶、船坞等水上设施侵占水域从事餐饮、住宿、休闲娱乐等经营性活动或者其他影响河道功能的活动的，由水行政主管部门责令停止违法行为，限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4b613b7f200e_37 := inBand 1000000 5000000
theorem rule_4b613b7f200e_37 (fen : Nat) :
    check_4b613b7f200e_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4b613b7f200e_37 999999, check_4b613b7f200e_37 1000000, check_4b613b7f200e_37 5000000, check_4b613b7f200e_37 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文
第十四条　法治乡村建设应当发挥村民自治的基础性作用，通过适用自治章程、村规民约等自治规范，促进村民自治的法治化建设。
村民自治章程、村规民约应当以社会主义核心价值观为引领，规范村民日常行为、维护公共秩序、保障群众权益、引导民风民俗等，可以对尊老爱幼、婚丧礼俗、餐饮消费、垃圾分类、村容村貌管理等内容规定守规奖励和抵制约束的措施，并不得与法律、法规相抵触。
村民会议制定或者修改的村民自治章程、村规民约，应当在表决通过后十日内报乡（镇）人民政府备案。
乡（镇）人民政府应当对制定和修改村民自治章程和村规民约工作给予指导。
日数余量 · 「十日内」
-/
def check_baaeaea0ec70_14 := remaining .day 10
theorem rule_baaeaea0ec70_14 (used : Nat) :
    (∃ r : Int, check_baaeaea0ec70_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_baaeaea0ec70_14 .day 9, check_baaeaea0ec70_14 .day 10, check_baaeaea0ec70_14 .day 11, check_baaeaea0ec70_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文
第三十二条　违反本条例规定，各级人民政府、有关部门及其工作人员有下列情形之一的，由有权机关依法给予处分：
（一）侵犯村民、村集体的合法权益，造成严重后果的；
（二）截留、挪用、贪污法治乡村建设经费的；
（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「违反本条例规定，各级人民政府、有关部门及其工作人员有下列情形之一的，由有权机关依法给予处分：」
-/
def check_baaeaea0ec70_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_baaeaea0ec70_32 (x1 x2 x3 : Bool) :
    check_baaeaea0ec70_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_baaeaea0ec70_32, and_assoc]
example : (check_baaeaea0ec70_32 false false false, check_baaeaea0ec70_32 false false true, check_baaeaea0ec70_32 true false false) =
    (false, true, true) := by decide

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文
第三十四条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_baaeaea0ec70_34 := reached 20210501
theorem rule_baaeaea0ec70_34 (d : Nat) (h : check_baaeaea0ec70_34 d) (later : Nat) (le : d ≤ later) :
    check_baaeaea0ec70_34 later := reached_later h le
example : ¬ check_baaeaea0ec70_34 20210430 ∧ check_baaeaea0ec70_34 20210501 := by
  unfold check_baaeaea0ec70_34 reached
  decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文
第十一条　燃气工程竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起十五日内，将竣工验收情况报燃气主管部门备案。燃气工程未经验收或者验收不合格的，不得交付使用。
建设单位敷设地下燃气管道的，应当委托具有相应测绘资质的单位在覆土前（采用非开挖方式施工的，应当在接驳前）进行跟踪测量、竣工测绘；竣工测绘成果应当在燃气工程竣工后一个月内报测绘主管部门备案，并按照有关规定纳入本市工程管线综合信息平台。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_96e9ff15fea7_11 := remaining .day 15
theorem rule_96e9ff15fea7_11 (used : Nat) :
    (∃ r : Int, check_96e9ff15fea7_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_96e9ff15fea7_11 .day 14, check_96e9ff15fea7_11 .day 15, check_96e9ff15fea7_11 .day 16, check_96e9ff15fea7_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文
第二十六条　新建、改建、扩建建设工程不得影响燃气设施安全。
建设工程开工前，建设单位或者施工单位应当查明地下燃气设施的情况。燃气经营者或者城建档案管理机构应当在接到地下燃气设施查询要求后三日内作出书面答复并提供相关资料。
建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位、管道燃气经营者共同制定燃气设施保护方案。建设单位、施工单位应当采取相应的安全保护措施，确保燃气设施运行安全；管道燃气经营者应当派专业人员进行现场指导。
日数余量 · 「三日内」
-/
def check_96e9ff15fea7_26 := remaining .day 3
theorem rule_96e9ff15fea7_26 (used : Nat) :
    (∃ r : Int, check_96e9ff15fea7_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_96e9ff15fea7_26 .day 2, check_96e9ff15fea7_26 .day 3, check_96e9ff15fea7_26 .day 4, check_96e9ff15fea7_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文
第四十二条　燃气用户有权就燃气收费、服务等事项向燃气经营者进行查询，燃气经营者应当自收到查询申请之日起五日内予以答复。
燃气用户有权就燃气收费、服务等事项向价格主管部门、燃气主管部门以及其他有关部门进行投诉，有关部门应当自接到投诉之日起十五日内予以处理。
日数余量 · 「自收到查询申请之日起五日内」
-/
def check_96e9ff15fea7_42 := remaining .day 5
theorem rule_96e9ff15fea7_42 (used : Nat) :
    (∃ r : Int, check_96e9ff15fea7_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_96e9ff15fea7_42 .day 4, check_96e9ff15fea7_42 .day 5, check_96e9ff15fea7_42 .day 6, check_96e9ff15fea7_42 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文
第五十七条　违反本条例第八条第三款规定，建设单位在管道燃气设施已覆盖区域的住宅小区内新建气化站、瓶组站的，由燃气主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_96e9ff15fea7_57 := inBand 1000000 10000000
theorem rule_96e9ff15fea7_57 (fen : Nat) :
    check_96e9ff15fea7_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_96e9ff15fea7_57 999999, check_96e9ff15fea7_57 1000000, check_96e9ff15fea7_57 10000000, check_96e9ff15fea7_57 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文
第五十八条　已经取得燃气经营许可的企业和个人在经营过程中不再符合本条例第十三条、第十四条规定的经营许可条件的，由燃气主管部门责令限期改正；逾期不改正的，可以处一万元以上十万元以下罚款；情节严重的，吊销其燃气经营许可证。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_96e9ff15fea7_58 := inBand 1000000 10000000
theorem rule_96e9ff15fea7_58 (fen : Nat) :
    check_96e9ff15fea7_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_96e9ff15fea7_58 999999, check_96e9ff15fea7_58 1000000, check_96e9ff15fea7_58 10000000, check_96e9ff15fea7_58 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文
第五十九条　违反本条例第十八条第一款、第十九条第二款、第五十一条第二款第四项规定，燃气经营者有下列行为之一的，由燃气主管部门责令限期改正，处一千元以上五千元以下罚款：
1.  未在规定时间内办理燃气经营许可变更手续的；
（二）气瓶充装后未封口或者气瓶充装后未标明经营者名称、重量标准、监督电话等相关内容的;
（三）在气源站、储配站、加气站等重要生产经营场所的出入口、生产区、储存区，未安装监控设备或者未将监控录像资料留存三十日以上的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_96e9ff15fea7_59 := inBand 100000 500000
theorem rule_96e9ff15fea7_59 (fen : Nat) :
    check_96e9ff15fea7_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_96e9ff15fea7_59 99999, check_96e9ff15fea7_59 100000, check_96e9ff15fea7_59 500000, check_96e9ff15fea7_59 500001) =
    (false, true, true, false) := by decide

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文
第十六条　申请病媒生物防治的专业机构应当经工商行政管理部门登记，依法领取营业执照后，方可进行营利性病媒生物消杀活动。
病媒生物防治机构应当在该机构设立之日起五日内向所在地爱卫会备案。
病媒生物消杀工作人员应当具备相应的专业知识并接受技能培训。
日数余量 · 「五日内」
-/
def check_6189c2d16e07_16 := remaining .day 5
theorem rule_6189c2d16e07_16 (used : Nat) :
    (∃ r : Int, check_6189c2d16e07_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6189c2d16e07_16 .day 4, check_6189c2d16e07_16 .day 5, check_6189c2d16e07_16 .day 6, check_6189c2d16e07_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文
第二十四条　违反本条例第十一条规定，单位卫生达不至lJ规定的卫生标准的，由卫生行政主管部门责令限期治理，逾期不治理或经治理仍达不到标准的，处以警告或一千元以上一万元以下的罚款；爱卫会可以对责任单位给予通报批评，并提请有关部门按照管理权限对直接负责的主管人员和其他直接责任人员给予行政处分。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6189c2d16e07_24 := inBand 100000 1000000
theorem rule_6189c2d16e07_24 (fen : Nat) :
    check_6189c2d16e07_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6189c2d16e07_24 99999, check_6189c2d16e07_24 100000, check_6189c2d16e07_24 1000000, check_6189c2d16e07_24 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文
第二十五条　违反本条例第十三条第二款、第十四条规定，有关单位不采取预防和控制措施，造成老鼠、苍蝇、蚊子、蟑螂等病媒生物的密度超过规定标准的，由卫生行政主管部门责令限期改正；逾期不改正的，对责任单位处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6189c2d16e07_25 := inBand 100000 1000000
theorem rule_6189c2d16e07_25 (fen : Nat) :
    check_6189c2d16e07_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6189c2d16e07_25 99999, check_6189c2d16e07_25 100000, check_6189c2d16e07_25 1000000, check_6189c2d16e07_25 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文
第二十八条　有下列情形之一的，由市和区县（市）人民政府或者卫生健康主管部门、红十字会给予表扬和奖励：
（一）个人献血贡献突出的；
（二）宣传、动员和组织献血成绩显著的；
（三）研究、推广医疗临床用血新技术成绩显著的；
（四）对献血事业捐赠有突出贡献的；
（五）为献血工作作出其他显著成绩的。
任一情形 · 「有下列情形之一的，由市和区县（市）人民政府或者卫生健康主管部门、红十字会给予表扬和奖励：」
-/
def check_34e2718ac47e_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_34e2718ac47e_28 (x1 x2 x3 x4 x5 : Bool) :
    check_34e2718ac47e_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_34e2718ac47e_28, and_assoc]
example : (check_34e2718ac47e_28 false false false false false, check_34e2718ac47e_28 false false false false true, check_34e2718ac47e_28 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文
第三十条　违反本规定第十八条规定，单位或者个人被环境保护主管部门书面告知后，继续向环境影响评价文件未依法经审批部门审查或者审查后未予批准且产生污染的企业事业单位和其他生产经营者提供生产经营场所的，由环境保护主管部门责令停止违法行为，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_2acdb610d04e_30 := inBand 1000000 10000000
theorem rule_2acdb610d04e_30 (fen : Nat) :
    check_2acdb610d04e_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2acdb610d04e_30 999999, check_2acdb610d04e_30 1000000, check_2acdb610d04e_30 10000000, check_2acdb610d04e_30 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文
第三十一条　违反本规定第二十一条第一款规定，对水污染物外运处理未实行全过程管理的，由环境保护主管部门责令改正，处二千元以上二万元以下的罚款；情节严重的，处二万元以上二十万元以下的罚款。
违反本规定第二十一条第二款规定，对水污染物外运处理未依法备案的，由环境保护主管部门责令备案，拒不改正的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_2acdb610d04e_31 := inBand 200000 2000000
theorem rule_2acdb610d04e_31 (fen : Nat) :
    check_2acdb610d04e_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2acdb610d04e_31 199999, check_2acdb610d04e_31 200000, check_2acdb610d04e_31 2000000, check_2acdb610d04e_31 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文
第三十二条　违反本规定第二十二条第一款规定，在城市噪声敏感建筑物集中区域内，夜间二十二时至次日六时进行禁止进行的产生环境噪声污染的建筑施工作业的，由工程所在地环境保护主管部门责令改正，可以处一万元以上十万元以下的罚款。
施工单位违反前款规定，受到罚款处罚，被责令改正，拒不改正的，环境保护主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_2acdb610d04e_32 := inBand 1000000 10000000
theorem rule_2acdb610d04e_32 (fen : Nat) :
    check_2acdb610d04e_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2acdb610d04e_32 999999, check_2acdb610d04e_32 1000000, check_2acdb610d04e_32 10000000, check_2acdb610d04e_32 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文
第三十三条　违反本规定第二十三条第一项至第四项规定的，由公安机关给予警告，可以处二百元以上五百元以下的罚款；违反第五项规定的，由公安机关责令改正，可以处二百元以上五百元以下的罚款；违反第六项至第八项规定的，由环境保护主管部门责令改正，可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_2acdb610d04e_33 := inBand 100000 1000000
theorem rule_2acdb610d04e_33 (fen : Nat) :
    check_2acdb610d04e_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2acdb610d04e_33 99999, check_2acdb610d04e_33 100000, check_2acdb610d04e_33 1000000, check_2acdb610d04e_33 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文
第三十七条　本规定自2019年7月1日起施行。
施行日 · 「本规定自2019年7月1日起施行。」
-/
def check_2acdb610d04e_37 := reached 20190701
theorem rule_2acdb610d04e_37 (d : Nat) (h : check_2acdb610d04e_37 d) (later : Nat) (le : d ≤ later) :
    check_2acdb610d04e_37 later := reached_later h le
example : ¬ check_2acdb610d04e_37 20190630 ∧ check_2acdb610d04e_37 20190701 := by
  unfold check_2acdb610d04e_37 reached
  decide

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文
第十三条　生产经营单位可以委托专业机构提供安全生产技术、管理服务。
承担安全生产标准化评审和安全评价、认证、检测、检验等专业机构应当依照法律、法规和执业准则提供安全生产技术、管理服务，不得有下列行为：
（一）出具虚假的报告、证明等材料；
（二）出具存在重大疏漏的报告、证明等材料；
（三）泄露委托人的技术秘密或者业务秘密；
（四）擅自更改、简化法律、法规或者国家标准、行业标准规定的相关程序或者内容；
（五）应到而未到现场开展安全技术服务活动；
（六）超出核定业务范围从事安全技术服务活动；
（七）伪造、转让、出租、出借资质或者资格证书；
（八）非法挂靠、转包服务项目；
（九）法律、法规规定的其他违法行为。
禁止行为 · 「承担安全生产标准化评审和安全评价、认证、检测、检验等专业机构应当依照法律、法规和执业准则提供安全生产技术、管理服务，不得有下列行为：」
-/
def check_5502998de470_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5502998de470_13 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5502998de470_13 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5502998de470_13, and_assoc]
example : (check_5502998de470_13 false false false false false false false false false, check_5502998de470_13 false false false false false false false false true, check_5502998de470_13 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文
第二十九条　生产经营单位违反本规定第九条第一款第一项至第三项规定，未采取相关安全技术措施，或者违反本规定第十五条第三款规定，未按照规定报告本单位安全生产工作情况的，由负有安全生产监督管理职责的部门给予警告，责令改正，并可以处五千元以上三万元以下罚款；逾期未改正的，处三万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_5502998de470_29 := inBand 500000 3000000
theorem rule_5502998de470_29 (fen : Nat) :
    check_5502998de470_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_5502998de470_29 499999, check_5502998de470_29 500000, check_5502998de470_29 3000000, check_5502998de470_29 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文
第三十条　有下列行为之一的，责令限期改正，可以处二万元以上五万元以下罚款；对其直接负责的主管人员和其他直接责任人员，可以处一万元以上二万元以下罚款；逾期未改正的，责令停产停业整顿，并处五万元以上十万元以下罚款：
（一）工业园区、产业园区和商业综合体的管理服务单位违反本规定第十六条第二款规定，未履行相关职责的；
（二）影视拍摄场所的使用单位违反本规定第十七条第三款规定，配备的安全生产管理人员未履行现场安全生产管理职责的；
（三）道路运输经营者违反本规定第二十条第二款规定，允许客运车辆、危险物品运输车辆挂靠经营的。
前款第一项违法行为由应急管理部门作出处罚；第二项违法行为由文广旅游主管部门作出处罚；第三项违法行为由交通运输主管部门作出处罚。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_5502998de470_30 := inBand 2000000 5000000
theorem rule_5502998de470_30 (fen : Nat) :
    check_5502998de470_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_5502998de470_30 1999999, check_5502998de470_30 2000000, check_5502998de470_30 5000000, check_5502998de470_30 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文
第三十一条　海洋渔业船舶生产经营单位或者所有者违反本规定第十八条第一款第一项、第二项规定的，由渔业主管部门责令改正，处五千元以上五万元以下罚款。
海洋渔业船舶生产经营单位或者所有者违反本规定第十八条第一款第三项，未按照规定配备、使用通信设备、自动识别系统的，由渔业主管部门责令限期整改，处五千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_5502998de470_31 := inBand 500000 5000000
theorem rule_5502998de470_31 (fen : Nat) :
    check_5502998de470_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5502998de470_31 499999, check_5502998de470_31 500000, check_5502998de470_31 5000000, check_5502998de470_31 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文
第三十三条　本规定自2021年7月1日起施行。
施行日 · 「本规定自2021年7月1日起施行。」
-/
def check_5502998de470_33 := reached 20210701
theorem rule_5502998de470_33 (d : Nat) (h : check_5502998de470_33 d) (later : Nat) (le : d ≤ later) :
    check_5502998de470_33 later := reached_later h le
example : ¬ check_5502998de470_33 20210630 ∧ check_5502998de470_33 20210701 := by
  unfold check_5502998de470_33 reached
  decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文
第五十条　违反本条例第十六条第一款规定，个人未分类投放生活垃圾的，由市容环境卫生主管部门责令改正；拒不改正的，处二十元以上二百元以下罚款；情节严重的，处二百元以上五百元以下罚款。单位未分类投放生活垃圾的，由市容环境卫生主管部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
违反本条例第十六条第二款规定，未及时处理大件垃圾、装修垃圾、绿化垃圾或者装修垃圾未先装袋、捆绑的，由市容环境卫生主管部门责令改正；拒不改正的，对个人处五百元以上五千元以下罚款，对单位处一千元以上一万元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_1532cc55f251_50 := inBand 2000 20000
theorem rule_1532cc55f251_50 (fen : Nat) :
    check_1532cc55f251_50 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_1532cc55f251_50 1999, check_1532cc55f251_50 2000, check_1532cc55f251_50 20000, check_1532cc55f251_50 20001) =
    (false, true, true, false) := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文
第五十二条　违反本条例第十九条、第二十条、第二十一条规定，管理责任人有下列情形之一的，由市容环境卫生主管部门责令改正；拒不改正的，处五百元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款：
（一）未按规定放置收集容器的；
（二）未按规定在管理责任区公示应当公示的内容的；
（三）将已分类投放的生活垃圾混合归集、交付的；
（四）未按规定保持垃圾房、垃圾收集点、收集容器的正常使用和清洁卫生的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_1532cc55f251_52 := inBand 50000 500000
theorem rule_1532cc55f251_52 (fen : Nat) :
    check_1532cc55f251_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_1532cc55f251_52 49999, check_1532cc55f251_52 50000, check_1532cc55f251_52 500000, check_1532cc55f251_52 500001) =
    (false, true, true, false) := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文
第五十三条　违反本条例第二十七条第一款规定，收集、运输单位有下列情形之一的，由市容环境卫生主管部门责令改正，按照下列规定处理：
（一）未使用密闭化车辆的，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶；
（二）未按规定的时间、地点、线路收集、运输或者未按规定运输至指定场所的，处五千元以上三万元以下罚款；
（三）沿途丢弃、遗撒生活垃圾的，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款；
（四）将分类交付的生活垃圾混收混运的，处五千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款；
（五）未按规定实时、如实记录收集的生活垃圾类别、数量和运输去向的，处五千元以下罚款。
任一情形 · 「违反本条例第二十七条第一款规定，收集、运输单位有下列情形之一的，由市容环境卫生主管部门责令改正，按照下列规定处理：」
-/
def check_1532cc55f251_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1532cc55f251_53 (x1 x2 x3 x4 x5 : Bool) :
    check_1532cc55f251_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1532cc55f251_53, and_assoc]
example : (check_1532cc55f251_53 false false false false false, check_1532cc55f251_53 false false false false true, check_1532cc55f251_53 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文
第五十五条　违反本条例第三十三条规定，处置单位有下列情形之一的，由市容环境卫生主管部门责令改正，按照下列规定处以罚款:
（一）未按国家、省有关规定和技术标准，配备处置设施设备，或者未保持设施设备正常运行的，处三万元以上十万元以下罚款；
（二）未按规定如实记录接收处置的生活垃圾来源、种类、质量、数量，以及再生产品的品种、数量等信息的，处五千元以下罚款。
违反本条例第三十三条规定，处置单位未按规定处理处置过程中产生的污水、废气、废渣、粉尘等造成环境污染的，由生态环境主管部门依照环境保护法律、法规的规定给予行政处罚。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_1532cc55f251_55 := inBand 3000000 10000000
theorem rule_1532cc55f251_55 (fen : Nat) :
    check_1532cc55f251_55 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_1532cc55f251_55 2999999, check_1532cc55f251_55 3000000, check_1532cc55f251_55 10000000, check_1532cc55f251_55 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文
第六十条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_1532cc55f251_60 := reached 20191001
theorem rule_1532cc55f251_60 (d : Nat) (h : check_1532cc55f251_60 d) (later : Nat) (le : d ≤ later) :
    check_1532cc55f251_60 later := reached_later h le
example : ¬ check_1532cc55f251_60 20190930 ∧ check_1532cc55f251_60 20191001 := by
  unfold check_1532cc55f251_60 reached
  decide

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文
第十九条　在三江河道管理范围内禁止下列行为：
（一）建设住宅、商业用房、办公用房、厂房等与河道保护和水工程运行管理无关的建筑物、构筑物；
（二）倾倒或者排放渣土、泥浆、矿渣、石渣、煤灰、废砖、垃圾等废弃物；
（三）从事采砂、取土、挖塘、打井、建窑等影响河势稳定、危害堤防安全的活动；
（四）堆放阻碍行洪或者影响堤防安全的物料；
（五）擅自修建围堤、阻水渠道、阻水道路；
（六）种植阻碍行洪的林木或者高秆作物；
（七）设置阻碍行洪的拦河渔具；
（八）破坏河道护岸、沿河栏杆、公共绿地等设施；
（九）从事非法网箱养殖和利用电网、地笼、鱼箔等渔具进行捕鱼；
（十）法律、法规禁止的其他行为。
禁止行为 · 「在三江河道管理范围内禁止下列行为：」
-/
def check_786be5bc8a2a_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_786be5bc8a2a_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_786be5bc8a2a_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_786be5bc8a2a_19, and_assoc]
example : (check_786be5bc8a2a_19 false false false false false false false false false false, check_786be5bc8a2a_19 false false false false false false false false false true, check_786be5bc8a2a_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文
第二十八条　水行政主管部门应当加强对三江河道管理范围内违法行为的查处和监督，并与发展和改革、自然资源和规划、住房和城乡建设、城市管理、生态环境、交通运输（港口管理）、海事、公安等主管部门建立和健全三江河道管理协作、信息共享工作机制。
水行政主管部门在查处三江河道管理范围内的违法行为时，涉及其他相关部门职能的，应当将有关情况书面告知相关部门，相关部门应当及时依法进行查处，并将查处信息及时反馈水行政主管部门。
有关部门因查处三江河道管理范围内的违法行为需要其他部门协助提供相关资料或专业意见的，协助部门应当在七个工作日内提供相关资料或者专业意见，不得推诿或者收取任何费用；因特殊情况需要延期的，应当说明理由和延长的期限。
工作日数余量 · 「七个工作日内」
-/
def check_786be5bc8a2a_28 := remaining .workday 7
theorem rule_786be5bc8a2a_28 (used : Nat) :
    (∃ r : Int, check_786be5bc8a2a_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_786be5bc8a2a_28 .workday 6, check_786be5bc8a2a_28 .workday 7, check_786be5bc8a2a_28 .workday 8, check_786be5bc8a2a_28 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文
第三十一条　违反本条例第十九条第（二）项规定，在三江河道管理范围内倾倒、排放渣土、泥浆、矿渣、石渣、煤灰、废砖、垃圾等废弃物的，由水行政主管部门责令停止违法行为，限期采取治理措施，恢复原状，处一万元以上五万元以下的罚款。
施工企业和从事相关废弃物清运的经营服务企业有前款规定行为，造成河道安全设施破坏或者河道淤积堵塞的，由水行政主管部门责令停止违法行为，限期采取治理措施，恢复原状，处五万元以上二十万元以下的罚款，并将违法信息予以公告后纳入各级政府的企业信用信息数据库。
有前两款违法行为，当事人逾期不采取治理措施、恢复原状的，水行政主管部门可以代为治理，或者委托有治理能力的单位代为治理，所需费用由当事人承担。
涉及违反建筑垃圾管理、水污染防治、航道保护等法律、法规的规定的，由城市管理、生态环境、交通运输（港口管理）等相关部门依法予以处理，并将违法信息予以公告后纳入各级政府的企业信用信息数据库。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_786be5bc8a2a_31 := inBand 1000000 5000000
theorem rule_786be5bc8a2a_31 (fen : Nat) :
    check_786be5bc8a2a_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_786be5bc8a2a_31 999999, check_786be5bc8a2a_31 1000000, check_786be5bc8a2a_31 5000000, check_786be5bc8a2a_31 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3
原文
第二条　电动自行车所有人、使用人应当履行电动自行车充电安全责任，确保充电安全。
禁止下列充电行为：
（一）在建筑物的楼梯间、疏散通道、安全出口等影响消防通道畅通的区域充电；
（二）违反用电安全要求私拉电线和插座充电；
（三）使用改装、破损等不符合安全要求的电池、充电器充电；
（四）其他违反消防安全规定的充电行为。
禁止行为 · 「禁止下列充电行为：」
-/
def check_4f342117b5fa_2 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4f342117b5fa_2 (x1 x2 x3 x4 : Bool) :
    check_4f342117b5fa_2 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4f342117b5fa_2, and_assoc]
example : (check_4f342117b5fa_2 false false false false, check_4f342117b5fa_2 false false false true, check_4f342117b5fa_2 true false false false) =
    (false, true, true) := by decide

/- 《宁波市电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3
原文
第十一条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_4f342117b5fa_11 := reached 20240101
theorem rule_4f342117b5fa_11 (d : Nat) (h : check_4f342117b5fa_11 d) (later : Nat) (le : d ≤ later) :
    check_4f342117b5fa_11 later := reached_later h le
example : ¬ check_4f342117b5fa_11 20231231 ∧ check_4f342117b5fa_11 20240101 := by
  unfold check_4f342117b5fa_11 reached
  decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第二十条　电梯使用单位应当履行下列安全管理义务：
（一）依法办理电梯使用登记；电梯使用单位变更的，自变更之日起三十日内向市场监督管理部门办理变更登记；
（二）按照规定设置电梯安全管理机构或者配备专职电梯安全管理人员；住宅小区业主自行管理的，配备电梯安全管理人员；
（三）建立并落实岗位责任、隐患治理、应急救援等电梯安全管理制度，建立完整、真实的电梯安全技术档案，安全技术档案可以采用电子化形式；
（四）在电梯轿厢内显著位置张贴有效的特种设备使用标志、安全使用说明、安全注意事项、安全警示标志、应急救援电话；
（五）对维护保养作业进行现场监督和确认，配合做好现场安全工作，并将确认资料纳入电梯安全技术档案；
（六）定期组织应急救援演练，确保电梯运行监测装置和紧急报警装置正常使用，保持电梯应急救援通道畅通，发生困人故障时，立即组织救援；
（七）保持电梯厅门、轿厢内干净整洁，保持电梯机房、井道、底坑干燥、无渗漏水，确保电梯安全运行的温度、湿度、照度等环境要求；
（八）在电梯轿厢内安装电子广告显示屏等设施的，不得影响电梯使用安全；
（九）对电梯使用情况进行日常巡查，引导和监督使用人正确使用电梯，发现非正常使用电梯的，及时予以劝阻；对不听劝阻的，及时报告相关部门处理；
（十）按照规定保管和使用电梯机房钥匙、电梯层门钥匙以及安全提示牌；
（十一）法律、法规、安全技术规范规定的其他义务。
日数余量 · 「自变更之日起三十日内」
-/
def check_9d4dc449bf19_20 := remaining .day 30
theorem rule_9d4dc449bf19_20 (used : Nat) :
    (∃ r : Int, check_9d4dc449bf19_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9d4dc449bf19_20 .day 29, check_9d4dc449bf19_20 .day 30, check_9d4dc449bf19_20 .day 31, check_9d4dc449bf19_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第二十六条　电梯维护保养应当由电梯制造单位或者依法取得相应许可的安装、改造、修理单位进行。
在电梯检验合格有效期内，变更电梯维护保养单位的，电梯使用单位应当自变更之日起三十日内向电梯检验机构办理特种设备使用标志变更手续。电梯检验机构应当及时出具新的使用标志。
未经电梯使用单位书面同意，受委托的电梯维护保养单位不得转包、分包维护保养业务。
日数余量 · 「自变更之日起三十日内」
-/
def check_9d4dc449bf19_26 := remaining .day 30
theorem rule_9d4dc449bf19_26 (used : Nat) :
    (∃ r : Int, check_9d4dc449bf19_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9d4dc449bf19_26 .day 29, check_9d4dc449bf19_26 .day 30, check_9d4dc449bf19_26 .day 31, check_9d4dc449bf19_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第二十八条　电梯使用单位应当按照安全技术规范的要求，在电梯检验合格有效期届满前一个月，向依法核准的电梯检验机构提出定期检验要求。未经检验或者经检验不合格的电梯，不得继续使用。
电梯检验机构应当在接到电梯使用单位的定期检验要求后及时安排检验，并在完成检验后的十个工作日内出具检验报告。
工作日数余量 · 「十个工作日内」
-/
def check_9d4dc449bf19_28 := remaining .workday 10
theorem rule_9d4dc449bf19_28 (used : Nat) :
    (∃ r : Int, check_9d4dc449bf19_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_9d4dc449bf19_28 .workday 9, check_9d4dc449bf19_28 .workday 10, check_9d4dc449bf19_28 .workday 11, check_9d4dc449bf19_28 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第二十九条　电梯检验、检测机构依法从事电梯现场监督检验、定期检验、检测服务等活动时，发现电梯井道、底坑、机房等土建结构发生改变，或者出现渗水、坍塌、建筑材料剥落、应急救援通道堵塞、使用石棉等危害健康材料等情况影响电梯安全运行的，应当在完成检验、检测后的三个工作日内告知电梯使用单位，电梯使用单位应当及时整改。
电梯检验、检测机构发现电梯使用单位未及时整改或者电梯仍存在安全隐患的，应当报告市场监督管理部门。
工作日数余量 · 「三个工作日内」
-/
def check_9d4dc449bf19_29 := remaining .workday 3
theorem rule_9d4dc449bf19_29 (used : Nat) :
    (∃ r : Int, check_9d4dc449bf19_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_9d4dc449bf19_29 .workday 2, check_9d4dc449bf19_29 .workday 3, check_9d4dc449bf19_29 .workday 4, check_9d4dc449bf19_29 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第三十九条　建设单位违反本条例规定，有下列行为之一的，由市场监督管理部门依照下列规定予以处理：
（一）违反本条例第十条第一款规定，新安装的电梯，机房内未安装保障电梯正常运行的空气调节器的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款；
（二）违反本条例第十一条第一款规定，新安装的电梯，未实现电梯轿厢和井道通信信号有效覆盖的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
任一情形 · 「建设单位违反本条例规定，有下列行为之一的，由市场监督管理部门依照下列规定予以处理：」
-/
def check_9d4dc449bf19_39 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9d4dc449bf19_39 (x1 x2 : Bool) :
    check_9d4dc449bf19_39 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9d4dc449bf19_39]
example : (check_9d4dc449bf19_39 false false, check_9d4dc449bf19_39 false true, check_9d4dc449bf19_39 true false) =
    (false, true, true) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第四十条　电梯安装、改造、修理单位违反本条例，有下列行为之一的，由市场监督管理部门依照下列规定予以处理：
（一）违反本条例第十二条第二款规定，受委托的单位转委托或者变相转委托电梯安装、改造、修理业务的，责令改正，处三万元以上十万元以下罚款；
（二）违反本条例第十四条第一款规定，设置技术障碍，影响电梯正常运行的，责令改正，处五万元以上二十万元以下罚款；
（三）违反本条例第十四条第二款规定，未采取必要的安全防护措施，或者未在电梯口的显著位置设置警示标志和公示牌的，责令改正，处一万元以上五万元以下罚款；
（四）违反本条例第十四条第三款规定，未完成电梯改造、修理后相关工作的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
任一情形 · 「电梯安装、改造、修理单位违反本条例，有下列行为之一的，由市场监督管理部门依照下列规定予以处理：」
-/
def check_9d4dc449bf19_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9d4dc449bf19_40 (x1 x2 x3 x4 : Bool) :
    check_9d4dc449bf19_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9d4dc449bf19_40, and_assoc]
example : (check_9d4dc449bf19_40 false false false false, check_9d4dc449bf19_40 false false false true, check_9d4dc449bf19_40 true false false false) =
    (false, true, true) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第四十一条　电梯生产单位违反本条例第十三条规定，有下列情形之一的，由市场监督管理部门依照下列规定予以处理：
（一）将国家明令淘汰或者已经报废的零部件用于电梯安装、改正、修理的，没收违法使用的零部件，并处三万元以上二十万元以下罚款；有违法所得的，没收违法所得；
（二）更换的电梯零部件无产品质量合格证明的，责令改正，处三万元以上十万元以下罚款；有违法所得的，没收违法所得。
任一情形 · 「电梯生产单位违反本条例第十三条规定，有下列情形之一的，由市场监督管理部门依照下列规定予以处理：」
-/
def check_9d4dc449bf19_41 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9d4dc449bf19_41 (x1 x2 : Bool) :
    check_9d4dc449bf19_41 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9d4dc449bf19_41]
example : (check_9d4dc449bf19_41 false false, check_9d4dc449bf19_41 false true, check_9d4dc449bf19_41 true false) =
    (false, true, true) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第四十二条　建设单位违反本条例第十六条规定，不履行保修义务或者拖延履行保修义务的，由住房和城乡建设部门责令限期改正，处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_9d4dc449bf19_42 := inBand 10000000 20000000
theorem rule_9d4dc449bf19_42 (fen : Nat) :
    check_9d4dc449bf19_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_9d4dc449bf19_42 9999999, check_9d4dc449bf19_42 10000000, check_9d4dc449bf19_42 20000000, check_9d4dc449bf19_42 20000001) =
    (false, true, true, false) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第四十三条　电梯使用单位违反本条例，有下列行为之一的，由市场监督管理部门依照下列规定予以处理：
（一）违反本条例第二十条第五项规定，未对维护保养作业进行现场监督和确认的，责令改正，处一万元以上五万元以下罚款；
（二）违反本条例第二十条第六项规定，未保持电梯运行监测装置和紧急报警装置正常使用，或者未保持电梯应急救援通道畅通的，责令改正，处一万元以上十万元以下罚款；
（三）违反本条例第二十六条第二款规定，未按期办理特种设备使用标志变更手续的，责令改正，处二千元以上二万元以下罚款。
任一情形 · 「电梯使用单位违反本条例，有下列行为之一的，由市场监督管理部门依照下列规定予以处理：」
-/
def check_9d4dc449bf19_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9d4dc449bf19_43 (x1 x2 x3 : Bool) :
    check_9d4dc449bf19_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9d4dc449bf19_43, and_assoc]
example : (check_9d4dc449bf19_43 false false false, check_9d4dc449bf19_43 false false true, check_9d4dc449bf19_43 true false false) =
    (false, true, true) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第四十四条　电梯维护保养单位违反本条例规定，有下列行为之一的，由市场监督管理部门依照下列规定予以处罚：
（一）违反本条例第二十六条第三款规定，未经电梯使用单位书面同意，受委托的电梯维护保养单位转包、分包维护保养业务的，责令改正，处一万元以上十万元以下罚款；
（二）违反本条例第二十七条第三项规定，设置技术障碍，影响电梯正常运行的，责令改正，处五万元以上二十万元以下罚款。
任一情形 · 「电梯维护保养单位违反本条例规定，有下列行为之一的，由市场监督管理部门依照下列规定予以处罚：」
-/
def check_9d4dc449bf19_44 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_9d4dc449bf19_44 (x1 x2 : Bool) :
    check_9d4dc449bf19_44 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_9d4dc449bf19_44]
example : (check_9d4dc449bf19_44 false false, check_9d4dc449bf19_44 false true, check_9d4dc449bf19_44 true false) =
    (false, true, true) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第四十五条　电梯检验检测机构违反本条例第二十九条第一款规定,未按期告知电梯使用单位的，由市场监督管理部门责令改正，处一万元以上五万元以下罚款；对直接负责的主管人员和其他责任人员处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9d4dc449bf19_45 := inBand 1000000 5000000
theorem rule_9d4dc449bf19_45 (fen : Nat) :
    check_9d4dc449bf19_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9d4dc449bf19_45 999999, check_9d4dc449bf19_45 1000000, check_9d4dc449bf19_45 5000000, check_9d4dc449bf19_45 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第四十六条　电梯制造单位违反本条例第三十条第一款规定的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9d4dc449bf19_46 := inBand 1000000 10000000
theorem rule_9d4dc449bf19_46 (fen : Nat) :
    check_9d4dc449bf19_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9d4dc449bf19_46 999999, check_9d4dc449bf19_46 1000000, check_9d4dc449bf19_46 10000000, check_9d4dc449bf19_46 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文
第四十七条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_9d4dc449bf19_47 := reached 20210101
theorem rule_9d4dc449bf19_47 (d : Nat) (h : check_9d4dc449bf19_47 d) (later : Nat) (le : d ≤ later) :
    check_9d4dc449bf19_47 later := reached_later h le
example : ¬ check_9d4dc449bf19_47 20201231 ∧ check_9d4dc449bf19_47 20210101 := by
  unfold check_9d4dc449bf19_47 reached
  decide

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文
第三十九条　承担矛盾纠纷化解职责的单位，有下列情形之一的，可以由平安建设组织协调机构予以约谈、通报、挂牌督办，并责令限期整改：
（一）未按照规定建立或者落实矛盾纠纷多元化解机制的；
（二）在履行矛盾纠纷化解职责中推诿拖延的；
（三）未及时采取有效措施化解矛盾纠纷，造成严重后果的；
（四）未按照本条例规定开展矛盾纠纷化解其他工作的。
任一情形 · 「承担矛盾纠纷化解职责的单位，有下列情形之一的，可以由平安建设组织协调机构予以约谈、通报、挂牌督办，并责令限期整改：」
-/
def check_0e4e72e7324c_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0e4e72e7324c_39 (x1 x2 x3 x4 : Bool) :
    check_0e4e72e7324c_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0e4e72e7324c_39, and_assoc]
example : (check_0e4e72e7324c_39 false false false false, check_0e4e72e7324c_39 false false false true, check_0e4e72e7324c_39 true false false false) =
    (false, true, true) := by decide

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文
第四十二条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_0e4e72e7324c_42 := reached 20250601
theorem rule_0e4e72e7324c_42 (d : Nat) (h : check_0e4e72e7324c_42 d) (later : Nat) (le : d ≤ later) :
    check_0e4e72e7324c_42 later := reached_later h le
example : ¬ check_0e4e72e7324c_42 20250531 ∧ check_0e4e72e7324c_42 20250601 := by
  unfold check_0e4e72e7324c_42 reached
  decide

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文
第十七条　除法律、法规和国家另有规定外，严重失信主体名单应当经市和区（县、市）有关行业主管部门按照本条例第十六条规定的领域、范围、标准进行认定。
有关行业主管部门作出认定严重失信主体决定前，应当告知信用主体拟作出决定的事由、依据和依法享有的权利；信用主体提出异议的，应当予以核实，并自异议提出之日起五个工作日内反馈结果。
有关行业主管部门将信用主体列入严重失信主体名单的，应当制作认定严重失信主体的决定文书，载明事由、依据、失信惩戒措施提示、移出条件和程序以及救济措施等内容。
严重失信主体为法人、非法人组织的，在记录该信用主体严重失信信息时，应当标注对该严重失信行为负有责任的法定代表人、主要负责人和其他直接负责人的信息。
工作日数余量 · 「自异议提出之日起五个工作日内」
-/
def check_ad1ef6f1b9bd_17 := remaining .workday 5
theorem rule_ad1ef6f1b9bd_17 (used : Nat) :
    (∃ r : Int, check_ad1ef6f1b9bd_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ad1ef6f1b9bd_17 .workday 4, check_ad1ef6f1b9bd_17 .workday 5, check_ad1ef6f1b9bd_17 .workday 6, check_ad1ef6f1b9bd_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文
第四十二条　社会信用主管部门、公共管理机构、信用工作机构及其工作人员违反本条例规定，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定履行信用信息报送、认定、归集、应用等职责的；
（二）非法提供、披露、使用和买卖信用信息的；
（三）篡改、伪造、泄露和窃取信用信息的；
（四）未按照规定办理信用主体申请查询、异议处理、信用修复等事项的；
（五）违法执行守信激励和失信惩戒措施的；
（六）其他滥用职权、徇私舞弊、玩忽职守的行为。
任一情形 · 「社会信用主管部门、公共管理机构、信用工作机构及其工作人员违反本条例规定，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_ad1ef6f1b9bd_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ad1ef6f1b9bd_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ad1ef6f1b9bd_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ad1ef6f1b9bd_42, and_assoc]
example : (check_ad1ef6f1b9bd_42 false false false false false false, check_ad1ef6f1b9bd_42 false false false false false true, check_ad1ef6f1b9bd_42 true false false false false false) =
    (false, true, true) := by decide

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文
第四十三条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_ad1ef6f1b9bd_43 := reached 20230701
theorem rule_ad1ef6f1b9bd_43 (d : Nat) (h : check_ad1ef6f1b9bd_43 d) (later : Nat) (le : d ≤ later) :
    check_ad1ef6f1b9bd_43 later := reached_later h le
example : ¬ check_ad1ef6f1b9bd_43 20230630 ∧ check_ad1ef6f1b9bd_43 20230701 := by
  unfold check_ad1ef6f1b9bd_43 reached
  decide

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文
第四十三条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_60c958db5407_43 := reached 20190301
theorem rule_60c958db5407_43 (d : Nat) (h : check_60c958db5407_43 d) (later : Nat) (le : d ≤ later) :
    check_60c958db5407_43 later := reached_later h le
example : ¬ check_60c958db5407_43 20190228 ∧ check_60c958db5407_43 20190301 := by
  unfold check_60c958db5407_43 reached
  decide

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文
第四十六条　医疗机构有下列行为之一的，由卫生行政部门责令改正，并处二千元以上二万元以下的罚款：
（一）违反本条例第六条第二款规定，泄露精神障碍者隐私的；
（二）违反本条例第二十三条、第二十四条规定，安排不符合要求的执业医师进行精神障碍诊断、诊断复核和会诊或者未及时组织诊断复核和会诊的；
（三）违反本条例有关规定，擅自对精神障碍者或者疑似精神障碍者实施住院治疗的；
（四）违反本条例第二十九条第二款规定，擅自安排精神障碍者参与医学教育、科研活动或者接受新药、新的治疗方法临床试用的；
（五）违反本条例第三十条规定，擅自为精神障碍者施行精神外科等治疗手术的；
（六）违反本条例第三十二条第二款规定，随意对精神障碍者采取约束、隔离措施，或者病情控制后未及时解除的；
（七）违反本条例第三十二条第三款规定，惩罚精神障碍者的。
任一情形 · 「医疗机构有下列行为之一的，由卫生行政部门责令改正，并处二千元以上二万元以下的罚款：」
-/
def check_37398e1d1bef_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_37398e1d1bef_46 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_37398e1d1bef_46 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_37398e1d1bef_46, and_assoc]
example : (check_37398e1d1bef_46 false false false false false false false, check_37398e1d1bef_46 false false false false false false true, check_37398e1d1bef_46 true false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文
第四十条　用人单位、社会培训评价组织有下列情形之一的，由人力社保部门责令改正，没收违法所得，并处一千元以上一万元以下的罚款；情节严重的，并处一万元以上五万元以下的罚款：
（一）超出认定范围实施职业技能等级认定的；
（二）在职业技能等级认定中弄虚作假的；
（三）社会培训评价组织对经其培训的学员违反有关规定开展同一职业（工种）的技能等级认定的。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_f6abd23a9fe9_40 := inBand 100000 1000000
theorem rule_f6abd23a9fe9_40 (fen : Nat) :
    check_f6abd23a9fe9_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f6abd23a9fe9_40 99999, check_f6abd23a9fe9_40 100000, check_f6abd23a9fe9_40 1000000, check_f6abd23a9fe9_40 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文
第四十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_f6abd23a9fe9_41 := reached 20260101
theorem rule_f6abd23a9fe9_41 (d : Nat) (h : check_f6abd23a9fe9_41 d) (later : Nat) (le : d ≤ later) :
    check_f6abd23a9fe9_41 later := reached_later h le
example : ¬ check_f6abd23a9fe9_41 20251231 ∧ check_f6abd23a9fe9_41 20260101 := by
  unfold check_f6abd23a9fe9_41 reached
  decide

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文
第四十二条　违反本条例第二十一条规定，重点用能单位拒不配合实施能源审计、电平衡测试或热效率测试的，由节能行政主管部门责令其限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1787aa1f89ec_42 := inBand 200000 2000000
theorem rule_1787aa1f89ec_42 (fen : Nat) :
    check_1787aa1f89ec_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1787aa1f89ec_42 199999, check_1787aa1f89ec_42 200000, check_1787aa1f89ec_42 2000000, check_1787aa1f89ec_42 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文
第四十三条　违反本条例第二十五条第三款、第四款规定，具备可再生能源利用条件的政府投融资的建筑项目及新建建筑面积二万平方米以上的大型商场、酒店、医院未利用可再生能源或可再生能源利用设施未与建筑主体工程同步设计、同步施工、同步验收的，由建设行政主管部门责令建设单位限期整改；逾期未整改的，责令停止建设，并处二十万元以上五十万元以下的罚款，整改后，方能交付使用。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_1787aa1f89ec_43 := inBand 20000000 50000000
theorem rule_1787aa1f89ec_43 (fen : Nat) :
    check_1787aa1f89ec_43 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_1787aa1f89ec_43 19999999, check_1787aa1f89ec_43 20000000, check_1787aa1f89ec_43 50000000, check_1787aa1f89ec_43 50000001) =
    (false, true, true, false) := by decide

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文
第四十五条　违反本条例第二十九条第一款规定，公共机构采购用能产品、设备，未优先采购列入节能产品、设备政府采购名录中的产品、设备，或者采购国家明令淘汰的用能产品、设备的，由政府采购监督管理部门给予警告，并可处一万元以上五万元以下罚款；对直接负责的主管人员和其他直接责任人员依法给予处分，并予通报。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1787aa1f89ec_45 := inBand 1000000 5000000
theorem rule_1787aa1f89ec_45 (fen : Nat) :
    check_1787aa1f89ec_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1787aa1f89ec_45 999999, check_1787aa1f89ec_45 1000000, check_1787aa1f89ec_45 5000000, check_1787aa1f89ec_45 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文
第三十二条　违反本条例第十七条规定，举办者未履行相关服务管理义务的，依照下列规定处理：
（一）违反第五项规定的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款；
（二）违反第六项、第七项规定的，由市场监督管理部门责令限期改正；逾期未改正的，处二千元以上二万元以下罚款；
（三）违反第九项规定的，由市容环境卫生管理部门责令改正，可处五百元以上五千元以下罚款；
（四）违反第四项、第八项、第十项至第十二项规定的，依照商品交易管理、消防、市容环境卫生、垃圾分类、城市排水、公共卫生防控等相关法律、法规的规定处理。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_e4bc445c2a98_32 := inBand 500000 3000000
theorem rule_e4bc445c2a98_32 (fen : Nat) :
    check_e4bc445c2a98_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e4bc445c2a98_32 499999, check_e4bc445c2a98_32 500000, check_e4bc445c2a98_32 3000000, check_e4bc445c2a98_32 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文
第三十三条　场内经营者违反本条例第十八条规定，经菜市场管理人员劝阻无效的，由市场监督管理部门责令改正；拒不改正的，依照以下规定处理：
（一）未在商位显著位置公示营业执照或者相关许可证的，处五百元以下罚款；
（二）未提供产地证明或者购货凭证、合格证明，或者拒绝配合举办者按照规定开展食用农产品检测的，责令暂停相关食用农产品交易；情节严重的，对单位处一千元以上一万元以下罚款，对个人处五十元以上五百元以下罚款；
（三）销售直接入口食品、熟食制品未按照规定使用防尘、防蝇、防鼠、防虫设施设备，或者未按照规定穿戴工作衣、帽、口罩的，处五十元以上五百元以下罚款；情节严重的，责令停产停业，并处五百元以上二千元以下罚款；
（四）水产等捆扎物的重量、材料等未按照国家、省、市标准执行的，没收非法所得，并处五百元以上五千元以下罚款；
（五）占道、扩摊、搭建或者流动经营的，处五十元以上五百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_e4bc445c2a98_33 := inBand 100000 1000000
theorem rule_e4bc445c2a98_33 (fen : Nat) :
    check_e4bc445c2a98_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e4bc445c2a98_33 99999, check_e4bc445c2a98_33 100000, check_e4bc445c2a98_33 1000000, check_e4bc445c2a98_33 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文
第三十四条　违反本条例第十九条规定第一项，在菜市场内吸烟的，由菜市场管理人员进行劝阻；劝阻无效的，由卫生健康管理部门处五十元罚款；情节较重的，处五十元以上二百元以下罚款；情节严重的，处二百元以上五百元以下罚款。
违反本条例第十九条第二项规定，携带犬只等宠物进入菜市场营业区域的，由菜市场管理人员进行劝阻。劝阻无效的，在养犬重点管理区域内的，由综合行政执法部门责令改正，处二十元以上二百元以下罚款；在一般管理区域内的，由公安机关责令改正，处二十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_e4bc445c2a98_34 := inBand 5000 20000
theorem rule_e4bc445c2a98_34 (fen : Nat) :
    check_e4bc445c2a98_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_e4bc445c2a98_34 4999, check_e4bc445c2a98_34 5000, check_e4bc445c2a98_34 20000, check_e4bc445c2a98_34 20001) =
    (false, true, true, false) := by decide

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文
第三十五条　违反本条例第二十六条第一款规定，经依法登记的菜市场，擅自关闭或者停止经营，或者将菜市场全部或者部分营业面积采取分割出租、转让等方式调整为其他用途的，由市场监督管理部门责令限期改正，对单位处二万元以上十万元以下罚款，对个人处二千元以上二万元以下罚款；有非法所得的，没收非法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_e4bc445c2a98_35 := inBand 2000000 10000000
theorem rule_e4bc445c2a98_35 (fen : Nat) :
    check_e4bc445c2a98_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_e4bc445c2a98_35 1999999, check_e4bc445c2a98_35 2000000, check_e4bc445c2a98_35 10000000, check_e4bc445c2a98_35 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文
第三十九条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_e4bc445c2a98_39 := reached 20210801
theorem rule_e4bc445c2a98_39 (d : Nat) (h : check_e4bc445c2a98_39 d) (later : Nat) (le : d ≤ later) :
    check_e4bc445c2a98_39 later := reached_later h le
example : ¬ check_e4bc445c2a98_39 20210731 ∧ check_e4bc445c2a98_39 20210801 := by
  unfold check_e4bc445c2a98_39 reached
  decide

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文
第二十五条　禁止在象山港从事下列行为：
（一）将废弃的养殖设施和染病、死亡的水生动植物弃置于海域；
（二）将泥浆泵清塘后的污水、泥浆和淤泥未经处理直接排放入海；
（三）在养殖中使用三唑磷、孔雀石绿、呋喃西林、杀灭菊酯等国家和地方规定禁用的高毒、高残留药物。
禁止行为 · 「禁止在象山港从事下列行为：」
-/
def check_28c97f0a803d_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_28c97f0a803d_25 (x1 x2 x3 : Bool) :
    check_28c97f0a803d_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_28c97f0a803d_25, and_assoc]
example : (check_28c97f0a803d_25 false false false, check_28c97f0a803d_25 false false true, check_28c97f0a803d_25 true false false) =
    (false, true, true) := by decide

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文
第三十二条　禁止在象山港从事下列行为：
（一）底拖网、对网、推辑网和向天缯网作业；
（二）除规定时间内的鳗苗张网和虾子网外的张网作业；
（三）炸鱼、毒鱼和电鱼；
（四）其他严重损害渔业资源的行为。
禁止行为 · 「禁止在象山港从事下列行为：」
-/
def check_28c97f0a803d_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_28c97f0a803d_32 (x1 x2 x3 x4 : Bool) :
    check_28c97f0a803d_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_28c97f0a803d_32, and_assoc]
example : (check_28c97f0a803d_32 false false false false, check_28c97f0a803d_32 false false false true, check_28c97f0a803d_32 true false false false) =
    (false, true, true) := by decide

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文
第三十九条　违反本条例第十三条第一款、第二款规定的，按照管理权限，由市和沿象山港县（市）、区人民政府责令关闭，限期拆除新建设施；造成环境污染损害的，由环境保护行政主管部门责令消除危害，并处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_28c97f0a803d_39 := inBand 5000000 20000000
theorem rule_28c97f0a803d_39 (fen : Nat) :
    check_28c97f0a803d_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_28c97f0a803d_39 4999999, check_28c97f0a803d_39 5000000, check_28c97f0a803d_39 20000000, check_28c97f0a803d_39 20000001) =
    (false, true, true, false) := by decide

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文
第四十三条　违反本条例第二十三条第二款规定的，由环境保护行政主管部门责令限期改正，并可处五百元以上二千元以下罚款。
违反本条例第二十五条第一项规定的，由渔业行政主管部门责令限期改正，并可处五百元以上二千元以下罚款。
违反本条例第二十五条第二项、第三项规定的，由渔业行政主管部门责令限期改正，并可处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_28c97f0a803d_43 := inBand 200000 2000000
theorem rule_28c97f0a803d_43 (fen : Nat) :
    check_28c97f0a803d_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_28c97f0a803d_43 199999, check_28c97f0a803d_43 200000, check_28c97f0a803d_43 2000000, check_28c97f0a803d_43 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文
第四十四条　违反本条例第二十六条第一款规定，不实施环境影响评价文件审批部门审批意见中提出的环境保护对策措施的，由环境保护行政主管部门或海洋行政主管部门责令停止生产，限期改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
违反本条例第二十六条第三款规定，不进行环境影响后评价的，或不采取有效改进措施的，由环境保护行政主管部门或海洋行政主管部门责令限期改正，处一万元以上五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_28c97f0a803d_44 := inBand 1000000 5000000
theorem rule_28c97f0a803d_44 (fen : Nat) :
    check_28c97f0a803d_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_28c97f0a803d_44 999999, check_28c97f0a803d_44 1000000, check_28c97f0a803d_44 5000000, check_28c97f0a803d_44 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文
第四十七条　违反本条例第三十七条规定，由有关行政主管部门责令停止违法行为，恢复原状，没收违法所得，并可处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_28c97f0a803d_47 := inBand 1000000 3000000
theorem rule_28c97f0a803d_47 (fen : Nat) :
    check_28c97f0a803d_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_28c97f0a803d_47 999999, check_28c97f0a803d_47 1000000, check_28c97f0a803d_47 3000000, check_28c97f0a803d_47 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文
第二十五条　遇有下列情形之一，市和有关区县（市）人民政府防汛指挥机构可以宣布进入紧急防汛期，并报告上一级人民政府防汛指挥机构：
（一）江河干流、湖泊的水情超过保证水位或者河道安全流量的；
（二）大中型和重要小型水库水位超过设计洪水位的；
（三）防洪工程设施发生重大险情的；
（四）台风即将登陆的；
（五）有其他严重影响生命、财产安全需要宣布进入紧急防汛期的情形。
任一情形 · 「遇有下列情形之一，市和有关区县（市）人民政府防汛指挥机构可以宣布进入紧急防汛期，并报告上一级人民政府防汛指挥机构：」
-/
def check_80df588a594a_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_80df588a594a_25 (x1 x2 x3 x4 x5 : Bool) :
    check_80df588a594a_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_80df588a594a_25, and_assoc]
example : (check_80df588a594a_25 false false false false false, check_80df588a594a_25 false false false false true, check_80df588a594a_25 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文
第四十三条　违反本条例第十一条第三款规定，冒用院前医疗急救专用标志图案或者假冒急救车辆执行院前医疗急救服务任务的，由卫生健康主管部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；其中属于非法安装警报器、标志灯具的，由公安机关交通管理部门依法处理。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_459dbc8a5f25_43 := inBand 1000000 5000000
theorem rule_459dbc8a5f25_43 (fen : Nat) :
    check_459dbc8a5f25_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_459dbc8a5f25_43 999999, check_459dbc8a5f25_43 1000000, check_459dbc8a5f25_43 5000000, check_459dbc8a5f25_43 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文
第四十四条　违反本条例规定，承担院前医疗急救服务工作的机构有下列情形之一的，由卫生健康主管部门责令限期改正，处五千元以上二万元以下罚款；造成严重后果的，处二万元以上十万元以下罚款；对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处分：
（一）擅自使用急救车辆的；
（二）拒不接受院前医疗急救服务任务或者不服从统一指挥调度的；
（三）未及时接听院前医疗急救呼叫或者未及时回拨，无正当理由拒绝或者拖延受理的；
（四）未按规定执行院前医疗急救服务任务，造成延误救治的；
（五）违反院前医疗急救转运规定转运患者的；
（六）其他违反本条例规定的情形。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_459dbc8a5f25_44 := inBand 500000 2000000
theorem rule_459dbc8a5f25_44 (fen : Nat) :
    check_459dbc8a5f25_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_459dbc8a5f25_44 499999, check_459dbc8a5f25_44 500000, check_459dbc8a5f25_44 2000000, check_459dbc8a5f25_44 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文
第四十六条　违反本条例第二十三条第三款规定，接收急救患者的医疗卫生机构拒绝、拖延、推诿接收患者，或者占用急救车辆车载急救设备的，由卫生健康主管部门予以警告，并处一万元以上五万元以下罚款；造成严重后果的，处五万元以上十万元以下罚款；对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处分。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_459dbc8a5f25_46 := inBand 1000000 5000000
theorem rule_459dbc8a5f25_46 (fen : Nat) :
    check_459dbc8a5f25_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_459dbc8a5f25_46 999999, check_459dbc8a5f25_46 1000000, check_459dbc8a5f25_46 5000000, check_459dbc8a5f25_46 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文
第四十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_459dbc8a5f25_49 := reached 20250101
theorem rule_459dbc8a5f25_49 (d : Nat) (h : check_459dbc8a5f25_49 d) (later : Nat) (le : d ≤ later) :
    check_459dbc8a5f25_49 later := reached_later h le
example : ¬ check_459dbc8a5f25_49 20241231 ∧ check_459dbc8a5f25_49 20250101 := by
  unfold check_459dbc8a5f25_49 reached
  decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文
第十二条　电动自行车、残疾人机动轮椅车、人力三轮车以及省人民政府规定应当注册登记的非机动车，应当按照国家和省有关规定取得公安机关交通管理部门核发的行驶证、号牌后，方可上道路行驶。
应当注册登记的新购非机动车，驾驶人或者所有人可以持购车凭证，在购车后十五日内临时上道路行驶。
日数余量 · 「十五日内」
-/
def check_019cb12078a6_12 := remaining .day 15
theorem rule_019cb12078a6_12 (used : Nat) :
    (∃ r : Int, check_019cb12078a6_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_019cb12078a6_12 .day 14, check_019cb12078a6_12 .day 15, check_019cb12078a6_12 .day 16, check_019cb12078a6_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文
第三十二条　违反本条例第十条第二款规定，电动自行车、残疾人机动轮椅车销售者未主动向消费者承诺其销售的车辆已列入产品公告的，由市场监督管理部门责令改正，处一千元以上五千元以下罚款。
违反本条例第十条第三款规定，销售者故意拖延或者无理由拒绝消费者退款或者更换车辆要求的，由市场监督管理部门予以警告，并处违法所得一倍以上五倍以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_019cb12078a6_32 := inBand 100000 500000
theorem rule_019cb12078a6_32 (fen : Nat) :
    check_019cb12078a6_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_019cb12078a6_32 99999, check_019cb12078a6_32 100000, check_019cb12078a6_32 500000, check_019cb12078a6_32 500001) =
    (false, true, true, false) := by decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文
第三十五条　违反本条例第十五条规定，电动滑板车、独轮车、自平衡车等器械在社会车辆通行的道路上行驶，或者有其他影响道路通行安全、妨碍交通管理秩序情形的，由公安机关交通管理部门责令改正，拒不改正的，处二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_019cb12078a6_35 := inBand 2000 5000
theorem rule_019cb12078a6_35 (fen : Nat) :
    check_019cb12078a6_35 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_019cb12078a6_35 1999, check_019cb12078a6_35 2000, check_019cb12078a6_35 5000, check_019cb12078a6_35 5001) =
    (false, true, true, false) := by decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文
第三十七条　互联网租赁非机动车企业违反本条例第十八条规定的，由交通运输主管部门责令改正；拒不改正的，处五千元以上二万元以下罚款；情节严重的，处二万元以上十万以下罚款。
互联网租赁非机动车违反规定停放，影响行人和车辆正常通行的，公安机关交通管理部门或者综合行政执法部门应当告知互联网租赁非机动车经营企业及时采取措施规范停放。情节严重，造成危害交通安全，需要立即清除且经营企业不能立即清除的，相关主管部门可以依照《中华人民共和国行政强制法》的规定立即实施代履行，将违法停放的非机动车搬至符合规定的道路停放区域或者临时停放场所，并立即通知互联网租赁非机动车经营企业。
相关主管部门将非机动车搬至临时停放场所的，应当妥善保管，并告知互联网租赁非机动车经营企业在规定期限内领取车辆。经营企业逾期不来领取车辆的，相关主管部门可以将车辆依法处理。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_019cb12078a6_37 := inBand 500000 2000000
theorem rule_019cb12078a6_37 (fen : Nat) :
    check_019cb12078a6_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_019cb12078a6_37 499999, check_019cb12078a6_37 500000, check_019cb12078a6_37 2000000, check_019cb12078a6_37 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文
第四十二条　本条例自2019年7 月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_019cb12078a6_42 := reached 20190701
theorem rule_019cb12078a6_42 (d : Nat) (h : check_019cb12078a6_42 d) (later : Nat) (le : d ≤ later) :
    check_019cb12078a6_42 later := reached_later h le
example : ¬ check_019cb12078a6_42 20190630 ∧ check_019cb12078a6_42 20190701 := by
  unfold check_019cb12078a6_42 reached
  decide

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文
第二十五条　违反本条例规定，有关主管部门及其工作人员在非物质文化遗产保护工作中有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不依照规定履行非物质文化遗产保护管理职责，造成后果的；
（二）违反法定条件和程序认定代表性项目及其项目保护单位和代表性传承人的；
（三）截留、挪用、挤占非物质文化遗产保护经费的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「违反本条例规定，有关主管部门及其工作人员在非物质文化遗产保护工作中有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_518174251823_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_518174251823_25 (x1 x2 x3 x4 : Bool) :
    check_518174251823_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_518174251823_25, and_assoc]
example : (check_518174251823_25 false false false false, check_518174251823_25 false false false true, check_518174251823_25 true false false false) =
    (false, true, true) := by decide

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文
第二十六条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_518174251823_26 := reached 20220601
theorem rule_518174251823_26 (d : Nat) (h : check_518174251823_26 d) (later : Nat) (le : d ≤ later) :
    check_518174251823_26 later := reached_later h le
example : ¬ check_518174251823_26 20220531 ∧ check_518174251823_26 20220601 := by
  unfold check_518174251823_26 reached
  decide

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文
第十七条　违反本条例第十条第二款、第十一条、第十二条、第十三条、第十四条规定的，由保护区管理机构责令改正，采取补救措施，没收违法所得，并可处一百元以上二千元以下的罚款；情节较重的，并处二千元以上五千元以下的罚款。
罚款区间 · 「一百元以上二千元以下的罚款」
-/
def check_a390109c28f6_17 := inBand 10000 200000
theorem rule_a390109c28f6_17 (fen : Nat) :
    check_a390109c28f6_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (check_a390109c28f6_17 9999, check_a390109c28f6_17 10000, check_a390109c28f6_17 200000, check_a390109c28f6_17 200001) =
    (false, true, true, false) := by decide

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文
第三十七条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_12ca3594e2e8_37 := reached 20230101
theorem rule_12ca3594e2e8_37 (d : Nat) (h : check_12ca3594e2e8_37 d) (later : Nat) (le : d ≤ later) :
    check_12ca3594e2e8_37 later := reached_later h le
example : ¬ check_12ca3594e2e8_37 20221231 ∧ check_12ca3594e2e8_37 20230101 := by
  unfold check_12ca3594e2e8_37 reached
  decide

end LocalLaw.Supplement
