import LocalLaw.ActionRecords
import LocalLaw.Activities
import LocalLaw.Alternatives
import LocalLaw.Authorizations
import LocalLaw.Benchmarks
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.CrossReferences
import LocalLaw.DefinedSubjects
import LocalLaw.Designations
import LocalLaw.EventWindows
import LocalLaw.FirstTwoItems
import LocalLaw.Guidance
import LocalLaw.ItemReviews
import LocalLaw.JointTasks
import LocalLaw.Limits
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.MixedConduct
import LocalLaw.Numeric
import LocalLaw.OfficeOptions
import LocalLaw.Permissions
import LocalLaw.Procedure
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.Restrictions
import LocalLaw.Standards
import LocalLaw.StatedAims
import LocalLaw.StatedExceptions

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《浙江省城乡规划条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_efda2b8dd3a0_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《浙江省城乡规划条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_efda2b8dd3a0_1 (e : Evidence) :
    review check_efda2b8dd3a0_1 e = .allSupported ↔ aligned check_efda2b8dd3a0_1 e :=
  allSupported_iff check_efda2b8dd3a0_1 e
example : tests check_efda2b8dd3a0_1 =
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

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文
第二条　本条例适用于本市行政区域内城乡规划的制定、修改、实施、监督检查以及规划区内的建设活动。
地域和事项 · 「本条例适用于本市行政区域内城乡规划的制定、修改、实施、监督检查以及规划区内的建设活动。」
-/
def domain_efda2b8dd3a0_2 : Domain := ⟨"浙江省", "台州市", "城乡规划的制定、修改、实施、监督检查以及规划区内的建设活动", false⟩
def check_efda2b8dd3a0_2 := route domain_efda2b8dd3a0_2
theorem rule_efda2b8dd3a0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_efda2b8dd3a0_2 p c fact other = .included ↔ territory domain_efda2b8dd3a0_2 p c ∧
    fact domain_efda2b8dd3a0_2.subject = .yes ∧ (domain_efda2b8dd3a0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_efda2b8dd3a0_2 p c fact other
example : check_efda2b8dd3a0_2 "浙江省" "台州市" (fun _ => .yes) .no = .included := by decide
example : check_efda2b8dd3a0_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_efda2b8dd3a0_2 "浙江省" "台州市" (fun _ => .unknown) .no = .unconfirmed := by decide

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

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第三条（节选）　各级人民政府应当加强对城乡规划工作的领导，根据工作需要加强城乡规划管理机构建设，配备相应的城乡规划管理人员和专业技术人员，保障城乡规划编制和管理的经费。
各级职责
-/
def check_efda2b8dd3a0_3 : Rule := ⟨.localLevels, "各级人民政府", "加强对城乡规划工作的领导，根据工作需要加强城乡规划管理机构建设，配备相应的城乡规划管理人员和专业技术人员，保障城乡规划编制和管理的经费", false⟩
theorem rule_efda2b8dd3a0_3 (xs : List Entry) :
    review check_efda2b8dd3a0_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efda2b8dd3a0_3 x :=
  witness _ _
example : tests check_efda2b8dd3a0_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第三十六条（节选）　各级人民政府应当每年向本级人民代表大会常务委员会或者乡（镇）人民代表大会报告城乡规划的实施情况，并接受监督。
各级职责
-/
def check_efda2b8dd3a0_36 : Rule := ⟨.localLevels, "各级人民政府", "每年向本级人民代表大会常务委员会或者乡（镇）人民代表大会报告城乡规划的实施情况，并接受监督", false⟩
theorem rule_efda2b8dd3a0_36 (xs : List Entry) :
    review check_efda2b8dd3a0_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efda2b8dd3a0_36 x :=
  witness _ _
example : tests check_efda2b8dd3a0_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第四条（节选）　市、县（市）人民政府应当建立城乡规划委员会。
建立或设立事项
-/
def check_efda2b8dd3a0_4 : Rule := ⟨.establish, "市、县（市）人民政府", "城乡规划委员会"⟩
theorem rule_efda2b8dd3a0_4 (e : Evidence) :
    review check_efda2b8dd3a0_4 e = .missing ↔ gap check_efda2b8dd3a0_4 e :=
  gap_iff check_efda2b8dd3a0_4 e
example : tests check_efda2b8dd3a0_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第三十七条（节选）　市人民政府应当建立城乡规划督察员制度。
建立或设立事项
-/
def check_efda2b8dd3a0_37 : Rule := ⟨.establish, "市人民政府", "城乡规划督察员制度"⟩
theorem rule_efda2b8dd3a0_37 (e : Evidence) :
    review check_efda2b8dd3a0_37 e = .missing ↔ gap check_efda2b8dd3a0_37 e :=
  gap_iff check_efda2b8dd3a0_37 e
example : tests check_efda2b8dd3a0_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第五条（节选）　市、县（市）城乡规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_efda2b8dd3a0_5 : Rule := ⟨.direct, "市、县（市）城乡规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_efda2b8dd3a0_5 (x : Record) :
    assess check_efda2b8dd3a0_5 x = .missing ↔
      x.inScope check_efda2b8dd3a0_5.office check_efda2b8dd3a0_5.matter = .yes ∧
      allocation check_efda2b8dd3a0_5 x = .yes ∧ x.performed check_efda2b8dd3a0_5.office check_efda2b8dd3a0_5.matter = .no :=
  missing_iff _ _
example : tests check_efda2b8dd3a0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第六条（节选）　城乡规划应当与国民经济和社会发展规划、主体功能区规划、土地利用总体规划、环境功能区划、海洋功能区划等规划有机融合，形成有效衔接、相互协调的空间规划体系。
应为事项正反记录核对
-/
def check_efda2b8dd3a0_6 : Rule :=
  ⟨"城乡规划", .duty, "与国民经济和社会发展规划、主体功能区规划、土地利用总体规划、环境功能区划、海洋功能区划等规划有机融合，形成有效衔接、相互协调的空间规划体系"⟩
theorem rule_efda2b8dd3a0_6 (e : Evidence) :
    (review check_efda2b8dd3a0_6 e = present check_efda2b8dd3a0_6.mode ↔ eligible check_efda2b8dd3a0_6 e ∧
      e.confirms check_efda2b8dd3a0_6.conduct = .yes ∧ e.refutes check_efda2b8dd3a0_6.conduct = .no) ∧
    (review check_efda2b8dd3a0_6 e = absent check_efda2b8dd3a0_6.mode ↔ eligible check_efda2b8dd3a0_6 e ∧
      e.confirms check_efda2b8dd3a0_6.conduct = .no ∧ e.refutes check_efda2b8dd3a0_6.conduct = .yes) ∧
    (review check_efda2b8dd3a0_6 e = .conflict ↔ eligible check_efda2b8dd3a0_6 e ∧
      e.confirms check_efda2b8dd3a0_6.conduct = .yes ∧ e.refutes check_efda2b8dd3a0_6.conduct = .yes) :=
  outcomes check_efda2b8dd3a0_6 e
example : tests check_efda2b8dd3a0_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第七条（节选）　市、县（市、区）人民政府及城乡规划主管部门应当建立城乡规划管理信息系统，加强地理信息和各类城乡规划数据库的建设，推广应用地理信息公共服务平台，促进上下级政府和各部门之间信息资源的共建共享，提高城乡规划的信息化水平和管理效能。
并列五项任务
-/
def check_efda2b8dd3a0_7 : Rule := ⟨"市、县（市、区）人民政府及城乡规划主管部门", "建立城乡规划管理信息系统", "加强地理信息和各类城乡规划数据库的建设", ["推广应用地理信息公共服务平台", "促进上下级政府和各部门之间信息资源的共建共享", "提高城乡规划的信息化水平和管理效能"]⟩
theorem rule_efda2b8dd3a0_7 (x : Record) :
    review check_efda2b8dd3a0_7 x = .missing ↔ gap check_efda2b8dd3a0_7 x :=
  missing_iff check_efda2b8dd3a0_7 x
example : tests check_efda2b8dd3a0_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第八条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，应当及时向社会公布，
及时办理
-/
def check_efda2b8dd3a0_8 : Rule := ⟨.time, "经依法批准的城乡规划，是城乡建设和规划管理的依据，", "及时", "向社会公布"⟩
theorem rule_efda2b8dd3a0_8 (e : Evidence) :
    review check_efda2b8dd3a0_8 e = .complete ↔ fulfilled check_efda2b8dd3a0_8 e :=
  complete_iff check_efda2b8dd3a0_8 e
example : tests check_efda2b8dd3a0_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第四十五条（节选）　对依附于合法产权房屋进行违法建设的，城乡规划主管部门、综合行政执法部门、乡（镇）人民政府或者街道办事处应当及时将处理决定和执行情况告知不动产登记机构；
及时办理
-/
def check_efda2b8dd3a0_45 : Rule := ⟨.time, "对依附于合法产权房屋进行违法建设的，城乡规划主管部门、综合行政执法部门、乡（镇）人民政府或者街道办事处", "及时", "将处理决定和执行情况告知不动产登记机构"⟩
theorem rule_efda2b8dd3a0_45 (e : Evidence) :
    review check_efda2b8dd3a0_45 e = .complete ↔ fulfilled check_efda2b8dd3a0_45 e :=
  complete_iff check_efda2b8dd3a0_45 e
example : tests check_efda2b8dd3a0_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第九条（节选）　城乡规划按照下列规定组织编制：（一）本市行政区域编制城市总体规划，县（市）行政区域编制县（市）域总体规划，镇行政区域编制镇总体规划；（二）市、县（市）、镇行政区域根据需要编制各类专项规划；（三）根据城市总体规划、县（市）域总体规划、镇总体规划编制详细规划；（四）城市总体规划、县（市）域总体规划、镇总体规划确定的城市、镇建设用地外的乡和村庄编制乡规划和村庄规划。
按项核对办理规定
-/
def check_efda2b8dd3a0_9 : Rule :=
  ⟨"城乡规划按照下列规定组织编制：", .standard, ["本市行政区域编制城市总体规划，县（市）行政区域编制县（市）域总体规划，镇行政区域编制镇总体规划", "市、县（市）、镇行政区域根据需要编制各类专项规划", "根据城市总体规划、县（市）域总体规划、镇总体规划编制详细规划", "城市总体规划、县（市）域总体规划、镇总体规划确定的城市、镇建设用地外的乡和村庄编制乡规划和村庄规划"]⟩
theorem rule_efda2b8dd3a0_9 (i : Nat) (e : Evidence) :
    review check_efda2b8dd3a0_9 i e = positive check_efda2b8dd3a0_9.mode ↔
    e.scope check_efda2b8dd3a0_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efda2b8dd3a0_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_efda2b8dd3a0_9 i e
example : tests check_efda2b8dd3a0_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第十条（节选）　控制性详细规划应当落实各类专项规划的有关内容。
同一记录办理事项核对
-/
def check_efda2b8dd3a0_10 : Rule :=
  ⟨"控制性详细规划应当", false, .actImplement, "各类专项规划的有关内容"⟩
theorem rule_efda2b8dd3a0_10 (e : Evidence) :
    review check_efda2b8dd3a0_10 e = .matched ↔ backed check_efda2b8dd3a0_10 e :=
  matched_iff check_efda2b8dd3a0_10 e
example : tests check_efda2b8dd3a0_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第十一条（节选）　城市更新应当优先完善市政基础设施、公共服务设施、公共绿地和公共空间，
行动优先性核对
-/
def check_efda2b8dd3a0_11 : Rule := ⟨"城市更新", .priority, "优先", "完善市政基础设施、公共服务设施、公共绿地和公共空间"⟩
theorem rule_efda2b8dd3a0_11 (e : Evidence) :
    review check_efda2b8dd3a0_11 e = .met ↔ fulfilled check_efda2b8dd3a0_11 e :=
  met_iff check_efda2b8dd3a0_11 e
example : tests check_efda2b8dd3a0_11 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第十二条（节选）　编制控制性详细规划，应当结合自然地形、交通路网以及基层社区界限等因素，划定控制性详细规划管理单元。
结合情形核对
-/
def check_efda2b8dd3a0_12 : Rule := ⟨"编制控制性详细规划，", .circumstance, "结合", "自然地形、交通路网以及基层社区界限等因素", "划定控制性详细规划管理单元"⟩
theorem rule_efda2b8dd3a0_12 (e : Evidence) :
    review check_efda2b8dd3a0_12 e = .met ↔ fulfilled check_efda2b8dd3a0_12 e :=
  met_iff check_efda2b8dd3a0_12 e
example : tests check_efda2b8dd3a0_12 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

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

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文
第十三条　有下列情形之一的，可以修改控制性详细规划：
（一）因城市总体规划、县（市）域总体规划、镇总体规划调整需要修改的；
（二）因专项规划编制或者调整需要修改的；
（三）因重大基础设施、公共服务设施或者国家、省、市重点工程项目建设需要修改的；
（四）经论证、分析确需修改的其他情形。
控制性详细规划修改涉及总体规划强制性内容的，应当先修改总体规划。修改后的控制性详细规划，应当依照城乡规划法律、法规规定的审批程序报批。
列举情形之一 · 「有下列情形之一的，可以修改控制性详细规划：」
-/
def check_efda2b8dd3a0_13 := review .alternative 4
theorem rule_efda2b8dd3a0_13 (xs : List Item) :
    check_efda2b8dd3a0_13 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_efda2b8dd3a0_13 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_efda2b8dd3a0_13 (List.replicate 4 .no) = .clear := by decide
example : check_efda2b8dd3a0_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_efda2b8dd3a0_13 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第十四条（节选）　城乡规划主管部门、镇人民政府应当组织编制重要区块的城市设计，
组织活动
-/
def check_efda2b8dd3a0_14 : Rule := ⟨"城乡规划主管部门、镇人民政府", .organize, "编制重要区块的城市设计"⟩
theorem rule_efda2b8dd3a0_14 (e : Evidence) :
    review check_efda2b8dd3a0_14 e = .missing ↔ gap check_efda2b8dd3a0_14 e :=
  gap_iff check_efda2b8dd3a0_14 e
example : tests check_efda2b8dd3a0_14 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第十五条（节选）　乡规划、村庄规划、村庄设计由乡（镇）人民政府或者街道办事处组织编制。
机关承办候选逐项核对
-/
def check_efda2b8dd3a0_15 : Rule :=
  ⟨"乡规划、村庄规划、村庄设计", "乡（镇）人民政府", "街道办事处", "组织编制"⟩
theorem rule_efda2b8dd3a0_15 (e : Evidence) :
    review check_efda2b8dd3a0_15 e = .found ↔ (e check_efda2b8dd3a0_15).applicable = .yes ∧
      (documented check_efda2b8dd3a0_15 e check_efda2b8dd3a0_15.first ∨ documented check_efda2b8dd3a0_15 e check_efda2b8dd3a0_15.second) :=
  found_iff check_efda2b8dd3a0_15 e
example : tests check_efda2b8dd3a0_15 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第十六条（节选）　市、县（市）城乡规划主管部门应当依据国家、省有关技术标准、规范，拟订适用于本区域的城乡规划相关实施性技术规定，
依明示要求办理
-/
def check_efda2b8dd3a0_16 : Rule := ⟨"市、县（市）城乡规划主管部门", .instruction, "依据国家、省有关技术标准、规范", "拟订适用于本区域的城乡规划相关实施性技术规定"⟩
theorem rule_efda2b8dd3a0_16 (e : Evidence) :
    review check_efda2b8dd3a0_16 e = .missing ↔ gap check_efda2b8dd3a0_16 e :=
  gap_iff check_efda2b8dd3a0_16 e
example : tests check_efda2b8dd3a0_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文
第十七条　下列建设项目，城乡规划主管部门在作出规划许可决定前，应当将拟许可内容、申请人和利害关系人享有的权利等事项在政府门户网站和建设项目现场等场所进行公告，公告期限不少于十日：
（一）与住宅、学校、医院、养老院等相邻的建设项目；
（二）绿线、紫线、蓝线、黄线范围内的建设项目；
（三）风景名胜区内的建设项目；
（四）规划许可、规划条件依法变更的建设项目；
（五）可能对周边环境造成重大影响的建设项目；
（六）其他可能影响公共利益或者相邻权人合法权益的建设项目。
数量下限 · 「不少于十日」
-/
def check_efda2b8dd3a0_17 := floorMet 10
theorem rule_efda2b8dd3a0_17 (actual : Nat) : check_efda2b8dd3a0_17 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_efda2b8dd3a0_17 9, check_efda2b8dd3a0_17 10, check_efda2b8dd3a0_17 11) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第十八条（节选）　城市重要建设项目的范围以及列支资金的额度由市、县（市）人民政府确定，
决定审批主体
-/
def check_efda2b8dd3a0_18 : Rule := ⟨"城市重要建设项目的范围以及列支资金的额度", "市、县（市）人民政府", .decide, "确定", false, false⟩
theorem rule_efda2b8dd3a0_18 (e : Evidence) :
    review check_efda2b8dd3a0_18 e = .missing ↔ gap check_efda2b8dd3a0_18 e :=
  gap_iff check_efda2b8dd3a0_18 e
