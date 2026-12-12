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

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文
第五十五条　设区的市法规应当在公布后的十五日内将公告、法规文本及说明送广东省人民代表大会常务委员会进行备案。
经济特区法规应当在公布后的三十日内将公告、法规文本及说明报全国人民代表大会常务委员会、国务院和广东省人民代表大会常务委员会备案。报送备案时，应当说明对法律、行政法规、广东省地方性法规作出变通的情况。
日数余量 · 「十五日内」
-/
def check_4bf95396d49a_55 := remaining .day 15
theorem rule_4bf95396d49a_55 (used : Nat) :
    (∃ r : Int, check_4bf95396d49a_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4bf95396d49a_55 .day 14, check_4bf95396d49a_55 .day 15, check_4bf95396d49a_55 .day 16, check_4bf95396d49a_55 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
原文
第二十条　本规定自2025年1月1日起施行。
施行日 · 「本规定自2025年1月1日起施行。」
-/
def check_c3a431782db0_20 := reached 20250101
theorem rule_c3a431782db0_20 (d : Nat) (h : check_c3a431782db0_20 d) (later : Nat) (le : d ≤ later) :
    check_c3a431782db0_20 later := reached_later h le
example : ¬ check_c3a431782db0_20 20241231 ∧ check_c3a431782db0_20 20250101 := by
  unfold check_c3a431782db0_20 reached
  decide

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文
第十条　开办市场应当具备下列条件：
（一）符合城市总体规划和商业布局建设规划；
（二）具备相应的场地、设施；
（三）具备必要的交通、治安、卫生、环境保护条件并符合消防技术规范要求；
（四）上市交易的商品符合国家规定；
（五）法律、法规规定的其他条件。
全部条件 · 「开办市场应当具备下列条件：」
-/
def check_301cf70e3713_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_301cf70e3713_10 (x1 x2 x3 x4 x5 : Bool) :
    check_301cf70e3713_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_301cf70e3713_10, and_assoc]
