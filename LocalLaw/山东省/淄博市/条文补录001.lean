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

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第二十五条　职工代表大会闭会期间，企业工会可以组织专门委员会（小组）或者职工代表就涉及职工切身利益以及企业经营管理、安全生产等重大事项和职工代表大会通过的决议、决定落实情况进行巡视。巡视结果应当以书面形式提交企业，企业应当自收到巡视结果之日起十日内给予书面答复，处理结果应当在下一次职工代表大会上通报。
日数余量 · 「自收到巡视结果之日起十日内」
-/
def check_450c1c9ee4cc_25 := remaining .day 10
theorem rule_450c1c9ee4cc_25 (used : Nat) :
    (∃ r : Int, check_450c1c9ee4cc_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_450c1c9ee4cc_25 .day 9, check_450c1c9ee4cc_25 .day 10, check_450c1c9ee4cc_25 .day 11, check_450c1c9ee4cc_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第三十四条　厂务公开应当按照事前、事中、事后全过程公开的原则进行，公开的事项和时限按照下列规定执行:
（一）企业年度性、综合性事项，应当每季度至少公开一次；
（二）直接涉及职工切身利益、热点问题或者企业临时重大事项的办理过程与结果，应当适时公开；
（三）召开职工代表大会的相关事宜，应当于会议召开之日十五日前公开，会议审议、通过、决定的事项应当于闭会之日起三日内公开；
（四）职工代表大会临时会议、代表团（组）长与专门委员会（小组）负责人联席会议的相关事宜，应当于会议召开七日前公开，会议审议、通过、决定的事项应当于会后三日内公开；
（五）评选、推荐劳动模范、劳动奖章（状）的条件、名额等事项，应当于评选、推荐会议召开三日前公开，评选、推荐结果应当自结果确定之日起三日内公开。
日数余量 · 「自结果确定之日起三日内」
-/
def check_450c1c9ee4cc_34 := remaining .day 3
theorem rule_450c1c9ee4cc_34 (used : Nat) :
    (∃ r : Int, check_450c1c9ee4cc_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_450c1c9ee4cc_34 .day 2, check_450c1c9ee4cc_34 .day 3, check_450c1c9ee4cc_34 .day 4, check_450c1c9ee4cc_34 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第三十五条　企业职工、职工代表和企业工会有权监督企业厂务公开制度的执行情况。企业应当设立意见箱、监督电话和其他意见征集平台，征求职工、职工代表的意见和建议。对收到的意见和建议，企业应当进行研究并给予答复。
对涉及职工切身利益的意见和建议，企业应当自收到之日起十日内给予答复或者说明；需要整改的，应当研究整改，并在整改结束后及时公布整改结果。
日数余量 · 「自收到之日起十日内」
-/
def check_450c1c9ee4cc_35 := remaining .day 10
theorem rule_450c1c9ee4cc_35 (used : Nat) :
    (∃ r : Int, check_450c1c9ee4cc_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_450c1c9ee4cc_35 .day 9, check_450c1c9ee4cc_35 .day 10, check_450c1c9ee4cc_35 .day 11, check_450c1c9ee4cc_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第三十九条　协商要约应当以书面形式提出。接到要约书一方应当自收到要约书之日起十日内书面答复，无正当理由不得拒绝。
协商要约书应当载明协商的建议时间、地点、内容等。
因企业超过规定期限不答复或者拒绝集体协商引发的停工、怠工事件，企业不得以此认定职工严重违反企业规章制度而与职工解除劳动合同。
日数余量 · 「自收到要约书之日起十日内」
-/
def check_450c1c9ee4cc_39 := remaining .day 10
theorem rule_450c1c9ee4cc_39 (used : Nat) :
    (∃ r : Int, check_450c1c9ee4cc_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_450c1c9ee4cc_39 .day 9, check_450c1c9ee4cc_39 .day 10, check_450c1c9ee4cc_39 .day 11, check_450c1c9ee4cc_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第四十七条　企业应当自工资协议签订之日起七日内将工资协议文本以及相关资料报送人力资源和社会保障部门审查，审查通过后，工资协议即行生效。
人力资源和社会保障部门自收到工资协议文本之日起十五日内未提出异议的，工资协议即行生效。
日数余量 · 「自工资协议签订之日起七日内」
-/
def check_450c1c9ee4cc_47 := remaining .day 7
theorem rule_450c1c9ee4cc_47 (used : Nat) :
    (∃ r : Int, check_450c1c9ee4cc_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_450c1c9ee4cc_47 .day 6, check_450c1c9ee4cc_47 .day 7, check_450c1c9ee4cc_47 .day 8, check_450c1c9ee4cc_47 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第五十条　工资协议生效之日起五日内，企业应当通过公开栏、内部网站等媒介向职工公布；企业工会应当向上一级工会备案。
日数余量 · 「五日内」
-/
def check_450c1c9ee4cc_50 := remaining .day 5
theorem rule_450c1c9ee4cc_50 (used : Nat) :
    (∃ r : Int, check_450c1c9ee4cc_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_450c1c9ee4cc_50 .day 4, check_450c1c9ee4cc_50 .day 5, check_450c1c9ee4cc_50 .day 6, check_450c1c9ee4cc_50 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第五十三条　工资集体协商过程中双方发生争议，且三十日内未能达成一致意见的，双方均可向人力资源和社会保障部门提出书面协调处理申请。人力资源和社会保障部门应当自接到申请之日起十日内，会同地方总工会、企业代表组织，对争议事项协调处理。
未提出申请的，人力资源和社会保障部门认为必要时也可以主动协调处理。
日数余量 · 「自接到申请之日起十日内」
-/
def check_450c1c9ee4cc_53 := remaining .day 10
theorem rule_450c1c9ee4cc_53 (used : Nat) :
    (∃ r : Int, check_450c1c9ee4cc_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_450c1c9ee4cc_53 .day 9, check_450c1c9ee4cc_53 .day 10, check_450c1c9ee4cc_53 .day 11, check_450c1c9ee4cc_53 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第六十条　企业违反本条例规定，有下列情形之一的，市、区县总工会应当发出监督整改意见书，要求其限期改正；逾期不改正的，由市、区县总工会提请同级人力资源和社会保障部门依法责令改正，拒不改正的，处二千元以上二万元以下罚款；构成犯罪的，依法追究刑事责任。
（一）拒不建立民主管理制度的；
（二）拒不召开或者不按照规定召开职工代表大会或者职工大会；拒不执行职工代表大会或者职工大会决议、决定的；应当提交职工代表大会或者职工大会审议的事项拒不提交的；
（三）应当公开的事项拒不公开或者虚假公开的；
（四）拒不开展工资集体协商的；拒绝提供或者不按时、不如实提供工资集体协商所需资料的；
（五）妨碍、阻挠职工、职工代表、职工方协商代表、职工董事和职工监事依法行使民主管理权利和履行职责的；
（六）对依法履行职责的职工代表、职工方协商代表、职工董事、职工监事，无正当理由调整工作岗位的。
因前款规定受到行政处罚的企业，市、区县人民政府应当给予通报批评；市、区县人民政府或者有关部门以及人民团体、社会组织应当取消企业以及法定代表人、直接责任人当年评选先进、授予荣誉称号的资格。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_450c1c9ee4cc_60 := inBand 200000 2000000
theorem rule_450c1c9ee4cc_60 (fen : Nat) :
    check_450c1c9ee4cc_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_450c1c9ee4cc_60 199999, check_450c1c9ee4cc_60 200000, check_450c1c9ee4cc_60 2000000, check_450c1c9ee4cc_60 2000001) =
    (false, true, true, false) := by decide

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文
第五十七条　本条例自2023年4月1日起施行。
施行日 · 「本条例自2023年4月1日起施行。」
-/
def check_4e77e667146b_57 := reached 20230401
theorem rule_4e77e667146b_57 (d : Nat) (h : check_4e77e667146b_57 d) (later : Nat) (le : d ≤ later) :
    check_4e77e667146b_57 later := reached_later h le
example : ¬ check_4e77e667146b_57 20230331 ∧ check_4e77e667146b_57 20230401 := by
  unfold check_4e77e667146b_57 reached
  decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第十条　申请领取客运企业经营资质证书的经营者应当具备下列条件：
（一）有符合营运要求的营运车辆；
（二）有符合线路营运要求的停车场地、配套设施；
（三）有相应的管理机构和管理制度；
（四）有相应的管理人员和取得上岗证的驾驶员、乘务员和调度员。
全部条件 · 「申请领取客运企业经营资质证书的经营者应当具备下列条件：」
-/
def check_84ff438e164a_10 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_84ff438e164a_10 (x1 x2 x3 x4 : Bool) :
    check_84ff438e164a_10 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_84ff438e164a_10, and_assoc]
example : (check_84ff438e164a_10 true true true true, check_84ff438e164a_10 true true true false, check_84ff438e164a_10 false true true true) =
    (true, false, false) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第十一条　经营者申请领取客运企业经营资质证书时应当向市交通行政主管部门提交书面申请和相关证明材料。市交通行政主管部门应当自收到申请之日起十五日内予以审查，符合条件的，颁发资质证书；不符合条件的，予以书面说明。
日数余量 · 「自收到申请之日起十五日内」
-/
def check_84ff438e164a_11 := remaining .day 15
theorem rule_84ff438e164a_11 (used : Nat) :
    (∃ r : Int, check_84ff438e164a_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_84ff438e164a_11 .day 14, check_84ff438e164a_11 .day 15, check_84ff438e164a_11 .day 16, check_84ff438e164a_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第三十一条　交通行政主管部门和交通运输管理机构应当加强对公共汽车客运活动的监督检查。检查人员依法执行检查任务时，应当着装整齐，佩戴统一标志，出示执法证件，并不得有下列行为：
（一）利用职权收受、索取或者变相索取财物；
（二）参与经营者提供的娱乐、宴请等活动；
（三）对符合条件的经营活动项目申请不予批准；
（四）对违反本条例的行为不依法查处。
禁止行为 · 「检查人员依法执行检查任务时，应当着装整齐，佩戴统一标志，出示执法证件，并不得有下列行为：」
-/
def check_84ff438e164a_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_84ff438e164a_31 (x1 x2 x3 x4 : Bool) :
    check_84ff438e164a_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_84ff438e164a_31, and_assoc]
example : (check_84ff438e164a_31 false false false false, check_84ff438e164a_31 false false false true, check_84ff438e164a_31 true false false false) =
    (false, true, true) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第三十三条　经营者应当自受理乘客投诉之日起七日内作出答复。乘客对经营者的答复有异议的，可以向交通行政主管部门或者交通运输管理机构申诉。
交通行政主管部门或者交通运输管理机构应当自受理乘客投诉或者申诉之日起十五日内作出答复。
日数余量 · 「自受理乘客投诉之日起七日内」
-/
def check_84ff438e164a_33 := remaining .day 7
theorem rule_84ff438e164a_33 (used : Nat) :
    (∃ r : Int, check_84ff438e164a_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_84ff438e164a_33 .day 6, check_84ff438e164a_33 .day 7, check_84ff438e164a_33 .day 8, check_84ff438e164a_33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第三十四条　交通行政主管部门或者交通运输管理机构可以向经营者核查投诉及投诉处理情况。向经营者核查投诉处理情况的，应当发出核查通知书。
经营者应当自收到核查通知书之日起十日内将有关情况或者处理意见予以书面回复。
日数余量 · 「自收到核查通知书之日起十日内」
-/
def check_84ff438e164a_34 := remaining .day 10
theorem rule_84ff438e164a_34 (used : Nat) :
    (∃ r : Int, check_84ff438e164a_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_84ff438e164a_34 .day 9, check_84ff438e164a_34 .day 10, check_84ff438e164a_34 .day 11, check_84ff438e164a_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第三十五条　违反本条例规定，擅自从事公共汽车客运的，由市交通行政主管部门责令停止违法行为，没收违法所得，可以并处违法所得三倍以下或者一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_84ff438e164a_35 := inBand 100000 500000
theorem rule_84ff438e164a_35 (fen : Nat) :
    check_84ff438e164a_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_84ff438e164a_35 99999, check_84ff438e164a_35 100000, check_84ff438e164a_35 500000, check_84ff438e164a_35 500001) =
    (false, true, true, false) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第三十六条　违反本条例规定，侵占公共汽车专用场站、用地或者擅自将场站设施关闭、挪作他用的，由市交通运输管理机构或者区（县）交通行政主管部门责令停止违法行为，限期改正，可以并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_84ff438e164a_36 := inBand 100000 500000
theorem rule_84ff438e164a_36 (fen : Nat) :
    check_84ff438e164a_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_84ff438e164a_36 99999, check_84ff438e164a_36 100000, check_84ff438e164a_36 500000, check_84ff438e164a_36 500001) =
    (false, true, true, false) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第三十七条　违反本条例规定，经营者擅自处分线路经营权的，由市交通行政主管部门吊销线路经营权证书，没收违法所得，可以并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_84ff438e164a_37 := inBand 500000 2000000
theorem rule_84ff438e164a_37 (fen : Nat) :
    check_84ff438e164a_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_84ff438e164a_37 499999, check_84ff438e164a_37 500000, check_84ff438e164a_37 2000000, check_84ff438e164a_37 2000001) =
    (false, true, true, false) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第三十八条　违反本条例规定，经营者有下列行为之一的，由市交通运输管理机构或者区（县）交通行政主管部门责令限期改正，给予警告，可以并处一千元以上五千元以下罚款：
（一）未按照规定在线路起止点和线路上设置候车设施和站牌的；
（二）营运车辆无营运证或者驾驶员、乘务员无证上岗的；
（三）不使用统一客票的；
（四）擅自终止营运的。
任一情形 · 「违反本条例规定，经营者有下列行为之一的，由市交通运输管理机构或者区（县）交通行政主管部门责令限期改正，给予警告，可以并处一千元以上五千元以下罚款：」
-/
def check_84ff438e164a_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_84ff438e164a_38 (x1 x2 x3 x4 : Bool) :
    check_84ff438e164a_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_84ff438e164a_38, and_assoc]
example : (check_84ff438e164a_38 false false false false, check_84ff438e164a_38 false false false true, check_84ff438e164a_38 true false false false) =
    (false, true, true) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第三十九条　违反本条例规定，经营者有下列行为之一的，由市交通运输管理机构或者区（县）交通行政主管部门责令限期改正，给予警告，可以并处五百元以上一千元以下罚款：
（一）擅自改变营运线路、站点、车型、班次的；
（二）未按照规定线路运行或者中途倒客、超员载客的；
（三）未按期参加车辆营运证年度审验的；
（四）未按照规定设置服务设施、营运标志或者设施、标志残缺不全的。
（五）广告设置不符合规定的；
（六）不服从统一调度和线路调整的。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_84ff438e164a_39 := inBand 50000 100000
theorem rule_84ff438e164a_39 (fen : Nat) :
    check_84ff438e164a_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_84ff438e164a_39 49999, check_84ff438e164a_39 50000, check_84ff438e164a_39 100000, check_84ff438e164a_39 100001) =
    (false, true, true, false) := by decide

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文
第四十条　违反本条例规定，驾驶员、乘务员有下列行为之一的，由市交通运输管理机构或者区（县）交通行政主管部门责令限期改正，给予警告，可以并处五十元以上二百元以下罚款：
（一）未执行核定的票价标准或者未使用统一客票的；
（二）强行拉客或者使用高音喇叭招揽乘客的；
（三）车辆发生故障不能正常营运，未组织乘客换乘其他车辆或者退款的；
（四）车辆卫生状况、性能、设施不符合规定的；
（五）乱丢乱扔车内垃圾的。
任一情形 · 「违反本条例规定，驾驶员、乘务员有下列行为之一的，由市交通运输管理机构或者区（县）交通行政主管部门责令限期改正，给予警告，可以并处五十元以上二百元以下罚款：」
-/
def check_84ff438e164a_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_84ff438e164a_40 (x1 x2 x3 x4 x5 : Bool) :
    check_84ff438e164a_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_84ff438e164a_40, and_assoc]
example : (check_84ff438e164a_40 false false false false false, check_84ff438e164a_40 false false false false true, check_84ff438e164a_40 true false false false false) =
    (false, true, true) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第十七条　养犬人应当在下列时限内，携犬只到有资质的动物诊疗机构接种狂犬病疫苗：
（一）犬只出生四个月内；
（二）已经免疫的犬只在免疫有效期届满前三十日内；
（三）其他未免疫犬只，自养犬人饲养犬只之日起十五日内。
日数余量 · 「自养犬人饲养犬只之日起十五日内」
-/
def check_6b7c0005acd7_17 := remaining .day 15
theorem rule_6b7c0005acd7_17 (used : Nat) :
    (∃ r : Int, check_6b7c0005acd7_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6b7c0005acd7_17 .day 14, check_6b7c0005acd7_17 .day 15, check_6b7c0005acd7_17 .day 16, check_6b7c0005acd7_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第十九条　养犬人应当在取得犬只免疫证后五日内，携犬只到公安机关确定的登记场所办理养犬登记手续。
外市依法登记的犬只，在本市逗留时间超过三个月的，应当按照本条例规定办理登记手续。
公安机关应当向社会公布养犬登记场所。
日数余量 · 「五日内」
-/
def check_6b7c0005acd7_19 := remaining .day 5
theorem rule_6b7c0005acd7_19 (used : Nat) :
    (∃ r : Int, check_6b7c0005acd7_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6b7c0005acd7_19 .day 4, check_6b7c0005acd7_19 .day 5, check_6b7c0005acd7_19 .day 6, check_6b7c0005acd7_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第二十四条　有下列情形之一的，养犬人应当在十五日内持养犬登记证办理变更、注销登记：
（一）养犬人住所地址变更的；
（二）犬只出售、赠与、转让他人的；
（三）放弃饲养犬只，并送交犬只收容留检场所的；
（四）犬只丢失、死亡的。
任一情形 · 「有下列情形之一的，养犬人应当在十五日内持养犬登记证办理变更、注销登记：」
-/
def check_6b7c0005acd7_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6b7c0005acd7_24 (x1 x2 x3 x4 : Bool) :
    check_6b7c0005acd7_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6b7c0005acd7_24, and_assoc]
example : (check_6b7c0005acd7_24 false false false false, check_6b7c0005acd7_24 false false false true, check_6b7c0005acd7_24 true false false false) =
    (false, true, true) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第二十六条　犬只免疫证由市农业农村部门监制；养犬登记证、登记标识由市公安部门监制。
犬只免疫证、养犬登记证、登记标识损毁或者遗失的，养犬人应当于十五日内申请补办。
禁止伪造、变造、涂改、冒用、转让、买卖犬只免疫证和养犬登记证、登记标识。
日数余量 · 「十五日内」
-/
def check_6b7c0005acd7_26 := remaining .day 15
theorem rule_6b7c0005acd7_26 (used : Nat) :
    (∃ r : Int, check_6b7c0005acd7_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6b7c0005acd7_26 .day 14, check_6b7c0005acd7_26 .day 15, check_6b7c0005acd7_26 .day 16, check_6b7c0005acd7_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第二十九条　养犬人不得有下列行为：
（一）占用楼道、楼顶、绿地等住宅物业共用部位或者共用设施饲养犬只；
（二）携犬只进入禁入场所；
（三）虐待、遗弃犬只；
（四）饲养犬只干扰他人正常生活；
（五）放任或者驱使犬只恐吓、伤害他人；
（六）组织或者参与斗犬活动；
（七）法律、法规禁止的其他行为。
禁止行为 · 「养犬人不得有下列行为：」
-/
def check_6b7c0005acd7_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6b7c0005acd7_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6b7c0005acd7_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6b7c0005acd7_29, and_assoc]
example : (check_6b7c0005acd7_29 false false false false false false false, check_6b7c0005acd7_29 false false false false false false true, check_6b7c0005acd7_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第四十五条　违反本条例第十七条规定，未按照规定定期进行狂犬病免疫接种的，由承担农业行政处罚的部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6b7c0005acd7_45 := inBand 100000 500000
theorem rule_6b7c0005acd7_45 (fen : Nat) :
    check_6b7c0005acd7_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6b7c0005acd7_45 99999, check_6b7c0005acd7_45 100000, check_6b7c0005acd7_45 500000, check_6b7c0005acd7_45 500001) =
    (false, true, true, false) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第四十六条　违反本条例规定，养犬人有下列行为之一的，由公安机关予以处罚：
（一）在重点管理区饲养烈性犬只或者犬只超过限养数量的，责令限期改正，并处每只二百元以上五百元以下罚款；逾期不改正的，没收犬只。
（二）不按规定办理养犬登记的，责令限期办理；逾期不登记的，对个人处每只五百元罚款，对单位处每只一千元罚款，并没收犬只。
（三）携犬出户未为犬只佩戴登记标识的，责令限期改正；逾期不改正的，处每只五十元罚款。
（四）不按规定变更、注销养犬登记的，责令限期改正；逾期不改正的，对个人处二百元以上五百元以下罚款，对单位处一千元罚款。
（五）非因免疫、诊疗等携带烈性犬只进入重点管理区的，责令限期改正；逾期不改正的，对个人处每只二百元以上五百元以下罚款，对单位处每只一千元罚款。
（六）在一般管理区饲养烈性犬只未圈养或者拴养的，责令限期改正；逾期不改正的，对个人处每只二百元以上五百元以下罚款，对单位处每只一千元罚款。
（七）携犬出户时犬绳（链）长度超过二米的，责令立即改正；拒不改正的，处每只五十元以上一百元以下罚款。
（八）饲养犬只干扰他人正常生活、未用犬绳（链）牵领等放任犬只恐吓他人或者驱使犬只伤害他人的，依照《中华人民共和国治安管理处罚法》的规定予以处罚；构成犯罪的，依法追究刑事责任。
（九）虐待、遗弃犬只的，责令改正，对个人处每只二百元以上五百元以下罚款，对单位处每只一千元罚款。
（十）伪造、变造、涂改、冒用、转让、买卖养犬相关证件的，依照《中华人民共和国治安管理处罚法》的规定予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_6b7c0005acd7_46 := inBand 5000 10000
theorem rule_6b7c0005acd7_46 (fen : Nat) :
    check_6b7c0005acd7_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_6b7c0005acd7_46 4999, check_6b7c0005acd7_46 5000, check_6b7c0005acd7_46 10000, check_6b7c0005acd7_46 10001) =
    (false, true, true, false) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第四十七条　违反本条例规定，养犬人有下列行为之一的，由城市管理部门予以处罚：
（一）占用楼道、楼顶、绿地等住宅物业共用部位或者共用设施饲养犬只影响市容环境卫生的，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
（二）养犬人携犬出户，未即时清除犬粪的，或者未用犬绳（链）牵领任由犬只乱窜影响市容环境的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
（三）占用城市道路、桥梁、人行天桥、地下通道、公园、广场等公共场所摆摊设点从事犬只经营活动的，责令改正；拒不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6b7c0005acd7_47 := inBand 50000 100000
theorem rule_6b7c0005acd7_47 (fen : Nat) :
    check_6b7c0005acd7_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6b7c0005acd7_47 49999, check_6b7c0005acd7_47 50000, check_6b7c0005acd7_47 100000, check_6b7c0005acd7_47 100001) =
    (false, true, true, false) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第五十一条　违反本条例第四十条规定，未依法办理营业执照，从事犬只交易等相关经营活动的，由市场监督管理部门责令改正，没收违法所得，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6b7c0005acd7_51 := inBand 100000 500000
