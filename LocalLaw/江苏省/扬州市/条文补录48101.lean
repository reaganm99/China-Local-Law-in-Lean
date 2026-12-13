import LocalLaw.ActionRecords
import LocalLaw.Authorizations
import LocalLaw.Benchmarks
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.CaseRoles
import LocalLaw.Criteria
import LocalLaw.Designations
import LocalLaw.Directions
import LocalLaw.DistrictRemit
import LocalLaw.DraftingContext
import LocalLaw.EnumeratedTests
import LocalLaw.ExpressBasis
import LocalLaw.FirstTwoItems
import LocalLaw.Guidance
import LocalLaw.GuidingPrinciples
import LocalLaw.ItemReviews
import LocalLaw.LocalDefinitions
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.NumberedReviews
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.PolicyTerms
import LocalLaw.QualifiedConduct
import LocalLaw.QualifiedEvents
import LocalLaw.Reach
import Std

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第一条（节选）　为了规范城市书房建设、运行和管理，加强公共文化服务体系建设，彰显城市文化特质，提高社会文明程度，根据《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》《江苏省公共文化服务促进条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3ffdca8c07b8_1 : Rule :=
  ⟨"规范城市书房建设、运行和管理，加强公共文化服务体系建设，彰显城市文化特质，提高社会文明程度", ["中华人民共和国公共文化服务保障法", "中华人民共和国公共图书馆法", "江苏省公共文化服务促进条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_3ffdca8c07b8_1 (e : Point → Fact) :
    review check_3ffdca8c07b8_1 e = .consistent ↔
    e (.aim check_3ffdca8c07b8_1.purpose) = .yes ∧ e (.localFacts check_3ffdca8c07b8_1.locality) = .yes ∧
    (∀ s ∈ check_3ffdca8c07b8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3ffdca8c07b8_1.general, e (.general s) = .yes) :=
  consistent_iff check_3ffdca8c07b8_1 e
example : tests check_3ffdca8c07b8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第二条（节选）　本条例所称城市书房，是指依托各级公共图书馆资源建立的，方便公众，免费提供阅读、文献信息查询、借阅等相关服务的新型公共文化设施。
本法规术语与完整定义的双向比对
-/
def check_3ffdca8c07b8_2 : Rule :=
  ⟨"城市书房", "依托各级公共图书馆资源建立的，方便公众，免费提供阅读、文献信息查询、借阅等相关服务的新型公共文化设施"⟩
theorem rule_3ffdca8c07b8_2 (e : Review) :
    assess check_3ffdca8c07b8_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3ffdca8c07b8_2.term = .yes ∧
      ((e.description check_3ffdca8c07b8_2.meaning = .yes ∧ e.usage check_3ffdca8c07b8_2.term = .no) ∨
       (e.description check_3ffdca8c07b8_2.meaning = .no ∧ e.usage check_3ffdca8c07b8_2.term = .yes)) :=
  conflict_iff check_3ffdca8c07b8_2 e
example : tests check_3ffdca8c07b8_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第三条（节选）　城市书房应当宣传习近平新时代中国特色社会主义思想，
正向行为及其限定核对
-/
def check_3ffdca8c07b8_3 : Rule :=
  ⟨"城市书房", .duty, none, "宣传", "习近平新时代中国特色社会主义思想"⟩
theorem rule_3ffdca8c07b8_3 (e : Evidence) :
    review check_3ffdca8c07b8_3 e = .fulfilled ∨ review check_3ffdca8c07b8_3 e = .exercised ∨
      review check_3ffdca8c07b8_3 e = .prohibited ↔ occurred check_3ffdca8c07b8_3 e :=
  event_iff check_3ffdca8c07b8_3 e
example : tests check_3ffdca8c07b8_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第三十二条（节选）　城市书房应当采用大数据、物联网等技术，
正向行为及其限定核对
-/
def check_3ffdca8c07b8_32 : Rule :=
  ⟨"城市书房", .duty, none, "采用", "大数据、物联网等技术"⟩
theorem rule_3ffdca8c07b8_32 (e : Evidence) :
    review check_3ffdca8c07b8_32 e = .fulfilled ∨ review check_3ffdca8c07b8_32 e = .exercised ∨
      review check_3ffdca8c07b8_32 e = .prohibited ↔ occurred check_3ffdca8c07b8_32 e :=
  event_iff check_3ffdca8c07b8_32 e
example : tests check_3ffdca8c07b8_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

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

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第四条（节选）　各级人民政府应当将城市书房建设、运行与维护经费列入本级财政预算。
各级职责
-/
def check_3ffdca8c07b8_4 : Rule := ⟨.localLevels, "各级人民政府", "将城市书房建设、运行与维护经费列入本级财政预算", false⟩
theorem rule_3ffdca8c07b8_4 (xs : List Entry) :
    review check_3ffdca8c07b8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ffdca8c07b8_4 x :=
  witness _ _
example : tests check_3ffdca8c07b8_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第五条（节选）　文化行政主管部门负责城市书房建设、运行和管理的综合协调、指导监督、考核评估等工作。
直接负责事项
-/
def check_3ffdca8c07b8_5 : Rule := ⟨.direct, "文化行政主管部门", "城市书房建设、运行和管理的综合协调、指导监督、考核评估等工作"⟩
theorem rule_3ffdca8c07b8_5 (x : Record) :
    assess check_3ffdca8c07b8_5 x = .missing ↔
      x.inScope check_3ffdca8c07b8_5.office check_3ffdca8c07b8_5.matter = .yes ∧
      allocation check_3ffdca8c07b8_5 x = .yes ∧ x.performed check_3ffdca8c07b8_5.office check_3ffdca8c07b8_5.matter = .no :=
  missing_iff _ _
example : tests check_3ffdca8c07b8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第六条（节选）　市、县（市）人民政府可以制定有关政策措施，鼓励和支持社会力量参与城市书房建设、运行和管理。
许可条件与完整事项
-/
def check_3ffdca8c07b8_6 : Rule := ⟨.may, none, some "市、县（市）人民政府", .none, "制定有关政策措施，鼓励和支持社会力量参与城市书房建设、运行和管理"⟩
theorem rule_3ffdca8c07b8_6 (e : Evidence) :
    review check_3ffdca8c07b8_6 e = .allowed ↔ established check_3ffdca8c07b8_6 e :=
  established_iff check_3ffdca8c07b8_6 e
example : tests check_3ffdca8c07b8_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第七条（节选）　新闻媒体应当对城市书房进行宣传和推广，
对字限定与同案行为核对
-/
def check_3ffdca8c07b8_7 : Rule :=
  ⟨"新闻媒体", false, .regarding, "城市书房", "进行", "宣传和推广"⟩
theorem rule_3ffdca8c07b8_7 (e : Evidence) :
    review check_3ffdca8c07b8_7 e = .matched ↔ confirmed check_3ffdca8c07b8_7 e :=
  matched_iff check_3ffdca8c07b8_7 e
example : tests check_3ffdca8c07b8_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第八条（节选）　市、县（市）人民政府应当根据有关规定，对在城市书房建设、运行和管理中作出突出贡献的单位、个人给予表扬、奖励。
遵照依据核对
-/
def check_3ffdca8c07b8_8 : Rule := ⟨"市、县（市）人民政府", .source, "根据", "有关规定", "对在城市书房建设、运行和管理中作出突出贡献的单位、个人给予表扬、奖励"⟩
theorem rule_3ffdca8c07b8_8 (e : Evidence) :
    review check_3ffdca8c07b8_8 e = .met ↔ fulfilled check_3ffdca8c07b8_8 e :=
  met_iff check_3ffdca8c07b8_8 e
example : tests check_3ffdca8c07b8_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第二十三条（节选）　对不宜外借的城市书房文献信息，市、县（市）公共图书馆应当按照国家有关规定和标准采取专门的保护措施。
遵照依据核对
-/
def check_3ffdca8c07b8_23 : Rule := ⟨"对不宜外借的城市书房文献信息，市、县（市）公共图书馆", .source, "按照", "国家有关规定和标准", "采取专门的保护措施"⟩
theorem rule_3ffdca8c07b8_23 (e : Evidence) :
    review check_3ffdca8c07b8_23 e = .met ↔ fulfilled check_3ffdca8c07b8_23 e :=
  met_iff check_3ffdca8c07b8_23 e
example : tests check_3ffdca8c07b8_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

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

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第九条（节选）　城市书房发展规划经批准后，不得擅自变更；
分句条件禁止
-/
def check_3ffdca8c07b8_9 : Branch := ⟨.b, "城市书房发展规划经批准后", "", "擅自变更", ""⟩
theorem rule_3ffdca8c07b8_9 (e) :
    evaluate check_3ffdca8c07b8_9 e = .opposed ↔ Violated check_3ffdca8c07b8_9 e :=
  conflict_iff _ _
example : tests check_3ffdca8c07b8_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第十条（节选）　城市书房建设应当按照因地制宜、方便公众的要求，遵循政府主导、属地管理、社会参与、共建共享的原则，
依明示要求办理
-/
def check_3ffdca8c07b8_10 : Rule := ⟨"城市书房建设", .instruction, "按照因地制宜、方便公众的要求", "遵循政府主导、属地管理、社会参与、共建共享的原则"⟩
theorem rule_3ffdca8c07b8_10 (e : Evidence) :
    review check_3ffdca8c07b8_10 e = .missing ↔ gap check_3ffdca8c07b8_10 e :=
  gap_iff check_3ffdca8c07b8_10 e
example : tests check_3ffdca8c07b8_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第十一条（节选）　市人民政府负责统筹实施江都区、邗江区、广陵区和扬州经济技术开发区、生态科技新城、蜀冈-瘦西湖风景名胜区的城市书房建设，
分工和事项分别核对
-/
def check_3ffdca8c07b8_11 : Rule :=
  ⟨"市人民政府", "", .responsible, none, "统筹实施江都区、邗江区、广陵区和扬州经济技术开发区、生态科技新城、蜀冈-瘦西湖风景名胜区的城市书房建设"⟩
theorem rule_3ffdca8c07b8_11 (e : Evidence) :
    review check_3ffdca8c07b8_11 e = .matched ↔ confirmed check_3ffdca8c07b8_11 e :=
  matched_iff check_3ffdca8c07b8_11 e
example : tests check_3ffdca8c07b8_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第十二条（节选）　鼓励单位、个人通过免费提供场馆或者捐赠资金、文献信息、设施设备等方式，参与城市书房建设。
单项政策用词核对
-/
def check_3ffdca8c07b8_12 : Rule :=
  ⟨"", "单位、个人通过免费提供场馆或者捐赠资金、文献信息、设施设备等方式，参与城市书房建设", .encourage, none⟩
theorem rule_3ffdca8c07b8_12 (e : Evidence) (t : Term) :
    review check_3ffdca8c07b8_12 e t = .stated ↔
    e.applies check_3ffdca8c07b8_12 = .yes ∧ e.matchesTopic check_3ffdca8c07b8_12 = .yes ∧
    (t = check_3ffdca8c07b8_12.main ∨ check_3ffdca8c07b8_12.paired = some t) :=
  stated_iff check_3ffdca8c07b8_12 e t
example : tests check_3ffdca8c07b8_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第十三条（节选）　市、县（市）文化行政主管部门应当按照下列程序进行城市书房的建设选址：（一）公开征集选址。根据建设计划向社会公开建设数量，征集建设地点，征求公众意见。（二）组织评审。对建设地点进行实地考察，组织专家评审后确定选址。
按引导语核对前两项的归属
-/
def check_3ffdca8c07b8_13 : Rule :=
  ⟨"市、县（市）文化行政主管部门应当按照下列程序进行城市书房的建设选址", .member, "公开征集选址。根据建设计划向社会公开建设数量，征集建设地点，征求公众意见", "组织评审。对建设地点进行实地考察，组织专家评审后确定选址"⟩
theorem rule_3ffdca8c07b8_13 (e : Evidence) (i : Position) :
    review check_3ffdca8c07b8_13 e i = .listed ↔
    e.applies check_3ffdca8c07b8_13 i (words check_3ffdca8c07b8_13 i) = .yes ∧
    e.fact check_3ffdca8c07b8_13 i (words check_3ffdca8c07b8_13 i) = .yes :=
  positive_iff check_3ffdca8c07b8_13 e i
example : tests check_3ffdca8c07b8_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第十四条（节选）　根据人口规模、分布区域和服务需要，城市书房可以按照下列类型建设：（一）建筑面积较大、文献信息资源丰富的中心城市书房；（二）利用乡镇（街道）公共服务设施建设的社区城市书房；（三）居住区配套建设的体现生活品质的居住区城市书房；（四）依托本地文化旅游资源建设的旅游特色主题城市书房；（五）依托地方优势产业和重要行业建设的专业类城市书房；（六）城市书房发展规划规定的其他类型。
连续编号分项核对·列举事项的分项归属
-/
def check_3ffdca8c07b8_14 : Rule :=
  ⟨"根据人口规模、分布区域和服务需要，城市书房可以按照下列类型建设：", .candidate, ["建筑面积较大、文献信息资源丰富的中心城市书房", "利用乡镇（街道）公共服务设施建设的社区城市书房", "居住区配套建设的体现生活品质的居住区城市书房", "依托本地文化旅游资源建设的旅游特色主题城市书房", "依托地方优势产业和重要行业建设的专业类城市书房", "城市书房发展规划规定的其他类型"]⟩
theorem rule_3ffdca8c07b8_14 (e : Evidence) :
    confirmed check_3ffdca8c07b8_14 e = true ↔ e.sameCase = true ∧ e.common check_3ffdca8c07b8_14.head = .yes ∧
      (∃ s ∈ check_3ffdca8c07b8_14.items, matched check_3ffdca8c07b8_14 e s = true) ∧
      (requiresAll check_3ffdca8c07b8_14.mode = true → ∀ s ∈ check_3ffdca8c07b8_14.items, accounted check_3ffdca8c07b8_14 e s = true) :=
  confirmed_iff check_3ffdca8c07b8_14 e
set_option maxRecDepth 4096 in
example : tests check_3ffdca8c07b8_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第二十九条（节选）　城市书房免费提供下列服务：（一）查询、借阅文献信息；（二）开放阅读、学习的公共空间；（三）举办公益性讲座、培训、展览；（四）开展阅读推广和文化交流活动；（五）其他服务项目。
连续编号分项核对·列举事项的分项归属
-/
def check_3ffdca8c07b8_29 : Rule :=
  ⟨"城市书房免费提供下列服务：", .candidate, ["查询、借阅文献信息", "开放阅读、学习的公共空间", "举办公益性讲座、培训、展览", "开展阅读推广和文化交流活动", "其他服务项目"]⟩
theorem rule_3ffdca8c07b8_29 (e : Evidence) :
    confirmed check_3ffdca8c07b8_29 e = true ↔ e.sameCase = true ∧ e.common check_3ffdca8c07b8_29.head = .yes ∧
      (∃ s ∈ check_3ffdca8c07b8_29.items, matched check_3ffdca8c07b8_29 e s = true) ∧
      (requiresAll check_3ffdca8c07b8_29.mode = true → ∀ s ∈ check_3ffdca8c07b8_29.items, accounted check_3ffdca8c07b8_29 e s = true) :=
  confirmed_iff check_3ffdca8c07b8_29 e
set_option maxRecDepth 4096 in
example : tests check_3ffdca8c07b8_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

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

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文
第十五条　城市书房建设应当符合下列要求：
（一）选址位于人口集中、交通便利、配套设施良好的区域；
（二）外观设计应当与周边景观相协调，体现地域人文特色；
（三）采用统一文字、图像标识，规范命名；
（四）合理设置内部分区，配备阅览座席以及无障碍设施；
（五）配备文献信息管理系统和自助借还设施设备；
（六）配备防火、防盗、防潮、防有害生物、消毒、容灾备份、视频监控等必要设施设备；
（七）房屋质量符合安全规定，建筑面积一般不少于一百平方米；
（八）纳入城市路标、路牌、公共交通等城市识别系统和互联网地图标注系统；
（九）其他标准规范要求。
分项义务 · 「城市书房建设应当符合下列要求：」
-/
def check_3ffdca8c07b8_15 := review .obligation 9
theorem rule_3ffdca8c07b8_15 (xs : List Item) :
    check_3ffdca8c07b8_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_3ffdca8c07b8_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_3ffdca8c07b8_15 (List.replicate 9 .yes) = .clear := by decide
example : check_3ffdca8c07b8_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_3ffdca8c07b8_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文
第十九条　市、县（市）公共图书馆履行下列职责：
（一）负责城市书房的日常运行和维护，组织实施城市书房建设运行服务标准；
（二）负责统一配置文献信息，统筹建设城市书房文献信息管理系统和通借通还服务网络；
（三）负责城市书房设施设备的提升改造；
（四）负责配备和培训城市书房管理员；
（五）负责落实安全管理责任，制定各类应急预案；
（六）负责组织招募、培训志愿者；
（七）法律、法规以及同级人民政府确定的其他职责。
分项义务 · 「市、县（市）公共图书馆履行下列职责：」
-/
def check_3ffdca8c07b8_19 := review .obligation 7
theorem rule_3ffdca8c07b8_19 (xs : List Item) :
    check_3ffdca8c07b8_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3ffdca8c07b8_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3ffdca8c07b8_19 (List.replicate 7 .yes) = .clear := by decide
example : check_3ffdca8c07b8_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_3ffdca8c07b8_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文
第三十条　城市书房服务应当符合下列要求：
（一）在显著位置公示开放时间、服务范围、服务承诺、投诉电话、管理制度等内容；
（二）文献信息按照标准配置，有序摆放、及时更新；
（三）设施设备安全正常运行；
（四）为未成年人、老年人、残疾人等特殊群体提供使用便利；
（五）内部环境安静、整洁、有序；
（六）解答咨询和提供服务热情、专业、快捷；
（七）城市书房其他服务规范。
分项义务 · 「城市书房服务应当符合下列要求：」
-/
def check_3ffdca8c07b8_30 := review .obligation 7
theorem rule_3ffdca8c07b8_30 (xs : List Item) :
    check_3ffdca8c07b8_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3ffdca8c07b8_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3ffdca8c07b8_30 (List.replicate 7 .yes) = .clear := by decide
example : check_3ffdca8c07b8_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_3ffdca8c07b8_30 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第十六条（节选）　城市书房建设不得有下列情形：（一）未按照相关标准和合作协议的约定建设城市书房的；（二）无正当理由停止城市书房的建设的；（三）擅自改变城市书房用途，或者缩减城市书房建设面积的。
逐项禁止与行为发生核对
-/
def check_3ffdca8c07b8_16 : Rule :=
  ⟨"城市书房建设不得有下列情形：", .ban, "未按照相关标准和合作协议的约定建设城市书房的", "无正当理由停止城市书房的建设的", ["擅自改变城市书房用途，或者缩减城市书房建设面积的"]⟩
theorem rule_3ffdca8c07b8_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3ffdca8c07b8_16 s xs = hit check_3ffdca8c07b8_16.mode ↔
      s = .yes ∧ xs.length = count check_3ffdca8c07b8_16 ∧ witness check_3ffdca8c07b8_16.mode ∈ xs :=
  hit_iff check_3ffdca8c07b8_16 s xs
example : tests check_3ffdca8c07b8_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第十七条（节选）　城市书房遵循文化行政主管部门统一管理、公共图书馆分级负责原则，
并列原则分项复核
-/
def check_3ffdca8c07b8_17 : Rule :=
  ⟨"城市书房", "遵循", "文化行政主管部门统一管理", "公共图书馆分级负责", []⟩
theorem rule_3ffdca8c07b8_17 (e : Evidence) :
    review check_3ffdca8c07b8_17 e = .met ↔ confirmed check_3ffdca8c07b8_17 e :=
  met_iff check_3ffdca8c07b8_17 e
example : tests check_3ffdca8c07b8_17 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第十八条（节选）　城市书房建设运行服务标准由市文化行政主管部门负责起草，
办理管理主体
-/
def check_3ffdca8c07b8_18 : Rule := ⟨"城市书房建设运行服务标准", "市文化行政主管部门", .administer, "负责起草", false, false⟩
theorem rule_3ffdca8c07b8_18 (e : Evidence) :
    review check_3ffdca8c07b8_18 e = .missing ↔ gap check_3ffdca8c07b8_18 e :=
  gap_iff check_3ffdca8c07b8_18 e
example : tests check_3ffdca8c07b8_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第二十条（节选）　依照合作协议约定负责城市书房日常运行的单位、个人，应当接受公共图书馆的业务指导，
同一记录办理事项核对
-/
def check_3ffdca8c07b8_20 : Rule :=
  ⟨"依照合作协议约定负责城市书房日常运行的单位、个人，应当", false, .actUndergo, "公共图书馆的业务指导"⟩
theorem rule_3ffdca8c07b8_20 (e : Evidence) :
    review check_3ffdca8c07b8_20 e = .matched ↔ backed check_3ffdca8c07b8_20 e :=
  matched_iff check_3ffdca8c07b8_20 e
example : tests check_3ffdca8c07b8_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第二十一条（节选）　城市书房名录编制、公布、调整的标准和程序，由市、县（市）人民政府确定。
决定审批主体
-/
def check_3ffdca8c07b8_21 : Rule := ⟨"城市书房名录编制、公布、调整的标准和程序，", "市、县（市）人民政府", .decide, "确定", false, false⟩
theorem rule_3ffdca8c07b8_21 (e : Evidence) :
    review check_3ffdca8c07b8_21 e = .missing ↔ gap check_3ffdca8c07b8_21 e :=
  gap_iff check_3ffdca8c07b8_21 e
example : tests check_3ffdca8c07b8_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第二十二条（节选）　城市书房应当根据服务范围和服务对象的年龄结构、文化程度、阅读需求等配置相应的文献信息，并且符合下列要求：（一）配置文献信息应当兼顾纸质信息、数字信息和其他信息；（二）中心城市书房应当设置党建资料阅览区、少年儿童阅览区、视听阅览区；（三）中心城市书房、旅游特色主题城市书房应当设置地方历史文化专区；（四）专业类城市书房应当设置相关专业领域中外文献信息专区。
按项核对办理要求
-/
def check_3ffdca8c07b8_22 : Rule :=
  ⟨"城市书房应当根据服务范围和服务对象的年龄结构、文化程度、阅读需求等配置相应的文献信息，并且符合下列要求：", .duty, ["配置文献信息应当兼顾纸质信息、数字信息和其他信息", "中心城市书房应当设置党建资料阅览区、少年儿童阅览区、视听阅览区", "中心城市书房、旅游特色主题城市书房应当设置地方历史文化专区", "专业类城市书房应当设置相关专业领域中外文献信息专区"]⟩
theorem rule_3ffdca8c07b8_22 (i : Nat) (e : Evidence) :
    review check_3ffdca8c07b8_22 i e = positive check_3ffdca8c07b8_22.mode ↔
    e.scope check_3ffdca8c07b8_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ffdca8c07b8_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ffdca8c07b8_22 i e
example : tests check_3ffdca8c07b8_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第二十四条（节选）　应当符合国家卫生标准和要求
明示应办分句的履行与缺失
-/
def assess_3ffdca8c07b8_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合国家卫生标准和要求").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_3ffdca8c07b8_24 (s c e : Bool) (f : String → Option Bool) :
    assess_3ffdca8c07b8_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合国家卫生标准和要求" = some true := by
  cases h : f "符合国家卫生标准和要求" with
  | none => simp [assess_3ffdca8c07b8_24, h]
  | some v => cases v <;> simp [assess_3ffdca8c07b8_24, h, and_assoc]
example : assess_3ffdca8c07b8_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_3ffdca8c07b8_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_3ffdca8c07b8_24 true true false (fun _ => none) = none := by decide
example : assess_3ffdca8c07b8_24 true true true (fun _ => some true) = none := by decide
example : assess_3ffdca8c07b8_24 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第二十五条（节选）　文化行政主管等部门应当依法对城市书房日常运行情况进行监督管理，保障公共文化设施和公众活动的安全。
分项核对（监督对象）
-/
-- 只核对文化行政主管等部门保障公共文化设施和公众活动两方面安全的职责。
def appliesTo_3ffdca8c07b8_25 (publicFacilities publicActivities : Bool) : Bool :=
  publicFacilities && publicActivities
theorem rule_3ffdca8c07b8_25 (publicFacilities publicActivities : Bool) :
    appliesTo_3ffdca8c07b8_25 publicFacilities publicActivities = true ↔ publicFacilities = true ∧ publicActivities = true := by
  simp [appliesTo_3ffdca8c07b8_25]
example : appliesTo_3ffdca8c07b8_25 true true = true := by decide
example : appliesTo_3ffdca8c07b8_25 true false = false := by decide
example : appliesTo_3ffdca8c07b8_25 false true = false := by decide
example : appliesTo_3ffdca8c07b8_25 false false = false := by decide

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第二十七条（节选）　市、县（市）文化行政主管部门应当制定城市书房检查、考核标准，
制定文件
-/
def check_3ffdca8c07b8_27 : Rule := ⟨.formulate, "市、县（市）文化行政主管部门", "城市书房检查、考核标准"⟩
theorem rule_3ffdca8c07b8_27 (e : Evidence) :
    review check_3ffdca8c07b8_27 e = .missing ↔ gap check_3ffdca8c07b8_27 e :=
  gap_iff check_3ffdca8c07b8_27 e
example : tests check_3ffdca8c07b8_27 =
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

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文
第二十八条　城市书房有下列情形之一的，由市、县（市）文化行政主管部门报同级人民政府审查批准后，从城市书房名录中移除并公布：
（一）城市书房服务内容违反有关法律、法规和社会主义核心价值观；
（二）城市书房管理混乱且产生不良社会影响；
（三）城市书房不按照标准规范提供服务，经限期整改仍不达要求；
（四）免费提供场馆的城市书房合作单位在合作协议期满后不再续签或者在期满前停止合作；
（五）其他应当退出城市书房名录的情形。
任一情形 · 「城市书房有下列情形之一的，由市、县（市）文化行政主管部门报同级人民政府审查批准后，从城市书房名录中移除并公布：」
-/
def check_3ffdca8c07b8_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3ffdca8c07b8_28 (x1 x2 x3 x4 x5 : Bool) :
    check_3ffdca8c07b8_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3ffdca8c07b8_28, and_assoc]
