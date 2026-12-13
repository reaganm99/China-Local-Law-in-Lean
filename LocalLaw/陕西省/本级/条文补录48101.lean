import LocalLaw.Alternatives
import LocalLaw.ApplicationRoutes
import LocalLaw.Authorizations
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Communications
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Designations
import LocalLaw.Directions
import LocalLaw.Discretion
import LocalLaw.EnumeratedTests
import LocalLaw.GovernmentLevels
import LocalLaw.Guidance
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.Mandates
import LocalLaw.MixedConduct
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.OptionRoutes
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyMeasures
import LocalLaw.Procedure
import LocalLaw.Reach
import LocalLaw.ReferencedActs
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.StatedAims
import LocalLaw.TwinClauses

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第一条（节选）　为了优化生育政策，实现人口与经济、社会、资源、环境协调发展，推行计划生育，维护公民的合法权益，促进家庭幸福、民族繁荣与社会进步，根据《中华人民共和国人口与计划生育法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f59391b5954b_1 : Rule :=
  ⟨"优化生育政策", "实现人口与经济、社会、资源、环境协调发展", ["推行计划生育", "维护公民的合法权益", "促进家庭幸福、民族繁荣与社会进步"], (some "根据《中华人民共和国人口与计划生育法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f59391b5954b_1 (e : Evidence) :
    review check_f59391b5954b_1 e = .allSupported ↔ aligned check_f59391b5954b_1 e :=
  allSupported_iff check_f59391b5954b_1 e
example : tests check_f59391b5954b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第二条（节选）　本条例适用于户籍或者居住地在本省行政区域内的公民以及本省行政区域内的法人和其他组织。
直接适用与事项核对
-/
def check_f59391b5954b_2 : Rule :=
  ⟨none, "户籍或者居住地在本省行政区域内的公民以及本省行政区域内的法人和其他组织", .direct, "本条例", false⟩
theorem rule_f59391b5954b_2 (e : Evidence) :
    review check_f59391b5954b_2 e = expected check_f59391b5954b_2 ↔ applies check_f59391b5954b_2 e :=
  conclusion_iff check_f59391b5954b_2 e
example : tests check_f59391b5954b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第三条（节选）　本省采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构,促进人口长期均衡发展。
工作措施与目标分列核对
-/
def check_f59391b5954b_3 : Rule :=
  ⟨"本省", ["采取"], "综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构,促进人口长期均衡发展"⟩
theorem rule_f59391b5954b_3 (e : Evidence) (f : String → Fact) :
    ((review check_f59391b5954b_3 e).1 = .recorded ↔
      check_f59391b5954b_3.verbs ≠ [] ∧ e.scope check_f59391b5954b_3.context = .yes ∧
      e.sameSubject check_f59391b5954b_3.subject = .yes ∧
      ∀ v ∈ check_f59391b5954b_3.verbs, e.measure v check_f59391b5954b_3.subject = .yes) ∧
    review check_f59391b5954b_3 {e with outcome := f} = ((review check_f59391b5954b_3 e).1, f check_f59391b5954b_3.subject) :=
  ⟨recorded_iff check_f59391b5954b_3 e, outcome_independent check_f59391b5954b_3 e f⟩
example : tests check_f59391b5954b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第四条（节选）　各级人民政府领导本行政区域内的人口与计划生育工作，加强行政执法和服务队伍建设，健全基层服务管理网络，保障经费投入，建立工作协调机制和信息通报制度，保障人口与计划生育法律、法规的实施。
指定主体实际经办的核对
-/
def check_f59391b5954b_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导本行政区域内的人口与计划生育工作，加强行政执法和服务队伍建设，健全基层服务管理网络，保障经费投入，建立工作协调机制和信息通报制度，保障人口与计划生育法律、法规的实施", .routine⟩
theorem rule_f59391b5954b_4 (e : Evidence) :
    completed check_f59391b5954b_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f59391b5954b_4.scope = .yes ∧
    e.identity check_f59391b5954b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f59391b5954b_4.office check_f59391b5954b_4.task = .yes ∧
    e.recorded check_f59391b5954b_4.office check_f59391b5954b_4.task = .yes ∧ routeCheck check_f59391b5954b_4.route e = .yes :=
  completed_iff check_f59391b5954b_4 e
example : tests check_f59391b5954b_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第五条（节选）　县级以上人民政府其他有关部门在各自的职责范围内，负责相关的人口与计划生育工作。
职责分工事项
-/
def check_f59391b5954b_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责相关的人口与计划生育工作"⟩
theorem rule_f59391b5954b_5 (x : Record) :
    assess check_f59391b5954b_5 x = .missing ↔
      x.inScope check_f59391b5954b_5.office check_f59391b5954b_5.matter = .yes ∧
      allocation check_f59391b5954b_5 x = .yes ∧ x.performed check_f59391b5954b_5.office check_f59391b5954b_5.matter = .no :=
  missing_iff _ _
example : tests check_f59391b5954b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第十八条（节选）　市场监督管理部门、药品监督管理部门按照各自职责加强对营利性托育机构和计划生育药品、药具、器械监督管理。
职责分工事项
-/
def check_f59391b5954b_18 : Rule := ⟨.allocated, "市场监督管理部门、药品监督管理部门", "加强对营利性托育机构和计划生育药品、药具、器械监督管理"⟩
theorem rule_f59391b5954b_18 (x : Record) :
    assess check_f59391b5954b_18 x = .missing ↔
      x.inScope check_f59391b5954b_18.office check_f59391b5954b_18.matter = .yes ∧
      allocation check_f59391b5954b_18 x = .yes ∧ x.performed check_f59391b5954b_18.office check_f59391b5954b_18.matter = .no :=
  missing_iff _ _
example : tests check_f59391b5954b_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第十九条（节选）　县级以上人民政府公安、人力资源社会保障、住房城乡建设、水利、农业农村、林业、医疗保障等部门在各自职责范围内，做好人口与计划生育有关工作。
职责分工事项
-/
def check_f59391b5954b_19 : Rule := ⟨.allocated, "县级以上人民政府公安、人力资源社会保障、住房城乡建设、水利、农业农村、林业、医疗保障等部门", "做好人口与计划生育有关工作"⟩
theorem rule_f59391b5954b_19 (x : Record) :
    assess check_f59391b5954b_19 x = .missing ↔
      x.inScope check_f59391b5954b_19.office check_f59391b5954b_19.matter = .yes ∧
      allocation check_f59391b5954b_19 x = .yes ∧ x.performed check_f59391b5954b_19.office check_f59391b5954b_19.matter = .no :=
  missing_iff _ _
example : tests check_f59391b5954b_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、计划生育协会等社会团体、企业事业单位、村（居）民委员会和公民应当协助人民政府开展人口与计划生育工作。
协助职责核对
-/
def check_f59391b5954b_6 : Rule := ⟨"工会、共产主义青年团、妇女联合会、计划生育协会等社会团体、企业事业单位、村（居）民委员会和公民", .assistance, "协助", "人民政府开展人口与计划生育工作"⟩
theorem rule_f59391b5954b_6 (e : Evidence) :
    review check_f59391b5954b_6 e = .met ↔ fulfilled check_f59391b5954b_6 e :=
  met_iff check_f59391b5954b_6 e
example : tests check_f59391b5954b_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第七条（节选）　各级人民政府及其工作人员在人口与计划生育工作中应当依法行政，严格规范公正文明执法，不得侵犯公民的合法权益。
对应履行行为与禁止行为
-/
def check_f59391b5954b_7 : Rule :=
  ⟨"各级人民政府及其工作人员在人口与计划生育工作中", "依法行政，严格规范公正文明执法", "侵犯公民的合法权益"⟩
theorem rule_f59391b5954b_7 (e : Evidence) :
    (review check_f59391b5954b_7 e = .bothMet ↔
      e.scope check_f59391b5954b_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f59391b5954b_7.required = .yes ∧ e.occurred check_f59391b5954b_7.forbidden = .no) ∧
    (review check_f59391b5954b_7 e = .bothFailed ↔
      e.scope check_f59391b5954b_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f59391b5954b_7.required = .no ∧ e.occurred check_f59391b5954b_7.forbidden = .yes) :=
  outcomes check_f59391b5954b_7 e
example : tests check_f59391b5954b_7 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第八条（节选）　各级人民政府对在人口与计划生育工作中作出显著成绩的单位和个人，以及长期在基层从事人口与计划生育工作的人员，应当按照有关规定予以表彰和奖励。
依指定依据办理
-/
def check_f59391b5954b_8 : Rule := ⟨.basis, "各级人民政府对在人口与计划生育工作中作出显著成绩的单位和个人，以及长期在基层从事人口与计划生育工作的人员，", "按照有关规定", "予以表彰和奖励"⟩
theorem rule_f59391b5954b_8 (e : Evidence) :
    review check_f59391b5954b_8 e = .complete ↔ fulfilled check_f59391b5954b_8 e :=
  complete_iff check_f59391b5954b_8 e
example : tests check_f59391b5954b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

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

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第九条（节选）　县级以上人民政府应当根据国家和上一级人民政府人口发展规划，结合当地实际情况，科学编制本行政区域的人口发展规划，并纳入国民经济和社会发展规划。
县级以上职责
-/
def check_f59391b5954b_9 : Rule := ⟨.countyUp, "县级以上人民政府", "根据国家和上一级人民政府人口发展规划，结合当地实际情况，科学编制本行政区域的人口发展规划，并纳入国民经济和社会发展规划", false⟩
theorem rule_f59391b5954b_9 (xs : List Entry) :
    review check_f59391b5954b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_9 x :=
  witness _ _
example : tests check_f59391b5954b_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第十五条（节选）　县级以上人民政府教育部门和教育机构应当加强人口与计划生育国情教育，开展生理卫生教育、青春期教育和性健康教育，推进教育公平与优质教育资源供给，减轻家庭教育负担。
县级以上职责
-/
def check_f59391b5954b_15 : Rule := ⟨.countyUp, "县级以上人民政府教育部门和教育机构", "加强人口与计划生育国情教育，开展生理卫生教育、青春期教育和性健康教育，推进教育公平与优质教育资源供给，减轻家庭教育负担", false⟩
theorem rule_f59391b5954b_15 (xs : List Entry) :
    review check_f59391b5954b_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_15 x :=
  witness _ _
example : tests check_f59391b5954b_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第十六条（节选）　县级以上人民政府统计部门应当做好人口普查和年度出生人口抽样调查并加强人口动态监测分析。
县级以上职责
-/
def check_f59391b5954b_16 : Rule := ⟨.countyUp, "县级以上人民政府统计部门", "做好人口普查和年度出生人口抽样调查并加强人口动态监测分析", false⟩
theorem rule_f59391b5954b_16 (xs : List Entry) :
    review check_f59391b5954b_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_16 x :=
  witness _ _
example : tests check_f59391b5954b_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第十七条（节选）　县级以上人民政府乡村振兴部门应当把计划生育困难家庭列为优先帮扶对象，在资金、项目、技术服务等方面提供相应支持。
县级以上职责
-/
def check_f59391b5954b_17 : Rule := ⟨.countyUp, "县级以上人民政府乡村振兴部门", "把计划生育困难家庭列为优先帮扶对象，在资金、项目、技术服务等方面提供相应支持", false⟩
theorem rule_f59391b5954b_17 (xs : List Entry) :
    review check_f59391b5954b_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_17 x :=
  witness _ _
example : tests check_f59391b5954b_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第二十条（节选）　县级以上人民政府应当建立人口服务信息通报制度，依托人口基础信息数据库，实现教育、公安、民政、卫生健康、医保、社保等方面的信息共享。
县级以上职责
-/
def check_f59391b5954b_20 : Rule := ⟨.countyUp, "县级以上人民政府", "建立人口服务信息通报制度，依托人口基础信息数据库，实现教育、公安、民政、卫生健康、医保、社保等方面的信息共享", false⟩
theorem rule_f59391b5954b_20 (xs : List Entry) :
    review check_f59391b5954b_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_20 x :=
  witness _ _
example : tests check_f59391b5954b_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第三十一条（节选）　县级以上人民政府卫生健康主管部门应当指导医疗卫生机构做好医学咨询、医学检查、生殖保健和技术服务，预防出生缺陷的发生。
县级以上职责
-/
def check_f59391b5954b_31 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "指导医疗卫生机构做好医学咨询、医学检查、生殖保健和技术服务，预防出生缺陷的发生", false⟩
theorem rule_f59391b5954b_31 (xs : List Entry) :
    review check_f59391b5954b_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_31 x :=
  witness _ _
example : tests check_f59391b5954b_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第四十六条（节选）　县级以上人民政府应当综合采取规划、土地、财政、教育、住房、人才、就业等支持措施，减轻家庭生育、养育、教育负担。
县级以上职责
-/
def check_f59391b5954b_46 : Rule := ⟨.countyUp, "县级以上人民政府", "综合采取规划、土地、财政、教育、住房、人才、就业等支持措施，减轻家庭生育、养育、教育负担", false⟩
theorem rule_f59391b5954b_46 (xs : List Entry) :
    review check_f59391b5954b_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_46 x :=
  witness _ _
example : tests check_f59391b5954b_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第四十七条（节选）　县级以上人民政府应当将婴幼儿照护服务纳入当地经济社会发展规划，加强普惠托育服务体系建设，提高婴幼儿家庭获得服务的可及性和公平性。
县级以上职责
-/
def check_f59391b5954b_47 : Rule := ⟨.countyUp, "县级以上人民政府", "将婴幼儿照护服务纳入当地经济社会发展规划，加强普惠托育服务体系建设，提高婴幼儿家庭获得服务的可及性和公平性", false⟩
theorem rule_f59391b5954b_47 (xs : List Entry) :
    review check_f59391b5954b_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_47 x :=
  witness _ _
example : tests check_f59391b5954b_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第四十八条（节选）　县级以上人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施，加强社区托育服务设施建设。
县级以上职责
-/
def check_f59391b5954b_48 : Rule := ⟨.countyUp, "县级以上人民政府", "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施，加强社区托育服务设施建设", false⟩
theorem rule_f59391b5954b_48 (xs : List Entry) :
    review check_f59391b5954b_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_48 x :=
  witness _ _
example : tests check_f59391b5954b_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第四十九条（节选）　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力。
县级以上职责
-/
def check_f59391b5954b_49 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力", false⟩
theorem rule_f59391b5954b_49 (xs : List Entry) :
    review check_f59391b5954b_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_49 x :=
  witness _ _
example : tests check_f59391b5954b_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第五十条（节选）　县级以上人民政府应当推进普惠性幼儿园和城镇小区配套幼儿园建设，加强优质教育资源供给，促进义务教育资源均衡发展和城乡一体化建设。
县级以上职责
-/
def check_f59391b5954b_50 : Rule := ⟨.countyUp, "县级以上人民政府", "推进普惠性幼儿园和城镇小区配套幼儿园建设，加强优质教育资源供给，促进义务教育资源均衡发展和城乡一体化建设", false⟩
theorem rule_f59391b5954b_50 (xs : List Entry) :
    review check_f59391b5954b_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_50 x :=
  witness _ _
example : tests check_f59391b5954b_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第十条（节选）　人口与计划生育工作应当作为考核各级人民政府及其部门和相关单位负责人工作实绩的重要内容。
应为事项正反记录核对
-/
def check_f59391b5954b_10 : Rule :=
  ⟨"人口与计划生育工作", .duty, "作为考核各级人民政府及其部门和相关单位负责人工作实绩的重要内容"⟩
theorem rule_f59391b5954b_10 (e : Evidence) :
    (review check_f59391b5954b_10 e = present check_f59391b5954b_10.mode ↔ eligible check_f59391b5954b_10 e ∧
      e.confirms check_f59391b5954b_10.conduct = .yes ∧ e.refutes check_f59391b5954b_10.conduct = .no) ∧
    (review check_f59391b5954b_10 e = absent check_f59391b5954b_10.mode ↔ eligible check_f59391b5954b_10 e ∧
      e.confirms check_f59391b5954b_10.conduct = .no ∧ e.refutes check_f59391b5954b_10.conduct = .yes) ∧
    (review check_f59391b5954b_10 e = .conflict ↔ eligible check_f59391b5954b_10 e ∧
      e.confirms check_f59391b5954b_10.conduct = .yes ∧ e.refutes check_f59391b5954b_10.conduct = .yes) :=
  outcomes check_f59391b5954b_10 e
example : tests check_f59391b5954b_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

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

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第十一条（节选）　各级人民政府应当将人口与计划生育经费列入本级财政预算，保障人口与计划生育工作经费。
各级职责
-/
def check_f59391b5954b_11 : Rule := ⟨.localLevels, "各级人民政府", "将人口与计划生育经费列入本级财政预算，保障人口与计划生育工作经费", false⟩
theorem rule_f59391b5954b_11 (xs : List Entry) :
    review check_f59391b5954b_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_11 x :=
  witness _ _
example : tests check_f59391b5954b_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第三十四条（节选）　各级人民政府应当采取措施，健全出生缺陷防治网络，落实出生缺陷三级预防措施，做好出生缺陷患儿基本医疗和康复救助工作。
各级职责
-/
def check_f59391b5954b_34 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，健全出生缺陷防治网络，落实出生缺陷三级预防措施，做好出生缺陷患儿基本医疗和康复救助工作", false⟩
theorem rule_f59391b5954b_34 (xs : List Entry) :
    review check_f59391b5954b_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_34 x :=
  witness _ _
example : tests check_f59391b5954b_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第十二条（节选）　县级以上人民政府卫生健康主管部门的具体职责是：（一）执行人口与计划生育法律、法规，开展宣传、教育和培训工作；（二）拟订人口与计划生育实施方案并负责实施日常工作；（三）监督检查人口与计划生育目标责任制的执行情况；（四）组织建立计划生育奖励和社会保障、计划生育特殊家庭扶助和促进计划生育家庭发展的机制，并进行监督检查；（五）负责协调推进有关部门、社会团体履行计划生育工作相关职责，做好计划生育政策与相关经济社会政策的衔接；（六）制定和组织实施优生优育的政策措施，降低出生缺陷发生率；（七）组织、指导、监督、管理计划生育服务工作，组织开展孕前检查、产前检查、母婴保健、生殖健康等服务，组织有关计划生育的医学鉴定、事故鉴定；（八）组织实施促进出生人口性别平衡的政策措施；（九）负责人口与计划生育信息统计以及动态监测工作；（十）负责托育机构备案管理工作，加强对托育机构的监督管理；（十一）其他有关人口与计划生育工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_f59391b5954b_12 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门的具体职责是：", .role, ["执行人口与计划生育法律、法规，开展宣传、教育和培训工作", "拟订人口与计划生育实施方案并负责实施日常工作", "监督检查人口与计划生育目标责任制的执行情况", "组织建立计划生育奖励和社会保障、计划生育特殊家庭扶助和促进计划生育家庭发展的机制，并进行监督检查", "负责协调推进有关部门、社会团体履行计划生育工作相关职责，做好计划生育政策与相关经济社会政策的衔接", "制定和组织实施优生优育的政策措施，降低出生缺陷发生率", "组织、指导、监督、管理计划生育服务工作，组织开展孕前检查、产前检查、母婴保健、生殖健康等服务，组织有关计划生育的医学鉴定、事故鉴定", "组织实施促进出生人口性别平衡的政策措施", "负责人口与计划生育信息统计以及动态监测工作", "负责托育机构备案管理工作，加强对托育机构的监督管理", "其他有关人口与计划生育工作"]⟩
theorem rule_f59391b5954b_12 (e : Evidence) :
    confirmed check_f59391b5954b_12 e = true ↔ e.sameCase = true ∧ e.common check_f59391b5954b_12.head = .yes ∧
      (∃ s ∈ check_f59391b5954b_12.items, matched check_f59391b5954b_12 e s = true) ∧
      (requiresAll check_f59391b5954b_12.mode = true → ∀ s ∈ check_f59391b5954b_12.items, accounted check_f59391b5954b_12 e s = true) :=
  confirmed_iff check_f59391b5954b_12 e
set_option maxRecDepth 4096 in
example : tests check_f59391b5954b_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第十三条（节选）　县级以上人民政府发展改革部门负责拟订人口发展战略、规划和人口政策，研究提出人口与经济、社会、资源、环境协调可持续发展，以及统筹促进人口长期均衡发展的政策建议，统筹安排人口与计划生育事业、托育服务基本建设项目和资金计划。
层级职责核对
-/
def check_f59391b5954b_13 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "发展改革部门"), false, .assignment, "拟订人口发展战略、规划和人口政策，研究提出人口与经济、社会、资源、环境协调可持续发展，以及统筹促进人口长期均衡发展的政策建议，统筹安排人口与计划生育事业、托育服务基本建设项目和资金计划"⟩
theorem rule_f59391b5954b_13 (e : Evidence) :
    review check_f59391b5954b_13 e = .differentLevel ↔
    (e check_f59391b5954b_13).area = .yes ∧ ∃ k, (e check_f59391b5954b_13).category = some k ∧
      k ∉ check_f59391b5954b_13.named := other_level_iff check_f59391b5954b_13 e