example : (check_301cf70e3713_10 true true true true true, check_301cf70e3713_10 true true true true false, check_301cf70e3713_10 false true true true true) =
    (true, false, false) := by decide

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文
第十一条　工商行政管理部门在接到市场登记注册申请后，对符合登记条件的，应当在三十日内发给营业执照；对不符合登记条件的，应当说明理由并书面通知申请人。
日数余量 · 「三十日内」
-/
def check_301cf70e3713_11 := remaining .day 30
theorem rule_301cf70e3713_11 (used : Nat) :
    (∃ r : Int, check_301cf70e3713_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_301cf70e3713_11 .day 29, check_301cf70e3713_11 .day 30, check_301cf70e3713_11 .day 31, check_301cf70e3713_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文
第十二条　市场合并、迁移、分立、撤销或者变更其他登记事项的，市场开办者应当在作出变动决定之日起三十日内持相关的批准文件向原登记机关申请办理变更或者注销登记。
日数余量 · 「三十日内」
-/
def check_301cf70e3713_12 := remaining .day 30
theorem rule_301cf70e3713_12 (used : Nat) :
    (∃ r : Int, check_301cf70e3713_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_301cf70e3713_12 .day 29, check_301cf70e3713_12 .day 30, check_301cf70e3713_12 .day 31, check_301cf70e3713_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文
第十三条　工商行政管理部门应当在核准市场开办、变更、注销登记后三十日内发布公告。
日数余量 · 「三十日内」
-/
def check_301cf70e3713_13 := remaining .day 30
theorem rule_301cf70e3713_13 (used : Nat) :
    (∃ r : Int, check_301cf70e3713_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_301cf70e3713_13 .day 29, check_301cf70e3713_13 .day 30, check_301cf70e3713_13 .day 31, check_301cf70e3713_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文
第二十八条　市场交易禁止下列行为：
（一）强买强卖，欺行霸市；
（二）串通、联合定价，哄抬物价；
（三）掺杂使假，以假充真，以次充好，以不合格产品冒充合格产品；
（四）短尺少秤，销售商品不足量；
（五）法律、法规禁止的其他不正当交易行为。
禁止行为 · 「市场交易禁止下列行为：」
-/
def check_301cf70e3713_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_301cf70e3713_28 (x1 x2 x3 x4 x5 : Bool) :
    check_301cf70e3713_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_301cf70e3713_28, and_assoc]
example : (check_301cf70e3713_28 false false false false false, check_301cf70e3713_28 false false false false true, check_301cf70e3713_28 true false false false false) =
    (false, true, true) := by decide

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文
第三十五条　经营者违反本条例规定，有下列行为之一的，由工商行政管理部门予以处罚：
（一）违反本条例第十九条规定，属无照经营的，按照国家有关法律、法规的规定处理；
（二）违反本条例第二十一条规定的，不按规定缴纳市场管理费的，责令限期补缴；逾期不缴的，按日加收应缴市场管理费的百分之一的滞纳金；
(三）违反本条例第二十二条规定的，责令改正，并处以五百元以下的罚款。
任一情形 · 「经营者违反本条例规定，有下列行为之一的，由工商行政管理部门予以处罚：」
-/
def check_301cf70e3713_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_301cf70e3713_35 (x1 x2 x3 : Bool) :
    check_301cf70e3713_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_301cf70e3713_35, and_assoc]
example : (check_301cf70e3713_35 false false false, check_301cf70e3713_35 false false true, check_301cf70e3713_35 true false false) =
    (false, true, true) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第十七条　地下管线产权、管理单位拟开挖道路新建、迁移或者变更、废弃管线的，应当在每年的3月和9月，向市市政主管部门提出本单位下一个半年管线建设计划申请。市市政主管部门应当在受理申请截止之日起二十个工作日内汇总编制地下管线建设计划，并告知申请单位。
管线产权、管理单位应当按市市政主管部门确定的地下管线建设计划进行建设。
工作日数余量 · 「二十个工作日内」
-/
def check_e5f1db6603dc_17 := remaining .workday 20
theorem rule_e5f1db6603dc_17 (used : Nat) :
    (∃ r : Int, check_e5f1db6603dc_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_e5f1db6603dc_17 .workday 19, check_e5f1db6603dc_17 .workday 20, check_e5f1db6603dc_17 .workday 21, check_e5f1db6603dc_17 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第三十六条　在地下管线用地范围内，禁止下列行为：
（一）压占地下管线进行建设；
（二）损坏、占用、挪移地下管线及其附属设施；
（三）擅自移动、覆盖、涂改、拆除、损坏管线设施的安全警示标志；
（四）倾倒污水、排放腐蚀性液体、气体；
（五）堆放易燃、易爆、有腐蚀性的物质；
（六）擅自接驳地下管线；
（七）其他危及地下管线安全的行为。
禁止行为 · 「在地下管线用地范围内，禁止下列行为：」
-/
def check_e5f1db6603dc_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e5f1db6603dc_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e5f1db6603dc_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e5f1db6603dc_36, and_assoc]
example : (check_e5f1db6603dc_36 false false false false false false false, check_e5f1db6603dc_36 false false false false false false true, check_e5f1db6603dc_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第五十条　违反本条例第二十条、第二十一条，有下列行为之一的，由市建设主管部门责令限期改正，可以处三万元以下的罚款：
（一）建设单位未向设计、施工单位提供真实、准确、完整的地下管线现状资料的；
（二）施工单位未按照审查通过的施工图、批准的时间以及有关技术规范和操作规程进行地下管线工程施工的；
（三）监理单位未对地下管线隐蔽工程进行监理并做好管位监理记录的。
任一情形 · 「违反本条例第二十条、第二十一条，有下列行为之一的，由市建设主管部门责令限期改正，可以处三万元以下的罚款：」
-/
def check_e5f1db6603dc_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e5f1db6603dc_50 (x1 x2 x3 : Bool) :
    check_e5f1db6603dc_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e5f1db6603dc_50, and_assoc]
example : (check_e5f1db6603dc_50 false false false, check_e5f1db6603dc_50 false false true, check_e5f1db6603dc_50 true false false) =
    (false, true, true) := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文
第十六条　大型活动具有下列情形之一的，公安机关不予安全许可：
（一）危害国家安全和社会公共利益的；
（二）影响政务、外事、军事或者其他重大活动的；
（三）严重妨碍道路交通安全秩序和社会治安秩序的。
任一情形 · 「大型活动具有下列情形之一的，公安机关不予安全许可：」
-/
def check_c0a529df17ad_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c0a529df17ad_16 (x1 x2 x3 : Bool) :
    check_c0a529df17ad_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c0a529df17ad_16, and_assoc]
example : (check_c0a529df17ad_16 false false false, check_c0a529df17ad_16 false false true, check_c0a529df17ad_16 true false false) =
    (false, true, true) := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文
第二十七条　因大型活动承办者资金不落实，导致活动不能正常进行，引起现场群体性事件发生的，由公安机关处以五万元以上三十万元以下的罚款。
罚款区间 · 「五万元以上三十万元以下的罚款」
-/
def check_c0a529df17ad_27 := inBand 5000000 30000000
theorem rule_c0a529df17ad_27 (fen : Nat) :
    check_c0a529df17ad_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_c0a529df17ad_27 4999999, check_c0a529df17ad_27 5000000, check_c0a529df17ad_27 30000000, check_c0a529df17ad_27 30000001) =
    (false, true, true, false) := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文