theorem rule_6b7c0005acd7_51 (fen : Nat) :
    check_6b7c0005acd7_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6b7c0005acd7_51 99999, check_6b7c0005acd7_51 100000, check_6b7c0005acd7_51 500000, check_6b7c0005acd7_51 500001) =
    (false, true, true, false) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第五十四条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_6b7c0005acd7_54 := reached 20220701
theorem rule_6b7c0005acd7_54 (d : Nat) (h : check_6b7c0005acd7_54 d) (later : Nat) (le : d ≤ later) :
    check_6b7c0005acd7_54 later := reached_later h le
example : ¬ check_6b7c0005acd7_54 20220630 ∧ check_6b7c0005acd7_54 20220701 := by
  unfold check_6b7c0005acd7_54 reached
  decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第二十九条　地下管线出现故障、险情时，地下管线权属单位、管理单位应当及时组织抢修，同时向相关行业管理部门报告。抢修需要挖掘道路、影响交通或者占用绿地的，还应当同时通知道路、公安、交通运输、园林等主管部门，并在二十四小时内按照规定及时补办相关手续。
抢修后管位变化或者管线迁移的，地下管线权属单位或者管理单位应当自抢修结束之日起十五日内将有关信息资料报送相关行业管理部门以及城建档案和地下管线管理机构。
日数余量 · 「自抢修结束之日起十五日内」
-/
def check_c7fd25d443ef_29 := remaining .day 15
theorem rule_c7fd25d443ef_29 (used : Nat) :
    (∃ r : Int, check_c7fd25d443ef_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c7fd25d443ef_29 .day 14, check_c7fd25d443ef_29 .day 15, check_c7fd25d443ef_29 .day 16, check_c7fd25d443ef_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第三十条　在地下管线安全保护范围内，禁止从事下列行为：
（一）占压地下管线进行建设；
（二）擅自在地下管线上方进行爆破、钻探、挖掘作业；
（三）盗窃、损坏、占用、挪移地下管线；
（四）擅自移动、覆盖、涂改、拆除、破坏、损毁地下管线安全警示标志；
（五）排放、倾倒腐蚀性物质；
（六）堆放易燃、易爆、腐蚀性物质或者种植深根植物；
（七）擅自接驳、改装、拆除地下管线；
（八）其他危及管线安全和妨碍管线正常使用的行为。
禁止行为 · 「在地下管线安全保护范围内，禁止从事下列行为：」
-/
def check_c7fd25d443ef_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c7fd25d443ef_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c7fd25d443ef_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c7fd25d443ef_30, and_assoc]
example : (check_c7fd25d443ef_30 false false false false false false false false, check_c7fd25d443ef_30 false false false false false false false true, check_c7fd25d443ef_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第三十四条　地下管线建设工程开工前，建设单位应当与城建档案和地下管线管理机构签订地下管线建设工程竣工档案移交责任书。
建设单位应当自地下管线建设工程竣工验收合格之日起十五日内，向城建档案和地下管线管理机构移交竣工档案，同时提供测绘成果、声像资料以及竣工档案的电子文档。城建档案和地下管线管理机构应当自接收竣工档案之日起三个工作日内，向建设单位出具城建档案接收证明书。建设单位移交的竣工档案，应当真实、准确、完整。
日数余量 · 「自地下管线建设工程竣工验收合格之日起十五日内」
-/
def check_c7fd25d443ef_34 := remaining .day 15
theorem rule_c7fd25d443ef_34 (used : Nat) :
    (∃ r : Int, check_c7fd25d443ef_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c7fd25d443ef_34 .day 14, check_c7fd25d443ef_34 .day 15, check_c7fd25d443ef_34 .day 16, check_c7fd25d443ef_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第四十三条　违反本条例第十五条第一款规定，建设单位未取得验线确认书，擅自开工建设的，由城市管理和行政执法部门责令停止建设，限期改正；逾期不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_c7fd25d443ef_43 := inBand 1000000 3000000
theorem rule_c7fd25d443ef_43 (fen : Nat) :
    check_c7fd25d443ef_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c7fd25d443ef_43 999999, check_c7fd25d443ef_43 1000000, check_c7fd25d443ef_43 3000000, check_c7fd25d443ef_43 3000001) =
    (false, true, true, false) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第四十四条　违反本条例第十七条规定，施工图设计文件未经审查或者审查不合格，建设单位擅自施工的，由住房城乡建设行政主管部门或者相关行业管理部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_c7fd25d443ef_44 := inBand 1000000 10000000
theorem rule_c7fd25d443ef_44 (fen : Nat) :
    check_c7fd25d443ef_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c7fd25d443ef_44 999999, check_c7fd25d443ef_44 1000000, check_c7fd25d443ef_44 10000000, check_c7fd25d443ef_44 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第四十六条　违反本条例第二十一条第一项规定，施工单位未按要求设置安全围栏、施工标牌和警示标志的，由城市管理和行政执法部门或者相关行业管理部门责令限期改正，可以处以二万元以下的罚款；造成损失的，应当依法承担赔偿责任。违反本条例第二十一条第三项规定，施工单位损坏毗邻管线未立即停止施工、采取应急保护措施的，由城市管理和行政执法部门或者相关行业管理部门责令限期改正，给予警告，并处一万元以上五万元以下的罚款；造成损失的，应当依法承担赔偿责任；情节严重的，责令其停业整顿六个月至一年。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_c7fd25d443ef_46 := inBand 1000000 5000000
theorem rule_c7fd25d443ef_46 (fen : Nat) :
    check_c7fd25d443ef_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c7fd25d443ef_46 999999, check_c7fd25d443ef_46 1000000, check_c7fd25d443ef_46 5000000, check_c7fd25d443ef_46 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第五十条　违反本条例第三十一条第一款规定，地下管线权属单位未按规定拆除废弃管线且未消除安全隐患的，或者未进行安全处置的，由相关行业管理部门责令其限期改正；逾期不改正的，处一万元以上五万元以下的罚款；违反第三十一条第二款规定，地下管线权属单位废弃管线未备案、报告的，由住房城乡建设行政主管部门或者相关行业管理部门责令其限期改正，给予警告。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_c7fd25d443ef_50 := inBand 1000000 5000000
theorem rule_c7fd25d443ef_50 (fen : Nat) :
    check_c7fd25d443ef_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c7fd25d443ef_50 999999, check_c7fd25d443ef_50 1000000, check_c7fd25d443ef_50 5000000, check_c7fd25d443ef_50 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第五十一条　违反本条例第三十四条第二款规定，建设单位未移交竣工档案的，由住房城乡建设行政主管部门责令其限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_c7fd25d443ef_51 := inBand 1000000 5000000
theorem rule_c7fd25d443ef_51 (fen : Nat) :
    check_c7fd25d443ef_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c7fd25d443ef_51 999999, check_c7fd25d443ef_51 1000000, check_c7fd25d443ef_51 5000000, check_c7fd25d443ef_51 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文
第二十三条　城乡建设档案管理机构应当在三个工作日内，对移交的城乡建设档案载体质量、目录编制等进行核对。符合规定要求的，城乡建设档案管理机构应当登记、编目、入库；住房城乡建设主管部门应当出具城乡建设档案接收文书。
工作日数余量 · 「三个工作日内」
-/
def check_acc2d22a4989_23 := remaining .workday 3
theorem rule_acc2d22a4989_23 (used : Nat) :
    (∃ r : Int, check_acc2d22a4989_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_acc2d22a4989_23 .workday 2, check_acc2d22a4989_23 .workday 3, check_acc2d22a4989_23 .workday 4, check_acc2d22a4989_23 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文
第十八条　在城市、县城、镇总体规划确定的建设用地范围内，因建设工程施工堆料、堆物或者其他情况需要临时使用土地的，建设单位或者个人应当取得城乡规划主管部门核发的临时建设用地规划许可证，并依法办理临时用地批准手续。
在城市、县城、镇总体规划确定的建设用地范围内，需要临时搭建、临时使用的建筑物、构筑物、棚厦、管线及其他设施，建设单位或者个人应当取得城乡规划主管部门核发的临时建设工程规划许可证，并按照临时建设工程规划许可的内容进行建设。临时建设工程不得转让、抵押、出租等，不得办理房屋产权登记。
临时建设用地、临时建设工程规划许可证有效期为两年。确需延期的，应当在期限届满三十日前，向城乡规划主管部门申请办理延期手续。延期不得超过两次，每次延期期限不得超过一年。期限届满，临时建设、临时用地申请人应当自届满之日起三十日内自行无偿拆除，恢复场地原貌。
日数余量 · 「自届满之日起三十日内」
-/
def check_06f1855bafa6_18 := remaining .day 30
theorem rule_06f1855bafa6_18 (used : Nat) :
    (∃ r : Int, check_06f1855bafa6_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_06f1855bafa6_18 .day 29, check_06f1855bafa6_18 .day 30, check_06f1855bafa6_18 .day 31, check_06f1855bafa6_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文
第二十一条　管线工程需要局部更新、抢修，且不改变原管线管径和敷设线位的，建设单位或者个人可以不申请办理规划许可。建设单位或者个人应当在施工完成后十五日内将竣工资料报送相关行业主管部门、城建档案和地下管线管理机构备案。
日数余量 · 「十五日内」
-/
def check_06f1855bafa6_21 := remaining .day 15
theorem rule_06f1855bafa6_21 (used : Nat) :
    (∃ r : Int, check_06f1855bafa6_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_06f1855bafa6_21 .day 14, check_06f1855bafa6_21 .day 15, check_06f1855bafa6_21 .day 16, check_06f1855bafa6_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文
第三十条　城市管理和行政执法主管部门负责对城市、县城、镇总体规划确定的建设用地范围以及风景名胜区内的建设行为进行监督检查，并依照城乡规划、风景名胜区法律、法规以及本办法的有关规定对违法建设行为实施行政处罚。风景名胜区设置管理机构的，由管理机构依照风景名胜区法律、法规的有关规定对违法建设行为实施行政处罚。
城乡规划主管部门在建设工程验线以及竣工规划核实时发现的违法建设行为，应当自发现之日起二个工作日内移送城市管理和行政执法部门查处。
工作日数余量 · 「自发现之日起二个工作日内」
-/
def check_06f1855bafa6_30 := remaining .workday 2
theorem rule_06f1855bafa6_30 (used : Nat) :
    (∃ r : Int, check_06f1855bafa6_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_06f1855bafa6_30 .workday 1, check_06f1855bafa6_30 .workday 2, check_06f1855bafa6_30 .workday 3, check_06f1855bafa6_30 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文
第三十三条　城市管理和行政执法主管部门依法对违法建设工程作出责令停止建设或者限期拆除的决定后，建设单位或者个人拒不履行的，城市管理和行政执法主管部门应当向本级人民政府报告。拒不停止建设的，本级人民政府自收到报告之日起三个工作日内书面通知供水、供电单位暂停对违法建设工程供水、供电，供水、供电单位应当自接到通知之日起三个工作日内暂停供水、供电，但实施暂停供水、供电措施不得影响居民正常生活；工程施工、监理单位拒不配合的，由城市管理和行政执法主管部门提请住房和城乡建设主管部门依法处理。逾期不拆除的，本级人民政府应当自收到报告之日起七日内书面责成有关部门采取查封施工现场、强制拆除等措施，并依法作出处理。
对无法确定建设单位或者个人的违法建设工程，城市管理和行政执法主管部门应当在市级主要媒体和违法建设工程现场予以公告，告知其依法接受处理。自公告之日起经过十五日仍无法确定的，城市管理和行政执法主管部门应当向本级人民政府报告，本级人民政府可以书面责成有关部门予以拆除或者没收。
工作日数余量 · 「自收到报告之日起三个工作日内」
-/
def check_06f1855bafa6_33 := remaining .workday 3
theorem rule_06f1855bafa6_33 (used : Nat) :
    (∃ r : Int, check_06f1855bafa6_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_06f1855bafa6_33 .workday 2, check_06f1855bafa6_33 .workday 3, check_06f1855bafa6_33 .workday 4, check_06f1855bafa6_33 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文
第三十四条　规划技术服务、施工图审查等社会中介机构违反城乡规划以及相关法律、法规、技术标准、技术规定，出具错误的报告、图纸或者弄虚作假的，由城乡规划主管部门责令限期改正，并处以一万元以上三万元以下罚款；情节严重的，提请省住房和城乡建设行政主管部门撤销其资格认定。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_06f1855bafa6_34 := inBand 1000000 3000000
theorem rule_06f1855bafa6_34 (fen : Nat) :
    check_06f1855bafa6_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_06f1855bafa6_34 999999, check_06f1855bafa6_34 1000000, check_06f1855bafa6_34 3000000, check_06f1855bafa6_34 3000001) =
    (false, true, true, false) := by decide

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文
第二十七条　禁止下列损坏城市绿化的行为：
（一）挖掘、攀折花木，采摘花果树籽，在树木上钉钉、刻划，围圈树木，利用树木搭盖，损伤树木根系；
（二）在城市绿地内擅自挖坑取土，倾倒垃圾，排放污水，堆放杂物，晾晒物品，停放车辆；
（三）在树冠下或者草坪内焚烧物品，设置煎、烤、蒸、煮等摊点，在树木根部封砌、封固地面；
（四）损伤致死树木；
（五）其他损坏园林绿化成果及设施的行为。
禁止行为 · 「禁止下列损坏城市绿化的行为：」
-/
def check_367c357a3d58_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_367c357a3d58_27 (x1 x2 x3 x4 x5 : Bool) :
    check_367c357a3d58_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_367c357a3d58_27, and_assoc]
example : (check_367c357a3d58_27 false false false false false, check_367c357a3d58_27 false false false false true, check_367c357a3d58_27 true false false false false) =
    (false, true, true) := by decide

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文
第十五条　基本农田保护区内禁止下列行为：
（一）发展林果业和挖塘养鱼；
（二）建坟、挖砂、取土、建窑、建房、采石、采矿等破坏耕地；
（三）堆放固体废弃物；
（四）毁坏水利和水土保护设施；
（五）排放可能造成土地污染的废水、废渣、废气；
（六）其他法律、法规禁止的行为。
禁止行为 · 「基本农田保护区内禁止下列行为：」
-/
def check_ec16154cc421_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ec16154cc421_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ec16154cc421_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ec16154cc421_15, and_assoc]
example : (check_ec16154cc421_15 false false false false false false, check_ec16154cc421_15 false false false false false true, check_ec16154cc421_15 true false false false false false) =
    (false, true, true) := by decide

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文
第二十四条　违反本办法第九条规定，篡改、伪造、毁灭、谎报基本农田保护区档案资料和统计资料的，依法给予行政处分。
破坏或者擅自改变基本农田保护区标志的，由土地行政主管部门责令其恢复原状，可以并处50元以上1000元以下的罚款。
罚款区间 · 「50元以上1000元以下的罚款」
-/
def check_ec16154cc421_24 := inBand 5000 100000
theorem rule_ec16154cc421_24 (fen : Nat) :
    check_ec16154cc421_24 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000 :=
  offset_iff 5000 100000 fen (by decide)
example : (check_ec16154cc421_24 4999, check_ec16154cc421_24 5000, check_ec16154cc421_24 100000, check_ec16154cc421_24 100001) =
    (false, true, true, false) := by decide

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文
第十九条　在供水工程设施保护管理范围内禁止下列行为：
（一）建设影响供水设施运行的建筑物、构筑物以及其他设施；
（二）爆破、打井、采石、钻探、采矿、挖沙、取土、打桩、建窑等；
（三）排放污水、废液，倾倒废渣、垃圾等废弃物；
（四）擅自布设机泵、虹吸管等设施；
（五）侵占或者毁坏供水工程及其附属设施；
（六）擅自开启供水工程的闸门、机泵、取水口以及毁坏引水渠覆盖面自行引水、堵水；
（七）在供水交通桥行驶履带车辆、超重车辆；
（八）在供水工程引水渠覆盖面停放车辆、堆放杂物、作业；
（九）其他毁坏供水工程设施的行为。
禁止行为 · 「在供水工程设施保护管理范围内禁止下列行为：」
-/
def check_9e3a5f471a41_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_9e3a5f471a41_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_9e3a5f471a41_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_9e3a5f471a41_19, and_assoc]
example : (check_9e3a5f471a41_19 false false false false false false false false false, check_9e3a5f471a41_19 false false false false false false false false true, check_9e3a5f471a41_19 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文
第三十一条　违反本条例规定，个人在一级保护区内有下列行为之一的，由有关部门根据各自职责责令停止违法行为，可以处罚款：
（一）洗刷车辆、衣物和其他器具的；
（二）游泳、垂钓、放生的；
（三）放牧的；
（四）在坝体堆放杂物、晾晒粮草，在供水工程引水渠覆盖面停放车辆、堆放杂物、作业的。
有前款第一项、第二项行为之一的，由生态环境主管部门处五百元以下罚款；有前款第三项行为的，由市水行政主管部门处一百元以上五百元以下罚款；有前款第四项行为的，由市水行政主管部门处二百元以上一千元以下罚款。
违反本条例规定，在一级保护区内捕鱼、捕虾的，由农业农村部门依照《中华人民共和国渔业法》的规定处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_9e3a5f471a41_31 := inBand 10000 50000
theorem rule_9e3a5f471a41_31 (fen : Nat) :
    check_9e3a5f471a41_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_9e3a5f471a41_31 9999, check_9e3a5f471a41_31 10000, check_9e3a5f471a41_31 50000, check_9e3a5f471a41_31 50001) =
    (false, true, true, false) := by decide

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文
第四十四条　违反本条例规定，擅自改变依法规划建设或者配置的养老服务设施使用性质的，由民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处五万元以上十万元以下的罚款；情节严重的，处十万元以上三十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_027ede070cb1_44 := inBand 5000000 10000000
theorem rule_027ede070cb1_44 (fen : Nat) :
    check_027ede070cb1_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_027ede070cb1_44 4999999, check_027ede070cb1_44 5000000, check_027ede070cb1_44 10000000, check_027ede070cb1_44 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文
第四十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_027ede070cb1_47 := reached 20250301
theorem rule_027ede070cb1_47 (d : Nat) (h : check_027ede070cb1_47 d) (later : Nat) (le : d ≤ later) :
    check_027ede070cb1_47 later := reached_later h le
example : ¬ check_027ede070cb1_47 20250228 ∧ check_027ede070cb1_47 20250301 := by
  unfold check_027ede070cb1_47 reached
  decide

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文
第二十条　任何单位和个人应当自觉维护环境卫生，禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰；
（二）乱倒垃圾、污水，随意弃置动物粪便；
（三）乱丢瓜果皮核、纸屑、烟蒂和包装纸、袋等杂物；
（四）随地大小便；
（五）其他损害环境卫生的行为。
禁止行为 · 「任何单位和个人应当自觉维护环境卫生，禁止下列影响公共场所环境卫生的行为：」
-/
def check_a8d377d02356_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a8d377d02356_20 (x1 x2 x3 x4 x5 : Bool) :
    check_a8d377d02356_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a8d377d02356_20, and_assoc]
example : (check_a8d377d02356_20 false false false false false, check_a8d377d02356_20 false false false false true, check_a8d377d02356_20 true false false false false) =
    (false, true, true) := by decide

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文
第三十五条　违反本办法规定，有下列行为之一的，由城市管理部门责令限期改正，按照下列规定进行处罚：
（一）随地吐痰、便溺，乱丢瓜果皮核、纸屑、烟蒂和包装纸、袋等杂物的，处以五十元以上二百元以下罚款；
（二）在建筑物、构筑物、电线杆或者树木上乱贴、乱画、乱挂、乱刻、乱写的，对单位处以一千元以上五千元以下罚款，对个人处以一百元以上二百元以下罚款；
（三）施工场地未整齐堆放物料、机具，竣工后未及时清理和平整场地，影响市容和环境卫生的，处以二千元以上二万元以下罚款；
（四）未按规定的标准要求进行清扫保洁、清除积雪积水的，处以一百元以上五百元以下罚款；
（五）在城市建成区内露天焚烧树枝、落叶等产生烟尘污染的物质的，可处以五百元以上二千元以下罚款；
（六）在临街建筑的阳台、窗外悬挂或者堆放有碍市容物品的，处以五十元以上二百元以下罚款；
（七）饲养家禽家畜影响市容和环境卫生的，责令其限期处理或者予以没收，并可按每只禽二十元、每头畜五十元处以罚款。
任一情形 · 「违反本办法规定，有下列行为之一的，由城市管理部门责令限期改正，按照下列规定进行处罚：」
-/
def check_a8d377d02356_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a8d377d02356_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a8d377d02356_35 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a8d377d02356_35, and_assoc]
example : (check_a8d377d02356_35 false false false false false false false, check_a8d377d02356_35 false false false false false false true, check_a8d377d02356_35 true false false false false false false) =
    (false, true, true) := by decide

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文
第三十七条　违反本办法规定，擅自占用道路及两侧公共场地摆摊设点的，由城市管理部门责令改正，对单位可处以一千元以上一万元以下罚款，对个人可处以一百元以上一千元以下罚款。占用城市主要道路摆摊设点的，依照《山东省城市建设管理条例》的规定进行处罚。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_a8d377d02356_37 := inBand 100000 1000000
theorem rule_a8d377d02356_37 (fen : Nat) :
    check_a8d377d02356_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a8d377d02356_37 99999, check_a8d377d02356_37 100000, check_a8d377d02356_37 1000000, check_a8d377d02356_37 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文
