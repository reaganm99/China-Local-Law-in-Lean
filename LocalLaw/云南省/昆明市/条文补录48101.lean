import LocalLaw.ActionRecords
import LocalLaw.Activities
import LocalLaw.AssignedOffices
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Criteria
import LocalLaw.Directions
import LocalLaw.DutyEvidence
import LocalLaw.Guidance
import LocalLaw.GuidingPrinciples
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.Linked
import LocalLaw.LinkedActs
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.Procedure
import LocalLaw.QualifiedEvents
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.SeparateClauses
import LocalLaw.Standards
import LocalLaw.StatedAims
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第一条（节选）　为了保证学校食品安全，保障学生和教职工身体健康和生命安全，根据《中华人民共和国食品安全法》、《中华人民共和国教育法》和《中华人民共和国食品安全法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cf1484043c9_1 : Rule :=
  ⟨"保证学校食品安全", "保障学生和教职工身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》、《中华人民共和国教育法》和《中华人民共和国食品安全法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7cf1484043c9_1 (e : Evidence) :
    review check_7cf1484043c9_1 e = .allSupported ↔ aligned check_7cf1484043c9_1 e :=
  allSupported_iff check_7cf1484043c9_1 e
example : tests check_7cf1484043c9_1 =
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

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文
第二条　本市行政区域内的幼儿园、中小学校、中等职业学校、特殊教育学校、专门学校（以下统称学校）的食品安全管理工作，适用本条例。
地域和事项 · 「本市行政区域内的幼儿园、中小学校、中等职业学校、特殊教育学校、专门学校（以下统称学校）的食品安全管理工作，适用本条例。」
-/
def domain_7cf1484043c9_2 : Domain := ⟨"云南省", "昆明市", "的幼儿园、中小学校、中等职业学校、特殊教育学校、专门学校（以下统称学校）的食品安全管理工作", false⟩
def check_7cf1484043c9_2 := route domain_7cf1484043c9_2
theorem rule_7cf1484043c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7cf1484043c9_2 p c fact other = .included ↔ territory domain_7cf1484043c9_2 p c ∧
    fact domain_7cf1484043c9_2.subject = .yes ∧ (domain_7cf1484043c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7cf1484043c9_2 p c fact other
example : check_7cf1484043c9_2 "云南省" "昆明市" (fun _ => .yes) .no = .included := by decide
example : check_7cf1484043c9_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7cf1484043c9_2 "云南省" "昆明市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第三条（节选）　学校食品安全管理遵循预防为主、风险管理、全程控制、社会共治的原则。
多项原则分项复核
-/
def check_7cf1484043c9_3 : Rule :=
  ⟨"学校食品安全管理", "遵循", "预防为主", "风险管理", ["全程控制", "社会共治"]⟩
theorem rule_7cf1484043c9_3 (e : Evidence) :
    review check_7cf1484043c9_3 e = .met ↔ confirmed check_7cf1484043c9_3 e :=
  met_iff check_7cf1484043c9_3 e
example : tests check_7cf1484043c9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第四条（节选）　市、县（市、区）人民政府对本行政区域内的学校食品安全监督管理和突发事件应对工作负责，建立健全学校食品安全全程监督管理工作机制和部门协调联动机制，解决学校食品安全管理工作中的重大问题，将学校食品安全工作经费列入本级财政预算。
明示公共机构与工作事项核对
-/
def check_7cf1484043c9_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "对本行政区域内的学校食品安全监督管理和突发事件应对工作负责，建立健全学校食品安全全程监督管理工作机制和部门协调联动机制，解决学校食品安全管理工作中的重大问题，将学校食品安全工作经费列入本级财政预算", .responsible⟩
theorem rule_7cf1484043c9_4 (e : Evidence) :
    review check_7cf1484043c9_4 e = finding check_7cf1484043c9_4.role true ↔ e.sameCase = true ∧
    e.identity check_7cf1484043c9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7cf1484043c9_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7cf1484043c9_4.office check_7cf1484043c9_4.remit = .yes :=
  seen_iff check_7cf1484043c9_4 e
example : tests check_7cf1484043c9_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第五条（节选）　教育行政部门负责督促和指导学校建立健全食品安全监督管理制度、落实食品安全主体责任，加强食品安全教育和日常管理，组织开展食品安全教育培训，加强学校食品安全管理人员队伍建设。
明示公共机构与工作事项核对
-/
def check_7cf1484043c9_5 : Rule :=
  ⟨"教育行政部门", "负责督促和指导学校建立健全食品安全监督管理制度、落实食品安全主体责任，加强食品安全教育和日常管理，组织开展食品安全教育培训，加强学校食品安全管理人员队伍建设", .responsible⟩
theorem rule_7cf1484043c9_5 (e : Evidence) :
    review check_7cf1484043c9_5 e = finding check_7cf1484043c9_5.role true ↔ e.sameCase = true ∧
    e.identity check_7cf1484043c9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7cf1484043c9_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7cf1484043c9_5.office check_7cf1484043c9_5.remit = .yes :=
  seen_iff check_7cf1484043c9_5 e
example : tests check_7cf1484043c9_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第六条（节选）　教育行政部门和学校应当建立健全学校食品安全信息公布机制，
建立与健全事项
-/
def check_7cf1484043c9_6 : Rule := ⟨.both, "教育行政部门和学校", "学校食品安全信息公布机制"⟩
theorem rule_7cf1484043c9_6 (e : Evidence) :
    review check_7cf1484043c9_6 e = .missing ↔ gap check_7cf1484043c9_6 e :=
  gap_iff check_7cf1484043c9_6 e
example : tests check_7cf1484043c9_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第十三条（节选）　学校应当建立健全学校食堂病媒生物防制管理制度。
建立与健全事项
-/
def check_7cf1484043c9_13 : Rule := ⟨.both, "学校", "学校食堂病媒生物防制管理制度"⟩
theorem rule_7cf1484043c9_13 (e : Evidence) :
    review check_7cf1484043c9_13 e = .missing ↔ gap check_7cf1484043c9_13 e :=
  gap_iff check_7cf1484043c9_13 e
example : tests check_7cf1484043c9_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第十八条（节选）　学校食堂应当建立健全食材验收、出入库管理制度，
建立与健全事项
-/
def check_7cf1484043c9_18 : Rule := ⟨.both, "学校食堂", "食材验收、出入库管理制度"⟩
theorem rule_7cf1484043c9_18 (e : Evidence) :
    review check_7cf1484043c9_18 e = .missing ↔ gap check_7cf1484043c9_18 e :=
  gap_iff check_7cf1484043c9_18 e
example : tests check_7cf1484043c9_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第七条（节选）　学校应当落实食品安全主体责任，
同一记录办理事项核对
-/
def check_7cf1484043c9_7 : Rule :=
  ⟨"学校应当", false, .actImplement, "食品安全主体责任"⟩
theorem rule_7cf1484043c9_7 (e : Evidence) :
    review check_7cf1484043c9_7 e = .matched ↔ backed check_7cf1484043c9_7 e :=
  matched_iff check_7cf1484043c9_7 e
example : tests check_7cf1484043c9_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第十九条（节选）　学校食堂应当设置相应的食材贮存场所以及配备贮存设施，
同一记录办理事项核对
-/
def check_7cf1484043c9_19 : Rule :=
  ⟨"学校食堂应当", false, .actSetUp, "相应的食材贮存场所以及配备贮存设施"⟩
theorem rule_7cf1484043c9_19 (e : Evidence) :
    review check_7cf1484043c9_19 e = .matched ↔ backed check_7cf1484043c9_19 e :=
  matched_iff check_7cf1484043c9_19 e
example : tests check_7cf1484043c9_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第八条（节选）　学校应当将食品安全作为学校安全工作的重要内容，建立健全并落实有关食品安全管理制度，
并列行为核对
-/
def check_7cf1484043c9_8 : Rule := ⟨"学校", "将食品安全作为学校安全工作的重要内容，建立健全", .none, "落实有关食品安全管理制度"⟩
theorem rule_7cf1484043c9_8 (e : Evidence) :
    review check_7cf1484043c9_8 e = .met ↔ fulfilled check_7cf1484043c9_8 e :=
  met_iff check_7cf1484043c9_8 e
example : tests check_7cf1484043c9_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第十六条（节选）　学校食堂应当依法取得食品经营许可，严格按照食品经营许可证载明的经营项目合法经营，并在显著位置公示食品经营许可证。
并列行为核对
-/
def check_7cf1484043c9_16 : Rule := ⟨"学校食堂", "依法取得食品经营许可，严格按照食品经营许可证载明的经营项目合法经营", .none, "在显著位置公示食品经营许可证"⟩
theorem rule_7cf1484043c9_16 (e : Evidence) :
    review check_7cf1484043c9_16 e = .met ↔ fulfilled check_7cf1484043c9_16 e :=
  met_iff check_7cf1484043c9_16 e
example : tests check_7cf1484043c9_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第九条（节选）　实行集中用餐的学校应当建立集中用餐陪餐制度，
建立或设立事项
-/
def check_7cf1484043c9_9 : Rule := ⟨.establish, "实行集中用餐的学校", "集中用餐陪餐制度"⟩
theorem rule_7cf1484043c9_9 (e : Evidence) :
    review check_7cf1484043c9_9 e = .missing ↔ gap check_7cf1484043c9_9 e :=
  gap_iff check_7cf1484043c9_9 e
example : tests check_7cf1484043c9_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第十条（节选）　学校对陪餐中发现的食品安全问题以及风险隐患应当及时核查和整改，
及时办理
-/
def check_7cf1484043c9_10 : Rule := ⟨.time, "学校对陪餐中发现的食品安全问题以及风险隐患", "及时", "核查和整改"⟩
theorem rule_7cf1484043c9_10 (e : Evidence) :
    review check_7cf1484043c9_10 e = .complete ↔ fulfilled check_7cf1484043c9_10 e :=
  complete_iff check_7cf1484043c9_10 e
example : tests check_7cf1484043c9_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第二十条（节选）　烹饪后的食品应当及时盛放在清洁的容器中，
及时办理
-/
def check_7cf1484043c9_20 : Rule := ⟨.time, "烹饪后的食品", "及时", "盛放在清洁的容器中"⟩
theorem rule_7cf1484043c9_20 (e : Evidence) :
    review check_7cf1484043c9_20 e = .complete ↔ fulfilled check_7cf1484043c9_20 e :=
  complete_iff check_7cf1484043c9_20 e
example : tests check_7cf1484043c9_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第十一条（节选）　学校应当成立校园膳食监督家长委员会，保障家长参与招标采购、陪餐用餐、质量评价、安全检查、收支公开等重大事项监督。
条款中的公民权益与法定事项
-/
-- 仅译学校应保障家长参与监督的五类事项。第一项取「家长」这类主体或条件，第二项取「招标采购」这类对应事项。
def listedPair_7cf1484043c9_11 (scope item : String) : Bool :=
  (["家长"] : List String).contains scope && (["招标采购", "陪餐用餐", "质量评价", "安全检查", "收支公开"] : List String).contains item
theorem rule_7cf1484043c9_11 (s i : String) :
    listedPair_7cf1484043c9_11 s i = true ↔ s ∈ (["家长"] : List String) ∧ i ∈ (["招标采购", "陪餐用餐", "质量评价", "安全检查", "收支公开"] : List String) := by
  simp only [listedPair_7cf1484043c9_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7cf1484043c9_11 "家长" "招标采购" = true := by decide
example : listedPair_7cf1484043c9_11 "家长" "收支公开" = true := by decide
example : listedPair_7cf1484043c9_11 "家长" "未列事项" = false := by decide
example : listedPair_7cf1484043c9_11 "未列对象" "收支公开" = false := by decide

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第十二条（节选）　设置小卖部、超市等食品经营场所的学校应当监督其按照营业范围经营，
正向行为及其限定核对
-/
def check_7cf1484043c9_12 : Rule :=
  ⟨"设置小卖部、超市等食品经营场所的学校", .duty, none, "监督", "其按照营业范围经营"⟩
theorem rule_7cf1484043c9_12 (e : Evidence) :
    review check_7cf1484043c9_12 e = .fulfilled ∨ review check_7cf1484043c9_12 e = .exercised ∨
      review check_7cf1484043c9_12 e = .prohibited ↔ occurred check_7cf1484043c9_12 e :=
  event_iff check_7cf1484043c9_12 e
example : tests check_7cf1484043c9_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第二十三条（节选）　教育行政部门应当指导督促采取校外供餐的学校建立健全校外供餐管理制度，
正向行为及其限定核对
-/
def check_7cf1484043c9_23 : Rule :=
  ⟨"教育行政部门", .duty, none, "指导", "督促采取校外供餐的学校建立健全校外供餐管理制度"⟩
theorem rule_7cf1484043c9_23 (e : Evidence) :
    review check_7cf1484043c9_23 e = .fulfilled ∨ review check_7cf1484043c9_23 e = .exercised ∨
      review check_7cf1484043c9_23 e = .prohibited ↔ occurred check_7cf1484043c9_23 e :=
  event_iff check_7cf1484043c9_23 e
example : tests check_7cf1484043c9_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第三十八条（节选）　教育行政、食品安全监督管理等部门应当公布本部门的电子邮件地址或者电话，
正向行为及其限定核对
-/
def check_7cf1484043c9_38 : Rule :=
  ⟨"教育行政、食品安全监督管理等部门", .duty, none, "公布", "本部门的电子邮件地址或者电话"⟩
theorem rule_7cf1484043c9_38 (e : Evidence) :
    review check_7cf1484043c9_38 e = .fulfilled ∨ review check_7cf1484043c9_38 e = .exercised ∨
      review check_7cf1484043c9_38 e = .prohibited ↔ occurred check_7cf1484043c9_38 e :=
  event_iff check_7cf1484043c9_38 e
example : tests check_7cf1484043c9_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第十四条（节选）　鼓励学校食堂采用自主经营方式供餐。
鼓励事项
-/
def check_7cf1484043c9_14 : Rule := ⟨.encourage, "", none, "学校食堂采用自主经营方式供餐"⟩
theorem rule_7cf1484043c9_14 (e : Evidence) (c : Claim) :
    review check_7cf1484043c9_14 e c = .matchesText ↔ applies check_7cf1484043c9_14 e c :=
  matches_iff check_7cf1484043c9_14 e c
example : tests check_7cf1484043c9_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第三十四条（节选）　鼓励学校、供餐单位积极投保食品安全责任保险。
鼓励事项
-/
def check_7cf1484043c9_34 : Rule := ⟨.encourage, "", none, "学校、供餐单位积极投保食品安全责任保险"⟩
theorem rule_7cf1484043c9_34 (e : Evidence) (c : Claim) :
    review check_7cf1484043c9_34 e c = .matchesText ↔ applies check_7cf1484043c9_34 e c :=
  matches_iff check_7cf1484043c9_34 e c
example : tests check_7cf1484043c9_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第十五条（节选）　实施营养改善计划的农村义务教育学校食堂不得对外承包或者委托经营。
直接禁止行为
-/
def check_7cf1484043c9_15 : Rule := ⟨.direct, "实施营养改善计划的农村义务教育学校食堂", "", "对外承包或者委托经营"⟩
theorem rule_7cf1484043c9_15 (e : Evidence) :
    review check_7cf1484043c9_15 e = .conflict ↔ conflictFacts check_7cf1484043c9_15 e :=
  conflict_iff check_7cf1484043c9_15 e
example : tests check_7cf1484043c9_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第三十六条（节选）　不得向食品生产经营者和学校收取检验费和其他费用。
直接禁止行为
-/
def check_7cf1484043c9_36 : Rule := ⟨.direct, "", "", "向食品生产经营者和学校收取检验费和其他费用"⟩
theorem rule_7cf1484043c9_36 (e : Evidence) :
    review check_7cf1484043c9_36 e = .conflict ↔ conflictFacts check_7cf1484043c9_36 e :=
  conflict_iff check_7cf1484043c9_36 e
example : tests check_7cf1484043c9_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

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

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第十七条（节选）　存在食品安全事故潜在风险的，应当立即停止食品经营活动，并及时向所在地食品安全监督管理部门和教育行政部门报告。
条件下的两项义务
-/
def check_7cf1484043c9_17 : Branch := ⟨.dd, "存在食品安全事故潜在风险的", "", "立即停止食品经营活动", "及时向所在地食品安全监督管理部门和教育行政部门报告"⟩
theorem rule_7cf1484043c9_17 (e) :
    evaluate check_7cf1484043c9_17 e = .opposed ↔ Violated check_7cf1484043c9_17 e :=
  conflict_iff _ _
example : tests check_7cf1484043c9_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文
第二十一条　食品安全监督管理部门、教育行政部门应当推进学校食堂“互联网+明厨亮灶”建设及运用，健全学校食品安全可视化非现场监管机制，实现食品加工制作等关键环节风险隐患的自动识别、预警、信息推送及处理反馈。
学校在校园安全信息化建设中，应当优先在食堂食品库房、烹饪间、备餐间、专间、留样间、餐具饮具清洗消毒间等重点场所实现视频监控全覆盖，并确保正常运行，视频留存时间不少于30天。
数量下限 · 「不少于30天」
-/
def check_7cf1484043c9_21 := floorMet 30
theorem rule_7cf1484043c9_21 (actual : Nat) : check_7cf1484043c9_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_7cf1484043c9_21 29, check_7cf1484043c9_21 30, check_7cf1484043c9_21 31) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第二十二条（节选）　教育行政部门应当推动学校运用学校食品安全管理信息平台，强化对学校食堂的招投标、采购、验收、财务管理等关键环节的数据分析、智能预警、核查整改。
并列两项任务
-/
def check_7cf1484043c9_22 : Rule := ⟨"教育行政部门", "推动学校运用学校食品安全管理信息平台", "强化对学校食堂的招投标、采购、验收、财务管理等关键环节的数据分析、智能预警、核查整改", []⟩
theorem rule_7cf1484043c9_22 (x : Record) :
    review check_7cf1484043c9_22 x = .missing ↔ gap check_7cf1484043c9_22 x :=
  missing_iff check_7cf1484043c9_22 x
example : tests check_7cf1484043c9_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第三十一条（节选）　学校、供餐单位应当建立学生用餐信息公开制度，公布学生餐食的主要原料来源、供餐食谱等信息。
并列两项任务
-/
def check_7cf1484043c9_31 : Rule := ⟨"学校、供餐单位", "建立学生用餐信息公开制度", "公布学生餐食的主要原料来源、供餐食谱等信息", []⟩
theorem rule_7cf1484043c9_31 (x : Record) :
    review check_7cf1484043c9_31 x = .missing ↔ gap check_7cf1484043c9_31 x :=
  missing_iff check_7cf1484043c9_31 x
example : tests check_7cf1484043c9_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第二十四条（节选）　食品安全监督管理部门应当监督供餐单位按照食品安全标准采购、贮存、加工制作、分装运输餐食。教育行政部门应当监督学校安排专人负责供餐单位配送餐食的查验、接收和分餐，在查验场所安装视频监控设施。
两项义务分句核对
-/
def check_7cf1484043c9_24 : Rule :=
  ⟨⟨"食品安全监督管理部门", .must, "监督供餐单位按照食品安全标准采购、贮存、加工制作、分装运输餐食"⟩, ⟨"教育行政部门", .must, "监督学校安排专人负责供餐单位配送餐食的查验、接收和分餐，在查验场所安装视频监控设施"⟩⟩
theorem rule_7cf1484043c9_24 (e : Evidence) :
    review check_7cf1484043c9_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7cf1484043c9_24.first = .yes ∧ e.happened true check_7cf1484043c9_24.first = desired .must) ∧
      (e.applies false check_7cf1484043c9_24.second = .yes ∧ e.happened false check_7cf1484043c9_24.second = desired .must) :=
  both_iff check_7cf1484043c9_24 e
