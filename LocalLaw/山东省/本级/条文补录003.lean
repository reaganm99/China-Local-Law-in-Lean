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

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文
第五十五条　违反本条例规定，市场信用信息采集单位强迫或者变相强迫信用主体接受信息采集，或者将服务与信息采集相捆绑的，由县级以上人民政府发展改革部门或者法律、法规规定的部门责令限期改正，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f9a29fdd18d4_55 := inBand 1000000 5000000
theorem rule_f9a29fdd18d4_55 (fen : Nat) :
    check_f9a29fdd18d4_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f9a29fdd18d4_55 999999, check_f9a29fdd18d4_55 1000000, check_f9a29fdd18d4_55 5000000, check_f9a29fdd18d4_55 5000001) =
    (false, true, true, false) := by decide

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文
第五十六条　违反本条例规定，市场信用信息采集单位有下列行为之一的，由县级以上人民政府发展改革部门或者法律、法规规定的部门责令限期改正，处以二万元以上十万元以下的罚款；情节严重的，处以十万元以上三十万元以下的罚款：
（一）虚构、篡改、违规删除市场信用信息的；
（二）泄露涉及国家秘密、商业秘密、个人隐私的市场信用信息的；
（三）未经信用主体授权擅自将非公开的市场信用信息提供给第三方查询或者使用的；
（四）法律、行政法规禁止的其他行为。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_f9a29fdd18d4_56 := inBand 2000000 10000000
theorem rule_f9a29fdd18d4_56 (fen : Nat) :
    check_f9a29fdd18d4_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f9a29fdd18d4_56 1999999, check_f9a29fdd18d4_56 2000000, check_f9a29fdd18d4_56 10000000, check_f9a29fdd18d4_56 10000001) =
    (false, true, true, false) := by decide

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文
第五十七条　违反本条例规定，信用服务机构通过虚假宣传、承诺评价等级等方式承揽业务，或者对信用主体进行恶意评级评价的，由县级以上人民政府发展改革部门或者法律、法规规定的部门责令限期改正，处以一万元以上五万元以下的罚款；情节严重的，处以五万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f9a29fdd18d4_57 := inBand 1000000 5000000
theorem rule_f9a29fdd18d4_57 (fen : Nat) :
    check_f9a29fdd18d4_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f9a29fdd18d4_57 999999, check_f9a29fdd18d4_57 1000000, check_f9a29fdd18d4_57 5000000, check_f9a29fdd18d4_57 5000001) =
    (false, true, true, false) := by decide

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文
第六十一条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_f9a29fdd18d4_61 := reached 20201001
theorem rule_f9a29fdd18d4_61 (d : Nat) (h : check_f9a29fdd18d4_61 d) (later : Nat) (le : d ≤ later) :
    check_f9a29fdd18d4_61 later := reached_later h le
example : ¬ check_f9a29fdd18d4_61 20200930 ∧ check_f9a29fdd18d4_61 20201001 := by
  unfold check_f9a29fdd18d4_61 reached
  decide

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文
第四十五条　本条例自2014年10月1日起施行。
施行日 · 「本条例自2014年10月1日起施行。」
-/
def check_43925676c8d7_45 := reached 20141001
theorem rule_43925676c8d7_45 (d : Nat) (h : check_43925676c8d7_45 d) (later : Nat) (le : d ≤ later) :
    check_43925676c8d7_45 later := reached_later h le
example : ¬ check_43925676c8d7_45 20140930 ∧ check_43925676c8d7_45 20141001 := by
  unfold check_43925676c8d7_45 reached
  decide

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文
第五十二条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_510e976a94a3_52 := reached 20240701
theorem rule_510e976a94a3_52 (d : Nat) (h : check_510e976a94a3_52 d) (later : Nat) (le : d ≤ later) :
    check_510e976a94a3_52 later := reached_later h le
example : ¬ check_510e976a94a3_52 20240630 ∧ check_510e976a94a3_52 20240701 := by
  unfold check_510e976a94a3_52 reached
  decide

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文
第九条　符合法定生育条件的十四周以上的妊娠不得人工终止，有下列情形之一的除外：
（一）胎儿患有严重遗传性疾病的；
（二）胎儿有严重缺陷的；
（三）因妊娠妇女患有严重疾病，继续妊娠可能危及妊娠妇女生命安全或者严重危害妊娠妇女或者胎儿健康的；
（四）经省人民政府人口和计划生育行政部门规定或者批准的其他情形。
有本条第一款第（一）、（二）、（三）项规定情形之一的妊娠妇女要求终止妊娠的， 应当向医疗保健机构或者计划生育技术服务机构提供相应的医学诊断证明和所在地县级人民政府人口和计划生育行政部门出具的证明。
因本条第一款第（三）项规定情形需要紧急终止妊娠的，施行终止妊娠手术的机构可以根据诊断结果施行手术，并在手术后三日内向所在地县级人民政府人口和计划生育行政部门报告。
日数余量 · 「三日内」
-/
def check_5dbd15b1fc65_9 := remaining .day 3
theorem rule_5dbd15b1fc65_9 (used : Nat) :
    (∃ r : Int, check_5dbd15b1fc65_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5dbd15b1fc65_9 .day 2, check_5dbd15b1fc65_9 .day 3, check_5dbd15b1fc65_9 .day 4, check_5dbd15b1fc65_9 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文
第十七条　违反本规定，利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的，由县级以上人民政府人口和计划生育行政部门或者卫生行政部门依据职权责令改正，给予警告，没收违法所得；违法所得一万元以上的，处违法所得二倍以上六倍以下罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下罚款；情节严重的，由原发证机关吊销执业证书；构成犯罪的，依法追究刑事责任。
有前款规定行为的，除依照前款规定处罚外，还应当由有关主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5dbd15b1fc65_17 := inBand 1000000 3000000
theorem rule_5dbd15b1fc65_17 (fen : Nat) :
    check_5dbd15b1fc65_17 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5dbd15b1fc65_17 999999, check_5dbd15b1fc65_17 1000000, check_5dbd15b1fc65_17 3000000, check_5dbd15b1fc65_17 3000001) =
    (false, true, true, false) := by decide

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文
第十九条　违反本规定，伪造或者出具虚假证明的，由县级以上人民政府人口和计划生育行政部门或者卫生行政部门依据职权对直接负责的主管人员和其他直接责任人员依法给予行政处分，并处五千元以上一万元以下罚款，对单位处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_5dbd15b1fc65_19 := inBand 500000 1000000
theorem rule_5dbd15b1fc65_19 (fen : Nat) :
    check_5dbd15b1fc65_19 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_5dbd15b1fc65_19 499999, check_5dbd15b1fc65_19 500000, check_5dbd15b1fc65_19 1000000, check_5dbd15b1fc65_19 1000001) =
    (false, true, true, false) := by decide

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文
第二十条　违反本规定，销售或者使用终止妊娠药品的，由县级以上人民政府食品药品监督管理行政部门没收非法销售或者使用的终止妊娠药品，并处三千元以上三万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_5dbd15b1fc65_20 := inBand 300000 3000000
theorem rule_5dbd15b1fc65_20 (fen : Nat) :
    check_5dbd15b1fc65_20 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_5dbd15b1fc65_20 299999, check_5dbd15b1fc65_20 300000, check_5dbd15b1fc65_20 3000000, check_5dbd15b1fc65_20 3000001) =
    (false, true, true, false) := by decide

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文
第二十一条　违反本规定，购置、使用超声诊断仪而未向卫生行政部门或者人口和计划生育行政部门备案的，由卫生行政部门或者人口和计划生育行政部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_5dbd15b1fc65_21 := inBand 100000 500000
theorem rule_5dbd15b1fc65_21 (fen : Nat) :
    check_5dbd15b1fc65_21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5dbd15b1fc65_21 99999, check_5dbd15b1fc65_21 100000, check_5dbd15b1fc65_21 500000, check_5dbd15b1fc65_21 500001) =
    (false, true, true, false) := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第二十五条　企业或者个人将生产经营场所、反应釜等设施设备出租或者转让给他人，用于化工、医药产品生产、储存的，应当如实记载承租或者受让企业名称、营业执照注册号，承租人或者受让人个人信息，出租期限、转让时间，出租或者转让生产经营场所、设施设备的主要用途等情况，并自出租或者转让之日起五个工作日内向公安机关报告相关信息。
工作日数余量 · 「自出租或者转让之日起五个工作日内」
-/
def check_6858842852fa_25 := remaining .workday 5
theorem rule_6858842852fa_25 (used : Nat) :
    (∃ r : Int, check_6858842852fa_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6858842852fa_25 .workday 4, check_6858842852fa_25 .workday 5, check_6858842852fa_25 .workday 6, check_6858842852fa_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第五十五条　违反本条例，公路、水路、铁路、航空、城市轨道交通等交通运输经营者、管理者未在经营场所人员密集区的显著位置设立禁毒警示标识的，由公安机关责令改正，给予警告；拒不改正的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_6858842852fa_55 := inBand 200000 1000000
theorem rule_6858842852fa_55 (fen : Nat) :
    check_6858842852fa_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6858842852fa_55 199999, check_6858842852fa_55 200000, check_6858842852fa_55 1000000, check_6858842852fa_55 1000001) =
    (false, true, true, false) := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第五十六条　违反本条例，娱乐场所和旅馆、洗浴、茶馆、酒吧、会所、互联网上网服务等场所的经营者有下列行为之一的，由公安机关责令改正，给予警告；拒不改正的，处二千元以上一万元以下的罚款：
（一）未在显著位置张贴或者摆放禁毒宣传品的；
（二）未对本场所从业人员进行禁毒宣传教育培训的。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_6858842852fa_56 := inBand 200000 1000000
theorem rule_6858842852fa_56 (fen : Nat) :
    check_6858842852fa_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6858842852fa_56 199999, check_6858842852fa_56 200000, check_6858842852fa_56 1000000, check_6858842852fa_56 1000001) =
    (false, true, true, false) := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第五十七条　违反本条例，药品零售企业发现含麻黄碱类复方制剂异常购买情形未按照规定报告的，由食品药品监督管理部门给予警告，并处一万元以上五万元以下的罚款。
违反本条例，药品生产、批发企业发现含麻黄碱类复方制剂异常购买情形未按照规定报告的，由食品药品监督管理部门给予警告，并处二万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6858842852fa_57 := inBand 1000000 5000000
theorem rule_6858842852fa_57 (fen : Nat) :
    check_6858842852fa_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6858842852fa_57 999999, check_6858842852fa_57 1000000, check_6858842852fa_57 5000000, check_6858842852fa_57 5000001) =
    (false, true, true, false) := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第五十八条　违反本条例，企业或者个人将生产经营场所、反应釜等设施设备出租或者转让给他人用于化工、医药产品生产、储存，未按照规定报告相关信息的，由公安机关给予警告；情节严重的，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6858842852fa_58 := inBand 1000000 5000000
theorem rule_6858842852fa_58 (fen : Nat) :
    check_6858842852fa_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6858842852fa_58 999999, check_6858842852fa_58 1000000, check_6858842852fa_58 5000000, check_6858842852fa_58 5000001) =
    (false, true, true, false) := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第五十九条　违反本条例，物流运营单位发现客户委托运输、寄递疑似毒品或者非法委托运输、寄递麻醉药品、精神药品、易制毒化学品未按照规定报告的，由公安机关给予警告，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6858842852fa_59 := inBand 1000000 5000000
theorem rule_6858842852fa_59 (fen : Nat) :
    check_6858842852fa_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6858842852fa_59 999999, check_6858842852fa_59 1000000, check_6858842852fa_59 5000000, check_6858842852fa_59 5000001) =
    (false, true, true, false) := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第六十条　违反本条例，携带、持有用于吸食、注射毒品的专门用具情节严重的，由公安机关处一千元以上五千元以下的罚款；生产、经营、运输、储存用于吸食、注射毒品的专门用具情节严重的，由公安机关处五千元以上二万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_6858842852fa_60 := inBand 100000 500000
theorem rule_6858842852fa_60 (fen : Nat) :
    check_6858842852fa_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6858842852fa_60 99999, check_6858842852fa_60 100000, check_6858842852fa_60 500000, check_6858842852fa_60 500001) =
    (false, true, true, false) := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第六十二条　违反本条例，交通运输企业发现驾驶人员有吸毒行为，未责令其停止驾驶并报告的，由公安机关给予警告；情节严重的，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_6858842852fa_62 := inBand 1000000 5000000
theorem rule_6858842852fa_62 (fen : Nat) :
    check_6858842852fa_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6858842852fa_62 999999, check_6858842852fa_62 1000000, check_6858842852fa_62 5000000, check_6858842852fa_62 5000001) =
    (false, true, true, false) := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第六十五条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_6858842852fa_65 := reached 20180101
theorem rule_6858842852fa_65 (d : Nat) (h : check_6858842852fa_65 d) (later : Nat) (le : d ≤ later) :
    check_6858842852fa_65 later := reached_later h le
example : ¬ check_6858842852fa_65 20171231 ∧ check_6858842852fa_65 20180101 := by
  unfold check_6858842852fa_65 reached
  decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文
第二十五条　引种备案的品种有下列情形之一的，由省人民政府农业农村、林业主管部门撤销引种备案并及时发布公告：
（一）在使用过程中出现不可克服的严重缺陷的；
（二）种性严重退化或者失去生产利用价值的；
（三）以欺骗、伪造试验数据等不正当方式备案的；
（四）被原品种审定委员会撤销审定的。
任一情形 · 「引种备案的品种有下列情形之一的，由省人民政府农业农村、林业主管部门撤销引种备案并及时发布公告：」
-/
def check_d9e5e12fe0d8_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d9e5e12fe0d8_25 (x1 x2 x3 x4 : Bool) :
    check_d9e5e12fe0d8_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d9e5e12fe0d8_25, and_assoc]
example : (check_d9e5e12fe0d8_25 false false false false, check_d9e5e12fe0d8_25 false false false true, check_d9e5e12fe0d8_25 true false false false) =
    (false, true, true) := by decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文
