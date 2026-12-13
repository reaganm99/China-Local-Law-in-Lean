import LocalLaw.Activities
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Catalogues
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Conformity
import LocalLaw.Criteria
import LocalLaw.Designations
import LocalLaw.Directions
import LocalLaw.Documentary
import LocalLaw.EnumeratedTests
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.Linked
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.Participation
import LocalLaw.PolicyMeasures
import LocalLaw.Procedure
import LocalLaw.Reach
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.Standards
import LocalLaw.StatedAims
import LocalLaw.TermCases

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第一条（节选）　为了加强供水管理，保障供水安全，提升供水质量，维护用户和供水企业的合法权益，促进经济社会的可持续发展，根据《中华人民共和国水污染防治法》、国务院《城市供水条例》、《江苏省城乡供水管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_76ba02dfbc0a_1 : Rule :=
  ⟨"加强供水管理", "保障供水安全", ["提升供水质量", "维护用户和供水企业的合法权益", "促进经济社会的可持续发展"], (some "根据《中华人民共和国水污染防治法》、国务院《城市供水条例》、《江苏省城乡供水管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_76ba02dfbc0a_1 (e : Evidence) :
    review check_76ba02dfbc0a_1 e = .allSupported ↔ aligned check_76ba02dfbc0a_1 e :=
  allSupported_iff check_76ba02dfbc0a_1 e
example : tests check_76ba02dfbc0a_1 =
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

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文
第二条　本市行政区域内供水、用水及相关活动的监督和管理，适用本条例。
地域和事项 · 「本市行政区域内供水、用水及相关活动的监督和管理，适用本条例。」
-/
def domain_76ba02dfbc0a_2 : Domain := ⟨"江苏省", "苏州市", "供水、用水及相关活动的监督和管理", false⟩
def check_76ba02dfbc0a_2 := route domain_76ba02dfbc0a_2
theorem rule_76ba02dfbc0a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76ba02dfbc0a_2 p c fact other = .included ↔ territory domain_76ba02dfbc0a_2 p c ∧
    fact domain_76ba02dfbc0a_2.subject = .yes ∧ (domain_76ba02dfbc0a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_76ba02dfbc0a_2 p c fact other
example : check_76ba02dfbc0a_2 "江苏省" "苏州市" (fun _ => .yes) .no = .included := by decide
example : check_76ba02dfbc0a_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76ba02dfbc0a_2 "江苏省" "苏州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第三条（节选）　供水管理应当遵循统一规划、保障安全、优质供水和节约用水的原则，
并列原则核对
-/
def check_76ba02dfbc0a_3 : Rule := ⟨.principles, "供水管理", "遵循", "统一规划", ["保障安全", "优质供水和节约用水"]⟩
theorem rule_76ba02dfbc0a_3 (e : Evidence) :
    review check_76ba02dfbc0a_3 e = .unmet ↔ gap check_76ba02dfbc0a_3 e :=
  gap_iff check_76ba02dfbc0a_3 e
example : tests check_76ba02dfbc0a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第四条（节选）　市、县级市（区）人民政府应当将发展供水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_76ba02dfbc0a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市（区）人民政府", "发展供水事业"⟩
theorem rule_76ba02dfbc0a_4 (e : Evidence) :
    review check_76ba02dfbc0a_4 e = .missing ↔ gap check_76ba02dfbc0a_4 e :=
  gap_iff check_76ba02dfbc0a_4 e
example : tests check_76ba02dfbc0a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第五条（节选）　市、县级市（区）供水行政主管部门负责本行政区域的供水、用水监督管理。
直接负责事项
-/
def check_76ba02dfbc0a_5 : Rule := ⟨.direct, "市、县级市（区）供水行政主管部门", "本行政区域的供水、用水监督管理"⟩
theorem rule_76ba02dfbc0a_5 (x : Record) :
    assess check_76ba02dfbc0a_5 x = .missing ↔
      x.inScope check_76ba02dfbc0a_5.office check_76ba02dfbc0a_5.matter = .yes ∧
      allocation check_76ba02dfbc0a_5 x = .yes ∧ x.performed check_76ba02dfbc0a_5.office check_76ba02dfbc0a_5.matter = .no :=
  missing_iff _ _
example : tests check_76ba02dfbc0a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第六条（节选）　在供水工作中，应当加强供水和节约用水科学技术研究，
加强工作力度核对
-/
def check_76ba02dfbc0a_6 : Rule := ⟨"在供水工作中，", .strengthen, "加强", "供水和节约用水科学技术研究"⟩
theorem rule_76ba02dfbc0a_6 (e : Evidence) :
    review check_76ba02dfbc0a_6 e = .met ↔ fulfilled check_76ba02dfbc0a_6 e :=
  met_iff check_76ba02dfbc0a_6 e
example : tests check_76ba02dfbc0a_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第七条（节选）　鼓励建立供水行业协会，健全行业自律制度，依法开展活动，发挥服务、引导和协调作用，促进供水行业持续健康发展。
工作措施与目标分列核对
-/
def check_76ba02dfbc0a_7 : Rule :=
  ⟨"", ["鼓励"], "建立供水行业协会，健全行业自律制度，依法开展活动，发挥服务、引导和协调作用，促进供水行业持续健康发展"⟩
theorem rule_76ba02dfbc0a_7 (e : Evidence) (f : String → Fact) :
    ((review check_76ba02dfbc0a_7 e).1 = .recorded ↔
      check_76ba02dfbc0a_7.verbs ≠ [] ∧ e.scope check_76ba02dfbc0a_7.context = .yes ∧
      e.sameSubject check_76ba02dfbc0a_7.subject = .yes ∧
      ∀ v ∈ check_76ba02dfbc0a_7.verbs, e.measure v check_76ba02dfbc0a_7.subject = .yes) ∧
    review check_76ba02dfbc0a_7 {e with outcome := f} = ((review check_76ba02dfbc0a_7 e).1, f check_76ba02dfbc0a_7.subject) :=
  ⟨recorded_iff check_76ba02dfbc0a_7 e, outcome_independent check_76ba02dfbc0a_7 e f⟩
example : tests check_76ba02dfbc0a_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第八条（节选）　供水专项规划应当明确尾泥处置方案。
明确事项核对
-/
def check_76ba02dfbc0a_8 : Rule := ⟨"供水专项规划", .specify, none, "明确", "尾泥处置方案", []⟩
theorem rule_76ba02dfbc0a_8 (e : Evidence) :
    review check_76ba02dfbc0a_8 e = .unmet ↔ deficient check_76ba02dfbc0a_8 e :=
  gap_iff check_76ba02dfbc0a_8 e
example : tests check_76ba02dfbc0a_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第九条（节选）　市供水行政主管部门应当加强应急供水能力建设，
加强工作
-/
def check_76ba02dfbc0a_9 : Rule := ⟨"市供水行政主管部门", .strengthen, "应急供水能力建设"⟩
theorem rule_76ba02dfbc0a_9 (e : Evidence) :
    review check_76ba02dfbc0a_9 e = .missing ↔ gap check_76ba02dfbc0a_9 e :=
  gap_iff check_76ba02dfbc0a_9 e
example : tests check_76ba02dfbc0a_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第十七条（节选）　水行政主管部门应当加强调水通道管理，
加强工作
-/
def check_76ba02dfbc0a_17 : Rule := ⟨"水行政主管部门", .strengthen, "调水通道管理"⟩
theorem rule_76ba02dfbc0a_17 (e : Evidence) :
    review check_76ba02dfbc0a_17 e = .missing ↔ gap check_76ba02dfbc0a_17 e :=
  gap_iff check_76ba02dfbc0a_17 e
example : tests check_76ba02dfbc0a_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第十条（节选）　供水企业应当定期开展供水设施运行情况评估，
周期办理
-/
def check_76ba02dfbc0a_10 : Rule := ⟨.period, "供水企业", "定期", "开展供水设施运行情况评估"⟩
theorem rule_76ba02dfbc0a_10 (e : Evidence) :
    review check_76ba02dfbc0a_10 e = .complete ↔ fulfilled check_76ba02dfbc0a_10 e :=
  complete_iff check_76ba02dfbc0a_10 e
example : tests check_76ba02dfbc0a_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第十一条（节选）　新建、改建、扩建自来水厂应当同步建设深度处理工艺设施，并按照规定确保正常运行。
并列行为核对
-/
def check_76ba02dfbc0a_11 : Rule := ⟨"新建、改建、扩建自来水厂", "同步建设深度处理工艺设施", .none, "按照规定确保正常运行"⟩
theorem rule_76ba02dfbc0a_11 (e : Evidence) :
    review check_76ba02dfbc0a_11 e = .met ↔ fulfilled check_76ba02dfbc0a_11 e :=
  met_iff check_76ba02dfbc0a_11 e
example : tests check_76ba02dfbc0a_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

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

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第十二条（节选）　供水企业认定不合格的，应当一次性书面告知理由。
条件义务
-/
def check_76ba02dfbc0a_12 : Clause := .duty "供水企业认定不合格的" "" "一次性书面告知理由"
theorem rule_76ba02dfbc0a_12 (f : Key → Fact) :
    evaluate check_76ba02dfbc0a_12 f = .opposed ↔ Opposed check_76ba02dfbc0a_12 f :=
  opposed_iff _ _
example : probes check_76ba02dfbc0a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第二十三条（节选）　因工程建设需要拆除、改装、迁移公共供水设施的，建设单位应当到自然资源和规划等部门办理相关审批手续。
条件义务
-/
def check_76ba02dfbc0a_23 : Clause := .duty "因工程建设需要拆除、改装、迁移公共供水设施的" "建设单位" "到自然资源和规划等部门办理相关审批手续"
theorem rule_76ba02dfbc0a_23 (f : Key → Fact) :
    evaluate check_76ba02dfbc0a_23 f = .opposed ↔ Opposed check_76ba02dfbc0a_23 f :=
  opposed_iff _ _
example : probes check_76ba02dfbc0a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第二十七条（节选）　依法实行供水特许经营的，供水行政主管部门应当与供水企业签订特许经营协议。
条件义务
-/
def check_76ba02dfbc0a_27 : Clause := .duty "依法实行供水特许经营的" "供水行政主管部门" "与供水企业签订特许经营协议"
theorem rule_76ba02dfbc0a_27 (f : Key → Fact) :
    evaluate check_76ba02dfbc0a_27 f = .opposed ↔ Opposed check_76ba02dfbc0a_27 f :=
  opposed_iff _ _
example : probes check_76ba02dfbc0a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第十三条（节选）　新建居民住宅供水设施应当按照一户一表、水表出户的要求进行设计和建设。
应为事项正反记录核对
-/
def check_76ba02dfbc0a_13 : Rule :=
  ⟨"新建居民住宅供水设施", .duty, "按照一户一表、水表出户的要求进行设计和建设"⟩
theorem rule_76ba02dfbc0a_13 (e : Evidence) :
    (review check_76ba02dfbc0a_13 e = present check_76ba02dfbc0a_13.mode ↔ eligible check_76ba02dfbc0a_13 e ∧
      e.confirms check_76ba02dfbc0a_13.conduct = .yes ∧ e.refutes check_76ba02dfbc0a_13.conduct = .no) ∧
    (review check_76ba02dfbc0a_13 e = absent check_76ba02dfbc0a_13.mode ↔ eligible check_76ba02dfbc0a_13 e ∧
      e.confirms check_76ba02dfbc0a_13.conduct = .no ∧ e.refutes check_76ba02dfbc0a_13.conduct = .yes) ∧
    (review check_76ba02dfbc0a_13 e = .conflict ↔ eligible check_76ba02dfbc0a_13 e ∧
      e.confirms check_76ba02dfbc0a_13.conduct = .yes ∧ e.refutes check_76ba02dfbc0a_13.conduct = .yes) :=
  outcomes check_76ba02dfbc0a_13 e
example : tests check_76ba02dfbc0a_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第十四条（节选）　防冻保温等安全防护设施的维护和更新由供水企业负责。
办理管理主体
-/
def check_76ba02dfbc0a_14 : Rule := ⟨"防冻保温等安全防护设施的维护和更新", "供水企业", .administer, "负责", false, false⟩
theorem rule_76ba02dfbc0a_14 (e : Evidence) :
    review check_76ba02dfbc0a_14 e = .missing ↔ gap check_76ba02dfbc0a_14 e :=
  gap_iff check_76ba02dfbc0a_14 e
example : tests check_76ba02dfbc0a_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第十五条（节选）　单位或者个人直接从地表（地下）取水或者取用再生水专门用于生产或者消防用水的管网，不得与公共供水管网连接。
直接禁止行为
-/
def check_76ba02dfbc0a_15 : Rule := ⟨.direct, "单位或者个人直接从地表（地下）取水或者取用再生水专门用于生产或者消防用水的管网，", "", "与公共供水管网连接"⟩
theorem rule_76ba02dfbc0a_15 (e : Evidence) :
    review check_76ba02dfbc0a_15 e = .conflict ↔ conflictFacts check_76ba02dfbc0a_15 e :=
  conflict_iff check_76ba02dfbc0a_15 e
example : tests check_76ba02dfbc0a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第十六条（节选）　鼓励学校、图书馆、体育场（馆）等公共场所建设管道直饮水设施。
鼓励事项
-/
def check_76ba02dfbc0a_16 : Rule := ⟨.encourage, "", none, "学校、图书馆、体育场（馆）等公共场所建设管道直饮水设施"⟩
theorem rule_76ba02dfbc0a_16 (e : Evidence) (c : Claim) :
    review check_76ba02dfbc0a_16 e c = .matchesText ↔ applies check_76ba02dfbc0a_16 e c :=
  matches_iff check_76ba02dfbc0a_16 e c
example : tests check_76ba02dfbc0a_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第十八条（节选）　公安、交通运输、住房和城乡建设、生态环境、市场监督管理、应急管理等部门应当加强危险废物、危险化学品运输车辆和船舶及仓储码头的监督和管理，保障水源安全。
并列两项任务
-/
def check_76ba02dfbc0a_18 : Rule := ⟨"公安、交通运输、住房和城乡建设、生态环境、市场监督管理、应急管理等部门", "加强危险废物、危险化学品运输车辆和船舶及仓储码头的监督和管理", "保障水源安全", []⟩
theorem rule_76ba02dfbc0a_18 (x : Record) :
    review check_76ba02dfbc0a_18 x = .missing ↔ gap check_76ba02dfbc0a_18 x :=
  missing_iff check_76ba02dfbc0a_18 x
example : tests check_76ba02dfbc0a_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第十九条（节选）　生态环境部门应当建立、健全饮用水水源地水质监测预警机制，
建立与健全事项
-/
def check_76ba02dfbc0a_19 : Rule := ⟨.both, "生态环境部门", "饮用水水源地水质监测预警机制"⟩
theorem rule_76ba02dfbc0a_19 (e : Evidence) :
    review check_76ba02dfbc0a_19 e = .missing ↔ gap check_76ba02dfbc0a_19 e :=
  gap_iff check_76ba02dfbc0a_19 e
example : tests check_76ba02dfbc0a_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第二十条（节选）　供水企业应当健全水质检测制度，
健全或完善事项
-/
def check_76ba02dfbc0a_20 : Rule := ⟨.improve, "供水企业", "水质检测制度"⟩
theorem rule_76ba02dfbc0a_20 (e : Evidence) :
    review check_76ba02dfbc0a_20 e = .missing ↔ gap check_76ba02dfbc0a_20 e :=
  gap_iff check_76ba02dfbc0a_20 e
example : tests check_76ba02dfbc0a_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第二十一条（节选）　供水企业应当履行下列设施管理和维护职责：（一）开展供水设施巡查和维护；（二）储备应急物资、装备、器材；（三）开展管网查漏工作；（四）按照规定做好水表更换；（五）对用户用水异常进行提示；（六）规范处置尾泥；（七）法律、法规规定的其他职责。
清单义务适用
-/
def check_76ba02dfbc0a_21 : Rule := ⟨.duty, "供水企业应当履行下列设施管理和维护职责：", ["开展供水设施巡查和维护", "储备应急物资、装备、器材", "开展管网查漏工作", "按照规定做好水表更换", "对用户用水异常进行提示", "规范处置尾泥", "法律、法规规定的其他职责"]⟩
theorem rule_76ba02dfbc0a_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_76ba02dfbc0a_21.items[k]? = some s) (a : eligible e s) :
    review check_76ba02dfbc0a_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_76ba02dfbc0a_21 e k s h a
example : tests check_76ba02dfbc0a_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第二十二条（节选）　机关、企业、住宅区等在建设红线内的消防用水设施由建设单位出资建设。
事项与原文指定办理方
-/
def check_76ba02dfbc0a_22 : Rule :=
  ⟨"机关、企业、住宅区等在建设红线内的消防用水设施", "由建设单位出资建设", .assignment⟩
theorem rule_76ba02dfbc0a_22 (e : Evidence) :
    applyRule check_76ba02dfbc0a_22 e = result check_76ba02dfbc0a_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76ba02dfbc0a_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76ba02dfbc0a_22.response = .yes :=
  triggered_iff check_76ba02dfbc0a_22 e
example : tests check_76ba02dfbc0a_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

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

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第二十五条（节选）　供水企业在接收二次供水设施时，建设单位应当按照二次供水设施运行、维护和管理的指导性收费标准，与供水企业签订协议后办理移交手续。
分句条件义务
-/
def check_76ba02dfbc0a_25 : Branch := ⟨.d, "供水企业在接收二次供水设施时", "建设单位", "按照二次供水设施运行、维护和管理的指导性收费标准，与供水企业签订协议后办理移交手续", ""⟩
theorem rule_76ba02dfbc0a_25 (e) :
    evaluate check_76ba02dfbc0a_25 e = .opposed ↔ Violated check_76ba02dfbc0a_25 e :=
  conflict_iff _ _
example : tests check_76ba02dfbc0a_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第三十条（节选）　涉及多类别用水的，管理单位应当分别安装水表分类计费；
分句条件义务
-/
def check_76ba02dfbc0a_30 : Branch := ⟨.d, "涉及多类别用水的", "管理单位", "分别安装水表分类计费", ""⟩
theorem rule_76ba02dfbc0a_30 (e) :
    evaluate check_76ba02dfbc0a_30 e = .opposed ↔ Violated check_76ba02dfbc0a_30 e :=
  conflict_iff _ _
example : tests check_76ba02dfbc0a_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第二十六条（节选）　任何单位或者个人不得阻挠供水企业巡查和维修供水设施。
普遍禁止
-/
def check_76ba02dfbc0a_26 : Rule := ⟨.publicActors, "任何单位或者个人", "阻挠供水企业巡查和维修供水设施", true⟩
theorem rule_76ba02dfbc0a_26 (xs : List Entry) :
    review check_76ba02dfbc0a_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76ba02dfbc0a_26 x :=
  witness _ _
example : tests check_76ba02dfbc0a_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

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

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第二十八条（节选）　供水行政主管部门应当每年对供水企业的供水安全和服务质量进行考核和评估，并向社会公布结果。
并列义务
-/
def check_76ba02dfbc0a_28 : Clause := .both "供水行政主管部门" "每年对供水企业的供水安全和服务质量进行考核和评估" "向社会公布结果"
theorem rule_76ba02dfbc0a_28 (f : Key → Fact) :
    evaluate check_76ba02dfbc0a_28 f = .opposed ↔ Opposed check_76ba02dfbc0a_28 f :=
  opposed_iff _ _
example : probes check_76ba02dfbc0a_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第二十九条（节选）　供水价格的制定或者调整，应当遵循补偿成本、合理收益、节约用水、公平负担的原则。
原则适用核对
-/
def check_76ba02dfbc0a_29 : Rule := ⟨"供水价格的制定或者调整，", none, .principle, "补偿成本、合理收益、节约用水、公平负担的原则",
    "补偿成本", ["合理收益", "节约用水", "公平负担"], none⟩
theorem rule_76ba02dfbc0a_29 (e : Evidence) :
    review check_76ba02dfbc0a_29 e = .unmet ↔ gap check_76ba02dfbc0a_29 e :=
  gap_iff check_76ba02dfbc0a_29 e
example : tests check_76ba02dfbc0a_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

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

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文
第三十一条　本市实行用水实名制。用户有下列情形之一的，应当凭身份证件、不动产权属证书等有效证件办理用水手续，签订或者变更供用水合同：
（一）用水报装，包括结算水表新装、迁移、容量增大或者减小；
（二）变更名称、用水类别、用水人口（仅限居民用户）；
（三）销户、暂停或者恢复用水。
供水企业应当将服务项目的名称、办理程序、期限、需提交的资料、收费标准等事项，在其门户网站等信息平台以及营业场所公示。
政务服务部门应当将用水报装系统与政务服务资源共享平台对接，建立政务数据和电子证照共享机制，实现用水手续与不动产登记等业务同步办理。
列举情形之一 · 「用户有下列情形之一的，应当凭身份证件、不动产权属证书等有效证件办理用水手续，签订或者变更供用水合同：」
-/
def check_76ba02dfbc0a_31 := review .alternative 3
theorem rule_76ba02dfbc0a_31 (xs : List Item) :
    check_76ba02dfbc0a_31 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_76ba02dfbc0a_31 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_76ba02dfbc0a_31 (List.replicate 3 .no) = .clear := by decide
example : check_76ba02dfbc0a_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_76ba02dfbc0a_31 (List.replicate 2 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文
第三十三条　用户应当按照供用水合同交纳水费。供水企业应当提供水费在线查询和欠费提醒服务，拓宽水费交纳渠道，可以通过银行代扣、在线支付、预存水费等方式收取水费。
用户欠费经催告后在十五日内仍未交纳的，供水企业可以依据供用水合同约定并按照国家规定的程序停止供水。供水企业停止供水的，应当提前四十八小时通知用户。
供水企业应当在用户交清水费和违约金后的二十四小时内恢复供水。
提前量 · 「提前四十八小时」
-/
def check_76ba02dfbc0a_33 := leadDifference 48
theorem rule_76ba02dfbc0a_33 (actual : Nat) : check_76ba02dfbc0a_33 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_76ba02dfbc0a_33 47, check_76ba02dfbc0a_33 48, check_76ba02dfbc0a_33 49) = (-1, 0, 1) := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文
第三十四条　供水行政主管部门、卫生健康部门收到用户投诉水有明显异味、水色异常的，应当立即通知供水企业处理；供水企业收到部门通知或者用户投诉后，应当在二小时内到现场核实、处理，结果报送供水行政主管部门、卫生健康部门。
对于用户的其他投诉，供水企业应当在一个工作日内与用户沟通，进行核查；自受理投诉之日起五个工作日内向用户作出答复，处理结果每季度报送供水行政主管部门。
工作日数余量 · 「一个工作日内」
-/
def check_76ba02dfbc0a_34 := remaining .workday 1
theorem rule_76ba02dfbc0a_34 (used : Nat) :
    (∃ r : Int, check_76ba02dfbc0a_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_76ba02dfbc0a_34 .workday 0, check_76ba02dfbc0a_34 .workday 1, check_76ba02dfbc0a_34 .workday 2, check_76ba02dfbc0a_34 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第三十五条（节选）　单位或者个人不得从事下列行为:（一）未经供水企业同意，擅自在公共供水管网上直接取水;（二）除消防需要外，擅自开启消火栓和消防防险装置取水;（三）绕过结算水表接管取水;（四）拆除、伪造、开启法定计量检定机构加封的结算水表或者设施封印;（五）私装、改装、毁坏结算水表或者干扰结算水表正常计量;（六）其他影响正常计量的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_76ba02dfbc0a_35 : Rule :=
  ⟨"单位或者个人不得从事下列行为:", .prohibited, ["未经供水企业同意，擅自在公共供水管网上直接取水", "除消防需要外，擅自开启消火栓和消防防险装置取水", "绕过结算水表接管取水", "拆除、伪造、开启法定计量检定机构加封的结算水表或者设施封印", "私装、改装、毁坏结算水表或者干扰结算水表正常计量", "其他影响正常计量的行为"]⟩
theorem rule_76ba02dfbc0a_35 (e : Evidence) :
    confirmed check_76ba02dfbc0a_35 e = true ↔ e.sameCase = true ∧ e.common check_76ba02dfbc0a_35.head = .yes ∧
      (∃ s ∈ check_76ba02dfbc0a_35.items, matched check_76ba02dfbc0a_35 e s = true) ∧
      (requiresAll check_76ba02dfbc0a_35.mode = true → ∀ s ∈ check_76ba02dfbc0a_35.items, accounted check_76ba02dfbc0a_35 e s = true) :=
  confirmed_iff check_76ba02dfbc0a_35 e
set_option maxRecDepth 4096 in
example : tests check_76ba02dfbc0a_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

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

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第三十六条（节选）　采取供水管制措施时，应当优先保障居民生活用水。
阶段义务
-/
def check_76ba02dfbc0a_36 : Clause := .duty "采取供水管制措施时" "" "优先保障居民生活用水"
theorem rule_76ba02dfbc0a_36 (f : Key → Fact) :
    evaluate check_76ba02dfbc0a_36 f = .opposed ↔ Opposed check_76ba02dfbc0a_36 f :=
  opposed_iff _ _
example : probes check_76ba02dfbc0a_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_76ba02dfbc0a_37 : Rule := ⟨"76ba02dfbc0a_37", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_76ba02dfbc0a_37 (x : Evidence) :
    review check_76ba02dfbc0a_37 x = .follow ↔ supported check_76ba02dfbc0a_37 x :=
  supported_iff check_76ba02dfbc0a_37 x
example : tests check_76ba02dfbc0a_37 =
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

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文
第三十八条　违反本条例第十一条第二款规定，新建、改建、扩建自来水厂未同步建设深度处理工艺设施，并按照规定确保正常运行的，由供水行政主管部门责令限期改正，处以三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_76ba02dfbc0a_38 := inBand 3000000 10000000
theorem rule_76ba02dfbc0a_38 (fen : Nat) :
    check_76ba02dfbc0a_38 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_76ba02dfbc0a_38 2999999, check_76ba02dfbc0a_38 3000000, check_76ba02dfbc0a_38 10000000, check_76ba02dfbc0a_38 10000001) =
    (false, true, true, false) := by decide

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文
第三十九条　违反本条例第十五条第一款规定，以公共供水为生产用水或者消防用水的单位未安装倒流防止器的，由供水行政主管部门责令改正，处以五千元以上三万元以下罚款。
违反本条例第十五条第三款规定，单位或者个人将管网与公共供水管网连接的，由供水行政主管部门责令改正，处以五万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_76ba02dfbc0a_39 := inBand 500000 3000000
theorem rule_76ba02dfbc0a_39 (fen : Nat) :
    check_76ba02dfbc0a_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_76ba02dfbc0a_39 499999, check_76ba02dfbc0a_39 500000, check_76ba02dfbc0a_39 3000000, check_76ba02dfbc0a_39 3000001) =
    (false, true, true, false) := by decide

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文
第四十条　违反本条例第二十六条第一款规定，阻挠供水企业维修供水设施的，由供水行政主管部门责令改正，对个人处以五百元以上三千元以下罚款，对单位处以三千元以上一万元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_76ba02dfbc0a_40 := inBand 50000 300000
theorem rule_76ba02dfbc0a_40 (fen : Nat) :
    check_76ba02dfbc0a_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_76ba02dfbc0a_40 49999, check_76ba02dfbc0a_40 50000, check_76ba02dfbc0a_40 300000, check_76ba02dfbc0a_40 300001) =
    (false, true, true, false) := by decide

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文
第四十一条　违反本条例第三十四条规定，供水企业未按照规定处理用户投诉的，由供水行政主管部门责令限期改正，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_76ba02dfbc0a_41 := inBand 100000 1000000
theorem rule_76ba02dfbc0a_41 (fen : Nat) :
    check_76ba02dfbc0a_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_76ba02dfbc0a_41 99999, check_76ba02dfbc0a_41 100000, check_76ba02dfbc0a_41 1000000, check_76ba02dfbc0a_41 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第四十二条（节选）　本市行政区域内供水、用水及其相关活动的监督和管理，涉及节约用水的，依照节约用水有关法律、法规执行。
