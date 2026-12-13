import LocalLaw.ActionRows
import LocalLaw.Activities
import LocalLaw.Alternatives
import LocalLaw.ApplicationRoutes
import LocalLaw.BasisActions
import LocalLaw.Benchmarks
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Circumstances
import LocalLaw.Communications
import LocalLaw.Conditional
import LocalLaw.ConditionalPairs
import LocalLaw.ConditionalRoutes
import LocalLaw.FilingRoutes
import LocalLaw.ItemReviews
import LocalLaw.JointTasks
import LocalLaw.LocalDefinitions
import LocalLaw.LocalReferrals
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.OptionRoutes
import LocalLaw.Procedure
import LocalLaw.QualifiedEvents
import LocalLaw.RecordOrder
import LocalLaw.ScopedActs
import LocalLaw.StatedAims
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第一条（节选）　为了规范备案审查工作，加强对规范性文件的监督，保障宪法和法律实施，维护国家法制统一，根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_eed3188b8ce7_1 : Rule :=
  ⟨"规范备案审查工作", "加强对规范性文件的监督", ["保障宪法和法律实施", "维护国家法制统一"], (some "根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合自治区实际")⟩
theorem rule_eed3188b8ce7_1 (e : Evidence) :
    review check_eed3188b8ce7_1 e = .allSupported ↔ aligned check_eed3188b8ce7_1 e :=
  allSupported_iff check_eed3188b8ce7_1 e
example : tests check_eed3188b8ce7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第二条（节选）　自治区各级人民代表大会常务委员会对规范性文件的备案审查，适用本条例。
独立分句的直接适用与事项核对
-/
def check_eed3188b8ce7_2 : Rule :=
  ⟨none, "自治区各级人民代表大会常务委员会对规范性文件的备案审查", .direct, "本条例", false⟩
theorem rule_eed3188b8ce7_2 (e : Evidence) :
    review check_eed3188b8ce7_2 e = expected check_eed3188b8ce7_2 ↔ applies check_eed3188b8ce7_2 e :=
  conclusion_iff check_eed3188b8ce7_2 e
example : tests check_eed3188b8ce7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第三条（节选）　本条例所称规范性文件，是指各级人民代表大会、县级以上人民代表大会常务委员会、人民政府、监察委员会、人民法院、人民检察院等（以下称制定机关）依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织权利、义务，具有普遍约束力，可以反复适用的文件。
地方文件明列术语与完整释义
-/
def check_eed3188b8ce7_3 : Rule :=
  ⟨"规范性文件", "各级人民代表大会、县级以上人民代表大会常务委员会、人民政府、监察委员会、人民法院、人民检察院等（以下称制定机关）依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织权利、义务，具有普遍约束力，可以反复适用的文件"⟩
theorem rule_eed3188b8ce7_3 (e : Review) :
    assess check_eed3188b8ce7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eed3188b8ce7_3.term = .yes ∧
      ((e.description check_eed3188b8ce7_3.meaning = .yes ∧ e.usage check_eed3188b8ce7_3.term = .no) ∨
       (e.description check_eed3188b8ce7_3.meaning = .no ∧ e.usage check_eed3188b8ce7_3.term = .yes)) :=
  conflict_iff check_eed3188b8ce7_3 e
example : tests check_eed3188b8ce7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第四条（节选）　备案审查工作应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
核对同一事项的多项行动记录
-/
def check_eed3188b8ce7_4 : Rule :=
  ⟨"备案审查工作应当", ["坚持以习近平新时代中国特色社会主义思想为指导", "贯彻习近平法治思想", "坚持党的领导、人民当家作主、依法治国有机统一", "坚持有件必备、有备必审、有错必纠", "保证党中央决策部署贯彻落实", "保障宪法和法律实施", "保护公民、法人和其他组织的合法权益", "维护国家法制统一"]⟩
theorem rule_eed3188b8ce7_4 (e : Evidence) :
    (review check_eed3188b8ce7_4 e = .supported ↔
      check_eed3188b8ce7_4.actions ≠ [] ∧ e.scope check_eed3188b8ce7_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eed3188b8ce7_4.actions, e.action s = .yes) ∧
    (review check_eed3188b8ce7_4 e = .gap ↔
      check_eed3188b8ce7_4.actions ≠ [] ∧ e.scope check_eed3188b8ce7_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eed3188b8ce7_4.actions, e.action s = .no) :=
  outcomes check_eed3188b8ce7_4 e
example : tests check_eed3188b8ce7_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第五条（节选）　县级以上人民代表大会各专门委员会、常务委员会其他工作机构按照职责分工，负责对相关规范性文件开展同步审查等工作。
授权范围和办理记录
-/
def check_eed3188b8ce7_5 : Rule :=
  ⟨"县级以上人民代表大会各专门委员会、常务委员会其他工作机构", .authorization, "按照职责分工", "负责对相关规范性文件开展同步审查等工作"⟩
theorem rule_eed3188b8ce7_5 (e : Evidence) :
    review check_eed3188b8ce7_5 e = .recorded ↔ e.scope check_eed3188b8ce7_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eed3188b8ce7_5 e = .yes ∧ e.record check_eed3188b8ce7_5.action = .yes ∧
      e.follows check_eed3188b8ce7_5.basis check_eed3188b8ce7_5.action = .yes :=
  recorded_iff check_eed3188b8ce7_5 e