第三十三条　种子生产经营者有下列情形之一的，不需要办理种子生产经营许可证，但应当向当地人民政府农业农村、林业主管部门备案：
（一）在种子生产经营许可证载明的有效区域内设立分支机构的；
（二）专门经营不再分装的包装种子的；
（三）受具有种子生产经营许可证的种子生产经营者书面委托，生产或者代销其种子的。
任一情形 · 「种子生产经营者有下列情形之一的，不需要办理种子生产经营许可证，但应当向当地人民政府农业农村、林业主管部门备案：」
-/
def check_d9e5e12fe0d8_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d9e5e12fe0d8_33 (x1 x2 x3 : Bool) :
    check_d9e5e12fe0d8_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d9e5e12fe0d8_33, and_assoc]
example : (check_d9e5e12fe0d8_33 false false false, check_d9e5e12fe0d8_33 false false true, check_d9e5e12fe0d8_33 true false false) =
    (false, true, true) := by decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文
第五十八条　违反本条例规定，销售种子未按照规定开具销售凭证的，由县级以上人民政府农业农村、林业主管部门或者有关综合行政执法部门责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d9e5e12fe0d8_58 := inBand 100000 1000000
theorem rule_d9e5e12fe0d8_58 (fen : Nat) :
    check_d9e5e12fe0d8_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d9e5e12fe0d8_58 99999, check_d9e5e12fe0d8_58 100000, check_d9e5e12fe0d8_58 1000000, check_d9e5e12fe0d8_58 1000001) =
    (false, true, true, false) := by decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文
第五十九条　违反本条例规定，侵占种子科研和生产基地的，由县级以上人民政府农业农村、林业主管部门或者有关综合行政执法部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d9e5e12fe0d8_59 := inBand 1000000 10000000
theorem rule_d9e5e12fe0d8_59 (fen : Nat) :
    check_d9e5e12fe0d8_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d9e5e12fe0d8_59 999999, check_d9e5e12fe0d8_59 1000000, check_d9e5e12fe0d8_59 10000000, check_d9e5e12fe0d8_59 10000001) =
    (false, true, true, false) := by decide

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文
第三十一条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_cdb8732df41e_31 := reached 20220701
theorem rule_cdb8732df41e_31 (d : Nat) (h : check_cdb8732df41e_31 d) (later : Nat) (le : d ≤ later) :
    check_cdb8732df41e_31 later := reached_later h le
example : ¬ check_cdb8732df41e_31 20220630 ∧ check_cdb8732df41e_31 20220701 := by
  unfold check_cdb8732df41e_31 reached
  decide

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文
第六十六条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_4b91f803c4ce_66 := reached 20240501
theorem rule_4b91f803c4ce_66 (d : Nat) (h : check_4b91f803c4ce_66 d) (later : Nat) (le : d ≤ later) :
    check_4b91f803c4ce_66 later := reached_later h le
example : ¬ check_4b91f803c4ce_66 20240430 ∧ check_4b91f803c4ce_66 20240501 := by
  unfold check_4b91f803c4ce_66 reached
  decide

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文
第九十三条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_b3e14f148fa0_93 := reached 20210101
theorem rule_b3e14f148fa0_93 (d : Nat) (h : check_b3e14f148fa0_93 d) (later : Nat) (le : d ≤ later) :
    check_b3e14f148fa0_93 later := reached_later h le
example : ¬ check_b3e14f148fa0_93 20201231 ∧ check_b3e14f148fa0_93 20210101 := by
  unfold check_b3e14f148fa0_93 reached
  decide

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文
第六十一条　违反本条例规定，侵占、损毁、擅自拆除或者迁移政府投资建设的粮食流通基础设施，或者擅自改变其用途的，由县级以上人民政府有关部门依照职责责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状、不采取其他补救措施的，对单位处五万元以上五十万元以下罚款，对个人处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_3d89f5a2f877_61 := inBand 5000000 50000000
theorem rule_3d89f5a2f877_61 (fen : Nat) :
    check_3d89f5a2f877_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_3d89f5a2f877_61 4999999, check_3d89f5a2f877_61 5000000, check_3d89f5a2f877_61 50000000, check_3d89f5a2f877_61 50000001) =
    (false, true, true, false) := by decide

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文
第六十四条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_3d89f5a2f877_64 := reached 20250901
theorem rule_3d89f5a2f877_64 (d : Nat) (h : check_3d89f5a2f877_64 d) (later : Nat) (le : d ≤ later) :
    check_3d89f5a2f877_64 later := reached_later h le
example : ¬ check_3d89f5a2f877_64 20250831 ∧ check_3d89f5a2f877_64 20250901 := by
  unfold check_3d89f5a2f877_64 reached
  decide

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文
第六十条　违反本条例规定，精神卫生医疗机构、基层医疗卫生机构及其工作人员有下列行为之一的，由县级以上人民政府卫生健康主管部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）拒绝或者推诿诊断、治疗精神障碍患者的；
（二）未按照规定报告严重精神障碍患者信息的；
（三）未按照规定为符合条件的精神障碍患者建立健康档案，开展随访管理的。
任一情形 · 「违反本条例规定，精神卫生医疗机构、基层医疗卫生机构及其工作人员有下列行为之一的，由县级以上人民政府卫生健康主管部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_2ea357cf28ea_60 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2ea357cf28ea_60 (x1 x2 x3 : Bool) :
    check_2ea357cf28ea_60 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2ea357cf28ea_60, and_assoc]
example : (check_2ea357cf28ea_60 false false false, check_2ea357cf28ea_60 false false true, check_2ea357cf28ea_60 true false false) =
    (false, true, true) := by decide

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文
第六十一条　本条例自2019年6月1日起施行。
施行日 · 「本条例自2019年6月1日起施行。」
-/
def check_2ea357cf28ea_61 := reached 20190601
theorem rule_2ea357cf28ea_61 (d : Nat) (h : check_2ea357cf28ea_61 d) (later : Nat) (le : d ≤ later) :
    check_2ea357cf28ea_61 later := reached_later h le
example : ¬ check_2ea357cf28ea_61 20190531 ∧ check_2ea357cf28ea_61 20190601 := by
  unfold check_2ea357cf28ea_61 reached
  decide

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文
第四十一条　违反本条例规定，有下列行为之一的，由文化和旅游主管部门、退役军人工作主管部门按照各自职责责令限期改正，造成严重后果的，处五万元以上五十万元以下的罚款：
（一）擅自新建、改建、扩建、迁移、拆除红色文化保护单位的；
（二）修缮、修复红色文化遗存过程中明显改变原状的；
（三）损坏红色文化遗存的。
违反本条例规定，刻划、涂抹红色文化遗存，或者损坏红色文化遗存未造成严重后果的，由文化和旅游主管部门、退役军人工作主管部门按照各自职责给予警告，责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_da4d6a09815e_41 := inBand 5000000 50000000
theorem rule_da4d6a09815e_41 (fen : Nat) :
    check_da4d6a09815e_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_da4d6a09815e_41 4999999, check_da4d6a09815e_41 5000000, check_da4d6a09815e_41 50000000, check_da4d6a09815e_41 50000001) =
    (false, true, true, false) := by decide

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文
第四十二条　违反本条例规定，有下列行为之一的，由文化和旅游主管部门、退役军人工作主管部门按照各自职责责令限期改正，造成严重后果的，处一万元以上十万元以下的罚款：
（一）擅自在红色文化保护单位的保护范围内进行建设工程或者爆破、钻探、挖掘等作业的；
（二）在红色文化保护单位的建设控制地带内进行工程建设，破坏红色文化遗存历史风貌的。
任一情形 · 「违反本条例规定，有下列行为之一的，由文化和旅游主管部门、退役军人工作主管部门按照各自职责责令限期改正，造成严重后果的，处一万元以上十万元以下的罚款：」
-/
def check_da4d6a09815e_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_da4d6a09815e_42 (x1 x2 : Bool) :
    check_da4d6a09815e_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_da4d6a09815e_42]
example : (check_da4d6a09815e_42 false false, check_da4d6a09815e_42 false true, check_da4d6a09815e_42 true false) =
    (false, true, true) := by decide

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文
第四十七条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_da4d6a09815e_47 := reached 20210101
theorem rule_da4d6a09815e_47 (d : Nat) (h : check_da4d6a09815e_47 d) (later : Nat) (le : d ≤ later) :
    check_da4d6a09815e_47 later := reached_later h le
example : ¬ check_da4d6a09815e_47 20201231 ∧ check_da4d6a09815e_47 20210101 := by
  unfold check_da4d6a09815e_47 reached
  decide

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文
第五十四条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_74e2876335f4_54 := reached 20250301
theorem rule_74e2876335f4_54 (d : Nat) (h : check_74e2876335f4_54 d) (later : Nat) (le : d ≤ later) :
    check_74e2876335f4_54 later := reached_later h le
example : ¬ check_74e2876335f4_54 20250228 ∧ check_74e2876335f4_54 20250301 := by
  unfold check_74e2876335f4_54 reached
  decide

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文
第四十四条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_eee2441a15a0_44 := reached 20220101
theorem rule_eee2441a15a0_44 (d : Nat) (h : check_eee2441a15a0_44 d) (later : Nat) (le : d ≤ later) :
    check_eee2441a15a0_44 later := reached_later h le
example : ¬ check_eee2441a15a0_44 20211231 ∧ check_eee2441a15a0_44 20220101 := by
  unfold check_eee2441a15a0_44 reached
  decide

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文
第五十九条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_e10d17b81038_59 := reached 20240501
theorem rule_e10d17b81038_59 (d : Nat) (h : check_e10d17b81038_59 d) (later : Nat) (le : d ≤ later) :
    check_e10d17b81038_59 later := reached_later h le
example : ¬ check_e10d17b81038_59 20240430 ∧ check_e10d17b81038_59 20240501 := by
  unfold check_e10d17b81038_59 reached
  decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文
第二十八条　用人单位对患有职业病的劳动者，应当根据职业病诊断机构的意见安排治疗或者疗养，并定期组织复查；对不宜从事原有害作业的，应当在确诊之日起六十日内调离原有害作业岗位。
日数余量 · 「六十日内」
-/
def check_35c975c35eb8_28 := remaining .day 60
theorem rule_35c975c35eb8_28 (used : Nat) :
    (∃ r : Int, check_35c975c35eb8_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_35c975c35eb8_28 .day 59, check_35c975c35eb8_28 .day 60, check_35c975c35eb8_28 .day 61, check_35c975c35eb8_28 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文
第三十三条　卫生行政部门及其工作人员不得有下列行为：
（一）对建设项目中不符合国家标准的职业卫生防护设施的设计和施工，通过设计审查或者竣工验收；
（二）对建设项目应当依法进行职业卫生设计审查和竣工验收，而不予审查和验收；
（三）发现用人单位有违反本条例的行为，不依法处理。
禁止行为 · 「卫生行政部门及其工作人员不得有下列行为：」
-/
def check_35c975c35eb8_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_35c975c35eb8_33 (x1 x2 x3 : Bool) :
    check_35c975c35eb8_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_35c975c35eb8_33, and_assoc]
example : (check_35c975c35eb8_33 false false false, check_35c975c35eb8_33 false false true, check_35c975c35eb8_33 true false false) =
    (false, true, true) := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文
第三十四条　违反本条例第九条规定，作业场所不符合国家卫生标准的，责令限期治理；逾期不治理或者治理后仍不符合标准的，处以五千元以上五万元以下的罚款；情节严重的，责令停产整顿。
对有前款规定行为的用人单位的主管人员和其他责任人员应当追究行政责任的，卫生行政部门可以建议其所在单位或者主管部门给予行政处分。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_35c975c35eb8_34 := inBand 500000 5000000
theorem rule_35c975c35eb8_34 (fen : Nat) :
    check_35c975c35eb8_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_35c975c35eb8_34 499999, check_35c975c35eb8_34 500000, check_35c975c35eb8_34 5000000, check_35c975c35eb8_34 5000001) =
    (false, true, true, false) := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文
第三十五条　违反本条例第十条规定，建设项目的职业卫生防护设施未经卫生行政部门进行设计审查、竣工验收同意或者职业危害控制效果评价不合格，擅自施工或者投入使用的，责令其限期补办批准手续并对不符合国家卫生标准的建设项目进行治理，处以二千元以上二万元以下的罚款；逾期不办理手续或者不治理的，处以五千元以上五万元以下的罚款。
有关行政部门和用人单位违反本条例规定，对建设项目擅自决定施工或者投入生产和使用的，卫生行政部门对负有行政责任的主管人员和其他责任人员，可以建议其所在单位或者有关主管部门给予行政处分。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_35c975c35eb8_35 := inBand 200000 2000000
theorem rule_35c975c35eb8_35 (fen : Nat) :
    check_35c975c35eb8_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_35c975c35eb8_35 199999, check_35c975c35eb8_35 200000, check_35c975c35eb8_35 2000000, check_35c975c35eb8_35 2000001) =
    (false, true, true, false) := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文
第三十六条　违反本条例规定，有下列行为之一的，责令改正，处以三千元以上三万元以下的罚款：
（一）擅自拆除、停止使用职业卫生防护设施或者未向劳动者提供必要的劳动防护用品的；
（二）将有害作业转移给没有防护条件的单位和个人的；
（三）未制定职业卫生管理制度或者未建立职业卫生档案的；
（四）未告知劳动者职业危害真实情况或者未对劳动者进行职业卫生培训的；
（五）未对作业场所职业危害因素、卫生防护效果进行检测或者未将检测结果报告有关行政部门的；
（六）向卫生行政部门隐瞒职业卫生真实情况的。
任一情形 · 「违反本条例规定，有下列行为之一的，责令改正，处以三千元以上三万元以下的罚款：」
-/
def check_35c975c35eb8_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_35c975c35eb8_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_35c975c35eb8_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_35c975c35eb8_36, and_assoc]
example : (check_35c975c35eb8_36 false false false false false false, check_35c975c35eb8_36 false false false false false true, check_35c975c35eb8_36 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文
第三十七条　违反本条例规定，有下列行为之一的，责令改正，按每人次处以五百元以上五千元以下的罚款，每次处罚合并最高不得超过十万元：
（一）安排未经职业性健康检查的劳动者从事有害作业或者不组织其进行职业性健康检查的；
（二）安排有职业禁忌症的劳动者从事所禁忌作业的；
（三）不安排疑似职业病的劳动者作出明确诊断或者不按规定安排患有职业病的劳动者检查治疗的；
（四）发生急性职业危害事故或者不按规定时限报告职业病情况的。
任一情形 · 「违反本条例规定，有下列行为之一的，责令改正，按每人次处以五百元以上五千元以下的罚款，每次处罚合并最高不得超过十万元：」
-/
def check_35c975c35eb8_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_35c975c35eb8_37 (x1 x2 x3 x4 : Bool) :
    check_35c975c35eb8_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_35c975c35eb8_37, and_assoc]
