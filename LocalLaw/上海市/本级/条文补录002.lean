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

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文
第三十八条　地方金融组织妨害地方金融管理部门履行职责，拒绝、阻碍监督检查或者毁灭、转移相关材料的，由市地方金融监管部门责令限期改正，处一万元以上五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》予以处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_973b23b2ff80_38 := inBand 1000000 5000000
theorem rule_973b23b2ff80_38 (fen : Nat) :
    check_973b23b2ff80_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_973b23b2ff80_38 999999, check_973b23b2ff80_38 1000000, check_973b23b2ff80_38 5000000, check_973b23b2ff80_38 5000001) =
    (false, true, true, false) := by decide

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文
第四十条　违反本条例规定，有下列情形之一的，应当依法从轻或者减轻行政处罚：
（一）主动及时赔偿金融消费者和投资者损失的；
（二）主动消除或者减轻违法行为危害后果的；
（三）配合查处其他违法行为有立功表现的；
（四）其他依法应当从轻或者减轻行政处罚的。
任一情形 · 「违反本条例规定，有下列情形之一的，应当依法从轻或者减轻行政处罚：」
-/
def check_973b23b2ff80_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_973b23b2ff80_40 (x1 x2 x3 x4 : Bool) :
    check_973b23b2ff80_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_973b23b2ff80_40, and_assoc]
example : (check_973b23b2ff80_40 false false false false, check_973b23b2ff80_40 false false false true, check_973b23b2ff80_40 true false false false) =
    (false, true, true) := by decide

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文
第四十三条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_973b23b2ff80_43 := reached 20200701
theorem rule_973b23b2ff80_43 (d : Nat) (h : check_973b23b2ff80_43 d) (later : Nat) (le : d ≤ later) :
    check_973b23b2ff80_43 later := reached_later h le
example : ¬ check_973b23b2ff80_43 20200630 ∧ check_973b23b2ff80_43 20200701 := by
  unfold check_973b23b2ff80_43 reached
  decide

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文
第三十三条　违反本条例规定，有下列行为的，由市水务行政管理部门按照下列规定予以处理：
（一）违反第十五条第二款、第十六条第一款规定，侵占、损毁、损坏或者擅自拆除地面沉降防治设施的，责令停止违法行为，限期恢复原状或者采取补救措施，可以处五万元以下罚款。
（二）违反第十九条第三款规定，拒绝承担地下水回灌义务或者未完成规定回灌量的，责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_655bb45f217c_33 := inBand 1000000 10000000
theorem rule_655bb45f217c_33 (fen : Nat) :
    check_655bb45f217c_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_655bb45f217c_33 999999, check_655bb45f217c_33 1000000, check_655bb45f217c_33 10000000, check_655bb45f217c_33 10000001) =
    (false, true, true, false) := by decide

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文
第三十五条　违反本条例规定，有下列行为的，由市规划资源行政管理部门按照下列规定予以处理：
（一）违反第十五条第二款、第十六条第一款规定，侵占、损毁、损坏或者擅自拆除地面沉降监测设施的，责令停止违法行为，限期恢复原状或者采取补救措施，可以处五万元以下罚款；构成犯罪的，依法追究刑事责任。
（二）违反本条例第二十七条规定，未按照规定汇交监测资料的，责令限期改正；逾期不改正的，处一万元以上五万元以下罚款，并按照地质资料管理相关规定处理。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_655bb45f217c_35 := inBand 1000000 5000000
theorem rule_655bb45f217c_35 (fen : Nat) :
    check_655bb45f217c_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_655bb45f217c_35 999999, check_655bb45f217c_35 1000000, check_655bb45f217c_35 5000000, check_655bb45f217c_35 5000001) =
    (false, true, true, false) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第二十四条　城乡规划经批准后二十日内，组织编制机关应当通过政府网站或者其他途径将城乡规划向社会公布，但依法不予公开的除外。
