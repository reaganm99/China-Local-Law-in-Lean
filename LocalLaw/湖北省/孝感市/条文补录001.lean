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

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文
第二十六条　市人民代表大会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_94b268257578_26 := remaining .day 15
theorem rule_94b268257578_26 (used : Nat) :
    (∃ r : Int, check_94b268257578_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_94b268257578_26 .day 14, check_94b268257578_26 .day 15, check_94b268257578_26 .day 16, check_94b268257578_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文
第四十六条　常务委员会表决通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_94b268257578_46 := remaining .day 15
theorem rule_94b268257578_46 (used : Nat) :
    (∃ r : Int, check_94b268257578_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_94b268257578_46 .day 14, check_94b268257578_46 .day 15, check_94b268257578_46 .day 16, check_94b268257578_46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文
第五十条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。常务委员会通过的法规解释，应当自公布之日起七日内报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起七日内」
-/
def check_94b268257578_50 := remaining .day 7
theorem rule_94b268257578_50 (used : Nat) :
    (∃ r : Int, check_94b268257578_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_94b268257578_50 .day 6, check_94b268257578_50 .day 7, check_94b268257578_50 .day 8, check_94b268257578_50 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第七条　符合首次业主大会会议召开条件的，建设单位应当书面报告房屋行政主管部门；业主也可以向房屋行政主管部门提出召开首次业主大会会议的书面报告；房屋行政主管部门应当书面通知街道办事处、乡镇人民政府。
街道办事处、乡镇人民政府应当自收到通知之日起三十日内组织成立业主大会会议筹备组，并自筹备组成立之日起六十日内按照国家和省有关规定组织召开首次业主大会会议。
首次业主大会会议筹备经费由建设单位承担。
日数余量 · 「自收到通知之日起三十日内」
-/
def check_da7643d3e17b_7 := remaining .day 30
theorem rule_da7643d3e17b_7 (used : Nat) :
    (∃ r : Int, check_da7643d3e17b_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_da7643d3e17b_7 .day 29, check_da7643d3e17b_7 .day 30, check_da7643d3e17b_7 .day 31, check_da7643d3e17b_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第十条　业主委员会由业主大会会议选举产生。业主委员会由五至十一人的单数组成，每届任期不超过五年，委员可以连选连任。业主委员会主任、副主任由业主委员会在全体委员中推选产生。
业主委员会应当自选举产生之日起三十日内，将业主委员会成员名单报房屋行政主管部门和街道办事处、乡镇人民政府备案。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_da7643d3e17b_10 := remaining .day 30
theorem rule_da7643d3e17b_10 (used : Nat) :
    (∃ r : Int, check_da7643d3e17b_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_da7643d3e17b_10 .day 29, check_da7643d3e17b_10 .day 30, check_da7643d3e17b_10 .day 31, check_da7643d3e17b_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第十二条　业主委员会讨论、决定物业管理公共事项，应当召开业主委员会会议，并于会议召开七日前在住宅小区内显著位置公布会议议程，听取业主的意见和建议。
业主委员会决定事项，应当经全体委员半数以上签字同意。
业主委员会应当将决定自作出之日起三日内在住宅小区内显著位置予以公布。
日数余量 · 「自作出之日起三日内」
-/
def check_da7643d3e17b_12 := remaining .day 3
theorem rule_da7643d3e17b_12 (used : Nat) :
    (∃ r : Int, check_da7643d3e17b_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_da7643d3e17b_12 .day 2, check_da7643d3e17b_12 .day 3, check_da7643d3e17b_12 .day 4, check_da7643d3e17b_12 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第十三条　业主委员会任期届满六十日前，应当组织召开业主大会会议进行换届选举；逾期未组织的，街道办事处、乡镇人民政府应当指导、协助成立换届小组，由换届小组组织召开业主大会会议，选举产生新一届业主委员会。
业主委员会应当自任期届满之日起十日内，将其保管的档案资料、印章及其他属于全体业主所有的财物，移交新一届业主委员会。新一届业主委员会未产生的，移交社区居民委员会代管。
日数余量 · 「自任期届满之日起十日内」
-/
def check_da7643d3e17b_13 := remaining .day 10
theorem rule_da7643d3e17b_13 (used : Nat) :
    (∃ r : Int, check_da7643d3e17b_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_da7643d3e17b_13 .day 9, check_da7643d3e17b_13 .day 10, check_da7643d3e17b_13 .day 11, check_da7643d3e17b_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第十六条　住宅小区有下列情形之一的，可以成立物业管理委员会，代行业主委员会的职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经街道办事处、乡镇人民政府指导后仍不能成立的；
（三）业主委员会不履行职责达一年以上，需要选举产生新一届业主委员会，经街道办事处、乡镇人民政府指导后仍不能选举产生的。
任一情形 · 「住宅小区有下列情形之一的，可以成立物业管理委员会，代行业主委员会的职责：」
-/
def check_da7643d3e17b_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_da7643d3e17b_16 (x1 x2 x3 : Bool) :
    check_da7643d3e17b_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_da7643d3e17b_16, and_assoc]
example : (check_da7643d3e17b_16 false false false, check_da7643d3e17b_16 false false true, check_da7643d3e17b_16 true false false) =
    (false, true, true) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第十八条　物业管理委员会应当依法履行职责，就物业管理公共事项征求全体业主意见，形成业主共同决定。
物业管理委员会自业主委员会选举产生之日起停止履行职责，并在七日内与业主委员会办理移交手续后解散。
日数余量 · 「七日内」
-/
def check_da7643d3e17b_18 := remaining .day 7
theorem rule_da7643d3e17b_18 (used : Nat) :
    (∃ r : Int, check_da7643d3e17b_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_da7643d3e17b_18 .day 6, check_da7643d3e17b_18 .day 7, check_da7643d3e17b_18 .day 8, check_da7643d3e17b_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第二十一条　新建住宅小区的公共配套设施设备应当具备下列条件：
（一）水、电纳入城市管网，安装分户终端计量装置，并对物业服务用房、物业共有部分配置独立的水、电计量装置；
（二）管道燃气主管网覆盖的区域，完成住宅室内外燃气管道的敷设且与相应管网连接，安装分户终端计量装置；
（三）通信、有线电视、宽带数据传输线路端口敷设到户；
（四）教育、邮政、医疗卫生、文化体育、环境卫生、社区服务等公共服务设施按照规划设计要求建成；
（五）道路、车位、绿地和物业服务用房等公共配套设施按照规划设计要求建成，并满足使用功能要求；
（六）电梯、二次供水、高压供电、安防监控、消防等共用设施设备取得使用合格证书；
（七）法律、法规规定的其他条件。
全部条件 · 「新建住宅小区的公共配套设施设备应当具备下列条件：」
-/
def check_da7643d3e17b_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_da7643d3e17b_21 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_da7643d3e17b_21 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_da7643d3e17b_21, and_assoc]
example : (check_da7643d3e17b_21 true true true true true true true, check_da7643d3e17b_21 true true true true true true false, check_da7643d3e17b_21 false true true true true true true) =
    (true, false, false) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第二十五条　业主大会可以决定采用招投标或者协议的方式选聘物业服务企业。
业主大会决定采用招投标方式选聘物业服务企业的，由业主委员会依照有关法律、法规的规定组织招投标。
业主大会决定采用协议方式选聘物业服务企业的，业主委员会应当将两家以上备选的物业服务企业的基本情况、拟签订的物业服务合同的主要内容在住宅小区内显著位置公示后，提请业主大会决定。
物业服务企业应当自物业服务合同签订之日起十五日内将物业服务合同报房屋行政主管部门备案。
日数余量 · 「自物业服务合同签订之日起十五日内」
-/
def check_da7643d3e17b_25 := remaining .day 15
theorem rule_da7643d3e17b_25 (used : Nat) :
    (∃ r : Int, check_da7643d3e17b_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_da7643d3e17b_25 .day 14, check_da7643d3e17b_25 .day 15, check_da7643d3e17b_25 .day 16, check_da7643d3e17b_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第三十条　业主应当按照物业服务合同约定交纳物业服务费。房屋所有权转让的，业主应当结清物业服务费，并自转让合同签订之日起十五日内将转让事项告知物业服务企业。
业主欠交物业服务费的，物业服务企业可以督促其限期交纳；仍不交纳的，可以依法申请仲裁或者提起诉讼。经仲裁裁决或者司法判决确认后仍不履行的，按照个人信用信息管理有关规定录入社会信用信息服务平台。
日数余量 · 「自转让合同签订之日起十五日内」
-/
def check_da7643d3e17b_30 := remaining .day 15
theorem rule_da7643d3e17b_30 (used : Nat) :
    (∃ r : Int, check_da7643d3e17b_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_da7643d3e17b_30 .day 14, check_da7643d3e17b_30 .day 15, check_da7643d3e17b_30 .day 16, check_da7643d3e17b_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第四十八条　建设单位、物业服务企业违反本条例第二十二条规定，未履行物业承接查验义务的，由房屋行政主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_da7643d3e17b_48 := inBand 1000000 3000000
theorem rule_da7643d3e17b_48 (fen : Nat) :
    check_da7643d3e17b_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_da7643d3e17b_48 999999, check_da7643d3e17b_48 1000000, check_da7643d3e17b_48 3000000, check_da7643d3e17b_48 3000001) =
    (false, true, true, false) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第四十九条　物业服务企业违反本条例第二十八条规定，擅自调整约定的物业服务收费标准的，由价格行政主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_da7643d3e17b_49 := inBand 1000000 3000000
theorem rule_da7643d3e17b_49 (fen : Nat) :
    check_da7643d3e17b_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_da7643d3e17b_49 999999, check_da7643d3e17b_49 1000000, check_da7643d3e17b_49 3000000, check_da7643d3e17b_49 3000001) =
    (false, true, true, false) := by decide

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文
第三十三条　违反本条例第二十二条规定，公共停车场、经营性专用停车场、道路停车泊位的经营者未按照规定进行备案的，由城市管理执法部门责令限期改正；逾期不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_eda5b6702c72_33 := inBand 100000 300000
theorem rule_eda5b6702c72_33 (fen : Nat) :
    check_eda5b6702c72_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_eda5b6702c72_33 99999, check_eda5b6702c72_33 100000, check_eda5b6702c72_33 300000, check_eda5b6702c72_33 300001) =
    (false, true, true, false) := by decide

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文
第三十五条　违反本条例第二十九条规定，妨碍机动车停放或者通行的，由公安机关交通管理部门或者城市管理执法部门依照各自管理权限，责令限期改正；逾期不改正的，处以二百元以上一千元以下罚款，并予以清除或者拆除。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_eda5b6702c72_35 := inBand 20000 100000
theorem rule_eda5b6702c72_35 (fen : Nat) :
    check_eda5b6702c72_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_eda5b6702c72_35 19999, check_eda5b6702c72_35 20000, check_eda5b6702c72_35 100000, check_eda5b6702c72_35 100001) =
    (false, true, true, false) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第三十一条　城乡规划主管部门应当自受理建设用地规划许可申请之日起二十日内进行审查并作出决定。对符合规划要求的，核发建设用地规划许可证；对不符合规划要求的，不予核发并书面说明理由。
建设用地规划许可证有效期为二年。确需延期的，应当在期满前三十日内提出申请，符合原许可条件的，可以延期一年。
日数余量 · 「自受理建设用地规划许可申请之日起二十日内」
-/
def check_1e8de67a4b4a_31 := remaining .day 20
theorem rule_1e8de67a4b4a_31 (used : Nat) :
    (∃ r : Int, check_1e8de67a4b4a_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1e8de67a4b4a_31 .day 19, check_1e8de67a4b4a_31 .day 20, check_1e8de67a4b4a_31 .day 21, check_1e8de67a4b4a_31 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第三十三条　建设工程规划许可证按照下列程序依次办理：
（一）审查修建性详细规划或者建设工程设计方案。
（二）将审查后的修建性详细规划或者建设工程设计方案的总平面图进行公示，并听取利害关系人的意见，公示时间不得少于七日。涉及重大利害关系的，应当组织听证。
（三）审查合格后，划定建筑红线图。
（四）城乡规划主管部门应当在审查合格后二十日内核发建设工程规划许可证。
日数余量 · 「二十日内」
-/
def check_1e8de67a4b4a_33 := remaining .day 20
theorem rule_1e8de67a4b4a_33 (used : Nat) :
    (∃ r : Int, check_1e8de67a4b4a_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1e8de67a4b4a_33 .day 19, check_1e8de67a4b4a_33 .day 20, check_1e8de67a4b4a_33 .day 21, check_1e8de67a4b4a_33 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第四十六条　在镇（乡）、村庄规划区内集体建设用地上，进行农村村民住宅建设的，村民应当向镇（乡）人民政府提出乡村建设规划许可的书面申请。申请材料包括：
（一）宅基地使用证明或者国土资源主管部门书面意见；
（二）房屋用地四至图及房屋设计方案或者简要设计说明；
（三）村民委员会同意建设的书面意见；
（四）法律、法规规定的其他相关材料。
镇（乡）人民政府根据城乡规划主管部门委托，受理乡村建设规划许可申请后，应当自受理之日起十日内进行审查并作出决定。对符合条件的，核发乡村建设规划许可证；对不符合条件的，不予核发并书面说明理由。
日数余量 · 「自受理之日起十日内」
-/
def check_1e8de67a4b4a_46 := remaining .day 10
theorem rule_1e8de67a4b4a_46 (used : Nat) :
    (∃ r : Int, check_1e8de67a4b4a_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1e8de67a4b4a_46 .day 9, check_1e8de67a4b4a_46 .day 10, check_1e8de67a4b4a_46 .day 11, check_1e8de67a4b4a_46 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第四十七条　在镇（乡）、村庄规划区内集体建设用地上，进行企业、公共设施和公益事业建设的，建设单位或者个人应当向镇（乡）人民政府提出乡村建设规划许可的书面申请。申请材料包括：
（一）国土资源主管部门书面意见；
（二）用地范围的现状地形图；
（三）建设工程设计方案；
（四）村民委员会同意建设的书面意见；
（五）法律、法规规定的其他相关材料。
镇（乡）人民政府应当自受理申请之日起十日内提出初步审查意见，并将初步审查意见和全部申请材料报送城乡规划主管部门。城乡规划主管部门应当自收到初审意见之日起十日内作出决定。对符合条件的，核发乡村建设规划许可证；对不符合条件的，不予核发并书面说明理由。
日数余量 · 「自受理申请之日起十日内」
-/
def check_1e8de67a4b4a_47 := remaining .day 10
theorem rule_1e8de67a4b4a_47 (used : Nat) :
    (∃ r : Int, check_1e8de67a4b4a_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1e8de67a4b4a_47 .day 9, check_1e8de67a4b4a_47 .day 10, check_1e8de67a4b4a_47 .day 11, check_1e8de67a4b4a_47 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第六十条　城乡规划主管部门作出责令停止建设的决定后，当事人不停止建设的，城乡规划主管部门应当立即向本级人民政府报告。本级人民政府应当自收到报告之日起七日内组织有关部门依法采取查封施工现场等措施。
城乡规划主管部门作出责令限期改正、限期拆除的决定后，当事人逾期不改正、不拆除，且在法定期限内不申请行政复议、不提起行政诉讼的，城乡规划主管部门应当自法定期限届满之日起十五日内向本级人民政府报告。本级人民政府应当自收到报告之日起六十日内组织有关部门依法采取强制拆除等措施。
日数余量 · 「自收到报告之日起七日内」
-/
def check_1e8de67a4b4a_60 := remaining .day 7
theorem rule_1e8de67a4b4a_60 (used : Nat) :
    (∃ r : Int, check_1e8de67a4b4a_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1e8de67a4b4a_60 .day 6, check_1e8de67a4b4a_60 .day 7, check_1e8de67a4b4a_60 .day 8, check_1e8de67a4b4a_60 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第六十二条　建设单位或者个人将未取得规划条件核实证明的建设工程交付使用的，由城乡规划主管部门责令改正，对单位处十万元以上三十万元以下的罚款，对个人处一万元以上三万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_1e8de67a4b4a_62 := inBand 10000000 30000000
theorem rule_1e8de67a4b4a_62 (fen : Nat) :
    check_1e8de67a4b4a_62 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_1e8de67a4b4a_62 9999999, check_1e8de67a4b4a_62 10000000, check_1e8de67a4b4a_62 30000000, check_1e8de67a4b4a_62 30000001) =
    (false, true, true, false) := by decide

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文
第十七条　供水、排水、供电、供气、通信、有线电视等单位应当加强管线及其附属设施的日常巡查、养护和维修，保障设施安全运行。
在管线设施安全保护范围内禁止下列行为：
（一）占压管线设施建造建（构）筑物和堆放物品；
（二）堵塞、损毁、穿凿、挪动管线设施；
（三）移动、覆盖、涂改、拆除、损坏管线设施的安全警示标志；
（四）向管线设施倾倒、排放垃圾、渣土、施工泥浆等废弃物和易燃易爆、腐蚀性物品；
（五）擅自进行挖掘取土、碾压爆破、打桩钻探、焊接烘烤、顶进、采石等作业；
（六）其他危及管线设施安全的行为。
禁止行为 · 「在管线设施安全保护范围内禁止下列行为：」
-/
def check_43dd72750018_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_43dd72750018_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_43dd72750018_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_43dd72750018_17, and_assoc]
example : (check_43dd72750018_17 false false false false false false, check_43dd72750018_17 false false false false false true, check_43dd72750018_17 true false false false false false) =
    (false, true, true) := by decide

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文
第三十二条　建筑垃圾处置不得有下列行为：
（一）处置建筑垃圾的单位未经核准擅自处置；
（二）施工单位将建筑垃圾交给个人或者未经核准的运输单位运输；
（三）未按规定的时间、路线、地点处置。
禁止行为 · 「建筑垃圾处置不得有下列行为：」
-/
def check_43dd72750018_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_43dd72750018_32 (x1 x2 x3 : Bool) :
    check_43dd72750018_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_43dd72750018_32, and_assoc]
example : (check_43dd72750018_32 false false false, check_43dd72750018_32 false false true, check_43dd72750018_32 true false false) =
    (false, true, true) := by decide

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文
第二十三条　因抢险救灾或者处理突发事件等紧急情况需要移植、砍伐树木的，可以先行处理。紧急情况排除后五日内，有关单位应当向城市绿化主管部门补办相关手续。
日数余量 · 「五日内」
-/
def check_9a0586dae762_23 := remaining .day 5
theorem rule_9a0586dae762_23 (used : Nat) :
    (∃ r : Int, check_9a0586dae762_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_9a0586dae762_23 .day 4, check_9a0586dae762_23 .day 5, check_9a0586dae762_23 .day 6, check_9a0586dae762_23 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文
第二十六条　禁止下列损害城市绿化的行为：
（一）攀折树枝、剥刮树皮、践踏草坪；
（二）擅自采摘花果枝叶、采收种条、采挖种苗；
（三）依树搭棚，围圈树木，在树木上刻划、钉钉或者晾晒衣物、悬挂物品、拉设管线；
（四）在绿地内种植农作物、饲养家禽家畜；
（五）擅自在绿地内设置各类摊点；
（六）擅自在绿地内倾倒、堆放、丢弃、抛撒、遗撒或者焚烧废弃物；
（七）擅自在绿地内挖坑取土、搭建建（构）筑物、设置广告；
（八）损坏喷灌、雕塑、护栏等绿化设施及绿地内的其他附属设施；
（九）其他损害城市绿化的行为。
禁止行为 · 「禁止下列损害城市绿化的行为：」
-/
def check_9a0586dae762_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_9a0586dae762_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_9a0586dae762_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_9a0586dae762_26, and_assoc]
example : (check_9a0586dae762_26 false false false false false false false false false, check_9a0586dae762_26 false false false false false false false false true, check_9a0586dae762_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文
第三十一条　有下列行为之一的，由城市管理综合执法部门按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反本条例第十二条规定，建设项目竣工后，未达到配套绿地率指标的，责令限期改正；逾期仍未达到的，处所缺绿地面积土地征地费和绿化建设费之和一倍以上三倍以下罚款。
（二）违反本条例第十四条第一款规定，建设单位未按规定时间完成配套绿化工程建设的，责令限期完成；逾期未完成的，处未完成绿化工程预算费一倍以上三倍以下罚款。
（三）违反本条例第十六条规定，擅自改变城市绿地性质的，责令限期改正，并处每平方米五百元以上一千元以下罚款。
（四）违反本条例第十七条规定，擅自占用城市绿地的，责令限期改正，并按实际占用时间、面积处每日每平方米五十元罚款；逾期未改正的，自逾期之日起处每日每平方米一百元罚款。
（五）违反本条例第二十一条规定，擅自移植、砍伐树木的，责令停止违法行为，并处树木价值一倍以上三倍以下罚款。
（六）违反本条例第二十六条规定的，依照《中华人民共和国生态环境法典》等法律、法规予以处罚。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9a0586dae762_31 := inBand 50000 100000
theorem rule_9a0586dae762_31 (fen : Nat) :
    check_9a0586dae762_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9a0586dae762_31 49999, check_9a0586dae762_31 50000, check_9a0586dae762_31 100000, check_9a0586dae762_31 100001) =
    (false, true, true, false) := by decide

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文
第四十七条　违反本条例第二十条规定，建设项目的节水设施未建成或者未达到国家规定要求，擅自投入使用的，由市、县（市、区）人民政府水行政主管部门责令停止使用，限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_8876d6ab3c17_47 := inBand 5000000 10000000
theorem rule_8876d6ab3c17_47 (fen : Nat) :
    check_8876d6ab3c17_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8876d6ab3c17_47 4999999, check_8876d6ab3c17_47 5000000, check_8876d6ab3c17_47 10000000, check_8876d6ab3c17_47 10000001) =
    (false, true, true, false) := by decide

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文
第四十九条　违反本条例第二十六条第二款规定，在禁养区内从事畜禽规模养殖的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报县级以上人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_8876d6ab3c17_49 := inBand 3000000 10000000
theorem rule_8876d6ab3c17_49 (fen : Nat) :
    check_8876d6ab3c17_49 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_8876d6ab3c17_49 2999999, check_8876d6ab3c17_49 3000000, check_8876d6ab3c17_49 10000000, check_8876d6ab3c17_49 10000001) =
    (false, true, true, false) := by decide

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文
第五十二条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_8876d6ab3c17_52 := reached 20250301
theorem rule_8876d6ab3c17_52 (d : Nat) (h : check_8876d6ab3c17_52 d) (later : Nat) (le : d ≤ later) :
    check_8876d6ab3c17_52 later := reached_later h le
example : ¬ check_8876d6ab3c17_52 20250228 ∧ check_8876d6ab3c17_52 20250301 := by
  unfold check_8876d6ab3c17_52 reached
  decide

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文
第三十五条　违反本条例第十条第二项规定，随地吐痰、便溺，乱扔果皮、纸屑、烟蒂等废弃物的，由城市管理部门责令予以清理或者清除，可以并处警告、五十元以上一百元以下罚款。
违反本条例第十条第四项规定，在建筑物、公共设施和地面、树木上刻画、涂写、张贴的，由城市管理部门责令予以清理或者清除，可以并处警告、一百元以上二百元以下罚款。
违反本条例第十条第五项规定，在禁烟场所吸烟的，由场所经营者、管理者予以劝阻；拒不改正的，由卫生健康主管部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_f8042fac423a_35 := inBand 5000 10000
theorem rule_f8042fac423a_35 (fen : Nat) :
    check_f8042fac423a_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_f8042fac423a_35 4999, check_f8042fac423a_35 5000, check_f8042fac423a_35 10000, check_f8042fac423a_35 10001) =
    (false, true, true, false) := by decide

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文
第四十一条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_f8042fac423a_41 := reached 20240301
theorem rule_f8042fac423a_41 (d : Nat) (h : check_f8042fac423a_41 d) (later : Nat) (le : d ≤ later) :
    check_f8042fac423a_41 later := reached_later h le
example : ¬ check_f8042fac423a_41 20240229 ∧ check_f8042fac423a_41 20240301 := by
  unfold check_f8042fac423a_41 reached
  decide

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文
第九条　业主表决通过后，加装人应当向所在地县（市、区）住房和城乡建设部门提出加装电梯的初步申请。
县（市、区）住房和城乡建设部门在收到初步申请后，应当在十个工作日内组织自然资源和规划、市场监督管理、城市管理执法、消防救援等部门和供水、排水、燃气、电力、通信等相关管线单位现场勘察，并就加装电梯的可行性、安全性等出具初步审查意见。
工作日数余量 · 「十个工作日内」
-/
def check_20238084f8b0_9 := remaining .workday 10
theorem rule_20238084f8b0_9 (used : Nat) :
    (∃ r : Int, check_20238084f8b0_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_20238084f8b0_9 .workday 9, check_20238084f8b0_9 .workday 10, check_20238084f8b0_9 .workday 11, check_20238084f8b0_9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文
第十五条　公示期满，村（居）民委员会未收到书面异议，或者异议经协商、调解达成一致的，由村（居）民委员会出具公示符合有关规定的意见单。加装人在收到意见单后，应当向所在地县（市、区）住房和城乡建设部门提出加装电梯联合审查申请。
县（市、区）住房和城乡建设部门在收到申请后，应当在十个工作日内组织自然资源和规划、市场监督管理、城市管理执法、消防救援等部门按照有关规定进行联合审查，并出具联合审查意见。
工作日数余量 · 「十个工作日内」
-/
def check_20238084f8b0_15 := remaining .workday 10
theorem rule_20238084f8b0_15 (used : Nat) :
    (∃ r : Int, check_20238084f8b0_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_20238084f8b0_15 .workday 9, check_20238084f8b0_15 .workday 10, check_20238084f8b0_15 .workday 11, check_20238084f8b0_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文
第三十一条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_20238084f8b0_31 := reached 20251101
theorem rule_20238084f8b0_31 (d : Nat) (h : check_20238084f8b0_31 d) (later : Nat) (le : d ≤ later) :
    check_20238084f8b0_31 later := reached_later h le
example : ¬ check_20238084f8b0_31 20251031 ∧ check_20238084f8b0_31 20251101 := by
  unfold check_20238084f8b0_31 reached
  decide

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文
第三十一条　违反本条例第二十一条规定，海绵城市设施运行维护责任人不履行或者不正确履行维护管理责任，影响设施正常运行的，由城市管理部门责令限期改正；逾期未改正的，处五千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_f565945dc484_31 := inBand 500000 2000000
theorem rule_f565945dc484_31 (fen : Nat) :
    check_f565945dc484_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f565945dc484_31 499999, check_f565945dc484_31 500000, check_f565945dc484_31 2000000, check_f565945dc484_31 2000001) =
    (false, true, true, false) := by decide

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文
第三十三条　违反本条例第二十三条第一款规定，损坏或者擅自占用、改动、挖掘、拆除海绵城市设施的，由城市管理部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期未采取补救措施，对单位处一万元以上五万元以下罚款，对个人处二千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f565945dc484_33 := inBand 1000000 5000000
theorem rule_f565945dc484_33 (fen : Nat) :
    check_f565945dc484_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f565945dc484_33 999999, check_f565945dc484_33 1000000, check_f565945dc484_33 5000000, check_f565945dc484_33 5000001) =
    (false, true, true, false) := by decide

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文
第三十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_f565945dc484_35 := reached 20240101
theorem rule_f565945dc484_35 (d : Nat) (h : check_f565945dc484_35 d) (later : Nat) (le : d ≤ later) :
    check_f565945dc484_35 later := reached_later h le
example : ¬ check_f565945dc484_35 20231231 ∧ check_f565945dc484_35 20240101 := by
  unfold check_f565945dc484_35 reached
  decide

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文
第二十六条　违反本条例第九条第一款规定，有拼装、改装、加装电动自行车的经营行为的，由市场监督管理部门责令改正，没收违法所得，并处五千元以上五万元以下罚款。
违反本条例第九条第二款规定，驾驶拼装的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处二百元罚款；驾驶改装、加装的电动自行车上道路行驶的，由公安机关交通管理部门责令恢复原状，处警告或者五十元罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7637e0731276_26 := inBand 500000 5000000
theorem rule_7637e0731276_26 (fen : Nat) :
    check_7637e0731276_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7637e0731276_26 499999, check_7637e0731276_26 500000, check_7637e0731276_26 5000000, check_7637e0731276_26 5000001) =
    (false, true, true, false) := by decide

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文
第三十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_7637e0731276_32 := reached 20220101
theorem rule_7637e0731276_32 (d : Nat) (h : check_7637e0731276_32 d) (later : Nat) (le : d ≤ later) :
    check_7637e0731276_32 later := reached_later h le
example : ¬ check_7637e0731276_32 20211231 ∧ check_7637e0731276_32 20220101 := by
  unfold check_7637e0731276_32 reached
  decide

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文
第三十条　违反本条例规定，损坏或者擅自改变饮用水水源保护区和准保护区的地理界标、警示标志和隔离防护设施的，由生态环境主管部门责令停止违法行为，限期恢复原状，可处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_0e4efea901d2_30 := inBand 200000 1000000
theorem rule_0e4efea901d2_30 (fen : Nat) :
    check_0e4efea901d2_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0e4efea901d2_30 199999, check_0e4efea901d2_30 200000, check_0e4efea901d2_30 1000000, check_0e4efea901d2_30 1000001) =
    (false, true, true, false) := by decide

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文
第三十四条　违反本条例规定，在地下水饮用水水源保护区内，通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，责令限制生产、停产整治，并由公安机关对其直接负责的主管人员和其他直接责任人员依法予以处罚；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭，并由公安机关对其直接负责的主管人员和其他直接责任人员依法予以处罚。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_0e4efea901d2_34 := inBand 10000000 100000000
theorem rule_0e4efea901d2_34 (fen : Nat) :
    check_0e4efea901d2_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_0e4efea901d2_34 9999999, check_0e4efea901d2_34 10000000, check_0e4efea901d2_34 100000000, check_0e4efea901d2_34 100000001) =
    (false, true, true, false) := by decide

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文
第九条　孝感麻糖米酒生产经营者应当按照法律、法规和食品安全标准从事生产、加工、销售、服务等生产经营活动，保障食品质量安全。
从事孝感麻糖米酒生产经营活动，禁止下列行为：
（一）使用大麦芽以外的糖化剂生产孝感麻糖；
（二）使用非食品原料、回收食品作为原料生产或者添加食品添加剂以外的化学物质和其他可能危害人体健康的物质；
（三）使用超过保质期的食品原料、食品添加剂；
（四）超范围、超限量使用食品添加剂；
（五）其他不符合法律、法规或者食品安全标准的行为。
禁止行为 · 「从事孝感麻糖米酒生产经营活动，禁止下列行为：」
-/
def check_7a7881f19f3e_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7a7881f19f3e_9 (x1 x2 x3 x4 x5 : Bool) :
    check_7a7881f19f3e_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7a7881f19f3e_9, and_assoc]