example : tests check_efda2b8dd3a0_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第十九条（节选）　开发利用城市公共绿地地下空间的，应当符合建设规范，
标准规范核对
-/
def check_efda2b8dd3a0_19 : Rule := ⟨.technical, "开发利用城市公共绿地地下空间的，", "符合", "建设规范", []⟩
theorem rule_efda2b8dd3a0_19 (e : Evidence) :
    review check_efda2b8dd3a0_19 e = .unmet ↔ gap check_efda2b8dd3a0_19 e :=
  gap_iff check_efda2b8dd3a0_19 e
example : tests check_efda2b8dd3a0_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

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

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第二十条（节选）　不能同步实施的，应当预留相应的空间。
条件义务
-/
def check_efda2b8dd3a0_20 : Clause := .duty "不能同步实施的" "" "预留相应的空间"
theorem rule_efda2b8dd3a0_20 (f : Key → Fact) :
    evaluate check_efda2b8dd3a0_20 f = .opposed ↔ Opposed check_efda2b8dd3a0_20 f :=
  opposed_iff _ _
example : probes check_efda2b8dd3a0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第二十一条（节选）　确需改变公共绿地用地性质的，应当依法先修改总体规划。
条件义务
-/
def check_efda2b8dd3a0_21 : Clause := .duty "确需改变公共绿地用地性质的" "" "依法先修改总体规划"
theorem rule_efda2b8dd3a0_21 (f : Key → Fact) :
    evaluate check_efda2b8dd3a0_21 f = .opposed ↔ Opposed check_efda2b8dd3a0_21 f :=
  opposed_iff _ _