第二十八条　大型活动承办者、场所提供者，违反本条例规定致使发生重大伤亡事故、治安案件或者造成其他严重后果构成犯罪的，依法追究刑事责任；尚不构成犯罪的，对安全责任人和其他直接责任人员依法给予处分、治安管理处罚，对单位处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_c0a529df17ad_28 := inBand 1000000 3000000
theorem rule_c0a529df17ad_28 (fen : Nat) :
    check_c0a529df17ad_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c0a529df17ad_28 999999, check_c0a529df17ad_28 1000000, check_c0a529df17ad_28 3000000, check_c0a529df17ad_28 3000001) =
    (false, true, true, false) := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文
第二十九条　未经公安机关安全许可的大型活动由公安机关予以取缔，对承办者处以十万元以上三十万元以下的罚款。承办者擅自变更大型活动的时间、地点、内容或者擅自扩大大型活动的举办规模的，由公安机关处以一万元以上五万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_c0a529df17ad_29 := inBand 10000000 30000000
theorem rule_c0a529df17ad_29 (fen : Nat) :
    check_c0a529df17ad_29 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_c0a529df17ad_29 9999999, check_c0a529df17ad_29 10000000, check_c0a529df17ad_29 30000000, check_c0a529df17ad_29 30000001) =
    (false, true, true, false) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第十五条　经审查，房地产登记申请符合规定的，登记机构应当在本条例规定的期限内核准登记，颁发房地产权属证书；对不符合规定的，不予登记，并自受理申请之日起三十日内书面通知申请人。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_449cd5692bdf_15 := remaining .day 30
