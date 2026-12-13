import LocalLaw.Activities
import LocalLaw.Benchmarks
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.Directions
import LocalLaw.Discretion
import LocalLaw.DistrictRemit
import LocalLaw.Guidance
import LocalLaw.JointTasks
import LocalLaw.Linked
import LocalLaw.LocalRegimes
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.PolicyScope
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第一条（节选）　为了加强节约用水管理，科学合理利用和保护水资源，促进经济社会可持续发展，根据《中华人民共和国水法》《江苏省节约用水条例》《江苏省水资源管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_64db47ee40d4_1 : Rule :=
  ⟨"加强节约用水管理", "科学合理利用和保护水资源", ["促进经济社会可持续发展"], (some "根据《中华人民共和国水法》《江苏省节约用水条例》《江苏省水资源管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_64db47ee40d4_1 (e : Evidence) :
    review check_64db47ee40d4_1 e = .allSupported ↔ aligned check_64db47ee40d4_1 e :=
  allSupported_iff check_64db47ee40d4_1 e
example : tests check_64db47ee40d4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文
第二条　本市行政区域内的节约用水及其监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内的节约用水及其监督管理等活动，适用本条例。」
-/
def domain_64db47ee40d4_2 : Domain := ⟨"江苏省", "镇江市", "的节约用水及其监督管理等活动", false⟩
def check_64db47ee40d4_2 := route domain_64db47ee40d4_2
theorem rule_64db47ee40d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64db47ee40d4_2 p c fact other = .included ↔ territory domain_64db47ee40d4_2 p c ∧
    fact domain_64db47ee40d4_2.subject = .yes ∧ (domain_64db47ee40d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64db47ee40d4_2 p c fact other
example : check_64db47ee40d4_2 "江苏省" "镇江市" (fun _ => .yes) .no = .included := by decide
example : check_64db47ee40d4_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64db47ee40d4_2 "江苏省" "镇江市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第三条（节选）　市、县级市（区）人民政府应当将节约用水工作纳入本级国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_64db47ee40d4_3 : Rule := ⟨.includeIn "本级国民经济和社会发展规划以及年度计划", "市、县级市（区）人民政府", "节约用水工作"⟩
theorem rule_64db47ee40d4_3 (e : Evidence) :
    review check_64db47ee40d4_3 e = .missing ↔ gap check_64db47ee40d4_3 e :=
  gap_iff check_64db47ee40d4_3 e
example : tests check_64db47ee40d4_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第四条（节选）　市水行政主管部门负责全市节约用水工作，
分工和明示地域核对
-/
def check_64db47ee40d4_4 : Rule :=
  ⟨"市水行政主管部门", "", .responsible, (some "全市"), "节约用水工作"⟩
theorem rule_64db47ee40d4_4 (e : Evidence) :
    review check_64db47ee40d4_4 e = .matched ↔ confirmed check_64db47ee40d4_4 e :=
  matched_iff check_64db47ee40d4_4 e
example : tests check_64db47ee40d4_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第五条（节选）　市、县级市（区）人民政府应当开展基本水情和节约用水的宣传教育，
开展活动
-/
def check_64db47ee40d4_5 : Rule := ⟨"市、县级市（区）人民政府", .conduct, "基本水情和节约用水的宣传教育"⟩
theorem rule_64db47ee40d4_5 (e : Evidence) :
    review check_64db47ee40d4_5 e = .missing ↔ gap check_64db47ee40d4_5 e :=
  gap_iff check_64db47ee40d4_5 e
example : tests check_64db47ee40d4_5 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第六条（节选）　市、县级市（区）人民政府应当依据用水总量和强度控制指标，制定本行政区域年度用水计划。
遵照依据核对
-/
def check_64db47ee40d4_6 : Rule := ⟨"市、县级市（区）人民政府", .source, "依据", "用水总量和强度控制指标", "制定本行政区域年度用水计划"⟩
theorem rule_64db47ee40d4_6 (e : Evidence) :
    review check_64db47ee40d4_6 e = .met ↔ fulfilled check_64db47ee40d4_6 e :=
  met_iff check_64db47ee40d4_6 e
example : tests check_64db47ee40d4_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第三十条（节选）　水行政主管部门应当按照国家和省有关规定，对在节约用水工作中做出显著成绩的单位和个人给予表彰、奖励。
遵照依据核对
-/
def check_64db47ee40d4_30 : Rule := ⟨"水行政主管部门", .source, "按照", "国家和省有关规定", "对在节约用水工作中做出显著成绩的单位和个人给予表彰、奖励"⟩
theorem rule_64db47ee40d4_30 (e : Evidence) :
    review check_64db47ee40d4_30 e = .met ↔ fulfilled check_64db47ee40d4_30 e :=
  met_iff check_64db47ee40d4_30 e
example : tests check_64db47ee40d4_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第七条（节选）　编制工业园区、经济技术开发区、高新技术开发区等规划，以及涉及取用水的相关产业发展规划时，应当进行水资源论证，并开展节约用水评价。
并列行为核对
-/
def check_64db47ee40d4_7 : Rule := ⟨"编制工业园区、经济技术开发区、高新技术开发区等规划，以及涉及取用水的相关产业发展规划时，", "进行水资源论证", .none, "开展节约用水评价"⟩
theorem rule_64db47ee40d4_7 (e : Evidence) :
    review check_64db47ee40d4_7 e = .met ↔ fulfilled check_64db47ee40d4_7 e :=
  met_iff check_64db47ee40d4_7 e
example : tests check_64db47ee40d4_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第十三条（节选）　计划用水户年实际用水量超过年计划用水量百分之三十以上的，水行政主管部门应当责令其开展水平衡测试，制定整改方案并予以实施。
并列行为核对
-/
def check_64db47ee40d4_13 : Rule := ⟨"计划用水户年实际用水量超过年计划用水量百分之三十以上的，水行政主管部门", "责令其开展水平衡测试，制定整改方案", .none, "予以实施"⟩
theorem rule_64db47ee40d4_13 (e : Evidence) :
    review check_64db47ee40d4_13 e = .met ↔ fulfilled check_64db47ee40d4_13 e :=
  met_iff check_64db47ee40d4_13 e
example : tests check_64db47ee40d4_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第八条（节选）　市水行政主管部门应当会同市市场监督管理、住房和城乡建设等主管部门，依据节约用水规划和经济社会发展实际需要，依法制订本市行业用水定额，向社会公布，并依法报省有关部门备案。
应为事项正反记录核对
-/
def check_64db47ee40d4_8 : Rule :=
  ⟨"市水行政主管部门", .duty, "会同市市场监督管理、住房和城乡建设等主管部门，依据节约用水规划和经济社会发展实际需要，依法制订本市行业用水定额，向社会公布，并依法报省有关部门备案"⟩
theorem rule_64db47ee40d4_8 (e : Evidence) :
    (review check_64db47ee40d4_8 e = present check_64db47ee40d4_8.mode ↔ eligible check_64db47ee40d4_8 e ∧
      e.confirms check_64db47ee40d4_8.conduct = .yes ∧ e.refutes check_64db47ee40d4_8.conduct = .no) ∧
    (review check_64db47ee40d4_8 e = absent check_64db47ee40d4_8.mode ↔ eligible check_64db47ee40d4_8 e ∧
      e.confirms check_64db47ee40d4_8.conduct = .no ∧ e.refutes check_64db47ee40d4_8.conduct = .yes) ∧
    (review check_64db47ee40d4_8 e = .conflict ↔ eligible check_64db47ee40d4_8 e ∧
      e.confirms check_64db47ee40d4_8.conduct = .yes ∧ e.refutes check_64db47ee40d4_8.conduct = .yes) :=
  outcomes check_64db47ee40d4_8 e
example : tests check_64db47ee40d4_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第九条（节选）　节约用水实行居民用水户和非居民用水户分类管理。
制度运行与推行核对
-/
def check_64db47ee40d4_9 : Rule :=
  ⟨"节约用水", .stated, "", .operate, none, "居民用水户和非居民用水户分类管理"⟩
theorem rule_64db47ee40d4_9 (e : Evidence) :
    review check_64db47ee40d4_9 e = .matched ↔ confirmed check_64db47ee40d4_9 e :=
  matched_iff check_64db47ee40d4_9 e
example : tests check_64db47ee40d4_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第十条（节选）　水行政主管部门会同住房和城乡建设主管部门，对自备水源取水和使用公共供水水量较大的单位实行计划用水管理，定期公布计划用水户名录，并实行动态管理。
明示公共机构与工作事项核对
-/
def check_64db47ee40d4_10 : Rule :=
  ⟨"水行政主管部门", "会同住房和城乡建设主管部门，对自备水源取水和使用公共供水水量较大的单位实行计划用水管理，定期公布计划用水户名录，并实行动态管理", .responsible⟩
theorem rule_64db47ee40d4_10 (e : Evidence) :
    review check_64db47ee40d4_10 e = finding check_64db47ee40d4_10.role true ↔ e.sameCase = true ∧
    e.identity check_64db47ee40d4_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64db47ee40d4_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64db47ee40d4_10.office check_64db47ee40d4_10.remit = .yes :=
  seen_iff check_64db47ee40d4_10 e
example : tests check_64db47ee40d4_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第十一条（节选）　建设项目因工程施工需要临时使用公共供水的，建设单位应当向住房和城乡建设主管部门提出基建用水计划申请，住房和城乡建设主管部门参照相关用水定额下达临时用水计划并进行管理。
分句条件义务
-/
def check_64db47ee40d4_11 : Branch := ⟨.d, "建设项目因工程施工需要临时使用公共供水的", "建设单位", "向住房和城乡建设主管部门提出基建用水计划申请，住房和城乡建设主管部门参照相关用水定额下达临时用水计划并进行管理", ""⟩
theorem rule_64db47ee40d4_11 (e) :
    evaluate check_64db47ee40d4_11 e = .opposed ↔ Violated check_64db47ee40d4_11 e :=
  conflict_iff _ _
example : tests check_64db47ee40d4_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第二十条（节选）　达不到国家或者行业标准的，应当限期整改。
分句条件义务
-/
def check_64db47ee40d4_20 : Branch := ⟨.d, "达不到国家或者行业标准的", "", "限期整改", ""⟩
theorem rule_64db47ee40d4_20 (e) :
    evaluate check_64db47ee40d4_20 e = .opposed ↔ Violated check_64db47ee40d4_20 e :=
  conflict_iff _ _
example : tests check_64db47ee40d4_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文
第十二条　计划用水户因建设、生产、经营规模发生变化等原因需要调整用水计划的，应当向原计划下达部门提出申请，原计划下达部门应当自收到申请之日起十个工作日内予以核定并书面答复申请人。
计划用水户变更用水性质的，应当提前三十日内到原计划下达部门办理变更手续；计划用水户变更名称的，应当自变更之日起三十日内到原计划下达部门办理变更手续。
工作日数余量 · 「自收到申请之日起十个工作日内」
-/
def check_64db47ee40d4_12 := remaining .workday 10
theorem rule_64db47ee40d4_12 (used : Nat) :
    (∃ r : Int, check_64db47ee40d4_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_64db47ee40d4_12 .workday 9, check_64db47ee40d4_12 .workday 10, check_64db47ee40d4_12 .workday 11, check_64db47ee40d4_12 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文
第十五条　水行政主管部门应当会同统计、住房和城乡建设等主管部门，建立节约用水统计调查制度，开展用水统计工作。
公共供水企业应当在每个抄表周期结束后十个工作日内向住房和城乡建设主管部门、节约用水管理机构报送用水户的实际用水量。
计划用水户应当建立健全用水原始记录档案和台账，按照规定做好用水统计工作，每季度向节约用水管理机构报送用水统计资料。
工作日数余量 · 「十个工作日内」
-/
def check_64db47ee40d4_15 := remaining .workday 10
theorem rule_64db47ee40d4_15 (used : Nat) :
    (∃ r : Int, check_64db47ee40d4_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_64db47ee40d4_15 .workday 9, check_64db47ee40d4_15 .workday 10, check_64db47ee40d4_15 .workday 11, check_64db47ee40d4_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第十六条（节选）　公共供水企业、计划用水户有两个以上不同水源或者两类以上不同用途用水的，应当分别、分类计量。
条件义务
-/
def check_64db47ee40d4_16 : Clause := .duty "公共供水企业、计划用水户有两个以上不同水源或者两类以上不同用途用水的" "" "分别、分类计量"
theorem rule_64db47ee40d4_16 (f : Key → Fact) :
    evaluate check_64db47ee40d4_16 f = .opposed ↔ Opposed check_64db47ee40d4_16 f :=
  opposed_iff _ _
example : probes check_64db47ee40d4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第十七条（节选）　水行政主管部门应当建立健全节约用水信息公开制度，
建立与健全事项
-/
def check_64db47ee40d4_17 : Rule := ⟨.both, "水行政主管部门", "节约用水信息公开制度"⟩
theorem rule_64db47ee40d4_17 (e : Evidence) :
    review check_64db47ee40d4_17 e = .missing ↔ gap check_64db47ee40d4_17 e :=
  gap_iff check_64db47ee40d4_17 e
example : tests check_64db47ee40d4_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第十八条（节选）　建设项目节约用水设施未建成或者未达到国家规定要求的，不得投入使用。
条件禁止
-/
def check_64db47ee40d4_18 : Clause := .ban "建设项目节约用水设施未建成或者未达到国家规定要求的" "" "投入使用"
theorem rule_64db47ee40d4_18 (f : Key → Fact) :
    evaluate check_64db47ee40d4_18 f = .opposed ↔ Opposed check_64db47ee40d4_18 f :=
  opposed_iff _ _
example : probes check_64db47ee40d4_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第十九条（节选）　超过国家标准的供水管网漏损水量不得纳入供水成本。
直接禁止行为
-/
def check_64db47ee40d4_19 : Rule := ⟨.direct, "超过国家标准的供水管网漏损水量", "", "纳入供水成本"⟩
theorem rule_64db47ee40d4_19 (e : Evidence) :
    review check_64db47ee40d4_19 e = .conflict ↔ conflictFacts check_64db47ee40d4_19 e :=
  conflict_iff check_64db47ee40d4_19 e
example : tests check_64db47ee40d4_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第二十二条（节选）　禁止非法侵占、毁损农业节水灌溉设施。
直接禁止行为
-/
def check_64db47ee40d4_22 : Rule := ⟨.direct, "", "", "非法侵占、毁损农业节水灌溉设施"⟩
theorem rule_64db47ee40d4_22 (e : Evidence) :
    review check_64db47ee40d4_22 e = .conflict ↔ conflictFacts check_64db47ee40d4_22 e :=
  conflict_iff check_64db47ee40d4_22 e
example : tests check_64db47ee40d4_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第二十一条（节选）　市、县级市（区）人民政府应当按照农业水价综合改革要求，建立完善农业水价形成、工程建设和管护、精准补贴和节约用水奖励、终端用水管理等机制，
依明示要求办理
-/
def check_64db47ee40d4_21 : Rule := ⟨"市、县级市（区）人民政府", .instruction, "按照农业水价综合改革要求", "建立完善农业水价形成、工程建设和管护、精准补贴和节约用水奖励、终端用水管理等机制"⟩
theorem rule_64db47ee40d4_21 (e : Evidence) :
    review check_64db47ee40d4_21 e = .missing ↔ gap check_64db47ee40d4_21 e :=
  gap_iff check_64db47ee40d4_21 e
example : tests check_64db47ee40d4_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第二十三条（节选）　鼓励有条件的地区和单位建设集雨工程，科学开发利用雨水，减少常规水使用量。
政策表述与资格
-/
def check_64db47ee40d4_23 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区和单位建设集雨工程，科学开发利用雨水，减少常规水使用量"⟩
theorem rule_64db47ee40d4_23 (e : Evidence) (cs : List Claim) :
    review check_64db47ee40d4_23 e cs = .matchesText ↔ applies check_64db47ee40d4_23 e cs :=
  matches_iff check_64db47ee40d4_23 e cs
example : tests check_64db47ee40d4_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第二十四条（节选）　再生水经营单位应当建立健全再生水管理制度和工作规程，提供符合标准的再生水。
并列两项任务
-/
def check_64db47ee40d4_24 : Rule := ⟨"再生水经营单位", "建立健全再生水管理制度和工作规程", "提供符合标准的再生水", []⟩
theorem rule_64db47ee40d4_24 (x : Record) :
    review check_64db47ee40d4_24 x = .missing ↔ gap check_64db47ee40d4_24 x :=
  missing_iff check_64db47ee40d4_24 x
example : tests check_64db47ee40d4_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第二十五条（节选）　城市公共供水管网、地表水能够满足用水需求的区域，不得新增开采地下水，原有的自备水井应当依法限期关闭。
分句前提与独立禁止事项核查
-/
def check_64db47ee40d4_25 : Rule :=
  ⟨"城市公共供水管网、地表水能够满足用水需求的区域，", "本分句依上下文确定的适用主体", "", "新增开采地下水", .ban⟩
theorem rule_64db47ee40d4_25 (e : Evidence) :
    review check_64db47ee40d4_25 e = outcome check_64db47ee40d4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_64db47ee40d4_25.context = .yes ∧ e.party check_64db47ee40d4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64db47ee40d4_25.action = .yes ∧ qualification check_64db47ee40d4_25 e = .yes :=
  review_iff check_64db47ee40d4_25 e
example : tests check_64db47ee40d4_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第二十六条（节选）　鼓励社会资金、民间资本投入节约用水产业。
鼓励事项
-/
def check_64db47ee40d4_26 : Rule := ⟨.encourage, "", none, "社会资金、民间资本投入节约用水产业"⟩
theorem rule_64db47ee40d4_26 (e : Evidence) (c : Claim) :
    review check_64db47ee40d4_26 e c = .matchesText ↔ applies check_64db47ee40d4_26 e c :=
  matches_iff check_64db47ee40d4_26 e c
example : tests check_64db47ee40d4_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第二十七条（节选）　单位和个人节约的水量可以按照国家有关规定进行水权交易。
可选办理方式
-/
def check_64db47ee40d4_27 : Rule := ⟨"单位和个人节约的水量", none, some "按照国家有关规定", .method, "进行", "水权交易"⟩
theorem rule_64db47ee40d4_27 (e : Evidence) (c : Claim) :
    review check_64db47ee40d4_27 e c = .supported ↔ supported check_64db47ee40d4_27 e c :=
  supported_iff check_64db47ee40d4_27 e c
example : tests check_64db47ee40d4_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第二十八条（节选）　被监督检查的单位应当予以配合，不得拒绝或者妨碍监督检查人员依法执行公务。
义务与禁止
-/
def check_64db47ee40d4_28 : Branch := ⟨.db, "", "被监督检查的单位", "予以配合", "拒绝或者妨碍监督检查人员依法执行公务"⟩
theorem rule_64db47ee40d4_28 (e) :
    evaluate check_64db47ee40d4_28 e = .opposed ↔ Violated check_64db47ee40d4_28 e :=
  conflict_iff _ _
example : tests check_64db47ee40d4_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第二十九条（节选）　市、县级市（区）人民政府应当建立节约用水目标责任制和考核评价制度。
建立或设立事项
-/
def check_64db47ee40d4_29 : Rule := ⟨.establish, "市、县级市（区）人民政府", "节约用水目标责任制和考核评价制度"⟩
theorem rule_64db47ee40d4_29 (e : Evidence) :
    review check_64db47ee40d4_29 e = .missing ↔ gap check_64db47ee40d4_29 e :=
  gap_iff check_64db47ee40d4_29 e
example : tests check_64db47ee40d4_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文
第三十一条　违反本条例第十八条第三款规定，建设项目节约用水设施未建成或者未达到国家规定的要求，投入使用的，或者擅自拆除、停止使用节约用水设施、设备的，由住房和城乡建设主管部门责令限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_64db47ee40d4_31 := inBand 5000000 10000000
theorem rule_64db47ee40d4_31 (fen : Nat) :
    check_64db47ee40d4_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_64db47ee40d4_31 4999999, check_64db47ee40d4_31 5000000, check_64db47ee40d4_31 10000000, check_64db47ee40d4_31 10000001) =
    (false, true, true, false) := by decide

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文
第三十二条　违反本条例第二十二条第四款规定，非法侵占、毁损农业节水灌溉设施的，由水行政主管部门责令停止违法行为、赔偿损失、采取补救措施，可以处一万元以下罚款；情节严重、造成重大损失的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_64db47ee40d4_32 := inBand 1000000 10000000
theorem rule_64db47ee40d4_32 (fen : Nat) :
    check_64db47ee40d4_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_64db47ee40d4_32 999999, check_64db47ee40d4_32 1000000, check_64db47ee40d4_32 10000000, check_64db47ee40d4_32 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64db47ee40d4_33 : Rule := ⟨"64db47ee40d4_33", .criminal, "构成犯罪的"⟩
theorem rule_64db47ee40d4_33 (x : Evidence) :
    review check_64db47ee40d4_33 x = .criminal ↔ supported check_64db47ee40d4_33 x :=
  supported_iff check_64db47ee40d4_33 x
example : tests check_64db47ee40d4_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《镇江市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f19e63620754
原文节选
第三十四条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64db47ee40d4_34 := reached 20221001
theorem rule_64db47ee40d4_34 (d : Nat) (h : check_64db47ee40d4_34 d) (later : Nat) (le : d ≤ later) :
    check_64db47ee40d4_34 later := reached_later h le
example : ¬ check_64db47ee40d4_34 20220930 ∧ check_64db47ee40d4_34 20221001 := by
  unfold check_64db47ee40d4_34 reached
  decide

end LocalLaw.Supplement