任何单位和个人可以依法查阅经批准的城乡规划，组织编制机关应当为查阅提供便利。
日数余量 · 「二十日内」
-/
def check_f9563f9fdfd6_24 := remaining .day 20
theorem rule_f9563f9fdfd6_24 (used : Nat) :
    (∃ r : Int, check_f9563f9fdfd6_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_f9563f9fdfd6_24 .day 19, check_f9563f9fdfd6_24 .day 20, check_f9563f9fdfd6_24 .day 21, check_f9563f9fdfd6_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第二十九条　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当申请核发选址意见书，核定规划条件。规划行政管理部门受理申请后，应当在五个工作日内作出决定。选址意见书、用地预审意见合并办理的，应当在十个工作日内作出决定。
建设单位在选址意见书核发后满一年仍未取得建设用地规划许可证的，可以向规划行政管理部门申请延期，由规划行政管理部门决定是否准予延续。未申请延期的，选址意见书自行失效。
工作日数余量 · 「五个工作日内」
-/
def check_f9563f9fdfd6_29 := remaining .workday 5
theorem rule_f9563f9fdfd6_29 (used : Nat) :
    (∃ r : Int, check_f9563f9fdfd6_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f9563f9fdfd6_29 .workday 4, check_f9563f9fdfd6_29 .workday 5, check_f9563f9fdfd6_29 .workday 6, check_f9563f9fdfd6_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第三十一条　除本条例第二十九条、第三十条规定外的建设项目，建设单位或者个人应当向规划行政管理部门申请核定规划条件，规划行政管理部门应当在五个工作日内核定规划条件。
建设单位或者个人在规划条件核定后满一年仍未取得建设工程规划许可证、乡村建设规划许可证的，可以向规划行政管理部门申请延期，由规划行政管理部门决定是否准予延续。未申请延期的，核定规划条件的文件自行失效。
工作日数余量 · 「五个工作日内」
-/
def check_f9563f9fdfd6_31 := remaining .workday 5
theorem rule_f9563f9fdfd6_31 (used : Nat) :
    (∃ r : Int, check_f9563f9fdfd6_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f9563f9fdfd6_31 .workday 4, check_f9563f9fdfd6_31 .workday 5, check_f9563f9fdfd6_31 .workday 6, check_f9563f9fdfd6_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第三十二条　以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准或者备案后，建设单位应当申请办理建设用地规划许可证。规划行政管理部门受理申请后，应当在五个工作日内作出决定。
建设单位在申请前款规定的建设用地规划许可证时，可按照规定同步申请办理建设用地批准手续。
工作日数余量 · 「五个工作日内」
-/
def check_f9563f9fdfd6_32 := remaining .workday 5
theorem rule_f9563f9fdfd6_32 (used : Nat) :
    (∃ r : Int, check_f9563f9fdfd6_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f9563f9fdfd6_32 .workday 4, check_f9563f9fdfd6_32 .workday 5, check_f9563f9fdfd6_32 .workday 6, check_f9563f9fdfd6_32 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第三十五条　在国有土地上进行建设的，建设单位或者个人应当向规划行政管理部门申请办理建设工程规划许可证。
申请办理建设工程规划许可证，应当提交使用土地的有关证明文件、建设工程设计方案等材料；规划行政管理部门应当在三十个工作日内提出建设工程设计方案审核意见。经审定的建设工程设计方案的总平面图，规划行政管理部门应当予以公布。
建设单位或者个人应当根据经审定的建设工程设计方案编制建设项目施工图设计文件，并在建设工程设计方案审定后六个月内，将施工图设计文件的规划部分提交规划行政管理部门。符合经审定的建设工程设计方案的，规划行政管理部门应当在收到施工图设计文件规划部分后的二十个工作日内，核发建设工程规划许可证。
建设单位或者个人在建设工程规划许可证核发后满一年仍未开工的，可以向规划行政管理部门申请延期，由规划行政管理部门决定是否准予延续。未申请延期的，建设工程规划许可证自行失效。国有土地使用权出让合同对开工时间另有约定的，从其约定。
工作日数余量 · 「三十个工作日内」
-/
def check_f9563f9fdfd6_35 := remaining .workday 30
theorem rule_f9563f9fdfd6_35 (used : Nat) :
    (∃ r : Int, check_f9563f9fdfd6_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_f9563f9fdfd6_35 .workday 29, check_f9563f9fdfd6_35 .workday 30, check_f9563f9fdfd6_35 .workday 31, check_f9563f9fdfd6_35 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第三十九条　需要临时使用国有建设用地进行建设的，建设单位应当申请临时建设用地规划许可证。规划行政管理部门受理申请后，应当在五个工作日内作出决定。经审核，建设用地不影响控制性详细规划和近期建设规划实施，以及公共卫生、公共安全、公共交通和市容景观的，核发临时建设用地规划许可证。
建设单位在申请临时建设用地规划许可证时，可按照规定同步申请办理临时建设用地批准手续。
临时建设用地规划许可证的有效期与临时建设用地批准文件的期限一致。
工作日数余量 · 「五个工作日内」
-/
def check_f9563f9fdfd6_39 := remaining .workday 5
theorem rule_f9563f9fdfd6_39 (used : Nat) :
    (∃ r : Int, check_f9563f9fdfd6_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f9563f9fdfd6_39 .workday 4, check_f9563f9fdfd6_39 .workday 5, check_f9563f9fdfd6_39 .workday 6, check_f9563f9fdfd6_39 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第四十条　进行临时建筑物、构筑物、道路或者管线建设的，建设单位或者个人应当申请临时建设工程规划许可证。规划行政管理部门受理申请后，应当在五个工作日内作出决定。经审核，临时建设不影响控制性详细规划和近期建设规划的实施，以及公共卫生、公共安全、公共交通和市容景观的，核发临时建设工程规划许可证。
临时建设工程规划许可证的有效期不超过两年，可以申请延期一次，但延期不超过一年。涉及临时建设用地的，临时建设工程规划许可证的有效期应当与临时建设用地批准文件的期限一致。
建设单位或者个人应当在临时建设工程规划许可证有效期届满前自行拆除临时建筑。
工作日数余量 · 「五个工作日内」
-/
def check_f9563f9fdfd6_40 := remaining .workday 5
theorem rule_f9563f9fdfd6_40 (used : Nat) :
    (∃ r : Int, check_f9563f9fdfd6_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f9563f9fdfd6_40 .workday 4, check_f9563f9fdfd6_40 .workday 5, check_f9563f9fdfd6_40 .workday 6, check_f9563f9fdfd6_40 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第四十二条　新建、改建、扩建建设项目现场放样后，建设单位或者个人应当按照规定通知规划行政管理部门复验，并报告开工日期。
规划行政管理部门应当进行现场检查，经复验无误后方可准予开工。规划行政管理部门应当在接到通知后的五个工作日内复验完毕。
工作日数余量 · 「五个工作日内」
-/
def check_f9563f9fdfd6_42 := remaining .workday 5
theorem rule_f9563f9fdfd6_42 (used : Nat) :
    (∃ r : Int, check_f9563f9fdfd6_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f9563f9fdfd6_42 .workday 4, check_f9563f9fdfd6_42 .workday 5, check_f9563f9fdfd6_42 .workday 6, check_f9563f9fdfd6_42 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第四十三条　建设单位或者个人完成基地内建筑、道路、绿化、公共设施等建设后，应当向规划行政管理部门提交竣工图和竣工测绘报告等资料，申请竣工规划验收。
规划行政管理部门受理申请后，应当在十五个工作日内验收完毕。经审核，建设项目按照规划许可的要求全面完成建设，并已拆除基地内临时建筑和不准予保留的旧建筑的，应当核发竣工规划验收合格证。不符合竣工验收条件的，不予通过验收并提出书面整改意见。
工作日数余量 · 「十五个工作日内」
-/
def check_f9563f9fdfd6_43 := remaining .workday 15
theorem rule_f9563f9fdfd6_43 (used : Nat) :
    (∃ r : Int, check_f9563f9fdfd6_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f9563f9fdfd6_43 .workday 14, check_f9563f9fdfd6_43 .workday 15, check_f9563f9fdfd6_43 .workday 16, check_f9563f9fdfd6_43 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文
第二十二条　城管执法部门以及街道办事处、乡镇人民政府应当妥善保管扣押物品，不得使用或者损毁，属非法物品的，移送有关部门处理。
被扣押的物品易腐烂、变质的，城管执法部门以及街道办事处、乡镇人民政府应当通知当事人在二日内到指定地点接受处理；逾期不接受处理的，可以在登记后拍卖、变卖；无法拍卖、变卖的，可以在留存证据后销毁。
解除扣押后，城管执法部门以及街道办事处、乡镇人民政府应当通知当事人及时认领。当事人逾期不认领或者当事人难以查明的，城管执法部门以及街道办事处、乡镇人民政府应当及时发布认领公告，自公告发布之日起六十日内无人认领的，城管执法部门以及街道办事处、乡镇人民政府可以采取拍卖、变卖等方式妥善处置，拍卖、变卖所得款项应当依照规定上缴国库。
日数余量 · 「自公告发布之日起六十日内」
-/
def check_36f69333fd7f_22 := remaining .day 60
theorem rule_36f69333fd7f_22 (used : Nat) :
    (∃ r : Int, check_36f69333fd7f_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_36f69333fd7f_22 .day 59, check_36f69333fd7f_22 .day 60, check_36f69333fd7f_22 .day 61, check_36f69333fd7f_22 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文
第二十六条　城管执法部门以及街道办事处、乡镇人民政府应当自行政处罚案件立案之日起九十日内作出行政处罚决定；因案情复杂等原因，不能在规定期限内作出行政处罚决定的，经城管执法部门或者街道办事处、乡镇人民政府负责人批准，可以延长三十日；案情特别复杂或者有其他特殊情况，经延期仍不能作出处罚决定的，应当由城管执法部门或者街道办事处、乡镇人民政府负责人集体讨论决定是否继续延期，决定继续延期的，延长期限最多不得超过六十日。法律、法规、规章另有规定的除外。
日数余量 · 「自行政处罚案件立案之日起九十日内」
-/
def check_36f69333fd7f_26 := remaining .day 90
theorem rule_36f69333fd7f_26 (used : Nat) :
    (∃ r : Int, check_36f69333fd7f_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_36f69333fd7f_26 .day 89, check_36f69333fd7f_26 .day 90, check_36f69333fd7f_26 .day 91, check_36f69333fd7f_26 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文
第二十七条　城管执法部门以及街道办事处、乡镇人民政府应当建立违法行为举报制度，并向社会公布全市统一的举报电话及其他联系方式。
城管执法部门以及街道办事处、乡镇人民政府收到举报后，应当及时核查，并在五个工作日内将核查情况告知举报人；对不属于本单位职责范围的，应当向举报人说明情况，并在三个工作日内移送有关部门处理。
城管执法部门以及街道办事处、乡镇人民政府应当为举报人保密。
工作日数余量 · 「五个工作日内」
-/
def check_36f69333fd7f_27 := remaining .workday 5
theorem rule_36f69333fd7f_27 (used : Nat) :
    (∃ r : Int, check_36f69333fd7f_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_36f69333fd7f_27 .workday 4, check_36f69333fd7f_27 .workday 5, check_36f69333fd7f_27 .workday 6, check_36f69333fd7f_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第十三条　本市中心城、新城、中心镇范围内的城市道路上不得新建架空线。
前款规定范围内的城市道路扩建、改建、大修时，沿途已建架空线应当同步埋设入地。因没有地下管位架空线无法埋设入地需要保留的，管线产权单位应当向市建设行政管理部门提出申请，经市建设行政管理部门审核同意，可暂时予以保留。市建设行政管理部门应当自受理申请之日起二十日内作出同意或者不同意的决定。暂时保留的架空线在条件具备时，应当及时埋设入地。
因建设工程施工或者举办重大活动等原因需要在本条第一款规定范围内的城市道路上架设临时架空线的，应当事先将临时架空线架设方案报市建设行政管理部门或者区、县市政工程管理部门备案。建设工程施工或者重大活动结束后十五日内，架设单位应当拆除临时架空线，恢复城市道路原状。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_228b198d9dc6_13 := remaining .day 20
theorem rule_228b198d9dc6_13 (used : Nat) :
    (∃ r : Int, check_228b198d9dc6_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_228b198d9dc6_13 .day 19, check_228b198d9dc6_13 .day 20, check_228b198d9dc6_13 .day 21, check_228b198d9dc6_13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第二十条　城市道路范围内禁止下列行为：
（一）车辆载物拖刮路面；
（二）建设永久性的建筑物或者构筑物；
（三）沿路建筑物底层向外开门、窗占用道路；
（四）占用桥面、隧道堆物、设摊，占用道路堆放超过道路限载的重物；
（五）直接在路面拌和混凝土等有损道路的各种作业；
（六）利用桥梁、隧道进行牵拉、吊装等施工作业；
（七）挪动、毁损窨井盖等城市道路附属设施；
（八）法律、行政法规规定的其他损害、侵占城市道路的行为。
禁止行为 · 「城市道路范围内禁止下列行为：」
-/
def check_228b198d9dc6_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_228b198d9dc6_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_228b198d9dc6_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_228b198d9dc6_20, and_assoc]
example : (check_228b198d9dc6_20 false false false false false false false false, check_228b198d9dc6_20 false false false false false false false true, check_228b198d9dc6_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第二十一条　禁止擅自占用城市道路。因建设工程施工、沿街建筑物或者构筑物维修，以及经市或者区、县人民政府批准举办重大活动，确需临时占用城市道路的，应当向市市管处或者区、县市政工程管理部门提出申请。市市管处或者区、县市政工程管理部门应当按照临时占路控制总量进行审核，并在受理申请之日起十五日内作出同意或者不同意的决定。影响交通安全的，还应当征得公安交通管理部门同意。
临时占路控制总量，由市建设行政管理部门确定并定期公布。
经批准临时占用城市道路的，应当按规定缴纳临时占路费。临时占路费上缴财政，用于城市道路的养护、维修和管理。
日数余量 · 「十五日内」
-/
def check_228b198d9dc6_21 := remaining .day 15
theorem rule_228b198d9dc6_21 (used : Nat) :
    (∃ r : Int, check_228b198d9dc6_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_228b198d9dc6_21 .day 14, check_228b198d9dc6_21 .day 15, check_228b198d9dc6_21 .day 16, check_228b198d9dc6_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第二十四条　禁止擅自挖掘城市道路。因建设工程施工，确需挖掘城市道路的，应当向市市管处或者区、县市政工程管理部门提出申请，并提供下列材料：
（一）建设工程规划许可证；
（二）施工组织设计方案；
（三）最大限度减少对交通影响、保障通行安全的交通组织方案；
（四）掘路工程修复方案。
市市管处或者区、县市政工程管理部门应当按照掘路控制总量、综合掘路计划进行审核，并自受理申请之日起二十日内作出同意或者不同意的决定。影响交通安全的，还应当征得公安交通管理部门同意。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_228b198d9dc6_24 := remaining .day 20
theorem rule_228b198d9dc6_24 (used : Nat) :
    (∃ r : Int, check_228b198d9dc6_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_228b198d9dc6_24 .day 19, check_228b198d9dc6_24 .day 20, check_228b198d9dc6_24 .day 21, check_228b198d9dc6_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第二十七条　禁止擅自占用城市道路人行道（以下简称人行道）设置各类设施。
占用人行道设置交通标杆、路灯杆、电杆、消火栓、邮筒、废物箱、公共交通站牌、道路停车场计费表的，设置单位应当在设置前征求市市管处或者区、县市政工程管理部门对设置方案的意见，共同确定设置位置。城市道路新建、改建、扩建时，需要设置上述设施的，设置单位应当同步设置。
占用人行道设置公共交通站亭、出租车扬招牌、电话亭、书报亭、非机动车停放亭（点）、阅报栏、流动厕所等设施的，应当在宽度大于三米的人行道上设置，且应当保证设置设施后的人行道通行宽度不小于一点八米。设置单位应当向市市管处或者区、县市政工程管理部门提出申请，提供设施设置规划方案和管理方案，经批准后方可设置。市市管处或者区、县市政工程管理部门应当自受理申请之日起二十日内作出同意或者不同意的决定。
占用人行道设置广告牌的，应当遵守户外广告设施设置的有关规定，不得影响城市道路通行和安全。禁止占用宽度小于三米的人行道设置广告牌。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_228b198d9dc6_27 := remaining .day 20
theorem rule_228b198d9dc6_27 (used : Nat) :
    (∃ r : Int, check_228b198d9dc6_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_228b198d9dc6_27 .day 19, check_228b198d9dc6_27 .day 20, check_228b198d9dc6_27 .day 21, check_228b198d9dc6_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第三十二条　禁止擅自依附桥梁、隧道架设管线。需要依附桥梁、隧道架设管线的，应当向市市管处或者区、县市政工程管理部门提出申请，经批准后方可架设。申请人应当提供相应的建设工程规划许可证、建筑工程施工许可证、施工组织设计方案、安全评估报告、管线架设设计图纸、事故预　　警和应急抢救方案以及桥梁、隧道专家审查委员会的审查意见。市市管处或者区、县市政工程管理部门应当自受理申请之日起十五日内作出同意或者不同意的决定。
管线产权单位应当对依附桥梁、隧道架设的管线进行定期检查，确保安全。桥梁、隧道改建、扩建时，管线产权单位应当及时拆除或者迁移其依附桥梁、隧道架设的管线。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_228b198d9dc6_32 := remaining .day 15
theorem rule_228b198d9dc6_32 (used : Nat) :
    (∃ r : Int, check_228b198d9dc6_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_228b198d9dc6_32 .day 14, check_228b198d9dc6_32 .day 15, check_228b198d9dc6_32 .day 16, check_228b198d9dc6_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第三十四条　市市管处或者区、县市政工程管理部门应当按照桥梁、隧道的安全保护要求，确定桥梁、隧道的安全保护区域。
在桥梁、隧道安全保护区域内从事河道疏浚、河道挖掘、建筑打桩、地下管道顶进、爆破、基坑开挖等作业的，应当制定安全保护措施，向市市管处或者区、县市政工程管理部门提出申请，并提交安全保护方案，经批准后方可实施。市市管处或者区、县市政工程管理部门应当自受理申请之日起十五日内作出同意或者不同意的决定。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_228b198d9dc6_34 := remaining .day 15
theorem rule_228b198d9dc6_34 (used : Nat) :
    (∃ r : Int, check_228b198d9dc6_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_228b198d9dc6_34 .day 14, check_228b198d9dc6_34 .day 15, check_228b198d9dc6_34 .day 16, check_228b198d9dc6_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第四十一条　违反本条例第十三条第二款规定，架空线应当埋设入地而拒不埋设入地的，由市建设行政管理部门责令限期改正；逾期不改正的，处三千元以上三万元以下的罚款。
违反本条例第十三条第三款规定，架设临时架空线未报备案的，由市建设行政管理部门或者区、县市政工程管理部门责令限期改正；逾期不改正的，可以处二百元以上二千元以下的罚款。
违反本条例第十三条第三款规定，未在规定期限内拆除临时架空线的，由市建设行政管理部门或者区、县市政工程管理部门责令限期改正，并可以处五百元以上五千元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_228b198d9dc6_41 := inBand 300000 3000000
theorem rule_228b198d9dc6_41 (fen : Nat) :
    check_228b198d9dc6_41 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_228b198d9dc6_41 299999, check_228b198d9dc6_41 300000, check_228b198d9dc6_41 3000000, check_228b198d9dc6_41 3000001) =
    (false, true, true, false) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第四十二条　违反本条例第二十条规定，在城市道路范围内从事禁止行为的，由市市管处或者区、县市政工程管理部门责令限期改正，并可以处二千元以上二万元以下的罚款。
违反本条例第二十条规定，在城市道路范围内从事禁止行为，其他法规有处罚规定的，由相关部门依照其他法规予以处罚。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_228b198d9dc6_42 := inBand 200000 2000000
theorem rule_228b198d9dc6_42 (fen : Nat) :
    check_228b198d9dc6_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_228b198d9dc6_42 199999, check_228b198d9dc6_42 200000, check_228b198d9dc6_42 2000000, check_228b198d9dc6_42 2000001) =
    (false, true, true, false) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第四十三条　违反本条例规定，有下列行为之一的，由市市管处或者区、县市政工程管理部门责令限期改正；逾期不改正，未造成城市道路损坏的，处五百元以上五千元以下的罚款；造成城市道路损坏的，处五千元以上二万元以下或者修复费三至五倍的罚款：
（一）违反本条例第二十六条第一款规定，未按照技术规范和规程施工的；
（二）违反本条例第二十七条第一款、第三款规定，擅自占用人行道设置设施的；
（三）违反本条例第二十八条第二款、第三款规定，未及时拆除、迁移设施或者未及时恢复城市道路原状的；
（四）违反本条例第二十九条规定，未加固城市道路的；
（五）违反本条例第三十二条第一款规定，擅自依附桥梁、隧道架设管线的；
（六）违反本条例第三十四条第二款规定，擅自在桥梁、隧道安全保护区域内作业的。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_228b198d9dc6_43 := inBand 50000 500000
theorem rule_228b198d9dc6_43 (fen : Nat) :
    check_228b198d9dc6_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_228b198d9dc6_43 49999, check_228b198d9dc6_43 50000, check_228b198d9dc6_43 500000, check_228b198d9dc6_43 500001) =
    (false, true, true, false) := by decide

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文
第五十一条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_c9d2e14e3855_51 := reached 20201101
theorem rule_c9d2e14e3855_51 (d : Nat) (h : check_c9d2e14e3855_51 d) (later : Nat) (le : d ≤ later) :
    check_c9d2e14e3855_51 later := reached_later h le
example : ¬ check_c9d2e14e3855_51 20201031 ∧ check_c9d2e14e3855_51 20201101 := by
  unfold check_c9d2e14e3855_51 reached
  decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第七十六条　违反本条例第十八条规定，无排污许可证排放重点大气污染物或者排放重点大气污染物超过排放总量指标的，由市或者区生态环境部门责令改正或者限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，由市或者区生态环境部门报请同级人民政府责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_8cf39f0bccc5_76 := inBand 10000000 100000000
theorem rule_8cf39f0bccc5_76 (fen : Nat) :
    check_8cf39f0bccc5_76 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_8cf39f0bccc5_76 9999999, check_8cf39f0bccc5_76 10000000, check_8cf39f0bccc5_76 100000000, check_8cf39f0bccc5_76 100000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第七十八条　违反本条例第二十四条第一款规定，大气污染物处理设施未保持正常使用的，由市或者区生态环境部门责令改正或者限制生产、停产整治，处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第二十四条第二款规定，大气污染物处理设施因维修、故障等原因不能正常使用，未按照规定及时报告的，由市或者区生态环境部门责令改正或者限制生产、停产整治，处一万元以上五万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_8cf39f0bccc5_78 := inBand 10000000 100000000
theorem rule_8cf39f0bccc5_78 (fen : Nat) :
    check_8cf39f0bccc5_78 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_8cf39f0bccc5_78 9999999, check_8cf39f0bccc5_78 10000000, check_8cf39f0bccc5_78 100000000, check_8cf39f0bccc5_78 100000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第七十九条　违反本条例第二十五条第二款规定，接受委托的第三方机构，未按照法律、法规和相关技术规范的要求实施污染治理，或者在实施污染治理中弄虚作假的，由市或者区生态环境部门和其他负有环境保护监督管理职责的部门责令停业整顿，处十万元以上五十万元以下罚款，并对其主要负责人处一万元以上十万元以下罚款。对造成的环境污染和生态破坏负有责任的，除依照有关法律、法规规定予以处罚外，还应当与造成环境污染和生态破坏的其他责任者承担连带责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_8cf39f0bccc5_79 := inBand 10000000 50000000
theorem rule_8cf39f0bccc5_79 (fen : Nat) :
    check_8cf39f0bccc5_79 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_8cf39f0bccc5_79 9999999, check_8cf39f0bccc5_79 10000000, check_8cf39f0bccc5_79 50000000, check_8cf39f0bccc5_79 50000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第八十条　违反本条例第二十六条第二款规定，未制订应急预案的，由市或者区生态环境部门责令改正；对拒不制订应急预案的单位，可以处二千元以上一万元以下罚款，并可以建议有关部门对直接负责的主管人员和其他直接责任人员给予行政处分。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_8cf39f0bccc5_80 := inBand 200000 1000000
theorem rule_8cf39f0bccc5_80 (fen : Nat) :
    check_8cf39f0bccc5_80 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8cf39f0bccc5_80 199999, check_8cf39f0bccc5_80 200000, check_8cf39f0bccc5_80 1000000, check_8cf39f0bccc5_80 1000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第八十一条　有关单位违反本条例第二十九条第三款规定，拒不执行暂停或限制生产措施的，由市或者区生态环境部门处二万元以上二十万元以下罚款；拒不执行扬尘管控措施的，由建设、交通、房屋等有关行政管理部门或城管执法部门依据各自职责处一万元以上十万元以下罚款；拒不执行机动车管控、禁止燃放烟花爆竹措施的，由公安机关依照有关规定予以处罚。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_8cf39f0bccc5_81 := inBand 2000000 20000000
theorem rule_8cf39f0bccc5_81 (fen : Nat) :
    check_8cf39f0bccc5_81 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8cf39f0bccc5_81 1999999, check_8cf39f0bccc5_81 2000000, check_8cf39f0bccc5_81 20000000, check_8cf39f0bccc5_81 20000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第八十二条　违反本条例第三十二条第一款、第二款规定，未按照规定配置、使用大气污染物排放在线监测设备或者拒绝纳入统一监测网络，或者未保持在线监测设备正常运行的，由市或者区生态环境部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_8cf39f0bccc5_82 := inBand 2000000 20000000
theorem rule_8cf39f0bccc5_82 (fen : Nat) :
    check_8cf39f0bccc5_82 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8cf39f0bccc5_82 1999999, check_8cf39f0bccc5_82 2000000, check_8cf39f0bccc5_82 20000000, check_8cf39f0bccc5_82 20000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第八十四条　违反本条例第三十六条第三款、第六十二条第四款规定，在市人民政府规定的期限届满后继续使用高污染燃料的，由市或区生态环境部门责令拆除或者没收燃用高污染燃料的设施，处二万元以上二十万元以下罚款。
违反本条例第三十六条第四款规定，使用燃料不符合国家和本市规定的有关强制性标准和要求的，由市或者区生态环境部门责令改正，处货值金额一倍以上三倍以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_8cf39f0bccc5_84 := inBand 2000000 20000000
theorem rule_8cf39f0bccc5_84 (fen : Nat) :
    check_8cf39f0bccc5_84 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8cf39f0bccc5_84 1999999, check_8cf39f0bccc5_84 2000000, check_8cf39f0bccc5_84 20000000, check_8cf39f0bccc5_84 20000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第八十五条　违反本条例第三十七条第二款规定，锅炉、窑炉以及单位使用的或者经营性的炉灶等设施排放明显可见黑烟的，由市或者区生态环境部门责令改正，可以处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_8cf39f0bccc5_85 := inBand 500000 5000000
theorem rule_8cf39f0bccc5_85 (fen : Nat) :
    check_8cf39f0bccc5_85 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8cf39f0bccc5_85 499999, check_8cf39f0bccc5_85 500000, check_8cf39f0bccc5_85 5000000, check_8cf39f0bccc5_85 5000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第八十六条　违反本条例第三十九条第一款、第五款规定，在本市行驶的机动车向大气排放污染物超过规定的排放标准或者排放明显可见黑烟的，由公安交通管理部门暂扣车辆行驶证，责令维修，可以处二百元以上二千元以下罚款；维修后经有资质的检测单位检测符合排放标准的，发还车辆行驶证。
违反本条例第三十九条第一款、第五款规定，在本市行驶的机动船向大气排放污染物超过规定的排放标准或者排放明显可见黑烟的，由海事部门责令改正，可以处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8cf39f0bccc5_86 := inBand 20000 200000
theorem rule_8cf39f0bccc5_86 (fen : Nat) :
    check_8cf39f0bccc5_86 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8cf39f0bccc5_86 19999, check_8cf39f0bccc5_86 20000, check_8cf39f0bccc5_86 200000, check_8cf39f0bccc5_86 200001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第九十条　违反本条例第四十三条第二款规定，机动车排放检验机构不按规定的检验方法和技术规范进行检验，伪造机动车排放检验结果或者出具虚假排放检验报告的，由市或者区生态环境部门没收违法所得，处十万元以上五十万元以下罚款；情节严重的，由负责资质认定的部门取消其检验资格。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_8cf39f0bccc5_90 := inBand 10000000 50000000
theorem rule_8cf39f0bccc5_90 (fen : Nat) :
    check_8cf39f0bccc5_90 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_8cf39f0bccc5_90 9999999, check_8cf39f0bccc5_90 10000000, check_8cf39f0bccc5_90 50000000, check_8cf39f0bccc5_90 50000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第九十二条　违反本条例第四十五条第二款规定，高污染的道路运输车辆在本市从事道路运输经营的，由交通行政管理部门责令改正，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8cf39f0bccc5_92 := inBand 20000 200000
theorem rule_8cf39f0bccc5_92 (fen : Nat) :
    check_8cf39f0bccc5_92 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8cf39f0bccc5_92 19999, check_8cf39f0bccc5_92 20000, check_8cf39f0bccc5_92 200000, check_8cf39f0bccc5_92 200001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第九十四条　违反本条例第四十八条第二款规定，在本市生产、销售不符合规定标准的机动车船、非道路移动机械用燃料的，由市场监督管理部门按照职责责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下的罚款。进口不符合规定标准的机动车船和非道路移动机械用燃料的，由海关责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下的罚款；构成走私的，由海关依法处罚。
违反本条例第四十八条第三款规定，自备的燃料不符合规定标准的，由生态环境部门、海事部门按照职责分工责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8cf39f0bccc5_94 := inBand 1000000 10000000
theorem rule_8cf39f0bccc5_94 (fen : Nat) :
    check_8cf39f0bccc5_94 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8cf39f0bccc5_94 999999, check_8cf39f0bccc5_94 1000000, check_8cf39f0bccc5_94 10000000, check_8cf39f0bccc5_94 10000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第九十五条　违反本条例第五十二条第一款、第五款规定，单位违反挥发性有机物排放标准、技术规范进行运行管理的，由市或者区生态环境部门责令改正，可以处五千元以上五万元以下罚款。
违反本条例第五十二条第二款、第三款、第四款规定，未配备或者未正常使用挥发性有机物回收装置，或者未在密闭空间或者设备中进行产生含挥发性有机物废气的生产经营活动，或者未设置废气收集和处理系统，或者发生泄漏未按照规定及时修复的，由生态环境部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_8cf39f0bccc5_95 := inBand 500000 5000000
theorem rule_8cf39f0bccc5_95 (fen : Nat) :
    check_8cf39f0bccc5_95 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8cf39f0bccc5_95 499999, check_8cf39f0bccc5_95 500000, check_8cf39f0bccc5_95 5000000, check_8cf39f0bccc5_95 5000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第九十六条　违反本条例第五十三条第二款规定，废弃物焚烧炉排放大气污染物超过规定的排放标准或排放总量指标的，由市或者区生态环境部门责令改正或者限制生产、停产整治，处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_8cf39f0bccc5_96 := inBand 10000000 100000000
theorem rule_8cf39f0bccc5_96 (fen : Nat) :
    check_8cf39f0bccc5_96 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_8cf39f0bccc5_96 9999999, check_8cf39f0bccc5_96 10000000, check_8cf39f0bccc5_96 100000000, check_8cf39f0bccc5_96 100000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第九十七条　违反本条例第五十四条第一款规定，露天焚烧秸秆、枯枝落叶等产生烟尘的物质的，由生态环境部门责令改正，可以处五百元以上二千元以下罚款；露天焚烧沥青、油毡、橡胶、塑料、垃圾、皮革等产生有毒有害、恶臭或强烈异味气体物质的，由生态环境部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8cf39f0bccc5_97 := inBand 1000000 10000000
theorem rule_8cf39f0bccc5_97 (fen : Nat) :
    check_8cf39f0bccc5_97 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8cf39f0bccc5_97 999999, check_8cf39f0bccc5_97 1000000, check_8cf39f0bccc5_97 10000000, check_8cf39f0bccc5_97 10000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第九十八条　违反本条例第五十五条第二款规定，施工单位未采取有效防尘措施的，由工程有关行政管理部门责令改正，处一万元以上十万元以下罚款。
违反本条例第五十六条第一款规定，运输车辆未采用密闭化措施，或者在运输过程中物料泄露、散落、飞扬的，由公安交通管理部门或者绿化市容行政管理部门依照有关法律、法规处理。
违反本条例第五十六条第二款规定，船舶未采取覆盖措施的，由海事部门责令改正，处一万元以上十万元以下罚款。
违反本条例第五十七条规定，港口、码头及其堆场未采取有效扬尘防治措施的，由交通行政管理部门责令改正，处一万元以上十万元以下罚款；露天仓库和其他堆场未采取有效扬尘防治措施的，由生态环境部门责令改正，处一万元以上十万元以下罚款；混凝土搅拌站未采取有效扬尘防治措施的，由建设行政管理部门责令改正，处一万元以上十万元以下罚款。
违反本条例第五十八条、第五十九条规定，未按照规范进行清扫保洁作业，以及未按照规范进行植物栽种和养护作业的，由绿化市容行政管理部门责令改正，处一千元以上一万元以下罚款。
违反本条例第六十条第一项规定，单位未按照规定进行绿化或者铺装的，由生态环境部门责令改正，处一千元以上一万元以下罚款。
违反本条例第六十条第二项规定，建设单位未按照规定进行覆盖、绿化或者铺装的，由建设行政管理部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
有本条第一款至第四款规定的情形，拒不改正的，由有关行政管理部门责令停工整治或者停业整治；有本条第五款、第六款规定的情形，致使大气环境受到污染，情节严重的，由有关行政管理部门处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8cf39f0bccc5_98 := inBand 1000000 5000000
theorem rule_8cf39f0bccc5_98 (fen : Nat) :
    check_8cf39f0bccc5_98 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8cf39f0bccc5_98 999999, check_8cf39f0bccc5_98 1000000, check_8cf39f0bccc5_98 5000000, check_8cf39f0bccc5_98 5000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第九十九条　违反本条例第六十一条规定，在人口集中地区和其他需要特殊保护的区域内，贮存、加工、制造或者使用产生强烈异味、恶臭气体的物质，造成周围环境污染的，由市或者区生态环境部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
违反本条例第六十二条第一款、第二款规定，饮食服务业的经营者未按照规定安装油烟净化和异味处理设施或在线监控设施、未保持设施正常运行或者未定期对油烟净化或异味处理设施进行清洗维护并保存记录的，由市或者区生态环境部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8cf39f0bccc5_99 := inBand 1000000 10000000
theorem rule_8cf39f0bccc5_99 (fen : Nat) :
    check_8cf39f0bccc5_99 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8cf39f0bccc5_99 999999, check_8cf39f0bccc5_99 1000000, check_8cf39f0bccc5_99 10000000, check_8cf39f0bccc5_99 10000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第一百条　违反本条例第六十三条规定，作业单位和个人无组织排放粉尘或者废气的，由市或者区生态环境部门责令改正；拒不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_8cf39f0bccc5_100 := inBand 500000 5000000
theorem rule_8cf39f0bccc5_100 (fen : Nat) :
    check_8cf39f0bccc5_100 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8cf39f0bccc5_100 499999, check_8cf39f0bccc5_100 500000, check_8cf39f0bccc5_100 5000000, check_8cf39f0bccc5_100 5000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第一百零一条　为排放大气污染物的单位和个人提供生产经营场所的出租人，应当配合生态环境部门对出租场所内违反本条例规定行为的执法检查，提供承租人的有关信息。出租人拒不配合的，由生态环境部门处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_8cf39f0bccc5_101 := inBand 200000 2000000
theorem rule_8cf39f0bccc5_101 (fen : Nat) :
    check_8cf39f0bccc5_101 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8cf39f0bccc5_101 199999, check_8cf39f0bccc5_101 200000, check_8cf39f0bccc5_101 2000000, check_8cf39f0bccc5_101 2000001) =
    (false, true, true, false) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第一百零四条　排污单位违反本条例规定发生环境污染事故，或者违反本条例第十六条第二款、第十八条第一款和第二款、第二十九条第三款规定的，除对单位进行处罚外，生态环境等有关部门还可以对单位主要负责人和直接责任人员处上一年度从本单位取得收入百分之五十以下的罚款；收入难以认定的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8cf39f0bccc5_104 := inBand 1000000 10000000
theorem rule_8cf39f0bccc5_104 (fen : Nat) :
    check_8cf39f0bccc5_104 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8cf39f0bccc5_104 999999, check_8cf39f0bccc5_104 1000000, check_8cf39f0bccc5_104 10000000, check_8cf39f0bccc5_104 10000001) =
    (false, true, true, false) := by decide

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文
第二十一条　设立公办幼儿园，应当按照国家和本市事业单位登记管理的规定，进行事业单位法人登记。
设立民办幼儿园，应当依法向所在地的区教育部门申请取得办学许可，并依法向民政或者市场监管部门办理登记。
设立托育机构，应当依法向民政或者市场监管部门办理登记；申请登记为社会服务机构的，应当依法经业务主管部门审查同意。托育机构应当在完成有关登记手续后十五个工作日内，向所在地的区教育部门进行备案，并提交能够证明符合本条例第二十条规定条件的材料。区教育部门应当向社会公布已备案的托育机构名单等信息，并及时更新。
幼儿园和托育机构变更与终止，应当按照国家和本市有关规定办理变更或者注销手续。
工作日数余量 · 「十五个工作日内」
-/
def check_c1af9d7fab8a_21 := remaining .workday 15
theorem rule_c1af9d7fab8a_21 (used : Nat) :
    (∃ r : Int, check_c1af9d7fab8a_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_c1af9d7fab8a_21 .workday 14, check_c1af9d7fab8a_21 .workday 15, check_c1af9d7fab8a_21 .workday 16, check_c1af9d7fab8a_21 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文
第六十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_c1af9d7fab8a_69 := reached 20230101
theorem rule_c1af9d7fab8a_69 (d : Nat) (h : check_c1af9d7fab8a_69 d) (later : Nat) (le : d ≤ later) :
    check_c1af9d7fab8a_69 later := reached_later h le
example : ¬ check_c1af9d7fab8a_69 20221231 ∧ check_c1af9d7fab8a_69 20230101 := by
  unfold check_c1af9d7fab8a_69 reached
  decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文
第八十四条　各级人民政府及其有关部门的工作人员有下列情形之一的，依法给予处分：
（一）不履行安全生产监督管理责任，造成不良后果或者影响的；
（二）因其失职、渎职行为造成重大事故隐患的；
（三）发生生产安全事故，未按照规定组织救援或者玩忽职守致使人员伤亡或者财产损失扩大的；
（四）对生产安全事故隐瞒不报、谎报、迟报的；
（五）阻挠、干涉生产安全事故调查处理或者生产安全事故责任追究的。
任一情形 · 「各级人民政府及其有关部门的工作人员有下列情形之一的，依法给予处分：」
-/
def check_52431c4bad2c_84 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_52431c4bad2c_84 (x1 x2 x3 x4 x5 : Bool) :
    check_52431c4bad2c_84 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_52431c4bad2c_84, and_assoc]
example : (check_52431c4bad2c_84 false false false false false, check_52431c4bad2c_84 false false false false true, check_52431c4bad2c_84 true false false false false) =
    (false, true, true) := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文
第八十五条　生产经营单位违反本条例第五十一条第二款、第三款的规定，从事危险作业未签订安全生产管理协议，或者未制定危险作业的方案和安全防护措施、未设置作业现场安全区域的，由负有安全生产监督管理职责的部门责令改正，并可以对生产经营单位和接受委托的作业单位处以十万元以上二十万元以下的罚款，对其有关负责人和其他直接责任人员处以一万元以上五万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_52431c4bad2c_85 := inBand 10000000 20000000
theorem rule_52431c4bad2c_85 (fen : Nat) :
    check_52431c4bad2c_85 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_52431c4bad2c_85 9999999, check_52431c4bad2c_85 10000000, check_52431c4bad2c_85 20000000, check_52431c4bad2c_85 20000001) =
    (false, true, true, false) := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文
第八十六条　生产经营单位违反本条例第五十二条规定，在承发包行为中有下列行为之一的，由负有安全生产监督管理职责的部门责令改正，处以五千元以上五万元以下的罚款，对其有关负责人和其他直接责任人员处以二万元以下的罚款：
（一）发包、出租单位未向承包、承租单位告知项目、场所、设备的安全生产基本情况，或者未对有关注意事项作必要培训或者提示的；
（二）发包、出租单位未将常驻本单位作业的承包单位的作业人员纳入本单位安全生产教育培训统一管理的；
（三）发包、出租单位发现重大事故隐患、安全生产违法行为，未如实报告所在地负有安全生产监督管理职责的部门的；
（四）承包、承租单位未配合发包、出租单位对安全生产工作的统一协调、管理的。
任一情形 · 「生产经营单位违反本条例第五十二条规定，在承发包行为中有下列行为之一的，由负有安全生产监督管理职责的部门责令改正，处以五千元以上五万元以下的罚款，对其有关负责人和其他直接责任人员处以二万元以下的罚款：」
-/
def check_52431c4bad2c_86 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_52431c4bad2c_86 (x1 x2 x3 x4 : Bool) :
    check_52431c4bad2c_86 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_52431c4bad2c_86, and_assoc]
example : (check_52431c4bad2c_86 false false false false, check_52431c4bad2c_86 false false false true, check_52431c4bad2c_86 true false false false) =
    (false, true, true) := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文
第八十七条　生产经营单位违反本条例第三十五条、第四十五条、第四十六条、第五十三条、第六十九条规定，有下列行为之一的，由负有安全生产监督管理职责的部门责令改正，处以一万元以上十万元以下的罚款，对其有关负责人和其他直接责任人员处以五千元以上二万元以下的罚款：
（一）未按照规定向负有安全生产监督管理职责的部门报送相关安全生产数据的；
（二）未向负有安全生产监督管理职责的部门报告风险分级管控实施情况的；
（三）开展可能对安全生产造成影响的作业未组织安全评估的；
（四）商务楼宇、商业综合体的物业管理服务单位未对疏散通道、消防设施、充电桩、电梯等物业共用部位和共用设施进行定期巡查的；
（五）未执行临时性安全管控措施的。
任一情形 · 「生产经营单位违反本条例第三十五条、第四十五条、第四十六条、第五十三条、第六十九条规定，有下列行为之一的，由负有安全生产监督管理职责的部门责令改正，处以一万元以上十万元以下的罚款，对其有关负责人和其他直接责任人员处以五千元以上二万元以下的罚款：」
-/
def check_52431c4bad2c_87 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_52431c4bad2c_87 (x1 x2 x3 x4 x5 : Bool) :
    check_52431c4bad2c_87 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_52431c4bad2c_87, and_assoc]
example : (check_52431c4bad2c_87 false false false false false, check_52431c4bad2c_87 false false false false true, check_52431c4bad2c_87 true false false false false) =
    (false, true, true) := by decide

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文
第十五条　行政机关工作人员违反本规定，有下列行为之一，造成不良后果的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员批评教育，责令改正，依法给予处分：
（一）未按照要求履行通知、告知义务的；
（二）未按照规定为刑释解矫人员提供相关服务的；
（三）有不履行或者违法履行法定职责的其他行为的。
任一情形 · 「行政机关工作人员违反本规定，有下列行为之一，造成不良后果的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员批评教育，责令改正，依法给予处分：」
-/
def check_892a2dba3afb_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_892a2dba3afb_15 (x1 x2 x3 : Bool) :
    check_892a2dba3afb_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_892a2dba3afb_15, and_assoc]
example : (check_892a2dba3afb_15 false false false, check_892a2dba3afb_15 false false true, check_892a2dba3afb_15 true false false) =
    (false, true, true) := by decide

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文
第六条　宗教团体的成立、变更和注销，由申请人向市或者区宗教事务部门提出申请。市或者区宗教事务部门应当自受理申请之日起二十日内，提出审查意见。市或者区宗教事务部门审查同意的，申请人应当依照国家社会团体管理的有关规定，到同级民政部门办理登记。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_d24e8c610dab_6 := remaining .day 20
theorem rule_d24e8c610dab_6 (used : Nat) :
    (∃ r : Int, check_d24e8c610dab_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d24e8c610dab_6 .day 19, check_d24e8c610dab_6 .day 20, check_d24e8c610dab_6 .day 21, check_d24e8c610dab_6 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文
第十四条　本市宗教院校聘用外籍专业人员，应当向市宗教团体提出聘用计划，包括拟聘用人员名单、讲授课程、课时和任教期限等信息，并提供国家规定的相关材料。
市宗教团体对聘用计划提出意见后，报市宗教事务部门审核；市宗教事务部门应当自受理之日起二十日内出具审核意见，报国家宗教事务部门。国家宗教事务部门审查同意后，宗教院校到本市外国人工作管理部门办理手续。
日数余量 · 「自受理之日起二十日内」
-/
def check_d24e8c610dab_14 := remaining .day 20
theorem rule_d24e8c610dab_14 (used : Nat) :
    (∃ r : Int, check_d24e8c610dab_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d24e8c610dab_14 .day 19, check_d24e8c610dab_14 .day 20, check_d24e8c610dab_14 .day 21, check_d24e8c610dab_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文
第十六条　宗教团体和寺院、宫观、清真寺、教堂（以下称"寺观教堂"）可以以自己的名义在宗教院校外开展宗教教育培训，开展培养宗教教职人员、学习时间在三个月以上的宗教教育培训，应当报区宗教事务部门审批；区宗教事务部门应当自收到申请之日起二十日内，作出批准或者不予批准的决定。作出批准决定的，应当自批准之日起十日内，报市宗教事务部门备案。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_d24e8c610dab_16 := remaining .day 20
theorem rule_d24e8c610dab_16 (used : Nat) :
    (∃ r : Int, check_d24e8c610dab_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d24e8c610dab_16 .day 19, check_d24e8c610dab_16 .day 20, check_d24e8c610dab_16 .day 21, check_d24e8c610dab_16 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文
第十九条　筹备设立宗教活动场所的，由宗教团体向拟设立的宗教活动场所所在地的区宗教事务部门提出申请。区宗教事务部门应当自收到申请之日起三十日内，对申请设立其他固定宗教活动处所的，作出批准或者不予批准的决定；对申请设立寺观教堂的，提出审核意见，报市宗教事务部门审批。市宗教事务部门应当自收到区宗教事务部门报送的材料之日起三十日内，作出批准或者不予批准的决定。
宗教活动场所经批准筹备并建设完工后，应当按照国家有关规定，向所在地的区宗教事务部门申请登记，取得《宗教活动场所登记证》。未履行登记手续的，不得开展宗教活动。
非宗教团体不得设立宗教活动场所。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_d24e8c610dab_19 := remaining .day 30
theorem rule_d24e8c610dab_19 (used : Nat) :
    (∃ r : Int, check_d24e8c610dab_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d24e8c610dab_19 .day 29, check_d24e8c610dab_19 .day 30, check_d24e8c610dab_19 .day 31, check_d24e8c610dab_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文
第二十条　在宗教活动场所内改建或者新建建筑物，应当经所在地的区宗教事务部门同意后，依法办理规划、建设等审批手续。
改建或者新建建筑物，不改变宗教活动场所现有布局和功能的，区宗教事务部门应当自受理之日起二十日内，作出同意或者不予同意的决定。
改建或者新建建筑物改变宗教活动场所现有布局和功能，属于寺观教堂的，区宗教事务部门审核后报市宗教事务部门，市宗教事务部门应当自收到材料之日起二十日内，作出同意或者不予同意的决定；属于其他固定宗教活动处所的，区宗教事务部门应当自受理之日起二十日内，作出同意或者不予同意的决定。
日数余量 · 「自收到材料之日起二十日内」
-/
def check_d24e8c610dab_20 := remaining .day 20
theorem rule_d24e8c610dab_20 (used : Nat) :
    (∃ r : Int, check_d24e8c610dab_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d24e8c610dab_20 .day 19, check_d24e8c610dab_20 .day 20, check_d24e8c610dab_20 .day 21, check_d24e8c610dab_20 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文
第三十二条　跨省、自治区、直辖市举行超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举行大型宗教活动，应当由主办的宗教团体、寺观教堂在拟举行日的三十日前，向大型宗教活动举办地的区宗教事务部门提出申请。区宗教事务部门应当自受理之日起十五日内，在征求本级公安机关意见后，作出批准或者不予批准的决定。作出批准决定的，由批准机关向市宗教事务部门备案。
主办大型宗教活动的宗教团体、寺观教堂应当预测参加活动的人数，评估活动风险，并在有关管理部门的指导下，采取相应的安全防范措施。
日数余量 · 「自受理之日起十五日内」
-/
def check_d24e8c610dab_32 := remaining .day 15
theorem rule_d24e8c610dab_32 (used : Nat) :
    (∃ r : Int, check_d24e8c610dab_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d24e8c610dab_32 .day 14, check_d24e8c610dab_32 .day 15, check_d24e8c610dab_32 .day 16, check_d24e8c610dab_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文
第六十条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_d24e8c610dab_60 := reached 20190301
theorem rule_d24e8c610dab_60 (d : Nat) (h : check_d24e8c610dab_60 d) (later : Nat) (le : d ≤ later) :
    check_d24e8c610dab_60 later := reached_later h le
example : ¬ check_d24e8c610dab_60 20190228 ∧ check_d24e8c610dab_60 20190301 := by
  unfold check_d24e8c610dab_60 reached
  decide

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文
第五十三条　本办法自2020年5月1日起施行。
施行日 · 「本办法自2020年5月1日起施行。」
-/
def check_e04cbaf9dbe2_53 := reached 20200501
theorem rule_e04cbaf9dbe2_53 (d : Nat) (h : check_e04cbaf9dbe2_53 d) (later : Nat) (le : d ≤ later) :
    check_e04cbaf9dbe2_53 later := reached_later h le
example : ¬ check_e04cbaf9dbe2_53 20200430 ∧ check_e04cbaf9dbe2_53 20200501 := by
  unfold check_e04cbaf9dbe2_53 reached
  decide

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文
第四十八条　对有下列情形之一的单位或者个人，依照国家和本市有关规定给予表彰、奖励，并对相关信息予以保密：
（一）举报涉嫌恐怖活动违法犯罪线索，经查证属实的；
（二）协助防范、制止恐怖活动有突出贡献的；
（三）在反恐怖主义工作中作出其他突出贡献的。
任一情形 · 「对有下列情形之一的单位或者个人，依照国家和本市有关规定给予表彰、奖励，并对相关信息予以保密：」
-/
def check_aad980fae7a9_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_aad980fae7a9_48 (x1 x2 x3 : Bool) :
    check_aad980fae7a9_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_aad980fae7a9_48, and_assoc]
example : (check_aad980fae7a9_48 false false false, check_aad980fae7a9_48 false false true, check_aad980fae7a9_48 true false false) =
    (false, true, true) := by decide

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文
第五十四条　本办法自2021年12月1日起施行。
施行日 · 「本办法自2021年12月1日起施行。」
-/
def check_aad980fae7a9_54 := reached 20211201
theorem rule_aad980fae7a9_54 (d : Nat) (h : check_aad980fae7a9_54 d) (later : Nat) (le : d ≤ later) :
    check_aad980fae7a9_54 later := reached_later h le
example : ¬ check_aad980fae7a9_54 20211130 ∧ check_aad980fae7a9_54 20211201 := by
  unfold check_aad980fae7a9_54 reached
  decide

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文
第四十一条　本办法自2024年1月1日起施行。
施行日 · 「本办法自2024年1月1日起施行。」
-/
def check_0a5e96b40015_41 := reached 20240101
theorem rule_0a5e96b40015_41 (d : Nat) (h : check_0a5e96b40015_41 d) (later : Nat) (le : d ≤ later) :
    check_0a5e96b40015_41 later := reached_later h le
example : ¬ check_0a5e96b40015_41 20231231 ∧ check_0a5e96b40015_41 20240101 := by
  unfold check_0a5e96b40015_41 reached
  decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文
第二十四条　村民对村务公开内容有疑义的，可以直接向村民委员会查询或者提出意见，也可以通过村务监督委员会向村民委员会查询。村民委员会不能当场答复的，应当在十五日内作出答复。
经村务监督委员会同意，村民可以在专业人员的指导下查阅有关账目。
日数余量 · 「十五日内」
-/
def check_0fb7a48fcc14_24 := remaining .day 15
theorem rule_0fb7a48fcc14_24 (used : Nat) :
    (∃ r : Int, check_0fb7a48fcc14_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0fb7a48fcc14_24 .day 14, check_0fb7a48fcc14_24 .day 15, check_0fb7a48fcc14_24 .day 16, check_0fb7a48fcc14_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文
第三十四条　违反本办法第三十条第二款规定，邮政企业或者快递企业未按照要求实行安全监控的，由市邮政管理部门责令限期改正，逾期拒不改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_363926a23f66_34 := inBand 2000000 5000000
theorem rule_363926a23f66_34 (fen : Nat) :
    check_363926a23f66_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_363926a23f66_34 1999999, check_363926a23f66_34 2000000, check_363926a23f66_34 5000000, check_363926a23f66_34 5000001) =
    (false, true, true, false) := by decide

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文
第十一条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_eb353d980f9d_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eb353d980f9d_11 (x1 x2 x3 x4 : Bool) :
    check_eb353d980f9d_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eb353d980f9d_11, and_assoc]
example : (check_eb353d980f9d_11 false false false false, check_eb353d980f9d_11 false false false true, check_eb353d980f9d_11 true false false false) =
    (false, true, true) := by decide

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文
第十二条　用户应当按照约定支付相关费用，为家政服务人员提供必要的劳动保护条件；尊重家政服务人员的人格，如实介绍与家政服务有关的家庭情况；用户及同住人员患有传染性疾病或者具有其他可能危及家政服务人员人身安全的情形，应当如实告知家政服务人员。
用户不得有下列行为：
（一）谩骂、侮辱、虐待、殴打家政服务人员；
（二）强迫家政服务人员提供合同约定以外的家政服务；
（三）强迫家政服务人员提供可能对其人身安全造成损害的家政服务；
（四）其他违反法律、法规和公序良俗的行为。
禁止行为 · 「用户不得有下列行为：」
-/
def check_473182527b7b_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_473182527b7b_12 (x1 x2 x3 x4 : Bool) :
    check_473182527b7b_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_473182527b7b_12, and_assoc]
example : (check_473182527b7b_12 false false false false, check_473182527b7b_12 false false false true, check_473182527b7b_12 true false false false) =
    (false, true, true) := by decide

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文
第十九条　家政服务机构应当将单位名称、主要负责人、经营场所、联系方式等信息通过家政服务管理平台向市商务部门备案。相关信息发生变更的，应当在十五日内向市商务部门备案。
对于能够通过本市"一网通办"平台实现数据共享的信息，市商务部门不得要求家政服务机构重复提供。
日数余量 · 「十五日内」
-/
def check_473182527b7b_19 := remaining .day 15
theorem rule_473182527b7b_19 (used : Nat) :
    (∃ r : Int, check_473182527b7b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_473182527b7b_19 .day 14, check_473182527b7b_19 .day 15, check_473182527b7b_19 .day 16, check_473182527b7b_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文
第四十三条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_473182527b7b_43 := reached 20200501
theorem rule_473182527b7b_43 (d : Nat) (h : check_473182527b7b_43 d) (later : Nat) (le : d ≤ later) :
    check_473182527b7b_43 later := reached_later h le
example : ¬ check_473182527b7b_43 20200430 ∧ check_473182527b7b_43 20200501 := by
  unfold check_473182527b7b_43 reached
  decide

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文
第三十九条　工会主席、副主席、委员任期未满的，不得随意调动其工会工作岗位或者劳动合同约定的岗位，因工作需要调动的，应当事先征得本级工会委员会的同意；工会主席、副主席的调动以及经费审查委员会主任的任免，还应当征得上一级工会的同意。
调动工会筹建负责人的工作，应当事先征求上一级工会的意见。
征求上一级工会的意见应当采取书面形式。上一级工会应当在接到书面意见之日起十五日内予以答复，逾期未答复的，视为同意。
基层工会专职主席、副主席或者委员自任职之日起，其劳动合同期限自动延长，延长期限相当于其任职期间；非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的，劳动合同期限自动延长至任期期满。但是，任职期间个人严重过失或者达到法定退休年龄的除外。
基层工会专职主席、副主席或者委员任期期满不再担任专职工会职务的，所在单位应当妥善安排其工作。
日数余量 · 「十五日内」
-/
def check_104aa92e6ec7_39 := remaining .day 15
theorem rule_104aa92e6ec7_39 (used : Nat) :
    (∃ r : Int, check_104aa92e6ec7_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_104aa92e6ec7_39 .day 14, check_104aa92e6ec7_39 .day 15, check_104aa92e6ec7_39 .day 16, check_104aa92e6ec7_39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文
第四十九条　违反本条例规定，有下列情形之一的，由市或者区人民政府责令改正，依法处理：
（一）妨碍工会组织职工通过职工代表大会（职工大会）和其他形式依法行使民主权利的；
（二）非法撤销、合并工会组织的；
（三）妨碍工会参加职工因工伤亡事故等生产安全事故以及其他侵犯职工合法权益问题的调查处理的；
（四）无正当理由拒绝进行平等协商的。
任一情形 · 「违反本条例规定，有下列情形之一的，由市或者区人民政府责令改正，依法处理：」
-/
def check_104aa92e6ec7_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_104aa92e6ec7_49 (x1 x2 x3 x4 : Bool) :
    check_104aa92e6ec7_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_104aa92e6ec7_49, and_assoc]
example : (check_104aa92e6ec7_49 false false false false, check_104aa92e6ec7_49 false false false true, check_104aa92e6ec7_49 true false false false) =
    (false, true, true) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第二十条　单位和个人不得在树木和建（构）筑物或者其他设施上张贴、悬挂宣传品。因特殊情况需要在建（构）筑物或者其他设施上临时张贴、悬挂宣传品的，应当经区绿化市容部门批准，按照批准的时间和范围张贴或者悬挂，并在期满后及时清除。街道办事处和乡镇人民政府应当选择适当地点设置公共招贴栏，并负责日常管理。
禁止单位和个人在树木和建（构）筑物或者其他设施上刻画、涂写。
禁止单位和个人在主要道路、景观区域、商业集中区域、交通集散点、轨道交通站点以及市绿化市容部门确定的其他公共场所散发商业性宣传品。
区绿化市容部门以及街道办事处、乡镇人民政府发现本辖区内有乱张贴、乱悬挂、乱刻画、乱涂写、乱散发行为，行为人未能及时清除或者难以发现行为人的，应当组织清除。
违反第一款、第二款、第三款规定的，由城市管理综合执法部门责令改正或者责令清除，可以处警告、一百元以上一千元以下罚款。其中，对以张贴、悬挂、刻画、涂写、散发等形式组织发布宣传品的单位和个人，可以处一万元以上十万元以下罚款。
对违反规定随意张贴、悬挂、刻画、涂写或者散发宣传品，在其中公布通信工具号码的，由城市管理综合执法部门通知通信工具号码使用人限期接受处理；逾期不接受处理的，书面通知通信管理部门暂停其通信工具号码使用。通信管理部门应当在接到书面通知后，及时通知相关电信业务经营企业暂停其通信工具号码使用。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_99d08ad3a950_20 := inBand 10000 100000
theorem rule_99d08ad3a950_20 (fen : Nat) :
    check_99d08ad3a950_20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_99d08ad3a950_20 9999, check_99d08ad3a950_20 10000, check_99d08ad3a950_20 100000, check_99d08ad3a950_20 100001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第二十一条　单位和个人不得擅自占用道路、桥梁、人行天桥、地下通道及其他公共场所设摊经营、兜售物品以及堆放物品，影响市容环境卫生。
本市道路两侧和广场周围建（构）筑物内的经营者不得擅自超出门窗和外墙经营。
违反第一款、第二款规定的，由城市管理综合执法部门责令改正，可以处一百元以上一千元以下罚款。对设摊经营、兜售物品的，可以暂扣设摊经营、兜售的物品和与违法行为有关的工具。
区人民政府会同市有关部门根据需要，综合考虑市容环境卫生、交通安全、公共安全、消费需求等因素，可以划定一定的公共区域用于从事经营活动。区人民政府应当组织制定具体方案，明确允许设摊经营、超出门窗和外墙经营等经营活动的区域范围、时段、业态以及市容环境卫生责任主体及管理要求等，并向社会公布。
乡镇人民政府结合本辖区农业资源条件、农产品品种特点等实际情况，可以在农村地区划定一定的公共区域，供农村村民以及家庭农场、农民合作社等经营主体销售自产的农副产品。农村村民以及各经营主体应当遵守公共区域内的市容环境卫生要求。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_99d08ad3a950_21 := inBand 10000 100000
theorem rule_99d08ad3a950_21 (fen : Nat) :
    check_99d08ad3a950_21 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_99d08ad3a950_21 9999, check_99d08ad3a950_21 10000, check_99d08ad3a950_21 100000, check_99d08ad3a950_21 100001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第二十二条　禁止在道路及其他公共场所吊挂、晾晒物品，或者利用道路及其他公共场所的树木和护栏、路牌、电线杆等设施吊挂、晾晒物品。违反规定的，由城市管理综合执法部门责令改正，可以处警告，并可以对个人处五十元以上二百元以下罚款，对单位处一百元以上一千元以下罚款。
主要道路两侧和景观区域临街、临河建筑物的阳台、门窗、屋顶应当保持整洁、美观，不得在阳台外、门窗外、屋顶吊挂、晾晒和堆放影响市容的物品。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_99d08ad3a950_22 := inBand 5000 20000
theorem rule_99d08ad3a950_22 (fen : Nat) :
    check_99d08ad3a950_22 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_99d08ad3a950_22 4999, check_99d08ad3a950_22 5000, check_99d08ad3a950_22 20000, check_99d08ad3a950_22 20001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第二十三条　在本市行驶的机动车辆、船舶应当保持容貌整洁。道路、水路运输企业应当建立机动车辆、船舶清洗保洁责任制度。未保持车辆、船舶容貌整洁的，由城市管理综合执法部门责令改正，可以处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_99d08ad3a950_23 := inBand 10000 100000
theorem rule_99d08ad3a950_23 (fen : Nat) :
    check_99d08ad3a950_23 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_99d08ad3a950_23 9999, check_99d08ad3a950_23 10000, check_99d08ad3a950_23 100000, check_99d08ad3a950_23 100001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第二十五条　市绿化市容部门应当会同有关部门编制景观照明规划，报市人民政府批准。景观照明规划应当划定景观照明设置的核心区域、重要区域、重要单体建（构）筑物以及禁设区域。
市、区绿化市容部门应当按照职责分工，会同有关部门编制核心区域、重要区域、重要单体建（构）筑物的规划实施方案，报同级人民政府批准。
禁止在景观照明规划划定的禁设区域设置景观照明。在核心区域、重要区域以及重要单体建（构）筑物上设置景观照明的，应当按照规划实施方案和技术规范设置。其他区域内设置景观照明的，应当符合技术规范要求。违反规定的，由城市管理综合执法部门责令改正或者责令拆除；拒不改正或者拆除的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_99d08ad3a950_25 := inBand 500000 5000000
theorem rule_99d08ad3a950_25 (fen : Nat) :
    check_99d08ad3a950_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_99d08ad3a950_25 499999, check_99d08ad3a950_25 500000, check_99d08ad3a950_25 5000000, check_99d08ad3a950_25 5000001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第二十六条　在景观照明规划划定的核心区域、重要区域、重要单体建（构）筑物上设置的景观照明应当分别纳入市级、区级景观照明集中控制系统，对启闭时间、照明模式、整体效果等实行统一控制。景观照明未纳入集中控制系统的，由城市管理综合执法部门责令改正；拒不改正的，处一万元以上五万元以下罚款。
本市举办重大活动以及重大节日期间，区级景观照明集中控制应当遵守市级统一的景观照明集中控制要求。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_99d08ad3a950_26 := inBand 1000000 5000000
theorem rule_99d08ad3a950_26 (fen : Nat) :
    check_99d08ad3a950_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_99d08ad3a950_26 999999, check_99d08ad3a950_26 1000000, check_99d08ad3a950_26 5000000, check_99d08ad3a950_26 5000001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第二十七条　景观照明的设置者应当保持景观照明的整洁、完好和正常运行。对存在安全隐患或者失去使用价值的景观照明，设置者应当及时整修或者拆除。违反规定的，由城市管理综合执法部门责令改正或者责令拆除；拒不改正或者拆除的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_99d08ad3a950_27 := inBand 50000 500000
theorem rule_99d08ad3a950_27 (fen : Nat) :
    check_99d08ad3a950_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_99d08ad3a950_27 49999, check_99d08ad3a950_27 50000, check_99d08ad3a950_27 500000, check_99d08ad3a950_27 500001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第二十九条　户外广告设施设置应当符合户外广告设施设置规划、实施方案和技术规范的要求。违反规定的，由城市管理综合执法部门责令改正或者责令拆除，对违反设置规划和实施方案的，处五千元以上五万元以下罚款，对不符合技术规范的，处一千元以上一万元以下罚款。
按照国家和本市有关规定确定的大型户外广告设施以及其他因结构、体量、位置等因素可能影响公共安全的户外广告设施，应当经市或者区绿化市容部门批准后设置。因举办重大活动需要设置临时性户外广告设施的，设置者应当根据技术规范制定设置方案，并报市或者区绿化市容部门批准，设置期限不得超过三十日。未经批准设置的，由城市管理综合执法部门责令拆除，并处一万元以上十万元以下罚款。
设置前款以外的户外广告设施的，设置者应当在设置前向区绿化市容部门办理备案手续。未办理备案手续的，由城市管理综合执法部门责令改正；拒不改正的，处一千元以上三千元以下罚款。
设置新型户外广告设施的，还应当由市绿化市容部门会同有关部门组织进行技术论证，技术论证通过后依法办理相关手续。
单位和个人不得为违反户外广告设施设置规划、实施方案要求的户外广告设施提供设置载体。违反规定的，由城市管理综合执法部门责令改正，拒不改正的，处三千元以上三万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_99d08ad3a950_29 := inBand 500000 5000000
theorem rule_99d08ad3a950_29 (fen : Nat) :
    check_99d08ad3a950_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_99d08ad3a950_29 499999, check_99d08ad3a950_29 500000, check_99d08ad3a950_29 5000000, check_99d08ad3a950_29 5000001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第三十条　利用车辆、船舶、飞艇、无人驾驶自由气球、无人机等可移动的载体设置流动户外广告的，应当符合国家和本市流动户外广告设置有关规定和技术规范，并遵守道路、水上和航空交通管理规定。设置新型流动户外广告的，应当经市绿化市容部门会同有关部门组织进行技术论证，并根据论证结果予以设置。违反流动户外广告设置有关规定的，由城市管理综合执法部门、交通部门按照各自职责责令改正，处五千元以上五万元以下罚款；不符合流动户外广告设置技术规范的，由城市管理综合执法部门、交通部门按照各自职责责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_99d08ad3a950_30 := inBand 500000 5000000
theorem rule_99d08ad3a950_30 (fen : Nat) :
    check_99d08ad3a950_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_99d08ad3a950_30 499999, check_99d08ad3a950_30 500000, check_99d08ad3a950_30 5000000, check_99d08ad3a950_30 5000001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第三十一条　户外招牌设置应当符合户外招牌技术规范和设置导则的要求。违反规定的，由城市管理综合执法部门责令改正或者责令拆除；拒不改正或者拆除的，处一千元以上一万元以下罚款。
区绿化市容部门应当会同有关部门编制本辖区主要道路沿线和景观区域、历史风貌区等重点区域内以及文物保护单位、优秀历史建筑等重要建（构）筑物上的户外招牌设置导则。户外招牌设置导则应当体现区域环境、建筑风格以及业态特点，为设置者展现个性和创意提供空间，避免样式、色彩、字体等同质化。
在历史文化风貌区或者风貌保护街坊内、风貌保护道路或者风貌保护河道沿线、文物保护单位或者优秀历史建筑上设置户外招牌的，或者因结构、体量、位置等因素设置户外招牌可能影响公共安全的，应当经区绿化市容部门批准后设置。未经批准设置的，由城市管理综合执法部门责令改正；拒不改正的，由城市管理综合执法部门责令拆除，处一千元以上一万元以下罚款。
设置前款以外的户外招牌的，设置者应当在设置前向街道办事处或者乡镇人民政府办理备案手续。市、区绿化市容部门应当建立相应工作机制，完善相关智能化管理信息系统，为街道办事处、乡镇人民政府依法履行户外招牌设置的管理和服务职能创造条件、提供指导和支持。设置户外招牌未办理备案手续的，由城市管理综合执法部门责令改正；拒不改正的，处三百元以上一千元以下罚款。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_99d08ad3a950_31 := inBand 30000 100000
theorem rule_99d08ad3a950_31 (fen : Nat) :
    check_99d08ad3a950_31 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_99d08ad3a950_31 29999, check_99d08ad3a950_31 30000, check_99d08ad3a950_31 100000, check_99d08ad3a950_31 100001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第三十二条　户外广告设施、户外招牌等户外设施的设置者，应当加强日常管理，对户外设施进行维护保养；图案、文字、灯光显示不全或者破损、缺失、污浊、腐蚀、陈旧的，应当及时修复或者更换。未及时修复或者更换的，由城市管理综合执法部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
对于存在安全隐患或者失去使用价值的户外设施，设置者应当及时整修或者拆除。违反规定的，由城市管理综合执法部门责令改正或者责令拆除；拒不改正或者拆除的，处一千元以上一万元以下罚款。
台风、暴雨、暴雪、雷电等灾害性天气警报和气象灾害预警信号发布后，设置者应当加强对户外设施的安全检查，采取相应的安全防范措施，消除安全隐患。
经批准设置的户外广告设施和户外招牌，设置者应当按照规定进行安全检测。违反规定的，由城市管理综合执法部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
市、区绿化市容部门以及街道办事处、乡镇人民政府应当加强户外设施安全监管工作，可以通过政府采购方式，委托专业检测单位对户外设施进行安全抽检；必要时，可以组织实施户外设施的集中安全检查和整治。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_99d08ad3a950_32 := inBand 50000 500000
theorem rule_99d08ad3a950_32 (fen : Nat) :
    check_99d08ad3a950_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_99d08ad3a950_32 49999, check_99d08ad3a950_32 50000, check_99d08ad3a950_32 500000, check_99d08ad3a950_32 500001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第三十九条　环境卫生设施的管理和使用单位应当做好环境卫生设施的维护、保养工作，保持其正常运行。
单位和个人不得占用、损毁环境卫生设施。违反规定的，由城市管理综合执法部门责令改正，处一千元以上一万元以下罚款。
禁止擅自关闭、闲置、拆除环境卫生设施。确有必要关闭、闲置或者拆除生活垃圾处理设施的，应当经绿化市容部门商生态环境部门同意后核准，并采取防止污染环境的措施；确有必要关闭、闲置或者拆除其他环境卫生设施的，应当经绿化市容部门批准。关闭、闲置、拆除环境卫生设施的，应当听取所在地街道办事处、乡镇人民政府的意见。擅自关闭、闲置、拆除环境卫生设施的，由城市管理综合执法部门责令改正，对擅自关闭、闲置、拆除生活垃圾处理设施的，处十万元以上一百万元以下罚款，对擅自关闭、闲置、拆除其他环境卫生设施的，处一万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_99d08ad3a950_39 := inBand 100000 1000000
theorem rule_99d08ad3a950_39 (fen : Nat) :
    check_99d08ad3a950_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_99d08ad3a950_39 99999, check_99d08ad3a950_39 100000, check_99d08ad3a950_39 1000000, check_99d08ad3a950_39 1000001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第四十二条　环境卫生作业服务单位应当按照环境卫生作业服务规范进行清扫、保洁。道路、水域和公共场所的清扫、保洁，应当按照规定的质量、作业方式、频率、时间进行，减少对交通、生活等秩序的影响。未按照环境卫生作业服务规范进行清扫、保洁的，由城市管理综合执法部门责令改正，处一千元以上一万元以下罚款。
市、区绿化市容部门以及街道办事处、乡镇人民政府应当通过定期组织作业服务质量评议等方式，加强对作业服务质量的监督、检查。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_99d08ad3a950_42 := inBand 100000 1000000
theorem rule_99d08ad3a950_42 (fen : Nat) :
    check_99d08ad3a950_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_99d08ad3a950_42 99999, check_99d08ad3a950_42 100000, check_99d08ad3a950_42 1000000, check_99d08ad3a950_42 1000001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第四十六条　从事机动车清洗服务的单位应当在取得营业执照后的十日内，向区绿化市容部门办理备案手续。机动车清洗服务单位应当按照技术规范，配备与经营规模相适应的场所、设施设备。未办理备案手续的，由城市管理综合执法部门责令改正；拒不改正的，处一千元以上三千元以下罚款。
清洗机动车所产生的油污、淤泥、污水及其他污物，应当按照环境保护、排水、环境卫生的有关规定处理，不得任意排放、堆放和倾倒。
禁止占用道路、广场从事机动车清洗服务。违反规定的，由城市管理综合执法部门责令改正，处一千元以上一万元以下罚款。
市绿化市容部门应当会同有关部门组织制定技术规范，明确从事机动车清洗服务所需的环境卫生设施设备、场所以及节水等要求。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_99d08ad3a950_46 := inBand 100000 300000
theorem rule_99d08ad3a950_46 (fen : Nat) :
    check_99d08ad3a950_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_99d08ad3a950_46 99999, check_99d08ad3a950_46 100000, check_99d08ad3a950_46 300000, check_99d08ad3a950_46 300001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第四十七条　本市农村以外地区，不得饲养家禽家畜。因教学、科研以及其他特殊需要饲养的除外。违反规定的，由城市管理综合执法部门责令限期处理或者予以没收，可以处五十元以上五百元以下罚款。
饲养宠物不得影响环境卫生。对宠物在道路和其他公共场所产生的粪便，饲养人或者管理人应当即时清除。未及时清除宠物粪便的，由城市管理综合执法部门责令改正；拒不改正的，处二十元以上二百元以下罚款。
饲养信鸽应当符合体育管理部门的有关规定，具备相应的条件，并采取措施防止影响周围环境卫生。饲养信鸽影响环境卫生的，由城市管理综合执法部门责令改正；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_99d08ad3a950_47 := inBand 5000 50000
theorem rule_99d08ad3a950_47 (fen : Nat) :
    check_99d08ad3a950_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_99d08ad3a950_47 4999, check_99d08ad3a950_47 5000, check_99d08ad3a950_47 50000, check_99d08ad3a950_47 50001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第四十八条　本市生活垃圾的源头减量、投放、收集、运输、处置、资源化利用等活动应当遵守国家和本市生活垃圾管理法律、法规的规定。
生活垃圾分类投放管理责任人应当保持生活垃圾分类收集容器、投放点、交付点周边环境整洁。违反规定的，由城市管理综合执法部门责令改正；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_99d08ad3a950_48 := inBand 10000 100000
theorem rule_99d08ad3a950_48 (fen : Nat) :
    check_99d08ad3a950_48 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_99d08ad3a950_48 9999, check_99d08ad3a950_48 10000, check_99d08ad3a950_48 100000, check_99d08ad3a950_48 100001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第五十条　工程施工单位施工中产生的建设工程垃圾应当堆放在固定地点，并及时清运。
工程施工单位应当编制建设工程垃圾处理方案，采取污染防治措施，并报工程所在地的区绿化市容部门备案，取得建筑垃圾处置证，委托取得建设工程垃圾运输许可证的单位运输。未取得建筑垃圾处置证或者委托未取得建设工程垃圾运输许可证的单位运输建设工程垃圾的，由城市管理综合执法部门责令改正，并处一万元以上十万元以下罚款。
承运建设工程垃圾的单位，应当取得市绿化市容部门核发的建设工程垃圾运输许可证；运输单位不得承运未取得建筑垃圾处置证的工程施工单位产生的建设工程垃圾。违反规定的，由城市管理综合执法部门责令改正，处五千元以上五万元以下罚款，并可以依法暂扣违法当事人的运输工具。
运输建设工程垃圾的车辆、船舶应当统一标识，统一安装、使用电子信息装置，随车辆、船舶携带建筑垃圾处置证。违反规定的，由城市管理综合执法部门责令改正，处五百元以上五千元以下罚款。
运输建设工程垃圾的车辆、船舶应当按照交通、公安以及海事部门规定的区域、时间行驶，不得超载运输建设工程垃圾。
禁止擅自倾倒、抛撒、堆放、处置建设工程垃圾。违反规定的，由城市管理综合执法部门责令改正，对单位处十万元以上一百万元以下罚款，对个人处五千元以上五万元以下罚款。
违反本条或者第四十五条规定的，对情节严重的运输单位，由市城管执法部门吊销其建设工程垃圾运输许可证。
建设工程垃圾中的建筑废弃混凝土，按照本市有关规定进行回收和资源化利用。具体办法由市住房城乡建设管理部门会同市绿化市容部门另行制定。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_99d08ad3a950_50 := inBand 1000000 10000000
theorem rule_99d08ad3a950_50 (fen : Nat) :
    check_99d08ad3a950_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_99d08ad3a950_50 999999, check_99d08ad3a950_50 1000000, check_99d08ad3a950_50 10000000, check_99d08ad3a950_50 10000001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第五十一条　装修垃圾的产生单位和个人应当按照规定将装修垃圾投放至装修垃圾堆放场所或者收集容器。违反规定的，由城市管理综合执法部门责令改正，对个人处一百元以上一千元以下罚款，对单位处五百元以上五千元以下罚款。
物业服务企业等装修垃圾投放管理责任人应当对装修垃圾堆放场所进行覆盖、遮挡或者密闭，保持环境整洁，违反规定的，由城市管理综合执法部门责令改正；拒不改正的，处一百元以上一千元以下罚款。
装修垃圾应当由符合规定的市容环境卫生作业服务单位负责收运，物业服务企业等装修垃圾投放管理责任人应当将装修垃圾交由其收运。禁止擅自倾倒、抛撒装修垃圾。违反规定的，由城市管理综合执法部门责令改正，处一千元以上一万元以下罚款。
装修垃圾清运费由装修垃圾产生者承担。装修垃圾处置实行收费制度，收费标准依据国家有关规定执行。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_99d08ad3a950_51 := inBand 50000 500000
theorem rule_99d08ad3a950_51 (fen : Nat) :
    check_99d08ad3a950_51 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_99d08ad3a950_51 49999, check_99d08ad3a950_51 50000, check_99d08ad3a950_51 500000, check_99d08ad3a950_51 500001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第五十二条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、口罩等废弃物；
（三）乱倒污水、粪便，乱扔家禽家畜、宠物等动物尸体；
（四）法律、法规规定的有损环境卫生的其他禁止行为。
违反前款规定的，由城市管理综合执法部门责令改正，可以处警告、罚款。其中，违反前款第一项、第二项规定的，可以处五十元以上二百元以下罚款；违反前款第三项规定的，对个人可以处五十元以上二百元以下罚款，对单位可以处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_99d08ad3a950_52 := inBand 500000 5000000
theorem rule_99d08ad3a950_52 (fen : Nat) :
    check_99d08ad3a950_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_99d08ad3a950_52 499999, check_99d08ad3a950_52 500000, check_99d08ad3a950_52 5000000, check_99d08ad3a950_52 5000001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第六十条　市容环境卫生责任区的责任要求是：
（一）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱停非机动车，无影响通行的积雪残冰；
（二）保持环境卫生整洁，陆域无暴露垃圾、粪便、污水、污迹，水域无漂浮垃圾。
市容环境卫生责任人对责任区内违反市容环境卫生管理规定的行为，应当予以劝阻、制止；劝阻、制止无效的，向绿化市容部门或者城市管理综合执法部门报告。
责任人未履行责任要求的，由城市管理综合执法部门责令改正，可以处警告、一百元以上一千元以下罚款。
区绿化市容部门应当制作责任告知书，明确市容环境卫生责任区的具体范围和责任要求，由街道办事处、乡镇人民政府向本辖区内的责任人发放。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_99d08ad3a950_60 := inBand 10000 100000
theorem rule_99d08ad3a950_60 (fen : Nat) :
    check_99d08ad3a950_60 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_99d08ad3a950_60 9999, check_99d08ad3a950_60 10000, check_99d08ad3a950_60 100000, check_99d08ad3a950_60 100001) =
    (false, true, true, false) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第六十八条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_99d08ad3a950_68 := reached 20221201
theorem rule_99d08ad3a950_68 (d : Nat) (h : check_99d08ad3a950_68 d) (later : Nat) (le : d ≤ later) :
    check_99d08ad3a950_68 later := reached_later h le
example : ¬ check_99d08ad3a950_68 20221130 ∧ check_99d08ad3a950_68 20221201 := by
  unfold check_99d08ad3a950_68 reached
  decide

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文
第九条　因特殊情况必须调整预算时，市人民政府应当编制预算调整方案，提交市人大常委会审查和批准。
市人民政府财政部门应当及时向市人大财经委员会通报预算调整初步方案的有关情况；在市人大常委会举行会议审批预算调整方案的一个月前，将预算调整的初步方案提交市人大财经委员会进行初步审查；需要修改的，应当在初步审查后的七日内将修改情况向市人大财经委员会通报。
市人大财经委员会应当向市人大常委会提出预算调整方案的审查报告。
日数余量 · 「七日内」
-/
def check_ac82bcee2ac5_9 := remaining .day 7
theorem rule_ac82bcee2ac5_9 (used : Nat) :
    (∃ r : Int, check_ac82bcee2ac5_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_ac82bcee2ac5_9 .day 6, check_ac82bcee2ac5_9 .day 7, check_ac82bcee2ac5_9 .day 8, check_ac82bcee2ac5_9 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第十一条　注册执业人员不得有下列行为：
（一）出租、出借注册执业证书或者执业印章；
（二）超出注册执业范围或者聘用单位业务范围从事执业活动；
（三）在非本人负责完成的文件上签字或者盖章；
（四）法律、法规禁止的其他行为。
禁止行为 · 「注册执业人员不得有下列行为：」
-/
def check_0520e5e1d2ae_11 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0520e5e1d2ae_11 (x1 x2 x3 x4 : Bool) :
    check_0520e5e1d2ae_11 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0520e5e1d2ae_11, and_assoc]
example : (check_0520e5e1d2ae_11 false false false false, check_0520e5e1d2ae_11 false false false true, check_0520e5e1d2ae_11 true false false false) =
    (false, true, true) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第二十七条　工程总承包、勘察、设计、施工、监理单位承接建设工程时不得有下列行为：
（一）借用他人资质或者以他人名义承接工程；
（二）以贿赂等不正当手段承接工程；
（三）参与有利害关系的招标代理机构代理的建设项目的投标；
（四）提供伪造或者变造的资料；
（五）未以投标方式承接必须投标承包的建设工程；
（六）法律、法规禁止的其他行为。
禁止行为 · 「工程总承包、勘察、设计、施工、监理单位承接建设工程时不得有下列行为：」
-/
def check_0520e5e1d2ae_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0520e5e1d2ae_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0520e5e1d2ae_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0520e5e1d2ae_27, and_assoc]
example : (check_0520e5e1d2ae_27 false false false false false false, check_0520e5e1d2ae_27 false false false false false true, check_0520e5e1d2ae_27 true false false false false false) =
    (false, true, true) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第二十八条　承包单位不得转包工程。承包单位有下列情形之一的，属于转包行为：
（一）工程总承包单位将其资质范围内的全部设计或者施工业务交由其他单位或者个人完成；
（二）勘察、设计承包单位将全部的勘察或者设计业务交由其他单位或者个人完成；
（三）施工总承包单位将全部的施工业务交由其他单位或者个人完成。
任一情形 · 「承包单位有下列情形之一的，属于转包行为：」
-/
def check_0520e5e1d2ae_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0520e5e1d2ae_28 (x1 x2 x3 : Bool) :
    check_0520e5e1d2ae_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0520e5e1d2ae_28, and_assoc]
example : (check_0520e5e1d2ae_28 false false false, check_0520e5e1d2ae_28 false false true, check_0520e5e1d2ae_28 true false false) =
    (false, true, true) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第二十九条　施工承包单位不得违法分包工程。施工承包单位有下列情形之一的，属于违法分包行为：
（一）将建设工程分包给不具备相应资质的单位或者个人的；
（二）专业分包单位将其承包的建设工程再实行专业分包的；
（三）劳务分包单位将其承包的劳务作业再分包的；
（四）法律、行政法规规定属于违法分包的其他情形。
任一情形 · 「施工承包单位有下列情形之一的，属于违法分包行为：」
-/
def check_0520e5e1d2ae_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0520e5e1d2ae_29 (x1 x2 x3 x4 : Bool) :
    check_0520e5e1d2ae_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0520e5e1d2ae_29, and_assoc]
example : (check_0520e5e1d2ae_29 false false false false, check_0520e5e1d2ae_29 false false false true, check_0520e5e1d2ae_29 true false false false) =
    (false, true, true) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第三十三条　合同签订后三十日内，发包单位、委托单位应当向建设行政管理部门或者其他有关部门报送工程内容、合同价款、计价方式、项目负责人等合同信息。合同信息发生变更的，发包单位、委托单位应当于变更事项发生后十五日内，向原报送部门报送变更信息。
经依法报送并履行完毕的合同项目，方可作为业绩在企业申请资质升级增项、参与招标投标过程中予以使用。
日数余量 · 「三十日内」
-/
def check_0520e5e1d2ae_33 := remaining .day 30
theorem rule_0520e5e1d2ae_33 (used : Nat) :
    (∃ r : Int, check_0520e5e1d2ae_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0520e5e1d2ae_33 .day 29, check_0520e5e1d2ae_33 .day 30, check_0520e5e1d2ae_33 .day 31, check_0520e5e1d2ae_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第三十六条　发包单位应当按照法律规定和合同约定，进行工程预付款、工程进度款、工程竣工价款的结算、支付。
建设工程竣工后，发包单位和承包单位应当按照合同约定进行工程竣工结算。
对当年开工、当年不能竣工的新开工建设工程推行过程结算，经发包单位和承包单位确认的过程结算文件作为工程竣工结算文件的组成部分。
承包单位应当在提交竣工验收报告后，按照合同约定的时间向发包单位递交竣工结算报告和完整的结算资料。发包单位或者发包单位委托的造价咨询机构应当在六十日内进行核实，并出具核实意见。合同另有约定的除外。
竣工结算文件确认后三十日内，发包单位应当将双方确认的竣工结算文件报建设行政管理部门或者其他有关部门备案。
日数余量 · 「六十日内」
-/
def check_0520e5e1d2ae_36 := remaining .day 60
theorem rule_0520e5e1d2ae_36 (used : Nat) :
    (∃ r : Int, check_0520e5e1d2ae_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_0520e5e1d2ae_36 .day 59, check_0520e5e1d2ae_36 .day 60, check_0520e5e1d2ae_36 .day 61, check_0520e5e1d2ae_36 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第四十四条　施工图设计文件审查机构应当按照国家或者本市有关规定开展施工图设计文件审查活动，不得有下列行为：
（一）超出范围从事施工图审查；
（二）使用不符合条件的审查人员；
（三）未按照规定的内容进行审查；
（四）未按照规定的时间完成审查；
（五）法律、法规禁止的其他行为。
禁止行为 · 「施工图设计文件审查机构应当按照国家或者本市有关规定开展施工图设计文件审查活动，不得有下列行为：」
-/
def check_0520e5e1d2ae_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0520e5e1d2ae_44 (x1 x2 x3 x4 x5 : Bool) :
    check_0520e5e1d2ae_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0520e5e1d2ae_44, and_assoc]
example : (check_0520e5e1d2ae_44 false false false false false, check_0520e5e1d2ae_44 false false false false true, check_0520e5e1d2ae_44 true false false false false) =
    (false, true, true) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第五十三条　违反本条例第十一条规定，注册执业人员违反规定从事执业活动或者出租、出借注册执业证书、执业印章的，由建设行政管理部门或者其他有关部门责令停止违法行为，处一万元以上三万元以下罚款；有违法所得的，没收违法所得，处违法所得两倍以上五倍以下罚款；情节严重的，提请发证部门吊销资格证书。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0520e5e1d2ae_53 := inBand 1000000 3000000
theorem rule_0520e5e1d2ae_53 (fen : Nat) :
    check_0520e5e1d2ae_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0520e5e1d2ae_53 999999, check_0520e5e1d2ae_53 1000000, check_0520e5e1d2ae_53 3000000, check_0520e5e1d2ae_53 3000001) =
    (false, true, true, false) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第五十四条　违反本条例第十四条第二款规定，施工单位未按照要求在建设工程施工现场进行公示的，由建设行政管理部门或者其他有关部门责令限期改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0520e5e1d2ae_54 := inBand 1000000 3000000
theorem rule_0520e5e1d2ae_54 (fen : Nat) :
    check_0520e5e1d2ae_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0520e5e1d2ae_54 999999, check_0520e5e1d2ae_54 1000000, check_0520e5e1d2ae_54 3000000, check_0520e5e1d2ae_54 3000001) =
    (false, true, true, false) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第五十五条　违反本条例第二十七条规定，工程总承包、勘察、设计、施工、监理单位有下列情形之一的，由建设行政管理部门或者其他有关部门按照下列规定予以处罚：
（一）未取得资质证书，借用他人资质或者以他人名义承揽勘察、设计、监理工程的，责令停止违法行为，对违反规定的勘察、设计、监理单位分别处合同约定的勘察费、设计费、监理费两倍以上四倍以下罚款；对违反规定的工程总承包、施工单位处工程合同价款百分之五以上百分之十以下罚款；有违法所得的，没收违法所得；并可以责令停业整顿、降低资质等级；情节严重的，吊销资质证书。
（二）以贿赂等不正当手段承揽工程的，责令改正，对违反规定的勘察、设计、监理单位分别处合同约定的勘察费、设计费、监理费两倍以上四倍以下罚款；对违反规定的工程总承包、施工单位处工程合同价款百分之五以上百分之十以下罚款；并可以责令停业整顿、降低资质等级；情节严重的，吊销资质证书。
（三）提供伪造或者变造的资料的，责令限期改正，处十万元以上三十万元以下罚款；有违法所得的，没收违法所得；情节严重的，暂扣或者吊销资质证书。
（四）未以投标方式承接必须投标承包的建设工程的，责令停止建筑活动，处一万元以上三万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_0520e5e1d2ae_55 := inBand 10000000 30000000
theorem rule_0520e5e1d2ae_55 (fen : Nat) :
    check_0520e5e1d2ae_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_0520e5e1d2ae_55 9999999, check_0520e5e1d2ae_55 10000000, check_0520e5e1d2ae_55 30000000, check_0520e5e1d2ae_55 30000001) =
    (false, true, true, false) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第五十六条　违反本条例第三十条规定，造价咨询机构就同一建设工程同时接受招标人和投标人或者两个以上投标人委托的，由建设行政管理部门或者其他有关部门责令限期改正，予以警告，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_0520e5e1d2ae_56 := inBand 3000000 10000000
theorem rule_0520e5e1d2ae_56 (fen : Nat) :
    check_0520e5e1d2ae_56 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_0520e5e1d2ae_56 2999999, check_0520e5e1d2ae_56 3000000, check_0520e5e1d2ae_56 10000000, check_0520e5e1d2ae_56 10000001) =
    (false, true, true, false) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第五十七条　违反本条例第三十三条第一款规定，发包单位、委托单位未按照要求报送合同信息的，由建设行政管理部门或者其他有关部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0520e5e1d2ae_57 := inBand 100000 500000
theorem rule_0520e5e1d2ae_57 (fen : Nat) :
    check_0520e5e1d2ae_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0520e5e1d2ae_57 99999, check_0520e5e1d2ae_57 100000, check_0520e5e1d2ae_57 500000, check_0520e5e1d2ae_57 500001) =
    (false, true, true, false) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第五十八条　违反本条例第三十六条第五款规定，发包单位未按照要求办理竣工结算文件备案手续的，由建设行政管理部门或者其他有关部门责令限期改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0520e5e1d2ae_58 := inBand 1000000 3000000
theorem rule_0520e5e1d2ae_58 (fen : Nat) :
    check_0520e5e1d2ae_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0520e5e1d2ae_58 999999, check_0520e5e1d2ae_58 1000000, check_0520e5e1d2ae_58 3000000, check_0520e5e1d2ae_58 3000001) =
    (false, true, true, false) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第六十条　施工图设计文件审查机构违反本条例第四十四条规定，未按照规定开展施工图设计文件审查活动的，由市建设行政管理部门或者其他有关部门责令改正，处一万元以上三万元以下罚款；已经出具审查合格书的施工图，仍有违反法律、法规和工程建设强制性标准的，处三万元以上十万元以下罚款；情节严重的，市建设行政管理部门或者其他有关部门不再将其列入审查机构名录。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0520e5e1d2ae_60 := inBand 1000000 3000000
theorem rule_0520e5e1d2ae_60 (fen : Nat) :
    check_0520e5e1d2ae_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0520e5e1d2ae_60 999999, check_0520e5e1d2ae_60 1000000, check_0520e5e1d2ae_60 3000000, check_0520e5e1d2ae_60 3000001) =
    (false, true, true, false) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文
第六十一条　违反本条例规定，建设单位有下列情形之一的，由建设行政管理部门或者其他有关部门按照下列规定进行处罚：
（一）违反第十条第一款规定，未按照规定进行风险评估或者未明确控制风险费用的，责令限期改正；逾期不改正的，处十万元以上三十万元以下罚款，并可对单位主要负责人处一万元以上三万元以下罚款。
（二）违反第十一条第二款规定，未按照规定单独列支相关费用的，责令限期改正；逾期不改正的，处一万元以上十万元以下罚款，并可对单位主要负责人处一千元以上一万元以下罚款。
（三）违反第十九条规定，未按照规定建立专项资金的，责令限期改正；逾期不改正的，处应筹集专项资金一倍的罚款。
（四）违反第二十条规定，未按照规定镶刻建筑铭牌的，责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_d7062fcb715b_61 := inBand 10000000 30000000
theorem rule_d7062fcb715b_61 (fen : Nat) :
    check_d7062fcb715b_61 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_d7062fcb715b_61 9999999, check_d7062fcb715b_61 10000000, check_d7062fcb715b_61 30000000, check_d7062fcb715b_61 30000001) =
    (false, true, true, false) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文
第六十二条　违反本条例第十六条第一款规定，施工图设计文件审查机构未按照法律、法规和强制性标准对施工图设计文件进行审查的，由建设行政管理部门或者其他有关部门处一万元以上十万元以下罚款；情节严重的，撤销对审查机构的认定。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d7062fcb715b_62 := inBand 1000000 10000000
theorem rule_d7062fcb715b_62 (fen : Nat) :
    check_d7062fcb715b_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d7062fcb715b_62 999999, check_d7062fcb715b_62 1000000, check_d7062fcb715b_62 10000000, check_d7062fcb715b_62 10000001) =
    (false, true, true, false) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文
第六十三条　违反本条例第二十四条第一款第一项、第三项、第四项、第五项规定，设计单位的设计文件不符合相关要求的，由建设行政管理部门或者其他有关部门责令限期改正，处十万元以上三十万元以下罚款。造成工程质量和安全事故的，责令停业整顿，降低资质等级；情节严重的，吊销资质证书。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_d7062fcb715b_63 := inBand 10000000 30000000
theorem rule_d7062fcb715b_63 (fen : Nat) :
    check_d7062fcb715b_63 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_d7062fcb715b_63 9999999, check_d7062fcb715b_63 10000000, check_d7062fcb715b_63 30000000, check_d7062fcb715b_63 30000001) =
    (false, true, true, false) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文