第十九条　在城市道路范围内禁止下列行为：
（一）擅自在城市道路上行驶履带车、铁轮车或者超重、超高、超长、超宽的车辆；
（二）擅自占用或者挖掘城市道路；
（三）擅自开设路口或者设置车行坡道；
（四）机动车在城市桥梁或者非指定的城市道路上试刹车；
（五）擅自在城市道路上建设建筑物、构筑物，存放物料以及拌和水泥、砂浆、混凝土等；
（六）向路面排放污水，倾倒垃圾、渣土以及撒漏其他固体、流体物质等污染物；
（七）在城市桥梁上架（敷）设污水管道、压力在4公斤／平方厘米（0.4兆帕）以上的燃气管道和其他易燃易爆、有毒或者腐蚀性的液、气管道以及10千伏以上的高压电力线；
（八）擅自在城市桥梁上设置广告牌或者其他挂浮物；
（九）擅自变更或者移动城市道路的附属设施；
（十）其他侵占、损害城市道路的行为。
禁止行为 · 「在城市道路范围内禁止下列行为：」
-/
def check_a706f4520460_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_a706f4520460_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_a706f4520460_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_a706f4520460_19, and_assoc]
example : (check_a706f4520460_19 false false false false false false false false false false, check_a706f4520460_19 false false false false false false false false false true, check_a706f4520460_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文
第四十八条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_a706f4520460_48 := reached 20260301
theorem rule_a706f4520460_48 (d : Nat) (h : check_a706f4520460_48 d) (later : Nat) (le : d ≤ later) :
    check_a706f4520460_48 later := reached_later h le
example : ¬ check_a706f4520460_48 20260228 ∧ check_a706f4520460_48 20260301 := by
  unfold check_a706f4520460_48 reached
  decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第十二条　设置大型户外广告应当征得区县城市管理主管部门的同意。设置人应当向区县城市管理主管部门提交下列材料：
（一）户外广告设置申请表；
（二）营业执照或者其他合法有效的证明；
（三）设置户外广告设施的位置示意图、效果图；
（四）设置户外广告的场地、建筑物、设施的使用权证明；
（五）法律、法规规定应当提交的其他材料。
大型户外广告设置人可以通过政务服务平台提交符合要求的电子申请材料。能够通过网络核验的申请材料，区县城市管理主管部门不得要求设置人提供。
大型户外广告设置人取得区县城市管理主管部门同意后，应当按照有关规定办理审批手续。
设置中、小型户外广告应当符合户外广告设置专项规划、详细规划或者设置方案、设置规范的要求。设置人应当在户外广告设置之日起十日内将设置信息告知区县城市管理主管部门，区县城市管理主管部门应当依法进行事中事后监督管理。
日数余量 · 「十日内」
-/
def check_1c37f3c31ecf_12 := remaining .day 10
theorem rule_1c37f3c31ecf_12 (used : Nat) :
    (∃ r : Int, check_1c37f3c31ecf_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1c37f3c31ecf_12 .day 9, check_1c37f3c31ecf_12 .day 10, check_1c37f3c31ecf_12 .day 11, check_1c37f3c31ecf_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第十三条　举办大型文化、旅游、体育、公益活动或者商品交易会、展销会等需要临时设置充气物、彩旗、条幅、实物模型等户外广告的，应当提前十个工作日向区县城市管理主管部门提交临时户外广告设置申请表、营业执照或者其他证明主体资格的合法有效文件。设置人可以通过政务服务平台提交申请材料。营业执照等主体资格证明文件能够通过网络核验的，区县城市管理主管部门不得要求设置人提供。
区县城市管理主管部门应当自收到临时户外广告设置申请材料之日起三个工作日内做出是否批准的决定。
工作日数余量 · 「自收到临时户外广告设置申请材料之日起三个工作日内」
-/
def check_1c37f3c31ecf_13 := remaining .workday 3
theorem rule_1c37f3c31ecf_13 (used : Nat) :
    (∃ r : Int, check_1c37f3c31ecf_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1c37f3c31ecf_13 .workday 2, check_1c37f3c31ecf_13 .workday 3, check_1c37f3c31ecf_13 .workday 4, check_1c37f3c31ecf_13 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第十四条　区县城市管理主管部门应当根据户外广告设置专项规划和户外广告设置规范，审核设置大型户外广告的申请材料。对申请材料不齐全或不符合法定形式的，应当一次告知申请人需补正的全部材料；对申请材料齐全的，应当出具受理凭证，并在受理之日起十个工作日内做出是否同意的决定。同意设置的，核发户外广告设置许可证件；不同意设置的，应当书面说明理由。
工作日数余量 · 「十个工作日内」
-/
def check_1c37f3c31ecf_14 := remaining .workday 10
theorem rule_1c37f3c31ecf_14 (used : Nat) :
    (∃ r : Int, check_1c37f3c31ecf_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_1c37f3c31ecf_14 .workday 9, check_1c37f3c31ecf_14 .workday 10, check_1c37f3c31ecf_14 .workday 11, check_1c37f3c31ecf_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第十五条　大型户外广告设置许可的期限不超过五年，大型户外电子显示牌(屏)不超过六年。
大型户外广告设置许可期满需要继续设置的，设置人应当于期满三十日前向区县城市管理主管部门提出延续申请。区县城市管理主管部门应当在期满前作出是否准予延续设置的决定。
大型户外广告设置许可期满后不再设置或者未取得延续设置许可的，设置人应当于设置期满后二十日内自行拆除。
临时户外广告设置期限应当与批准的活动期限一致。设置人应当在设置期满后二日内自行拆除。
日数余量 · 「二十日内」
-/
def check_1c37f3c31ecf_15 := remaining .day 20
theorem rule_1c37f3c31ecf_15 (used : Nat) :
    (∃ r : Int, check_1c37f3c31ecf_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1c37f3c31ecf_15 .day 19, check_1c37f3c31ecf_15 .day 20, check_1c37f3c31ecf_15 .day 21, check_1c37f3c31ecf_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第三十二条　违反本条例规定，用于商务办公、商业经营的新建、改建、扩建建设项目设计方案没有预留牌匾标识的安装位置的，由区县城市管理主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_1c37f3c31ecf_32 := inBand 2000000 10000000
theorem rule_1c37f3c31ecf_32 (fen : Nat) :
    check_1c37f3c31ecf_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1c37f3c31ecf_32 1999999, check_1c37f3c31ecf_32 2000000, check_1c37f3c31ecf_32 10000000, check_1c37f3c31ecf_32 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第三十三条　违反本条例规定，在城区设置楼（屋）顶广告、大型立柱广告的，由区县城市管理主管部门责令限期拆除，每块处一万元以上五万元以下的罚款；逾期不拆除的，依法强制拆除。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1c37f3c31ecf_33 := inBand 1000000 5000000
theorem rule_1c37f3c31ecf_33 (fen : Nat) :
    check_1c37f3c31ecf_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1c37f3c31ecf_33 999999, check_1c37f3c31ecf_33 1000000, check_1c37f3c31ecf_33 5000000, check_1c37f3c31ecf_33 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第三十四条　违反本条例规定，有下列情形之一的，由区县城市管理主管部门责令限期改正或者拆除；逾期不改正或者不拆除的，处二千元以上一万元以下的罚款：
（一）未经许可擅自设置大型户外广告设施的；
（二）大型户外广告设施设置期满，未取得延续设置许可又不自行拆除的；
（三）设置中、小型户外广告设施不符合专项规划、详细规划或者设置方案、设置规范要求的；
（四）户外广告设施存在安全隐患，设置人未在限期内采取措施排除的。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_1c37f3c31ecf_34 := inBand 200000 1000000
theorem rule_1c37f3c31ecf_34 (fen : Nat) :
    check_1c37f3c31ecf_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_1c37f3c31ecf_34 199999, check_1c37f3c31ecf_34 200000, check_1c37f3c31ecf_34 1000000, check_1c37f3c31ecf_34 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第三十五条　违反本条例规定，有下列情形之一的，由区县城市管理主管部门责令限期改正；逾期不改正的，处五百元以上三千元以下的罚款：
（一）未按照规定备案户外广告设施检验合格文件的；
（二）户外广告破损、严重褪色、字体残缺、灯光显示不完整的。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_1c37f3c31ecf_35 := inBand 50000 300000
theorem rule_1c37f3c31ecf_35 (fen : Nat) :
    check_1c37f3c31ecf_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_1c37f3c31ecf_35 49999, check_1c37f3c31ecf_35 50000, check_1c37f3c31ecf_35 300000, check_1c37f3c31ecf_35 300001) =
    (false, true, true, false) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第三十六条　违反本条例规定，设置人未按照牌匾设置规范设置牌匾或者牌匾污渍明显、残缺破损的，由区县城市管理主管部门责令限期改正；逾期不改正的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_1c37f3c31ecf_36 := inBand 20000 100000
theorem rule_1c37f3c31ecf_36 (fen : Nat) :
    check_1c37f3c31ecf_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1c37f3c31ecf_36 19999, check_1c37f3c31ecf_36 20000, check_1c37f3c31ecf_36 100000, check_1c37f3c31ecf_36 100001) =
    (false, true, true, false) := by decide

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文
第三十七条　违反本条例规定，有下列情形之一的，由区县城市管理主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下的罚款：
（一）建筑物、城市公共设施保持整洁责任人未按照规定履行保洁义务，致使建筑物外立面污迹明显、严重变色，损害城市容貌的；
（二）未经规划主管部门同意擅自改变建筑物色调、造型或者设计风格的。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_1c37f3c31ecf_37 := inBand 200000 2000000
theorem rule_1c37f3c31ecf_37 (fen : Nat) :
    check_1c37f3c31ecf_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1c37f3c31ecf_37 199999, check_1c37f3c31ecf_37 200000, check_1c37f3c31ecf_37 2000000, check_1c37f3c31ecf_37 2000001) =
    (false, true, true, false) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文
第四十五条　违反本条例规定，房地产开发企业有下列行为之一的，由住房城乡建设主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款：
（一）未设立商品房售后服务机构或者售后服务机构未开展售后服务的；
（二）未按照规定报送项目开发建设方案的；
（三）未执行商品住宅使用手册管理规定的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a18af50f8859_45 := inBand 1000000 5000000
theorem rule_a18af50f8859_45 (fen : Nat) :
    check_a18af50f8859_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a18af50f8859_45 999999, check_a18af50f8859_45 1000000, check_a18af50f8859_45 5000000, check_a18af50f8859_45 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文
第四十七条　违反本条例规定，房地产开发企业因自身原因，在住宅项目交付使用时未将供水、供电、供气、供暖纳入城市管网的，由住房城乡建设主管部门责令限期改正；逾期不改正的，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_a18af50f8859_47 := inBand 10000000 50000000
theorem rule_a18af50f8859_47 (fen : Nat) :
    check_a18af50f8859_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a18af50f8859_47 9999999, check_a18af50f8859_47 10000000, check_a18af50f8859_47 50000000, check_a18af50f8859_47 50000001) =
    (false, true, true, false) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文
第五十条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_a18af50f8859_50 := reached 20240301
theorem rule_a18af50f8859_50 (d : Nat) (h : check_a18af50f8859_50 d) (later : Nat) (le : d ≤ later) :
    check_a18af50f8859_50 later := reached_later h le
example : ¬ check_a18af50f8859_50 20240229 ∧ check_a18af50f8859_50 20240301 := by
  unfold check_a18af50f8859_50 reached
  decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第十四条　按照国家有关规定需要履行项目审批、核准手续且依法必须进行招标的工程建设项目，其招标方案应当报项目审批、核准部门核准。项目审批、核准部门应当自核准之日起五个工作日内抄送有关行政监督部门。招标人对核准的招标方案作出变更的，应当重新办理核准手续。
招标方案的主要内容包括工程建设项目的勘察、设计、施工、监理以及重要设备、材料的具体招标范围和拟采用的招标组织形式、招标方式。
招标方案可以单独报送，也可以同可行性研究报告（资金申请报告、项目申请报告）、初步设计概算一并报送。
工作日数余量 · 「自核准之日起五个工作日内」
-/
def check_c4f65ec0abb4_14 := remaining .workday 5
theorem rule_c4f65ec0abb4_14 (used : Nat) :
    (∃ r : Int, check_c4f65ec0abb4_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c4f65ec0abb4_14 .workday 4, check_c4f65ec0abb4_14 .workday 5, check_c4f65ec0abb4_14 .workday 6, check_c4f65ec0abb4_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第二十二条　招标人在招标文件中要求投标人提交投标保证金的，其金额不得超过招标项目估算价的百分之二，但最高不得超过八十万元人民币。投标保证金有效期应当与投标有效期一致。
投标人应当在提交投标文件截止之日前，按照招标文件要求缴纳投标保证金；投标人在投标截止时间前撤回投标的，招标人应当自收到投标人书面撤回通知之日起五日内退还投标保证金；投标截止后投标人撤销投标文件的，招标人可以不退还投标保证金。
招标人不得挪用投标保证金。
日数余量 · 「自收到投标人书面撤回通知之日起五日内」
-/
def check_c4f65ec0abb4_22 := remaining .day 5
theorem rule_c4f65ec0abb4_22 (used : Nat) :
    (∃ r : Int, check_c4f65ec0abb4_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c4f65ec0abb4_22 .day 4, check_c4f65ec0abb4_22 .day 5, check_c4f65ec0abb4_22 .day 6, check_c4f65ec0abb4_22 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第二十三条　招标人终止招标的，应当及时发布公告，或者以书面形式通知被邀请的或者已经获取资格预审文件、招标文件的潜在投标人。已经发售资格预审文件、招标文件或者已经收取投标保证金的，招标人应当自发布公告或者发出书面通知之日起五日内退还所收取的资格预审文件、招标文件的费用以及所收取的投标保证金及银行同期存款利息。
日数余量 · 「自发布公告或者发出书面通知之日起五日内」
-/
def check_c4f65ec0abb4_23 := remaining .day 5
theorem rule_c4f65ec0abb4_23 (used : Nat) :
    (∃ r : Int, check_c4f65ec0abb4_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c4f65ec0abb4_23 .day 4, check_c4f65ec0abb4_23 .day 5, check_c4f65ec0abb4_23 .day 6, check_c4f65ec0abb4_23 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第三十八条　有下列情形之一的，评标委员会可以否决所有投标:
（一）合格的投标人不足三个，没有达到预期竞争性目的的；
（二）所有投标人均没有响应招标文件提出的实质性要求和条件的。
依法必须进行招标的工程建设项目，所有投标被否决的，招标人应当重新招标，并于被否决之日起五日内退还所有投标人的投标保证金。
日数余量 · 「五日内」
-/
def check_c4f65ec0abb4_38 := remaining .day 5
theorem rule_c4f65ec0abb4_38 (used : Nat) :
    (∃ r : Int, check_c4f65ec0abb4_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c4f65ec0abb4_38 .day 4, check_c4f65ec0abb4_38 .day 5, check_c4f65ec0abb4_38 .day 6, check_c4f65ec0abb4_38 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第四十三条　评标委员会推荐的中标候选人应当限定在一至三名，并标明排列顺序。
国有资金占控股或者主导地位的依法必须进行招标的工程建设项目，招标人应当自收到评标报告之日起三日内在市公共资源交易机构网站公示中标候选人，公示期不得少于三日；招标人应当自公示结束之日起五日内确定中标人。
投标人或者利害关系人对依法必须进行招标的工程建设项目的评标结果有异议的，应当在中标候选人公示期间提出。招标人应当自收到异议之日起三日内作出答复；作出答复前，应当暂停招标投标活动。
日数余量 · 「自收到评标报告之日起三日内」
-/
def check_c4f65ec0abb4_43 := remaining .day 3
theorem rule_c4f65ec0abb4_43 (used : Nat) :
    (∃ r : Int, check_c4f65ec0abb4_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_c4f65ec0abb4_43 .day 2, check_c4f65ec0abb4_43 .day 3, check_c4f65ec0abb4_43 .day 4, check_c4f65ec0abb4_43 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第四十六条　招标人和中标人应当自中标通知书发出之日起三十日内，按照招标文件和中标人的投标文件订立书面合同，合同的标的、价款、质量、履行期限等主要条款应当与招标文件和中标人的投标文件的内容一致。招标人和中标人不得再行订立背离合同实质性内容的协议。
招标人最迟应当在书面合同签订后五日内向中标人和未中标的投标人退还投标保证金及银行同期存款利息。
日数余量 · 「自中标通知书发出之日起三十日内」
-/
def check_c4f65ec0abb4_46 := remaining .day 30
theorem rule_c4f65ec0abb4_46 (used : Nat) :
    (∃ r : Int, check_c4f65ec0abb4_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c4f65ec0abb4_46 .day 29, check_c4f65ec0abb4_46 .day 30, check_c4f65ec0abb4_46 .day 31, check_c4f65ec0abb4_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第五十条　行政监督部门在招标投标活动中应当监督检查下列内容:
（一）招标投标当事人有关招标投标的行为是否符合法律、法规规定的权限、程序；
（二）招标、投标的有关文件、资料的合法性、真实性；
（三）资格审查、开标、评标、定标过程是否合法以及是否符合招标文件、资格预审文件规定；
（四）招标投标结果的执行情况。
对于招标人依据本条例第十二条第二款、第十九条第二款规定报送的材料，行政监督部门发现违反法律、法规规定的，应当在收到材料之日起三个工作日内，一次性提出整改意见。
工作日数余量 · 「三个工作日内」
-/
def check_c4f65ec0abb4_50 := remaining .workday 3
theorem rule_c4f65ec0abb4_50 (used : Nat) :
    (∃ r : Int, check_c4f65ec0abb4_50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c4f65ec0abb4_50 .workday 2, check_c4f65ec0abb4_50 .workday 3, check_c4f65ec0abb4_50 .workday 4, check_c4f65ec0abb4_50 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第五十二条　投标人或者其他利害关系人认为招标投标活动不符合法律法规规定的，可以自知道或者应当知道之日起十日内向有关行政监督部门投诉。投诉应当有明确的请求和必要的证明材料。
按照行政法规的有关规定，投诉事项应当先向招标人提出异议的，异议答复期间不计算在前款规定的期限内。
日数余量 · 「自知道或者应当知道之日起十日内」
-/
def check_c4f65ec0abb4_52 := remaining .day 10
theorem rule_c4f65ec0abb4_52 (used : Nat) :
    (∃ r : Int, check_c4f65ec0abb4_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c4f65ec0abb4_52 .day 9, check_c4f65ec0abb4_52 .day 10, check_c4f65ec0abb4_52 .day 11, check_c4f65ec0abb4_52 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第五十三条　有关行政监督部门应当自收到投诉之日起三个工作日内，作出是否受理的决定。决定受理的，应当及时进行调查、核实和处理，并自受理投诉之日起三十个工作日内作出书面处理决定，将结果及时通知投诉人、被投诉人和其他与投诉处理结果有关的当事人。需要检验、检测、鉴定、专家评审的，所需时间不计算在内。决定不予受理的，应当书面通知投诉人并说明理由。
工作日数余量 · 「自收到投诉之日起三个工作日内」
-/
def check_c4f65ec0abb4_53 := remaining .workday 3
theorem rule_c4f65ec0abb4_53 (used : Nat) :
    (∃ r : Int, check_c4f65ec0abb4_53 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c4f65ec0abb4_53 .workday 2, check_c4f65ec0abb4_53 .workday 3, check_c4f65ec0abb4_53 .workday 4, check_c4f65ec0abb4_53 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第五十五条　招标人有下列行为之一的，由项目审批、核准部门给予警告，责令限期改正，可以并处一万元以上三万元以下罚款:
（一）项目招标方案应当核准而未经核准，擅自进行招标的；
（二）对核准的招标方案作出变更后，未按规定重新办理核准手续的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_c4f65ec0abb4_55 := inBand 1000000 3000000
theorem rule_c4f65ec0abb4_55 (fen : Nat) :
    check_c4f65ec0abb4_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c4f65ec0abb4_55 999999, check_c4f65ec0abb4_55 1000000, check_c4f65ec0abb4_55 3000000, check_c4f65ec0abb4_55 3000001) =
    (false, true, true, false) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第五十六条　招标代理机构未经资格认定或者超范围从事招标代理业务的，由有关行政监督部门给予警告，没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得的，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_c4f65ec0abb4_56 := inBand 3000000 10000000
theorem rule_c4f65ec0abb4_56 (fen : Nat) :
    check_c4f65ec0abb4_56 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_c4f65ec0abb4_56 2999999, check_c4f65ec0abb4_56 3000000, check_c4f65ec0abb4_56 10000000, check_c4f65ec0abb4_56 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第五十七条　违反本条例第十六条规定，未在指定媒介发布招标公告或者资格预审公告、在不同媒介发布的同一招标项目的招标公告或者资格预审公告的内容不一致，影响潜在投标人投标或者申请资格预审的，由有关行政监督部门责令改正，可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_c4f65ec0abb4_57 := inBand 1000000 5000000
theorem rule_c4f65ec0abb4_57 (fen : Nat) :
    check_c4f65ec0abb4_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c4f65ec0abb4_57 999999, check_c4f65ec0abb4_57 1000000, check_c4f65ec0abb4_57 5000000, check_c4f65ec0abb4_57 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文
第十四条　违反本办法第七条规定，水泥生产企业散装水泥发放能力达不到其水泥生产能力百分之九十的，由商务行政主管部门责令限期改正；逾期不改正的，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_a452a06586d9_14 := inBand 3000000 10000000
theorem rule_a452a06586d9_14 (fen : Nat) :
    check_a452a06586d9_14 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_a452a06586d9_14 2999999, check_a452a06586d9_14 3000000, check_a452a06586d9_14 10000000, check_a452a06586d9_14 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文
第十七条　违反本办法第十一条规定，水泥、预拌混凝土、预拌砂浆和水泥制品生产企业瞒报、拒报生产和使用数据的，由商务行政主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_a452a06586d9_17 := inBand 200000 1000000
theorem rule_a452a06586d9_17 (fen : Nat) :
    check_a452a06586d9_17 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a452a06586d9_17 199999, check_a452a06586d9_17 200000, check_a452a06586d9_17 1000000, check_a452a06586d9_17 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文
第十九条　在本行政区域内进行考古调查、勘探、发掘工作前，考古发掘单位应当向当地文物行政部门交验国务院和省人民政府文物行政部门的批准文件。考古发掘工作结束后，考古发掘单位应当在省文物行政部门验收后十五个工作日内向当地文物行政部门提交考古发掘工作总结和出土文物清单。
工作日数余量 · 「十五个工作日内」
-/
def check_da961abc1585_19 := remaining .workday 15
theorem rule_da961abc1585_19 (used : Nat) :
    (∃ r : Int, check_da961abc1585_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_da961abc1585_19 .workday 14, check_da961abc1585_19 .workday 15, check_da961abc1585_19 .workday 16, check_da961abc1585_19 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文
第三十条　人民法院、人民检察院、公安机关、海关和市场监管等部门依法追缴的涉案文物，应当登记造册，妥善保管，并在结案后三十日内无偿归还失主或者移交同级文物行政部门。
日数余量 · 「三十日内」
-/
def check_da961abc1585_30 := remaining .day 30
theorem rule_da961abc1585_30 (used : Nat) :
    (∃ r : Int, check_da961abc1585_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_da961abc1585_30 .day 29, check_da961abc1585_30 .day 30, check_da961abc1585_30 .day 31, check_da961abc1585_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文
第三十一条　违反本办法规定，有第十一条第一项至六项行为之一的，由文物行政部门责令限期改正;逾期不改正或者造成严重后果的，处五万元以上五十万元以下罚款；有第九项、第十项行为之一，未造成严重后果的，由公安机关或者文物行政部门给予警告，可以并处二百元以下罚款；造成严重后果的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_da961abc1585_31 := inBand 5000000 50000000
theorem rule_da961abc1585_31 (fen : Nat) :
    check_da961abc1585_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_da961abc1585_31 4999999, check_da961abc1585_31 5000000, check_da961abc1585_31 50000000, check_da961abc1585_31 50000001) =
    (false, true, true, false) := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文
第三十二条　违反本办法第十二条规定，在临淄齐国故城遗址保护范围内新建建筑物和构筑物的，由市或者临淄区文物行政部门责令限期改正；逾期不改正或者造成严重后果的，处五万元以上五十万元以下罚款；农业生产耕作深度超过四十厘米的，由市或者临淄区文物行政部门责令改变耕作方式，并处二百元以上五百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_da961abc1585_32 := inBand 5000000 50000000
theorem rule_da961abc1585_32 (fen : Nat) :
    check_da961abc1585_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_da961abc1585_32 4999999, check_da961abc1585_32 5000000, check_da961abc1585_32 50000000, check_da961abc1585_32 50000001) =
    (false, true, true, false) := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文
第三十三条　违反本办法第十三条规定，在文物保护单位的建设控制地带内进行建设工程，其工程设计方案在报规划部门批准前，未经文物行政部门同意，对文物保护单位的历史风貌造成破坏的，由文物行政部门责令改正；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_da961abc1585_33 := inBand 5000000 50000000
theorem rule_da961abc1585_33 (fen : Nat) :
    check_da961abc1585_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_da961abc1585_33 4999999, check_da961abc1585_33 5000000, check_da961abc1585_33 50000000, check_da961abc1585_33 50000001) =
    (false, true, true, false) := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文
第三十四条　违反本办法第十四条第一款、第十五条规定，擅自迁移、拆除不可移动文物的，或者擅自修缮不可移动文物、明显改变文物原状的，由文物行政部门责令改正；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_da961abc1585_34 := inBand 5000000 50000000
theorem rule_da961abc1585_34 (fen : Nat) :
    check_da961abc1585_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_da961abc1585_34 4999999, check_da961abc1585_34 5000000, check_da961abc1585_34 50000000, check_da961abc1585_34 50000001) =
    (false, true, true, false) := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文
第三十五条　违反本办法第十六条规定，擅自改变国有文物保护单位用途的，由文物行政部门责令改正，没收违法所得，违法所得一万元以上的，并处违法所得二倍以上五倍以下罚款；违法所得不足一万元的，并处五千元以上二万元以下罚款；改变国有未核定为文物保护单位的不可移动文物的用途，未依照本办法规定报告的，由文物行政部门责令改正。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_da961abc1585_35 := inBand 500000 2000000
theorem rule_da961abc1585_35 (fen : Nat) :
    check_da961abc1585_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_da961abc1585_35 499999, check_da961abc1585_35 500000, check_da961abc1585_35 2000000, check_da961abc1585_35 2000001) =
    (false, true, true, false) := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文
第三十六条　违反本办法第二十一条规定，未经考古调查、勘探，擅自进行占地二万平方米以上的大型基本建设工程或者在地下文物保护区、历史文化名城范围内进行工程建设的，由文物行政部门责令改正，并处五万元以上二十万元以下罚款；造成文物损毁等严重后果的，处二十万元以上一百万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_da961abc1585_36 := inBand 5000000 20000000
theorem rule_da961abc1585_36 (fen : Nat) :
    check_da961abc1585_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_da961abc1585_36 4999999, check_da961abc1585_36 5000000, check_da961abc1585_36 20000000, check_da961abc1585_36 20000001) =
    (false, true, true, false) := by decide

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文
第三十七条　违反本办法第二十五条规定，在工程建设和生产活动中发现文物，不立即停止施工、生产，造成文物损毁的，由文物行政部门责令限期改正；逾期不改正或者造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_da961abc1585_37 := inBand 5000000 50000000
theorem rule_da961abc1585_37 (fen : Nat) :
    check_da961abc1585_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_da961abc1585_37 4999999, check_da961abc1585_37 5000000, check_da961abc1585_37 50000000, check_da961abc1585_37 50000001) =
    (false, true, true, false) := by decide

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文
第三十八条　违反本条例规定，将未经认定的技术与产品作为建筑节能技术与产品宣传推广的，由住房城乡建设行政主管部门责令改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_9dc7230bb69a_38 := inBand 5000000 10000000
theorem rule_9dc7230bb69a_38 (fen : Nat) :
    check_9dc7230bb69a_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_9dc7230bb69a_38 4999999, check_9dc7230bb69a_38 5000000, check_9dc7230bb69a_38 10000000, check_9dc7230bb69a_38 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文
第三十九条　违反本条例规定，建设单位有下列行为之一的，由住房城乡建设行政主管部门责令改正，处以二十万元以上五十万元以下罚款:
（一）明示或者暗示设计单位、施工单位违反民用建筑节能强制性标准进行设计、施工的；
（二）明示或者暗示施工单位使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统和照明设备的；
（三）采购并使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统和照明设备的；
（四）使用国家、省列入禁止使用目录的技术、工艺、材料和设备的。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_9dc7230bb69a_39 := inBand 20000000 50000000
theorem rule_9dc7230bb69a_39 (fen : Nat) :
    check_9dc7230bb69a_39 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_9dc7230bb69a_39 19999999, check_9dc7230bb69a_39 20000000, check_9dc7230bb69a_39 50000000, check_9dc7230bb69a_39 50000001) =
    (false, true, true, false) := by decide

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文
第四十一条　违反本条例规定，设计单位未按照民用建筑节能强制性标准进行设计，或者设计使用国家、省列入禁止使用目录的技术、工艺、材料和设备的，由住房城乡建设行政主管部门责令改正，处以十万元以上三十万元以下罚款；情节严重的，责令停业整顿，由颁发资质证书的部门降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_9dc7230bb69a_41 := inBand 10000000 30000000
theorem rule_9dc7230bb69a_41 (fen : Nat) :
    check_9dc7230bb69a_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_9dc7230bb69a_41 9999999, check_9dc7230bb69a_41 10000000, check_9dc7230bb69a_41 30000000, check_9dc7230bb69a_41 30000001) =
    (false, true, true, false) := by decide

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文
第四十三条　违反本条例规定，施工单位有下列行为之一的，由住房城乡建设行政主管部门责令改正，处以十万元以上二十万元以下罚款；情节严重的，责令停业整顿，由颁发资质证书的部门降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任：
（一）对进入施工现场的墙体材料、保温材料、门窗、采暖制冷系统和照明设备未进行查验的；
（二）使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统和照明设备的；
（三）使用国家、省列入禁止使用目录的技术、工艺、材料和设备的。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_9dc7230bb69a_43 := inBand 10000000 20000000
theorem rule_9dc7230bb69a_43 (fen : Nat) :
    check_9dc7230bb69a_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_9dc7230bb69a_43 9999999, check_9dc7230bb69a_43 10000000, check_9dc7230bb69a_43 20000000, check_9dc7230bb69a_43 20000001) =
    (false, true, true, false) := by decide

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文
第四十四条　违反本条例规定，工程监理单位有下列行为之一的，由住房城乡建设行政主管部门责令限期改正；逾期未改正的，处以十万元以上三十万元以下罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任：
（一）未按照民用建筑节能强制性标准实施监理的；
（二）墙体、屋面的保温工程施工时，未采取旁站、巡视和平行检验等形式实施监理的。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_9dc7230bb69a_44 := inBand 10000000 30000000
theorem rule_9dc7230bb69a_44 (fen : Nat) :
    check_9dc7230bb69a_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_9dc7230bb69a_44 9999999, check_9dc7230bb69a_44 10000000, check_9dc7230bb69a_44 30000000, check_9dc7230bb69a_44 30000001) =
    (false, true, true, false) := by decide

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文
第四十八条　违反本条例规定，市、区县人民政府有关部门有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）对设计方案不符合民用建筑节能强制性标准的民用建筑项目颁发建设工程规划许可证的；
（二）对不符合民用建筑节能强制性标准的设计方案出具合格意见的；
（三）其他不依法履行监督管理职责的行为。
任一情形 · 「违反本条例规定，市、区县人民政府有关部门有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_9dc7230bb69a_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9dc7230bb69a_48 (x1 x2 x3 : Bool) :
    check_9dc7230bb69a_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9dc7230bb69a_48, and_assoc]