example : (check_35c975c35eb8_37 false false false false, check_35c975c35eb8_37 false false false true, check_35c975c35eb8_37 true false false false) =
    (false, true, true) := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文
第三十八条　违反本条例规定，未经省级以上卫生行政部门认证，擅自从事职业卫生检测和职业性健康检查的，没收违法所得，处以二千元以上二万元以下的罚款。
从事职业卫生检测和职业性健康检查的机构，不执行检测技术规范和职业性健康检查规定或者弄虚作假的，给予警告，处以五百元以上五千元以下的罚款；情节严重的，处以三千元以上三万元以下的罚款，并取消职业卫生检测和职业性健康检查资格。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_35c975c35eb8_38 := inBand 200000 2000000
theorem rule_35c975c35eb8_38 (fen : Nat) :
    check_35c975c35eb8_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_35c975c35eb8_38 199999, check_35c975c35eb8_38 200000, check_35c975c35eb8_38 2000000, check_35c975c35eb8_38 2000001) =
    (false, true, true, false) := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文
第三十九条　用人单位无理阻挠卫生行政部门及其工作人员行使监督检查权，打击报复举报人员的，处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_35c975c35eb8_39 := inBand 100000 1000000
theorem rule_35c975c35eb8_39 (fen : Nat) :
    check_35c975c35eb8_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_35c975c35eb8_39 99999, check_35c975c35eb8_39 100000, check_35c975c35eb8_39 1000000, check_35c975c35eb8_39 1000001) =
    (false, true, true, false) := by decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文
第十五条　胶东调水运行管理单位进行工程抢修抢险，可以使用相邻土地或者设施进行作业，但应当及时告知该土地或者设施的所有权人或者使用权人；需要采伐林地上林木的，可以先行采伐，但应当在工程抢修抢险作业完成之日起三十日内，将采伐林木的情况报告当地县级以上人民政府林业主管部门；给他人造成损失的，应当依法予以补偿。
日数余量 · 「三十日内」
-/
def check_9575b7730ced_15 := remaining .day 30
theorem rule_9575b7730ced_15 (used : Nat) :
    (∃ r : Int, check_9575b7730ced_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9575b7730ced_15 .day 29, check_9575b7730ced_15 .day 30, check_9575b7730ced_15 .day 31, check_9575b7730ced_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文
第三十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，恢复原状或者采取补救措施；逾期不恢复原状或者未采取补救措施的，按照下列规定处罚：
（一）在调水工程管理范围内取土、开沟、挖洞、挖塘、建窑、建坟的，处一万元以上五万元以下的罚款；
（二）在地下输水管道、暗渠保护范围内修建危害胶东调水工程安全的建筑物、构筑物，或者在地下输水管道、暗渠中心线两侧各十五米的区域内种植深根植物的，处一千元以上五千元以下的罚款；
（三）移动、覆盖、涂改、损毁标志物或者破坏防护设施的，处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_9575b7730ced_35 := inBand 1000000 5000000
theorem rule_9575b7730ced_35 (fen : Nat) :
    check_9575b7730ced_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9575b7730ced_35 999999, check_9575b7730ced_35 1000000, check_9575b7730ced_35 5000000, check_9575b7730ced_35 5000001) =
    (false, true, true, false) := by decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文
第三十六条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，并按照下列规定处罚：
（一）在地下输水管道、暗渠保护范围内或者堤（坝）顶等工程设施上超限行驶机动车的，处一千元以上五千元以下的罚款；
（二）在工程管理范围内从事烧荒、放养牲畜等影响调水工程运行、危害工程安全活动的，处二百元以上一千元以下的罚款；
（三）在专用输电线路上搭接线路的，处五千元以上一万元以下的罚款；
（四）擅自从调水工程引水、提水或者从事其他破坏正常调水秩序活动的，处五百元以上一千元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，并按照下列规定处罚：」
-/
def check_9575b7730ced_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9575b7730ced_36 (x1 x2 x3 x4 : Bool) :
    check_9575b7730ced_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9575b7730ced_36, and_assoc]
example : (check_9575b7730ced_36 false false false false, check_9575b7730ced_36 false false false true, check_9575b7730ced_36 true false false false) =
    (false, true, true) := by decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文
第三十七条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并按照下列规定处罚：
（一）在调水工程管理范围内采石、采砂、爆破、打井、钻探的，处一万元以上五万元以下的罚款；
（二）在调水工程保护范围内从事影响调水工程运行和危害调水工程安全的采石、爆破、打井、钻探等活动的，处一万元以上三万元以下的罚款；
（三）在调水工程保护范围内建造或者设立生产、加工、储存、销售具有放射性或者易燃、易爆、剧毒等危险物品的场所、仓库的，处三万元以上五万元以下的罚款；
（四）侵占、损毁工程设施和监测、通信、照明、输变电等其他设施的，处一万元以上五万元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并按照下列规定处罚：」
-/
def check_9575b7730ced_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9575b7730ced_37 (x1 x2 x3 x4 : Bool) :
    check_9575b7730ced_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9575b7730ced_37, and_assoc]
example : (check_9575b7730ced_37 false false false false, check_9575b7730ced_37 false false false true, check_9575b7730ced_37 true false false false) =
    (false, true, true) := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文
第十一条　用药人购进药品，不得有下列行为：
（一）购进假药、劣药；
（二）从不具有相应药品生产、经营资格的企业购进药品；
（三）违法购进、使用其他医疗机构配制的制剂；
（四）法律、法规禁止的其他行为。
禁止行为 · 「用药人购进药品，不得有下列行为：」
-/
def check_e5fa8420741b_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e5fa8420741b_11 (x1 x2 x3 x4 : Bool) :
    check_e5fa8420741b_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e5fa8420741b_11, and_assoc]
example : (check_e5fa8420741b_11 false false false false, check_e5fa8420741b_11 false false false true, check_e5fa8420741b_11 true false false false) =
    (false, true, true) := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文
第十九条　用药人调配药品，不得有下列行为：
（一）擅自更改或者代用处方所列药品；
（二）未经处方医师更正或者重新签字，违反配伍禁忌或者超剂量调配药品；
（三）裸手直接接触片剂、胶囊和直接口服的中药饮片等无包装药品；
（四）法律、法规禁止的其他行为。
禁止行为 · 「用药人调配药品，不得有下列行为：」
-/
def check_e5fa8420741b_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e5fa8420741b_19 (x1 x2 x3 x4 : Bool) :
    check_e5fa8420741b_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e5fa8420741b_19, and_assoc]
example : (check_e5fa8420741b_19 false false false false, check_e5fa8420741b_19 false false false true, check_e5fa8420741b_19 true false false false) =
    (false, true, true) := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文
第二十二条　用药人应用药品，不得有下列行为：
（一）应用假药、劣药；
（二）应用明显超出治疗疾病所需种类和数量的药品；
（三）无正当理由未按照药品使用说明书应用药品；
（四）法律、法规禁止的其他行为。
禁止行为 · 「用药人应用药品，不得有下列行为：」
-/
def check_e5fa8420741b_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e5fa8420741b_22 (x1 x2 x3 x4 : Bool) :
    check_e5fa8420741b_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e5fa8420741b_22, and_assoc]
example : (check_e5fa8420741b_22 false false false false, check_e5fa8420741b_22 false false false true, check_e5fa8420741b_22 true false false false) =
    (false, true, true) := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文
第三十八条　违反本条例规定，用药人有下列行为之一的，由卫生健康部门责令改正，给予警告;情节严重的，处以二万元以上五万元以下的罚款，并对直接责任人员处以五千元以上二万元以下的罚款：
（一）开具处方或者下达医嘱未使用药品通用名称或者经批准的医疗机构制剂名称的；
（二）擅自更改或者代用处方所列药品的；
（三）未经处方医师更正或者重新签字，违反配伍禁忌或者超剂量调配药品的；
（四）应用明显超出治疗疾病所需种类和数量的药品的；
（五）无正当理由未按照药品使用说明书应用药品的。
任一情形 · 「违反本条例规定，用药人有下列行为之一的，由卫生健康部门责令改正，给予警告;情节严重的，处以二万元以上五万元以下的罚款，并对直接责任人员处以五千元以上二万元以下的罚款：」
-/
def check_e5fa8420741b_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e5fa8420741b_38 (x1 x2 x3 x4 x5 : Bool) :
    check_e5fa8420741b_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e5fa8420741b_38, and_assoc]
example : (check_e5fa8420741b_38 false false false false false, check_e5fa8420741b_38 false false false false true, check_e5fa8420741b_38 true false false false false) =
    (false, true, true) := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文
第四十一条　除本条例另有规定的情形外，用药人违反药品使用质量管理规范的，由药品监督管理、卫生健康部门按照各自职责责令限期改正，给予警告；逾期不改正的，处以五千元以上三万元以下的罚款；情节严重的，处以三万元以上十万元以下的罚款，对法定代表人、主要负责人、直接负责的主管人员和其他责任人员，没收违法行为发生期间自本单位所获收入，并处所获收入百分之十以上百分之五十以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_e5fa8420741b_41 := inBand 500000 3000000
theorem rule_e5fa8420741b_41 (fen : Nat) :
    check_e5fa8420741b_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e5fa8420741b_41 499999, check_e5fa8420741b_41 500000, check_e5fa8420741b_41 3000000, check_e5fa8420741b_41 3000001) =
    (false, true, true, false) := by decide

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文
第十二条　公民、法人或者其他组织向设区的市著作权行政管理部门申请作品登记备案的，设区的市著作权行政管理部门应当自收到申请之日起十日内完成审查并报省著作权行政管理部门；省著作权行政管理部门应当自收到申请之日起十五日内完成登记备案，并通过适当方式定期向社会公布。
公民、法人或者其他组织向著作权行政管理部门申请登记，应当缴纳登记费。登记费的缴纳标准及管理办法，国家已有规定的，按照其规定执行；国家未作规定的，由省财政、物价部门会同省著作权行政管理部门制定。
日数余量 · 「自收到申请之日起十日内」
-/
def check_db26ec271489_12 := remaining .day 10
theorem rule_db26ec271489_12 (used : Nat) :
    (∃ r : Int, check_db26ec271489_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db26ec271489_12 .day 9, check_db26ec271489_12 .day 10, check_db26ec271489_12 .day 11, check_db26ec271489_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文
第二十七条　申请调解著作权纠纷，必须符合下列条件：
（一）申请人是与著作权纠纷有直接利害关系的公民、法人或者其他组织；
（二）有明确的被申请人；
（三）有具体的请求事项和明确的事实根据；
（四）著作权合同中没有仲裁条款、纠纷发生后又没有达成仲裁协议的。
全部条件 · 「申请调解著作权纠纷，必须符合下列条件：」
-/
def check_db26ec271489_27 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_db26ec271489_27 (x1 x2 x3 x4 : Bool) :
    check_db26ec271489_27 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_db26ec271489_27, and_assoc]
example : (check_db26ec271489_27 true true true true, check_db26ec271489_27 true true true false, check_db26ec271489_27 false true true true) =
    (true, false, false) := by decide

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文
第三十四条　违反本条例第八条规定，出版或者复制单位未按照规定进行合同登记的，由著作权行政管理部门处以五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_db26ec271489_34 := inBand 50000 100000
theorem rule_db26ec271489_34 (fen : Nat) :
    check_db26ec271489_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_db26ec271489_34 49999, check_db26ec271489_34 50000, check_db26ec271489_34 100000, check_db26ec271489_34 100001) =
    (false, true, true, false) := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文