example : tests check_f59391b5954b_13 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第十四条（节选）　县级以上人民政府民政部门应当结合婚姻登记配合有关部门进行婚前医学检查的宣传教育，配合有关部门查处遗弃婴儿等违法行为，安置符合条件的被遗弃婴儿，做好计划生育困难家庭的社会救助和养老有关工作，加强对非营利性托育机构登记和监督管理，将托育服务纳入城乡社区服务范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f59391b5954b_14 : Rule :=
  ⟨"县级以上人民政府民政部门", "县级以上人民政府民政部门", "", "结合婚姻登记配合有关部门进行婚前医学检查的宣传教育，配合有关部门查处遗弃婴儿等违法行为，安置符合条件的被遗弃婴儿，做好计划生育困难家庭的社会救助和养老有关工作，加强对非营利性托育机构登记和监督管理，将托育服务纳入城乡社区服务范围", .duty⟩
theorem rule_f59391b5954b_14 (e : Evidence) :
    review check_f59391b5954b_14 e = outcome check_f59391b5954b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f59391b5954b_14.context = .yes ∧ e.party check_f59391b5954b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f59391b5954b_14.action = .yes ∧ qualification check_f59391b5954b_14 e = .yes :=
  review_iff check_f59391b5954b_14 e
example : tests check_f59391b5954b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第二十九条（节选）　患有不孕（育）症的夫妻选择人类辅助生殖技术生育子女的，应当由患者夫妻做出符合计划生育政策的书面承诺，在经批准开展人类辅助生殖技术的医疗卫生机构接受治疗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f59391b5954b_29 : Rule :=
  ⟨"患有不孕（育）症的夫妻选择人类辅助生殖技术生育子女的，", "本分句依上下文确定的适用主体", "", "由患者夫妻做出符合计划生育政策的书面承诺，在经批准开展人类辅助生殖技术的医疗卫生机构接受治疗", .duty⟩
