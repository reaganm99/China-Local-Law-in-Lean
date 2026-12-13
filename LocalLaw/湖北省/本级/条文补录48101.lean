import LocalLaw.Activities
import LocalLaw.Benchmarks
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Conditional
import LocalLaw.Conformity
import LocalLaw.ConsequenceChecks
import LocalLaw.CrossReferences
import LocalLaw.Designations
import LocalLaw.Directions
import LocalLaw.EventCriteria
import LocalLaw.Limits
import LocalLaw.LocalReferrals
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.OptionRoutes
import LocalLaw.PolicyMeasures
import LocalLaw.Reach
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.StatedAims
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第一条（节选）　为了促进人口长期均衡发展，维护公民的合法权益，实现人口与经济、社会、资源、环境相协调，根据《中华人民共和国人口与计划生育法》等法律法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3c709144927_1 : Rule :=
  ⟨"促进人口长期均衡发展", "维护公民的合法权益", ["实现人口与经济、社会、资源、环境相协调"], (some "根据《中华人民共和国人口与计划生育法》等法律法规的规定"), (some "结合本省实际")⟩
theorem rule_b3c709144927_1 (e : Evidence) :
    review check_b3c709144927_1 e = .allSupported ↔ aligned check_b3c709144927_1 e :=
  allSupported_iff check_b3c709144927_1 e
example : tests check_b3c709144927_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第二条（节选）　户籍在本省和户籍不在本省而在本省居住的公民，以及本省行政区域内的国家机关、社会团体、企业事业单位和其他组织应当遵守本条例。
遵守执行核对
-/
def check_b3c709144927_2 : Rule := ⟨"户籍在本省和户籍不在本省而在本省居住的公民，以及本省行政区域内的国家机关、社会团体、企业事业单位和其他组织", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b3c709144927_2 (e : Evidence) :
    review check_b3c709144927_2 e = .unmet ↔ gap check_b3c709144927_2 e :=
  gap_iff check_b3c709144927_2 e
example : tests check_b3c709144927_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第三条（节选）　开展人口与计划生育工作，应当采取综合措施，依靠宣传教育、科技进步、优质服务，
明示途径核对
-/
def check_b3c709144927_3 : Rule := ⟨"开展人口与计划生育工作，", .means, "采取", "综合措施", "依靠宣传教育、科技进步、优质服务"⟩
theorem rule_b3c709144927_3 (e : Evidence) :
    review check_b3c709144927_3 e = .met ↔ fulfilled check_b3c709144927_3 e :=
  met_iff check_b3c709144927_3 e
example : tests check_b3c709144927_3 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第四条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内的计划生育工作和与计划生育有关的人口工作。
直接负责事项
-/
def check_b3c709144927_4 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内的计划生育工作和与计划生育有关的人口工作"⟩
theorem rule_b3c709144927_4 (x : Record) :
    assess check_b3c709144927_4 x = .missing ↔
      x.inScope check_b3c709144927_4.office check_b3c709144927_4.matter = .yes ∧
      allocation check_b3c709144927_4 x = .yes ∧ x.performed check_b3c709144927_4.office check_b3c709144927_4.matter = .no :=
  missing_iff _ _
example : tests check_b3c709144927_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第七条（节选）　县级以上人民政府卫生健康主管部门负责实施人口与计划生育实施方案的日常工作。
直接负责事项
-/
def check_b3c709144927_7 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "实施人口与计划生育实施方案的日常工作"⟩
theorem rule_b3c709144927_7 (x : Record) :
    assess check_b3c709144927_7 x = .missing ↔
      x.inScope check_b3c709144927_7.office check_b3c709144927_7.matter = .yes ∧
      allocation check_b3c709144927_7 x = .yes ∧ x.performed check_b3c709144927_7.office check_b3c709144927_7.matter = .no :=
  missing_iff _ _