第十七条　实行法律、法规、规章实施情况报告制度。
法律、法规、规章实施满一年的，自期满之日起三十日内，负责实施的有关部门应当向本级人民政府书面报告下列情况：
（一）法律、法规、规章的学习宣传情况；
（二）相应配套措施和制度的制定情况；
（三）行政执法队伍的建设和培训情况；
（四）违法案件的查处情况；
（五）行政执法中存在的问题和改进的措施；
（六）对法律、法规、规章实施情况的意见和建议；
（七）其他需要报告的事项。
日数余量 · 「自期满之日起三十日内」
-/
def check_127d0f78f220_17 := remaining .day 30
theorem rule_127d0f78f220_17 (used : Nat) :
    (∃ r : Int, check_127d0f78f220_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_127d0f78f220_17 .day 29, check_127d0f78f220_17 .day 30, check_127d0f78f220_17 .day 31, check_127d0f78f220_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文
第二十九条　行政执法机关逾期未按照《行政执法监督意见书》自行纠正违法或者不当的行政执法行为的，由行政执法监督机关根据行政执法行为的性质、程度等情况，按照职责权限分别作出以下处理决定：
（一）责令限期履行；
（二）责令补正或者改正；
（三）撤销；
（四）确认违法或者无效。
依照前款规定作出处理决定的，由行政执法监督机关出具《行政执法监督决定书》。有关行政执法机关应当自收到决定书之日起三十日内向行政执法监督机关报告执行情况。
日数余量 · 「自收到决定书之日起三十日内」
-/
def check_127d0f78f220_29 := remaining .day 30
theorem rule_127d0f78f220_29 (used : Nat) :
    (∃ r : Int, check_127d0f78f220_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_127d0f78f220_29 .day 29, check_127d0f78f220_29 .day 30, check_127d0f78f220_29 .day 31, check_127d0f78f220_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文
第四十二条　本条例自2015年5月1日起施行。
施行日 · 「本条例自2015年5月1日起施行。」
-/
def check_127d0f78f220_42 := reached 20150501
theorem rule_127d0f78f220_42 (d : Nat) (h : check_127d0f78f220_42 d) (later : Nat) (le : d ≤ later) :
    check_127d0f78f220_42 later := reached_later h le
example : ¬ check_127d0f78f220_42 20150430 ∧ check_127d0f78f220_42 20150501 := by
  unfold check_127d0f78f220_42 reached
  decide

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文
第八条　有下列行为之一，且符合本条例第二条规定的，应当确认为见义勇为：
（一）同危害国家安全、公共安全或者扰乱公共秩序的违法犯罪行为作斗争的；
（二）同侵害国家、集体财产或者他人生命财产安全的违法犯罪行为作斗争的；
（三）在发生自然灾害或者事故灾难时，救人、抢险、救灾的；
（四）应当确认为见义勇为的其他行为。
任一情形 · 「有下列行为之一，且符合本条例第二条规定的，应当确认为见义勇为：」
-/
def check_0e08a8f891a9_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0e08a8f891a9_8 (x1 x2 x3 x4 : Bool) :
    check_0e08a8f891a9_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0e08a8f891a9_8, and_assoc]
example : (check_0e08a8f891a9_8 false false false false, check_0e08a8f891a9_8 false false false true, check_0e08a8f891a9_8 true false false false) =
    (false, true, true) := by decide

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文
第十一条　对事实清楚、证明材料齐全的确认申请、举荐，符合见义勇为条件的，见义勇为确认机构应当提出拟确认的意见。
对事实不清、证明材料不齐全的确认申请、举荐，见义勇为确认机构应当要求申请人、举荐人补齐证明材料；必要时，组织协调有关部门进行调查核实，收集证明材料，见义勇为受益人、见证人和有关单位应当积极配合，如实提供相关证明材料。
对情况复杂、争议较大的确认申请、举荐，见义勇为确认机构应当组织由有关机关、专家学者、人大代表、政协委员参加的评审委员会进行评审，对符合见义勇为条件的，作出拟确认的评审意见。
拟确认的意见和拟确认的评审意见应当自见义勇为确认机构收到申请、举荐之日起六十日内作出。
日数余量 · 「自见义勇为确认机构收到申请、举荐之日起六十日内」
-/
def check_0e08a8f891a9_11 := remaining .day 60
theorem rule_0e08a8f891a9_11 (used : Nat) :
    (∃ r : Int, check_0e08a8f891a9_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_0e08a8f891a9_11 .day 59, check_0e08a8f891a9_11 .day 60, check_0e08a8f891a9_11 .day 61, check_0e08a8f891a9_11 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文
第二十二条　生态环境影响报告书有下列情形之一的，审查小组应当出具不予通过的意见：
（一）依据现有知识水平和技术条件，对规划实施可能产生的不良生态环境影响的程度或者范围不能做出科学判断的；
（二）规划实施可能造成重大不良生态环境影响，并且无法提出切实可行的预防或者减轻对策和措施的。
任一情形 · 「生态环境影响报告书有下列情形之一的，审查小组应当出具不予通过的意见：」
-/
def check_93c4d81f64b3_22 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_93c4d81f64b3_22 (x1 x2 : Bool) :
    check_93c4d81f64b3_22 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_93c4d81f64b3_22]
example : (check_93c4d81f64b3_22 false false, check_93c4d81f64b3_22 false true, check_93c4d81f64b3_22 true false) =
    (false, true, true) := by decide

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文
第三十四条　规划审批机关有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分：
（一）对未按照规定编写生态环境影响篇章或者说明的规划草案，予以批准的；
（二）对未按照规定附送生态环境影响报告书的专项规划草案，予以批准的。
任一情形 · 「规划审批机关有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分：」
-/
def check_93c4d81f64b3_34 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_93c4d81f64b3_34 (x1 x2 : Bool) :
    check_93c4d81f64b3_34 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_93c4d81f64b3_34]
example : (check_93c4d81f64b3_34 false false, check_93c4d81f64b3_34 false true, check_93c4d81f64b3_34 true false) =
    (false, true, true) := by decide

/- 《山东省规范海洋渔业船舶捕捞规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec7d2d0b0662
原文
第三条　渔业港口应当建立海洋渔业船舶进出港登记制度，核验进港渔业船舶身份，检查出港渔业船舶安全设备以及船员配备等情况，不得为违法渔业船舶提供港口服务。法律、行政法规另有规定的，从其规定。
海洋渔业船舶进出渔业港口应当向县级以上人民政府渔业行政主管部门报告进出港时间、作业场所、航次计划、适航状态、船员配备、渔具以及渔获物等情况，并服从调度和监督管理；渔业行政主管部门应当将有关情况即时通报同级公安机关。
海洋渔业船舶应当选择经常作业地的一个渔业港口作为固定停靠港口，接受固定停靠港口所在地县级以上人民政府渔业行政主管部门的监督管理；除紧急避险情形外，应当在固定停靠港口停泊、装卸渔获物和补充渔需物资。渔业港口应当将固定停靠本港的海洋渔业船舶信息报当地县级以上人民政府渔业行政主管部门备案。
渔业港口违反本条第一款规定的，由县级以上人民政府渔业行政主管部门责令改正，处十万元以上五十万元以下的罚款。海洋渔业船舶违反本条第二款和第三款规定的，由县级以上人民政府渔业行政主管部门责令改正，处二万元以上十万元以下的罚款；情节严重的，并处暂扣或者吊销船长职务船员证书。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_a49f40e50ea7_3 := inBand 10000000 50000000
theorem rule_a49f40e50ea7_3 (fen : Nat) :
    check_a49f40e50ea7_3 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a49f40e50ea7_3 9999999, check_a49f40e50ea7_3 10000000, check_a49f40e50ea7_3 50000000, check_a49f40e50ea7_3 50000001) =
    (false, true, true, false) := by decide

/- 《山东省规范海洋渔业船舶捕捞规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec7d2d0b0662
原文
第四条　制造、更新改造海洋捕捞渔业船舶，应当取得渔业船网工具指标批准书。未取得渔业船网工具指标批准书，或者未按照渔业船网工具指标批准书核定的内容，委托制造海洋捕捞渔业船舶的，由县级以上人民政府渔业行政主管部门对委托人处十万元以上五十万元以下的罚款，并处没收相关设备和部件；违法更新改造海洋捕捞渔业船舶的，责令改正，对船舶所有人处五万元以上三十万元以下的罚款，情节严重的，并处没收船舶；对提供场地、设施或者实施制造、更新改造行为的单位或者个人，责令停止违法行为，没收违法所得，并处二十万元以上一百万元以下的罚款。
单位和个人维修无船名船号、无船舶证书、无船籍港的船舶或者为海洋捕捞渔业船舶加装铁丝网、栅栏、钢钎等设施的，由县级以上人民政府渔业行政主管部门责令停止违法行为，处五万元以上二十万元以下的罚款。
无船名船号、无船舶证书、无船籍港的船舶，由县级以上人民政府渔业、公安等部门予以没收。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_a49f40e50ea7_4 := inBand 10000000 50000000
theorem rule_a49f40e50ea7_4 (fen : Nat) :
    check_a49f40e50ea7_4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a49f40e50ea7_4 9999999, check_a49f40e50ea7_4 10000000, check_a49f40e50ea7_4 50000000, check_a49f40e50ea7_4 50000001) =
    (false, true, true, false) := by decide

/- 《山东省规范海洋渔业船舶捕捞规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec7d2d0b0662
原文
第五条　海洋渔业船舶应当按照规定制作安装船名、船籍港、船名牌和电子身份标签等标识，配备安全通信导航和船位监测终端设备，并保持设备性能完好、正常运行；远洋渔业船舶还应当按照规定及时准确报告船位信息。
海洋渔业船舶不得遮盖、涂改、伪造、拆卸、损毁、出借渔业船舶标识，不得擅自关闭、屏蔽、拆卸、出借、转让安全通信导航和船位监测终端设备，不得擅自更改船舶注册信息和航行作业信息。
禁止套用海洋渔业船舶船名船号、船舶证书从事渔业捕捞活动。
远洋渔业船舶违反本条规定的，由县级以上人民政府渔业行政主管部门责令改正，处二十万元以上一百万元以下的罚款，并处暂扣或者吊销船长职务船员证书。其他海洋渔业船舶违反本条规定的，由县级以上人民政府渔业行政主管部门责令限期改正，处五万元以上二十万元以下的罚款；情节严重的，并处责令停航整顿、暂扣或者吊销船长职务船员证书。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_a49f40e50ea7_5 := inBand 20000000 100000000
theorem rule_a49f40e50ea7_5 (fen : Nat) :
    check_a49f40e50ea7_5 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_a49f40e50ea7_5 19999999, check_a49f40e50ea7_5 20000000, check_a49f40e50ea7_5 100000000, check_a49f40e50ea7_5 100000001) =
    (false, true, true, false) := by decide

/- 《山东省规范海洋渔业船舶捕捞规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec7d2d0b0662
原文
第六条　在禁渔期内，任何单位和个人不得随船携带禁渔期禁止作业的网具；应禁渔的海洋渔业船舶应当在船籍港停泊，不得擅自转移停泊地点。
违反本条规定的，由县级以上人民政府渔业行政主管部门责令改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a49f40e50ea7_6 := inBand 1000000 5000000
theorem rule_a49f40e50ea7_6 (fen : Nat) :
    check_a49f40e50ea7_6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a49f40e50ea7_6 999999, check_a49f40e50ea7_6 1000000, check_a49f40e50ea7_6 5000000, check_a49f40e50ea7_6 5000001) =
    (false, true, true, false) := by decide

/- 《山东省规范海洋渔业船舶捕捞规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec7d2d0b0662
原文
第八条　海洋渔业船舶未经批准进入他国管辖海域进行捕捞的，由县级以上人民政府渔业行政主管部门和有关机构按照法定职责，暂扣或者吊销船长职务船员证书、吊销捕捞许可证，没收渔获物和渔具，并处二十万元以上一百万元以下的罚款；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款；情节严重的，并处没收渔业船舶；构成犯罪的，依法追究刑事责任。
有关部门和机构应当及时将违法渔业船舶处理情况通报外事部门。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_a49f40e50ea7_8 := inBand 20000000 100000000
theorem rule_a49f40e50ea7_8 (fen : Nat) :
    check_a49f40e50ea7_8 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_a49f40e50ea7_8 19999999, check_a49f40e50ea7_8 20000000, check_a49f40e50ea7_8 100000000, check_a49f40e50ea7_8 100000001) =
    (false, true, true, false) := by decide

/- 《山东省规范海洋渔业船舶捕捞规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec7d2d0b0662
原文
第九条　中介机构为无船名船号、无船舶证书、无船籍港的船舶提供中介服务或者介绍未取得船员证书的人员上船工作的，由县级以上人民政府人力资源社会保障部门责令改正；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，吊销相关许可证件。
对未取得船员证书上船工作的人员，由县级以上人民政府渔业行政主管部门责令改正，处二千元以上一万元以下的罚款；对招用未取得船员证书人员上船工作的船舶所有人，由县级以上人民政府渔业行政主管部门责令改正，处二万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a49f40e50ea7_9 := inBand 1000000 5000000
theorem rule_a49f40e50ea7_9 (fen : Nat) :
    check_a49f40e50ea7_9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a49f40e50ea7_9 999999, check_a49f40e50ea7_9 1000000, check_a49f40e50ea7_9 5000000, check_a49f40e50ea7_9 5000001) =
    (false, true, true, false) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文
第十四条　使用计量器具不得有下列行为：
（一）加装作弊装置或者利用计量器具作弊；
（二）破坏计量器具准确度；
（三）私自开启检定封印、破坏检定封缄或者防作弊装置；
（四）伪造计量器具检定合格证明；
（五）使用未经检定、校准以及检定不合格或者超过检定周期的计量器具。
禁止行为 · 「使用计量器具不得有下列行为：」
-/
def check_aa7b921a7565_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_aa7b921a7565_14 (x1 x2 x3 x4 x5 : Bool) :
    check_aa7b921a7565_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_aa7b921a7565_14, and_assoc]
example : (check_aa7b921a7565_14 false false false false false, check_aa7b921a7565_14 false false false false true, check_aa7b921a7565_14 true false false false false) =
    (false, true, true) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文
第二十九条　因实施计量监督检查或者查处计量违法行为需要抽取检验样品的，应当按照国家和省规定的标准确定抽样数量，并填写抽样单。所需检验样品由被检查者无偿提供。
除已合理损耗或者有关部门依法决定没收的产品外，检查者应当在检验结束并在被检查者无异议后十个工作日内返还检验样品。因检查者或者检验者的过错，对检验样品造成不应有的损坏或者丢失而不能返还的，责任单位应当进行相应赔偿。
工作日数余量 · 「十个工作日内」
-/
def check_aa7b921a7565_29 := remaining .workday 10
theorem rule_aa7b921a7565_29 (used : Nat) :
    (∃ r : Int, check_aa7b921a7565_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_aa7b921a7565_29 .workday 9, check_aa7b921a7565_29 .workday 10, check_aa7b921a7565_29 .workday 11, check_aa7b921a7565_29 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文
第三十一条　任何单位和个人都有权向市场监督管理部门举报计量违法行为。市场监督管理部门应当在接到举报之日起三个工作日内决定是否受理；不予受理的，应当向举报人书面说明情况。
工作日数余量 · 「三个工作日内」
-/
def check_aa7b921a7565_31 := remaining .workday 3
theorem rule_aa7b921a7565_31 (used : Nat) :
    (∃ r : Int, check_aa7b921a7565_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_aa7b921a7565_31 .workday 2, check_aa7b921a7565_31 .workday 3, check_aa7b921a7565_31 .workday 4, check_aa7b921a7565_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文
第三十三条　制造、修理、销售的计量器具，其计量性能不符合本条例规定的，由县级以上市场监督管理部门责令限期改正，情节严重的，没收违法制造、修理、销售的计量器具或者违法所得，并处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_aa7b921a7565_33 := inBand 300000 1000000
theorem rule_aa7b921a7565_33 (fen : Nat) :
    check_aa7b921a7565_33 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_aa7b921a7565_33 299999, check_aa7b921a7565_33 300000, check_aa7b921a7565_33 1000000, check_aa7b921a7565_33 1000001) =
    (false, true, true, false) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文
第三十四条　制造、修理、安装、改装计量器具过程中为计量器具增加作弊装置或者功能的，由县级以上市场监督管理部门责令改正，没收违法制造、修理、安装、改装的计量器具和违法所得，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_aa7b921a7565_34 := inBand 50000 200000
theorem rule_aa7b921a7565_34 (fen : Nat) :
    check_aa7b921a7565_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_aa7b921a7565_34 49999, check_aa7b921a7565_34 50000, check_aa7b921a7565_34 200000, check_aa7b921a7565_34 200001) =
    (false, true, true, false) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文