theorem rule_f59391b5954b_29 (e : Evidence) :
    review check_f59391b5954b_29 e = outcome check_f59391b5954b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f59391b5954b_29.context = .yes ∧ e.party check_f59391b5954b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f59391b5954b_29.action = .yes ∧ qualification check_f59391b5954b_29 e = .yes :=
  review_iff check_f59391b5954b_29 e
example : tests check_f59391b5954b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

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

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第二十一条（节选）　村（居）民委员会应当依法做好计划生育工作，协助政府有关部门开展人口与计划生育服务。
村居委员会职责
-/
def check_f59391b5954b_21 : Rule := ⟨.committees, "村（居）民委员会", "依法做好计划生育工作，协助政府有关部门开展人口与计划生育服务", false⟩
theorem rule_f59391b5954b_21 (xs : List Entry) :
    review check_f59391b5954b_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f59391b5954b_21 x :=
  witness _ _
example : tests check_f59391b5954b_21 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第二十二条（节选）　机关、社会团体、企业事业单位应当做好本单位计划生育工作，保障工作经费。
并列两项任务
-/
def check_f59391b5954b_22 : Rule := ⟨"机关、社会团体、企业事业单位", "做好本单位计划生育工作", "保障工作经费", []⟩
theorem rule_f59391b5954b_22 (x : Record) :
    review check_f59391b5954b_22 x = .missing ↔ gap check_f59391b5954b_22 x :=
  missing_iff check_f59391b5954b_22 x