第六十四条　违反本条例规定，施工单位有下列情形之一的，由建设行政管理部门或者其他有关部门按照下列规定进行处罚：
（一）违反第二十八条第一款规定，施工单位更换的人员不符合要求的，责令限期改正，处一万元以上十万元以下罚款；情节严重的，责令暂停施工。
（二）违反第三十条第二款规定，施工单位未按照规定安排项目负责人现场监督的，责令限期改正，处二万元以上十万元以下罚款。
（三）违反第三十二条第三款、第四款规定，施工单位未按照规定输入信息或者未进行信息登记的，责令限期改正，处一万元以上三万元以下罚款。
（四）违反第三十三条第三款规定，施工单位或者劳务分包单位未按照规定对首次上岗的施工作业人员安排实习操作的，责令限期改正，处二万元以下罚款；情节严重的，责令暂停施工。
（五）违反第三十五条规定，施工单位未按照规定委托专业监测单位实施监测的，责令限期改正，处十万元以上三十万元以下罚款；情节严重的，责令暂停施工。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d7062fcb715b_64 := inBand 1000000 10000000
theorem rule_d7062fcb715b_64 (fen : Nat) :
    check_d7062fcb715b_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d7062fcb715b_64 999999, check_d7062fcb715b_64 1000000, check_d7062fcb715b_64 10000000, check_d7062fcb715b_64 10000001) =
    (false, true, true, false) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文
