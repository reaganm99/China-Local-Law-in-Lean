import LocalLaw.ActionBasis
import LocalLaw.Activities
import LocalLaw.Alternatives
import LocalLaw.Authorizations
import LocalLaw.BasisActions
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.CitedRequirements
import LocalLaw.Concordance
import LocalLaw.Conditional
import LocalLaw.Conformity
import LocalLaw.CorrectionOrders
import LocalLaw.DraftingContext
import LocalLaw.EnumeratedTests
import LocalLaw.FirstTwoItems
import LocalLaw.Limits
import LocalLaw.Mandates
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyTerms
import LocalLaw.QualifiedEvents
import LocalLaw.Reach
import LocalLaw.RecordSets
import LocalLaw.ReferencedActs
import LocalLaw.ScopedActs
import Std

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第一条（节选）　为了调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展，根据《中华人民共和国人口与计划生育法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_390225381795_1 : Rule :=
  ⟨"调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展", ["中华人民共和国人口与计划生育法"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_390225381795_1 (e : Point → Fact) :
    review check_390225381795_1 e = .consistent ↔
    e (.aim check_390225381795_1.purpose) = .yes ∧ e (.localFacts check_390225381795_1.locality) = .yes ∧
    (∀ s ∈ check_390225381795_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_390225381795_1.general, e (.general s) = .yes) :=
  consistent_iff check_390225381795_1 e
example : tests check_390225381795_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第二条（节选）　居住在本省行政区域内的中国公民和户籍在本省而居住在省外的公民，以及本省行政区域内的国家机关、社会团体、企业事业单位和基层群众自治组织应当遵守本条例。
遵守执行核对
-/
def check_390225381795_2 : Rule := ⟨"居住在本省行政区域内的中国公民和户籍在本省而居住在省外的公民，以及本省行政区域内的国家机关、社会团体、企业事业单位和基层群众自治组织", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_390225381795_2 (e : Evidence) :
    review check_390225381795_2 e = .unmet ↔ gap check_390225381795_2 e :=
  gap_iff check_390225381795_2 e
example : tests check_390225381795_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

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

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第三条（节选）　各级人民政府应当依靠宣传教育、科学技术进步、综合服务、建立健全奖励和社会保障制度，开展人口与计划生育工作。
各级职责
-/
def check_390225381795_3 : Rule := ⟨.localLevels, "各级人民政府", "依靠宣传教育、科学技术进步、综合服务、建立健全奖励和社会保障制度，开展人口与计划生育工作", false⟩
theorem rule_390225381795_3 (xs : List Entry) :
    review check_390225381795_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_3 x :=
  witness _ _
example : tests check_390225381795_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第十四条（节选）　各级人民政府以及卫生健康、教育、科技、文化和旅游、民政、新闻出版、广播电视等部门应当组织开展人口与计划生育宣传教育，引导公民树立科学、文明、进步的人口观念和婚育观念，尊重生育的社会价值，落实夫妻共同承担育儿责任。
各级职责
-/
def check_390225381795_14 : Rule := ⟨.localLevels, "各级人民政府以及卫生健康、教育、科技、文化和旅游、民政、新闻出版、广播电视等部门", "组织开展人口与计划生育宣传教育，引导公民树立科学、文明、进步的人口观念和婚育观念，尊重生育的社会价值，落实夫妻共同承担育儿责任", false⟩
theorem rule_390225381795_14 (xs : List Entry) :
    review check_390225381795_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_14 x :=
  witness _ _
example : tests check_390225381795_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第二十一条（节选）　各级人民政府应当创造条件，保障实行计划生育的公民享有避孕节育措施的知情权和选择权。
各级职责
-/
def check_390225381795_21 : Rule := ⟨.localLevels, "各级人民政府", "创造条件，保障实行计划生育的公民享有避孕节育措施的知情权和选择权", false⟩
theorem rule_390225381795_21 (xs : List Entry) :
    review check_390225381795_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_21 x :=
  witness _ _
example : tests check_390225381795_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第二十七条（节选）　各级人民政府及其有关部门应当提高生育服务管理规范化、便利化水平，依托一体化政务服务平台，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等出生事项联办。
各级职责
-/
def check_390225381795_27 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "提高生育服务管理规范化、便利化水平，依托一体化政务服务平台，推进出生医学证明、儿童预防接种、户口登记、医保参保、社保卡申领等出生事项联办", false⟩
theorem rule_390225381795_27 (xs : List Entry) :
    review check_390225381795_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_27 x :=
  witness _ _
example : tests check_390225381795_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第四十条（节选）　各级人民政府应当采取措施，科学规范开展计划生育和生殖健康服务，保障公民享有计划生育服务，提高公民的生殖健康水平。
各级职责
-/
def check_390225381795_40 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，科学规范开展计划生育和生殖健康服务，保障公民享有计划生育服务，提高公民的生殖健康水平", false⟩
theorem rule_390225381795_40 (xs : List Entry) :
    review check_390225381795_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_40 x :=
  witness _ _
example : tests check_390225381795_40 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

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

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当履行人口与计划生育工作职责，并在各自的职责范围内制定具体措施，共同做好有关的人口与计划生育工作。
县级以上职责
-/
def check_390225381795_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "履行人口与计划生育工作职责，并在各自的职责范围内制定具体措施，共同做好有关的人口与计划生育工作", false⟩
theorem rule_390225381795_4 (xs : List Entry) :
    review check_390225381795_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_4 x :=
  witness _ _
example : tests check_390225381795_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第十六条（节选）　县级以上人民政府应当根据国民经济和社会发展状况，逐步提高人口与计划生育经费投入的总体水平，保障人口与计划生育工作必要的经费。
县级以上职责
-/
def check_390225381795_16 : Rule := ⟨.countyUp, "县级以上人民政府", "根据国民经济和社会发展状况，逐步提高人口与计划生育经费投入的总体水平，保障人口与计划生育工作必要的经费", false⟩
theorem rule_390225381795_16 (xs : List Entry) :
    review check_390225381795_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_16 x :=
  witness _ _
example : tests check_390225381795_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当按照国家规定，采取财政、税收、保险、教育、住房、就业和劳动保障等支持措施，减轻家庭生育、养育、教育负担。
县级以上职责
-/
def check_390225381795_24 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "按照国家规定，采取财政、税收、保险、教育、住房、就业和劳动保障等支持措施，减轻家庭生育、养育、教育负担", false⟩
theorem rule_390225381795_24 (xs : List Entry) :
    review check_390225381795_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_24 x :=
  witness _ _
example : tests check_390225381795_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当依法保障妇女就业合法权益，为因生育影响就业的妇女提供就业服务。
县级以上职责
-/
def check_390225381795_26 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "依法保障妇女就业合法权益，为因生育影响就业的妇女提供就业服务", false⟩
theorem rule_390225381795_26 (xs : List Entry) :
    review check_390225381795_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_26 x :=
  witness _ _
example : tests check_390225381795_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第二十八条（节选）　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，传播科学育儿知识，增强家庭科学育儿能力。
县级以上职责
-/
def check_390225381795_28 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对家庭婴幼儿照护的支持和指导，传播科学育儿知识，增强家庭科学育儿能力", false⟩
theorem rule_390225381795_28 (xs : List Entry) :
    review check_390225381795_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_28 x :=
  witness _ _
example : tests check_390225381795_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第三十条（节选）　县级以上人民政府应当综合采取规划、土地、住房、财政、金融、人才等措施，推动建立普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性。
县级以上职责
-/
def check_390225381795_30 : Rule := ⟨.countyUp, "县级以上人民政府", "综合采取规划、土地、住房、财政、金融、人才等措施，推动建立普惠托育服务体系，提高婴幼儿家庭获得服务的可及性和公平性", false⟩
theorem rule_390225381795_30 (xs : List Entry) :
    review check_390225381795_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_30 x :=
  witness _ _
example : tests check_390225381795_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第四十一条（节选）　县级以上人民政府有关部门应当在各自的职责范围内，配合卫生健康主管部门做好计划生育服务工作。
县级以上职责
-/
def check_390225381795_41 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在各自的职责范围内，配合卫生健康主管部门做好计划生育服务工作", false⟩
theorem rule_390225381795_41 (xs : List Entry) :
    review check_390225381795_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390225381795_41 x :=
  witness _ _
example : tests check_390225381795_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第五条（节选）　工会、共产主义青年团、妇女联合会等社会团体，应当协助人民政府做好人口与计划生育工作。
协助职责核对
-/
def check_390225381795_5 : Rule := ⟨"工会、共产主义青年团、妇女联合会等社会团体，", .assistance, "协助", "人民政府做好人口与计划生育工作"⟩
theorem rule_390225381795_5 (e : Evidence) :
    review check_390225381795_5 e = .met ↔ fulfilled check_390225381795_5 e :=
  met_iff check_390225381795_5 e
example : tests check_390225381795_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第六条（节选）　村民委员会、居民委员会和国家机关、事业单位的计划生育工作由其主要负责人负责，根据工作需要设置计划生育管理机构或者配备专职、兼职工作人员。
所据情况和办理记录
-/
def check_390225381795_6 : Rule :=
  ⟨"村民委员会、居民委员会和国家机关、事业单位的计划生育工作由其主要负责人负责，", .circumstance, "根据工作需要", "设置计划生育管理机构或者配备专职、兼职工作人员"⟩
theorem rule_390225381795_6 (e : Evidence) :
    review check_390225381795_6 e = .recorded ↔ e.scope check_390225381795_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_390225381795_6 e = .yes ∧ e.record check_390225381795_6.action = .yes ∧
      e.follows check_390225381795_6.basis check_390225381795_6.action = .yes :=
  recorded_iff check_390225381795_6 e
example : tests check_390225381795_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第七条（节选）　县级以上人民政府根据上一级人民政府人口发展规划，结合当地实际编制本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划。
明示公共机构与工作事项核对
-/
def check_390225381795_7 : Rule :=
  ⟨"县级以上人民政府", "根据上一级人民政府人口发展规划，结合当地实际编制本行政区域的人口发展规划，并将其纳入国民经济和社会发展计划", .responsible⟩
theorem rule_390225381795_7 (e : Evidence) :
    review check_390225381795_7 e = finding check_390225381795_7.role true ↔ e.sameCase = true ∧
    e.identity check_390225381795_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_390225381795_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_390225381795_7.office check_390225381795_7.remit = .yes :=
  seen_iff check_390225381795_7 e
example : tests check_390225381795_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第十三条（节选）　各级人民政府实行人口与计划生育工作目标管理责任制，并负责贯彻实施。
明示公共机构与工作事项核对
-/
def check_390225381795_13 : Rule :=
  ⟨"各级人民政府", "实行人口与计划生育工作目标管理责任制，并负责贯彻实施", .responsible⟩
theorem rule_390225381795_13 (e : Evidence) :
    review check_390225381795_13 e = finding check_390225381795_13.role true ↔ e.sameCase = true ∧
    e.identity check_390225381795_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_390225381795_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_390225381795_13.office check_390225381795_13.remit = .yes :=
  seen_iff check_390225381795_13 e
example : tests check_390225381795_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第八条（节选）　县级以上人民政府根据人口发展规划，制定人口与计划生育实施方案，
明列依据与办理记录核对
-/
def check_390225381795_8 : Rule :=
  ⟨"县级以上人民政府", .record, .plan, "根据人口发展规划", "制定人口与计划生育实施方案"⟩
theorem rule_390225381795_8 (e : Evidence) :
    review check_390225381795_8 e = .matched ↔ confirmed check_390225381795_8 e :=
  matched_iff check_390225381795_8 e
example : tests check_390225381795_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第九条（节选）　县级以上人民政府卫生健康主管部门负责实施人口与计划生育实施方案的日常工作。
直接负责事项
-/
def check_390225381795_9 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "实施人口与计划生育实施方案的日常工作"⟩
theorem rule_390225381795_9 (x : Record) :
    assess check_390225381795_9 x = .missing ↔
      x.inScope check_390225381795_9.office check_390225381795_9.matter = .yes ∧
      allocation check_390225381795_9 x = .yes ∧ x.performed check_390225381795_9.office check_390225381795_9.matter = .no :=
  missing_iff _ _
example : tests check_390225381795_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第十条（节选）　单位负责
协作与治理中的角色分配
-/
def guidingRole_390225381795_10 (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "单位" with
  | some roles => roles.contains "负责"
  | none => false
theorem rule_390225381795_10 (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "单位" = some xs) :
    guidingRole_390225381795_10 w r = true ↔ "负责" ∈ xs := by simp [guidingRole_390225381795_10, h]
example : guidingRole_390225381795_10 2 (fun w k => if w == 2 && k == "单位" then some ["负责"] else none) = true := by decide
example : guidingRole_390225381795_10 2 (fun _ _ => some ["参与"]) = false := by decide
example : guidingRole_390225381795_10 2 (fun w _ => if w == 3 then some ["负责"] else none) = false := by decide

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第十一条（节选）　流动人口的计划生育工作由其户籍所在地和现居住地人民政府共同负责管理，以现居住地人民政府为主，户籍所在地人民政府予以配合。
指定主体共同办理的核对
-/
def check_390225381795_11 : Rule :=
  ⟨"流动人口的计划生育工作由", "其户籍所在地和现居住地人民政府", "共同负责管理，以现居住地人民政府为主，户籍所在地人民政府予以配合", .coordination⟩
theorem rule_390225381795_11 (e : Evidence) :
    completed check_390225381795_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_390225381795_11.scope = .yes ∧
    e.identity check_390225381795_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_390225381795_11.office check_390225381795_11.task = .yes ∧
    e.recorded check_390225381795_11.office check_390225381795_11.task = .yes ∧ routeCheck check_390225381795_11.route e = .yes :=
  completed_iff check_390225381795_11 e
example : tests check_390225381795_11 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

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

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第十二条（节选）　在人口与计划生育工作中，各级人民政府以及有关部门应当依法公开生育调节、奖励与社会保障、生育服务等方面的政策、措施及其实施情况，自觉接受公众监督。
分句条件义务
-/
def check_390225381795_12 : Branch := ⟨.d, "在人口与计划生育工作中", "各级人民政府以及有关部门", "依法公开生育调节、奖励与社会保障、生育服务等方面的政策、措施及其实施情况，自觉接受公众监督", ""⟩
theorem rule_390225381795_12 (e) :
    evaluate check_390225381795_12 e = .opposed ↔ Violated check_390225381795_12 e :=
  conflict_iff _ _
example : tests check_390225381795_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第十五条（节选）　县级以上人民政府应当加强计划生育基层基础工作，
加强工作
-/
def check_390225381795_15 : Rule := ⟨"县级以上人民政府", .strengthen, "计划生育基层基础工作"⟩
theorem rule_390225381795_15 (e : Evidence) :
    review check_390225381795_15 e = .missing ↔ gap check_390225381795_15 e :=
  gap_iff check_390225381795_15 e
example : tests check_390225381795_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第十七条（节选）　公民有生育的权利，也有依法实行计划生育的义务。
制度和政策行动的记录与成效分核
-/
def check_390225381795_17 : Rule :=
  ⟨"公民有生育的权利，也有依法", ["实行"], "计划生育的义务"⟩
theorem rule_390225381795_17 (e : Evidence) (f : String → Fact) :
    ((review check_390225381795_17 e).1 = .recorded ↔
      check_390225381795_17.verbs ≠ [] ∧ e.scope check_390225381795_17.context = .yes ∧
      e.sameSubject check_390225381795_17.subject = .yes ∧
      ∀ v ∈ check_390225381795_17.verbs, e.measure v check_390225381795_17.subject = .yes) ∧
    review check_390225381795_17 {e with outcome := f} = ((review check_390225381795_17 e).1, f check_390225381795_17.subject) :=
  ⟨recorded_iff check_390225381795_17 e, outcome_independent check_390225381795_17 e f⟩
example : tests check_390225381795_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第十八条（节选）　提倡适龄婚育、优生优育。
单项政策用词核对
-/
def check_390225381795_18 : Rule :=
  ⟨"", "适龄婚育、优生优育", .promote, none⟩
theorem rule_390225381795_18 (e : Evidence) (t : Term) :
    review check_390225381795_18 e t = .stated ↔
    e.applies check_390225381795_18 = .yes ∧ e.matchesTopic check_390225381795_18 = .yes ∧
    (t = check_390225381795_18.main ∨ check_390225381795_18.paired = some t) :=
  stated_iff check_390225381795_18 e t
example : tests check_390225381795_18 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第十九条（节选）　涉外婚姻的生育，涉及台湾、香港、澳门同胞的生育和出国留学人员的生育，按照国家有关规定执行。
单类引用要求核对
-/
def check_390225381795_19 : Rule :=
  ⟨"涉外婚姻的生育，涉及台湾、香港、澳门同胞的生育和出国留学人员的生育，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_390225381795_19 (e : Evidence) :
    review check_390225381795_19 e = .conforms ↔ aligned check_390225381795_19 e :=
  aligned_iff check_390225381795_19 e
example : tests check_390225381795_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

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

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第二十条（节选）　夫妻生育子女的，应当在怀孕期间通过计划生育网上办理平台或者到夫妻一方户籍所在地(居住地)的乡(镇)人民政府、街道办事处进行登记。
条件义务
-/
def check_390225381795_20 : Clause := .duty "夫妻生育子女的" "" "在怀孕期间通过计划生育网上办理平台或者到夫妻一方户籍所在地(居住地)的乡(镇)人民政府、街道办事处进行登记"
theorem rule_390225381795_20 (f : Key → Fact) :
    evaluate check_390225381795_20 f = .opposed ↔ Opposed check_390225381795_20 f :=
  opposed_iff _ _
example : probes check_390225381795_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第二十九条（节选）　老城区和已建成居住区无婴幼儿照护服务设施的，应当通过购置、置换、租赁等方式建设。
条件义务
-/
def check_390225381795_29 : Clause := .duty "老城区和已建成居住区无婴幼儿照护服务设施的" "" "通过购置、置换、租赁等方式建设"
theorem rule_390225381795_29 (f : Key → Fact) :
    evaluate check_390225381795_29 f = .opposed ↔ Opposed check_390225381795_29 f :=
  opposed_iff _ _
example : probes check_390225381795_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第四十四条（节选）　医师发现或者怀疑育龄夫妻一方患有严重遗传性疾病的，应当提出医学意见。
条件义务
-/
def check_390225381795_44 : Clause := .duty "医师发现或者怀疑育龄夫妻一方患有严重遗传性疾病的" "" "提出医学意见"
theorem rule_390225381795_44 (f : Key → Fact) :
    evaluate check_390225381795_44 f = .opposed ↔ Opposed check_390225381795_44 f :=
  opposed_iff _ _
example : probes check_390225381795_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第二十二条（节选）　自主选择
公开、自愿或无偿等行为限定
-/
def qualifiedEvent_390225381795_22 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "选择" && verified e "自主" == some true
theorem rule_390225381795_22 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_390225381795_22 i [e] b a v = true ↔
      b e i = true ∧ a e = "选择" ∧ v e "自主" = some true := by
  simp [qualifiedEvent_390225381795_22, and_assoc]
example : qualifiedEvent_390225381795_22 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "选择")
    (fun _ k => some (k == "自主")) = true := by decide
example : qualifiedEvent_390225381795_22 5 [1,2] (fun e _ => e == 1) (fun _ => "选择")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_390225381795_22 5 [1] (fun _ _ => true) (fun _ => "选择") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第二十三条（节选）　前款所需经费，按照有关规定列入各级人民政府财政预算或者由社会保险予以保障。
按明文援引核对办理
-/
def check_390225381795_23 : Rule :=
  ⟨"前款所需经费，", "按照", "有关规定", "列入各级人民政府财政预算或者由社会保险予以保障", .direct⟩
theorem rule_390225381795_23 (e : Evidence) :
    review check_390225381795_23 e = success check_390225381795_23.mode ↔
    e.scope check_390225381795_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_390225381795_23.authority = .yes ∧ e.version check_390225381795_23.authority = .yes ∧
    route check_390225381795_23 e = .yes ∧ e.performed check_390225381795_23.act = .yes ∧
    e.conformity check_390225381795_23.authority check_390225381795_23.act = .yes :=
  success_iff check_390225381795_23 e
example : tests check_390225381795_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第三十四条（节选）　公办养老机构以及公建民营养老机构应当按照国家规定，在满足特困人员集中供养需求的前提下，为经济困难的独生子女伤残、死亡家庭老年人提供无偿或者低收费托养服务。
按明文援引核对办理
-/
def check_390225381795_34 : Rule :=
  ⟨"公办养老机构以及公建民营养老机构应当", "按照", "国家规定", "在满足特困人员集中供养需求的前提下，为经济困难的独生子女伤残、死亡家庭老年人提供无偿或者低收费托养服务", .direct⟩
theorem rule_390225381795_34 (e : Evidence) :
    review check_390225381795_34 e = success check_390225381795_34.mode ↔
    e.scope check_390225381795_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_390225381795_34.authority = .yes ∧ e.version check_390225381795_34.authority = .yes ∧
    route check_390225381795_34 e = .yes ∧ e.performed check_390225381795_34.act = .yes ∧
    e.conformity check_390225381795_34.authority check_390225381795_34.act = .yes :=
  success_iff check_390225381795_34 e
example : tests check_390225381795_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第三十一条（节选）　中小学校应当依托学校教育资源，以公益普惠为原则，全面开展课后文体活动、社会实践项目和托管服务，推动放学时间与父母下班时间衔接。
应为事项正反记录核对
-/
def check_390225381795_31 : Rule :=
  ⟨"中小学校", .duty, "依托学校教育资源，以公益普惠为原则，全面开展课后文体活动、社会实践项目和托管服务，推动放学时间与父母下班时间衔接"⟩
theorem rule_390225381795_31 (e : Evidence) :
    (review check_390225381795_31 e = present check_390225381795_31.mode ↔ eligible check_390225381795_31 e ∧
      e.confirms check_390225381795_31.conduct = .yes ∧ e.refutes check_390225381795_31.conduct = .no) ∧
    (review check_390225381795_31 e = absent check_390225381795_31.mode ↔ eligible check_390225381795_31 e ∧
      e.confirms check_390225381795_31.conduct = .no ∧ e.refutes check_390225381795_31.conduct = .yes) ∧
    (review check_390225381795_31 e = .conflict ↔ eligible check_390225381795_31 e ∧
      e.confirms check_390225381795_31.conduct = .yes ∧ e.refutes check_390225381795_31.conduct = .yes) :=
  outcomes check_390225381795_31 e
example : tests check_390225381795_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第三十二条（节选）　县级以上人民政府可以根据家庭养育未成年子女负担情况，研究制定差异化租赁和购买房屋的优惠政策。
许可条件与依据
-/
def check_390225381795_32 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据家庭养育未成年子女负担情况", "研究制定差异化租赁和购买房屋的优惠政策"⟩
theorem rule_390225381795_32 (e : Evidence) :
    review check_390225381795_32 e = .allowed ↔ established check_390225381795_32 e :=
  established_iff check_390225381795_32 e
example : tests check_390225381795_32 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第三十三条（节选）　依法领取《独生子女父母光荣证》的独生子女父母，持证享受以下奖励：（一）从领取《独生子女父母光荣证》之日起，到子女十八周岁止，对独生子女父母由双方所在单位每月分别发给不低于十元的奖金；（二）独生子女父母，是国家工作人员、企业事业单位职工的，退休时分别给予不低于三千元的一次性奖励；是农村居民、城镇无业居民的，年老丧失劳动能力时，给予适当补助。
连续编号分项核对·列举事项的分项归属
-/
def check_390225381795_33 : Rule :=
  ⟨"依法领取《独生子女父母光荣证》的独生子女父母，持证享受以下奖励：", .candidate, ["从领取《独生子女父母光荣证》之日起，到子女十八周岁止，对独生子女父母由双方所在单位每月分别发给不低于十元的奖金", "独生子女父母，是国家工作人员、企业事业单位职工的，退休时分别给予不低于三千元的一次性奖励；是农村居民、城镇无业居民的，年老丧失劳动能力时，给予适当补助"]⟩
theorem rule_390225381795_33 (e : Evidence) :
    confirmed check_390225381795_33 e = true ↔ e.sameCase = true ∧ e.common check_390225381795_33.head = .yes ∧
      (∃ s ∈ check_390225381795_33.items, matched check_390225381795_33 e s = true) ∧
      (requiresAll check_390225381795_33.mode = true → ∀ s ∈ check_390225381795_33.items, accounted check_390225381795_33 e s = true) :=
  confirmed_iff check_390225381795_33 e
set_option maxRecDepth 4096 in
example : tests check_390225381795_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第三十五条（节选）　在国家提倡一对夫妻生育一个子女期间，按照规定应当享受优先优惠的，继续享受相关优先优惠：（一）在扶持产业发展上，对独生子女家庭给予资金、技术、培训等方面的优惠和支持；（二）对实行计划生育的贫困家庭，在扶贫、以工代赈和社会救济等方面给予优先照顾；
按引导语核对前两项的归属
-/
def check_390225381795_35 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，按照规定应当享受优先优惠的，继续享受相关优先优惠", .member, "在扶持产业发展上，对独生子女家庭给予资金、技术、培训等方面的优惠和支持", "对实行计划生育的贫困家庭，在扶贫、以工代赈和社会救济等方面给予优先照顾"⟩
theorem rule_390225381795_35 (e : Evidence) (i : Position) :
    review check_390225381795_35 e i = .listed ↔
    e.applies check_390225381795_35 i (words check_390225381795_35 i) = .yes ∧
    e.fact check_390225381795_35 i (words check_390225381795_35 i) = .yes :=
  positive_iff check_390225381795_35 e i
example : tests check_390225381795_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第三十六条（节选）　对在国家提倡一对夫妻生育一个子女期间符合政策的农村独生子女和两女家庭，按照规定继续发放奖励扶助金。
分项核对（继续发放条件）
-/
-- 限指定政策期间符合政策的农村独生子女家庭或两女家庭，发放细节另核。
def appliesTo_390225381795_36 (policyPeriod rural policyCompliant onlyChild twoGirls : Bool) : Bool :=
  policyPeriod && (rural && (policyCompliant && (onlyChild || twoGirls)))
theorem rule_390225381795_36 (policyPeriod rural policyCompliant onlyChild twoGirls : Bool) :
    appliesTo_390225381795_36 policyPeriod rural policyCompliant onlyChild twoGirls = true ↔ policyPeriod = true ∧ (rural = true ∧ (policyCompliant = true ∧ (onlyChild = true ∨ twoGirls = true))) := by
  simp [appliesTo_390225381795_36]
example : appliesTo_390225381795_36 true true true true true = true := by decide
example : appliesTo_390225381795_36 true true true true false = true := by decide
example : appliesTo_390225381795_36 true true true false true = true := by decide
example : appliesTo_390225381795_36 true true true false false = false := by decide
example : appliesTo_390225381795_36 true true false true true = false := by decide
example : appliesTo_390225381795_36 true true false true false = false := by decide
example : appliesTo_390225381795_36 true true false false true = false := by decide
example : appliesTo_390225381795_36 true true false false false = false := by decide

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文
第三十七条　老年人患病住院期间需要二级以上护理的，其子女所在用人单位应当给予独生子女每年累计不少于十五天的护理照料时间，给予非独生子女每年累计不少于七天的护理照料时间。
数量下限 · 「不少于十五天」
-/
def check_390225381795_37 := floorMet 15
theorem rule_390225381795_37 (actual : Nat) : check_390225381795_37 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_390225381795_37 14, check_390225381795_37 15, check_390225381795_37 16) = (false, true, true) := by decide

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第三十八条（节选）　对领取《独生子女父母光荣证》并已享受本条例规定的各项奖励和优先优惠的夫妻再生育子女的，停止其奖励和优先优惠，《独生子女父母光荣证》予以作废。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_390225381795_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对领取《独生子女父母光荣证》并已享受本条例规定的各项奖励和优先优惠的夫妻再生育子女的" && !excepted && true then some "停止其奖励和优先优惠，《独生子女父母光荣证》予以作废" else none
theorem rule_390225381795_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_390225381795_38 s c e stage).isSome = true ↔
    s = true ∧ c "对领取《独生子女父母光荣证》并已享受本条例规定的各项奖励和优先优惠的夫妻再生育子女的" = true ∧ e = false := by
  simp [check_390225381795_38, and_assoc, apply_ite Option.isSome]