example : tests check_eed3188b8ce7_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第六条（节选）　县级以上人民代表大会常务委员会应当加强规范性文件备案审查工作的组织领导，加强备案审查制度和能力建设，建立健全备案审查统筹协调、衔接联动等工作机制。
并列三项任务
-/
def check_eed3188b8ce7_6 : Rule := ⟨"县级以上人民代表大会常务委员会", "加强规范性文件备案审查工作的组织领导", "加强备案审查制度和能力建设", ["建立健全备案审查统筹协调、衔接联动等工作机制"]⟩
theorem rule_eed3188b8ce7_6 (x : Record) :
    review check_eed3188b8ce7_6 x = .missing ↔ gap check_eed3188b8ce7_6 x :=
  missing_iff check_eed3188b8ce7_6 x
example : tests check_eed3188b8ce7_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第七条（节选）　备案审查工作应当与代表工作相结合，
结合关系核对
-/
def check_eed3188b8ce7_7 : Rule := ⟨"备案审查工作", .relation, "与", "代表工作", "相结合"⟩
theorem rule_eed3188b8ce7_7 (e : Evidence) :
    review check_eed3188b8ce7_7 e = .met ↔ fulfilled check_eed3188b8ce7_7 e :=
  met_iff check_eed3188b8ce7_7 e
example : tests check_eed3188b8ce7_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第八条（节选）　县级以上人民代表大会常务委员会应当加强备案审查工作联系。
加强工作
-/
def check_eed3188b8ce7_8 : Rule := ⟨"县级以上人民代表大会常务委员会", .strengthen, "备案审查工作联系"⟩
theorem rule_eed3188b8ce7_8 (e : Evidence) :
    review check_eed3188b8ce7_8 e = .missing ↔ gap check_eed3188b8ce7_8 e :=
  gap_iff check_eed3188b8ce7_8 e
example : tests check_eed3188b8ce7_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第九条（节选）　制定机关应当依照法定权限和程序制定、发布规范性文件，明确负责规范性文件报送备案工作的机构和人员，
遵照依据核对
-/
def check_eed3188b8ce7_9 : Rule := ⟨"制定机关", .source, "依照", "法定权限和程序制定、发布规范性文件", "明确负责规范性文件报送备案工作的机构和人员"⟩
theorem rule_eed3188b8ce7_9 (e : Evidence) :
    review check_eed3188b8ce7_9 e = .met ↔ fulfilled check_eed3188b8ce7_9 e :=
  met_iff check_eed3188b8ce7_9 e
example : tests check_eed3188b8ce7_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第十条（节选）　设区的市人民政府制定的规章，在报送本级人民代表大会常务委员会备案的同时，还应当报送自治区人民代表大会常务委员会备案。
登记备案要求
-/
def check_eed3188b8ce7_10 : Rule := ⟨"设区的市人民政府制定的规章，在报送本级人民代表大会常务委员会备案的同时，还", none, "报送自治区人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_eed3188b8ce7_10 (e : Evidence) :
    review check_eed3188b8ce7_10 e = .missing ↔ gap check_eed3188b8ce7_10 e :=
  gap_iff check_eed3188b8ce7_10 e
example : tests check_eed3188b8ce7_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第十一条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）设区的市、县（市、区）人民代表大会及其常务委员会制定的规范性文件；（二）乡、民族乡、镇人民代表大会制定的规范性文件；（三）依法应当报送备案的其他规范性文件。
按项核对办理要求
-/
def check_eed3188b8ce7_11 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["设区的市、县（市、区）人民代表大会及其常务委员会制定的规范性文件", "乡、民族乡、镇人民代表大会制定的规范性文件", "依法应当报送备案的其他规范性文件"]⟩
theorem rule_eed3188b8ce7_11 (i : Nat) (e : Evidence) :
    review check_eed3188b8ce7_11 i e = positive check_eed3188b8ce7_11.mode ↔
    e.scope check_eed3188b8ce7_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eed3188b8ce7_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eed3188b8ce7_11 i e
example : tests check_eed3188b8ce7_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第十二条（节选）　地区所辖县人民代表大会及其常务委员会制定的规范性文件，报送自治区人民代表大会常务委员会地区工作委员会备案。
备案报送路径与载明机关
-/
def check_eed3188b8ce7_12 : Rule :=
  ⟨"地区所辖县人民代表大会及其常务委员会制定的规范性文件，报送", "自治区人民代表大会常务委员会地区工作委员会", .committee⟩
theorem rule_eed3188b8ce7_12 (e : Evidence) :
    review check_eed3188b8ce7_12 e = .matched ↔ confirmed check_eed3188b8ce7_12 e :=
  matched_iff check_eed3188b8ce7_12 e