第三十五条　使用计量器具过程中为计量器具增加作弊装置或者功能的，由县级以上市场监督管理部门没收计量器具和违法所得，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_aa7b921a7565_35 := inBand 50000 200000
theorem rule_aa7b921a7565_35 (fen : Nat) :
    check_aa7b921a7565_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_aa7b921a7565_35 49999, check_aa7b921a7565_35 50000, check_aa7b921a7565_35 200000, check_aa7b921a7565_35 200001) =
    (false, true, true, false) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文
第三十六条　私自开启计量器具检定封印、破坏检定封缄或者防作弊装置的，由县级以上市场监督管理部门责令改正，可并处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_aa7b921a7565_36 := inBand 50000 300000
theorem rule_aa7b921a7565_36 (fen : Nat) :
    check_aa7b921a7565_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_aa7b921a7565_36 49999, check_aa7b921a7565_36 50000, check_aa7b921a7565_36 300000, check_aa7b921a7565_36 300001) =
    (false, true, true, false) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文
第三十七条　商品交易市场主办者未按规定设置便于公众校验的计量器具，或者经营者配备和使用的计量器具不符合国家规定要求的，由县级以上市场监督管理部门给予警告，责令限期改正；逾期仍未改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_aa7b921a7565_37 := inBand 100000 300000
theorem rule_aa7b921a7565_37 (fen : Nat) :
    check_aa7b921a7565_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_aa7b921a7565_37 99999, check_aa7b921a7565_37 100000, check_aa7b921a7565_37 300000, check_aa7b921a7565_37 300001) =
    (false, true, true, false) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文
第三十八条　有下列情形之一的，由县级以上市场监督管理部门给予警告，责令改正，没收违法所得，可并处一千元以上二万元以下罚款；情节严重的，吊销其相应的资格证：
（一）商品或者服务计量的结算量值与实际量值的计量偏差超出国家或者本省规定的；
（二）生产的定量包装商品其净含量偏差不符合国家有关规定的；
（三）供水、供电、供气和供热的经营者未按照计量器具显示的实际量值结算，或者违法转嫁户外管线或者其他设施所造成的损耗的；
（四）农副产品收购者和农业生产资料销售者利用计量器具压低等级或者伪造数据的；
（五）伪造计量器具检定合格证明的。
罚款区间 · 「一千元以上二万元以下罚款」
-/
def check_aa7b921a7565_38 := inBand 100000 2000000
theorem rule_aa7b921a7565_38 (fen : Nat) :
    check_aa7b921a7565_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_aa7b921a7565_38 99999, check_aa7b921a7565_38 100000, check_aa7b921a7565_38 2000000, check_aa7b921a7565_38 2000001) =
    (false, true, true, false) := by decide

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文
第十一条　县级以上人民政府财政部门实施财政监督，可以行使下列职权：
（一）调取、查阅、复制被监督主体预算编制、执行和决算资料、会计凭证和账簿、财务会计报告、审计报告、开立账户、电子信息管理系统以及其他有关资料；
（二）核查被监督主体的现金、有价证券、存货、固定资产等，核实生产经营、业务活动和会计核算等情况；
（三）经县级以上人民政府财政部门负责人批准，向有关单位和个人调查取证；
（四）经县级以上人民政府财政部门负责人批准，向金融机构查询被调查、检查单位的存款；
（五）在有关证据可能灭失或者以后难以取得的情况下，经县级以上人民政府财政部门负责人批准，可以先行登记保存，并在七日内及时作出处理决定；
（六）对正在进行的财政违法行为，应当责令停止；拒不执行的，可以暂停被监督主体财政拨款或者停止拨付与财政违法行为直接有关的款项；已经拨付的，责令其暂停使用。
日数余量 · 「七日内」
-/
def check_cd437c1825a7_11 := remaining .day 7
theorem rule_cd437c1825a7_11 (used : Nat) :
    (∃ r : Int, check_cd437c1825a7_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cd437c1825a7_11 .day 6, check_cd437c1825a7_11 .day 7, check_cd437c1825a7_11 .day 8, check_cd437c1825a7_11 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文
第二十条　县级以上人民政府财政部门在监督检查工作结束后，应当按照下列规定作出处理：
（一）对没有财政违法行为的被监督主体作出监督检查结论；
（二）对有财政违法行为的被监督主体作出处理、处罚决定；
（三）对不属于职权范围的事项依法移送有关机关。
受移送机关应当自收到移送通知书之日起三十日内，将受理情况或者处理意见书面告知移送的财政部门。法律、法规另有规定的除外。
县级以上人民政府财政部门依法作出的监督检查结论、处理和处罚决定，应当按照法定期限送达被监督主体，并依法跟踪监督处理、处罚决定的执行情况。
日数余量 · 「自收到移送通知书之日起三十日内」
-/
def check_cd437c1825a7_20 := remaining .day 30
theorem rule_cd437c1825a7_20 (used : Nat) :
    (∃ r : Int, check_cd437c1825a7_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cd437c1825a7_20 .day 29, check_cd437c1825a7_20 .day 30, check_cd437c1825a7_20 .day 31, check_cd437c1825a7_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文
第二十三条　有下列情形之一的，被监督主体有权拒绝县级以上人民政府财政部门的监督检查：
（一）未按照规定下达监督检查通知书的；
（二）未出示行政执法证件的；
（三）超越监督检查职权的；
（四）有违反监督检查规定的其他行为的。
任一情形 · 「有下列情形之一的，被监督主体有权拒绝县级以上人民政府财政部门的监督检查：」
-/
def check_cd437c1825a7_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cd437c1825a7_23 (x1 x2 x3 x4 : Bool) :
    check_cd437c1825a7_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cd437c1825a7_23, and_assoc]
example : (check_cd437c1825a7_23 false false false false, check_cd437c1825a7_23 false false false true, check_cd437c1825a7_23 true false false false) =
    (false, true, true) := by decide

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文
第二十九条　违反本条例规定，拒绝、阻碍监督检查或者拒不提供监督检查有关资料的，由县级以上人民政府财政部门责令限期改正，对单位可以处三千元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员可以处二千元以上二万元以下的罚款；属于国家工作人员的，依法给予处分；构成违反治安管理行为的，按照《中华人民共和国治安管理处罚法》的有关规定执行；构成犯罪的，依法追究刑事责任。
会计人员有前款行为，情节严重的，由县级以上人民政府财政部门吊销会计从业资格证书。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def check_cd437c1825a7_29 := inBand 300000 5000000
theorem rule_cd437c1825a7_29 (fen : Nat) :
    check_cd437c1825a7_29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_cd437c1825a7_29 299999, check_cd437c1825a7_29 300000, check_cd437c1825a7_29 5000000, check_cd437c1825a7_29 5000001) =
    (false, true, true, false) := by decide

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文
第六十二条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_264d51e8f2ad_62 := reached 20250901
theorem rule_264d51e8f2ad_62 (d : Nat) (h : check_264d51e8f2ad_62 d) (later : Nat) (le : d ≤ later) :
    check_264d51e8f2ad_62 later := reached_later h le
example : ¬ check_264d51e8f2ad_62 20250831 ∧ check_264d51e8f2ad_62 20250901 := by
  unfold check_264d51e8f2ad_62 reached
  decide

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文
第四十三条　违反本条例规定，在通信基础设施建设过程中有下列行为之一的，由通信主管部门或者其委托的部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款：
（一）阻挠建设单位进出建设场所的；
（二）破坏或者封堵施工现场、道路，故意中断施工电源、水源的；
（三）擅自移动施工现场的通信设备、线路、配套设施及相关器材的。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_4df7a8190f50_43 := inBand 100000 1000000
theorem rule_4df7a8190f50_43 (fen : Nat) :
    check_4df7a8190f50_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4df7a8190f50_43 99999, check_4df7a8190f50_43 100000, check_4df7a8190f50_43 1000000, check_4df7a8190f50_43 1000001) =
    (false, true, true, false) := by decide

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文
第四十五条　违反本条例规定，在通信基础设施安全保护区内有下列行为之一的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，对个人处五千元以上二万元以下的罚款，对单位处二万元以上十万元以下的罚款：
（一）擅自采砂、采石、取土、钻探、挖沟、钻井的；
（二）修建化粪池、沼气池，堆放垃圾，倾倒含酸、碱、盐等腐蚀性的废液、废渣等的；
（三）违法建设建筑物、构筑物或者敷设管道、线路的；
（四）烧荒、烧窑、堆放易燃易爆物品的。
违反本条例规定，在海底光缆保护区内采砂、钻探、打桩、抛锚、拖锚、底拖捕捞或者进行其他可能危及海底光缆安全作业的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，对个人处一万元以上五万元以下的罚款，对单位处五万元以上二十万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_4df7a8190f50_45 := inBand 500000 2000000
theorem rule_4df7a8190f50_45 (fen : Nat) :
    check_4df7a8190f50_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_4df7a8190f50_45 499999, check_4df7a8190f50_45 500000, check_4df7a8190f50_45 2000000, check_4df7a8190f50_45 2000001) =
    (false, true, true, false) := by decide

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文
第四十六条　违反本条例规定，有下列行为之一的，由通信主管部门或者其委托的部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款：
（一）擅自切断或者中断通信基础设施的电源线、电源的；
（二）擅自接入通信基础设施的供电系统取电的；
（三）涂改、移动、拆除、遮挡或者损毁通信基础设施警示标识的；
（四）阻挠、妨碍电信业务经营者对通信基础设施进行维护或者维修的。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_4df7a8190f50_46 := inBand 100000 1000000
theorem rule_4df7a8190f50_46 (fen : Nat) :
    check_4df7a8190f50_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_4df7a8190f50_46 99999, check_4df7a8190f50_46 100000, check_4df7a8190f50_46 1000000, check_4df7a8190f50_46 1000001) =
    (false, true, true, false) := by decide

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文
第四十九条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_4df7a8190f50_49 := reached 20210101
theorem rule_4df7a8190f50_49 (d : Nat) (h : check_4df7a8190f50_49 d) (later : Nat) (le : d ≤ later) :
    check_4df7a8190f50_49 later := reached_later h le
example : ¬ check_4df7a8190f50_49 20201231 ∧ check_4df7a8190f50_49 20210101 := by
  unfold check_4df7a8190f50_49 reached
  decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文
第十七条　班车、包车和旅游客运经营者不得有下列行为：
（一）无正当理由拒载旅客；
（二）超定员载客；
（三）中途将旅客交给他人运输或者甩客；
（四）不执行政府指导价、政府定价；
（五）其他侵害旅客合法权益的行为。
禁止行为 · 「班车、包车和旅游客运经营者不得有下列行为：」
-/
def check_9086c9792e3b_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9086c9792e3b_17 (x1 x2 x3 x4 x5 : Bool) :
    check_9086c9792e3b_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9086c9792e3b_17, and_assoc]
example : (check_9086c9792e3b_17 false false false false false, check_9086c9792e3b_17 false false false false true, check_9086c9792e3b_17 true false false false false) =
    (false, true, true) := by decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文
第六十一条　违反本条例规定，未经许可擅自从事城市公共汽（电）车客运经营的，由设区的市或者县（市、区）人民政府交通运输主管部门责令停止违法行为，处一万元以上五万元以下罚款；有违法所得的，没收违法所得。
违反本条例规定，未经许可擅自从事出租汽车客运经营的，由县级以上人民政府交通运输主管部门责令停止违法行为，处五千元以上三万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9086c9792e3b_61 := inBand 1000000 5000000
theorem rule_9086c9792e3b_61 (fen : Nat) :
    check_9086c9792e3b_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9086c9792e3b_61 999999, check_9086c9792e3b_61 1000000, check_9086c9792e3b_61 5000000, check_9086c9792e3b_61 5000001) =
    (false, true, true, false) := by decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文
第六十二条　违反本条例规定，出租汽车客运经营者使用无车辆营运证的车辆从事出租汽车客运经营的，由县级以上人民政府交通运输主管部门责令改正，处三千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9086c9792e3b_62 := inBand 300000 1000000
theorem rule_9086c9792e3b_62 (fen : Nat) :
    check_9086c9792e3b_62 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9086c9792e3b_62 299999, check_9086c9792e3b_62 300000, check_9086c9792e3b_62 1000000, check_9086c9792e3b_62 1000001) =
    (false, true, true, false) := by decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文
第六十三条　违反本条例规定，有下列行为之一的，由县级以上人民政府交通运输主管部门责令改正，处三千元以上一万元以下罚款；有违法所得的，没收违法所得：
（一）客运经营企业实行挂靠经营的；
（二）聘用无相应从业资格证件的人员从事道路运输经营或者道路运输相关业务的；
（三）机动车驾驶员培训单位采取不正当手段开展培训活动或者允许非本单位的教练车辆以其名义进行机动车驾驶员培训活动的；
（四）道路客运站经营者在禁止发车的时间安排发车的；
（五）一、二级道路客运站不实行封闭发车或者未按照规定配备并使用行包安全检查设备和视频监控设备的。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9086c9792e3b_63 := inBand 300000 1000000
theorem rule_9086c9792e3b_63 (fen : Nat) :
    check_9086c9792e3b_63 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9086c9792e3b_63 299999, check_9086c9792e3b_63 300000, check_9086c9792e3b_63 1000000, check_9086c9792e3b_63 1000001) =
    (false, true, true, false) := by decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文