example : tests check_b3c709144927_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第五条（节选）　实行计划生育是每个公民和全社会的共同责任。
地方行动与政策成效分开记录
-/
def check_b3c709144927_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育是每个公民和全社会的共同责任"⟩
theorem rule_b3c709144927_5 (e : Evidence) (f : String → Fact) :
    ((review check_b3c709144927_5 e).1 = .recorded ↔
      check_b3c709144927_5.verbs ≠ [] ∧ e.scope check_b3c709144927_5.context = .yes ∧
      e.sameSubject check_b3c709144927_5.subject = .yes ∧
      ∀ v ∈ check_b3c709144927_5.verbs, e.measure v check_b3c709144927_5.subject = .yes) ∧
    review check_b3c709144927_5 {e with outcome := f} = ((review check_b3c709144927_5 e).1, f check_b3c709144927_5.subject) :=
  ⟨recorded_iff check_b3c709144927_5 e, outcome_independent check_b3c709144927_5 e f⟩
example : tests check_b3c709144927_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第二十四条（节选）　建立人口与计划生育奖励和扶助专项资金，专项资金通过政府拨款、社会捐助等渠道筹措，主要用于计划生育家庭奖励和扶助保障。
地方行动与政策成效分开记录
-/
def check_b3c709144927_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "人口与计划生育奖励和扶助专项资金，专项资金通过政府拨款、社会捐助等渠道筹措，主要用于计划生育家庭奖励和扶助保障"⟩
theorem rule_b3c709144927_24 (e : Evidence) (f : String → Fact) :
    ((review check_b3c709144927_24 e).1 = .recorded ↔
      check_b3c709144927_24.verbs ≠ [] ∧ e.scope check_b3c709144927_24.context = .yes ∧
      e.sameSubject check_b3c709144927_24.subject = .yes ∧
      ∀ v ∈ check_b3c709144927_24.verbs, e.measure v check_b3c709144927_24.subject = .yes) ∧
    review check_b3c709144927_24 {e with outcome := f} = ((review check_b3c709144927_24 e).1, f check_b3c709144927_24.subject) :=
  ⟨recorded_iff check_b3c709144927_24 e, outcome_independent check_b3c709144927_24 e f⟩
example : tests check_b3c709144927_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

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

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第六条（节选）　各级人民政府应当按照国家有关规定安排落实人口与计划生育工作经费，建立健全人口与计划生育财政投入的动态调整机制，确保人口与计划生育工作的需要。
各级职责
-/
def check_b3c709144927_6 : Rule := ⟨.localLevels, "各级人民政府", "按照国家有关规定安排落实人口与计划生育工作经费，建立健全人口与计划生育财政投入的动态调整机制，确保人口与计划生育工作的需要", false⟩
theorem rule_b3c709144927_6 (xs : List Entry) :
    review check_b3c709144927_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3c709144927_6 x :=
  witness _ _
example : tests check_b3c709144927_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第九条（节选）　各级人民政府及其卫生健康主管部门应当按照法定职责，加强流动人口计划生育服务和管理，为流动人口提供基本计划生育公共服务。
各级职责
-/
def check_b3c709144927_9 : Rule := ⟨.localLevels, "各级人民政府及其卫生健康主管部门", "按照法定职责，加强流动人口计划生育服务和管理，为流动人口提供基本计划生育公共服务", false⟩
theorem rule_b3c709144927_9 (xs : List Entry) :
    review check_b3c709144927_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3c709144927_9 x :=
  witness _ _
example : tests check_b3c709144927_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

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

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位和其他组织应当协助、配合所在地乡（镇）人民政府和城市街道办事处开展人口与计划生育工作，并实行单位法定代表人负责制。
并列义务
-/
def check_b3c709144927_8 : Clause := .both "国家机关、社会团体、企业事业单位和其他组织" "协助、配合所在地乡（镇）人民政府和城市街道办事处开展人口与计划生育工作" "实行单位法定代表人负责制"
theorem rule_b3c709144927_8 (f : Key → Fact) :
    evaluate check_b3c709144927_8 f = .opposed ↔ Opposed check_b3c709144927_8 f :=
  opposed_iff _ _
example : probes check_b3c709144927_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第十条（节选）　卫生健康、教育、科技、民政、文化和旅游、新闻出版、广播电视等部门应当组织开展人口与计划生育宣传教育工作。
组织开展活动
-/
def check_b3c709144927_10 : Rule := ⟨"卫生健康、教育、科技、民政、文化和旅游、新闻出版、广播电视等部门", .organizeConduct, "人口与计划生育宣传教育工作"⟩
theorem rule_b3c709144927_10 (e : Evidence) :
    review check_b3c709144927_10 e = .missing ↔ gap check_b3c709144927_10 e :=
  gap_iff check_b3c709144927_10 e