example : (check_3ffdca8c07b8_28 false false false false false, check_3ffdca8c07b8_28 false false false false true, check_3ffdca8c07b8_28 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第三十一条（节选）　市、县（市）公共图书馆负责建立本行政区域城市书房读者服务平台，在线发布城市书房电子地图和相关活动信息，接受读者咨询，听取读者对城市书房的意见建议。
同一办理主体的机构身份与职责记录
-/
def check_3ffdca8c07b8_31 : Rule :=
  ⟨"市、县（市）公共图书馆", "建立本行政区域城市书房读者服务平台，在线发布城市书房电子地图和相关活动信息，接受读者咨询，听取读者对城市书房的意见建议", .responsible⟩
theorem rule_3ffdca8c07b8_31 (e : Evidence) :
    review check_3ffdca8c07b8_31 e = finding check_3ffdca8c07b8_31.role true ↔ e.sameCase = true ∧
    e.identity check_3ffdca8c07b8_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ffdca8c07b8_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ffdca8c07b8_31.office check_3ffdca8c07b8_31.remit = .yes :=
  seen_iff check_3ffdca8c07b8_31 e
example : tests check_3ffdca8c07b8_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第三十三条（节选）　城市书房应当通过推荐阅读书目、开展阅读指导、组织阅读交流活动、推广读者积分激励机制等多种形式，推动、引导和服务全民阅读。
义务限定核对·行为方式
-/
def check_3ffdca8c07b8_33 : Rule :=
  ⟨"城市书房应当", .means, "通过推荐阅读书目、开展阅读指导、组织阅读交流活动、推广读者积分激励机制等多种形式，推动、引导和服务全民阅读"⟩
theorem rule_3ffdca8c07b8_33 (e : Evidence) :
    (review check_3ffdca8c07b8_33 e = .matched ↔
      e.scope check_3ffdca8c07b8_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_3ffdca8c07b8_33.conduct = .yes ∧ e.qualification check_3ffdca8c07b8_33.aspect check_3ffdca8c07b8_33.conduct = .yes) ∧
    (review check_3ffdca8c07b8_33 e = .wrongQualification ↔
      e.scope check_3ffdca8c07b8_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_3ffdca8c07b8_33.conduct = .yes ∧ e.qualification check_3ffdca8c07b8_33.aspect check_3ffdca8c07b8_33.conduct = .no) :=
  outcomes check_3ffdca8c07b8_33 e
example : tests check_3ffdca8c07b8_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第三十四条（节选）　鼓励公民参与城市书房志愿服务。
鼓励事项
-/
def check_3ffdca8c07b8_34 : Rule := ⟨.encourage, "", none, "公民参与城市书房志愿服务"⟩
theorem rule_3ffdca8c07b8_34 (e : Evidence) (c : Claim) :
    review check_3ffdca8c07b8_34 e c = .matchesText ↔ applies check_3ffdca8c07b8_34 e c :=
  matches_iff check_3ffdca8c07b8_34 e c
example : tests check_3ffdca8c07b8_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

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

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文
第三十五条　城市书房读者应当遵守城市书房管理制度，爱护文献信息和设施设备，共同维护良好的阅读学习环境。
在城市书房内禁止下列行为：
（一）损坏文献信息；
（二）损毁城市书房设施设备；
（三）携带宠物；
（四）占座、打游戏；
（五）吸烟，在阅览区用餐、吃零食；
（六）聊天喧哗、嬉戏、吵闹、拨打接听手机；
（七）其他违反城市书房管理制度的行为。
违反前款规定的，城市书房管理员应当予以劝阻、制止；经劝阻、制止无效的，城市书房可以停止为其提供服务；造成财产损失或者其他损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
分项禁止 · 「在城市书房内禁止下列行为：」
-/
def check_3ffdca8c07b8_35 := review .prohibition 7
theorem rule_3ffdca8c07b8_35 (xs : List Item) :
    check_3ffdca8c07b8_35 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_3ffdca8c07b8_35 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_3ffdca8c07b8_35 (List.replicate 7 .no) = .clear := by decide
example : check_3ffdca8c07b8_35 (List.replicate 7 .unknown) = .pending := by decide
example : check_3ffdca8c07b8_35 (List.replicate 6 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第三十六条（节选）　未成年读者的父母或者其他监护人应当依法履行监护职责，承担其未尽监护义务而产生的法律责任。
依法履行事项核对
-/
def check_3ffdca8c07b8_36 : Rule := ⟨"", "未成年读者的父母或者其他监护人", .duty, "履行监护职责，承担其未尽监护义务而产生的法律责任"⟩
theorem rule_3ffdca8c07b8_36 (e : Evidence) :
    review check_3ffdca8c07b8_36 e = .confirmed ↔ verified check_3ffdca8c07b8_36 e :=
  verified_iff check_3ffdca8c07b8_36 e
example : tests check_3ffdca8c07b8_36 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《扬州市城市书房条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184362bd5a31b14
原文节选
第三十七条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ffdca8c07b8_37 := reached 20221201
theorem rule_3ffdca8c07b8_37 (d : Nat) (h : check_3ffdca8c07b8_37 d) (later : Nat) (le : d ≤ later) :
    check_3ffdca8c07b8_37 later := reached_later h le
example : ¬ check_3ffdca8c07b8_37 20221130 ∧ check_3ffdca8c07b8_37 20221201 := by
  unfold check_3ffdca8c07b8_37 reached
  decide

end LocalLaw.Supplement
