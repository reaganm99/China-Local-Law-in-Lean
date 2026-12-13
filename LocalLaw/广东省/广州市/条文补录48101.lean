import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.CaseRoles
import LocalLaw.Coordination
import LocalLaw.DraftingContext
import LocalLaw.JointTasks
import LocalLaw.LocalReferrals
import LocalLaw.Mandates
import LocalLaw.Numeric
import LocalLaw.Participation
import LocalLaw.ReferencedActs
import LocalLaw.Standards
import LocalLaw.TermCases

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第一条（节选）　为了传承和保护非物质文化遗产广州早茶文化，让城市留下记忆，让人们记住乡愁，增强广州城市魅力，推动广州传统早茶文化发扬光大，根据《中华人民共和国非物质文化遗产法》等有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_14a4b558ced1_1 : Rule :=
  ⟨"传承和保护非物质文化遗产广州早茶文化，让城市留下记忆，让人们记住乡愁，增强广州城市魅力，推动广州传统早茶文化发扬光大", ["中华人民共和国非物质文化遗产法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_14a4b558ced1_1 (e : Point → Fact) :
    review check_14a4b558ced1_1 e = .consistent ↔
    e (.aim check_14a4b558ced1_1.purpose) = .yes ∧ e (.localFacts check_14a4b558ced1_1.locality) = .yes ∧
    (∀ s ∈ check_14a4b558ced1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_14a4b558ced1_1.general, e (.general s) = .yes) :=
  consistent_iff check_14a4b558ced1_1 e
example : tests check_14a4b558ced1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第二条（节选）　本规定所称广州早茶，是指产生、发展并流行于广州地区，符合非物质文化遗产特征，以饮茶搭配广式点心为核心形式，融合岭南饮食文化、社交习俗与传统技艺，形成的具有独特地域标识性的饮食消费形态。
术语与末尾属类同一对象核对
-/
def check_14a4b558ced1_2 : Rule :=
  ⟨"广州早茶", "产生、发展并流行于广州地区，符合非物质文化遗产特征，以饮茶搭配广式点心为核心形式，融合岭南饮食文化、社交习俗与传统技艺，形成的具有独特地域标识性", "饮食消费形态", none⟩
theorem rule_14a4b558ced1_2 (e : Evidence) :
    positive (review check_14a4b558ced1_2 e) ↔ confirmed check_14a4b558ced1_2 e :=
  positive_iff check_14a4b558ced1_2 e
example : tests check_14a4b558ced1_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第三条（节选）　文化广电旅游主管部门负责广州早茶文化的挖掘保护、宣传推广和合理利用。
直接负责事项
-/
def check_14a4b558ced1_3 : Rule := ⟨.direct, "文化广电旅游主管部门", "广州早茶文化的挖掘保护、宣传推广和合理利用"⟩
theorem rule_14a4b558ced1_3 (x : Record) :
    assess check_14a4b558ced1_3 x = .missing ↔
      x.inScope check_14a4b558ced1_3.office check_14a4b558ced1_3.matter = .yes ∧
      allocation check_14a4b558ced1_3 x = .yes ∧ x.performed check_14a4b558ced1_3.office check_14a4b558ced1_3.matter = .no :=
  missing_iff _ _
example : tests check_14a4b558ced1_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第四条（节选）　市市场监督管理行政管理部门应当会同市商务、文化广电旅游等行政管理部门，指导市餐饮相关行业协会等制定广州早茶食品名单、食品用料指引、食品制作工艺指引以及体现早茶文化特色的经营服务规范等，并给予经费支持。
会同办理义务核对
-/
def check_14a4b558ced1_4 : Rule := ⟨"", "市市场监督管理行政管理部门", .duty, .joint, "市商务、文化广电旅游等行政管理部门", "指导市餐饮相关行业协会等制定广州早茶食品名单、食品用料指引、食品制作工艺指引以及体现早茶文化特色的经营服务规范等，并给予经费支持"⟩
theorem rule_14a4b558ced1_4 (e : Evidence) :
    review check_14a4b558ced1_4 e = outcome .duty (e check_14a4b558ced1_4).performed ∧
      outcome .duty (e check_14a4b558ced1_4).performed ≠ .pending ↔
    corresponds check_14a4b558ced1_4 e ∧ outcome .duty (e check_14a4b558ced1_4).performed ≠ .pending :=
  review_iff check_14a4b558ced1_4 e
example : tests check_14a4b558ced1_4 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第五条（节选）　评价认证应当遵循自愿、公开、公平、公正的原则，
并列原则核对
-/
def check_14a4b558ced1_5 : Rule := ⟨.principles, "评价认证", "遵循", "自愿", ["公开", "公平", "公正"]⟩
theorem rule_14a4b558ced1_5 (e : Evidence) :
    review check_14a4b558ced1_5 e = .unmet ↔ gap check_14a4b558ced1_5 e :=
  gap_iff check_14a4b558ced1_5 e
example : tests check_14a4b558ced1_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第六条（节选）　教育、人力资源社会保障等行政管理部门应当指导职业学校开展与广州早茶师傅相关的人才培养，支持开展面向与广州早茶师傅相关专业学生、从业人员的技能培训，加强就业创业指导。
并列三项任务
-/
def check_14a4b558ced1_6 : Rule := ⟨"教育、人力资源社会保障等行政管理部门", "指导职业学校开展与广州早茶师傅相关的人才培养", "支持开展面向与广州早茶师傅相关专业学生、从业人员的技能培训", ["加强就业创业指导"]⟩
theorem rule_14a4b558ced1_6 (x : Record) :
    review check_14a4b558ced1_6 x = .missing ↔ gap check_14a4b558ced1_6 x :=
  missing_iff check_14a4b558ced1_6 x
example : tests check_14a4b558ced1_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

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

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第七条（节选）　广州早茶经营者收取茶位费的，应当提供红茶、绿茶、乌龙茶、普洱茶、菊花茶等供消费者从中选择，并做好相关茶饮服务。
条件下的两项义务
-/
def check_14a4b558ced1_7 : Branch := ⟨.dd, "广州早茶经营者收取茶位费的", "", "提供红茶、绿茶、乌龙茶、普洱茶、菊花茶等供消费者从中选择", "做好相关茶饮服务"⟩
theorem rule_14a4b558ced1_7 (e) :
    evaluate check_14a4b558ced1_7 e = .opposed ↔ Violated check_14a4b558ced1_7 e :=
  conflict_iff _ _
example : tests check_14a4b558ced1_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第九条（节选）　文化广电旅游主管部门应当对涉及广州早茶的传统技艺、民俗文化及相关历史遗存等进行挖掘，
对字限定与同案行为核对
-/
def check_14a4b558ced1_9 : Rule :=
  ⟨"文化广电旅游主管部门", false, .regarding, "涉及广州早茶的传统技艺、民俗文化及相关历史遗存等", "进行", "挖掘"⟩
theorem rule_14a4b558ced1_9 (e : Evidence) :
    review check_14a4b558ced1_9 e = .matched ↔ confirmed check_14a4b558ced1_9 e :=
  matched_iff check_14a4b558ced1_9 e
example : tests check_14a4b558ced1_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第十条（节选）　商务、人力资源社会保障、市场监督管理等行政管理部门应当支持本市广州早茶经营者与市外、境外企业合作推进广州早茶产业发展，
支持职责核对
-/
def check_14a4b558ced1_10 : Rule := ⟨"商务、人力资源社会保障、市场监督管理等行政管理部门", .assistance, "支持", "本市广州早茶经营者与市外、境外企业合作推进广州早茶产业发展"⟩
theorem rule_14a4b558ced1_10 (e : Evidence) :
    review check_14a4b558ced1_10 e = .met ↔ fulfilled check_14a4b558ced1_10 e :=
  met_iff check_14a4b558ced1_10 e
example : tests check_14a4b558ced1_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第十一条（节选）　文化广电旅游、市场监督管理、商务、体育等行政管理部门应当统筹推进广州早茶与旅游、体育等产业的融合发展和对外交流合作，可以按照规定使用相关经费，或者促进金融机构提供信贷产品和服务等方式，支持广州早茶的相关传承传播、展示展演、交流合作等活动。
按明文援引核对办理
-/
def check_14a4b558ced1_11 : Rule :=
  ⟨"文化广电旅游、市场监督管理、商务、体育等行政管理部门应当统筹推进广州早茶与旅游、体育等产业的融合发展和对外交流合作，可以", "按照", "规定", "使用相关经费，或者促进金融机构提供信贷产品和服务等方式，支持广州早茶的相关传承传播、展示展演、交流合作等活动", .direct⟩
theorem rule_14a4b558ced1_11 (e : Evidence) :
    review check_14a4b558ced1_11 e = success check_14a4b558ced1_11.mode ↔
    e.scope check_14a4b558ced1_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_14a4b558ced1_11.authority = .yes ∧ e.version check_14a4b558ced1_11.authority = .yes ∧
    route check_14a4b558ced1_11 e = .yes ∧ e.performed check_14a4b558ced1_11.act = .yes ∧
    e.conformity check_14a4b558ced1_11.authority check_14a4b558ced1_11.act = .yes :=
  success_iff check_14a4b558ced1_11 e
example : tests check_14a4b558ced1_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第十二条（节选）　任何单位或者个人发现违反本规定行为的，可以通过12345政务服务便民热线等方式投诉、举报，接到投诉、举报的单位应当按照有关规定及时处理，并反馈处理情况。
转引依据与办理记录
-/
def check_14a4b558ced1_12 : Rule :=
  ⟨"任何单位或者个人发现违反本规定行为的，可以通过12345政务服务便民热线等方式投诉、举报，接到投诉、举报的单位应当", "有关规定", "及时处理，并反馈处理情况", .direct⟩
theorem rule_14a4b558ced1_12 (e : Evidence) :
    documented check_14a4b558ced1_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_14a4b558ced1_12.matter = .yes ∧
      e.identified check_14a4b558ced1_12.basis = .yes ∧ e.fits check_14a4b558ced1_12.matter check_14a4b558ced1_12.basis = .yes ∧
      condition check_14a4b558ced1_12.mode e = true ∧ e.performed check_14a4b558ced1_12.basis check_14a4b558ced1_12.action = .yes :=
  documented_iff check_14a4b558ced1_12 e
example : tests check_14a4b558ced1_12 =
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

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文
第十三条　违反本规定第五条第三款规定，未经评价认证擅自标注或者宣传为广州早茶传统店的，由市场监督管理行政管理部门责令改正，可以并处一万元以上五万元以下的罚款；构成虚假广告的，依照《中华人民共和国广告法》等法律、法规处理。
违反本规定第七条第一款规定，未按照规定明码标价的，由市场监督管理行政管理部门依照《中华人民共和国价格法》、《价格违法行为行政处罚规定》等法律、法规处理。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_14a4b558ced1_13 := inBand 1000000 5000000
theorem rule_14a4b558ced1_13 (fen : Nat) :
    check_14a4b558ced1_13 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_14a4b558ced1_13 999999, check_14a4b558ced1_13 1000000, check_14a4b558ced1_13 5000000, check_14a4b558ced1_13 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《广州早茶传承保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd73ebd1714bf
原文节选
第十四条（节选）　本规定自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14a4b558ced1_14 := reached 20260501
theorem rule_14a4b558ced1_14 (d : Nat) (h : check_14a4b558ced1_14 d) (later : Nat) (le : d ≤ later) :
    check_14a4b558ced1_14 later := reached_later h le
example : ¬ check_14a4b558ced1_14 20260430 ∧ check_14a4b558ced1_14 20260501 := by
  unfold check_14a4b558ced1_14 reached
  decide

end LocalLaw.Supplement