example : tests check_f59391b5954b_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第三十七条（节选）　基层医疗卫生机构和基层计划生育服务组织应当做好育龄人群避孕药具免费发放工作，提供相关避孕节育知识的宣传咨询和技术指导服务；
并列两项任务
-/
def check_f59391b5954b_37 : Rule := ⟨"基层医疗卫生机构和基层计划生育服务组织", "做好育龄人群避孕药具免费发放工作", "提供相关避孕节育知识的宣传咨询和技术指导服务", []⟩
theorem rule_f59391b5954b_37 (x : Record) :
    review check_f59391b5954b_37 x = .missing ↔ gap check_f59391b5954b_37 x :=
  missing_iff check_f59391b5954b_37 x
example : tests check_f59391b5954b_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第二十三条（节选）　县（市、区）和乡（镇）、街道、村（社区）以及企业事业单位可以依法成立计划生育协会，协助做好人口与计划生育工作。
许可条件与完整事项
-/
def check_f59391b5954b_23 : Rule := ⟨.may, none, some "县（市、区）和乡（镇）、街道、村（社区）以及企业事业单位", .none, "依法成立计划生育协会，协助做好人口与计划生育工作"⟩
theorem rule_f59391b5954b_23 (e : Evidence) :
    review check_f59391b5954b_23 e = .allowed ↔ established check_f59391b5954b_23 e :=
  established_iff check_f59391b5954b_23 e
example : tests check_f59391b5954b_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第二十四条（节选）　公民有生育的权利和依法实行计划生育的义务，夫妻双方在实行计划生育中负有共同的责任。
制度和政策行动的记录与成效分核
-/
def check_f59391b5954b_24 : Rule :=
  ⟨"公民有生育的权利和依法", ["实行"], "计划生育的义务，夫妻双方在实行计划生育中负有共同的责任"⟩