第六十四条　违反本条例规定，有下列行为之一的，由县级以上人民政府交通运输主管部门责令改正，处二千元以上五千元以下罚款;有违法所得的，没收违法所得：
（一）机动车维修经营者在人员密集区域内从事危险货物运输车辆维修的；
（二）客运班车、包车、旅游客车、出租汽车、危险货物运输车辆未按照规定安装、使用卫星定位车载终端的；
（三）道路客运车辆未按照规定随车配备两名以上驾驶员的；
（四）城市公共汽（电）车客运经营者未按照规定设置安全警示标识和安全应急装置的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府交通运输主管部门责令改正，处二千元以上五千元以下罚款;有违法所得的，没收违法所得：」
-/
def check_9086c9792e3b_64 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9086c9792e3b_64 (x1 x2 x3 x4 : Bool) :
    check_9086c9792e3b_64 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9086c9792e3b_64, and_assoc]
example : (check_9086c9792e3b_64 false false false false, check_9086c9792e3b_64 false false false true, check_9086c9792e3b_64 true false false false) =
    (false, true, true) := by decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文
第六十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府交通运输主管部门责令改正，处一千元以上三千元以下罚款，有违法所得的，没收违法所得：
（一）包车客运、非定线旅游客运经营者不使用或者使用无效包车客运标志牌、包车票、包车合同，或者招揽包车合同外的旅客乘车的；
（二）班车、包车和旅游客运经营者无正当理由拒载旅客的；
（三）机动车维修经营者未按照规定建立配件登记档案和重要配件入库制度的；
（四）机动车驾驶员培训单位未按照规定使用教练车标识、未安装和使用计时培训系统、未在规定的教学场地内培训或者未按照国家有关规定对教练车进行定期维护和检测的；
（五）机动车驾驶培训教练员未按照备案的经营类别规范施教，或者未如实填写教学日志和培训记录，或者擅自减少学时和培训内容的；
（六）道路运输车辆逾期未参加年度审验的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府交通运输主管部门责令改正，处一千元以上三千元以下罚款，有违法所得的，没收违法所得：」
-/
def check_9086c9792e3b_65 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9086c9792e3b_65 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9086c9792e3b_65 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9086c9792e3b_65, and_assoc]
example : (check_9086c9792e3b_65 false false false false false false, check_9086c9792e3b_65 false false false false false true, check_9086c9792e3b_65 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文
第十五条　遗体捐献接受单位（以下简称接受单位）应当具备下列条件：
（一）有开展医学科研、教学业务能力的高中等医学院校、医学科研单位以及医疗、预防机构；
（二）有从事遗体接受工作的机构和人员；
（三）有与开展遗体接受工作相适应的设备、场地。
全部条件 · 「遗体捐献接受单位（以下简称接受单位）应当具备下列条件：」
-/
def check_f5adfa62d31a_15 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_f5adfa62d31a_15 (x1 x2 x3 : Bool) :
    check_f5adfa62d31a_15 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_f5adfa62d31a_15, and_assoc]
example : (check_f5adfa62d31a_15 true true true, check_f5adfa62d31a_15 true true false, check_f5adfa62d31a_15 false true true) =
    (true, false, false) := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文
第二十条　接受单位接受遗体后，应当于三日内书面通知原登记机构，由登记机构授予捐献人荣誉证书。
接受单位利用捐献的遗体，应当严格遵照捐献人的意愿，用于医学教育、科研和临床。利用完毕的遗体，应当由接受单位整仪后负责送殡葬单位火化，并承担遗体的运输费、火化费等相关费用。
日数余量 · 「三日内」
-/
def check_f5adfa62d31a_20 := remaining .day 3
theorem rule_f5adfa62d31a_20 (used : Nat) :
    (∃ r : Int, check_f5adfa62d31a_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f5adfa62d31a_20 .day 2, check_f5adfa62d31a_20 .day 3, check_f5adfa62d31a_20 .day 4, check_f5adfa62d31a_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文
第二十五条　接受单位应当建立专门档案，完整记录遗体的利用情况，并报县级以上卫生行政部门和红十字会备案。
捐献人的近亲属或者捐献执行人有权向登记机构查询遗体的利用情况，接受查询的单位应当在七日内予以书面答复。
日数余量 · 「七日内」
-/
def check_f5adfa62d31a_25 := remaining .day 7
theorem rule_f5adfa62d31a_25 (used : Nat) :
    (∃ r : Int, check_f5adfa62d31a_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f5adfa62d31a_25 .day 6, check_f5adfa62d31a_25 .day 7, check_f5adfa62d31a_25 .day 8, check_f5adfa62d31a_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文
第二十八条　违反本条例规定，未经省卫生行政部门审核批准接受遗体的，由县级以上卫生行政部门责令其停止违法行为，可以处以一千元以上一万元以下的罚款；有违法所得的，没收违法所得。
违反本条例规定，组织库未按照规定参加定期检查的，取消其组织库；该组织库继续存放捐献的遗体组织的，依照前款规定给予行政处罚。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_f5adfa62d31a_28 := inBand 100000 1000000
theorem rule_f5adfa62d31a_28 (fen : Nat) :
    check_f5adfa62d31a_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_f5adfa62d31a_28 99999, check_f5adfa62d31a_28 100000, check_f5adfa62d31a_28 1000000, check_f5adfa62d31a_28 1000001) =
    (false, true, true, false) := by decide

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文
第六十条　违反本条例规定，有下列行为之一的，由公安机关责令改正，对单位处一万元以上五万元以下的罚款，对个人处五百元以上二千元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）向铁路电气化设施、设备抛掷物品的；
（二）在铁路电气化线路导线两侧各五百米范围内升放风筝、气球、孔明灯等低空飘浮物体的；
（三）攀爬铁路供电杆塔、支柱，或者在杆塔、支柱上架设其他设施、设备的；
（四）在铁路供电杆塔、支柱、拉线周围二十米范围内取土、打桩、钻探或者倾倒有害化学物品的；
（五）利用铁路供电杆塔、拉线作起重牵引地锚的；
（六）在铁路供电杆塔、拉线上栓牲畜、悬挂物品，或者拆卸杆塔、拉线上器材的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_643007594580_60 := inBand 1000000 5000000
theorem rule_643007594580_60 (fen : Nat) :
    check_643007594580_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_643007594580_60 999999, check_643007594580_60 1000000, check_643007594580_60 5000000, check_643007594580_60 5000001) =
    (false, true, true, false) := by decide

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文
第六十二条　违反本条例规定，有下列行为之一的，由公安机关责令改正，处五百元以上二千元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）击打列车或者其他铁路行车设施、设备的；
（二）翻越或者破坏封闭设施进入铁路线路的；
（三）在铁路线路上行走、坐卧或者在未设道口、人行过道的铁路线路上通过的；
（四）翻越站台或者违反铁路安全管理规定在站台上滞留的；
（五）强行通过检票闸门或者干扰列车车门开关的；
（六）擅自进入铁路设备运行、行车调度等场所和列车司机室、机械室等区域的；
（七）在禁止吸烟的列车、列车禁烟区域内吸烟，或者使用能够产生烟雾的香烟替代品以及其他物品的。
强占其他旅客座位、铺位或者殴打、谩骂、侮辱旅客、车站和列车工作人员，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_643007594580_62 := inBand 50000 200000
theorem rule_643007594580_62 (fen : Nat) :
    check_643007594580_62 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_643007594580_62 49999, check_643007594580_62 50000, check_643007594580_62 200000, check_643007594580_62 200001) =
    (false, true, true, false) := by decide

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文
第六十六条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_643007594580_66 := reached 20210501
theorem rule_643007594580_66 (d : Nat) (h : check_643007594580_66 d) (later : Nat) (le : d ≤ later) :
    check_643007594580_66 later := reached_later h le
example : ¬ check_643007594580_66 20210430 ∧ check_643007594580_66 20210501 := by
  unfold check_643007594580_66 reached
  decide

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文
第四十八条　违反本条例规定，使用非专用食物投喂海鸟、海豹等野生动物的，由长岛试验区管理机构责令改正，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_14f0b1457cd0_48 := inBand 20000 200000
theorem rule_14f0b1457cd0_48 (fen : Nat) :
    check_14f0b1457cd0_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_14f0b1457cd0_48 19999, check_14f0b1457cd0_48 20000, check_14f0b1457cd0_48 200000, check_14f0b1457cd0_48 200001) =
    (false, true, true, false) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文
第六十二条　县级以上人民政府地震工作主管部门以及其他依照本条例规定行使监督管理职权的部门，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
(一)不依法作出行政许可或者办理批准文件的；
(二)发现违法行为或者接到对违法行为的举报不予查处的；
(三)超出建设项目抗震设防要求确定权限，擅自确定或者随意降低抗震设防要求的；
(四)向社会散布地震预测、预报意见的；
(五)其他违反本条例的行为。
任一情形 · 「县级以上人民政府地震工作主管部门以及其他依照本条例规定行使监督管理职权的部门，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_b9015641e74c_62 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b9015641e74c_62 (x1 x2 x3 x4 x5 : Bool) :
    check_b9015641e74c_62 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b9015641e74c_62, and_assoc]
example : (check_b9015641e74c_62 false false false false false, check_b9015641e74c_62 false false false false true, check_b9015641e74c_62 true false false false false) =
    (false, true, true) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文
第六十四条　违反本条例，建设工程未依法进行地震安全性评价，或者未按照经审定的地震安全性评价报告所确定的抗震设防要求进行抗震设防的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，处三万元以上三十万元以下的罚款。
违反本条例，建设工程未按照县级以上人民政府地震工作主管部门依据地震小区划结果或者地震动参数区划图确定的抗震设防要求进行抗震设防的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「三万元以上三十万元以下的罚款」
-/
def check_b9015641e74c_64 := inBand 3000000 30000000
theorem rule_b9015641e74c_64 (fen : Nat) :
    check_b9015641e74c_64 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_b9015641e74c_64 2999999, check_b9015641e74c_64 3000000, check_b9015641e74c_64 30000000, check_b9015641e74c_64 30000001) =
    (false, true, true, false) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文
第六十五条　违反本条例，地震安全性评价单位有下列行为之一的，由省人民政府地震工作主管部门责令限期改正，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，依据有关规定吊销资质证书：
（一）超越资质许可的范围从事地震安全性评价活动的；
（二）以其他地震安全性评价单位的名义从事地震安全性评价活动的；
（三）允许其他地震安全性评价单位以本单位的名义从事地震安全性评价活动的；
（四）未按照规定将地震安全性评价报告提交评审或者评审未通过直接提交建设单位的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b9015641e74c_65 := inBand 1000000 5000000
theorem rule_b9015641e74c_65 (fen : Nat) :
    check_b9015641e74c_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b9015641e74c_65 999999, check_b9015641e74c_65 1000000, check_b9015641e74c_65 5000000, check_b9015641e74c_65 5000001) =
    (false, true, true, false) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文
第六十六条　违反本条例，未取得地震安全性评价资质的单位擅自从事地震安全性评价活动的，由县级以上人民政府地震工作主管部门责令停止违法行为，没收违法所得，并处一万元以上五万元以下的罚款。
违反本条例，省外地震安全性评价单位来本省从事地震安全性评价活动未办理登记备案手续的，由县级以上人民政府地震工作主管部门责令改正；逾期不改正的，处三千元以上三万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b9015641e74c_66 := inBand 1000000 5000000
theorem rule_b9015641e74c_66 (fen : Nat) :
    check_b9015641e74c_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b9015641e74c_66 999999, check_b9015641e74c_66 1000000, check_b9015641e74c_66 5000000, check_b9015641e74c_66 5000001) =
    (false, true, true, false) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文
第六十七条　违反本条例，未经注册的地震安全性评价人员以注册执业人员的名义从事地震安全性评价活动的，由省人民政府地震工作主管部门责令停止违法行为，没收违法所得，并处二千元以上二万元以下的罚款。
违反本条例，伪造、出租、转让、出卖注册执业证书或者注册执业专用章的，由省人民政府地震工作主管部门责令停止违法行为，没收违法所得，并处五千元以上五万元以下的罚款；情节严重的，责令停止执业或者吊销注册执业资格。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_b9015641e74c_67 := inBand 200000 2000000
theorem rule_b9015641e74c_67 (fen : Nat) :
    check_b9015641e74c_67 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b9015641e74c_67 199999, check_b9015641e74c_67 200000, check_b9015641e74c_67 2000000, check_b9015641e74c_67 2000001) =
    (false, true, true, false) := by decide

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文
第二十五条　任何单位或者个人不得实施下列扰乱院前医疗急救秩序的行为：
（一）冒用院前医疗急救机构名义或者“120”名称、标志从事院前医疗急救相关活动；
（二）恶意拨打“120”急救呼叫号码；
（三）阻碍执行急救任务的救护车通行；
（四）侮辱、诽谤、伤害院前医疗急救人员、调度人员，或者非法限制其人身自由、威胁其人身安全；
（五）其他扰乱院前医疗急救秩序的行为。
违反本条第一款第一项规定的，由卫生健康主管部门会同公安机关交通管理部门依照各自职责予以查处，没收违法所得，并处一万元以上五万元以下的罚款。
违反本条第一款第二项至第五项规定，构成违反治安管理行为的，依法给予治安管理处罚；造成他人损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_3e6fad004101_25 := inBand 1000000 5000000
theorem rule_3e6fad004101_25 (fen : Nat) :
    check_3e6fad004101_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3e6fad004101_25 999999, check_3e6fad004101_25 1000000, check_3e6fad004101_25 5000000, check_3e6fad004101_25 5000001) =
    (false, true, true, false) := by decide

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文
第二十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_3e6fad004101_28 := reached 20250101
theorem rule_3e6fad004101_28 (d : Nat) (h : check_3e6fad004101_28 d) (later : Nat) (le : d ≤ later) :
    check_3e6fad004101_28 later := reached_later h le
example : ¬ check_3e6fad004101_28 20241231 ∧ check_3e6fad004101_28 20250101 := by
  unfold check_3e6fad004101_28 reached
  decide

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文
第五十五条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_6408202c07ad_55 := reached 20180101
theorem rule_6408202c07ad_55 (d : Nat) (h : check_6408202c07ad_55 d) (later : Nat) (le : d ≤ later) :
    check_6408202c07ad_55 later := reached_later h le
example : ¬ check_6408202c07ad_55 20171231 ∧ check_6408202c07ad_55 20180101 := by
  unfold check_6408202c07ad_55 reached
  decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文