example : tests check_b3c709144927_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第十一条（节选）　一对夫妻可以生育三个子女。
可选行为记录
-/
def check_b3c709144927_11 : Rule :=
  ⟨"一对夫妻", "生育三个子女", .ordinary⟩
theorem rule_b3c709144927_11 (e : Evidence) :
    (review check_b3c709144927_11 e = success check_b3c709144927_11.mode ↔
      e.scope check_b3c709144927_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b3c709144927_11 e = .yes ∧ e.actionRecord check_b3c709144927_11.action = .yes) ∧
    (review check_b3c709144927_11 e = .unused ↔
      e.scope check_b3c709144927_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b3c709144927_11 e, unused_iff check_b3c709144927_11 e⟩
example : tests check_b3c709144927_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第十二条（节选）　夫妻一方为外国人或者香港特别行政区居民、澳门特别行政区居民、台湾同胞，以及华侨、归国华侨、出国留学人员的生育，按国家有关规定执行。
明确转引的办理依据及事项
-/
def check_b3c709144927_12 : Rule :=
  ⟨"夫妻一方为外国人或者香港特别行政区居民、澳门特别行政区居民、台湾同胞，以及华侨、归国华侨、出国留学人员的生育，", "国家有关规定", "执行", .direct⟩
theorem rule_b3c709144927_12 (e : Evidence) :
    documented check_b3c709144927_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_b3c709144927_12.matter = .yes ∧
      e.identified check_b3c709144927_12.basis = .yes ∧ e.fits check_b3c709144927_12.matter check_b3c709144927_12.basis = .yes ∧
      condition check_b3c709144927_12.mode e = true ∧ e.performed check_b3c709144927_12.basis check_b3c709144927_12.action = .yes :=
  documented_iff check_b3c709144927_12 e
example : tests check_b3c709144927_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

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

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第十三条（节选）　县级以上人民政府有关部门应当加强协作，促进人口服务基础信息资源共享，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等事项联办。
县级以上职责
-/
def check_b3c709144927_13 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强协作，促进人口服务基础信息资源共享，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等事项联办", false⟩
theorem rule_b3c709144927_13 (xs : List Entry) :
    review check_b3c709144927_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3c709144927_13 x :=
  witness _ _
example : tests check_b3c709144927_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第十六条（节选）　县级以上人民政府应当加大对妇幼保健机构建设的投入力度，增加妇幼保健优质资源供给，保障孕产妇和儿童健康。
县级以上职责
-/
def check_b3c709144927_16 : Rule := ⟨.countyUp, "县级以上人民政府", "加大对妇幼保健机构建设的投入力度，增加妇幼保健优质资源供给，保障孕产妇和儿童健康", false⟩
theorem rule_b3c709144927_16 (xs : List Entry) :
    review check_b3c709144927_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3c709144927_16 x :=
  witness _ _
example : tests check_b3c709144927_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第二十一条（节选）　县级以上人民政府卫生健康主管部门应当做好计划生育药具的组织供应、发放和管理工作，协同市场监督管理等行政部门对计划生育药具的经营活动进行监督检查。
县级以上职责
-/
def check_b3c709144927_21 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "做好计划生育药具的组织供应、发放和管理工作，协同市场监督管理等行政部门对计划生育药具的经营活动进行监督检查", false⟩
theorem rule_b3c709144927_21 (xs : List Entry) :
    review check_b3c709144927_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3c709144927_21 x :=
  witness _ _
example : tests check_b3c709144927_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第二十二条（节选）　县级以上人民政府应当组织卫生健康、市场监督管理等行政部门，定期开展超声技术使用、施行人工终止妊娠手术、终止妊娠药品销售和使用的检查、监督工作。
县级以上职责
-/
def check_b3c709144927_22 : Rule := ⟨.countyUp, "县级以上人民政府", "组织卫生健康、市场监督管理等行政部门，定期开展超声技术使用、施行人工终止妊娠手术、终止妊娠药品销售和使用的检查、监督工作", false⟩
theorem rule_b3c709144927_22 (xs : List Entry) :
    review check_b3c709144927_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3c709144927_22 x :=
  witness _ _
example : tests check_b3c709144927_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第二十五条（节选）　县级以上人民政府应当实施积极生育支持措施，完善财政、税收、保险、教育、住房、就业等配套政策，减轻家庭生育、养育、教育负担。
县级以上职责
-/
def check_b3c709144927_25 : Rule := ⟨.countyUp, "县级以上人民政府", "实施积极生育支持措施，完善财政、税收、保险、教育、住房、就业等配套政策，减轻家庭生育、养育、教育负担", false⟩
theorem rule_b3c709144927_25 (xs : List Entry) :
    review check_b3c709144927_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3c709144927_25 x :=
  witness _ _
example : tests check_b3c709144927_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第二十七条（节选）　县级以上人民政府应当采取规划、土地、住房、财政、金融、人才等措施，推动建立普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性。
县级以上职责
-/
def check_b3c709144927_27 : Rule := ⟨.countyUp, "县级以上人民政府", "采取规划、土地、住房、财政、金融、人才等措施，推动建立普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性", false⟩
theorem rule_b3c709144927_27 (xs : List Entry) :
    review check_b3c709144927_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3c709144927_27 x :=
  witness _ _
example : tests check_b3c709144927_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第二十八条（节选）　县级以上人民政府应当促进托育服务的规范发展，加强安全监管。
县级以上职责
-/
def check_b3c709144927_28 : Rule := ⟨.countyUp, "县级以上人民政府", "促进托育服务的规范发展，加强安全监管", false⟩
theorem rule_b3c709144927_28 (xs : List Entry) :
    review check_b3c709144927_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3c709144927_28 x :=
  witness _ _
example : tests check_b3c709144927_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第三十条（节选）　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力。
县级以上职责
-/
def check_b3c709144927_30 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力", false⟩
theorem rule_b3c709144927_30 (xs : List Entry) :
    review check_b3c709144927_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3c709144927_30 x :=
  witness _ _
example : tests check_b3c709144927_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第三十五条（节选）　县级以上人民政府应当建立健全对上述人群的经济扶助、养老保障、医疗保障、帮扶关怀、精神慰藉等全方位帮扶保障制度。
县级以上职责
-/
def check_b3c709144927_35 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全对上述人群的经济扶助、养老保障、医疗保障、帮扶关怀、精神慰藉等全方位帮扶保障制度", false⟩
theorem rule_b3c709144927_35 (xs : List Entry) :
    review check_b3c709144927_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3c709144927_35 x :=
  witness _ _
example : tests check_b3c709144927_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第十四条（节选）　经具有法定鉴定资格的组织按照规定程序鉴定确认，
分项核对（鉴定前提）
-/
-- 仅核对组织具备法定资格、遵守规定程序及作出鉴定确认，不判断医学事实或后续措施。
def appliesTo_b3c709144927_14 (qualifiedBody requiredProcedure confirmed : Bool) : Bool :=
  qualifiedBody && (requiredProcedure && confirmed)
theorem rule_b3c709144927_14 (qualifiedBody requiredProcedure confirmed : Bool) :
    appliesTo_b3c709144927_14 qualifiedBody requiredProcedure confirmed = true ↔ qualifiedBody = true ∧ (requiredProcedure = true ∧ confirmed = true) := by
  simp [appliesTo_b3c709144927_14]
example : appliesTo_b3c709144927_14 true true true = true := by decide
example : appliesTo_b3c709144927_14 true true false = false := by decide
example : appliesTo_b3c709144927_14 true false true = false := by decide
example : appliesTo_b3c709144927_14 true false false = false := by decide
example : appliesTo_b3c709144927_14 false true true = false := by decide
example : appliesTo_b3c709144927_14 false true false = false := by decide

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第十五条（节选）　禁止歧视、虐待不育和生育女婴的妇女。
直接禁止行为
-/
def check_b3c709144927_15 : Rule := ⟨.direct, "", "", "歧视、虐待不育和生育女婴的妇女"⟩
theorem rule_b3c709144927_15 (e : Evidence) :
    review check_b3c709144927_15 e = .conflict ↔ conflictFacts check_b3c709144927_15 e :=
  conflict_iff check_b3c709144927_15 e
example : tests check_b3c709144927_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第十七条（节选）　实行计划生育的育龄夫妻，免费享受国家规定的基本项目计划生育技术服务。
制度和政策行动的记录与成效分核
-/
def check_b3c709144927_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育的育龄夫妻，免费享受国家规定的基本项目计划生育技术服务"⟩
theorem rule_b3c709144927_17 (e : Evidence) (f : String → Fact) :
    ((review check_b3c709144927_17 e).1 = .recorded ↔
      check_b3c709144927_17.verbs ≠ [] ∧ e.scope check_b3c709144927_17.context = .yes ∧
      e.sameSubject check_b3c709144927_17.subject = .yes ∧
      ∀ v ∈ check_b3c709144927_17.verbs, e.measure v check_b3c709144927_17.subject = .yes) ∧
    review check_b3c709144927_17 {e with outcome := f} = ((review check_b3c709144927_17 e).1, f check_b3c709144927_17.subject) :=
  ⟨recorded_iff check_b3c709144927_17 e, outcome_independent check_b3c709144927_17 e f⟩
example : tests check_b3c709144927_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第十八条（节选）　接受绝育措施的夫妻，因子女死亡等特殊情况，符合本条例规定条件要求生育子女的，由夫妻双方申请，经县级人民政府卫生健康主管部门审核后，可以免费施行复通手术。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b3c709144927_18 : Rule :=
  ⟨"接受绝育措施的夫妻，因子女死亡等特殊情况，符合本条例规定条件要求生育子女的，由夫妻双方申请，经县级人民政府卫生健康主管部门审核后，", "本分句依上下文确定的适用主体", "", "免费施行复通手术", .choice⟩
theorem rule_b3c709144927_18 (e : Evidence) :
    review check_b3c709144927_18 e = outcome check_b3c709144927_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3c709144927_18.context = .yes ∧ e.party check_b3c709144927_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3c709144927_18.action = .yes ∧ qualification check_b3c709144927_18 e = .yes :=
  review_iff check_b3c709144927_18 e
example : tests check_b3c709144927_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第四十一条（节选）　当事人对依照本条例作出的计划生育行政处罚决定不服的，以及认为行政机关在实施计划生育管理中侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b3c709144927_41 : Rule :=
  ⟨"当事人对依照本条例作出的计划生育行政处罚决定不服的，以及认为行政机关在实施计划生育管理中侵犯其合法权益的，", "本分句依上下文确定的适用主体", "", "依法申请行政复议或者提起行政诉讼", .choice⟩
theorem rule_b3c709144927_41 (e : Evidence) :
    review check_b3c709144927_41 e = outcome check_b3c709144927_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3c709144927_41.context = .yes ∧ e.party check_b3c709144927_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3c709144927_41.action = .yes ∧ qualification check_b3c709144927_41 e = .yes :=
  review_iff check_b3c709144927_41 e
example : tests check_b3c709144927_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第十九条（节选）　农村实行计划生育的育龄夫妻，享受免费基本项目的计划生育技术服务，所需经费由各级财政安排专项经费予以保障。
办理管理主体
-/
def check_b3c709144927_19 : Rule := ⟨"农村实行计划生育的育龄夫妻，享受免费基本项目的计划生育技术服务，所需经费", "各级财政", .administer, "安排专项经费予以保障", false, false⟩
theorem rule_b3c709144927_19 (e : Evidence) :
    review check_b3c709144927_19 e = .missing ↔ gap check_b3c709144927_19 e :=
  gap_iff check_b3c709144927_19 e
example : tests check_b3c709144927_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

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

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第二十条（节选）　城镇无业居民家庭生活困难的，应当及时纳入最低生活保障范围；
分句条件义务
-/
def check_b3c709144927_20 : Branch := ⟨.d, "城镇无业居民家庭生活困难的", "", "及时纳入最低生活保障范围", ""⟩
theorem rule_b3c709144927_20 (e) :
    evaluate check_b3c709144927_20 e = .opposed ↔ Violated check_b3c709144927_20 e :=
  conflict_iff _ _
example : tests check_b3c709144927_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第二十三条（节选）　严禁任何机构和个人利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b3c709144927_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何机构和个人利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠", .ban⟩
theorem rule_b3c709144927_23 (e : Evidence) :
    review check_b3c709144927_23 e = outcome check_b3c709144927_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3c709144927_23.context = .yes ∧ e.party check_b3c709144927_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3c709144927_23.action = .yes ∧ qualification check_b3c709144927_23 e = .yes :=
  review_iff check_b3c709144927_23 e
example : tests check_b3c709144927_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第二十六条（节选）　县级以上人民政府应当将婴幼儿照护服务纳入经济社会发展规划，
纳入或列入事项
-/
def check_b3c709144927_26 : Rule := ⟨.includeIn "经济社会发展规划", "县级以上人民政府", "婴幼儿照护服务"⟩
theorem rule_b3c709144927_26 (e : Evidence) :
    review check_b3c709144927_26 e = .missing ↔ gap check_b3c709144927_26 e :=
  gap_iff check_b3c709144927_26 e
example : tests check_b3c709144927_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第二十九条（节选）　鼓励和支持高等院校、职业院校培养婴幼儿照护服务专业人才。
鼓励与支持事项
-/
def check_b3c709144927_29 : Rule := ⟨.both, "", none, "高等院校、职业院校培养婴幼儿照护服务专业人才"⟩
theorem rule_b3c709144927_29 (e : Evidence) (c : Claim) :
    review check_b3c709144927_29 e c = .matchesText ↔ applies check_b3c709144927_29 e c :=
  matches_iff check_b3c709144927_29 e c
example : tests check_b3c709144927_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第三十二条（节选）　支持保险机构开发托育责任保险以及托育机构运营相关保险。
支持事项
-/
def check_b3c709144927_32 : Rule := ⟨.support, "", none, "保险机构开发托育责任保险以及托育机构运营相关保险"⟩
theorem rule_b3c709144927_32 (e : Evidence) (c : Claim) :
    review check_b3c709144927_32 e c = .matchesText ↔ applies check_b3c709144927_32 e c :=
  matches_iff check_b3c709144927_32 e c
example : tests check_b3c709144927_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第三十三条（节选）　已经领取《独生子女父母光荣证》再生育的，应当注销其《独生子女父母光荣证》，停止享受独生子女父母奖励优惠待遇。
触发事实下的义务记录
-/
def check_b3c709144927_33 : Rule :=
  ⟨"已经领取《独生子女父母光荣证》再生育的", "", "注销其《独生子女父母光荣证》，停止享受独生子女父母奖励优惠待遇", .condition, .duty⟩
theorem rule_b3c709144927_33 (e : Evidence) :
    review check_b3c709144927_33 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_b3c709144927_33.condition = .yes ∧
      e.sameSubject check_b3c709144927_33.subject = .yes ∧ stageFact check_b3c709144927_33 e = .yes ∧
      e.occurrence check_b3c709144927_33.action = .yes :=
  positive_iff check_b3c709144927_33 e
example : tests check_b3c709144927_33 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文
第三十四条　建立和完善计划生育家庭老年人扶助制度。对计划生育家庭在老年人福利、社会救助、养老服务等方面给予必要的优先和照顾。
在国家提倡一对夫妻生育一个子女期间，按照规定应当享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助。
对赡养人、扶养人照顾失能或者患病住院老年人的，用人单位应当提供便利，并给予每年累计不少于10天的护理时间；对独生子女照顾失能或者患病住院老年人的，每年护理时间应当累计不少于15天。护理期间视同出勤，工资、奖金照发。
三级以上计划生育手术并发症人员按照国家和省有关规定享受特别扶助待遇。
数量下限 · 「不少于10天」
-/
def check_b3c709144927_34 := floorMet 10
theorem rule_b3c709144927_34 (actual : Nat) : check_b3c709144927_34 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_b3c709144927_34 9, check_b3c709144927_34 10, check_b3c709144927_34 11) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第三十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_b3c709144927_36 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_b3c709144927_36 (e : Evidence) :
    review check_b3c709144927_36 e = .refer ↔ directs check_b3c709144927_36 e :=
  refer_iff check_b3c709144927_36 e