example : (check_7a7881f19f3e_9 false false false false false, check_7a7881f19f3e_9 false false false false true, check_7a7881f19f3e_9 true false false false false) =
    (false, true, true) := by decide

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文
第十六条　任何单位和个人不得有下列行为：
（一）伪造、擅自制造孝感麻糖米酒地理标志商标标识；
（二）未经孝感麻糖米酒地理标志商标注册人许可，在麻糖米酒产品上使用与其注册商标相同或者近似的商标；
（三）将受保护的孝感麻糖米酒地理标志产品名称用于产地范围外的相同或者类似产品上；
（四）其他不符合有关法律、法规规定的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_7a7881f19f3e_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7a7881f19f3e_16 (x1 x2 x3 x4 : Bool) :
    check_7a7881f19f3e_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7a7881f19f3e_16, and_assoc]
example : (check_7a7881f19f3e_16 false false false false, check_7a7881f19f3e_16 false false false true, check_7a7881f19f3e_16 true false false false) =
    (false, true, true) := by decide

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文
第三十二条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_7a7881f19f3e_32 := reached 20260101
theorem rule_7a7881f19f3e_32 (d : Nat) (h : check_7a7881f19f3e_32 d) (later : Nat) (le : d ≤ later) :
    check_7a7881f19f3e_32 later := reached_later h le
example : ¬ check_7a7881f19f3e_32 20251231 ∧ check_7a7881f19f3e_32 20260101 := by
  unfold check_7a7881f19f3e_32 reached
  decide

end LocalLaw.Supplement