example : probes check_efda2b8dd3a0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第三十三条（节选）　确需用于其他用途的，应当报本级人民政府批准。
条件义务
-/
def check_efda2b8dd3a0_33 : Clause := .duty "确需用于其他用途的" "" "报本级人民政府批准"
theorem rule_efda2b8dd3a0_33 (f : Key → Fact) :
    evaluate check_efda2b8dd3a0_33 f = .opposed ↔ Opposed check_efda2b8dd3a0_33 f :=
  opposed_iff _ _
example : probes check_efda2b8dd3a0_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第四十条（节选）　城乡规划主管部门发现违法建设行为的，应当及时抄告综合行政执法部门进行处理。
条件义务
-/
def check_efda2b8dd3a0_40 : Clause := .duty "城乡规划主管部门发现违法建设行为的" "" "及时抄告综合行政执法部门进行处理"
theorem rule_efda2b8dd3a0_40 (f : Key → Fact) :
    evaluate check_efda2b8dd3a0_40 f = .opposed ↔ Opposed check_efda2b8dd3a0_40 f :=
  opposed_iff _ _
example : probes check_efda2b8dd3a0_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第二十二条（节选）　房屋建筑工程的建设工程规划许可内容包括：（一）建设单位或者个人名称、建设项目名称、建设位置；（二）建设项目的用地范围、用地面积、用地性质、建筑用途、建筑面积、建筑密度、建筑高度、容积率、绿地率和停车泊位数等技术经济指标；
列举前两项归类核对
-/
def check_efda2b8dd3a0_22 : Rule :=
  ⟨"房屋建筑工程的建设工程规划许可内容包括", .member, "建设单位或者个人名称、建设项目名称、建设位置", "建设项目的用地范围、用地面积、用地性质、建筑用途、建筑面积、建筑密度、建筑高度、容积率、绿地率和停车泊位数等技术经济指标"⟩