example : check_390225381795_38 true (fun _ => true) false 0 = some "停止其奖励和优先优惠，《独生子女父母光荣证》予以作废" := rfl
example : check_390225381795_38 true (fun _ => false) false 0 = none := rfl
example : check_390225381795_38 true (fun _ => true) true 0 = none := rfl
example : check_390225381795_38 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第三十九条（节选）　对执行本条例成绩显著的单位和个人，各级人民政府或者卫生健康主管部门应当按照国家和本省有关规定给予表彰或者奖励。
依规办理核对
-/
def check_390225381795_39 : Rule := ⟨"对执行本条例成绩显著的单位和个人，各级人民政府或者卫生健康主管部门", none, .applyRule, "国家和本省有关规定",
    "国家和本省有关规定", [], some "给予表彰或者奖励"⟩
theorem rule_390225381795_39 (e : Evidence) :
    review check_390225381795_39 e = .unmet ↔ gap check_390225381795_39 e :=
  gap_iff check_390225381795_39 e
example : tests check_390225381795_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第四十二条（节选）　医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_390225381795_42 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗", .duty⟩
theorem rule_390225381795_42 (e : Evidence) :
    review check_390225381795_42 e = outcome check_390225381795_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_390225381795_42.context = .yes ∧ e.party check_390225381795_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_390225381795_42.action = .yes ∧ qualification check_390225381795_42 e = .yes :=
  review_iff check_390225381795_42 e