第六十五条　违反本条例规定，项目监理机构有下列情形之一的，由建设行政管理部门或者其他有关部门按照下列规定进行处罚：
（一）违反第四十七条规定，未按照规定定期向有关行政管理部门报告的，责令监理单位限期改正；逾期不改正的，处一万元以上三万元以下罚款。
（二）违反第四十八条规定，发现质量和安全事故隐患未及时要求施工单位改正或者暂停施工的，或者施工单位拒不改正或者不停止施工，未及时向有关行政管理部门报告的，责令监理单位限期改正；逾期不改正的，责令停业整顿，并处十万元以上三十万元以下罚款；情节严重的，降低资质等级或者吊销资质证书。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_d7062fcb715b_65 := inBand 1000000 3000000
theorem rule_d7062fcb715b_65 (fen : Nat) :
    check_d7062fcb715b_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d7062fcb715b_65 999999, check_d7062fcb715b_65 1000000, check_d7062fcb715b_65 3000000, check_d7062fcb715b_65 3000001) =
    (false, true, true, false) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文
第六十六条　违反本条例规定，检测单位有下列情形之一的，由建设行政管理部门或者其他有关部门按照下列规定进行处罚：
（一）违反第四十九条第一款规定，检测单位伪造检测数据或者出具虚假检测报告的，责令限期改正，整改期间暂停承接业务，处二万元以上二十万元以下罚款；情节严重的，吊销资质证书。
（二）违反第四十九条第三款规定，检测单位的检测人员未取得资格或者未经考核合格从事检测业务的，责令限期改正，处一万元以上十万元以下罚款。
（三）违反第五十条规定，违反检测回避规定的，责令限期改正，处一万元以上三万元以下罚款。
（四）违反第五十一条规定，未通过检测信息管理系统实施检测或者人为干预检测过程的，责令限期改正，整改期间暂停承接业务，处一万元以上三万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_d7062fcb715b_66 := inBand 2000000 20000000
theorem rule_d7062fcb715b_66 (fen : Nat) :
    check_d7062fcb715b_66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_d7062fcb715b_66 1999999, check_d7062fcb715b_66 2000000, check_d7062fcb715b_66 20000000, check_d7062fcb715b_66 20000001) =
    (false, true, true, false) := by decide

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文
第三十六条　对违反本条例规定，有下列行为之一的单位，由区、县人民政府征兵办公室责令改正，经教育不改的，视情节轻重处以同地区当年义务兵及其家属优待金平均标准两倍以上十倍以下罚款：
（一）不按规定组织公民进行兵役登记的；
（二）隐瞒适龄公民人数或者不接受征兵任务的；
（三）不实施或者不配合有关部门对应征公民进行体格检查、政治审查的；
（四）阻挠公民参加兵役登记、体格检查或者应征入伍的；
（五）隐瞒真实情况、弄虚作假以及采用其他手段庇护公民逃避服兵役的；
（六）录用或者录取受到本条例第三十七条、第三十八条规定处罚的公民就业、就学的。
对有前款行为的单位主要负责人和直接责任人，应当予以行政处分；情节严重的，区、县人民政府征兵办公室并可以对其处以同地区当年义务兵及其家属优待金平均标准五倍以下罚款。
单位违反本条例规定，不接受安置退役义务兵的，由市或者区、县人民政府安置部门责令限期改正，逾期不改正的，处以二万元以上二十万元以下罚款；对单位主要负责人和直接责任人，可以处以二千元以上二万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_881baf7c18cf_36 := inBand 2000000 20000000
theorem rule_881baf7c18cf_36 (fen : Nat) :
    check_881baf7c18cf_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_881baf7c18cf_36 1999999, check_881baf7c18cf_36 2000000, check_881baf7c18cf_36 20000000, check_881baf7c18cf_36 20000001) =
    (false, true, true, false) := by decide

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文
第二十二条　除通过院前急救机构为急诊患者提供转院服务的情形外，院前急救机构应当按照就近、就急以及满足专业治疗需要的原则，决定将患者送往相应的院内急救机构进行救治。患者或者其家属要求送往其他医疗机构的，院前急救医师应当告知其可能存在的风险，并要求其签字确认。
患者有下列情形之一的，一律由院前急救医师决定送往相应的院内急救机构进行救治：
（一）病情危急、有生命危险的；
（二）疑似突发传染病、严重精神障碍的；
（三）法律、行政法规有特别规定的。
任一情形 · 「患者有下列情形之一的，一律由院前急救医师决定送往相应的院内急救机构进行救治：」
-/
def check_28c4a859cadc_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_28c4a859cadc_22 (x1 x2 x3 : Bool) :
    check_28c4a859cadc_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_28c4a859cadc_22, and_assoc]