example : tests check_7cf1484043c9_24 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第二十五条（节选）　供餐单位应当配备“互联网+明厨亮灶”相关设施设备，并向学校、家长和学生公开展示食品加工经营关键操作过程。
义务中的两项关联记录
-/
def check_7cf1484043c9_25 : Rule :=
  ⟨"供餐单位应当配备“互联网+明厨亮灶”相关设施设备，并向学校、家长和学生公开展示食品加工经营关键操作过程。", .duty, "配备“互联网+明厨亮灶”相关设施设备", "向学校、家长和学生公开展示食品加工经营关键操作过程"⟩
theorem rule_7cf1484043c9_25 (e : Evidence)
    (hs : e.scope check_7cf1484043c9_25.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_7cf1484043c9_25 e = .both ↔
      e.recorded check_7cf1484043c9_25.first = .yes ∧ e.recorded check_7cf1484043c9_25.second = .yes :=
  complete_iff check_7cf1484043c9_25 e hs hm
example : tests check_7cf1484043c9_25 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第二十六条（节选）　供餐单位应当在食品安全监督管理部门的监督下，自行或者委托具有资质的第三方检验机构，定期对食品及其加工环境等进行检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7cf1484043c9_26 : Rule :=
  ⟨"供餐单位", "供餐单位", "", "在食品安全监督管理部门的监督下，自行或者委托具有资质的第三方检验机构，定期对食品及其加工环境等进行检验", .duty⟩
theorem rule_7cf1484043c9_26 (e : Evidence) :
    review check_7cf1484043c9_26 e = outcome check_7cf1484043c9_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cf1484043c9_26.context = .yes ∧ e.party check_7cf1484043c9_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cf1484043c9_26.action = .yes ∧ qualification check_7cf1484043c9_26 e = .yes :=
  review_iff check_7cf1484043c9_26 e
example : tests check_7cf1484043c9_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第二十七条（节选）　（十）无标签的预包装食品、食品添加剂；
分项核对（采购使用禁令）
-/
-- 仅核对学校食堂或供餐单位采购、使用第十项所列无标签物品的情形。
def appliesTo_7cf1484043c9_27 (canteen supplier purchase useProduct listedUnlabelled : Bool) : Bool :=
  (canteen || supplier) && ((purchase || useProduct) && listedUnlabelled)
theorem rule_7cf1484043c9_27 (canteen supplier purchase useProduct listedUnlabelled : Bool) :
    appliesTo_7cf1484043c9_27 canteen supplier purchase useProduct listedUnlabelled = true ↔ (canteen = true ∨ supplier = true) ∧ ((purchase = true ∨ useProduct = true) ∧ listedUnlabelled = true) := by
  simp [appliesTo_7cf1484043c9_27]
example : appliesTo_7cf1484043c9_27 true true true true true = true := by decide
example : appliesTo_7cf1484043c9_27 true true true false true = true := by decide
example : appliesTo_7cf1484043c9_27 true true false true true = true := by decide
example : appliesTo_7cf1484043c9_27 true false true true true = true := by decide
example : appliesTo_7cf1484043c9_27 true false true false true = true := by decide
example : appliesTo_7cf1484043c9_27 true true true true false = false := by decide
example : appliesTo_7cf1484043c9_27 true true true false false = false := by decide
example : appliesTo_7cf1484043c9_27 true true false true false = false := by decide
example : appliesTo_7cf1484043c9_27 true true false false true = false := by decide
example : appliesTo_7cf1484043c9_27 true true false false false = false := by decide

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第二十八条（节选）　学校食堂、供餐单位应当根据学生的成长特点和营养需求，科学制定供餐食谱，
根据实际情况办理
-/
def check_7cf1484043c9_28 : Rule := ⟨"学校食堂、供餐单位", .circumstance, "根据学生的成长特点和营养需求", "科学制定供餐食谱"⟩
theorem rule_7cf1484043c9_28 (e : Evidence) :
    review check_7cf1484043c9_28 e = .missing ↔ gap check_7cf1484043c9_28 e :=
  gap_iff check_7cf1484043c9_28 e
example : tests check_7cf1484043c9_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第三十条（节选）　学校食堂、供餐单位使用的接触直接入口食品的餐用具，应当符合食品安全国家标准和有关规定，
规定要求核对
-/
def check_7cf1484043c9_30 : Rule := ⟨.provisions, "学校食堂、供餐单位使用的接触直接入口食品的餐用具，", "符合", "食品安全国家标准和有关规定", []⟩
theorem rule_7cf1484043c9_30 (e : Evidence) :
    review check_7cf1484043c9_30 e = .unmet ↔ gap check_7cf1484043c9_30 e :=
  gap_iff check_7cf1484043c9_30 e
example : tests check_7cf1484043c9_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当将学校食品安全纳入本行政区域的食品安全事故应急预案和学校安全风险防控体系建设，组织食品安全监督管理、教育行政、卫生健康、公安等相关部门统筹推进学校食品安全事故调查与应急处置工作。
明确要求的主语或事项与履行记录
-/
def check_7cf1484043c9_32 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当将学校食品安全纳入本行政区域的食品安全事故应急预案和学校安全风险防控体系建设，组织食品安全监督管理、教育行政、卫生健康、公安等相关部门统筹推进学校食品安全事故调查与应急处置工作"⟩
theorem rule_7cf1484043c9_32 (e : Evidence) :
    review check_7cf1484043c9_32 e = .supports ↔ e.scope check_7cf1484043c9_32.lead = .yes ∧
      e.subject check_7cf1484043c9_32.lead = .yes ∧ frameMatches check_7cf1484043c9_32 e = .yes ∧ e.excepted = .no ∧
      found check_7cf1484043c9_32 e true = true ∧ found check_7cf1484043c9_32 e false = false :=
  support_iff check_7cf1484043c9_32 e
example : tests check_7cf1484043c9_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第三十三条（节选）　学校应当建立集中用餐食品安全应急管理和突发事故报告制度，制定食品安全事故处置方案，定期开展食品安全应急演练。
并列三项任务
-/
def check_7cf1484043c9_33 : Rule := ⟨"学校", "建立集中用餐食品安全应急管理和突发事故报告制度", "制定食品安全事故处置方案", ["定期开展食品安全应急演练"]⟩
theorem rule_7cf1484043c9_33 (x : Record) :
    review check_7cf1484043c9_33 x = .missing ↔ gap check_7cf1484043c9_33 x :=
  missing_iff check_7cf1484043c9_33 x
example : tests check_7cf1484043c9_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当组织教育行政部门、食品安全监督管理部门制定本行政区域的学校食品安全年度监督管理计划，
组织活动
-/
def check_7cf1484043c9_35 : Rule := ⟨"市、县（市、区）人民政府", .organize, "教育行政部门、食品安全监督管理部门制定本行政区域的学校食品安全年度监督管理计划"⟩
theorem rule_7cf1484043c9_35 (e : Evidence) :
    review check_7cf1484043c9_35 e = .missing ↔ gap check_7cf1484043c9_35 e :=
  gap_iff check_7cf1484043c9_35 e
example : tests check_7cf1484043c9_35 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第三十七条（节选）　教育行政部门应当将学校食品安全工作纳入年度工作计划，
纳入或列入事项
-/
def check_7cf1484043c9_37 : Rule := ⟨.includeIn "年度工作计划", "教育行政部门", "学校食品安全工作"⟩
theorem rule_7cf1484043c9_37 (e : Evidence) :
    review check_7cf1484043c9_37 e = .missing ↔ gap check_7cf1484043c9_37 e :=
  gap_iff check_7cf1484043c9_37 e
example : tests check_7cf1484043c9_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第三十九条（节选）　由教育行政部门责令限期改正，
明示承办与办理环节
-/
def check_7cf1484043c9_39 : Rule :=
  ⟨"", false, .department, "教育行政部门", .order, "责令限期改正"⟩
theorem rule_7cf1484043c9_39 (e : Evidence) :
    review check_7cf1484043c9_39 e = .matched ↔ confirmed check_7cf1484043c9_39 e :=
  matched_iff check_7cf1484043c9_39 e
example : tests check_7cf1484043c9_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cf1484043c9_40 : Rule := ⟨"7cf1484043c9_40", .criminal, "构成犯罪的"⟩
theorem rule_7cf1484043c9_40 (x : Evidence) :
    review check_7cf1484043c9_40 x = .criminal ↔ supported check_7cf1484043c9_40 x :=
  supported_iff check_7cf1484043c9_40 x
example : tests check_7cf1484043c9_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7cf1484043c9_41 : Rule := ⟨"7cf1484043c9_41", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_7cf1484043c9_41 (x : Evidence) :
    review check_7cf1484043c9_41 x = .follow ↔ supported check_7cf1484043c9_41 x :=
  supported_iff check_7cf1484043c9_41 x
example : tests check_7cf1484043c9_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《昆明市学校食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06e160482d30
原文节选
第四十二条（节选）　本条例自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cf1484043c9_42 := reached 20260301
theorem rule_7cf1484043c9_42 (d : Nat) (h : check_7cf1484043c9_42 d) (later : Nat) (le : d ≤ later) :
    check_7cf1484043c9_42 later := reached_later h le
example : ¬ check_7cf1484043c9_42 20260228 ∧ check_7cf1484043c9_42 20260301 := by
  unfold check_7cf1484043c9_42 reached
  decide

end LocalLaw.Supplement