example : (check_9dc7230bb69a_48 false false false, check_9dc7230bb69a_48 false false true, check_9dc7230bb69a_48 true false false) =
    (false, true, true) := by decide

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文
第二十一条　违反本规定第十条第（三）项规定放牧的，由区、县以上林业行政主管部门责令停止违法行为，处以十元以上二百元以下的罚款；造成林木毁坏的，依法赔偿损失，并责令补种毁坏株数一倍以上三倍以下的树木。
在事后证据难以取得的情况下，经林业行政主管部门负责人批准，执法人员可以将乱牧的牛羊先行登记存养，但必须在七日内作出处理决定。
罚款区间 · 「十元以上二百元以下的罚款」
-/
def check_bba5986f57b5_21 := inBand 1000 20000
theorem rule_bba5986f57b5_21 (fen : Nat) :
    check_bba5986f57b5_21 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 19000 :=
  offset_iff 1000 20000 fen (by decide)
example : (check_bba5986f57b5_21 999, check_bba5986f57b5_21 1000, check_bba5986f57b5_21 20000, check_bba5986f57b5_21 20001) =
    (false, true, true, false) := by decide

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文
第二十二条　违反本规定第十条第（四）项、第（五）项规定的，由区、县以上林业行政主管部门责令停止违法行为，给予警告，对个人并处三百元以上三千元以下罚款，对单位并处一万元以上五万元以下罚款；造成损失的，依法予以赔偿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_bba5986f57b5_22 := inBand 30000 300000
theorem rule_bba5986f57b5_22 (fen : Nat) :
    check_bba5986f57b5_22 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_bba5986f57b5_22 29999, check_bba5986f57b5_22 30000, check_bba5986f57b5_22 300000, check_bba5986f57b5_22 300001) =
    (false, true, true, false) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第十七条　凿井施工单位或者个人应当按照取水申请批准文件规定的取水地点、凿井深度、开采层段及有关技术规范组织施工。禁止为未取得取水申请批准文件的单位或者个人凿井。但是，法律法规规定不需要办理取水许可证的除外。