theorem rule_f59391b5954b_24 (e : Evidence) (f : String → Fact) :
    ((review check_f59391b5954b_24 e).1 = .recorded ↔
      check_f59391b5954b_24.verbs ≠ [] ∧ e.scope check_f59391b5954b_24.context = .yes ∧
      e.sameSubject check_f59391b5954b_24.subject = .yes ∧
      ∀ v ∈ check_f59391b5954b_24.verbs, e.measure v check_f59391b5954b_24.subject = .yes) ∧
    review check_f59391b5954b_24 {e with outcome := f} = ((review check_f59391b5954b_24 e).1, f check_f59391b5954b_24.subject) :=
  ⟨recorded_iff check_f59391b5954b_24 e, outcome_independent check_f59391b5954b_24 e f⟩
example : tests check_f59391b5954b_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第二十五条（节选）　提倡适龄婚育、优生优育，一对夫妻可以生育三个子女。
可选行为记录
-/
def check_f59391b5954b_25 : Rule :=
  ⟨"提倡适龄婚育、优生优育，一对夫妻", "生育三个子女", .ordinary⟩
theorem rule_f59391b5954b_25 (e : Evidence) :
    (review check_f59391b5954b_25 e = success check_f59391b5954b_25.mode ↔
      e.scope check_f59391b5954b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f59391b5954b_25 e = .yes ∧ e.actionRecord check_f59391b5954b_25.action = .yes) ∧
    (review check_f59391b5954b_25 e = .unused ↔
      e.scope check_f59391b5954b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f59391b5954b_25 e, unused_iff check_f59391b5954b_25 e⟩
example : tests check_f59391b5954b_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第三十二条（节选）　育龄夫妻可以自主选择避孕节育措施，预防和减少非意愿妊娠。
可选行为记录
-/
def check_f59391b5954b_32 : Rule :=
  ⟨"育龄夫妻", "自主选择避孕节育措施，预防和减少非意愿妊娠", .ordinary⟩
theorem rule_f59391b5954b_32 (e : Evidence) :
    (review check_f59391b5954b_32 e = success check_f59391b5954b_32.mode ↔
      e.scope check_f59391b5954b_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f59391b5954b_32 e = .yes ∧ e.actionRecord check_f59391b5954b_32.action = .yes) ∧
    (review check_f59391b5954b_32 e = .unused ↔
      e.scope check_f59391b5954b_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f59391b5954b_32 e, unused_iff check_f59391b5954b_32 e⟩
example : tests check_f59391b5954b_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第二十六条（节选）　夫妻一方为本省户籍，另一方为其他省、自治区、直辖市户籍的，生育政策按照有利于当事人的原则适用。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f59391b5954b_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "夫妻一方为本省户籍，另一方为其他省、自治区、直辖市户籍的" && !excepted && true then some "生育政策按照有利于当事人的原则适用" else none
theorem rule_f59391b5954b_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f59391b5954b_26 s c e stage).isSome = true ↔
    s = true ∧ c "夫妻一方为本省户籍，另一方为其他省、自治区、直辖市户籍的" = true ∧ e = false := by
  simp [check_f59391b5954b_26, and_assoc, apply_ite Option.isSome]
example : check_f59391b5954b_26 true (fun _ => true) false 0 = some "生育政策按照有利于当事人的原则适用" := rfl
example : check_f59391b5954b_26 true (fun _ => false) false 0 = none := rfl
example : check_f59391b5954b_26 true (fun _ => true) true 0 = none := rfl
example : check_f59391b5954b_26 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第二十七条（节选）　夫妻生育子女的，应当在怀孕后至孩子出生六个月之内，告知双方所在单位或者村（居）民委员会，并在夫妻一方单位、户籍所在地或者居住地乡（镇）人民政府、街道办事处进行生育登记，乡（镇）人民政府、街道办事处可以委托村（居）民委员会办理生育登记。
义务和选项分句分别核对
-/
def check_f59391b5954b_27 : Rule :=
  ⟨⟨"夫妻生育子女的，", .duty, "在怀孕后至孩子出生六个月之内，告知双方所在单位或者村（居）民委员会，并在夫妻一方单位、户籍所在地或者居住地乡（镇）人民政府、街道办事处进行生育登记"⟩, ⟨"乡（镇）人民政府、街道办事处", .option, "委托村（居）民委员会办理生育登记"⟩⟩
theorem rule_f59391b5954b_27 (a b : Evidence) :
    verified check_f59391b5954b_27.first a (review check_f59391b5954b_27 a b).1 ∧
    verified check_f59391b5954b_27.second b (review check_f59391b5954b_27 a b).2 :=
  verified_pair check_f59391b5954b_27 a b
example : tests check_f59391b5954b_27 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文
第二十八条　有下列情形之一再生育的，认定为不符合政策生育：
（一）弃婴、溺婴等或者遗弃、虐待、拒绝抚养子女的；
（二）因非医学需要选择性别终止妊娠的；
（三）规避法律、法规将自己生育的子女送别人抚养的；
（四）其他不符合政策生育的情形。
任一情形 · 「有下列情形之一再生育的，认定为不符合政策生育：」
-/
def check_f59391b5954b_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f59391b5954b_28 (x1 x2 x3 x4 : Bool) :
    check_f59391b5954b_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f59391b5954b_28, and_assoc]