example : tests check_390225381795_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第四十三条（节选）　计划生育技术服务人员应当指导公民选择安全、有效、适宜的避孕节育措施。
正向行为及其限定核对
-/
def check_390225381795_43 : Rule :=
  ⟨"计划生育技术服务人员", .duty, none, "指导", "公民选择安全、有效、适宜的避孕节育措施"⟩
theorem rule_390225381795_43 (e : Evidence) :
    review check_390225381795_43 e = .fulfilled ∨ review check_390225381795_43 e = .exercised ∨
      review check_390225381795_43 e = .prohibited ↔ occurred check_390225381795_43 e :=
  event_iff check_390225381795_43 e
example : tests check_390225381795_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第四十五条（节选）　禁止任何单位和个人利用超声技术和其他技术进行非医学需要的胎儿性别鉴定和选择性别的人工终止妊娠。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_390225381795_45 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人利用超声技术和其他技术进行非医学需要的胎儿性别鉴定和选择性别的人工终止妊娠", .ban⟩
theorem rule_390225381795_45 (e : Evidence) :
    review check_390225381795_45 e = outcome check_390225381795_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_390225381795_45.context = .yes ∧ e.party check_390225381795_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_390225381795_45.action = .yes ∧ qualification check_390225381795_45 e = .yes :=
  review_iff check_390225381795_45 e