example : (check_28c4a859cadc_22 false false false, check_28c4a859cadc_22 false false true, check_28c4a859cadc_22 true false false) =
    (false, true, true) := by decide

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文
第五十九条　违反本条例第十一条规定，擅自开展院前急救医疗服务的，由卫生健康行政部门责令改正，处一万元以上三万元以下的罚款；情节严重的，处三万元以上十万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_28c4a859cadc_59 := inBand 1000000 3000000
theorem rule_28c4a859cadc_59 (fen : Nat) :
    check_28c4a859cadc_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_28c4a859cadc_59 999999, check_28c4a859cadc_59 1000000, check_28c4a859cadc_59 3000000, check_28c4a859cadc_59 3000001) =
    (false, true, true, false) := by decide

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文
第六十条　违反本条例第十四条第三款规定，使用救护车开展非院前急救医疗服务活动的，由卫生健康行政部门责令改正，处一千元以上一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款。使用救护车开展非院前急救医疗服务活动所产生的费用，由相关责任人承担。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_28c4a859cadc_60 := inBand 100000 1000000
theorem rule_28c4a859cadc_60 (fen : Nat) :
    check_28c4a859cadc_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_28c4a859cadc_60 99999, check_28c4a859cadc_60 100000, check_28c4a859cadc_60 1000000, check_28c4a859cadc_60 1000001) =
    (false, true, true, false) := by decide

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文
第六十一条　违反本条例第十四条第四款规定，社会车辆使用"120"等标志图案的，由卫生健康行政部门责令改正，处一万元以上三万元以下的罚款；情节严重的，处三万元以上十万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_28c4a859cadc_61 := inBand 1000000 3000000
theorem rule_28c4a859cadc_61 (fen : Nat) :
    check_28c4a859cadc_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_28c4a859cadc_61 999999, check_28c4a859cadc_61 1000000, check_28c4a859cadc_61 3000000, check_28c4a859cadc_61 3000001) =
    (false, true, true, false) := by decide

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文
第二十二条　开展公开募捐，应当制定募捐方案，并在开展募捐活动十日前报慈善组织登记的民政部门备案。
慈善组织在其登记的民政部门管辖区域外，以在公共场所设置募捐箱，举办面向社会公众的义演、义赛、义卖、义展、义拍、慈善晚会等方式开展公开募捐的，除向其登记的民政部门备案外，还应当同时向开展募捐活动所在地的民政部门备案。
慈善组织为应对重大自然灾害、事故灾难和公共卫生事件等突发事件，无法在开展公开募捐活动前办理募捐方案备案的，应当先行告知其登记的民政部门，并在募捐活动开始后十日内补办备案手续。
日数余量 · 「十日内」
-/
def check_c72788648042_22 := remaining .day 10
theorem rule_c72788648042_22 (used : Nat) :
    (∃ r : Int, check_c72788648042_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c72788648042_22 .day 9, check_c72788648042_22 .day 10, check_c72788648042_22 .day 11, check_c72788648042_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文
第五十三条　捐赠人有权向慈善组织查询其捐赠财产使用情况的有关信息，慈善组织应当在十个工作日内予以答复；捐赠人对答复有异议的，可以要求慈善组织进行核实；经核实仍有争议的，捐赠人可以提请民政部门依法进行核查。
工作日数余量 · 「十个工作日内」
-/
def check_c72788648042_53 := remaining .workday 10
theorem rule_c72788648042_53 (used : Nat) :
    (∃ r : Int, check_c72788648042_53 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c72788648042_53 .workday 9, check_c72788648042_53 .workday 10, check_c72788648042_53 .workday 11, check_c72788648042_53 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文
第十二条　技术交易中禁止下列行为：
（一）窃取或者侵占他人拥有的技术从事技术交易；
（二）以欺骗、胁迫等手段从事技术交易；
（三）法律、法规禁止的其他行为。
禁止行为 · 「技术交易中禁止下列行为：」
-/
def check_2c0142faf49a_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2c0142faf49a_12 (x1 x2 x3 : Bool) :
    check_2c0142faf49a_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2c0142faf49a_12, and_assoc]
example : (check_2c0142faf49a_12 false false false, check_2c0142faf49a_12 false false true, check_2c0142faf49a_12 true false false) =
    (false, true, true) := by decide

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文
第十五条　设立技术交易服务机构应当具备下列条件：
（一）有明确的业务方向和与其相对应的专用名称；
（二）有与服务范围、规模相适应的专业人员和管理人员；专职的专业人员中应当具有一定数额的中级以上的专业技术人员；
（三）有固定的场所和必需的资金、设施；
（四）有组织章程和服务规范。
全部条件 · 「设立技术交易服务机构应当具备下列条件：」
-/
def check_2c0142faf49a_15 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_2c0142faf49a_15 (x1 x2 x3 x4 : Bool) :
    check_2c0142faf49a_15 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_2c0142faf49a_15, and_assoc]