theorem rule_efda2b8dd3a0_22 (e : Evidence) (i : Position) :
    review check_efda2b8dd3a0_22 e i = .listed ↔
    e.applies check_efda2b8dd3a0_22 i (words check_efda2b8dd3a0_22 i) = .yes ∧
    e.fact check_efda2b8dd3a0_22 i (words check_efda2b8dd3a0_22 i) = .yes :=
  positive_iff check_efda2b8dd3a0_22 e i
example : tests check_efda2b8dd3a0_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第三十条（节选）　特色风貌的保护内容包括：（一）山体、水体、海岸、海岛、沙滩、礁石、湿地、植被等自然要素构成的环境生态风貌；（二）反映本市历史文化传承的城区、街区、古镇古村、建筑物、构筑物、名胜古迹、古树名木等历史文化风貌；
列举前两项归类核对
-/
def check_efda2b8dd3a0_30 : Rule :=
  ⟨"特色风貌的保护内容包括", .member, "山体、水体、海岸、海岛、沙滩、礁石、湿地、植被等自然要素构成的环境生态风貌", "反映本市历史文化传承的城区、街区、古镇古村、建筑物、构筑物、名胜古迹、古树名木等历史文化风貌"⟩
theorem rule_efda2b8dd3a0_30 (e : Evidence) (i : Position) :
    review check_efda2b8dd3a0_30 e i = .listed ↔
    e.applies check_efda2b8dd3a0_30 i (words check_efda2b8dd3a0_30 i) = .yes ∧
    e.fact check_efda2b8dd3a0_30 i (words check_efda2b8dd3a0_30 i) = .yes :=
  positive_iff check_efda2b8dd3a0_30 e i