凿井工程竣工后十日内，凿井施工单位或者个人应当向市、区县水行政主管部门提交成井资料和抽水试验报告，经市水行政主管部门验收合格后方可启用。
日数余量 · 「十日内」
-/
def check_dc53312064fc_17 := remaining .day 10
theorem rule_dc53312064fc_17 (used : Nat) :
    (∃ r : Int, check_dc53312064fc_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_dc53312064fc_17 .day 9, check_dc53312064fc_17 .day 10, check_dc53312064fc_17 .day 11, check_dc53312064fc_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第四十八条　违反本条例有下列行为之一的，由水行政主管部门责令停止违法行为，处二万元以上十万元以下罚款；情节严重的，吊销其取水许可证：
（一）未经批准擅自取水的；
（二）未依照批准的取水许可规定条件取水的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_dc53312064fc_48 := inBand 2000000 10000000
theorem rule_dc53312064fc_48 (fen : Nat) :
    check_dc53312064fc_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_dc53312064fc_48 1999999, check_dc53312064fc_48 2000000, check_dc53312064fc_48 10000000, check_dc53312064fc_48 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第五十一条　 
违反本条例第二十七条、第三十条规定，导致水源枯竭或者地面沉降的，应当承担治理责任，由水行政主管部门责令停止违法行为，处五万元以上十万元以下罚款；对其他单位或者个人的生活和生产造成损失的，应当依法给予赔偿。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_dc53312064fc_51 := inBand 5000000 10000000
theorem rule_dc53312064fc_51 (fen : Nat) :
    check_dc53312064fc_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_dc53312064fc_51 4999999, check_dc53312064fc_51 5000000, check_dc53312064fc_51 10000000, check_dc53312064fc_51 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第五十二条　 在水库、重要输水渠道管理范围内和其他具有特殊经济文化价值的水体保护区内新建、改建、扩建入河排污口，或者未经区县水行政主管部门同意，在河道、湖泊管理范围内新建、改建、扩建入河排污口的，由区县水行政主管部门责令限期拆除，处五万元以上十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处十万元以上五十万元以下罚款；有其他严重情节的，区县水行政主管部门可以提请本级人民政府责令停产整顿。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_dc53312064fc_52 := inBand 5000000 10000000
theorem rule_dc53312064fc_52 (fen : Nat) :
    check_dc53312064fc_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_dc53312064fc_52 4999999, check_dc53312064fc_52 5000000, check_dc53312064fc_52 10000000, check_dc53312064fc_52 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第五十三条　违反本条例规定，有下列行为之一的，由水行政主管部门责令其停止违法行为，处一万元以上三万元以下罚款：
（一）未到水行政主管部门备案登记进行凿井的；
（二）为未取得取水申请批准文件的单位或者个人凿井的；
（三）在建设项目水资源论证工作中弄虚作假的；
（四）利用地下水制冷制热不进行同层回灌或者直接排放的。
有前款第一项、第二项行为的，水行政主管部门可以扣押违法施工设备。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_dc53312064fc_53 := inBand 1000000 3000000
theorem rule_dc53312064fc_53 (fen : Nat) :
    check_dc53312064fc_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_dc53312064fc_53 999999, check_dc53312064fc_53 1000000, check_dc53312064fc_53 3000000, check_dc53312064fc_53 3000001) =
    (false, true, true, false) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第五十四条　违反本条例规定，未在取水口安装计量设施的，责令限期安装，并按照日最大取水能力计算的取水量计征水资源费，处五千元以上二万元以下罚款；计量设施已安装但不能正常运行的，责令限期修复或更换，逾期不修复或者不更换的，按照日最大取水能力计算的取水量计征水资源费，处一千元以上一万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_dc53312064fc_54 := inBand 500000 2000000