example : (check_2c0142faf49a_15 true true true true, check_2c0142faf49a_15 true true true false, check_2c0142faf49a_15 false true true true) =
    (true, false, false) := by decide

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文
第四十八条　违反第四十一条规定，建设单位擅自封堵排水管道或者经批准临时封堵后未按照要求予以恢复的，由市水务行政执法机构或者区水务部门责令改正，处五万元以上三十万元以下罚款。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_efc9d9465cf8_48 := inBand 5000000 30000000
theorem rule_efc9d9465cf8_48 (fen : Nat) :
    check_efc9d9465cf8_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_efc9d9465cf8_48 4999999, check_efc9d9465cf8_48 5000000, check_efc9d9465cf8_48 30000000, check_efc9d9465cf8_48 30000001) =
    (false, true, true, false) := by decide

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文
第四十九条　违反第四十二条第二款规定，排水与污水处理设施运行维护单位未履行紧急排放口启用报告义务的，由市水务行政执法机构或者区水务部门责令改正，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_efc9d9465cf8_49 := inBand 2000000 5000000
theorem rule_efc9d9465cf8_49 (fen : Nat) :
    check_efc9d9465cf8_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_efc9d9465cf8_49 1999999, check_efc9d9465cf8_49 2000000, check_efc9d9465cf8_49 5000000, check_efc9d9465cf8_49 5000001) =
    (false, true, true, false) := by decide

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文
第五十条　违反第四十三条第二款规定，建设单位未将经专家论证通过的设施保护方案报水务部门备案的，由市水务行政执法机构或者区水务部门责令改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_efc9d9465cf8_50 := inBand 500000 2000000
theorem rule_efc9d9465cf8_50 (fen : Nat) :
    check_efc9d9465cf8_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_efc9d9465cf8_50 499999, check_efc9d9465cf8_50 500000, check_efc9d9465cf8_50 2000000, check_efc9d9465cf8_50 2000001) =
    (false, true, true, false) := by decide

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文
第五十一条　违反第四十五条规定，从事危及排水与污水处理设施安全活动的，由市水务行政执法机构或者区水务部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_efc9d9465cf8_51 := inBand 10000000 30000000
theorem rule_efc9d9465cf8_51 (fen : Nat) :
    check_efc9d9465cf8_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_efc9d9465cf8_51 9999999, check_efc9d9465cf8_51 10000000, check_efc9d9465cf8_51 30000000, check_efc9d9465cf8_51 30000001) =
    (false, true, true, false) := by decide

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文
第五十二条　市、区水务部门、其他有关行政管理部门和镇（乡）人民政府及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由其所在单位或者上级主管部门依法给予处分：
（一）未依法履行排水与污水处理设施建设、维护、保护等职责的；
（二）未依法实施行政许可的；
（三）未依法调查处理有关危及排水与污水处理设施安全活动的投诉、举报，致使公共利益受到严重损害的；
（四）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「市、区水务部门、其他有关行政管理部门和镇（乡）人民政府及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由其所在单位或者上级主管部门依法给予处分：」
-/
def check_efc9d9465cf8_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_efc9d9465cf8_52 (x1 x2 x3 x4 : Bool) :
    check_efc9d9465cf8_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_efc9d9465cf8_52, and_assoc]