example : (check_f59391b5954b_28 false false false false, check_f59391b5954b_28 false false false true, check_f59391b5954b_28 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第三十条（节选）　鼓励办理结婚登记的双方进行婚前医学检查。
鼓励事项
-/
def check_f59391b5954b_30 : Rule := ⟨.encourage, "", none, "办理结婚登记的双方进行婚前医学检查"⟩
theorem rule_f59391b5954b_30 (e : Evidence) (c : Claim) :
    review check_f59391b5954b_30 e c = .matchesText ↔ applies check_f59391b5954b_30 e c :=
  matches_iff check_f59391b5954b_30 e c
example : tests check_f59391b5954b_30 .encouraged =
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

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第三十三条（节选）　禁止歧视、虐待生育女婴的妇女和不育的妇女。
直接禁止行为
-/
def check_f59391b5954b_33 : Rule := ⟨.direct, "", "", "歧视、虐待生育女婴的妇女和不育的妇女"⟩
theorem rule_f59391b5954b_33 (e : Evidence) :
    review check_f59391b5954b_33 e = .conflict ↔ conflictFacts check_f59391b5954b_33 e :=
  conflict_iff check_f59391b5954b_33 e
example : tests check_f59391b5954b_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第三十五条（节选）　禁止不具备资质的单位和不具备资格的个人施行计划生育手术。
直接禁止行为
-/
def check_f59391b5954b_35 : Rule := ⟨.direct, "", "", "不具备资质的单位和不具备资格的个人施行计划生育手术"⟩
theorem rule_f59391b5954b_35 (e : Evidence) :
    review check_f59391b5954b_35 e = .conflict ↔ conflictFacts check_f59391b5954b_35 e :=
  conflict_iff check_f59391b5954b_35 e
example : tests check_f59391b5954b_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第三十六条（节选）　禁止倒卖、变卖、销售国家提供的免费避孕药具。
直接禁止行为
-/
def check_f59391b5954b_36 : Rule := ⟨.direct, "", "", "倒卖、变卖、销售国家提供的免费避孕药具"⟩
theorem rule_f59391b5954b_36 (e : Evidence) :
    review check_f59391b5954b_36 e = .conflict ↔ conflictFacts check_f59391b5954b_36 e :=
  conflict_iff check_f59391b5954b_36 e
example : tests check_f59391b5954b_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第四十四条（节选）　药品生产、批发企业不得将终止妊娠药品销售给未获得施行终止妊娠手术资格的机构和个人。
直接禁止行为
-/
def check_f59391b5954b_44 : Rule := ⟨.direct, "药品生产、批发企业", "", "将终止妊娠药品销售给未获得施行终止妊娠手术资格的机构和个人"⟩
theorem rule_f59391b5954b_44 (e : Evidence) :
    review check_f59391b5954b_44 e = .conflict ↔ conflictFacts check_f59391b5954b_44 e :=
  conflict_iff check_f59391b5954b_44 e
example : tests check_f59391b5954b_44 =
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

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第三十八条（节选）　医疗卫生机构在计划生育服务过程中发生事故、发现计划生育手术并发症和计划生育药具不良反应的，应当及时采取救助措施，并按照规定向卫生健康主管部门报告。
条件下的两项义务
-/
def check_f59391b5954b_38 : Branch := ⟨.dd, "医疗卫生机构在计划生育服务过程中发生事故、发现计划生育手术并发症和计划生育药具不良反应的", "", "及时采取救助措施", "按照规定向卫生健康主管部门报告"⟩
theorem rule_f59391b5954b_38 (e) :
    evaluate check_f59391b5954b_38 e = .opposed ↔ Violated check_f59391b5954b_38 e :=
  conflict_iff _ _
example : tests check_f59391b5954b_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第三十九条（节选）　医疗卫生机构应当将免费服务项目予以公示。
公示公开要求
-/
def check_f59391b5954b_39 : Rule := ⟨"医疗卫生机构", none, "将免费服务项目", some "予以", .publish, "公示", ""⟩
theorem rule_f59391b5954b_39 (e : Evidence) :
    review check_f59391b5954b_39 e = .missing ↔ gap check_f59391b5954b_39 e :=
  gap_iff check_f59391b5954b_39 e
example : tests check_f59391b5954b_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第四十条（节选）　实行孕前优生健康检查、孕产妇健康管理、产前筛查和新生儿疾病筛查等公共卫生服务，实施妇女健康促进项目，所需费用由各级人民政府承担。
办理管理主体
-/
def check_f59391b5954b_40 : Rule := ⟨"实行孕前优生健康检查、孕产妇健康管理、产前筛查和新生儿疾病筛查等公共卫生服务，实施妇女健康促进项目，所需费用", "各级人民政府", .administer, "承担", false, false⟩
theorem rule_f59391b5954b_40 (e : Evidence) :
    review check_f59391b5954b_40 e = .missing ↔ gap check_f59391b5954b_40 e :=
  gap_iff check_f59391b5954b_40 e
example : tests check_f59391b5954b_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第四十一条（节选）　在国家提倡一对夫妻生育一个子女期间的独生子女发生意外伤残失去劳动能力或者死亡的家庭生育子女的，可以免费享受一次人类辅助生殖技术服务，所需经费由省财政承担。
分句明示条件·完整前件与可选分支
-/
def check_f59391b5954b_41 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间的独生子女发生意外伤残失去劳动能力或者死亡的家庭生育子女的", "可以免费享受一次人类辅助生殖技术服务，所需经费由省财政承担", .option⟩
theorem rule_f59391b5954b_41 (e : Evidence) :
    applyRule check_f59391b5954b_41 e = result check_f59391b5954b_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f59391b5954b_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f59391b5954b_41.response = .yes :=
  triggered_iff check_f59391b5954b_41 e
example : tests check_f59391b5954b_41 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第四十二条（节选）　鼓励科研单位加强优生优育的科学研究，卫生健康主管部门应当指导推广优生优育新技术。
指导职责核对
-/
def check_f59391b5954b_42 : Rule := ⟨"鼓励科研单位加强优生优育的科学研究，卫生健康主管部门", .assistance, "指导", "推广优生优育新技术"⟩
theorem rule_f59391b5954b_42 (e : Evidence) :
    review check_f59391b5954b_42 e = .met ↔ fulfilled check_f59391b5954b_42 e :=
  met_iff check_f59391b5954b_42 e
example : tests check_f59391b5954b_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第四十三条（节选）　禁止利用超声技术、染色体检测以及其他技术手段进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f59391b5954b_43 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术、染色体检测以及其他技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_f59391b5954b_43 (e : Evidence) :
    review check_f59391b5954b_43 e = outcome check_f59391b5954b_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_f59391b5954b_43.context = .yes ∧ e.party check_f59391b5954b_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f59391b5954b_43.action = .yes ∧ qualification check_f59391b5954b_43 e = .yes :=
  review_iff check_f59391b5954b_43 e
example : tests check_f59391b5954b_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第五十一条（节选）　具体标准和办法由设区的市人民政府规定。
制定编制主体
-/
def check_f59391b5954b_51 : Rule := ⟨"具体标准和办法", "设区的市人民政府", .prepare, "规定", false, false⟩
theorem rule_f59391b5954b_51 (e : Evidence) :
    review check_f59391b5954b_51 e = .missing ↔ gap check_f59391b5954b_51 e :=
  gap_iff check_f59391b5954b_51 e
example : tests check_f59391b5954b_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第五十四条（节选）　具体办法由省人民政府另行制定。
制定编制主体
-/
def check_f59391b5954b_54 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_f59391b5954b_54 (e : Evidence) :
    review check_f59391b5954b_54 e = .missing ↔ gap check_f59391b5954b_54 e :=
  gap_iff check_f59391b5954b_54 e
example : tests check_f59391b5954b_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第五十二条（节选）　在国家提倡一对夫妻生育一个子女期间的农村独生子女或者双女户的父母参加城乡居民基本养老保险的，个人缴纳部分按照国家有关规定给予补助。
按明文援引核对办理
-/
def check_f59391b5954b_52 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间的农村独生子女或者双女户的父母参加城乡居民基本养老保险的，个人缴纳部分", "按照", "国家有关规定", "给予补助", .direct⟩
theorem rule_f59391b5954b_52 (e : Evidence) :
    review check_f59391b5954b_52 e = success check_f59391b5954b_52.mode ↔
    e.scope check_f59391b5954b_52.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f59391b5954b_52.authority = .yes ∧ e.version check_f59391b5954b_52.authority = .yes ∧
    route check_f59391b5954b_52 e = .yes ∧ e.performed check_f59391b5954b_52.act = .yes ∧
    e.conformity check_f59391b5954b_52.authority check_f59391b5954b_52.act = .yes :=
  success_iff check_f59391b5954b_52 e
example : tests check_f59391b5954b_52 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第五十三条（节选）　在国家提倡一对夫妻生育一个子女期间的农村独生子女户和双女户，凭《独生子女父母光荣证》或者双女户夫妻的节育证明，政府有关部门、村（居）民委员会及相关组织应当给予以下优待：（一）在发展经济的项目、资金、技术等方面，享有优先获得政府资助、扶持和优惠的权利，在国有和集体企业招工和组织劳务输出方面，享有优先安排其家庭劳动力的权利；（二）在帮扶资金、贷款、以工代赈等帮扶项目和社会救济、农村危房改造等方面，给予优先扶持；（三）政府组织的新农村建设、移民搬迁等项目发放补贴补助时，按人发放的，独生子女户增加一个人份的份额，双女户增加半个人份的份额，按户发放的，独生子女户增加三分之一的份额，双女户增加四分之一的份额；（四）在村民委员会或者村民小组一事一议决定的公益事业建设中，免去一个人份的负担；（五）农村集体经济组织在分配集体资产收益和财物时，独生子女户增加一个人份的份额，双女户增加半个人份的份额；（六）其子女在本省初中升高中和初中升中专时，在同等条件下优先录取，家庭有困难的给予经济扶助；（七）其子女被职业院校或者普通高等院校录取的，优先享受国家学生资助政策，优先安排其参加卫生健康、民政、乡村振兴等部门组织的各类技能培训；（八）享受各级人民政府出台的其他优惠政策。
连续编号分项核对·列举事项的分项归属
-/
def check_f59391b5954b_53 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间的农村独生子女户和双女户，凭《独生子女父母光荣证》或者双女户夫妻的节育证明，政府有关部门、村（居）民委员会及相关组织应当给予以下优待：", .candidate, ["在发展经济的项目、资金、技术等方面，享有优先获得政府资助、扶持和优惠的权利，在国有和集体企业招工和组织劳务输出方面，享有优先安排其家庭劳动力的权利", "在帮扶资金、贷款、以工代赈等帮扶项目和社会救济、农村危房改造等方面，给予优先扶持", "政府组织的新农村建设、移民搬迁等项目发放补贴补助时，按人发放的，独生子女户增加一个人份的份额，双女户增加半个人份的份额，按户发放的，独生子女户增加三分之一的份额，双女户增加四分之一的份额", "在村民委员会或者村民小组一事一议决定的公益事业建设中，免去一个人份的负担", "农村集体经济组织在分配集体资产收益和财物时，独生子女户增加一个人份的份额，双女户增加半个人份的份额", "其子女在本省初中升高中和初中升中专时，在同等条件下优先录取，家庭有困难的给予经济扶助", "其子女被职业院校或者普通高等院校录取的，优先享受国家学生资助政策，优先安排其参加卫生健康、民政、乡村振兴等部门组织的各类技能培训", "享受各级人民政府出台的其他优惠政策"]⟩
theorem rule_f59391b5954b_53 (e : Evidence) :
    confirmed check_f59391b5954b_53 e = true ↔ e.sameCase = true ∧ e.common check_f59391b5954b_53.head = .yes ∧
      (∃ s ∈ check_f59391b5954b_53.items, matched check_f59391b5954b_53 e s = true) ∧
      (requiresAll check_f59391b5954b_53.mode = true → ∀ s ∈ check_f59391b5954b_53.items, accounted check_f59391b5954b_53 e s = true) :=
  confirmed_iff check_f59391b5954b_53 e
set_option maxRecDepth 4096 in
example : tests check_f59391b5954b_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文
第五十五条　在国家提倡一对夫妻生育一个子女期间的独生子女发生意外伤残达到三级以上，其父母不再生育并不再收养子女的，自父母年满四十九周岁起，由所在地的县（市、区）人民政府按照国家和本省有关特别扶助的规定，按月给予生活补助。
在国家提倡一对夫妻生育一个子女期间的独生子女死亡家庭，政府给予一次性补助；父母不再生育或者收养子女的，自四十九周岁起享受国家特别扶助，年满六十周岁的提高特别扶助金标准；失去生活能力以及年龄在六十周岁以上的独生子女死亡的父母，优先安置在当地公立养老机构生活。对住房困难的，在申请租赁型保障房、农村危房改造方面优先给予安排照顾。
建立健全国家提倡一对夫妻生育一个子女期间的独生子女死亡、伤残家庭生活、就业、养老、医疗、精神慰藉等全方位帮扶保障制度，办理意外、疾病住院护理保险，建立定期巡访和优先就医制度。
年满周岁 · 「年满四十九周岁」
-/
def check_f59391b5954b_55 := floorMet 49
theorem rule_f59391b5954b_55 (actual : Nat) : check_f59391b5954b_55 actual = true ↔ 49 - actual = 0 :=
  floor_gap 49 actual
example : (check_f59391b5954b_55 48, check_f59391b5954b_55 49, check_f59391b5954b_55 50) = (false, true, true) := by decide

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文
第五十七条　设立独生子女父母陪护假制度。在国家提倡一对夫妻生育一个子女期间的独生子女家庭，独生子女父母单方年满六十周岁的，给予其子女每年累计不低于十五天的陪护假。职工在陪护假期间按出勤对待，享受相应的工资、福利待遇。
年满周岁 · 「年满六十周岁」
-/
def check_f59391b5954b_57 := floorMet 60
theorem rule_f59391b5954b_57 (actual : Nat) : check_f59391b5954b_57 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_f59391b5954b_57 59, check_f59391b5954b_57 60, check_f59391b5954b_57 61) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第五十六条（节选）　工会、共产主义青年团、妇女联合会、计划生育协会、村（居）民委员会等社会组织应当结合自身特点，开展对计划生育特殊家庭的心理咨询、精神慰藉、生产帮扶、生活照料等关爱活动。
结合特定情况办理
-/
def check_f59391b5954b_56 : Rule := ⟨"工会、共产主义青年团、妇女联合会、计划生育协会、村（居）民委员会等社会组织", .consider, "结合自身特点", "开展对计划生育特殊家庭的心理咨询、精神慰藉、生产帮扶、生活照料等关爱活动"⟩
theorem rule_f59391b5954b_56 (e : Evidence) :
    review check_f59391b5954b_56 e = .missing ↔ gap check_f59391b5954b_56 e :=
  gap_iff check_f59391b5954b_56 e