theorem rule_449cd5692bdf_15 (used : Nat) :
    (∃ r : Int, check_449cd5692bdf_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_449cd5692bdf_15 .day 29, check_449cd5692bdf_15 .day 30, check_449cd5692bdf_15 .day 31, check_449cd5692bdf_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第十六条　申请人对不予登记决定不服的，可以自收到通知书之日起十五日内向登记机构申请复审。
登记机构应当自收到复审申请书之日起十五日内，对登记申请重新审查，并作出复审决定。申请人对登记机构的复审决定不服的，可以自收到复审决定通知书之日起十五日内向市政府申请复议，或者依法向人民法院起诉。
日数余量 · 「自收到通知书之日起十五日内」
-/
def check_449cd5692bdf_16 := remaining .day 15
theorem rule_449cd5692bdf_16 (used : Nat) :
    (∃ r : Int, check_449cd5692bdf_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_449cd5692bdf_16 .day 14, check_449cd5692bdf_16 .day 15, check_449cd5692bdf_16 .day 16, check_449cd5692bdf_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第二十五条　初始登记申请经审查符合规定的，登记机构应当自受理申请之日起十五日内作出初步审定；登记机构认为需要公告的，予以公告，公告期为三十日；对初步审定无异议的，公告期满后，登记机构应予核准登记，并颁发房地产权属证书。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_449cd5692bdf_25 := remaining .day 15
theorem rule_449cd5692bdf_25 (used : Nat) :
    (∃ r : Int, check_449cd5692bdf_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_449cd5692bdf_25 .day 14, check_449cd5692bdf_25 .day 15, check_449cd5692bdf_25 .day 16, check_449cd5692bdf_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第二十六条　对初始登记公告的初步审定有异议的，登记机构应当自收到书面异议之日起十五日内将书面异议的副本送达登记申请人。登记申请人应当自收到书面异议副本之日起十五日内向登记机构作出书面答复；逾期不答复的，撤销初步审定。
登记机构对异议和登记申请人的答复应当进行调查核实，作出异议成立或者不成立的决定，并书面通知当事人。当事人对登记机构的决定不服的，可以自收到决定通知书之日起十五日内向市政府申请复议，或者依法向人民法院起诉。
日数余量 · 「自收到书面异议之日起十五日内」
-/
def check_449cd5692bdf_26 := remaining .day 15
theorem rule_449cd5692bdf_26 (used : Nat) :
    (∃ r : Int, check_449cd5692bdf_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_449cd5692bdf_26 .day 14, check_449cd5692bdf_26 .day 15, check_449cd5692bdf_26 .day 16, check_449cd5692bdf_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第二十七条　经初始登记的房地产权利，有下列情形之一，发生转移的，当事人应当自有关法律文件生效或者事实发生后，申请产权转移变更登记：
（一）买卖；
（二）赠与；
（三）交换；
（四）继承；
（五）分割；
（六）合并；
（七）依照人民法院判决、裁定、调解作出的转移变更；
（八）依照仲裁机构裁决、调解作出的转移变更；
（九）法律、法规规定的其他情形。
任一情形 · 「经初始登记的房地产权利，有下列情形之一，发生转移的，当事人应当自有关法律文件生效或者事实发生后，申请产权转移变更登记：」
-/
def check_449cd5692bdf_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_449cd5692bdf_27 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_449cd5692bdf_27 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_449cd5692bdf_27, and_assoc]
example : (check_449cd5692bdf_27 false false false false false false false false false, check_449cd5692bdf_27 false false false false false false false false true, check_449cd5692bdf_27 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第二十九条　产权转移变更登记申请经审查符合规定的，登记机构应当自受理申请之日起十五日内核准登记。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_449cd5692bdf_29 := remaining .day 15
theorem rule_449cd5692bdf_29 (used : Nat) :
    (∃ r : Int, check_449cd5692bdf_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_449cd5692bdf_29 .day 14, check_449cd5692bdf_29 .day 15, check_449cd5692bdf_29 .day 16, check_449cd5692bdf_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第三十条　有下列情形之一的，当事人应当自变更事实发生之日起申请房地产所有权变更登记：
（一）房地产用途经批准改变的；
（二）权利人姓名或者名称发生变化的；
（三）房地产坐落地址或者房地产名称发生变化的；
（四）房地产面积经批准改变的；
（五）房屋因倒塌、拆除、焚毁等灭失的。
任一情形 · 「有下列情形之一的，当事人应当自变更事实发生之日起申请房地产所有权变更登记：」
-/
def check_449cd5692bdf_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_449cd5692bdf_30 (x1 x2 x3 x4 x5 : Bool) :
    check_449cd5692bdf_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_449cd5692bdf_30, and_assoc]
example : (check_449cd5692bdf_30 false false false false false, check_449cd5692bdf_30 false false false false true, check_449cd5692bdf_30 true false false false false) =
    (false, true, true) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第三十四条　登记机构对申请人的预售登记申请进行审查，符合规定的，应当自受理申请之日起三十日内予以核准预售登记，并核发商品房预售许可证。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_449cd5692bdf_34 := remaining .day 30
theorem rule_449cd5692bdf_34 (used : Nat) :
    (∃ r : Int, check_449cd5692bdf_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_449cd5692bdf_34 .day 29, check_449cd5692bdf_34 .day 30, check_449cd5692bdf_34 .day 31, check_449cd5692bdf_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第三十五条　商品房预售人应当在预售合同签订之日起三十日内申请办理商品房预售合同登记备案。
日数余量 · 「三十日内」
-/
def check_449cd5692bdf_35 := remaining .day 30
theorem rule_449cd5692bdf_35 (used : Nat) :
    (∃ r : Int, check_449cd5692bdf_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_449cd5692bdf_35 .day 29, check_449cd5692bdf_35 .day 30, check_449cd5692bdf_35 .day 31, check_449cd5692bdf_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第三十七条　登记机构直接注销登记的，应当在十日内书面通知当事人，限期缴回房地产权属证书。当事人未在规定期限内缴回房地产权属证书的，登记机构可以公告作废。
日数余量 · 「十日内」
-/
def check_449cd5692bdf_37 := remaining .day 10
theorem rule_449cd5692bdf_37 (used : Nat) :
    (∃ r : Int, check_449cd5692bdf_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_449cd5692bdf_37 .day 9, check_449cd5692bdf_37 .day 10, check_449cd5692bdf_37 .day 11, check_449cd5692bdf_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文
第三十八条　有下列情形之一的，由登记机构撤销全部或者部分登记事项；有第（二）项行为的，登记机构并可处以一千元以上二万元以下的罚款：
（一）当事人对房地产不拥有合法权利的；
（二）当事人在申请登记时隐瞒真实情况或者伪造有关证件、文件，采取欺骗手段获准登记或者获取补发房地产权属证书的；
（三）登记机构审查有疏忽，核准登记不当的。
撤销登记决定应当书面通知当事人。
罚款区间 · 「一千元以上二万元以下的罚款」
-/
def check_449cd5692bdf_38 := inBand 100000 2000000
theorem rule_449cd5692bdf_38 (fen : Nat) :
    check_449cd5692bdf_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_449cd5692bdf_38 99999, check_449cd5692bdf_38 100000, check_449cd5692bdf_38 2000000, check_449cd5692bdf_38 2000001) =
    (false, true, true, false) := by decide

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文
第四十六条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_a7368e6db50d_46 := reached 20210301
theorem rule_a7368e6db50d_46 (d : Nat) (h : check_a7368e6db50d_46 d) (later : Nat) (le : d ≤ later) :
    check_a7368e6db50d_46 later := reached_later h le
example : ¬ check_a7368e6db50d_46 20210228 ∧ check_a7368e6db50d_46 20210301 := by
  unfold check_a7368e6db50d_46 reached
  decide

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文
第九条　在住宅小区和有住宅使用功能的楼宇设立的经营木材、石材、玻璃、金属等服务项目，不得从事加工服务。
违反规定的，由生态环境主管部门责令停止加工，并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6fe909cd165b_9 := inBand 100000 1000000
theorem rule_6fe909cd165b_9 (fen : Nat) :
    check_6fe909cd165b_9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6fe909cd165b_9 99999, check_6fe909cd165b_9 100000, check_6fe909cd165b_9 1000000, check_6fe909cd165b_9 1000001) =
    (false, true, true, false) := by decide

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文
第十四条　油烟必须通过专门的烟道排放，禁止向城市地下管网排放油烟。
违反规定，向城市地下管网排放油烟的，由城市管理和综合执法部门责令停止生产、经营、使用；拒不改正的，处五千元以上二万元以下的罚款；情节严重，危及城镇排水设施安全的，按照《城镇排水与污水处理条例》相关规定予以处罚。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_6fe909cd165b_14 := inBand 500000 2000000
theorem rule_6fe909cd165b_14 (fen : Nat) :
    check_6fe909cd165b_14 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6fe909cd165b_14 499999, check_6fe909cd165b_14 500000, check_6fe909cd165b_14 2000000, check_6fe909cd165b_14 2000001) =
    (false, true, true, false) := by decide

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文
第十五条　产生污水的餐饮场所必须设置隔油池或者其他污水处理设施。潲水及其他残渣废物必须妥善收集，由专业单位处理，不得排入城市地下管网或者随便倾倒。
修配加工场所产生的废油或者其他固体含油废物，不得排入城市地下管网或者随便倾倒，应当按有关标准自行处理或者由专业单位处理。
违反规定排放潲水、其他残渣废物、废油或者其他固体含油废物的，由城市管理和综合执法部门责令停止违法行为，并处一千元以上一万元以下的罚款；情节严重，危及城镇排水设施安全的，按照《城镇排水与污水处理条例》相关规定予以处罚。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_6fe909cd165b_15 := inBand 100000 1000000
theorem rule_6fe909cd165b_15 (fen : Nat) :
    check_6fe909cd165b_15 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6fe909cd165b_15 99999, check_6fe909cd165b_15 100000, check_6fe909cd165b_15 1000000, check_6fe909cd165b_15 1000001) =
    (false, true, true, false) := by decide

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文
第十七条　不得在经营活动中使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客。
违反规定的，由城市管理和综合执法部门责令改正，并处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_6fe909cd165b_17 := inBand 20000 100000
theorem rule_6fe909cd165b_17 (fen : Nat) :
    check_6fe909cd165b_17 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_6fe909cd165b_17 19999, check_6fe909cd165b_17 20000, check_6fe909cd165b_17 100000, check_6fe909cd165b_17 100001) =
    (false, true, true, false) := by decide

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文
第十八条　禁止在城市道路、人行天桥、地下通道等公共场所开展服务业流动经营。违反规定的，由城市管理和综合执法部门处五十元以上五百元以下的罚款，并可以没收其摆卖的物品和设施。
区人民政府可以根据行业、地段和交通条件规划特色经营街或者特色经营区，合理设定无固定经营场所摊贩管理模式。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_6fe909cd165b_18 := inBand 5000 50000
theorem rule_6fe909cd165b_18 (fen : Nat) :
    check_6fe909cd165b_18 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_6fe909cd165b_18 4999, check_6fe909cd165b_18 5000, check_6fe909cd165b_18 50000, check_6fe909cd165b_18 50001) =
    (false, true, true, false) := by decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文
第四十五条　各级人民政府及其档案行政管理部门对有下列情形之一的单位和个人予以表彰或者奖励：
（一）在档案、文件的收集、征集、整理、保护、开发、利用和现代化管理中成绩显著的；
（二）在档案宣传、教育、学术研究中作出重要贡献的；
（三）向国家捐赠重要、珍贵档案的；
（四）制止、举报、控告违反档案管理法律、法规行为，查处违法案件表现突出的；
（五）在其他方面对档案事业作出突出贡献的。
任一情形 · 「各级人民政府及其档案行政管理部门对有下列情形之一的单位和个人予以表彰或者奖励：」
-/
def check_fe9a5c343e04_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_fe9a5c343e04_45 (x1 x2 x3 x4 x5 : Bool) :
    check_fe9a5c343e04_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_fe9a5c343e04_45, and_assoc]