theorem rule_dc53312064fc_54 (fen : Nat) :
    check_dc53312064fc_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_dc53312064fc_54 499999, check_dc53312064fc_54 500000, check_dc53312064fc_54 2000000, check_dc53312064fc_54 2000001) =
    (false, true, true, false) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第五十五条　违反本条例第四十三条规定，建设单位未按规定安装使用节约用水设施的，由水行政主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_dc53312064fc_55 := inBand 5000000 10000000
theorem rule_dc53312064fc_55 (fen : Nat) :
    check_dc53312064fc_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_dc53312064fc_55 4999999, check_dc53312064fc_55 5000000, check_dc53312064fc_55 10000000, check_dc53312064fc_55 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第五十六条　违反本条例规定，节约用水设施不能保持正常运行或无故停用的，由水行政主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_dc53312064fc_56 := inBand 200000 1000000
theorem rule_dc53312064fc_56 (fen : Nat) :
    check_dc53312064fc_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_dc53312064fc_56 199999, check_dc53312064fc_56 200000, check_dc53312064fc_56 1000000, check_dc53312064fc_56 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第五十七条　违反本条例规定，未按规定报送取用水资料或者提供虚假取用水资料的，由水行政主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_dc53312064fc_57 := inBand 500000 2000000
theorem rule_dc53312064fc_57 (fen : Nat) :
    check_dc53312064fc_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_dc53312064fc_57 499999, check_dc53312064fc_57 500000, check_dc53312064fc_57 2000000, check_dc53312064fc_57 2000001) =
    (false, true, true, false) := by decide

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文
第十四条　在油区内禁止下列行为：
(一)侵占、破坏油气企业的生产、生活设施；
(二)盗窃、哄抢油气企业的石油、天然气和电力、通讯、输油(气、水)器材。
禁止行为 · 「在油区内禁止下列行为：」
-/
def check_cf3ea7570375_14 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_cf3ea7570375_14 (x1 x2 : Bool) :
    check_cf3ea7570375_14 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_cf3ea7570375_14]
example : (check_cf3ea7570375_14 false false, check_cf3ea7570375_14 false true, check_cf3ea7570375_14 true false) =
    (false, true, true) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第二十四条　依法应当进行消防设计备案的建设工程，建设单位应当自依法取得施工许可之日起七个工作日内，报公安机关消防机构备案。公安机关消防机构应当依法进行抽查。
依法应当进行消防竣工验收备案的建设工程，建设单位应当自工程竣工验收合格之日起七个工作日内，报公安机关消防机构备案。公安机关消防机构应当依法进行抽查。
依法确定为消防设计备案、竣工验收备案抽查对象的建设工程，建设单位应当在收到备案凭证之日起五个工作日内向公安机关消防机构提交相关消防设计、竣工验收材料。公安机关消防机构应当在收到消防设计备案、竣工验收备案材料之日起三十个工作日内完成消防设计图纸检查和工程检查，并将检查结果予以公告。
工作日数余量 · 「自依法取得施工许可之日起七个工作日内」
-/
def check_7e20130375a1_24 := remaining .workday 7
theorem rule_7e20130375a1_24 (used : Nat) :
    (∃ r : Int, check_7e20130375a1_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_7e20130375a1_24 .workday 6, check_7e20130375a1_24 .workday 7, check_7e20130375a1_24 .workday 8, check_7e20130375a1_24 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第二十五条　建设、设计、施工单位不得擅自变更已经公安机关消防机构审核合格或者备案抽查合格的建设工程消防设计。
确需变更已经公安机关消防机构审核合格的建设工程消防设计，建设单位应当报经原审核的公安机关消防机构审核。
确需变更已经公安机关消防机构备案抽查合格的建设工程消防设计，建设单位应当自变更之日起七个工作日内，将变更后的消防设计文件报原备案的公安机关消防机构备案。
工作日数余量 · 「自变更之日起七个工作日内」
-/
def check_7e20130375a1_25 := remaining .workday 7
theorem rule_7e20130375a1_25 (used : Nat) :
    (∃ r : Int, check_7e20130375a1_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_7e20130375a1_25 .workday 6, check_7e20130375a1_25 .workday 7, check_7e20130375a1_25 .workday 8, check_7e20130375a1_25 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第五十条　公安机关消防机构对有消防安全违法行为的单位、场所依法作出责令停止施工、停止使用、停产停业决定，或者依法作出撤销消防行政许可决定的，应当自依法作出决定之日起三日内将该决定抄送有关行政管理部门。
有关行政管理部门应当自收到公安机关消防机构的决定之日起十日内依法处理，并将处理情况书面告知公安机关消防机构。
日数余量 · 「自依法作出决定之日起三日内」
-/
def check_7e20130375a1_50 := remaining .day 3
theorem rule_7e20130375a1_50 (used : Nat) :
    (∃ r : Int, check_7e20130375a1_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7e20130375a1_50 .day 2, check_7e20130375a1_50 .day 3, check_7e20130375a1_50 .day 4, check_7e20130375a1_50 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第五十二条　在消防监督检查中，发现城乡消防安全布局、公共消防设施不符合消防安全要求，或者发现本地区存在影响公共安全的重大火灾隐患的，公安机关消防机构应自检查之日起七个工作日内提出处理意见，由所属公安机关书面报告本级人民政府解决；对影响公共安全的重大火灾隐患，应当在确定之日起三个工作日内书面通知存在重大火灾隐患的单位进行整改。
工作日数余量 · 「自检查之日起七个工作日内」
-/
def check_7e20130375a1_52 := remaining .workday 7
theorem rule_7e20130375a1_52 (used : Nat) :
    (∃ r : Int, check_7e20130375a1_52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_7e20130375a1_52 .workday 6, check_7e20130375a1_52 .workday 7, check_7e20130375a1_52 .workday 8, check_7e20130375a1_52 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第五十四条　违反本条例规定，有下列行为之一的，由公安机关消防机构责令改正，处五千元以上五万元以下罚款:
（一）拆除、迁移公共消防设施，未经公安机关消防机构同意的；
（二）擅自变更已经公安机关消防机构审核合格的建设工程消防设计的；
（三）擅自变更已经公安机关消防机构备案抽查合格的建设工程消防设计的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7e20130375a1_54 := inBand 500000 5000000
theorem rule_7e20130375a1_54 (fen : Nat) :
    check_7e20130375a1_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7e20130375a1_54 499999, check_7e20130375a1_54 500000, check_7e20130375a1_54 5000000, check_7e20130375a1_54 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第五十五条　违反本条例规定，有下列行为之一的，由公安机关消防机构责令限期改正；逾期不改正的，处五千元以上五万元以下罚款:
（一）在人员密集场所进行室内装修、装饰，未按消防技术标准使用不燃、难燃材料的；
（二）人员密集场所、易燃易爆场所、可燃物品仓库的电气设施、线路未定期进行消防安全技术检测的；
（三）单位发生火灾后，未经消防技术服务机构进行检测和安全评估，继续使用或者生产经营的；
（四）消防技术服务机构未依照法律、法规、消防技术标准和执业规范提供消防安全技术服务的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7e20130375a1_55 := inBand 500000 5000000
theorem rule_7e20130375a1_55 (fen : Nat) :
    check_7e20130375a1_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7e20130375a1_55 499999, check_7e20130375a1_55 500000, check_7e20130375a1_55 5000000, check_7e20130375a1_55 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第五十六条　单位存在重大火灾隐患，由公安机关消防机构责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7e20130375a1_56 := inBand 1000000 5000000
theorem rule_7e20130375a1_56 (fen : Nat) :
    check_7e20130375a1_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7e20130375a1_56 999999, check_7e20130375a1_56 1000000, check_7e20130375a1_56 5000000, check_7e20130375a1_56 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第五十七条　违反本条例规定，有下列行为之一的，由公安机关消防机构责令改正，对单位处五千元以上五万元以下罚款，对个人可以处警告或五百元以下罚款:
（一）在公众聚集场所、居民住宅区、高层建筑、文物保护单位、营业性地下场所内违法存放易燃易爆危险物品的；
（二）在高层建筑、地下工程、人员密集场所、易燃易爆场所、储存可燃物资仓库等场所的安全距离内或其他容易引起火灾及人员伤亡的场所焚烧物品、动用明火的；
（三）维修的消防设施、器材不符合国家标准、行业标准和省有关标准的；
（四）消防技术服务机构的执业人员未取得相应的资格，从事消防技术服务工作的；
（五）安装、使用不合格的消防产品、国家明令淘汰的消防产品的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7e20130375a1_57 := inBand 500000 5000000
theorem rule_7e20130375a1_57 (fen : Nat) :
    check_7e20130375a1_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7e20130375a1_57 499999, check_7e20130375a1_57 500000, check_7e20130375a1_57 5000000, check_7e20130375a1_57 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第五十八条　违反本条例规定，有下列行为之一的，由公安机关消防机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款:
（一）人员密集场所未在建筑消防设施、消防器材、疏散设施醒目位置设置消防安全标识的；
（二）依法被公安机关消防机构确定为消防设计备案或者竣工验收备案抽查对象的建设工程，建设单位未在规定期限内向公安机关消防机构提交相关消防设计、竣工验收材料的；
（三）多产权公共建筑产权人未委托物业服务企业或成立消防安全管理机构负责公共消防安全工作的；
（四）已经消防安全检查合格依法投入使用、营业的公众聚集场所，变更名称、法定代表人或主要负责人的，未依法申请办理变更消防安全检查事项的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7e20130375a1_58 := inBand 100000 500000
theorem rule_7e20130375a1_58 (fen : Nat) :
    check_7e20130375a1_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7e20130375a1_58 99999, check_7e20130375a1_58 100000, check_7e20130375a1_58 500000, check_7e20130375a1_58 500001) =
    (false, true, true, false) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第六十条　违反本条例规定，有下列行为之一的，由公安机关消防机构责令改正，对单位处二千元以上一万元以下罚款:
（一）公众聚集场所在使用、营业期间，违反消防安全规定进行电焊、气焊、气割、砂轮切割、油漆等具有火灾危险的施工、维修作业的；
（二）在公共娱乐场所及其营业房间内未设置声音或者视像警报，不能保证在火灾发生初期，播送火灾警报的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_7e20130375a1_60 := inBand 200000 1000000
theorem rule_7e20130375a1_60 (fen : Nat) :
    check_7e20130375a1_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7e20130375a1_60 199999, check_7e20130375a1_60 200000, check_7e20130375a1_60 1000000, check_7e20130375a1_60 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第六十一条　建设工程施工单位违反本条例规定，有下列行为之一的，由公安机关消防机构责令改正，处警告或者一千元以上五千元以下罚款，可对单位直接负责的主管人员和其他直接责任人员并处二百元以上一千元以下罚款:
（一）违反消防安全规定存放、保管、使用施工材料的；
（二）施工现场的员工居住场所设置不符合消防安全有关规定的；
（三）未设置临时消防车通道或者占用、堵塞临时消防车通道的；
（四）未按照规定配置消防器材或者设置临时消防给水系统的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7e20130375a1_61 := inBand 100000 500000
theorem rule_7e20130375a1_61 (fen : Nat) :
    check_7e20130375a1_61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7e20130375a1_61 99999, check_7e20130375a1_61 100000, check_7e20130375a1_61 500000, check_7e20130375a1_61 500001) =
    (false, true, true, false) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第六十二条　违反本条例规定，在火灾事故调查中提供虚假火灾情况或者阻挠调查的，对单位处二千元以上一万元以下罚款，并对直接责任人员处警告或者五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_7e20130375a1_62 := inBand 200000 1000000
theorem rule_7e20130375a1_62 (fen : Nat) :
    check_7e20130375a1_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7e20130375a1_62 199999, check_7e20130375a1_62 200000, check_7e20130375a1_62 1000000, check_7e20130375a1_62 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文
第九条　取得烟草专卖零售许可证，应当具备下列条件：
（一）有与经营烟草制品零售业务相适应的资金；
（二）有固定的经营场所；
（三）符合烟草制品零售点合理布局的要求；
（四）国务院烟草专卖行政主管部门规定的其他条件。
全部条件 · 「取得烟草专卖零售许可证，应当具备下列条件：」
-/
def check_15b5ac0d291c_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_15b5ac0d291c_9 (x1 x2 x3 x4 : Bool) :
    check_15b5ac0d291c_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_15b5ac0d291c_9, and_assoc]
example : (check_15b5ac0d291c_9 true true true true, check_15b5ac0d291c_9 true true true false, check_15b5ac0d291c_9 false true true true) =
    (true, false, false) := by decide

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文
第十六条　烟草专卖行政主管部门在查处涉烟违法案件时，可以查阅、复制有关合同、凭证等资料；对可能灭失或者以后难以取得的证据，经烟草专卖行政主管部门负责人批准，可以依法先行登记保存，并应当在七日内作出处理决定。对依法登记保存的烟草专卖品，烟草专卖行政主管部门应当妥善保管，不得使用、私分、变卖或者损毁。
日数余量 · 「七日内」
-/
def check_15b5ac0d291c_16 := remaining .day 7
theorem rule_15b5ac0d291c_16 (used : Nat) :
    (∃ r : Int, check_15b5ac0d291c_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_15b5ac0d291c_16 .day 6, check_15b5ac0d291c_16 .day 7, check_15b5ac0d291c_16 .day 8, check_15b5ac0d291c_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文
第二十一条　违反本办法规定，有下列行为之一的，由烟草专卖行政主管部门按照下列规定予以处罚；构成犯罪的，依法追究刑事责任：
（一）涂改、倒卖、出租、出借或者以其他形式转让烟草专卖零售许可证的，没收违法所得，并处一百元以上三百元以下的罚款；
（二）经营、储存无专卖标识、假冒专卖标识的卷烟、雪茄烟或者非法收购、销售烟丝、复烤烟叶的，没收涉案烟草制品及违法所得，并处涉案烟草制品价值百分之五十的罚款；擅自收购烟叶的，可以处非法收购烟叶价值百分之二十以上百分之五十以下的罚款，并按照省烟草专卖行政主管部门出具的上年度烟叶平均收购价格的百分之七十收购违法收购的烟叶；擅自收购烟叶一千千克以上的，依法没收其违法收购的烟叶和违法所得；
（三）经营、储存假冒伪劣烟草制品的，责令停止违法行为，没收涉案烟草制品及违法所得，并处违法经营总额百分之二十以上百分之五十以下的罚款；
（四）承运人明知是烟草专卖品而为无准运证的单位和个人运输的，没收违法所得，可以并处违法运输烟草制品价值百分之十以上百分之二十以下的罚款；
（五）无烟草专卖生产企业许可证生产烟草专卖品的，责令关闭，没收违法所得，处以所生产烟草专卖品价值一倍的罚款，并将其违法生产的烟草专卖品公开销毁。
有下列行为之一的，由市场监管部门按照下列规定予以处罚；构成犯罪的，依法追究刑事责任：
（一）不在规定地点从事烟草制品零售业务的，责令改正，处以五十元以上二百元以下的罚款；
（二）未依法取得或者使用过期、失效烟草专卖零售许可证从事烟草制品零售业务的，责令停止经营烟草制品零售业务，没收违法所得，并处违法经营总额百分之二十以上百分之五十以下的罚款。
走私卷烟或非法收购、运输、邮寄、贩卖、窝藏走私卷烟和其他非正常渠道流入市场的进口卷烟的，由海关、公安、市场监管和烟草专卖行政主管部门依法在其职责范围内进行处理；构成犯罪的，移交司法机关依法追究刑事责任。
罚款区间 · 「一百元以上三百元以下的罚款」
-/
def check_15b5ac0d291c_21 := inBand 10000 30000
theorem rule_15b5ac0d291c_21 (fen : Nat) :
    check_15b5ac0d291c_21 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_15b5ac0d291c_21 9999, check_15b5ac0d291c_21 10000, check_15b5ac0d291c_21 30000, check_15b5ac0d291c_21 30001) =
    (false, true, true, false) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第十八条　燃气经营企业不得有下列行为：
（一）向未经竣工验收或者验收不合格的燃气设施供气；
（二）在不具备安全条件的场所储存燃气；
（三）气瓶仓库超量存放充气气瓶；
（四）向未取得有关证件、检验标志的车辆充装车用燃气； 
（五）向报废、改装、超期未检以及检验不合格的气瓶或者储气瓶组充装燃气；
（六）法律、法规禁止的其他行为。
禁止行为 · 「燃气经营企业不得有下列行为：」
-/
def check_01e3bef050d1_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_01e3bef050d1_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_01e3bef050d1_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_01e3bef050d1_18, and_assoc]
example : (check_01e3bef050d1_18 false false false false false false, check_01e3bef050d1_18 false false false false false true, check_01e3bef050d1_18 true false false false false false) =
    (false, true, true) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第二十四条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）擅自扩大用气范围、改变燃气用途或者转供燃气；