example : tests check_b3c709144927_36 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文
第三十七条　利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的，由卫生健康主管部门依据职权责令改正，给予警告，没收违法所得；违法所得1万元以上的，处违法所得2倍以上6倍以下的罚款；没有违法所得或者违法所得不足1万元的，处1万元以上3万元以下的罚款；情节严重的，由原发证机关吊销执业证书；构成犯罪的，依法追究刑事责任。
组织、介绍、胁迫妊娠妇女进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的，参照前款规定从重处罚。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def check_b3c709144927_37 := inBand 1000000 3000000
theorem rule_b3c709144927_37 (fen : Nat) :
    check_b3c709144927_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b3c709144927_37 999999, check_b3c709144927_37 1000000, check_b3c709144927_37 3000000, check_b3c709144927_37 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第三十八条（节选）　药品生产、批发、零售企业非法销售终止妊娠药品的，由县级以上人民政府药品监督管理部门按照《中华人民共和国药品管理法》的规定处理。
明示条件分句·处理依据转引核对
-/
def check_b3c709144927_38 : Rule :=
  ⟨"药品生产、批发、零售企业非法销售终止妊娠药品的", "由县级以上人民政府药品监督管理部门按照《中华人民共和国药品管理法》的规定处理", .refer⟩
theorem rule_b3c709144927_38 (e : Evidence) :
    inspectCase check_b3c709144927_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b3c709144927_38.situation = .yes ∧ e.responseScope check_b3c709144927_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b3c709144927_38.branch e = .yes ∧
    e.record check_b3c709144927_38.branch check_b3c709144927_38.response = .yes :=
  documented_iff check_b3c709144927_38 e