example : tests check_f59391b5954b_56 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第五十八条（节选）　经县级以上人民政府卫生健康主管部门组织鉴定为计划生育手术并发症的，由县级以上人民政府卫生健康主管部门指定的医疗机构负责治疗。
分句明示条件·完整前件与指定办理分支
-/
def check_f59391b5954b_58 : Rule :=
  ⟨"经县级以上人民政府卫生健康主管部门组织鉴定为计划生育手术并发症的", "由县级以上人民政府卫生健康主管部门指定的医疗机构负责治疗", .assignment⟩
theorem rule_f59391b5954b_58 (e : Evidence) :
    applyRule check_f59391b5954b_58 e = result check_f59391b5954b_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f59391b5954b_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f59391b5954b_58.response = .yes :=
  triggered_iff check_f59391b5954b_58 e
example : tests check_f59391b5954b_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文
第五十九条　违反本条例规定，不履行计划生育管理职责或者不落实有关计划生育奖励措施以及不协助卫生健康主管部门开展计划生育工作的单位，由同级人民政府或者上一级人民政府主管部门责令改正，并给予通报批评，对主管人员和其他直接责任人依法给予处分；逾期不支付优待、补助金的，由县级以上人民政府卫生健康主管部门责令单位按应付优待、补助金二倍的标准，向独生子女父母支付优待、补助金；拒不支付优待、补助金的，由县级以上人民政府卫生健康主管部门申请人民法院强制执行。
违反本条例规定，不落实婚假、产假、育儿假、陪护假等优待规定的单位，由县级以上人民政府人力资源社会保障部门责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f59391b5954b_59 := inBand 100000 500000
theorem rule_f59391b5954b_59 (fen : Nat) :
    check_f59391b5954b_59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f59391b5954b_59 99999, check_f59391b5954b_59 100000, check_f59391b5954b_59 500000, check_f59391b5954b_59 500001) =
    (false, true, true, false) := by decide

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文
第六十一条　药品生产、批发企业和药品零售企业违反本条例规定销售终止妊娠药品的，由县级以上人民政府药品监督管理部门处五千元以上二万元以下罚款；情节严重的，由原发证机关吊销相关许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_f59391b5954b_61 := inBand 500000 2000000
theorem rule_f59391b5954b_61 (fen : Nat) :
    check_f59391b5954b_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f59391b5954b_61 499999, check_f59391b5954b_61 500000, check_f59391b5954b_61 2000000, check_f59391b5954b_61 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文