example : (check_efc9d9465cf8_52 false false false false, check_efc9d9465cf8_52 false false false true, check_efc9d9465cf8_52 true false false false) =
    (false, true, true) := by decide

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文
第五十五条　本市鼓励数据交易活动，有下列情形之一的，不得交易：
（一）危害国家安全、公共利益，侵害个人隐私的；
（二）未经合法权利人授权同意的；
（三）法律、法规规定禁止交易的其他情形。
任一情形 · 「本市鼓励数据交易活动，有下列情形之一的，不得交易：」
-/
def check_73ae098bb7c2_55 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_73ae098bb7c2_55 (x1 x2 x3 : Bool) :
    check_73ae098bb7c2_55 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_73ae098bb7c2_55, and_assoc]
example : (check_73ae098bb7c2_55 false false false, check_73ae098bb7c2_55 false false true, check_73ae098bb7c2_55 true false false) =
    (false, true, true) := by decide

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文
第九十一条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_73ae098bb7c2_91 := reached 20220101
theorem rule_73ae098bb7c2_91 (d : Nat) (h : check_73ae098bb7c2_91 d) (later : Nat) (le : d ≤ later) :
    check_73ae098bb7c2_91 later := reached_later h le
example : ¬ check_73ae098bb7c2_91 20211231 ∧ check_73ae098bb7c2_91 20220101 := by
  unfold check_73ae098bb7c2_91 reached
  decide

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文
第十条　开办营业性文化娱乐场所应当符合下列条件：
（一）具有符合标准的经营场所及配套设施；
（二）场所的建筑结构安全合理，消防设施齐全有效，并取得消防合格证书；
（三）卫生、通风、防噪声等设施符合标准；
（四）有规定数额的注册资金；
（五）有必要的管理制度。
全部条件 · 「开办营业性文化娱乐场所应当符合下列条件：」
-/
def check_108575d75441_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_108575d75441_10 (x1 x2 x3 x4 x5 : Bool) :
    check_108575d75441_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_108575d75441_10, and_assoc]
example : (check_108575d75441_10 true true true true true, check_108575d75441_10 true true true true false, check_108575d75441_10 false true true true true) =
    (true, false, false) := by decide

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文
第十一条　成立营业性演出队应当符合下列条件：
（一）有熟悉业务并经市文化行政管理部门考核合格的负责人；
（二）有必要的乐器和表演的节目；
（三）有必要的管理制度。
全部条件 · 「成立营业性演出队应当符合下列条件：」
-/
def check_108575d75441_11 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_108575d75441_11 (x1 x2 x3 : Bool) :
    check_108575d75441_11 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_108575d75441_11, and_assoc]
example : (check_108575d75441_11 true true true, check_108575d75441_11 true true false, check_108575d75441_11 false true true) =
    (true, false, false) := by decide

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文
第十二条　成立营业性时装表演队应当符合下列条件：
（一）有具备一定专业知识和管理能力的负责人；
（二）有固定的办公地点、排练场所和演出必需的器材设备；
（三）有规定数额的资金；
（四）有必要的管理制度。
全部条件 · 「成立营业性时装表演队应当符合下列条件：」
-/
def check_108575d75441_12 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_108575d75441_12 (x1 x2 x3 x4 : Bool) :
    check_108575d75441_12 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_108575d75441_12, and_assoc]
example : (check_108575d75441_12 true true true true, check_108575d75441_12 true true true false, check_108575d75441_12 false true true true) =
    (true, false, false) := by decide

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文
第十四条　设立文化娱乐经纪机构应当符合下列条件：
（一）有具备一定业务水平和管理能力的负责人及熟悉业务的从业人员；
（二）有固定的办公地点和与经营范围相适应的设施；
（三）实行独立核算、自主经营、自负盈亏；
（四）有规定数额的注册资金；
（五）有必要的管理制度。
全部条件 · 「设立文化娱乐经纪机构应当符合下列条件：」
-/
def check_108575d75441_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_108575d75441_14 (x1 x2 x3 x4 x5 : Bool) :
    check_108575d75441_14 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_108575d75441_14, and_assoc]
example : (check_108575d75441_14 true true true true true, check_108575d75441_14 true true true true false, check_108575d75441_14 false true true true true) =
    (true, false, false) := by decide

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文
第三十四条　对违反本条例规定，未按规定携带《演出许可证》的，由市社会文化管理处或者区、县文化行政管理部门给予警告，并可以对单位（含个体工商户，下同）处以五百元以上五万元以下的罚款，对个人处以五十元以上五千元以下的罚款，有违法所得和非法财物的，没收违法所得和非法财物。
违反前款规定，情节严重的，市文化行政管理部门或者区、县文化行政管理部门可以并处责令停业、吊销《文化经营许可证》、《演出许可证》。
罚款区间 · 「五百元以上五万元以下的罚款」
-/
def check_108575d75441_34 := inBand 50000 5000000
theorem rule_108575d75441_34 (fen : Nat) :
    check_108575d75441_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 4950000 :=
  offset_iff 50000 5000000 fen (by decide)
example : (check_108575d75441_34 49999, check_108575d75441_34 50000, check_108575d75441_34 5000000, check_108575d75441_34 5000001) =
    (false, true, true, false) := by decide

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文
第三十五条　对违反本条例规定，有下列行为之一的，由市社会文化管理处或者区、县文化行政管理部门没收其违法所得和非法财物，并对单位处以一千元以上十万元以下的罚款，对个人处以二百元以上二万元以下的罚款：
（一）聘用无《演出许可证》的演出队的；
（二）出借、出租、涂改或者伪造《文化经营许可证》、《演出许可证》的；
（三）外省、自治区、直辖市表演队或者个人未向市文化行政管理部门办理手续，在本市从事文化娱乐经营活动的；
（四）未经许可，组织外国或者香港特别行政区、澳门特别行政区、台湾地区的表演团体或者个人来本市营业性文化娱乐场所演出的。
违反前款规定，情节严重的，市文化行政管理部门或者区、县文化行政管理部门可以并处责令停业、吊销《文化经营许可证》、《演出许可证》。
罚款区间 · 「一千元以上十万元以下的罚款」
-/
def check_108575d75441_35 := inBand 100000 10000000
theorem rule_108575d75441_35 (fen : Nat) :
    check_108575d75441_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 9900000 :=
  offset_iff 100000 10000000 fen (by decide)
example : (check_108575d75441_35 99999, check_108575d75441_35 100000, check_108575d75441_35 10000000, check_108575d75441_35 10000001) =
    (false, true, true, false) := by decide

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文
第三十八条　文化行政管理部门或者市社会文化管理处对违反本条例的单位和个人给予行政处罚，应当出具行政处罚决定书。收缴罚没款应当出具市财政部门统一制发的罚没款收据。罚没款全部上缴国库。
市或者区、县文化行政管理部门应当在作出吊销《文化经营许可证》处罚决定之日起七日内，将处罚决定抄告有关行政管理部门。
日数余量 · 「七日内」
-/
def check_108575d75441_38 := remaining .day 7
theorem rule_108575d75441_38 (used : Nat) :
    (∃ r : Int, check_108575d75441_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_108575d75441_38 .day 6, check_108575d75441_38 .day 7, check_108575d75441_38 .day 8, check_108575d75441_38 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文
第六十三条　旅游经营者及其从业人员不得有下列行为：
（一）组织或者提供损害国家利益、民族尊严和违反社会公德的活动；
（二）超越核定范围经营旅游业务；
（三）假冒其他旅游经营者的注册商标、品牌、质量认证标志，或者擅自使用其他旅游经营者的名称；
（四）对服务范围、内容、标准等做虚假宣传；
（五）法律、法规和规章禁止的其他行为。
禁止行为 · 「旅游经营者及其从业人员不得有下列行为：」
-/
def check_e522a675232f_63 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e522a675232f_63 (x1 x2 x3 x4 x5 : Bool) :
    check_e522a675232f_63 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e522a675232f_63, and_assoc]
example : (check_e522a675232f_63 false false false false false, check_e522a675232f_63 false false false false true, check_e522a675232f_63 true false false false false) =
    (false, true, true) := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文
第六十五条　旅游行政管理部门应当健全旅游投诉制度，设立并公布投诉电话，接受旅游者的投诉。旅游行政管理部门在接到旅游者投诉后，属于本部门处理的，应当在四十五日内作出处理决定，并答复投诉者；对应当由其他部门处理的，应当在五个工作日内转交有关部门处理，并告知投诉者。
日数余量 · 「四十五日内」
-/
def check_e522a675232f_65 := remaining .day 45
theorem rule_e522a675232f_65 (used : Nat) :
    (∃ r : Int, check_e522a675232f_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_e522a675232f_65 .day 44, check_e522a675232f_65 .day 45, check_e522a675232f_65 .day 46, check_e522a675232f_65 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文
第六十七条　旅游经营者违反本条例第四十五条第一款的规定，强行出售联票、套票的，由旅游行政管理部门责令改正，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_e522a675232f_67 := inBand 200000 1000000
theorem rule_e522a675232f_67 (fen : Nat) :
    check_e522a675232f_67 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e522a675232f_67 199999, check_e522a675232f_67 200000, check_e522a675232f_67 1000000, check_e522a675232f_67 1000001) =
    (false, true, true, false) := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文
第六十九条　旅行社违反本条例第五十三条第一款、第三款的规定，使用不符合规定的车辆、船舶承担旅游运输的，由旅游行政管理部门责令改正，没收违法所得，并处五千元以上五万元以下的罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下的罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处二千元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_e522a675232f_69 := inBand 500000 5000000
theorem rule_e522a675232f_69 (fen : Nat) :
    check_e522a675232f_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_e522a675232f_69 499999, check_e522a675232f_69 500000, check_e522a675232f_69 5000000, check_e522a675232f_69 5000001) =
    (false, true, true, false) := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文
第七十条　旅行社、景区（点）违反本条例第五十五条第三款规定，安排不符合规定的导游人员为旅游者提供服务的，由旅游行政管理部门责令改正，没收违法所得，并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_e522a675232f_70 := inBand 100000 1000000
theorem rule_e522a675232f_70 (fen : Nat) :
    check_e522a675232f_70 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_e522a675232f_70 99999, check_e522a675232f_70 100000, check_e522a675232f_70 1000000, check_e522a675232f_70 1000001) =
    (false, true, true, false) := by decide

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文
第三十二条　禁止下列影响无障碍设施正常使用的行为：
（一）损坏、擅自占用无障碍设施；
（二）擅自改变无障碍设施用途；
（三）法律、法规规定的其他禁止行为。
禁止行为 · 「禁止下列影响无障碍设施正常使用的行为：」
-/
def check_8ffd735b1987_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8ffd735b1987_32 (x1 x2 x3 : Bool) :
    check_8ffd735b1987_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8ffd735b1987_32, and_assoc]
example : (check_8ffd735b1987_32 false false false, check_8ffd735b1987_32 false false true, check_8ffd735b1987_32 true false false) =
    (false, true, true) := by decide

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文
第八十条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_8ffd735b1987_80 := reached 20230301
theorem rule_8ffd735b1987_80 (d : Nat) (h : check_8ffd735b1987_80 d) (later : Nat) (le : d ≤ later) :
    check_8ffd735b1987_80 later := reached_later h le
example : ¬ check_8ffd735b1987_80 20230228 ∧ check_8ffd735b1987_80 20230301 := by
  unfold check_8ffd735b1987_80 reached
  decide

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文
第四十五条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_374ee63cd649_45 := reached 20221101
theorem rule_374ee63cd649_45 (d : Nat) (h : check_374ee63cd649_45 d) (later : Nat) (le : d ≤ later) :
    check_374ee63cd649_45 later := reached_later h le
example : ¬ check_374ee63cd649_45 20221031 ∧ check_374ee63cd649_45 20221101 := by
  unfold check_374ee63cd649_45 reached
  decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文