example : tests check_390225381795_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第四十六条（节选）　禁止个体医疗机构实施计划生育手术。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_390225381795_46 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "个体医疗机构实施计划生育手术", .ban⟩
theorem rule_390225381795_46 (e : Evidence) :
    review check_390225381795_46 e = outcome check_390225381795_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_390225381795_46.context = .yes ∧ e.party check_390225381795_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_390225381795_46.action = .yes ∧ qualification check_390225381795_46 e = .yes :=
  review_iff check_390225381795_46 e
example : tests check_390225381795_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第四十七条（节选）　违反本条例规定，不履行人口与计划生育目标管理职责、不履行协助管理人口与计划生育义务、不执行产假、育儿假、护理假等规定的，由有关地方人民政府责令改正，
责令改正事项核对
-/
def check_390225381795_47 : Rule :=
  ⟨"违反本条例规定，不履行人口与计划生育目标管理职责、不履行协助管理人口与计划生育义务、不执行产假、育儿假、护理假等规定的", "有关地方人民政府", "改正", .unspecified⟩
theorem rule_390225381795_47 (e : Evidence) :
    review check_390225381795_47 e = .matched ↔ confirmed check_390225381795_47 e :=
  matched_iff check_390225381795_47 e
example : tests check_390225381795_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文
第四十八条　违反本条例规定，具有下列行为之一的单位或者个人，由县级以上人民政府卫生健康主管部门依据职权责令改正，给予警告，没收违法所得；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下的罚款；违法所得一万元以上的，处违法所得二倍以上六倍以下的罚款；情节严重的，由原发证机关依法吊销执业证书；构成犯罪的，依法追究刑事责任：
（一）非法为他人实施计划生育手术的；
（二）利用超声技术和其他技术手段为他人进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_390225381795_48 := inBand 1000000 3000000
theorem rule_390225381795_48 (fen : Nat) :
    check_390225381795_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_390225381795_48 999999, check_390225381795_48 1000000, check_390225381795_48 3000000, check_390225381795_48 3000001) =
    (false, true, true, false) := by decide

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文
第四十九条　托育机构违反托育服务相关标准和规范的，由县级以上人民政府卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。
托育机构有虐待婴幼儿行为的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_390225381795_49 := inBand 500000 5000000
theorem rule_390225381795_49 (fen : Nat) :
    check_390225381795_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_390225381795_49 499999, check_390225381795_49 500000, check_390225381795_49 5000000, check_390225381795_49 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第五十条（节选）　国家工作人员在人口与计划生育工作中，具有下列行为之一的，依法给予处分；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任：（一）侵犯公民人身权、财产权和其他合法权益的；（二）对公民的生育登记在法定期限内无正当理由不予办理或者故意刁难申请人的；（三）弄虚作假或者滥发《独生子女父母光荣证》的；（四）虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的；（五）滥用职权、玩忽职守、徇私舞弊或者违法违纪并造成重大事故的；（六）贪污、截留、克扣、挪用人口与计划生育经费、没收的违法所得和罚款的；（七）索取、收受贿赂的。