example : (check_fe9a5c343e04_45 false false false false false, check_fe9a5c343e04_45 false false false false true, check_fe9a5c343e04_45 true false false false false) =
    (false, true, true) := by decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文
第四十七条　损毁、丢失属于国家所有的档案、文件，或者擅自提供、抄录、复制、公布、销毁属于国家所有的档案、文件，或者涂改、伪造档案、文件的，由档案行政管理部门、有关主管部门责令限期改正，对直接负责的主管人员或者其他直接责任人员给予行政处分；造成损失的，按照档案、文件的价值赔偿损失；构成犯罪的，依法追究刑事责任。档案行政管理部门可以根据档案、文件损毁程度和情节轻重按以下规定给予处罚：
（一）所涉及的档案、文件属于短期保存的，对单位处以两千元以上三万元以下的罚款；对个人处以两百元以上三千元以下的罚款；
（二）所涉及的档案、文件属于长期保存的，对单位处以三万元以上五万元以下的罚款；对个人处以一千元以上五千元以下的罚款；
（三）所涉及的档案、文件属于永久保存的，对单位处以五万元以上十万元以下的罚款；对个人处以两千元以上一万元以下的罚款。
罚款区间 · 「两千元以上三万元以下的罚款」
-/
def check_fe9a5c343e04_47 := inBand 200000 3000000
theorem rule_fe9a5c343e04_47 (fen : Nat) :
    check_fe9a5c343e04_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (check_fe9a5c343e04_47 199999, check_fe9a5c343e04_47 200000, check_fe9a5c343e04_47 3000000, check_fe9a5c343e04_47 3000001) =
    (false, true, true, false) := by decide

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文
第四十三条　有下列情形之一的，由海事机构责令改正，并处以一千元以上五千元以下罚款，情节严重的，暂扣有关责任船员适任证书或者其他适任证件三个月：
（一）违反本条例第五条规定，船舶未遵守航行规定的；
（二）违反本条例第六条规定，不遵守船舶报告区管理规定的；
（三）违反本条例第七条规定，引航员未在规定地点登离船舶的；
（四）违反本条例第八条规定，船舶未按规定保持通信畅通的。
任一情形 · 「有下列情形之一的，由海事机构责令改正，并处以一千元以上五千元以下罚款，情节严重的，暂扣有关责任船员适任证书或者其他适任证件三个月：」
-/
def check_3c4dcfe661fa_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3c4dcfe661fa_43 (x1 x2 x3 x4 : Bool) :
    check_3c4dcfe661fa_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3c4dcfe661fa_43, and_assoc]