example : tests check_efda2b8dd3a0_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第二十三条（节选）　下列建设工程应当按照有关法律、法规、城市容貌标准以及城乡建设、市容环卫、交通运输、公安交警等有关部门的要求进行建设，免予申请核发建设工程规划许可证：（一）候车亭、电话亭、岗亭、公共自行车站点；（二）除市、县（市）人民政府确定的主要街道两侧和重要区块的建筑物以外的建筑外立面装修装饰，建筑外墙空调架、防盗窗、太阳能设备等设施以及建筑室内装修装饰；
按共同前提逐项核对前两项归属
-/
def check_efda2b8dd3a0_23 : Rule :=
  ⟨"下列建设工程应当按照有关法律、法规、城市容貌标准以及城乡建设、市容环卫、交通运输、公安交警等有关部门的要求进行建设，免予申请核发建设工程规划许可证", .member, "候车亭、电话亭、岗亭、公共自行车站点", "除市、县（市）人民政府确定的主要街道两侧和重要区块的建筑物以外的建筑外立面装修装饰，建筑外墙空调架、防盗窗、太阳能设备等设施以及建筑室内装修装饰"⟩
theorem rule_efda2b8dd3a0_23 (e : Evidence) (i : Position) :
    review check_efda2b8dd3a0_23 e i = .listed ↔
    e.applies check_efda2b8dd3a0_23 i (words check_efda2b8dd3a0_23 i) = .yes ∧
    e.fact check_efda2b8dd3a0_23 i (words check_efda2b8dd3a0_23 i) = .yes :=
  positive_iff check_efda2b8dd3a0_23 e i