example : tests check_b3c709144927_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第三十九条（节选）　违反本条例规定，不履行协助计划生育管理和服务义务的，由本级人民政府或者卫生健康主管部门责令改正，并给予通报批评；
明示条件分句·责令事项及前提核对
-/
def check_b3c709144927_39 : Rule :=
  ⟨"违反本条例规定，不履行协助计划生育管理和服务义务的", "由本级人民政府或者卫生健康主管部门责令改正，并给予通报批评", .rectify⟩
theorem rule_b3c709144927_39 (e : Evidence) :
    inspectCase check_b3c709144927_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b3c709144927_39.situation = .yes ∧ e.responseScope check_b3c709144927_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b3c709144927_39.branch e = .yes ∧
    e.record check_b3c709144927_39.branch check_b3c709144927_39.response = .yes :=
  documented_iff check_b3c709144927_39 e
example : tests check_b3c709144927_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b3c709144927_40 : Rule := ⟨"b3c709144927_40", .criminal, "构成犯罪的"⟩
theorem rule_b3c709144927_40 (x : Evidence) :
    review check_b3c709144927_40 x = .criminal ↔ supported check_b3c709144927_40 x :=
  supported_iff check_b3c709144927_40 x
example : tests check_b3c709144927_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第四十二条（节选）　民族自治地方实行计划生育的具体规定，由自治州、自治县人民代表大会依据本条例的原则和当地的实际情况制定。
指定主体实际经办的核对
-/
def check_b3c709144927_42 : Rule :=
  ⟨"民族自治地方实行计划生育的具体规定，由", "自治州、自治县人民代表大会", "依据本条例的原则和当地的实际情况制定", .routine⟩
theorem rule_b3c709144927_42 (e : Evidence) :
    completed check_b3c709144927_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_b3c709144927_42.scope = .yes ∧
    e.identity check_b3c709144927_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b3c709144927_42.office check_b3c709144927_42.task = .yes ∧
    e.recorded check_b3c709144927_42.office check_b3c709144927_42.task = .yes ∧ routeCheck check_b3c709144927_42.route e = .yes :=
  completed_iff check_b3c709144927_42 e
example : tests check_b3c709144927_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《湖北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181611c94f002c9
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3c709144927_43 (published day : Nat) := reached published day
theorem rule_b3c709144927_43 (published d later : Nat) (h : check_b3c709144927_43 published d) (le : d ≤ later) :
    check_b3c709144927_43 published later := reached_later h le
example : ¬ check_b3c709144927_43 20240229 20240228 := by
  unfold check_b3c709144927_43 reached
  decide
example : check_b3c709144927_43 20240229 20240229 ∧ check_b3c709144927_43 20240229 20240301 := by
  unfold check_b3c709144927_43 reached
  decide

end LocalLaw.Supplement