example : (check_3c4dcfe661fa_43 false false false false, check_3c4dcfe661fa_43 false false false true, check_3c4dcfe661fa_43 true false false false) =
    (false, true, true) := by decide

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文
第四十四条　违反本条例第九条的规定，船舶未按规定锚泊的，由海事机构责令改正，可处以五千元以上一万元以下的罚款；拒不改正的，予以强行拖离，因拖离发生的费用由船舶所有人或者经营人承担。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_3c4dcfe661fa_44 := inBand 500000 1000000
theorem rule_3c4dcfe661fa_44 (fen : Nat) :
    check_3c4dcfe661fa_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3c4dcfe661fa_44 499999, check_3c4dcfe661fa_44 500000, check_3c4dcfe661fa_44 1000000, check_3c4dcfe661fa_44 1000001) =
    (false, true, true, false) := by decide

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文
第四十七条　违反本条例第二十四条的规定，从事放网、养殖、种植、垂钓或者渔货交易等活动的，由海事机构责令限期改正，可处以两千元以上五千元以下的罚款；逾期不改正的，予以强制清除，清除费用由当事人承担。
罚款区间 · 「两千元以上五千元以下的罚款」
-/
def check_3c4dcfe661fa_47 := inBand 200000 500000
theorem rule_3c4dcfe661fa_47 (fen : Nat) :
    check_3c4dcfe661fa_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_3c4dcfe661fa_47 199999, check_3c4dcfe661fa_47 200000, check_3c4dcfe661fa_47 500000, check_3c4dcfe661fa_47 500001) =
    (false, true, true, false) := by decide

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文
第四十八条　违反本条例第三十四条的规定，非搜救成员单位的船舶、设施及其人员不服从搜救中心指挥的，由海事机构责令改正，并处以五千元以上一万元以下的罚款；情节严重的，暂扣有关责任船员适任证书或者其他适任证件三个月至六个月。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_3c4dcfe661fa_48 := inBand 500000 1000000
theorem rule_3c4dcfe661fa_48 (fen : Nat) :
    check_3c4dcfe661fa_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3c4dcfe661fa_48 499999, check_3c4dcfe661fa_48 500000, check_3c4dcfe661fa_48 1000000, check_3c4dcfe661fa_48 1000001) =
    (false, true, true, false) := by decide

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文
第四十九条　海上搜救成员单位违反本条例规定，有下列情形之一的，由市海上搜救中心予以通报，并建议其上级主管部门依照有关规定追究行政责任：
（一）接到海上搜救指令后，无正当理由不参加或者未及时参加海上搜救的；
（二）在海上搜救行动中不服从市搜救中心或者现场指挥的组织、协调、指挥的；
（三）擅自退出海上搜救行动的。
任一情形 · 「海上搜救成员单位违反本条例规定，有下列情形之一的，由市海上搜救中心予以通报，并建议其上级主管部门依照有关规定追究行政责任：」
-/
def check_3c4dcfe661fa_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3c4dcfe661fa_49 (x1 x2 x3 : Bool) :
    check_3c4dcfe661fa_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3c4dcfe661fa_49, and_assoc]