列举行为择一核对
-/
def check_390225381795_50 : Rule := ⟨"国家工作人员在人口与计划生育工作中，具有", "下列行为之一的，依法给予处分；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任",
    "侵犯公民人身权、财产权和其他合法权益的", "对公民的生育登记在法定期限内无正当理由不予办理或者故意刁难申请人的", ["弄虚作假或者滥发《独生子女父母光荣证》的", "虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的", "滥用职权、玩忽职守、徇私舞弊或者违法违纪并造成重大事故的", "贪污、截留、克扣、挪用人口与计划生育经费、没收的违法所得和罚款的", "索取、收受贿赂的"], none⟩
theorem rule_390225381795_50 (e : Evidence) :
    review check_390225381795_50 e = .triggered ↔ hit check_390225381795_50 e :=
  hit_iff check_390225381795_50 e
example : tests check_390225381795_50 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第五十一条（节选）　公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_390225381795_51 : Rule := ⟨.may, some "公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_390225381795_51 (x : Request) :
    basis check_390225381795_51 x = .allowed ↔ established check_390225381795_51 x :=
  basis_iff check_390225381795_51 x
example : tests check_390225381795_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第五十二条（节选）　省人民政府可以根据本条例制定实施细则和相关办法。
可选行为逐份记录核对
-/
def check_390225381795_52 : Rule :=
  ⟨"省人民政府", .permission, "根据本条例制定实施细则和相关办法"⟩
theorem rule_390225381795_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_390225381795_52 s allSeen xs = positive check_390225381795_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_390225381795_52 x) ∧
    (review check_390225381795_52 s allSeen xs = negative check_390225381795_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_390225381795_52 xs = .no) :=
  ⟨positive_iff check_390225381795_52 s allSeen xs, negative_iff check_390225381795_52 s allSeen xs⟩
example : tests check_390225381795_52 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《河北省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0554dde10ded
原文节选
第五十三条（节选）　本条例自2021年11月23日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_390225381795_53 := reached 20211123
theorem rule_390225381795_53 (d : Nat) (h : check_390225381795_53 d) (later : Nat) (le : d ≤ later) :
    check_390225381795_53 later := reached_later h le
example : ¬ check_390225381795_53 20211122 ∧ check_390225381795_53 20211123 := by
  unfold check_390225381795_53 reached
  decide

end LocalLaw.Supplement