example : tests check_efda2b8dd3a0_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文
第二十五条　除纳入拆迁范围或者规划用地性质为城市、乡（镇）道路用地和绿地与广场用地的外，住宅经房屋安全鉴定机构鉴定属于危房或者因不可抗力等毁损、灭失确需重建、改建的，房屋所有权人可以持房屋及土地权属证明、现状房屋及土地实测图纸（已毁损、灭失的房屋提供证明资料）、建设工程设计方案等材料向乡（镇）人民政府或者街道办事处提出原址重建、改建的申请。乡（镇）人民政府或者街道办事处自受理申请之日起五个工作日内报城乡规划主管部门审批。经审查确需重建、改建的，城乡规划主管部门应当核发建设工程规划许可证或者乡村建设规划许可证。
乡、村庄规划区范围内的重建、改建，城乡规划主管部门可以委托乡（镇）人民政府、街道办事处审批。
重建、改建不得改变原建筑用途，不得突破原建筑基底面积。重建、改建扩大原建筑面积或者增加原建筑高度的，相关部门应当征求相邻权人的意见。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_efda2b8dd3a0_25 := remaining .workday 5
theorem rule_efda2b8dd3a0_25 (used : Nat) :
    (∃ r : Int, check_efda2b8dd3a0_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_efda2b8dd3a0_25 .workday 4, check_efda2b8dd3a0_25 .workday 5, check_efda2b8dd3a0_25 .workday 6, check_efda2b8dd3a0_25 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第二十六条（节选）　建设工程开工前，建设单位应当在施工现场设立建设工程规划许可公告牌，公布建设工程设计方案总平面图，并在建设工程竣工验收前，保持公告牌及其内容的完整，但村民住宅和法律、法规规定不需要公布的建设项目除外。
义务分支的明文例外
-/
def check_efda2b8dd3a0_26 : Rule :=
  ⟨"建设工程开工前，建设单位应当在施工现场设立建设工程规划许可公告牌，公布建设工程设计方案总平面图，并在建设工程竣工验收前，保持公告牌及其内容的完整，但村民住宅和法律、法规规定不需要公布的建设项目除外。", "建设工程开工前，建设单位应当在施工现场设立建设工程规划许可公告牌，公布建设工程设计方案总平面图，并在建设工程竣工验收前，保持公告牌及其内容的完整", "村民住宅和法律、法规规定不需要公布的建设项目", .duty⟩
theorem rule_efda2b8dd3a0_26 (e : Evidence) :
    (review check_efda2b8dd3a0_26 e = .setAside ↔ e.generalCase check_efda2b8dd3a0_26.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_efda2b8dd3a0_26.exception = .yes) ∧
    (e.generalCase check_efda2b8dd3a0_26.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_efda2b8dd3a0_26.exception = .no → review check_efda2b8dd3a0_26 e = active check_efda2b8dd3a0_26 e) :=
  ⟨exception_iff check_efda2b8dd3a0_26 e, ordinary check_efda2b8dd3a0_26 e⟩
example : tests check_efda2b8dd3a0_26 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第二十七条（节选）　城乡规划主管部门可以委托乡（镇）人民政府、街道办事处验线。
主体许可行为
-/
def check_efda2b8dd3a0_27 : Rule := ⟨.may, none, some "城乡规划主管部门", "委托乡（镇）人民政府、街道办事处验线"⟩
theorem rule_efda2b8dd3a0_27 (x : Request) :
    basis check_efda2b8dd3a0_27 x = .allowed ↔ established check_efda2b8dd3a0_27 x :=
  basis_iff check_efda2b8dd3a0_27 x
example : tests check_efda2b8dd3a0_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第二十八条（节选）　建设工程竣工后，竣工实测建筑面积、建筑高度超过建设工程规划许可证确定的建筑面积、建筑高度的数值在合理误差范围内，且不存在未按照建设工程规划许可的内容进行建设的其他情形，城乡规划主管部门按照竣工实测建筑面积、建筑高度核发建设工程规划核实确认书。
指定事件之后的办理记录
-/
def check_efda2b8dd3a0_28 : Rule :=
  ⟨"建设工程竣工", "竣工实测建筑面积、建筑高度超过建设工程规划许可证确定的建筑面积、建筑高度的数值在合理误差范围内，且不存在未按照建设工程规划许可的内容进行建设的其他情形，城乡规划主管部门按照竣工实测建筑面积、建筑高度核发建设工程规划核实确认书", .after⟩
theorem rule_efda2b8dd3a0_28 (e : Evidence) :
    recordedInPhase check_efda2b8dd3a0_28 e = true ↔ e.sameCase = true ∧
    e.context check_efda2b8dd3a0_28.anchor = .yes ∧ e.occurrence check_efda2b8dd3a0_28.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_efda2b8dd3a0_28.mode e = true :=
  timing_iff check_efda2b8dd3a0_28 e
example : tests check_efda2b8dd3a0_28 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第二十九条（节选）　特色风貌保护应当遵循科学规划、严格保护、合理利用的原则，
并列原则核对
-/
def check_efda2b8dd3a0_29 : Rule := ⟨.principles, "特色风貌保护", "遵循", "科学规划", ["严格保护", "合理利用"]⟩
theorem rule_efda2b8dd3a0_29 (e : Evidence) :
    review check_efda2b8dd3a0_29 e = .unmet ↔ gap check_efda2b8dd3a0_29 e :=
  gap_iff check_efda2b8dd3a0_29 e
example : tests check_efda2b8dd3a0_29 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第三十一条（节选）　天台山、神仙居等国家级、省级风景名胜区应当根据风景名胜区规划的要求进行开发利用，
行动与明示依据核对
-/
def check_efda2b8dd3a0_31 : Rule := ⟨"天台山、神仙居等国家级、省级风景名胜区", .reference, "根据风景名胜区规划的要求", "进行开发利用"⟩
theorem rule_efda2b8dd3a0_31 (e : Evidence) :
    review check_efda2b8dd3a0_31 e = .met ↔ fulfilled check_efda2b8dd3a0_31 e :=
  met_iff check_efda2b8dd3a0_31 e
example : tests check_efda2b8dd3a0_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文
第三十二条　城乡规划应当注重岸线、滩涂、海湾、海岛等滨海生态风貌的保护，保持滨海生态自然风貌特色。在市人民政府划定的海岸带范围内禁止下列行为：
（一）筑池养殖和破坏海湾、沙滩、礁石、湿地、河口等特殊地形地貌以及自然景观；
（二）开挖山体、采矿、采石、采砂；
（三）未经审批从事围海、填海、建设堤坝等活动；
（四）法律、法规规定禁止的其他行为。
禁止行为 · 「在市人民政府划定的海岸带范围内禁止下列行为：」
-/
def check_efda2b8dd3a0_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_efda2b8dd3a0_32 (x1 x2 x3 x4 : Bool) :
    check_efda2b8dd3a0_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_efda2b8dd3a0_32, and_assoc]