第四十五条　对有严重不良行为的未成年人，未成年人的父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育行政部门提出申请，经专门教育指导委员会评估同意后，由教育行政部门决定送入专门学校接受专门教育。
未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：
（一）实施严重危害社会的行为，情节恶劣或者造成严重后果；
（二）多次实施严重危害社会的行为；
（三）拒不接受或者配合本条例第三十九条第二款规定的矫治教育措施；
（四）法律、行政法规规定的其他情形。
任一情形 · 「未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：」
-/
def check_0384efc776c0_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0384efc776c0_45 (x1 x2 x3 x4 : Bool) :
    check_0384efc776c0_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0384efc776c0_45, and_assoc]
example : (check_0384efc776c0_45 false false false false, check_0384efc776c0_45 false false false true, check_0384efc776c0_45 true false false false) =
    (false, true, true) := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文
第六十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_0384efc776c0_64 := reached 20260101
theorem rule_0384efc776c0_64 (d : Nat) (h : check_0384efc776c0_64 d) (later : Nat) (le : d ≤ later) :
    check_0384efc776c0_64 later := reached_later h le
example : ¬ check_0384efc776c0_64 20251231 ∧ check_0384efc776c0_64 20260101 := by
  unfold check_0384efc776c0_64 reached
  decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文
第二十四条　在风景名胜区内禁止下列行为：
（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的行为；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）在景物或者设施上刻划、涂污；
（四）携带火种进入核心景区，在禁火期、禁火区内吸烟、点火、烧香、燃放烟花爆竹或者孔明灯等；
（五）乱扔垃圾；
（六）其他破坏风景名胜资源的行为。
禁止行为 · 「在风景名胜区内禁止下列行为：」
-/
def check_9e65b85b63f3_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9e65b85b63f3_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9e65b85b63f3_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9e65b85b63f3_24, and_assoc]
example : (check_9e65b85b63f3_24 false false false false false false, check_9e65b85b63f3_24 false false false false false true, check_9e65b85b63f3_24 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文
第四十五条　违反本条例规定，擅自使用风景名胜区名称或者盗用、仿冒风景名胜区徽志的，责令限期改正；逾期未改正的，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9e65b85b63f3_45 := inBand 5000000 10000000
theorem rule_9e65b85b63f3_45 (fen : Nat) :
    check_9e65b85b63f3_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9e65b85b63f3_45 4999999, check_9e65b85b63f3_45 5000000, check_9e65b85b63f3_45 10000000, check_9e65b85b63f3_45 10000001) =
    (false, true, true, false) := by decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文
第四十六条　违反本条例规定，在风景名胜区内放牧的，责令停止违法行为，处警告或者五十元以上二百元以下罚款；携带火种进入核心景区，在禁火期、禁火区内吸烟、点火、烧香、燃放烟花爆竹或者孔明灯等的，责令改正，处三百元以上三千元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_9e65b85b63f3_46 := inBand 5000 20000
theorem rule_9e65b85b63f3_46 (fen : Nat) :
    check_9e65b85b63f3_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_9e65b85b63f3_46 4999, check_9e65b85b63f3_46 5000, check_9e65b85b63f3_46 20000, check_9e65b85b63f3_46 20001) =
    (false, true, true, false) := by decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文
第四十七条　违反本条例规定，未经风景名胜区管理机构审核，在风景名胜区内进行影视拍摄、演艺活动或者刻字立碑、设立雕塑的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9e65b85b63f3_47 := inBand 5000000 10000000
theorem rule_9e65b85b63f3_47 (fen : Nat) :
    check_9e65b85b63f3_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9e65b85b63f3_47 4999999, check_9e65b85b63f3_47 5000000, check_9e65b85b63f3_47 10000000, check_9e65b85b63f3_47 10000001) =
    (false, true, true, false) := by decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文
第四十八条　违反本条例规定，未经风景名胜区管理机构审核，在风景名胜区内进行下列活动的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下罚款；情节严重的，并处一万元以上五万元以下罚款：
（一）捶拓碑碣石刻；
（二）挖掘树桩（根）；
（三）采集药材和动植物标本；
（四）引入外来物种。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9e65b85b63f3_48 := inBand 100000 1000000
theorem rule_9e65b85b63f3_48 (fen : Nat) :
    check_9e65b85b63f3_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9e65b85b63f3_48 99999, check_9e65b85b63f3_48 100000, check_9e65b85b63f3_48 1000000, check_9e65b85b63f3_48 1000001) =
    (false, true, true, false) := by decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文
第四十九条　违反本条例规定，未取得风景名胜区项目经营权从事经营活动的，责令改正，对单位处五万元以上十万元以下罚款，对个人处二千元以上一万元以下罚款。
违反本条例规定，超出风景名胜区管理机构确定的地点和范围从事经营活动的，责令改正，对单位处二千元以上二万元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9e65b85b63f3_49 := inBand 5000000 10000000
theorem rule_9e65b85b63f3_49 (fen : Nat) :
    check_9e65b85b63f3_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9e65b85b63f3_49 4999999, check_9e65b85b63f3_49 5000000, check_9e65b85b63f3_49 10000000, check_9e65b85b63f3_49 10000001) =
    (false, true, true, false) := by decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文
第五十条　违反本条例规定，圈占摄影、摄像位置，向摄影、摄像的游客收取费用的，责令改正，没收违法所得，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9e65b85b63f3_50 := inBand 100000 1000000
theorem rule_9e65b85b63f3_50 (fen : Nat) :
    check_9e65b85b63f3_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9e65b85b63f3_50 99999, check_9e65b85b63f3_50 100000, check_9e65b85b63f3_50 1000000, check_9e65b85b63f3_50 1000001) =
    (false, true, true, false) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第六十三条　违反本条例规定，生产经营以有毒有害动植物、微生物为原料制作的食品，或者使用废弃食用油脂加工制作的食品的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；情节严重的，吊销许可证。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_715ec9a2c2e1_63 := inBand 10000000 15000000
theorem rule_715ec9a2c2e1_63 (fen : Nat) :
    check_715ec9a2c2e1_63 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_715ec9a2c2e1_63 9999999, check_715ec9a2c2e1_63 10000000, check_715ec9a2c2e1_63 15000000, check_715ec9a2c2e1_63 15000001) =
    (false, true, true, false) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第六十四条　违反本条例规定，有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证：
（一）网络食品交易第三方平台提供者、大型食品仓储企业、集中交易市场开办者、展销会举办者，以及学校、托幼机构、医疗机构、养老机构、建筑工地等集中用餐单位的食堂未按照规定配备或者培训、考核食品安全管理人员的；
（二）食品生产经营者未使用专用设备或者在专门区域贮存食品添加剂，或者未作显著标示的；
（三）食品生产经营者委托生产的预包装食品标签标识不符合规定的；
（四）销售自制泡酒未按照规定标注信息的；
（五）销售直接入口散装食品未按照规定通过防尘遮盖、设置隔离设施、提供专用工具等方式保证食品安全的；
（六）食品经营企业对临近保质期的食品采取换货或者退回处理，未按照规定进行记录的；
（七）实行统一配送经营方式的食品连锁经营企业的门店未按照规定留存配送凭证的；
（八）食品经营者未按照规定对自动设备进行清洗、消毒的；
（九）入网餐饮服务提供者未按照规定使用封签等方式对配送的食品进行密封的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_715ec9a2c2e1_64 := inBand 500000 5000000
theorem rule_715ec9a2c2e1_64 (fen : Nat) :
    check_715ec9a2c2e1_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_715ec9a2c2e1_64 499999, check_715ec9a2c2e1_64 500000, check_715ec9a2c2e1_64 5000000, check_715ec9a2c2e1_64 5000001) =
    (false, true, true, false) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第六十五条　违反本条例规定，商场、体育场馆、风景名胜区等经营场所、公共场所的经营者或者管理者允许未依法取得许可或者登记、备案的食品经营者入场从事食品经营活动，或者未履行报告义务的，由县级以上人民政府食品安全监督管理部门责令改正，没收违法所得，并处五万元以上二十万元以下罚款；情节严重的，责令停业。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_715ec9a2c2e1_65 := inBand 5000000 20000000
theorem rule_715ec9a2c2e1_65 (fen : Nat) :
    check_715ec9a2c2e1_65 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_715ec9a2c2e1_65 4999999, check_715ec9a2c2e1_65 5000000, check_715ec9a2c2e1_65 20000000, check_715ec9a2c2e1_65 20000001) =
    (false, true, true, false) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第六十六条　违反本条例规定，食品生产经营者生产经营的食品符合食品安全标准但是不符合食品所标注的产品明示标准的，由县级以上人民政府食品安全监督管理部门给予警告，并责令食品经营者停止经营该食品，责令食品生产者改正；拒不停止经营或者改正的，没收不符合所标注的产品明示标准的食品，货值金额不足一万元的，并处一万元以上五万元以下罚款，货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_715ec9a2c2e1_66 := inBand 1000000 5000000
theorem rule_715ec9a2c2e1_66 (fen : Nat) :
    check_715ec9a2c2e1_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_715ec9a2c2e1_66 999999, check_715ec9a2c2e1_66 1000000, check_715ec9a2c2e1_66 5000000, check_715ec9a2c2e1_66 5000001) =
    (false, true, true, false) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第六十七条　违反本条例规定，食用农产品集中交易市场开办者有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令改正；拒不改正的，处五千元以上三万元以下罚款：
（一）未按照规定建立入场销售者档案或者未及时更新的；
（二）未按照食用农产品类别实行分区销售，或者为入场销售者提供的经营条件不符合食品安全要求的；
（三）未按照规定查验食用农产品质量合格证明，或者允许无质量合格证明且未经检验检测合格的食用农产品入场销售的。
食用农产品集中交易市场开办者未按照规定公示食用农产品相关信息的，由县级以上人民政府食品安全监督管理部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_715ec9a2c2e1_67 := inBand 500000 3000000
theorem rule_715ec9a2c2e1_67 (fen : Nat) :
    check_715ec9a2c2e1_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_715ec9a2c2e1_67 499999, check_715ec9a2c2e1_67 500000, check_715ec9a2c2e1_67 3000000, check_715ec9a2c2e1_67 3000001) =
    (false, true, true, false) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第六十八条　违反本条例规定，食用农产品销售者有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款：
（一）销售对温度、湿度等有特殊要求的食用农产品，未配备保温、冷藏或者冷冻等设施设备或者未保持有效运行的；
（二）未按照规定对销售的食用农产品进行定期检查，或者未对腐败变质、霉变生虫、感官性状异常的食用农产品进行及时清理的；
（三）销售被污染的即食食用农产品的；
（四）销售和贮存场所未保持环境整洁的。
违反本条例规定，农民销售自产食用农产品有前款规定情形之一的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五百元以上三千元以下罚款。
违反本条例规定，从事食用农产品批发业务的销售企业未按要求建立食用农产品销售记录制度的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_715ec9a2c2e1_68 := inBand 500000 3000000
theorem rule_715ec9a2c2e1_68 (fen : Nat) :
    check_715ec9a2c2e1_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_715ec9a2c2e1_68 499999, check_715ec9a2c2e1_68 500000, check_715ec9a2c2e1_68 3000000, check_715ec9a2c2e1_68 3000001) =
    (false, true, true, false) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第六十九条　违反本条例规定，网络食品交易第三方平台提供者有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处一万元以上五万元以下罚款：
（一）未按照规定备案的；
（二）未与入网食品经营者签订食品安全协议的；
（三）未按照规定建立入网食品经营者档案、记录入网食品经营者相关信息的；
（四）未按照规定对平台上的食品经营行为以及信息进行抽查和监测的；
（五）未按照要求记录、保存食品交易信息的；
（六）未督促入网餐饮服务提供者使用封签等方式对配送的食品进行密封的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_715ec9a2c2e1_69 := inBand 1000000 5000000
theorem rule_715ec9a2c2e1_69 (fen : Nat) :
    check_715ec9a2c2e1_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_715ec9a2c2e1_69 999999, check_715ec9a2c2e1_69 1000000, check_715ec9a2c2e1_69 5000000, check_715ec9a2c2e1_69 5000001) =
    (false, true, true, false) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第七十三条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_715ec9a2c2e1_73 := reached 20240301
theorem rule_715ec9a2c2e1_73 (d : Nat) (h : check_715ec9a2c2e1_73 d) (later : Nat) (le : d ≤ later) :
    check_715ec9a2c2e1_73 later := reached_later h le
example : ¬ check_715ec9a2c2e1_73 20240229 ∧ check_715ec9a2c2e1_73 20240301 := by
  unfold check_715ec9a2c2e1_73 reached
  decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第十七条　县（市、区）人民政府食品药品监督管理部门应当对申请材料进行审查，必要时进行现场核查。对符合要求的，应当自收到申请材料之日起十五日内发放食品小作坊登记证，并将登记信息告知食品小作坊所在地乡镇人民政府或者街道办事处；对不符合要求的，不予登记并书面说明理由。