完整前件与适用依据分支
-/
def check_76ba02dfbc0a_42 : Rule :=
  ⟨"本市行政区域内供水、用水及其相关活动的监督和管理，涉及节约用水的", "依照节约用水有关法律、法规执行", .referral⟩
theorem rule_76ba02dfbc0a_42 (e : Evidence) :
    applyRule check_76ba02dfbc0a_42 e = result check_76ba02dfbc0a_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76ba02dfbc0a_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76ba02dfbc0a_42.response = .yes :=
  triggered_iff check_76ba02dfbc0a_42 e
example : tests check_76ba02dfbc0a_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第四十三条（节选）　本条例所称管道直饮水，是指以公共供水为原料，经深度净化处理，通过管网供给用户直接饮用的优质水。
术语与末尾属类同一对象核对
-/
def check_76ba02dfbc0a_43 : Rule :=
  ⟨"管道直饮水", "以公共供水为原料，经深度净化处理，通过管网供给用户直接饮用", "优质水", none⟩
theorem rule_76ba02dfbc0a_43 (e : Evidence) :
    positive (review check_76ba02dfbc0a_43 e) ↔ confirmed check_76ba02dfbc0a_43 e :=
  positive_iff check_76ba02dfbc0a_43 e
example : tests check_76ba02dfbc0a_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《苏州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d65ea1e2012c
原文节选
第四十四条（节选）　本条例自2021年3月22日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76ba02dfbc0a_44 := reached 20210322
theorem rule_76ba02dfbc0a_44 (d : Nat) (h : check_76ba02dfbc0a_44 d) (later : Nat) (le : d ≤ later) :
    check_76ba02dfbc0a_44 later := reached_later h le
example : ¬ check_76ba02dfbc0a_44 20210321 ∧ check_76ba02dfbc0a_44 20210322 := by
  unfold check_76ba02dfbc0a_44 reached
  decide

end LocalLaw.Supplement