example : (check_3c4dcfe661fa_49 false false false, check_3c4dcfe661fa_49 false false true, check_3c4dcfe661fa_49 true false false) =
    (false, true, true) := by decide

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文
第三十五条　在港区水域内禁止下列行为：
（一）进行养殖、种植和捕捞活动；
（二）抛置或者排放有毒、有害物质；
（三）倾倒泥土、沙石、垃圾以及其他可能影响港池深度的行为；
（四）其他可能妨碍港口功能、安全的行为。
禁止行为 · 「在港区水域内禁止下列行为：」
-/
def check_4ad8bd349c7e_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4ad8bd349c7e_35 (x1 x2 x3 x4 : Bool) :
    check_4ad8bd349c7e_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4ad8bd349c7e_35, and_assoc]
example : (check_4ad8bd349c7e_35 false false false false, check_4ad8bd349c7e_35 false false false true, check_4ad8bd349c7e_35 true false false false) =
    (false, true, true) := by decide

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文
第三十八条　违反本条例规定，有下列行为之一的，由港口主管部门责令限期改正，没收违法所得；违法所得十万元以上的，并处违法所得二倍以上五倍以下的罚款；违法所得不足十万元的，处五万元以上二十万元以下的罚款：
（一）未经港口主管部门批准从事港口业务的；
（二）港口经营人超越批准范围、期限经营港口业务的。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_4ad8bd349c7e_38 := inBand 5000000 20000000
theorem rule_4ad8bd349c7e_38 (fen : Nat) :
    check_4ad8bd349c7e_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_4ad8bd349c7e_38 4999999, check_4ad8bd349c7e_38 5000000, check_4ad8bd349c7e_38 20000000, check_4ad8bd349c7e_38 20000001) =
    (false, true, true, false) := by decide

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文
第四十五条　违反本条例第八条的规定，经营人指派未取得上岗证的人员上岗的，由港口行政主管部门责令改正，处以五万元以上十万元以下的罚款；拒不改正的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0624062ffdf0_45 := inBand 5000000 10000000
theorem rule_0624062ffdf0_45 (fen : Nat) :
    check_0624062ffdf0_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0624062ffdf0_45 4999999, check_0624062ffdf0_45 5000000, check_0624062ffdf0_45 10000000, check_0624062ffdf0_45 10000001) =
    (false, true, true, false) := by decide

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文
第四十六条　违反本条例第十条规定的，由港口行政主管部门责令停止作业，没收违法所得；违法所得十万元以上的，并处以违法所得二倍以上五倍以下的罚款；违法所得不足十万元的，处以五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_0624062ffdf0_46 := inBand 5000000 20000000
theorem rule_0624062ffdf0_46 (fen : Nat) :
    check_0624062ffdf0_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_0624062ffdf0_46 4999999, check_0624062ffdf0_46 5000000, check_0624062ffdf0_46 20000000, check_0624062ffdf0_46 20000001) =
    (false, true, true, false) := by decide

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文
第五十条　违反本条例第二十七条的规定，进行废船拆解作业的，由有关主管部门责令停止作业，并处以一万元以上五万元以下的罚款；造成污染损害的，处以五万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_0624062ffdf0_50 := inBand 1000000 5000000
theorem rule_0624062ffdf0_50 (fen : Nat) :
    check_0624062ffdf0_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0624062ffdf0_50 999999, check_0624062ffdf0_50 1000000, check_0624062ffdf0_50 5000000, check_0624062ffdf0_50 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