example : tests check_eed3188b8ce7_12 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文
第十三条　规范性文件应当自公布之日起三十日内报送备案。
规范性文件报送备案，应当提交备案报告、规范性文件正式文本、有关修改或者废止的决定和说明等有关文件，有公布该规范性文件公告的，还应当报送公告。制定机关应当按照规定的格式标准和要求报送一式二份的纸质备案文件及其电子文本。电子文本应当通过备案审查信息平台报送。
日数余量 · 「自公布之日起三十日内」
-/
def check_eed3188b8ce7_13 := remaining .day 30
theorem rule_eed3188b8ce7_13 (used : Nat) :
    (∃ r : Int, check_eed3188b8ce7_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eed3188b8ce7_13 .day 29, check_eed3188b8ce7_13 .day 30, check_eed3188b8ce7_13 .day 31, check_eed3188b8ce7_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文
第二十三条　备案审查工作机构收到不属于本级人民代表大会常务委员会备案审查范围的审查要求或者审查建议，应当在十日内移送有关机关处理。移送时，可以提出研究处理的意见建议。
对有关机关移送县级以上人民代表大会常务委员会审查的规范性文件，由备案审查工作机构按照本条例相关规定审查处理。
日数余量 · 「十日内」
-/
def check_eed3188b8ce7_23 := remaining .day 10
theorem rule_eed3188b8ce7_23 (used : Nat) :
    (∃ r : Int, check_eed3188b8ce7_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_eed3188b8ce7_23 .day 9, check_eed3188b8ce7_23 .day 10, check_eed3188b8ce7_23 .day 11, check_eed3188b8ce7_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文
第二十九条　人民代表大会有关专门委员会或者常务委员会工作机构应当自收到分送的报备文件之日起三十日内提出书面审查意见，并将书面审查意见反馈备案审查工作机构；备案审查工作机构应当自登记之日起三个月内完成审查工作。
特殊情况需要延长审查时间的，经备案审查工作机构负责人批准，可以延长三十日。
日数余量 · 「自收到分送的报备文件之日起三十日内」
-/
def check_eed3188b8ce7_29 := remaining .day 30
theorem rule_eed3188b8ce7_29 (used : Nat) :
    (∃ r : Int, check_eed3188b8ce7_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eed3188b8ce7_29 .day 29, check_eed3188b8ce7_29 .day 30, check_eed3188b8ce7_29 .day 31, check_eed3188b8ce7_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文
第三十二条　制定机关收到书面审查意见后，应当在六十日内提出修改或者废止规范性文件的书面处理意见，并将书面处理意见报送人民代表大会常务委员会；逾期未报送书面处理意见的，备案审查工作机构可以督促制定机关，要求其限期报送。
日数余量 · 「六十日内」
-/
def check_eed3188b8ce7_32 := remaining .day 60
theorem rule_eed3188b8ce7_32 (used : Nat) :
    (∃ r : Int, check_eed3188b8ce7_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_eed3188b8ce7_32 .day 59, check_eed3188b8ce7_32 .day 60, check_eed3188b8ce7_32 .day 61, check_eed3188b8ce7_32 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文
第三十七条　人民代表大会常务委员会会议审议认为规范性文件需要撤销的，应当作出撤销决定，并向社会公布。
人民代表大会常务委员会会议要求修改、废止、清理规范性文件的，制定机关应当及时处理，并在处理后三十日内向人民代表大会常务委员会书面报告处理情况。
日数余量 · 「三十日内」
-/
def check_eed3188b8ce7_37 := remaining .day 30
theorem rule_eed3188b8ce7_37 (used : Nat) :
    (∃ r : Int, check_eed3188b8ce7_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eed3188b8ce7_37 .day 29, check_eed3188b8ce7_37 .day 30, check_eed3188b8ce7_37 .day 31, check_eed3188b8ce7_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第十五条（节选）　每年1月31日前，制定机关应当将上一年度制定、修改和废止的规范性文件目录报送备案审查工作机构。
事前履责分支核对
-/
def check_eed3188b8ce7_15 : Rule := ⟨"每年1月31日前", .before, "制定机关", .duty, "将上一年度制定、修改和废止的规范性文件目录报送备案审查工作机构"⟩
theorem rule_eed3188b8ce7_15 (e : Evidence) :
    favorable (review check_eed3188b8ce7_15 e) ↔ supported check_eed3188b8ce7_15 e :=
  review_iff check_eed3188b8ce7_15 e
example : tests check_eed3188b8ce7_15 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第十六条（节选）　县级以上人民代表大会常务委员会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_eed3188b8ce7_16 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_eed3188b8ce7_16 (e : Evidence) :
    documented check_eed3188b8ce7_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_eed3188b8ce7_16.matter = .yes ∧
      e.identified check_eed3188b8ce7_16.basis = .yes ∧ e.fits check_eed3188b8ce7_16.matter check_eed3188b8ce7_16.basis = .yes ∧
      condition check_eed3188b8ce7_16.mode e = true ∧ e.performed check_eed3188b8ce7_16.basis check_eed3188b8ce7_16.action = .yes :=
  documented_iff check_eed3188b8ce7_16 e
example : tests check_eed3188b8ce7_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文
第十七条　备案审查工作机构对报送备案的规范性文件登记后，应当依职权主动进行审查，并自备案登记之日起五个工作日内，按照职责分工，分送人民代表大会有关专门委员会或者常务委员会工作机构进行同步审查。
工作日数余量 · 「自备案登记之日起五个工作日内」
-/
def check_eed3188b8ce7_17 := remaining .workday 5
theorem rule_eed3188b8ce7_17 (used : Nat) :
    (∃ r : Int, check_eed3188b8ce7_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_eed3188b8ce7_17 .workday 4, check_eed3188b8ce7_17 .workday 5, check_eed3188b8ce7_17 .workday 6, check_eed3188b8ce7_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第十八条（节选）　对规范性文件进行审查，发现存在下列情形之一的，应当提出审查意见：（一）与党中央重大决策部署不相符或者与国家的重大改革方向不一致；（二）超越权限，减损公民、法人和其他组织的权利或者增加其义务；（三）违反法律、法规、上级或者本级人民代表大会及其常务委员会的决议、决定规定；（四）违反法定程序；（五）采取的措施与其目的不符合比例原则；（六）明显违背社会主义核心价值观和公序良俗；（七）因现实情况发生重大变化而不宜继续施行；（八）其他违反法律、法规或者明显不适当的情形。
列举情形择一核对
-/
def check_eed3188b8ce7_18 : Rule := ⟨"对规范性文件进行审查，发现存在", "下列情形之一的，应当提出审查意见",
    "与党中央重大决策部署不相符或者与国家的重大改革方向不一致", "超越权限，减损公民、法人和其他组织的权利或者增加其义务", ["违反法律、法规、上级或者本级人民代表大会及其常务委员会的决议、决定规定", "违反法定程序", "采取的措施与其目的不符合比例原则", "明显违背社会主义核心价值观和公序良俗", "因现实情况发生重大变化而不宜继续施行", "其他违反法律、法规或者明显不适当的情形"], some "其他违反法律、法规或者明显不适当的情形"⟩
theorem rule_eed3188b8ce7_18 (e : Evidence) :
    review check_eed3188b8ce7_18 e = .triggered ↔ hit check_eed3188b8ce7_18 e :=
  hit_iff check_eed3188b8ce7_18 e
example : tests check_eed3188b8ce7_18 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第二十四条（节选）　经研究，审查建议有下列情形之一的，可以不予启动审查程序：（一）建议审查的规范性文件已经修改或者废止；（二）制定机关对建议审查的规范性文件明确表示同意修改或者废止；（三）对建议审查的规范性文件的同一规定进行过审查，已有审查结论；（四）建议审查的理由不明确或者明显不成立；（五）其他不予启动审查程序的情形。
列举情形择一核对
-/
def check_eed3188b8ce7_24 : Rule := ⟨"经研究，审查建议有", "下列情形之一的，可以不予启动审查程序",
    "建议审查的规范性文件已经修改或者废止", "制定机关对建议审查的规范性文件明确表示同意修改或者废止", ["对建议审查的规范性文件的同一规定进行过审查，已有审查结论", "建议审查的理由不明确或者明显不成立", "其他不予启动审查程序的情形"], some "其他不予启动审查程序的情形"⟩
theorem rule_eed3188b8ce7_24 (e : Evidence) :
    review check_eed3188b8ce7_24 e = .triggered ↔ hit check_eed3188b8ce7_24 e :=
  hit_iff check_eed3188b8ce7_24 e
example : tests check_eed3188b8ce7_24 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第十九条（节选）　县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则、宪法精神情形的，由自治区人民代表大会常务委员会向全国人民代表大会常务委员会书面提出审查请求。
完整前件与指定办理分支
-/
def check_eed3188b8ce7_19 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则、宪法精神情形的", "由自治区人民代表大会常务委员会向全国人民代表大会常务委员会书面提出审查请求", .assignment⟩
theorem rule_eed3188b8ce7_19 (e : Evidence) :
    applyRule check_eed3188b8ce7_19 e = result check_eed3188b8ce7_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eed3188b8ce7_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eed3188b8ce7_19.response = .yes :=
  triggered_iff check_eed3188b8ce7_19 e
example : tests check_eed3188b8ce7_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第二十条（节选）　备案审查工作机构收到审查要求后，应当接收、登记、审查，同时分送人民代表大会有关专门委员会或者常务委员会工作机构进行审查，提出意见。
事后履责分支核对
-/
def check_eed3188b8ce7_20 : Rule := ⟨"备案审查工作机构收到审查要求后", .after, "", .duty, "接收、登记、审查，同时分送人民代表大会有关专门委员会或者常务委员会工作机构进行审查，提出意见"⟩
theorem rule_eed3188b8ce7_20 (e : Evidence) :
    favorable (review check_eed3188b8ce7_20 e) ↔ supported check_eed3188b8ce7_20 e :=
  review_iff check_eed3188b8ce7_20 e
example : tests check_eed3188b8ce7_20 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第二十一条（节选）　本条例第二十条规定以外的其他国家机关、社会团体、企业事业组织以及公民认为规范性文件有本条例第十八条所列情形的，可以向有审查权的人民代表大会常务委员会（自治区人民代表大会常务委员会地区工作委员会）书面提出审查建议，由备案审查工作机构接收、登记、审查，必要时分送人民代表大会有关专门委员会或者常务委员会工作机构进行审查，提出意见。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eed3188b8ce7_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例第二十条规定以外的其他国家机关、社会团体、企业事业组织以及公民认为规范性文件有本条例第十八条所列情形的" && !excepted && true then some "可以向有审查权的人民代表大会常务委员会（自治区人民代表大会常务委员会地区工作委员会）书面提出审查建议，由备案审查工作机构接收、登记、审查，必要时分送人民代表大会有关专门委员会或者常务委员会工作机构进行审查，提出意见" else none
theorem rule_eed3188b8ce7_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eed3188b8ce7_21 s c e stage).isSome = true ↔
    s = true ∧ c "本条例第二十条规定以外的其他国家机关、社会团体、企业事业组织以及公民认为规范性文件有本条例第十八条所列情形的" = true ∧ e = false := by
  simp [check_eed3188b8ce7_21, and_assoc, apply_ite Option.isSome]
example : check_eed3188b8ce7_21 true (fun _ => true) false 0 = some "可以向有审查权的人民代表大会常务委员会（自治区人民代表大会常务委员会地区工作委员会）书面提出审查建议，由备案审查工作机构接收、登记、审查，必要时分送人民代表大会有关专门委员会或者常务委员会工作机构进行审查，提出意见" := rfl
example : check_eed3188b8ce7_21 true (fun _ => false) false 0 = none := rfl
example : check_eed3188b8ce7_21 true (fun _ => true) true 0 = none := rfl
example : check_eed3188b8ce7_21 false (fun _ => true) false 1 = none := rfl

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第三十五条（节选）　自治区人民代表大会常务委员会备案审查工作机构审查认为，设区的市的人民政府规章存在本条例第十八条所列情形应当予以纠正的，提出书面审查意见，移交自治区人民政府或者设区的市人民代表大会常务委员会处理，并要求反馈处理结果。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_eed3188b8ce7_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "自治区人民代表大会常务委员会备案审查工作机构审查认为，设区的市的人民政府规章存在本条例第十八条所列情形应当予以纠正的" && !excepted && true then some "提出书面审查意见，移交自治区人民政府或者设区的市人民代表大会常务委员会处理，并要求反馈处理结果" else none
theorem rule_eed3188b8ce7_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_eed3188b8ce7_35 s c e stage).isSome = true ↔
    s = true ∧ c "自治区人民代表大会常务委员会备案审查工作机构审查认为，设区的市的人民政府规章存在本条例第十八条所列情形应当予以纠正的" = true ∧ e = false := by
  simp [check_eed3188b8ce7_35, and_assoc, apply_ite Option.isSome]
example : check_eed3188b8ce7_35 true (fun _ => true) false 0 = some "提出书面审查意见，移交自治区人民政府或者设区的市人民代表大会常务委员会处理，并要求反馈处理结果" := rfl
example : check_eed3188b8ce7_35 true (fun _ => false) false 0 = none := rfl
example : check_eed3188b8ce7_35 true (fun _ => true) true 0 = none := rfl
example : check_eed3188b8ce7_35 false (fun _ => true) false 1 = none := rfl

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

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第二十二条（节选）　审查要求或者审查建议的内容不完整的，备案审查工作机构应当告知审查要求、审查建议提起人予以补充。
条件义务
-/
def check_eed3188b8ce7_22 : Clause := .duty "审查要求或者审查建议的内容不完整的" "备案审查工作机构" "告知审查要求、审查建议提起人予以补充"
theorem rule_eed3188b8ce7_22 (f : Key → Fact) :
    evaluate check_eed3188b8ce7_22 f = .opposed ↔ Opposed check_eed3188b8ce7_22 f :=
  opposed_iff _ _
example : probes check_eed3188b8ce7_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第三十九条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关。
条件义务
-/
def check_eed3188b8ce7_39 : Clause := .duty "对移送的规范性文件开展审查的" "备案审查工作机构" "及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关"
theorem rule_eed3188b8ce7_39 (f : Key → Fact) :
    evaluate check_eed3188b8ce7_39 f = .opposed ↔ Opposed check_eed3188b8ce7_39 f :=
  opposed_iff _ _
example : probes check_eed3188b8ce7_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第二十五条（节选）　备案审查工作机构、人民代表大会有关专门委员会或者常务委员会工作机构可以对下列规范性文件开展专项审查：（一）涉及党中央决策部署、国家重大改革和政策调整的；（二）涉及重要法律、法规实施的；（三）涉及人民群众切身利益和社会普遍关注的重大问题的；（四）上级、本级人民代表大会及其常务委员会的决议、决定和本级人民代表大会常务委员会的监督工作计划要求进行专项审查的；（五）发现特定领域规范性文件存在共性问题的；（六）其他需要进行专项审查的。
按项核对可选方式
-/
def check_eed3188b8ce7_25 : Rule :=
  ⟨"备案审查工作机构、人民代表大会有关专门委员会或者常务委员会工作机构可以对下列规范性文件开展专项审查：", .option, ["涉及党中央决策部署、国家重大改革和政策调整的", "涉及重要法律、法规实施的", "涉及人民群众切身利益和社会普遍关注的重大问题的", "上级、本级人民代表大会及其常务委员会的决议、决定和本级人民代表大会常务委员会的监督工作计划要求进行专项审查的", "发现特定领域规范性文件存在共性问题的", "其他需要进行专项审查的"]⟩
theorem rule_eed3188b8ce7_25 (i : Nat) (e : Evidence) :
    review check_eed3188b8ce7_25 i e = positive check_eed3188b8ce7_25.mode ↔
    e.scope check_eed3188b8ce7_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eed3188b8ce7_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eed3188b8ce7_25 i e
example : tests check_eed3188b8ce7_25 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第二十六条（节选）　县级以上人民代表大会常务委员会及其备案审查工作机构根据需要，可以对涉及重要法律制定或者修改、社会公共利益等方面的规范性文件组织开展集中清理，督促有关方面及时修改或者废止不符合、不衔接、不适应法律规定、中央精神、时代要求的规定，并及时制定配套规定。
可选行为记录
-/
def check_eed3188b8ce7_26 : Rule :=
  ⟨"县级以上人民代表大会常务委员会及其备案审查工作机构根据需要，", "对涉及重要法律制定或者修改、社会公共利益等方面的规范性文件组织开展集中清理，督促有关方面及时修改或者废止不符合、不衔接、不适应法律规定、中央精神、时代要求的规定，并及时制定配套规定", .ordinary⟩
theorem rule_eed3188b8ce7_26 (e : Evidence) :
    (review check_eed3188b8ce7_26 e = success check_eed3188b8ce7_26.mode ↔
      e.scope check_eed3188b8ce7_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eed3188b8ce7_26 e = .yes ∧ e.actionRecord check_eed3188b8ce7_26.action = .yes) ∧
    (review check_eed3188b8ce7_26 e = .unused ↔
      e.scope check_eed3188b8ce7_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eed3188b8ce7_26 e, unused_iff check_eed3188b8ce7_26 e⟩
example : tests check_eed3188b8ce7_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第二十七条（节选）　备案审查工作机构、人民代表大会有关专门委员会或者常务委员会工作机构在审查规范性文件时，应当加强调查研究，
正向行为及其限定核对
-/
def check_eed3188b8ce7_27 : Rule :=
  ⟨"备案审查工作机构、人民代表大会有关专门委员会或者常务委员会工作机构在审查规范性文件时，", .duty, none, "加强", "调查研究"⟩
theorem rule_eed3188b8ce7_27 (e : Evidence) :
    review check_eed3188b8ce7_27 e = .fulfilled ∨ review check_eed3188b8ce7_27 e = .exercised ∨
      review check_eed3188b8ce7_27 e = .prohibited ↔ occurred check_eed3188b8ce7_27 e :=
  event_iff check_eed3188b8ce7_27 e
example : tests check_eed3188b8ce7_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第二十八条（节选）　县级以上人民代表大会常务委员会备案审查工作机构发现规范性文件存在涉及其他机关备案审查职责范围的共性问题的，可以与其他机关有关工作机构开展联合调研或者联合审查，共同研究提出意见和建议。
条件授权分支核对
-/
def check_eed3188b8ce7_28 : Rule := ⟨"县级以上人民代表大会常务委员会备案审查工作机构发现规范性文件存在涉及其他机关备案审查职责范围的共性问题的", .caseFact, "", .permission, "与其他机关有关工作机构开展联合调研或者联合审查，共同研究提出意见和建议"⟩
theorem rule_eed3188b8ce7_28 (e : Evidence) :
    favorable (review check_eed3188b8ce7_28 e) ↔ supported check_eed3188b8ce7_28 e :=
  review_iff check_eed3188b8ce7_28 e
example : tests check_eed3188b8ce7_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第三十条（节选）　经审查认为，规范性文件可能存在本条例第十八条所列情形的，备案审查工作机构、人民代表大会有关专门委员会或者常务委员会工作机构可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。
完整前件与可选分支
-/
def check_eed3188b8ce7_30 : Rule :=
  ⟨"经审查认为，规范性文件可能存在本条例第十八条所列情形的", "备案审查工作机构、人民代表大会有关专门委员会或者常务委员会工作机构可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况", .option⟩
theorem rule_eed3188b8ce7_30 (e : Evidence) :
    applyRule check_eed3188b8ce7_30 e = result check_eed3188b8ce7_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eed3188b8ce7_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eed3188b8ce7_30.response = .yes :=
  triggered_iff check_eed3188b8ce7_30 e
example : tests check_eed3188b8ce7_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第三十一条（节选）　经过沟通制定机关不同意修改、废止或者没有书面提出明确处理计划和时限的，备案审查工作机构、人民代表大会有关专门委员会或者常务委员会工作机构应当依法向制定机关提出书面审查意见。
条件履责分支核对
-/
def check_eed3188b8ce7_31 : Rule := ⟨"经过沟通制定机关不同意修改、废止或者没有书面提出明确处理计划和时限的", .caseFact, "备案审查工作机构、人民代表大会有关专门委员会或者常务委员会工作机构", .duty, "依法向制定机关提出书面审查意见"⟩
theorem rule_eed3188b8ce7_31 (e : Evidence) :
    favorable (review check_eed3188b8ce7_31 e) ↔ supported check_eed3188b8ce7_31 e :=
  review_iff check_eed3188b8ce7_31 e
example : tests check_eed3188b8ce7_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第三十三条（节选）　备案审查工作机构对可能造成理解歧义、执行不当等问题的规范性文件，可以函告制定机关予以提醒，提出意见和建议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eed3188b8ce7_33 : Rule :=
  ⟨"备案审查工作机构对可能造成理解歧义、执行不当等问题的规范性文件，", "本分句依上下文确定的适用主体", "", "函告制定机关予以提醒，提出意见和建议", .choice⟩
theorem rule_eed3188b8ce7_33 (e : Evidence) :
    review check_eed3188b8ce7_33 e = outcome check_eed3188b8ce7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_eed3188b8ce7_33.context = .yes ∧ e.party check_eed3188b8ce7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eed3188b8ce7_33.action = .yes ∧ qualification check_eed3188b8ce7_33 e = .yes :=
  review_iff check_eed3188b8ce7_33 e
example : tests check_eed3188b8ce7_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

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

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第三十四条（节选）　人民代表大会常务委员会会议审议撤销规范性文件的议案、建议时，制定机关应当派有关负责人到会听取意见、回答询问。
阶段义务
-/
def check_eed3188b8ce7_34 : Clause := .duty "人民代表大会常务委员会会议审议撤销规范性文件的议案、建议时" "制定机关" "派有关负责人到会听取意见、回答询问"
theorem rule_eed3188b8ce7_34 (f : Key → Fact) :
    evaluate check_eed3188b8ce7_34 f = .opposed ↔ Opposed check_eed3188b8ce7_34 f :=
  opposed_iff _ _
example : probes check_eed3188b8ce7_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第三十六条（节选）　经过沟通，制定机关同意对规范性文件予以修改或者废止，并书面提出明确处理计划和时限的，可以不再向其提出书面审查意见，审查中止；经过沟通，制定机关不同意修改、废止或者没有书面提出明确处理计划和时限的，自治区人民代表大会常务委员会地区工作委员会向自治区人民代表大会常务委员会报告。
两处明示条件及对应事项核对
-/
def check_eed3188b8ce7_36 : Rule :=
  ⟨"经过沟通，制定机关同意对规范性文件予以修改或者废止，并书面提出明确处理计划和时限的", "可以不再向其提出书面审查意见，审查中止", "经过沟通，制定机关不同意修改、废止或者没有书面提出明确处理计划和时限的", "自治区人民代表大会常务委员会地区工作委员会向自治区人民代表大会常务委员会报告", .independent⟩
theorem rule_eed3188b8ce7_36 (e : Evidence) :
    ((review check_eed3188b8ce7_36 e).1 = .refer check_eed3188b8ce7_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eed3188b8ce7_36.first = .yes) ∧
    ((review check_eed3188b8ce7_36 e).2 = .refer check_eed3188b8ce7_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eed3188b8ce7_36.second = .yes ∧ additional check_eed3188b8ce7_36 e = .yes) :=
  review_iff check_eed3188b8ce7_36 e
set_option maxRecDepth 4096 in
example : tests check_eed3188b8ce7_36 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第三十八条（节选）　规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
及时办理
-/
def check_eed3188b8ce7_38 : Rule := ⟨.time, "规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关", "及时", "修改或者废止"⟩
theorem rule_eed3188b8ce7_38 (e : Evidence) :
    review check_eed3188b8ce7_38 e = .complete ↔ fulfilled check_eed3188b8ce7_38 e :=
  complete_iff check_eed3188b8ce7_38 e
example : tests check_eed3188b8ce7_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第四十条（节选）　县级以上人民代表大会常务委员会应当加强备案审查队伍建设，配备专业人员，加强人员培训，提高工作能力。
并列四项任务
-/
def check_eed3188b8ce7_40 : Rule := ⟨"县级以上人民代表大会常务委员会", "加强备案审查队伍建设", "配备专业人员", ["加强人员培训", "提高工作能力"]⟩
theorem rule_eed3188b8ce7_40 (x : Record) :
    review check_eed3188b8ce7_40 x = .missing ↔ gap check_eed3188b8ce7_40 x :=
  missing_iff check_eed3188b8ce7_40 x
example : tests check_eed3188b8ce7_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第四十二条（节选）　自治区人民代表大会常务委员会应当加强备案审查信息化建设，建立健全全区统一的备案审查信息平台，完善在线提交审查建议、电子备案、在线审查、数据收集等功能，提高备案审查效能。
并列四项任务
-/
def check_eed3188b8ce7_42 : Rule := ⟨"自治区人民代表大会常务委员会", "加强备案审查信息化建设", "建立健全全区统一的备案审查信息平台", ["完善在线提交审查建议、电子备案、在线审查、数据收集等功能", "提高备案审查效能"]⟩
theorem rule_eed3188b8ce7_42 (x : Record) :
    review check_eed3188b8ce7_42 x = .missing ↔ gap check_eed3188b8ce7_42 x :=
  missing_iff check_eed3188b8ce7_42 x
example : tests check_eed3188b8ce7_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第四十一条（节选）　县级以上人民代表大会常务委员会应当将规范性文件备案审查工作列入常务委员会年度工作要点和监督工作计划，
纳入或列入事项
-/
def check_eed3188b8ce7_41 : Rule := ⟨.includeIn "常务委员会年度工作要点和监督工作计划", "县级以上人民代表大会常务委员会", "规范性文件备案审查工作"⟩
theorem rule_eed3188b8ce7_41 (e : Evidence) :
    review check_eed3188b8ce7_41 e = .missing ↔ gap check_eed3188b8ce7_41 e :=
  gap_iff check_eed3188b8ce7_41 e
example : tests check_eed3188b8ce7_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第四十三条（节选）　备案审查工作机构应当每年向本级人民代表大会常务委员会报告开展备案审查工作的情况，
逐年办理
-/
def check_eed3188b8ce7_43 : Rule := ⟨.period, "备案审查工作机构", "每年", "向本级人民代表大会常务委员会报告开展备案审查工作的情况"⟩
theorem rule_eed3188b8ce7_43 (e : Evidence) :
    review check_eed3188b8ce7_43 e = .complete ↔ fulfilled check_eed3188b8ce7_43 e :=
  complete_iff check_eed3188b8ce7_43 e
example : tests check_eed3188b8ce7_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第四十四条（节选）　备案审查工作情况报告根据人民代表大会常务委员会组成人员的审议意见修改后，在本级人民代表大会常务委员会公报和人大网站刊载。
前一环节结束后的事项时序
-/
def check_eed3188b8ce7_44 : Rule :=
  ⟨"备案审查工作情况报告根据人民代表大会常务委员会组成人员的审议意见修改后", .done, "，在本级人民代表大会常务委员会公报和人大网站刊载"⟩
theorem rule_eed3188b8ce7_44 (e : Evidence) :
    review check_eed3188b8ce7_44 e = .inOrder ↔ e.scope check_eed3188b8ce7_44.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_eed3188b8ce7_44.before = .yes ∧ requiredOutcome check_eed3188b8ce7_44 e = .yes ∧
      e.secondRecorded check_eed3188b8ce7_44.next = .yes ∧ ∃ i j, e.position check_eed3188b8ce7_44.before = some i ∧
        e.position check_eed3188b8ce7_44.next = some j ∧ i < j :=
  order_iff check_eed3188b8ce7_44 e
example : tests check_eed3188b8ce7_44 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第四十五条（节选）　人民代表大会常务委员会组成人员对备案审查工作情况报告的审议意见，经人民代表大会常务委员会主任会议研究，连同备案审查工作情况报告，一并交由有关制定机关研究处理。
分项核对（备案审查）
-/
-- 核对主任会议研究后将审议意见连同报告一并交由有关制定机关研究处理，两项移交须针对同一事项。
def appliesTo_eed3188b8ce7_45 (meetingStudied opinionsSent reportSent : Bool) : Bool :=
  meetingStudied && (opinionsSent && reportSent)
theorem rule_eed3188b8ce7_45 (meetingStudied opinionsSent reportSent : Bool) :
    appliesTo_eed3188b8ce7_45 meetingStudied opinionsSent reportSent = true ↔ meetingStudied = true ∧ (opinionsSent = true ∧ reportSent = true) := by
  simp [appliesTo_eed3188b8ce7_45]
example : appliesTo_eed3188b8ce7_45 true true true = true := by decide
example : appliesTo_eed3188b8ce7_45 true true false = false := by decide
example : appliesTo_eed3188b8ce7_45 true false true = false := by decide
example : appliesTo_eed3188b8ce7_45 true false false = false := by decide
example : appliesTo_eed3188b8ce7_45 false true true = false := by decide
example : appliesTo_eed3188b8ce7_45 false true false = false := by decide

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

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第四十六条（节选）　对发现存在迟报、漏报、瞒报或者未报送上一年度制定、修改和废止的规范性文件目录等情况的，备案审查工作机构应当通知其限期改正；
分句条件义务
-/
def check_eed3188b8ce7_46 : Branch := ⟨.d, "对发现存在迟报、漏报、瞒报或者未报送上一年度制定、修改和废止的规范性文件目录等情况的", "备案审查工作机构", "通知其限期改正", ""⟩
theorem rule_eed3188b8ce7_46 (e) :
    evaluate check_eed3188b8ce7_46 e = .opposed ↔ Violated check_eed3188b8ce7_46 e :=
  conflict_iff _ _
example : tests check_eed3188b8ce7_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第四十七条（节选）　乡、民族乡、镇人民代表大会开展备案审查工作，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_eed3188b8ce7_47 : Rule :=
  ⟨none, "乡、民族乡、镇人民代表大会开展备案审查工作", .byReference, "本条例有关规定执行", true⟩
theorem rule_eed3188b8ce7_47 (e : Evidence) :
    review check_eed3188b8ce7_47 e = expected check_eed3188b8ce7_47 ↔ applies check_eed3188b8ce7_47 e :=
  conclusion_iff check_eed3188b8ce7_47 e
example : tests check_eed3188b8ce7_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《西藏自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939a38ab962cb9
原文节选
第四十八条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eed3188b8ce7_48 := reached 20250101
theorem rule_eed3188b8ce7_48 (d : Nat) (h : check_eed3188b8ce7_48 d) (later : Nat) (le : d ≤ later) :
    check_eed3188b8ce7_48 later := reached_later h le
example : ¬ check_eed3188b8ce7_48 20241231 ∧ check_eed3188b8ce7_48 20250101 := by
  unfold check_eed3188b8ce7_48 reached
  decide

end LocalLaw.Supplement