食品小作坊登记证有效期为三年。有效期届满需要延续的，应当在有效期届满三十日前向原登记机关申请延续。
日数余量 · 「自收到申请材料之日起十五日内」
-/
def check_9ca261700e48_17 := remaining .day 15
theorem rule_9ca261700e48_17 (used : Nat) :
    (∃ r : Int, check_9ca261700e48_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9ca261700e48_17 .day 14, check_9ca261700e48_17 .day 15, check_9ca261700e48_17 .day 16, check_9ca261700e48_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第十八条　食品小作坊登记证应当载明食品小作坊名称、经营者姓名、登记证编号、生产加工地址、生产加工品种等内容。
食品小作坊登记内容发生变化的，应当自变化之日起十日内向原登记机关申请办理变更手续，登记机关应当在十日内办结。
日数余量 · 「自变化之日起十日内」
-/
def check_9ca261700e48_18 := remaining .day 10
theorem rule_9ca261700e48_18 (used : Nat) :
    (∃ r : Int, check_9ca261700e48_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_9ca261700e48_18 .day 9, check_9ca261700e48_18 .day 10, check_9ca261700e48_18 .day 11, check_9ca261700e48_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第二十四条　县（市、区）人民政府食品药品监督管理部门应当对申请材料进行审查，必要时进行现场核查。对符合要求的，应当自收到申请材料之日起十五日内发放小餐饮登记证，并将登记信息告知小餐饮所在地乡镇人民政府或者街道办事处；对不符合要求的，不予登记并书面说明理由。
小餐饮登记证有效期为三年。有效期届满需要延续的，应当在有效期届满三十日前向原登记机关申请延续。
日数余量 · 「自收到申请材料之日起十五日内」
-/
def check_9ca261700e48_24 := remaining .day 15
theorem rule_9ca261700e48_24 (used : Nat) :
    (∃ r : Int, check_9ca261700e48_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9ca261700e48_24 .day 14, check_9ca261700e48_24 .day 15, check_9ca261700e48_24 .day 16, check_9ca261700e48_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第四十一条　违反本条例规定，食品小作坊、小餐饮未取得登记证从事食品生产经营的，由县（市、区）人民政府食品药品监督管理部门责令限期改正；逾期不改正的，没收违法所得和违法生产经营的食品、食品添加剂，并处二千元以上二万元以下罚款；情节严重的，没收用于违法生产经营的工具、设备、原料等物品。
有关组织和个人明知食品小作坊未取得登记证，仍为其提供生产经营场所或者其他便利条件的，由县（市、区）人民政府食品药品监督管理部门没收违法所得，并处一千元以上一万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_9ca261700e48_41 := inBand 200000 2000000
theorem rule_9ca261700e48_41 (fen : Nat) :
    check_9ca261700e48_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_9ca261700e48_41 199999, check_9ca261700e48_41 200000, check_9ca261700e48_41 2000000, check_9ca261700e48_41 2000001) =
    (false, true, true, false) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第四十二条　食品小作坊、小餐饮和食品摊点违反本条例第十九条、第二十条第三款、第二十六条、第三十条规定的，由县（市、区）人民政府食品药品监督管理部门责令改正；拒不改正的，没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品，对食品小作坊、小餐饮并处二千元以上二万元以下罚款，对食品摊点并处二百元以上二千元以下罚款；情节严重的，由原登记、备案机关吊销登记证、注销信息公示卡。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_9ca261700e48_42 := inBand 200000 2000000
theorem rule_9ca261700e48_42 (fen : Nat) :
    check_9ca261700e48_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_9ca261700e48_42 199999, check_9ca261700e48_42 200000, check_9ca261700e48_42 2000000, check_9ca261700e48_42 2000001) =
    (false, true, true, false) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第四十三条　食品小作坊、小餐饮和食品摊点违反《中华人民共和国食品安全法》第三十四条规定，尚不构成犯罪的，由县（市、区）人民政府食品药品监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品，对食品小作坊、小餐饮并处五千元以上三万元以下罚款，对食品摊点并处一千元以上五千元以下罚款；情节严重的，由原登记、备案机关吊销登记证、注销信息公示卡。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_9ca261700e48_43 := inBand 500000 3000000
theorem rule_9ca261700e48_43 (fen : Nat) :
    check_9ca261700e48_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9ca261700e48_43 499999, check_9ca261700e48_43 500000, check_9ca261700e48_43 3000000, check_9ca261700e48_43 3000001) =
    (false, true, true, false) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第四十四条　食品小作坊、小餐饮和食品摊点违反本条例规定，有下列情形之一的，由县（市、区）人民政府食品药品监督管理部门责令限期改正；逾期不改正的，对食品小作坊、小餐饮处五百元以上五千元以下罚款，对食品摊点处一百元以上五百元以下罚款；情节严重的，由原登记、备案机关吊销登记证、注销信息公示卡：
（一）未按照规定实施进货查验、生产加工记录并保存相关凭证的；
（二）无有效健康证明的；
（三）未按照规定对生产加工的食品进行标识的；
（四）发现食品或者食品原料存在安全隐患，未按照规定整改的；
（五）发生食品安全事故未按照规定处置、报告的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_9ca261700e48_44 := inBand 50000 500000
theorem rule_9ca261700e48_44 (fen : Nat) :
    check_9ca261700e48_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9ca261700e48_44 49999, check_9ca261700e48_44 50000, check_9ca261700e48_44 500000, check_9ca261700e48_44 500001) =
    (false, true, true, false) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第四十五条　食品小作坊、小餐饮和食品摊点违反本条例第八条第一款第一项至第九项、第十五条、第二十二条、第二十九条第一项至第四项规定的，由县（市、区）人民政府食品药品监督管理部门责令限期改正；逾期不改正的，对食品小作坊、小餐饮处五百元以上五千元以下罚款，对食品摊点处五十元以上五百元以下罚款；情节严重的，由原登记、备案机关吊销登记证、注销信息公示卡。
食品小作坊、小餐饮和食品摊点违反本条例第八条第一款第十项规定的，由有关部门依法处理。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_9ca261700e48_45 := inBand 50000 500000
theorem rule_9ca261700e48_45 (fen : Nat) :
    check_9ca261700e48_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9ca261700e48_45 49999, check_9ca261700e48_45 50000, check_9ca261700e48_45 500000, check_9ca261700e48_45 500001) =
    (false, true, true, false) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第四十八条　食品小作坊、小餐饮和食品摊点拒绝、阻挠、干涉有关部门、机构及其工作人员依法开展监督检查、事故调查处理的，由有关主管部门按照各自职责分工依法责令停产停业，并处二千元以上一万元以下罚款；情节严重的，由原登记、备案机关吊销登记证、注销信息公示卡。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_9ca261700e48_48 := inBand 200000 1000000
theorem rule_9ca261700e48_48 (fen : Nat) :
    check_9ca261700e48_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9ca261700e48_48 199999, check_9ca261700e48_48 200000, check_9ca261700e48_48 1000000, check_9ca261700e48_48 1000001) =
    (false, true, true, false) := by decide

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文
第三十一条　申请认定为高新技术企业的，应当向所在地设区的市人民政府科学技术行政部门或者高新区管理机构提出申请。设区的市人民政府科学技术行政部门或者高新区管理机构应当自收到申请之日起三十个工作日内初审并报省人民政府科学技术行政部门审定。省人民政府科学技术行政部门应当自收到相关申请材料之日起三十个工作日内作出决定，对符合条件的，应当向企业颁发高新技术企业证书；对不符合条件的，应当作出不予认定的决定，告知企业，并说明理由。
工作日数余量 · 「自收到申请之日起三十个工作日内」
-/
def check_320154dd1bad_31 := remaining .workday 30
theorem rule_320154dd1bad_31 (used : Nat) :
    (∃ r : Int, check_320154dd1bad_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_320154dd1bad_31 .workday 29, check_320154dd1bad_31 .workday 30, check_320154dd1bad_31 .workday 31, check_320154dd1bad_31 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文
第三十三条　高新技术企业变更经营范围或者合并、分立、转业、迁移的，应当向设区的市人民政府科学技术行政部门或者高新区管理机构申请办理认定变更手续。设区的市人民政府科学技术行政部门或者高新区管理机构应当自收到申请之日起三十个工作日内报省人民政府科学技术行政部门，省人民政府科学技术行政部门应当自收到相关申请材料之日起三十个工作日内作出决定。
高新技术企业经登记机关核准注销的，设区的市人民政府科学技术行政部门或者高新区管理机构应当报请省人民政府科学技术行政部门收回高新技术企业证书。
工作日数余量 · 「自收到申请之日起三十个工作日内」
-/
def check_320154dd1bad_33 := remaining .workday 30
theorem rule_320154dd1bad_33 (used : Nat) :
    (∃ r : Int, check_320154dd1bad_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_320154dd1bad_33 .workday 29, check_320154dd1bad_33 .workday 30, check_320154dd1bad_33 .workday 31, check_320154dd1bad_33 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文
第四十六条　违反本条例规定，有下列行为之一的，由省政府交通主管部门责令停止违法行为、限期拆除或者恢复原状，并可处三万元以下罚款：
（一）未经批准擅自占用、挖掘高速公路或者擅自占用高速公路用地的；
（二）未经批准或者未按照公路工程技术标准要求修建跨越、穿越高速公路桥梁、架（埋）设管线、电缆等设施的；
（三）从事危及高速公路安全作业的；
（四）车辆擅自在高速公路上超限行驶的；
（五）铁轮车、履带车和其他可能损害路面的机具擅自在高速公路及其附属道路上行驶的；
（六）损坏、擅自移动、涂改高速公路标志、标桩、界桩及其他高速公路附属设施的。
任一情形 · 「违反本条例规定，有下列行为之一的，由省政府交通主管部门责令停止违法行为、限期拆除或者恢复原状，并可处三万元以下罚款：」
-/
def check_f7c97ebb36e0_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f7c97ebb36e0_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f7c97ebb36e0_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f7c97ebb36e0_46, and_assoc]
example : (check_f7c97ebb36e0_46 false false false false false false, check_f7c97ebb36e0_46 false false false false false true, check_f7c97ebb36e0_46 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文
第五十二条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_f5922f2417db_52 := reached 20230801
theorem rule_f5922f2417db_52 (d : Nat) (h : check_f5922f2417db_52 d) (later : Nat) (le : d ≤ later) :
    check_f5922f2417db_52 later := reached_later h le
example : ¬ check_f5922f2417db_52 20230731 ∧ check_f5922f2417db_52 20230801 := by
  unfold check_f5922f2417db_52 reached
  decide

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文
第九十条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_74cfe4940d55_90 := reached 20240701
theorem rule_74cfe4940d55_90 (d : Nat) (h : check_74cfe4940d55_90 d) (later : Nat) (le : d ≤ later) :
    check_74cfe4940d55_90 later := reached_later h le
example : ¬ check_74cfe4940d55_90 20240630 ∧ check_74cfe4940d55_90 20240701 := by
  unfold check_74cfe4940d55_90 reached
  decide

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文
第四十六条　违反本条例规定，未经批准擅自从事下列活动的，由黄河河道主管机关责令其停止违法行为，采取补救措施，并可处以警告、一千元以上五万元以下的罚款；有违法所得的，没收违法所得：
（一）采砂、取土、淘金、弃置砂石或者淤泥；
（二）爆破、钻探、挖筑鱼塘；
（三）在河道滩地存放物料、修建厂房或者其他建筑设施；
（四）在河道滩地开采地下资源或者进行考古发掘；
（五）擅自填堵、占用或者拆毁由黄河河道主管机关管理的原有河道、旧堤、旧坝以及其他工程设施的；
（六）在黄河入海河道内从事河道整治、拦河、挖河、开渠、疏浚、堵复河汊、筑堤围地、修建海堤和水库以及其他影响防洪、防凌安全的活动。
罚款区间 · 「一千元以上五万元以下的罚款」
-/
def check_538932b88f87_46 := inBand 100000 5000000
theorem rule_538932b88f87_46 (fen : Nat) :
    check_538932b88f87_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_538932b88f87_46 99999, check_538932b88f87_46 100000, check_538932b88f87_46 5000000, check_538932b88f87_46 5000001) =
    (false, true, true, false) := by decide

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文
第四十七条　违反本条例规定，有下列行为之一的，由黄河河道主管机关责令其限期改正，采取补救措施，并可处以警告、一千元以上五万元以下的罚款；有违法所得的，没收违法所得：
（一）未按照黄河河道主管机关要求，对河道管理范围内影响防洪安全的已建工程和设施进行加固、改建或者拆除的；
（二）在浮桥的建设与经营中，缩窄河道、设立永久性桥头建筑物或者构筑物、危害河道工程或者影响水文测验和河道观测的；
（三）在堤防安全保护区内打井、钻探、爆破、挖塘、采石、取土的；
（四）侵占、焚烧、毁坏护堤护坝林草的；
（五）非防汛抢险的履带车辆在堤顶行驶的；
（六）非管理人员操作涵闸闸门的；
（七）侵占或者破坏河口流路改变后按规划要求保留的原河道内的防洪兴利工程及其附属设施、护堤地、防汛储备物料的。
罚款区间 · 「一千元以上五万元以下的罚款」
-/
def check_538932b88f87_47 := inBand 100000 5000000
theorem rule_538932b88f87_47 (fen : Nat) :
    check_538932b88f87_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (check_538932b88f87_47 99999, check_538932b88f87_47 100000, check_538932b88f87_47 5000000, check_538932b88f87_47 5000001) =
    (false, true, true, false) := by decide

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文
第四十七条　违反本条例规定，有下列行为之一的，由县（市、区）人民政府文物主管部门或者其他有关部门责令改正，给予警告；情节严重的，对个人并处一万元以上五万元以下的罚款，对单位并处五万元以上五十万元以下的罚款：
（一）在齐长城上开沟、挖渠的；
（二）依托齐长城建造建筑物、构筑物的；
（三）在齐长城保护范围内开山、开矿、采石、挖砂的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_9b110b0239be_47 := inBand 1000000 5000000
theorem rule_9b110b0239be_47 (fen : Nat) :
    check_9b110b0239be_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9b110b0239be_47 999999, check_9b110b0239be_47 1000000, check_9b110b0239be_47 5000000, check_9b110b0239be_47 5000001) =
    (false, true, true, false) := by decide

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文
第四十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_9b110b0239be_49 := reached 20230101
theorem rule_9b110b0239be_49 (d : Nat) (h : check_9b110b0239be_49 d) (later : Nat) (le : d ≤ later) :
    check_9b110b0239be_49 later := reached_later h le
example : ¬ check_9b110b0239be_49 20221231 ∧ check_9b110b0239be_49 20230101 := by
  unfold check_9b110b0239be_49 reached
  decide

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文
第三十三条　违反本条例规定，在泰山风景名胜区内盗采泰山石的，由泰山风景名胜区管理机构责令停止违法行为、恢复原状，没收违法所得，并处五十万元以上一百万元以下的罚款。
违反本条例规定，销售前款规定的泰山石的，由泰山风景名胜区管理机构或者有关部门责令停止违法行为，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_d05e811d8f05_33 := inBand 50000000 100000000
theorem rule_d05e811d8f05_33 (fen : Nat) :
    check_d05e811d8f05_33 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_d05e811d8f05_33 49999999, check_d05e811d8f05_33 50000000, check_d05e811d8f05_33 100000000, check_d05e811d8f05_33 100000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