（七）盗用燃气。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_01e3bef050d1_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_01e3bef050d1_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_01e3bef050d1_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_01e3bef050d1_24, and_assoc]
example : (check_01e3bef050d1_24 false false false false false false false, check_01e3bef050d1_24 false false false false false false true, check_01e3bef050d1_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第二十六条　燃气用户有权向燃气经营企业查询相关的经营收费和服务等事项。燃气用户当面或者电话查询的，燃气经营企业应当立即给予答复；通过短信、电子邮件或者书面查询的，应当在三个工作日内予以答复。
住房城乡建设、发展改革、市场监管等有关部门应当建立举报和投诉制度，公开举报和投诉电话、信箱及电子邮件地址，受理有关供气质量数量、燃气安全、收费标准、服务质量等事项的举报和投诉，并自接到举报和投诉之日起十五个工作日内予以处理。
工作日数余量 · 「三个工作日内」
-/
def check_01e3bef050d1_26 := remaining .workday 3
theorem rule_01e3bef050d1_26 (used : Nat) :
    (∃ r : Int, check_01e3bef050d1_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_01e3bef050d1_26 .workday 2, check_01e3bef050d1_26 .workday 3, check_01e3bef050d1_26 .workday 4, check_01e3bef050d1_26 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第三十五条　新建、改建、扩建建设工程，建设单位应当查明建设工程施工范围内地下燃气管线的相关情况。住房城乡建设主管部门、管道燃气经营企业应当自接到查询之日起三个工作日内予以书面答复，并提供相关资料。
在燃气设施保护范围内，从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的，应当与燃气经营企业共同制定燃气设施保护方案，并采取相应的安全保护措施。燃气经营企业应当派专业人员现场监督指导。
因建设工程确需改装、拆除、迁移燃气设施的，建设单位应当与燃气设施产权单位协商并制定改动方案，报区县住房城乡建设主管部门批准。燃气设施改装、拆除、迁移等费用由建设单位承担。
工作日数余量 · 「自接到查询之日起三个工作日内」
-/
def check_01e3bef050d1_35 := remaining .workday 3
theorem rule_01e3bef050d1_35 (used : Nat) :
    (∃ r : Int, check_01e3bef050d1_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_01e3bef050d1_35 .workday 2, check_01e3bef050d1_35 .workday 3, check_01e3bef050d1_35 .workday 4, check_01e3bef050d1_35 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第四十六条　违反本条例规定，有下列行为之一的，依照国务院《建设工程质量管理条例》的有关规定进行处罚：
（一）未取得施工许可证擅自施工的；
（二）未在其资质等级许可的范围内承揽燃气工程的；
（三）未取得资质证书承揽工程的；
（四）以欺骗手段取得资质证书承揽工程的；
（五）未经竣工验收或者验收不合格投入使用的；
（六）燃气工程竣工验收合格后，未按规定向区县住房城乡建设主管部门备案并移交项目档案的。
任一情形 · 「违反本条例规定，有下列行为之一的，依照国务院《建设工程质量管理条例》的有关规定进行处罚：」
-/
def check_01e3bef050d1_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_01e3bef050d1_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_01e3bef050d1_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_01e3bef050d1_46, and_assoc]
example : (check_01e3bef050d1_46 false false false false false false, check_01e3bef050d1_46 false false false false false true, check_01e3bef050d1_46 true false false false false false) =
    (false, true, true) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第四十七条　违反本条例第十四条规定，未取得燃气经营许可证从事燃气经营活动的，由住房城乡建设主管部门责令停止违法行为，处十万元以上五十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
燃气经营企业不按照燃气经营许可证的规定从事燃气经营活动的，由住房城乡建设主管部门责令限期改正，处三万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_01e3bef050d1_47 := inBand 10000000 50000000
theorem rule_01e3bef050d1_47 (fen : Nat) :
    check_01e3bef050d1_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_01e3bef050d1_47 9999999, check_01e3bef050d1_47 10000000, check_01e3bef050d1_47 50000000, check_01e3bef050d1_47 50000001) =
    (false, true, true, false) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第四十八条　违反本条例规定，有下列行为之一的，由住房城乡建设主管部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）向未经竣工验收或者验收不合格的燃气设施供气的；
（二）在不具备安全条件的场所储存燃气的；
（三）气瓶仓库超量存放充气气瓶的；
（四）向未取得有关证件、检验标志的车辆充装车用燃气的；
（五）伪造、变造、出租、出借、抵押、转让燃气经营许可证的；
（六）未履行必要告知义务擅自停气，或者未经批准擅自停业或者歇业的；
（七）要求燃气用户购买其指定的产品或者接受其指定的服务的； 
（八）未对燃气用户燃气设施和用气情况定期进行安全检查的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01e3bef050d1_48 := inBand 1000000 10000000
theorem rule_01e3bef050d1_48 (fen : Nat) :
    check_01e3bef050d1_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01e3bef050d1_48 999999, check_01e3bef050d1_48 1000000, check_01e3bef050d1_48 10000000, check_01e3bef050d1_48 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第五十一条　违反本条例第二十七条第二款、第三款规定，燃气经营企业未按照有关标准规范的要求维护更新的，以及未按照规定的使用年限报废的，由住房城乡建设主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01e3bef050d1_51 := inBand 1000000 10000000
theorem rule_01e3bef050d1_51 (fen : Nat) :
    check_01e3bef050d1_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01e3bef050d1_51 999999, check_01e3bef050d1_51 1000000, check_01e3bef050d1_51 10000000, check_01e3bef050d1_51 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第五十四条　违反本条例第三十条、第三十五条第三款规定的，由区县住房城乡建设主管部门责令限期改正，恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_01e3bef050d1_54 := inBand 5000000 10000000
theorem rule_01e3bef050d1_54 (fen : Nat) :
    check_01e3bef050d1_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_01e3bef050d1_54 4999999, check_01e3bef050d1_54 5000000, check_01e3bef050d1_54 10000000, check_01e3bef050d1_54 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第五十五条　 违反本条例第三十一条第一款、第三十二条规定的，由区县住房城乡建设主管部门责令限期改正，处一万元以上十万元以下罚款。
违反本条例第三十一条第二款规定的，由区县住房城乡建设主管部门责令限期改正，恢复原状，可以处五千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01e3bef050d1_55 := inBand 1000000 10000000
theorem rule_01e3bef050d1_55 (fen : Nat) :
    check_01e3bef050d1_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01e3bef050d1_55 999999, check_01e3bef050d1_55 1000000, check_01e3bef050d1_55 10000000, check_01e3bef050d1_55 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第五十六条　违反本条例规定，在燃气设施保护范围内从事第三十四条第二款第一项活动的，依照有关城乡规划的法律、法规的规定进行处罚；从事第二项至第五项活动之一的，由区县住房城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_01e3bef050d1_56 := inBand 5000000 10000000
theorem rule_01e3bef050d1_56 (fen : Nat) :
    check_01e3bef050d1_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_01e3bef050d1_56 4999999, check_01e3bef050d1_56 5000000, check_01e3bef050d1_56 10000000, check_01e3bef050d1_56 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第五十七条　违反本条例第三十五条第二款规定，未制定燃气设施保护方案、采取相应安全保护措施的，由区县住房城乡建设主管部门责令改正，处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01e3bef050d1_57 := inBand 1000000 10000000
theorem rule_01e3bef050d1_57 (fen : Nat) :
    check_01e3bef050d1_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01e3bef050d1_57 999999, check_01e3bef050d1_57 1000000, check_01e3bef050d1_57 10000000, check_01e3bef050d1_57 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第五十八条　违反本条例第三十六条第二款规定的，未对停止运行、封存、报废的燃气管道采取必要的防护措施的，由住房城乡建设主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_01e3bef050d1_58 := inBand 1000000 5000000
theorem rule_01e3bef050d1_58 (fen : Nat) :
    check_01e3bef050d1_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_01e3bef050d1_58 999999, check_01e3bef050d1_58 1000000, check_01e3bef050d1_58 5000000, check_01e3bef050d1_58 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第十五条　建设单位应当在物业交付使用十五日前，与选聘的物业服务企业完成物业服务区域的承接查验，移交物业共用部位、共用设施设备、物业服务用房以及相关资料，并签订物业承接查验协议。对物业承接查验发现的问题、解决方法、双方权利义务、违约责任等事项，双方应当在物业承接查验协议中作出约定。对物业承接查验发现的问题，建设单位应当在三十日内予以整改。
物业服务企业不得承接未经查验的物业。
街道办事处、镇人民政府、区县城市管理部门应当对承接查验移交物业服务用房和资料进行现场监督。建设单位、物业服务企业可以聘请相关专业机构予以协助。
日数余量 · 「三十日内」
-/
def check_a19fcb1ab656_15 := remaining .day 30
theorem rule_a19fcb1ab656_15 (used : Nat) :
    (∃ r : Int, check_a19fcb1ab656_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a19fcb1ab656_15 .day 29, check_a19fcb1ab656_15 .day 30, check_a19fcb1ab656_15 .day 31, check_a19fcb1ab656_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第十七条　前期物业服务企业应当自办理物业交接手续之日起三十日内，在物业服务区域内显著位置公告下列事项：
（一）物业服务区域的四至范围以及附图；
（二）公共活动场所、公共绿地的面积和位置；
（三）车位、车库的数量和位置；
（四）地下室、底层架空层、天台的面积以及权属；
（五）物业服务用房以及按照规划建设的居民委员会、社区服务中心、政务管理、幼儿园、养老服务等用房和体育设施的面积、位置以及权属；
（六）共用设施设备名称以及权属；
（七）其他应当公告的事项。
日数余量 · 「自办理物业交接手续之日起三十日内」
-/
def check_a19fcb1ab656_17 := remaining .day 30
theorem rule_a19fcb1ab656_17 (used : Nat) :
    (∃ r : Int, check_a19fcb1ab656_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a19fcb1ab656_17 .day 29, check_a19fcb1ab656_17 .day 30, check_a19fcb1ab656_17 .day 31, check_a19fcb1ab656_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第二十三条　街道办事处、镇人民政府应当在收到报告或者申请之日起五个工作日内予以核实；符合条件的，应当在六十日内组建业主大会筹备组。
筹备组可以由建设单位、前期物业服务企业、业主和街道办事处、镇人民政府、社区党组织、居民委员会等代表组成，人数应当为七人以上单数，其中业主代表所占比例不得低于筹备组总人数的二分之一。筹备组组长由街道办事处、镇人民政府的代表担任。
筹备组中的业主代表可以由业主自荐或者居民委员会推荐产生，由街道办事处、镇人民政府确定。
筹备组应当自成立之日起十日内，将其成员名单和工作职责在物业服务区域内进行书面公告。
工作日数余量 · 「五个工作日内」
-/
def check_a19fcb1ab656_23 := remaining .workday 5
theorem rule_a19fcb1ab656_23 (used : Nat) :
    (∃ r : Int, check_a19fcb1ab656_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a19fcb1ab656_23 .workday 4, check_a19fcb1ab656_23 .workday 5, check_a19fcb1ab656_23 .workday 6, check_a19fcb1ab656_23 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第三十一条　业主委员会应当自选举产生之日起七日内召开首次会议，在业主委员会成员中推选主任、副主任和执行成员，并在推选完成之日起三日内，在物业服务区域内显著位置公示业主委员会主任、副主任、执行成员、其他成员和候补成员的名单。
业主委员会主任、副主任可以兼任执行成员。执行成员负责业主委员会的日常事务工作，经推荐可以依照法定程序进入居民委员会任职。
任期内业主委员会成员出现空缺的，由候补成员按照得票数依次递补剩余任期，具体递补办法由业主大会议事规则约定。
日数余量 · 「自选举产生之日起七日内」
-/
def check_a19fcb1ab656_31 := remaining .day 7
theorem rule_a19fcb1ab656_31 (used : Nat) :
    (∃ r : Int, check_a19fcb1ab656_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a19fcb1ab656_31 .day 6, check_a19fcb1ab656_31 .day 7, check_a19fcb1ab656_31 .day 8, check_a19fcb1ab656_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第三十五条　一个任期内，出现业主委员会成员经递补人数仍不足总数的三分之二等无法正常履行职责的情形，或者业主委员会拒不履行职责损害业主权益的，街道办事处、镇人民政府应当在九十日内组织召开业主大会临时会议，重新选举业主委员会。
日数余量 · 「九十日内」
-/
def check_a19fcb1ab656_35 := remaining .day 90
theorem rule_a19fcb1ab656_35 (used : Nat) :
    (∃ r : Int, check_a19fcb1ab656_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_a19fcb1ab656_35 .day 89, check_a19fcb1ab656_35 .day 90, check_a19fcb1ab656_35 .day 91, check_a19fcb1ab656_35 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第三十六条　业主委员会任期届满九十日前，应当召开业主大会会议进行换届选举；未按照规定进行新一届业主委员会选举的，业主委员会应当书面报告街道办事处、镇人民政府。街道办事处、镇人民政府应当在接到报告后三十日内组建换届小组，由换届小组组织召开业主大会会议，在换届小组成立之日起九十日内选举产生新一届业主委员会。
未按照规定进行新一届业主委员会选举的，街道办事处、镇人民政府可以应十名以上业主联名书面要求组建换届小组。
换届小组依照筹备组的人员构成组建。
业主委员会应当于换届完成之日起十日内将业主大会和业主委员会印章、档案资料以及属于全体业主的财物等移交给新一届业主委员会；未在规定时限内移交的，街道办事处、镇人民政府应当督促其移交。
日数余量 · 「三十日内」
-/
def check_a19fcb1ab656_36 := remaining .day 30
theorem rule_a19fcb1ab656_36 (used : Nat) :
    (∃ r : Int, check_a19fcb1ab656_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a19fcb1ab656_36 .day 29, check_a19fcb1ab656_36 .day 30, check_a19fcb1ab656_36 .day 31, check_a19fcb1ab656_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第三十七条　物业服务区域有下列情形之一的，可以成立物业管理委员会：
（一）不具备成立业主大会条件；
（二）具备成立业主大会条件但未成立，经街道办事处、镇人民政府组织、指导两次仍不能成立；
（三）未能选举产生业主委员会或者业主委员会出现任期届满、集体辞职等情形，需要重新选举，经街道办事处、镇人民政府组织、指导两次仍不能选举产生新的业主委员会。
任一情形 · 「物业服务区域有下列情形之一的，可以成立物业管理委员会：」
-/
def check_a19fcb1ab656_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a19fcb1ab656_37 (x1 x2 x3 : Bool) :
    check_a19fcb1ab656_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a19fcb1ab656_37, and_assoc]
example : (check_a19fcb1ab656_37 false false false, check_a19fcb1ab656_37 false false true, check_a19fcb1ab656_37 true false false) =
    (false, true, true) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第四十条　物业管理委员会自业主委员会选举产生之日起停止履行职责，并应当在十日内向业主委员会移交相关资料和财物，移交后自行解散。
日数余量 · 「十日内」
-/
def check_a19fcb1ab656_40 := remaining .day 10
theorem rule_a19fcb1ab656_40 (used : Nat) :
    (∃ r : Int, check_a19fcb1ab656_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a19fcb1ab656_40 .day 9, check_a19fcb1ab656_40 .day 10, check_a19fcb1ab656_40 .day 11, check_a19fcb1ab656_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第四十三条　业主委员会应当根据业主大会的决定，通过招标或者协议方式选聘物业服务人。采用招标方式选聘物业服务人的，由业主委员会组织招标，并代表业主与中标的物业服务人签订物业服务合同；采用协议方式选聘物业服务人的，业主委员会应当提供两家以上备选物业服务人，将其基本情况、拟签订物业服务合同的主要内容在物业服务区域内显著位置公示，由业主共同决定。
物业服务合同对业主具有法律约束力。物业服务合同签订后，业主有权进行查询。物业服务人公开作出的有利于业主的服务承诺，为物业服务合同的组成部分。
物业服务人应当自签订或者变更物业服务合同之日起十日内，向区县城市管理部门备案。
市城市管理部门应当会同有关部门、协会制定物业服务合同示范文本，并向社会公布。
日数余量 · 「自签订或者变更物业服务合同之日起十日内」
-/
def check_a19fcb1ab656_43 := remaining .day 10
theorem rule_a19fcb1ab656_43 (used : Nat) :
    (∃ r : Int, check_a19fcb1ab656_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a19fcb1ab656_43 .day 9, check_a19fcb1ab656_43 .day 10, check_a19fcb1ab656_43 .day 11, check_a19fcb1ab656_43 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第四十五条　物业服务企业应当指派项目负责人，负责物业服务项目的运营和管理。建立项目负责人到居民委员会报到制度，项目负责人应当在到岗之日起五日内到居民委员会报到，在居民委员会的监督、指导下参与基层治理工作。
日数余量 · 「五日内」
-/
def check_a19fcb1ab656_45 := remaining .day 5
theorem rule_a19fcb1ab656_45 (used : Nat) :
    (∃ r : Int, check_a19fcb1ab656_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a19fcb1ab656_45 .day 4, check_a19fcb1ab656_45 .day 5, check_a19fcb1ab656_45 .day 6, check_a19fcb1ab656_45 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第四十九条　物业服务合同终止的，物业服务人应当在约定期限内退出物业服务区域；未约定期限的，应当在合同终止之日起三十日内退出物业服务区域。
物业服务人退出物业服务区域前，应当将物业服务用房、相关设施，代收的有关费用、预收的物业服务费，以及本条例第四十七条规定的档案、资料等交还给业主委员会、物业管理委员会、决定自行管理的业主或者其指定的人，配合新物业服务人做好交接工作，并如实告知物业的使用和管理状况。
物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人应当继续处理物业服务事项，并可以请求业主支付该期间的物业服务费。
原物业服务人违反本条第二款规定的，不得请求业主支付物业服务合同终止后的物业服务费；造成业主损失的，应当赔偿损失。
日数余量 · 「三十日内」
-/
def check_a19fcb1ab656_49 := remaining .day 30
theorem rule_a19fcb1ab656_49 (used : Nat) :
    (∃ r : Int, check_a19fcb1ab656_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a19fcb1ab656_49 .day 29, check_a19fcb1ab656_49 .day 30, check_a19fcb1ab656_49 .day 31, check_a19fcb1ab656_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第六十五条　专项维修资金余额不足首期交纳额百分之三十的，业主应当及时续交。
专项维修资金续交方案和续交标准由业主共同决定。业主委员会、居民委员会负责组织续交。业主应当自收到续交通知之日起三十日内，将续交的专项维修资金存入专项维修资金专用账户。
业主逾期不续交专项维修资金的，业主委员会、居民委员会可以书面催告在合理期限内续交；合理期限届满仍不续交的，可以在物业服务区域显著位置公示。
日数余量 · 「自收到续交通知之日起三十日内」
-/
def check_a19fcb1ab656_65 := remaining .day 30
theorem rule_a19fcb1ab656_65 (used : Nat) :
    (∃ r : Int, check_a19fcb1ab656_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a19fcb1ab656_65 .day 29, check_a19fcb1ab656_65 .day 30, check_a19fcb1ab656_65 .day 31, check_a19fcb1ab656_65 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第八十条　物业服务人违反本条例规定，承接未经查验物业的，由区县城市管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a19fcb1ab656_80 := inBand 1000000 5000000
theorem rule_a19fcb1ab656_80 (fen : Nat) :
    check_a19fcb1ab656_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a19fcb1ab656_80 999999, check_a19fcb1ab656_80 1000000, check_a19fcb1ab656_80 5000000, check_a19fcb1ab656_80 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第八十一条　违反本条例规定，物业服务人未按照规定如实公示、公告相关信息的，由区县城市管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_a19fcb1ab656_81 := inBand 100000 500000
theorem rule_a19fcb1ab656_81 (fen : Nat) :
    check_a19fcb1ab656_81 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a19fcb1ab656_81 99999, check_a19fcb1ab656_81 100000, check_a19fcb1ab656_81 500000, check_a19fcb1ab656_81 500001) =
    (false, true, true, false) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第八十二条　违反本条例规定，物业服务人擅自撤出物业服务区域、停止服务的，由区县城市管理部门处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a19fcb1ab656_82 := inBand 1000000 5000000
theorem rule_a19fcb1ab656_82 (fen : Nat) :
    check_a19fcb1ab656_82 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a19fcb1ab656_82 999999, check_a19fcb1ab656_82 1000000, check_a19fcb1ab656_82 5000000, check_a19fcb1ab656_82 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第八十三条　违反本条例规定，物业服务合同终止后，物业服务人拒不退出物业服务区域或者拒不移交有关资金、资料的，由区县城市管理部门责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_a19fcb1ab656_83 := inBand 1000000 10000000
theorem rule_a19fcb1ab656_83 (fen : Nat) :
    check_a19fcb1ab656_83 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a19fcb1ab656_83 999999, check_a19fcb1ab656_83 1000000, check_a19fcb1ab656_83 10000000, check_a19fcb1ab656_83 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第八十四条　违反本条例第五十八条规定，物业服务人中断或者以限时限量等方式变相中断供水、供电、供热、供气、通信等损害业主合法权益行为的，由区县城市管理部门责令限期改正，并处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_a19fcb1ab656_84 := inBand 200000 1000000
theorem rule_a19fcb1ab656_84 (fen : Nat) :
    check_a19fcb1ab656_84 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_a19fcb1ab656_84 199999, check_a19fcb1ab656_84 200000, check_a19fcb1ab656_84 1000000, check_a19fcb1ab656_84 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第七条　集中式供水单位和二次供水单位应当依法取得营业执照、卫生许可证，方可从事生活饮用水生产、经营。
现制现售饮用水经营者应当依法取得营业执照，并于设备投入经营之日起三十日内到所在区县卫生健康主管部门备案。备案时，应当提供营业执照、涉水产品卫生许可批准文件证明材料和水质检测合格报告等材料。
日数余量 · 「三十日内」
-/
def check_7b057df54041_7 := remaining .day 30
theorem rule_7b057df54041_7 (used : Nat) :
    (∃ r : Int, check_7b057df54041_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7b057df54041_7 .day 29, check_7b057df54041_7 .day 30, check_7b057df54041_7 .day 31, check_7b057df54041_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第十四条　集中式供水单位、二次供水单位和现制现售饮用水经营者应当按照规定对水质进行检测；不具备水质检测条件的，应当委托有资质的检测机构进行水质检测。
水质检测完毕应当形成书面检测报告，并于报告出具之日起十日内报卫生健康主管部门。
日数余量 · 「十日内」
-/
def check_7b057df54041_14 := remaining .day 10
theorem rule_7b057df54041_14 (used : Nat) :
    (∃ r : Int, check_7b057df54041_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7b057df54041_14 .day 9, check_7b057df54041_14 .day 10, check_7b057df54041_14 .day 11, check_7b057df54041_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第三十条　违反本办法第八条第一款第二项规定，集中式供水单位未按照规定配备符合净水工艺的净化设施和消毒设施，或者净化、消毒设施未正常运转的，由卫生健康主管部门责令限期改正，可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_7b057df54041_30 := inBand 100000 1000000
theorem rule_7b057df54041_30 (fen : Nat) :
    check_7b057df54041_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7b057df54041_30 99999, check_7b057df54041_30 100000, check_7b057df54041_30 1000000, check_7b057df54041_30 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第三十一条　违反本办法第十条规定，现制现售饮用水经营者供应的饮用水水质不符合相关卫生标准、卫生规范的，由卫生健康主管部门责令限期改正，可以处五百元以上五千元以下的罚款；导致或者可能导致传染病传播、流行的，没收违法所得，可以并处五千元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_7b057df54041_31 := inBand 50000 500000
theorem rule_7b057df54041_31 (fen : Nat) :
    check_7b057df54041_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7b057df54041_31 49999, check_7b057df54041_31 50000, check_7b057df54041_31 500000, check_7b057df54041_31 500001) =
    (false, true, true, false) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第三十二条　违反本办法第十一条第一项规定，现制现售饮用水设备选址、设计、安装不符合城市市容和环境卫生的，由城市管理主管部门按照市容和环境卫生管理的有关规定予以处罚；现制现售饮用水经营者违反物业管理规定的，由住房城乡建设主管部门按照物业管理的有关规定予以处罚；违反第二项至第五项规定，现制现售饮用水设备安装不符合卫生要求的，由卫生健康主管部门给予警告，责令限期改正，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_7b057df54041_32 := inBand 50000 500000
theorem rule_7b057df54041_32 (fen : Nat) :
    check_7b057df54041_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7b057df54041_32 49999, check_7b057df54041_32 50000, check_7b057df54041_32 500000, check_7b057df54041_32 500001) =
    (false, true, true, false) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第三十四条　违反本办法第十三条第一款规定，现制现售饮用水经营者未及时公示或者公示虚假信息的，由卫生健康主管部门给予警告，责令限期改正；逾期不改正的，处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_7b057df54041_34 := inBand 50000 300000
theorem rule_7b057df54041_34 (fen : Nat) :
    check_7b057df54041_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_7b057df54041_34 49999, check_7b057df54041_34 50000, check_7b057df54041_34 300000, check_7b057df54041_34 300001) =
    (false, true, true, false) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第三十五条　违反本办法第十五条第二款规定，生产、销售未取得卫生许可批准文件的涉水产品的，由卫生健康主管部门责令限期改正，没收违法所得，可以并处违法所得三倍以下的罚款，但最高不超过三万元；或者处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_7b057df54041_35 := inBand 200000 1000000
theorem rule_7b057df54041_35 (fen : Nat) :
    check_7b057df54041_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7b057df54041_35 199999, check_7b057df54041_35 200000, check_7b057df54041_35 1000000, check_7b057df54041_35 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第三十八条　违反本办法规定，集中式供水单位和二次供水单位、现制现售饮用水经营者有下列情形之一的，由卫生健康主管部门责令限期改正，可以处一千元以上五千元以下的罚款；情节严重的，处五千元以上二万元以下的罚款：
（一）使用未取得卫生许可批准文件的涉水产品的；
（二）未按照规定对供水水质进行检测的；
（三）二次供水储水设施未按照规定清洗、消毒的；
（四）未按照规定更换水处理材料的。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_7b057df54041_38 := inBand 100000 500000
theorem rule_7b057df54041_38 (fen : Nat) :
    check_7b057df54041_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7b057df54041_38 99999, check_7b057df54041_38 100000, check_7b057df54041_38 500000, check_7b057df54041_38 500001) =
    (false, true, true, false) := by decide

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文
第四十一条　本办法自2020年4月1日起施行。
施行日 · 「本办法自2020年4月1日起施行。」
-/
def check_7b057df54041_41 := reached 20200401
theorem rule_7b057df54041_41 (d : Nat) (h : check_7b057df54041_41 d) (later : Nat) (le : d ≤ later) :
    check_7b057df54041_41 later := reached_later h le
example : ¬ check_7b057df54041_41 20200331 ∧ check_7b057df54041_41 20200401 := by
  unfold check_7b057df54041_41 reached
  decide

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文
第二十二条　 定点屠宰厂（场）违反本办法规定屠宰病死、毒死和死因不明生猪的，由畜牧兽医行政主管部门责令改正，没收病死、毒死、死因不明的生猪、生猪产品以及违法所得，并处货值金额一倍以上三倍以下的罚款，对生猪定点屠宰厂(场)主要负责人处一万元以上二万元以下的罚款；货值金额难以确定的，对生猪定点屠宰厂(场)并处二万元以上五万元以下的罚款；拒不改正的，责令停业整顿；造成严重后果的，由市人民政府取消其生猪定点屠宰资格。
发现一、二类疫情没有及时报告的，由畜牧兽医行政主管部门给予警告，并处二千元以上五千元以下的罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_6c90f1998add_22 := inBand 1000000 2000000
theorem rule_6c90f1998add_22 (fen : Nat) :
    check_6c90f1998add_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_6c90f1998add_22 999999, check_6c90f1998add_22 1000000, check_6c90f1998add_22 2000000, check_6c90f1998add_22 2000001) =
    (false, true, true, false) := by decide

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文
第二十四条　违反本办法规定，定点屠宰厂（场）出厂（场）未经肉品品质检验或者经肉品品质检验不合格的生猪产品的，由畜牧兽医行政主管部门责令停业整顿，没收生猪产品和违法所得，并处货值金额一倍以上三倍以下的罚款，对其主要负责人处一万元以上二万元以下的罚款;货值金额难以确定的，并处五万元以上十万元以下的罚款;造成严重后果的，由市人民政府取消其生猪定点屠宰厂(场)资格;构成犯罪的，依法追究刑事责任。
定点屠宰厂（场）对肉品品质检验不合格的生猪产品未按照国家规定处理的，由畜牧兽医行政主管部门责令限期改正，处二万元以上五万元以下的罚款;逾期不改正的，责令停业整顿，对其主要负责人处五千元以上一万元以下的罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_6c90f1998add_24 := inBand 1000000 2000000
theorem rule_6c90f1998add_24 (fen : Nat) :
    check_6c90f1998add_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_6c90f1998add_24 999999, check_6c90f1998add_24 1000000, check_6c90f1998add_24 2000000, check_6c90f1998add_24 2000001) =
    (false, true, true, false) := by decide

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文
第二十五条　违反本办法规定，定点屠宰厂（场）、其他单位或者个人对生猪、生猪产品注水或者注入其他物质的，由畜牧兽医行政主管部门没收注水或者注入其他物质的生猪、生猪产品、注水工具和设备以及违法所得，并处货值金额三倍以上五倍以下的罚款，对生猪定点屠宰厂(场)或者其他单位的主要负责人处一万元以上二万元以下的罚款;货值金额难以确定的，对生猪定点屠宰厂(场)或者其他单位并处五万元以上十万元以下的罚款，对个人并处一万元以上二万元以下的罚款;构成犯罪的，依法追究刑事责任。
生猪定点屠宰厂(场)对生猪、生猪产品注水或者注入其他物质的，除依照前款的规定处罚外，还应当由畜牧兽医行政主管部门责令停业整顿;造成严重后果，或者两次以上对生猪、生猪产品注水或者注入其他物质的，由市人民政府取消其生猪定点屠宰厂(场)资格。
市场销售的生猪产品是注水或者注入其他物质的，由食品药品监督管理部门依法给予处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_6c90f1998add_25 := inBand 5000000 10000000
theorem rule_6c90f1998add_25 (fen : Nat) :
    check_6c90f1998add_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6c90f1998add_25 4999999, check_6c90f1998add_25 5000000, check_6c90f1998add_25 10000000, check_6c90f1998add_25 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文
第十九条　违反本条例规定，在水库管理范围内擅自设置餐饮、经营摊点的，由县水行政主管部门责令改正；拒不改正的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_4acb9d271eeb_19 := inBand 50000 200000
theorem rule_4acb9d271eeb_19 (fen : Nat) :
    check_4acb9d271eeb_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_4acb9d271eeb_19 49999, check_4acb9d271eeb_19 50000, check_4acb9d271eeb_19 200000, check_4acb9d271eeb_19 200001) =
    (false, true, true, false) := by decide

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文
第二十条　违反本条例规定，在水库管理范围内有下列行为之一的，由县水行政主管部门责令停止违法行为，按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）非水库管理人员擅自操作大坝的泄洪闸门、输水闸门以及其他设施，破坏水库正常运行的，可以处一万元以上五万元以下的罚款；
（二）防汛期间，在坝体上擅自停放车辆的，可以处五十元以上一百元以下的罚款；
（三）从事游泳、垂钓等活动的，可以处一百元以上三百元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4acb9d271eeb_20 := inBand 1000000 5000000
theorem rule_4acb9d271eeb_20 (fen : Nat) :
    check_4acb9d271eeb_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4acb9d271eeb_20 999999, check_4acb9d271eeb_20 1000000, check_4acb9d271eeb_20 5000000, check_4acb9d271eeb_20 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第十三条　电梯安装、改造、修理，经监督检验合格的，施工单位应当自检验合格之日起三十日内将电梯钥匙、技术资料、监督检验报告等移交电梯所有权人或者其委托的使用管理单位，并办理书面交接手续。
电梯交付使用前，电梯施工单位应当采取措施防止他人使用。
日数余量 · 「自检验合格之日起三十日内」
-/
def check_67190466cbb5_13 := remaining .day 30
theorem rule_67190466cbb5_13 (used : Nat) :
    (∃ r : Int, check_67190466cbb5_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_67190466cbb5_13 .day 29, check_67190466cbb5_13 .day 30, check_67190466cbb5_13 .day 31, check_67190466cbb5_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