第六十二条　非法销售、倒卖、变卖国家免费提供的避孕药具，违法所得二千元以上的，由县级以上人民政府卫生健康主管部门没收违法所得，并处以违法所得二倍以上五倍以下的罚款；没有违法所得或者违法所得不足二千元的，由县级以上人民政府卫生健康主管部门处以二千元以上五千元以下罚款；属国家工作人员的，由任免机关、单位或者监察机关依照相关规定给予相应处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_f59391b5954b_62 := inBand 200000 500000
theorem rule_f59391b5954b_62 (fen : Nat) :
    check_f59391b5954b_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_f59391b5954b_62 199999, check_f59391b5954b_62 200000, check_f59391b5954b_62 500000, check_f59391b5954b_62 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第六十条（节选）　拒不改正的，当事人可以依法向人民法院起诉。
条件许可行为
-/
def check_f59391b5954b_60 : Rule := ⟨.may, some "拒不改正的", some "当事人", "依法向人民法院起诉"⟩
theorem rule_f59391b5954b_60 (x : Request) :
    basis check_f59391b5954b_60 x = .allowed ↔ established check_f59391b5954b_60 x :=
  basis_iff check_f59391b5954b_60 x
example : tests check_f59391b5954b_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第六十三条（节选）　各级人民政府及其有关部门的工作人员在计划生育工作中，有下列行为之一，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得：（一）侵犯公民人身权、财产权和其他合法权益的；（二）滥用职权、玩忽职守、徇私舞弊的；（三）索取、收受贿赂的；（四）截留、克扣、挪用、贪污计划生育经费的；（五）虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的。
列举行为择一核对
-/
def check_f59391b5954b_63 : Rule := ⟨"各级人民政府及其有关部门的工作人员在计划生育工作中，有", "下列行为之一，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分；有违法所得的，没收违法所得",
    "侵犯公民人身权、财产权和其他合法权益的", "滥用职权、玩忽职守、徇私舞弊的", ["索取、收受贿赂的", "截留、克扣、挪用、贪污计划生育经费的", "虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的"], none⟩
theorem rule_f59391b5954b_63 (e : Evidence) :
    review check_f59391b5954b_63 e = .triggered ↔ hit check_f59391b5954b_63 e :=
  hit_iff check_f59391b5954b_63 e
example : tests check_f59391b5954b_63 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第六十四条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f59391b5954b_64 : Rule := ⟨"f59391b5954b_64", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_f59391b5954b_64 (x : Evidence) :
    review check_f59391b5954b_64 x = .follow ↔ supported check_f59391b5954b_64 x :=
  supported_iff check_f59391b5954b_64 x
example : tests check_f59391b5954b_64 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第六十五条（节选）　公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益，可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_f59391b5954b_65 : Rule := ⟨"公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益，", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_f59391b5954b_65 (e : Evidence) (c : Claim) :
    review check_f59391b5954b_65 e c = .supported ↔ supported check_f59391b5954b_65 e c :=
  supported_iff check_f59391b5954b_65 e c
example : tests check_f59391b5954b_65 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《陕西省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b06674436e1
原文节选
第六十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f59391b5954b_66 (published day : Nat) := reached published day
theorem rule_f59391b5954b_66 (published d later : Nat) (h : check_f59391b5954b_66 published d) (le : d ≤ later) :
    check_f59391b5954b_66 published later := reached_later h le
example : ¬ check_f59391b5954b_66 20240229 20240228 := by
  unfold check_f59391b5954b_66 reached
  decide
example : check_f59391b5954b_66 20240229 20240229 ∧ check_f59391b5954b_66 20240229 20240301 := by
  unfold check_f59391b5954b_66 reached
  decide

end LocalLaw.Supplement