第二十一条　当选村民委员会成员的人数少于应选名额时，当选人数达到三人的，不足的名额是否暂缺，由村民会议或者村民代表会议决定；当选人数未达到三人的，不足的名额，应当在三十日内另行选举。另行选举村民委员会时，根据第一次投票时得赞成票多少的顺序，按照差额确定候选人名单，候选人以得赞成票多的当选，但是得赞成票数不得少于选票的三分之一。
村民委员会主任暂缺的，由得票多的副主任临时主持村民委员会工作；村民委员会主任、副主任都暂缺的，由得票多的委员临时主持村民委员会工作；得票相等的，由村民会议或者村民代表会议确定临时主持村民委员会工作的成员。
日数余量 · 「三十日内」
-/
def check_c9dfe2428413_21 := remaining .day 30
theorem rule_c9dfe2428413_21 (used : Nat) :
    (∃ r : Int, check_c9dfe2428413_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c9dfe2428413_21 .day 29, check_c9dfe2428413_21 .day 30, check_c9dfe2428413_21 .day 31, check_c9dfe2428413_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文
第二十四条　在新一届村民委员会产生当日，上一届村民委员会应当向新一届村民委员会移交公章，并在十日内将村民委员会的公共财物、财务账目、债权债务凭证、档案资料等移交完毕。工作移交由村民选举委员会主持，由乡、镇人民政府监督。逾期不移交的，乡、镇人民政府应当督促移交。不移交造成村集体或者村民财产损失的，由相关责任人依法承担赔偿责任。
日数余量 · 「十日内」
-/
def check_c9dfe2428413_24 := remaining .day 10
theorem rule_c9dfe2428413_24 (used : Nat) :
    (∃ r : Int, check_c9dfe2428413_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c9dfe2428413_24 .day 9, check_c9dfe2428413_24 .day 10, check_c9dfe2428413_24 .day 11, check_c9dfe2428413_24 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文
第二十七条　本村五分之一以上有选举权的村民或者三分之一以上的村民代表，可以联名要求罢免村民委员会成员。
乡、镇人民政府对具有下列情形的村民委员会成员，可以向村民委员会提出罢免建议：
（一）连续三个月以上不履行职责的；
（二）违反法律、法规造成人员重大伤亡或者集体经济重大损失的；
（三）滥用职权、谋取私利，损害集体经济利益，引起村民严重不满的。
罢免要求和罢免建议应当提出罢免理由。被提出罢免的村民委员会成员有权提出申辩意见。村民委员会应当在接到罢免要求或者罢免建议后三十日内召集村民会议投票表决。罢免村民委员会成员，须有登记参加选举的村民过半数投票，并须经投票的村民过半数通过。
村民委员会逾期不召集村民会议表决罢免要求或者罢免建议，由乡、镇人民政府责令改正，逾期不改正的，乡、镇人民政府可以召集村民会议投票表决罢免要求或者罢免建议。
日数余量 · 「三十日内」
-/
def check_c9dfe2428413_27 := remaining .day 30
theorem rule_c9dfe2428413_27 (used : Nat) :
    (∃ r : Int, check_c9dfe2428413_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c9dfe2428413_27 .day 29, check_c9dfe2428413_27 .day 30, check_c9dfe2428413_27 .day 31, check_c9dfe2428413_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市查处车辆非法客运若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edbe172d7e
原文
第四条　对违反本规定第二条第一款规定的，按照法律、行政法规和本市地方性法规的有关规定，由交通行政管理部门扣押从事非法客运活动的车辆并予以处罚；对从事非法客运活动再次被查获且存在安全隐患的，依法定程序没收用于从事非法客运活动的车辆。对从事非法客运活动的驾驶人，由公安交通行政管理部门暂扣其机动车驾驶证三个月至六个月；对有依法应当吊销机动车驾驶证的道路交通安全违法行为的，吊销其机动车驾驶证。
违反本规定第二条第二款规定的，由公安交通行政管理部门负责道路检查，收集有关证据后，将案件材料移送交通行政管理部门，由交通行政管理部门处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_eed2b0ea80db_4 := inBand 100000 500000
theorem rule_eed2b0ea80db_4 (fen : Nat) :
    check_eed2b0ea80db_4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_eed2b0ea80db_4 99999, check_eed2b0ea80db_4 100000, check_eed2b0ea80db_4 500000, check_eed2b0ea80db_4 500001) =
    (false, true, true, false) := by decide

/- 《上海市查处车辆非法客运若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edbe172d7e
原文
第五条　违反本规定第三条规定假冒客运出租汽车的，由交通行政管理部门没收其车辆和专用营运标识、设施，并可处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_eed2b0ea80db_5 := inBand 1000000 5000000
theorem rule_eed2b0ea80db_5 (fen : Nat) :
    check_eed2b0ea80db_5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_eed2b0ea80db_5 999999, check_eed2b0ea80db_5 1000000, check_eed2b0ea80db_5 5000000, check_eed2b0ea80db_5 5000001) =
    (false, true, true, false) := by decide

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文
第五十七条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_d5645e67f5b6_57 := reached 20211201
theorem rule_d5645e67f5b6_57 (d : Nat) (h : check_d5645e67f5b6_57 d) (later : Nat) (le : d ≤ later) :
    check_d5645e67f5b6_57 later := reached_later h le
example : ¬ check_d5645e67f5b6_57 20211130 ∧ check_d5645e67f5b6_57 20211201 := by
  unfold check_d5645e67f5b6_57 reached
  decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文
第三十七条　单位和个人发现检验检测机构有违反本条例规定的行为的，有权向检验检测监督管理部门投诉、举报。
检验检测监督管理部门接到投诉、举报，属于本部门职责的，应当依法及时处理；不属于本部门职责的，应当告知投诉、举报人，对能够确定有权处理部门的，应当在五个工作日内移交有权处理的部门。
工作日数余量 · 「五个工作日内」
-/
def check_7efc45a17005_37 := remaining .workday 5
theorem rule_7efc45a17005_37 (used : Nat) :
    (∃ r : Int, check_7efc45a17005_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_7efc45a17005_37 .workday 4, check_7efc45a17005_37 .workday 5, check_7efc45a17005_37 .workday 6, check_7efc45a17005_37 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文
第四十二条　违反本条例第十三条第一款规定，检验检测机构在从事检验检测活动中发现被检对象不符合法定要求或者强制性标准，可能存在严重危害环境或者公共安全情形时，未立即向检验检测监督管理部门报告的，由检验检测监督管理部门没收其所收取的检验检测费用，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_7efc45a17005_42 := inBand 1000000 10000000
theorem rule_7efc45a17005_42 (fen : Nat) :
    check_7efc45a17005_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7efc45a17005_42 999999, check_7efc45a17005_42 1000000, check_7efc45a17005_42 10000000, check_7efc45a17005_42 10000001) =
    (false, true, true, false) := by decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文
第四十三条　违反本条例第十八条第一项规定，检验检测机构伪造、变造检验检测数据、结果，或者以其他方式出具虚假检验检测数据、结果的，由检验检测监督管理部门责令改正，没收其所收取的检验检测费用，并处检验检测费用五倍以上十倍以下的罚款；检验检测费用不足一万元的，并处五万元以上十万元以下的罚款；情节严重的，依法吊销其资质许可证。
对出具虚假检验检测数据、结果直接负责的主管人员和检验检测人员，处一万元以上五万元以下的罚款，并依法禁止其从事检验检测活动。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7efc45a17005_43 := inBand 5000000 10000000
theorem rule_7efc45a17005_43 (fen : Nat) :
    check_7efc45a17005_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7efc45a17005_43 4999999, check_7efc45a17005_43 5000000, check_7efc45a17005_43 10000000, check_7efc45a17005_43 10000001) =
    (false, true, true, false) := by decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文
第四十四条　违反本条例第十八条第二项规定，检验检测机构伪造、变造检验检测机构印章、资质许可标志或者检验检测人员签字的，由检验检测监督管理部门责令改正，没收其所收取的检验检测费用，并处一万元以上十万元以下的罚款。
对实施伪造、变造行为的检验检测人员处二千元以上二万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_7efc45a17005_44 := inBand 1000000 10000000
theorem rule_7efc45a17005_44 (fen : Nat) :
    check_7efc45a17005_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7efc45a17005_44 999999, check_7efc45a17005_44 1000000, check_7efc45a17005_44 10000000, check_7efc45a17005_44 10000001) =
    (false, true, true, false) := by decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文
第四十六条　检验检测机构有下列情形之一的，由检验检测监督管理部门责令改正，并处一万元以上五万元以下的罚款：
（一）违反本条例第十五条第二款规定，聘用法律、法规禁止从事检验检测活动的人员的；
（二）违反本条例第十六条第二款规定，出具的检验检测数据、结果失实的；
（三）违反本条例第二十三条第一款规定，未按照相关标准、技术规范进行检验检测，或者出具的检验检测报告不符合要求的；
（四）违反本条例第二十五条第一款规定，未按照规定保存原始记录和检验检测报告的。
任一情形 · 「检验检测机构有下列情形之一的，由检验检测监督管理部门责令改正，并处一万元以上五万元以下的罚款：」
-/
def check_7efc45a17005_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7efc45a17005_46 (x1 x2 x3 x4 : Bool) :
    check_7efc45a17005_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7efc45a17005_46, and_assoc]
example : (check_7efc45a17005_46 false false false false, check_7efc45a17005_46 false false false true, check_7efc45a17005_46 true false false false) =
    (false, true, true) := by decide

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文
第三十二条　对违反本条例规定的单位和个人，按照下列规定予以处罚：
（一）未经批准擅自设立殡葬服务单位的，殡仪馆、公墓、骨灰堂、殡仪服务站擅自扩大占地面积的，制造、销售封建迷信殡葬用品的，按照国务院《殡葬管理条例》处罚；
（二）未取得殡葬服务证、殡葬服务证未经验审或者验审不合格从事殡葬服务活动的，由民政部门责令停产停业，没收违法所得，情节轻微的，可以并处二千元以上一万元以下罚款，情节严重的，可以并处一万元以上五万元以下罚款；
（三）擅自将遗体运出本市的，市民政部门可以处二千元以上一万元以下罚款；
（四）违反规定出售墓穴、骨灰存放格位的，由区民政部门责令停止违法活动，没收违法所得，可以并处违法所得一倍以上三倍以下罚款；
（五）在经营活动中实施未按照规定明码标价、价格欺诈等不正当价格行为，以及虚假宣传等不正当竞争行为的，由市场监管部门依法查处；
（六）在殡葬活动中泄露死者及其亲属个人信息等侵犯人身权利，以及扰乱公共秩序、危害公共安全构成违反治安管理行为的，由公安部门依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_39929d89fc2b_32 := inBand 1000000 5000000
theorem rule_39929d89fc2b_32 (fen : Nat) :
    check_39929d89fc2b_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_39929d89fc2b_32 999999, check_39929d89fc2b_32 1000000, check_39929d89fc2b_32 5000000, check_39929d89fc2b_32 5000001) =
    (false, true, true, false) := by decide

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文
第四十五条　当事人对婚前医学检查、遗传病诊断和产前诊断结果有异议的，可以在接到诊断书之日起十五日内，向市母婴保健医学技术鉴定委员会提出书面申请。
市母婴保健医学技术鉴定委员会应当在收到书面申请之日起三十日内作出鉴定结论。特殊情况可以适当延长，但是延长时间不得超过六十日。
日数余量 · 「十五日内」
-/
def check_014077948906_45 := remaining .day 15
theorem rule_014077948906_45 (used : Nat) :
    (∃ r : Int, check_014077948906_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_014077948906_45 .day 14, check_014077948906_45 .day 15, check_014077948906_45 .day 16, check_014077948906_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文
第三十条　国家机关、社会团体、企业事业单位以及其他组织有下列行为之一的，由区、县人民政府责令改正、通报批评，并可以处五千元以上二万元以下的罚款；对单位直接负责的主管人员和其他直接责任人员可以处三百元以上三千元以下的罚款：
（一）拖延或者拒绝按规定完成编组任务的；
（二）阻挠民兵预备役人员参加军事训练或者执行战备执勤任务的；
（三）降低民兵预备役人员参加军事训练或者执行战备执勤任务期间应当享受的工资、奖金等待遇的。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_23c078f79e1b_30 := inBand 500000 2000000
theorem rule_23c078f79e1b_30 (fen : Nat) :
    check_23c078f79e1b_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_23c078f79e1b_30 499999, check_23c078f79e1b_30 500000, check_23c078f79e1b_30 2000000, check_23c078f79e1b_30 2000001) =
    (false, true, true, false) := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文
第十六条　机场地区禁止下列危害或者可能危害民用航空安全的行为：
（一）无有效机场控制区通行证件进入机场控制区；
（二）携带危害民用航空安全的危险品进入候机楼、乘坐航空器或者在行李、货物中夹带危险品托运；
（三）强行登、占航空器；
（四）攀（钻）越、损毁机场围界设施以及安全防护设施，或者损毁明显标志；
（五）放养牲畜、狩猎、晾晒谷物、教练驾驶车辆；
（六）其他危害民用航空安全的行为。
禁止行为 · 「机场地区禁止下列危害或者可能危害民用航空安全的行为：」
-/
def check_a263785f8cf4_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a263785f8cf4_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a263785f8cf4_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a263785f8cf4_16, and_assoc]
example : (check_a263785f8cf4_16 false false false false false false, check_a263785f8cf4_16 false false false false false true, check_a263785f8cf4_16 true false false false false false) =
    (false, true, true) := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文
第二十七条　机场地区禁止下列扰乱或者妨碍公共秩序的行为：
（一）破坏标志、标牌以及电子显示屏等引导性标识；
（二）损坏公用电话、路灯、邮筒或者其他公共设施；
（三）无照设摊经营、兜售物品；
（四）其他扰乱或者妨碍公共秩序的行为。
禁止行为 · 「机场地区禁止下列扰乱或者妨碍公共秩序的行为：」
-/
def check_a263785f8cf4_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a263785f8cf4_27 (x1 x2 x3 x4 : Bool) :
    check_a263785f8cf4_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a263785f8cf4_27, and_assoc]
example : (check_a263785f8cf4_27 false false false false, check_a263785f8cf4_27 false false false true, check_a263785f8cf4_27 true false false false) =
    (false, true, true) := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文
第三十四条　机场地区禁止下列违反环境保护管理规定的行为：
（一）焚烧产生有毒、有害烟尘和恶臭气体的物质；
（二）施工、运输、装卸和生产中产生大量粉尘、扬尘；
（三）违反规定安装空调器和冷却设施；
（四）任意排放油类、酸液、碱液和未经消毒处理的含病原体的污水。
禁止行为 · 「机场地区禁止下列违反环境保护管理规定的行为：」
-/
def check_a263785f8cf4_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a263785f8cf4_34 (x1 x2 x3 x4 : Bool) :
    check_a263785f8cf4_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a263785f8cf4_34, and_assoc]
example : (check_a263785f8cf4_34 false false false false, check_a263785f8cf4_34 false false false true, check_a263785f8cf4_34 true false false false) =
    (false, true, true) := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文
第三十六条　机场地区禁止下列违反道路管理规定的行为：
（一）擅自占用道路；
（二）擅自挖掘道路；
（三）占用桥面、隧道堆物、设摊；
（四）占用道路堆放超过道路限载的重物；
（五）车辆载物拖刮路面；
（六）直接在路面拌和混凝土等有损道路的各种作业；
（七）利用桥梁、隧道进行牵拉、吊装等施工作业；
（八）挪动、毁损窨井盖等道路附属设施；
（九）未在道路施工现场设置明显标志和安全防护设施。
禁止行为 · 「机场地区禁止下列违反道路管理规定的行为：」
-/
def check_a263785f8cf4_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_a263785f8cf4_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_a263785f8cf4_36 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_a263785f8cf4_36, and_assoc]
example : (check_a263785f8cf4_36 false false false false false false false false false, check_a263785f8cf4_36 false false false false false false false false true, check_a263785f8cf4_36 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文
第五十二条　违反本条例第十七条规定，有关作业单位不清除地面油污的，机场管理机构可处以一万元以上十万元以下的罚款。
违反本条例第二十七条第三项、第三十条、第三十一条第一款、第三十三条第一款和第二款、第三十四条、第三十六条、第三十七条、第三十八条、第三十九条的规定，由机场管理机构分别依照有关规划、市容和环境卫生管理、出租汽车管理、绿化管理、环境保护、道路管理、建筑管理等法律、法规的规定实施行政处罚。
对于违反本条例规定，属于前两款规定由机场管理机构实施行政处罚以外的行为，机场管理机构发现后应当予以制止，并及时告知或者送交有关行政管理部门处理。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_a263785f8cf4_52 := inBand 1000000 10000000
theorem rule_a263785f8cf4_52 (fen : Nat) :
    check_a263785f8cf4_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a263785f8cf4_52 999999, check_a263785f8cf4_52 1000000, check_a263785f8cf4_52 10000000, check_a263785f8cf4_52 10000001) =
    (false, true, true, false) := by decide

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文
第四十三条　违反本条例规定，有下列行为之一的，由市或者区民防办给予警告，责令限期改正，可以并处罚款：
（一）新建民用建筑少建防空地下室或者不缴、少缴民防工程建设费的，处以一万元以上十万元以下罚款；
（二）出租或者使用未经验收或者验收不合格的民防工程的，对个人处以一千元以上五千元以下罚款，对单位处以一万元以上五万元以下罚款；造成损失的，应当依法予以赔偿；
（三）平时利用民防工程不按照规定办理备案手续的，对个人处以一百元以上一千元以下罚款，对单位处以五百元以上五千元以下罚款。
罚没款全部上缴国库。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_aca421d320bd_43 := inBand 1000000 10000000
theorem rule_aca421d320bd_43 (fen : Nat) :
    check_aca421d320bd_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_aca421d320bd_43 999999, check_aca421d320bd_43 1000000, check_aca421d320bd_43 10000000, check_aca421d320bd_43 10000001) =
    (false, true, true, false) := by decide

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文
第四十四条　违反本条例规定，有下列行为之一的，由本级人民政府或者有关部门对其直接负责的主管人员和其他直接责任人员给予行政处分：
（一）民防办或者其他有关部门未按照规定拟定应急预案的；
（二）民防重点防护目标单位或者其上级管理部门不拟定本单位、本部门应急抢险抢修方案的；
（三）受灾或者发生灾害性事故的单位，不及时报告、报警或者不采取紧急措施控制危害源，不配合应急救援的；
（四）民防应急救援组织不执行市和区人民政府或者由其授权部门指令的；
（五）挪用民防工程建设费，尚不构成犯罪的。
任一情形 · 「违反本条例规定，有下列行为之一的，由本级人民政府或者有关部门对其直接负责的主管人员和其他直接责任人员给予行政处分：」
-/
def check_aca421d320bd_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_aca421d320bd_44 (x1 x2 x3 x4 x5 : Bool) :
    check_aca421d320bd_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_aca421d320bd_44, and_assoc]
example : (check_aca421d320bd_44 false false false false false, check_aca421d320bd_44 false false false false true, check_aca421d320bd_44 true false false false false) =
    (false, true, true) := by decide

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文
第二十九条　违反本规定第十二条第一款规定，取水单位、用水单位未履行相关义务的，由市水务局执法总队、区水务行政管理部门责令限期改正，并按照下列规定予以处理：
（一）未按照要求进行水平衡测试的，处一万元以上五万元以下的罚款；逾期不改正的，可由水务行政管理部门扣减其百分之三十以下的取水、用水计划指标。
（二）未按照要求备案，逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_fd9a52212196_29 := inBand 1000000 5000000
theorem rule_fd9a52212196_29 (fen : Nat) :
    check_fd9a52212196_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fd9a52212196_29 999999, check_fd9a52212196_29 1000000, check_fd9a52212196_29 5000000, check_fd9a52212196_29 5000001) =
    (false, true, true, false) := by decide

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文
第三十条　违反本规定第十七条第一款规定，未按照要求安装、使用自动监测设备，或者未按照要求与水务行政管理部门的监控设备联网，并保证监测设备正常运行的，由市水务局执法总队、区水务行政管理部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令停产停业整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_fd9a52212196_30 := inBand 2000000 20000000
theorem rule_fd9a52212196_30 (fen : Nat) :
    check_fd9a52212196_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_fd9a52212196_30 1999999, check_fd9a52212196_30 2000000, check_fd9a52212196_30 20000000, check_fd9a52212196_30 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