example : (check_efda2b8dd3a0_32 false false false false, check_efda2b8dd3a0_32 false false false true, check_efda2b8dd3a0_32 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第三十四条（节选）　临海历史文化名城保护范围内不得新建影响古城景观的高架桥、高层建筑等建设项目。
直接禁止行为
-/
def check_efda2b8dd3a0_34 : Rule := ⟨.direct, "临海历史文化名城保护范围内", "", "新建影响古城景观的高架桥、高层建筑等建设项目"⟩
theorem rule_efda2b8dd3a0_34 (e : Evidence) :
    review check_efda2b8dd3a0_34 e = .conflict ↔ conflictFacts check_efda2b8dd3a0_34 e :=
  conflict_iff check_efda2b8dd3a0_34 e
example : tests check_efda2b8dd3a0_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第三十五条（节选）　历史文化街区、名镇、名村应当按照保护规划，在核心保护范围内，除新建、改建必要的基础设施和公共服务设施外，不得进行与保护无关的新建、改建、扩建活动。
对应履行行为与禁止行为
-/
def check_efda2b8dd3a0_35 : Rule :=
  ⟨"历史文化街区、名镇、名村", "按照保护规划，在核心保护范围内，除新建、改建必要的基础设施和公共服务设施外", "进行与保护无关的新建、改建、扩建活动"⟩
theorem rule_efda2b8dd3a0_35 (e : Evidence) :
    (review check_efda2b8dd3a0_35 e = .bothMet ↔
      e.scope check_efda2b8dd3a0_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_efda2b8dd3a0_35.required = .yes ∧ e.occurred check_efda2b8dd3a0_35.forbidden = .no) ∧
    (review check_efda2b8dd3a0_35 e = .bothFailed ↔
      e.scope check_efda2b8dd3a0_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_efda2b8dd3a0_35.required = .no ∧ e.occurred check_efda2b8dd3a0_35.forbidden = .yes) :=
  outcomes check_efda2b8dd3a0_35 e
example : tests check_efda2b8dd3a0_35 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第三十八条（节选）　任何单位和个人有权向城乡规划主管部门和其他有关部门举报违反城乡规划的行为。
主体权利行使
-/
def check_efda2b8dd3a0_38 : Rule := ⟨.right, none, some "任何单位和个人", "向城乡规划主管部门和其他有关部门举报违反城乡规划的行为"⟩
theorem rule_efda2b8dd3a0_38 (x : Request) :
    basis check_efda2b8dd3a0_38 x = .entitled ↔ established check_efda2b8dd3a0_38 x :=
  basis_iff check_efda2b8dd3a0_38 x
example : tests check_efda2b8dd3a0_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第三十九条（节选）　城乡规划主管部门和综合行政执法部门可以将单位和个人的城乡规划违法信息记入社会诚信档案，及时向社会公布违法者名单。
许可条件与完整事项
-/
def check_efda2b8dd3a0_39 : Rule := ⟨.may, none, some "城乡规划主管部门和综合行政执法部门", .none, "将单位和个人的城乡规划违法信息记入社会诚信档案，及时向社会公布违法者名单"⟩
theorem rule_efda2b8dd3a0_39 (e : Evidence) :
    review check_efda2b8dd3a0_39 e = .allowed ↔ established check_efda2b8dd3a0_39 e :=
  established_iff check_efda2b8dd3a0_39 e
example : tests check_efda2b8dd3a0_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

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

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第四十一条（节选）　乡（镇）人民政府、街道办事处应当加强日常巡查工作，及时发现和制止违法建设行为，并依法查处或者协助查处。
乡镇和街道职责
-/
def check_efda2b8dd3a0_41 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强日常巡查工作，及时发现和制止违法建设行为，并依法查处或者协助查处", false⟩
theorem rule_efda2b8dd3a0_41 (xs : List Entry) :
    review check_efda2b8dd3a0_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efda2b8dd3a0_41 x :=
  witness _ _
example : tests check_efda2b8dd3a0_41 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第四十二条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_efda2b8dd3a0_42 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_efda2b8dd3a0_42 (e : Evidence) :
    review check_efda2b8dd3a0_42 e = .refer ↔ directs check_efda2b8dd3a0_42 e :=
  refer_iff check_efda2b8dd3a0_42 e
example : tests check_efda2b8dd3a0_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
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

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文
第四十三条　违反本条例第二十六条规定，建设单位未按照要求在施工现场设立建设工程规划许可公告牌的，由城乡规划主管部门责令限期改正；逾期未改正的，处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_efda2b8dd3a0_43 := inBand 1000000 2000000
theorem rule_efda2b8dd3a0_43 (fen : Nat) :
    check_efda2b8dd3a0_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_efda2b8dd3a0_43 999999, check_efda2b8dd3a0_43 1000000, check_efda2b8dd3a0_43 2000000, check_efda2b8dd3a0_43 2000001) =
    (false, true, true, false) := by decide

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文
第四十四条　违反本条例第二十七条第一款规定，建设单位或者个人未申请验线擅自施工，或者验线不合格擅自施工的，由城乡规划主管部门或者乡（镇）人民政府责令停止施工，补办相关手续，可以对单位处一万元以上五万元以下罚款，对个人处二千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_efda2b8dd3a0_44 := inBand 1000000 5000000
theorem rule_efda2b8dd3a0_44 (fen : Nat) :
    check_efda2b8dd3a0_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_efda2b8dd3a0_44 999999, check_efda2b8dd3a0_44 1000000, check_efda2b8dd3a0_44 5000000, check_efda2b8dd3a0_44 5000001) =
    (false, true, true, false) := by decide

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文
第四十六条　违法建筑处置决定应当抄告供电、供水、供气等单位。
单位或者个人就违法建筑申请办理供电、供水、供气等手续的，违法建筑处置决定执行完毕前，有关单位不得办理供电、供水、供气等手续；对违法建筑进行施工作业的，有关单位不得提供施工用电、用水、用气。
供电、供水、供气单位违反本条第二款规定的，由城乡规划主管部门没收违法所得，可以并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_efda2b8dd3a0_46 := inBand 1000000 5000000
theorem rule_efda2b8dd3a0_46 (fen : Nat) :
    check_efda2b8dd3a0_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_efda2b8dd3a0_46 999999, check_efda2b8dd3a0_46 1000000, check_efda2b8dd3a0_46 5000000, check_efda2b8dd3a0_46 5000001) =
    (false, true, true, false) := by decide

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

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第四十七条（节选）　违法行为人在收到限期拆除违法建筑决定后，应当在决定载明的期限内自行拆除违法建筑，并清理现场。
条件下的两项义务
-/
def check_efda2b8dd3a0_47 : Branch := ⟨.dd, "违法行为人在收到限期拆除违法建筑决定后", "", "在决定载明的期限内自行拆除违法建筑", "清理现场"⟩
theorem rule_efda2b8dd3a0_47 (e) :
    evaluate check_efda2b8dd3a0_47 e = .opposed ↔ Violated check_efda2b8dd3a0_47 e :=
  conflict_iff _ _
example : tests check_efda2b8dd3a0_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第四十八条（节选）　乡（镇）人民政府、街道办事处、城乡规划主管部门和其他有关部门有下列情形之一的，由本级人民政府、上级城乡规划主管部门或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未按照法定程序制定、修改城乡规划的；（二）超越法定职权或者对不符合法定条件的申请人准予规划许可，或者对符合法定条件的申请人不予规划许可的；（三）违反规定批准变更用地性质、容积率等规划条件的；（四）发现违法建设行为，不予查处或者接到举报、控告后不依法处理的；（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举情形择一核对
-/
def check_efda2b8dd3a0_48 : Rule := ⟨"乡（镇）人民政府、街道办事处、城乡规划主管部门和其他有关部门有", "下列情形之一的，由本级人民政府、上级城乡规划主管部门或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分",
    "未按照法定程序制定、修改城乡规划的", "超越法定职权或者对不符合法定条件的申请人准予规划许可，或者对符合法定条件的申请人不予规划许可的", ["违反规定批准变更用地性质、容积率等规划条件的", "发现违法建设行为，不予查处或者接到举报、控告后不依法处理的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"], some "有其他玩忽职守、滥用职权、徇私舞弊行为的"⟩
theorem rule_efda2b8dd3a0_48 (e : Evidence) :
    review check_efda2b8dd3a0_48 e = .triggered ↔ hit check_efda2b8dd3a0_48 e :=
  hit_iff check_efda2b8dd3a0_48 e
example : tests check_efda2b8dd3a0_48 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第四十九条（节选）　本条例所称绿线，是指城乡规划中确定的各类绿地范围的控制线。
定义的属类与限定语核对
-/
def check_efda2b8dd3a0_49 : Rule :=
  ⟨"绿线", "城乡规划中确定的各类绿地范围", "控制线", []⟩
theorem rule_efda2b8dd3a0_49 (e : Evidence) :
    review check_efda2b8dd3a0_49 e = .matched ↔ fits check_efda2b8dd3a0_49 e :=
  matched_iff check_efda2b8dd3a0_49 e
example : tests check_efda2b8dd3a0_49 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《台州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811330651a3
原文节选
第五十条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_efda2b8dd3a0_50 := reached 20170301
theorem rule_efda2b8dd3a0_50 (d : Nat) (h : check_efda2b8dd3a0_50 d) (later : Nat) (le : d ≤ later) :
    check_efda2b8dd3a0_50 later := reached_later h le
example : ¬ check_efda2b8dd3a0_50 20170228 ∧ check_efda2b8dd3a0_50 20170301 := by
  unfold check_efda2b8dd3a0_50 reached
  decide

end LocalLaw.Supplement
