import LocalLaw.Alternatives
import LocalLaw.ApplicationRoutes
import LocalLaw.Benchmarks
import LocalLaw.Calendar
import LocalLaw.CitedRequirements
import LocalLaw.Communications
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.Discretion
import LocalLaw.Documentary
import LocalLaw.FallbackRoutes
import LocalLaw.ItemReviews
import LocalLaw.JointSteps
import LocalLaw.Limits
import LocalLaw.Mandates
import LocalLaw.NamedOffices
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.Participation
import LocalLaw.Permissions
import LocalLaw.PolicyMeasures
import LocalLaw.PolicyScope
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第一条（节选）　为了实现人口与经济、社会、资源、环境协调发展，维护公民的合法权益，促进家庭幸福、民族繁荣和社会进步，根据《中华人民共和国人口与计划生育法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4194510abf6d_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境协调发展", "维护公民的合法权益", ["促进家庭幸福、民族繁荣和社会进步"], (some "根据《中华人民共和国人口与计划生育法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4194510abf6d_1 (e : Evidence) :
    review check_4194510abf6d_1 e = .allSupported ↔ aligned check_4194510abf6d_1 e :=
  allSupported_iff check_4194510abf6d_1 e
example : tests check_4194510abf6d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第二条（节选）　本条例适用于居住在本省行政区域内的公民和户籍在本省而居住在省外的公民，以及本省行政区域内的法人和其他组织。
直接适用与事项核对
-/
def check_4194510abf6d_2 : Rule :=
  ⟨none, "居住在本省行政区域内的公民和户籍在本省而居住在省外的公民，以及本省行政区域内的法人和其他组织", .direct, "本条例", false⟩
theorem rule_4194510abf6d_2 (e : Evidence) :
    review check_4194510abf6d_2 e = expected check_4194510abf6d_2 ↔ applies check_4194510abf6d_2 e :=
  conclusion_iff check_4194510abf6d_2 e
example : tests check_4194510abf6d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第三条（节选）　开展人口与计划生育工作，应当与促进适龄婚育、优生优育、增加妇女受教育和就业机会、保障妇女生育安全和健康、促进实现男女平等、建设生育友好型社会相结合。
结合关系核对
-/
def check_4194510abf6d_3 : Rule := ⟨"开展人口与计划生育工作，", .relation, "与", "促进适龄婚育、优生优育、增加妇女受教育和就业机会、保障妇女生育安全和健康、促进实现男女平等、建设生育友好型社会", "相结合"⟩
theorem rule_4194510abf6d_3 (e : Evidence) :
    review check_4194510abf6d_3 e = .met ↔ fulfilled check_4194510abf6d_3 e :=
  met_iff check_4194510abf6d_3 e
example : tests check_4194510abf6d_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第四条（节选）　各级人民政府及其工作人员在推行计划生育工作中应当坚持依法行政，不得侵犯公民的合法权益。
同案履行及禁止核对
-/
def check_4194510abf6d_4 : Rule :=
  ⟨"各级人民政府及其工作人员在推行计划生育工作中应当", "坚持依法行政", "不得", "侵犯公民的合法权益", .mustNot⟩
theorem rule_4194510abf6d_4 (e : Evidence) :
    review check_4194510abf6d_4 e = .met ↔ complete check_4194510abf6d_4 e :=
  met_iff check_4194510abf6d_4 e
example : tests check_4194510abf6d_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第五条（节选）　县级以上人民政府应当采取综合措施，调控人口数量，
明示途径核对
-/
def check_4194510abf6d_5 : Rule := ⟨"县级以上人民政府", .means, "采取", "综合措施", "调控人口数量"⟩
theorem rule_4194510abf6d_5 (e : Evidence) :
    review check_4194510abf6d_5 e = .met ↔ fulfilled check_4194510abf6d_5 e :=
  met_iff check_4194510abf6d_5 e
example : tests check_4194510abf6d_5 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第六条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内的计划生育工作和与计划生育有关的人口工作。
直接负责事项
-/
def check_4194510abf6d_6 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内的计划生育工作和与计划生育有关的人口工作"⟩
theorem rule_4194510abf6d_6 (x : Record) :
    assess check_4194510abf6d_6 x = .missing ↔
      x.inScope check_4194510abf6d_6.office check_4194510abf6d_6.matter = .yes ∧
      allocation check_4194510abf6d_6 x = .yes ∧ x.performed check_4194510abf6d_6.office check_4194510abf6d_6.matter = .no :=
  missing_iff _ _
example : tests check_4194510abf6d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第七条（节选）　全社会都应当积极支持人口与计划生育工作。
办理程度核对
-/
def check_4194510abf6d_7 : Rule := ⟨"全社会都", .quality, "积极", "支持人口与计划生育工作"⟩
theorem rule_4194510abf6d_7 (e : Evidence) :
    review check_4194510abf6d_7 e = .met ↔ fulfilled check_4194510abf6d_7 e :=
  met_iff check_4194510abf6d_7 e
example : tests check_4194510abf6d_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第十五条（节选）　广播、电视、报刊、互联网等媒体应当积极开展人口与计划生育公益性宣传。
办理程度核对
-/
def check_4194510abf6d_15 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .quality, "积极", "开展人口与计划生育公益性宣传"⟩
theorem rule_4194510abf6d_15 (e : Evidence) :
    review check_4194510abf6d_15 e = .met ↔ fulfilled check_4194510abf6d_15 e :=
  met_iff check_4194510abf6d_15 e
example : tests check_4194510abf6d_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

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

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第八条（节选）　各级人民政府应当对在人口与计划生育工作中做出显著成绩的组织和个人给予奖励。
各级职责
-/
def check_4194510abf6d_8 : Rule := ⟨.localLevels, "各级人民政府", "对在人口与计划生育工作中做出显著成绩的组织和个人给予奖励", false⟩
theorem rule_4194510abf6d_8 (xs : List Entry) :
    review check_4194510abf6d_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4194510abf6d_8 x :=
  witness _ _
example : tests check_4194510abf6d_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第十七条（节选）　各级人民政府应当根据国民经济和社会发展状况逐步提高人口与计划生育经费投入的总体水平，保障人口与计划生育工作必要的经费。
各级职责
-/
def check_4194510abf6d_17 : Rule := ⟨.localLevels, "各级人民政府", "根据国民经济和社会发展状况逐步提高人口与计划生育经费投入的总体水平，保障人口与计划生育工作必要的经费", false⟩
theorem rule_4194510abf6d_17 (xs : List Entry) :
    review check_4194510abf6d_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4194510abf6d_17 x :=
  witness _ _
example : tests check_4194510abf6d_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第二十条（节选）　各级人民政府应当采取措施落实生育登记制度，做好与生育保险待遇的衔接，推进出生医学证明、户口登记、医疗保险、社会保障、儿童预防接种等服务事项联办。
各级职责
-/
def check_4194510abf6d_20 : Rule := ⟨.localLevels, "各级人民政府", "采取措施落实生育登记制度，做好与生育保险待遇的衔接，推进出生医学证明、户口登记、医疗保险、社会保障、儿童预防接种等服务事项联办", false⟩
theorem rule_4194510abf6d_20 (xs : List Entry) :
    review check_4194510abf6d_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4194510abf6d_20 x :=
  witness _ _
example : tests check_4194510abf6d_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第三十九条（节选）　各级人民政府应当加强妇女儿童健康服务体系建设。
各级职责
-/
def check_4194510abf6d_39 : Rule := ⟨.localLevels, "各级人民政府", "加强妇女儿童健康服务体系建设", false⟩
theorem rule_4194510abf6d_39 (xs : List Entry) :
    review check_4194510abf6d_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4194510abf6d_39 x :=
  witness _ _
example : tests check_4194510abf6d_39 .township .province .street =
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

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第九条（节选）　县级以上人民政府应当加强人口高质量发展战略研究，健全人口发展支持和服务体系，将人口发展工作纳入本级国民经济和社会发展规划，依法编制本行政区域人口发展专项规划，制定并组织落实人口与计划生育实施方案。
县级以上职责
-/
def check_4194510abf6d_9 : Rule := ⟨.countyUp, "县级以上人民政府", "加强人口高质量发展战略研究，健全人口发展支持和服务体系，将人口发展工作纳入本级国民经济和社会发展规划，依法编制本行政区域人口发展专项规划，制定并组织落实人口与计划生育实施方案", false⟩
theorem rule_4194510abf6d_9 (xs : List Entry) :
    review check_4194510abf6d_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4194510abf6d_9 x :=
  witness _ _
example : tests check_4194510abf6d_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第二十二条（节选）　县级以上人民政府应当建立完善覆盖全人群、全生命周期的人口监测体系，密切监测生育形势、人口变动趋势和健康水平，在人口出生率、性别比、死亡或者畸形等出现异常情况时采取积极的干预措施。
县级以上职责
-/
def check_4194510abf6d_22 : Rule := ⟨.countyUp, "县级以上人民政府", "建立完善覆盖全人群、全生命周期的人口监测体系，密切监测生育形势、人口变动趋势和健康水平，在人口出生率、性别比、死亡或者畸形等出现异常情况时采取积极的干预措施", false⟩
theorem rule_4194510abf6d_22 (xs : List Entry) :
    review check_4194510abf6d_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4194510abf6d_22 x :=
  witness _ _
example : tests check_4194510abf6d_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第三十条（节选）　县级以上人民政府应当采取规划、土地、住房、财政、金融、保险、人才等支持措施，推动建立普惠婴幼儿照护服务体系。
县级以上职责
-/
def check_4194510abf6d_30 : Rule := ⟨.countyUp, "县级以上人民政府", "采取规划、土地、住房、财政、金融、保险、人才等支持措施，推动建立普惠婴幼儿照护服务体系", false⟩
theorem rule_4194510abf6d_30 (xs : List Entry) :
    review check_4194510abf6d_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4194510abf6d_30 x :=
  witness _ _
example : tests check_4194510abf6d_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第三十四条（节选）　县级以上人民政府应当在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所以及配套服务设施。
县级以上职责
-/
def check_4194510abf6d_34 : Rule := ⟨.countyUp, "县级以上人民政府", "在城乡社区建设改造中，建设与常住人口规模相适应的婴幼儿活动场所以及配套服务设施", false⟩
theorem rule_4194510abf6d_34 (xs : List Entry) :
    review check_4194510abf6d_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4194510abf6d_34 x :=
  witness _ _
example : tests check_4194510abf6d_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第三十五条（节选）　县级以上人民政府应当加强在婴幼儿照护服务、入户指导等方面的支持和帮扶，增强家庭和其他照护人员的科学育儿能力。
县级以上职责
-/
def check_4194510abf6d_35 : Rule := ⟨.countyUp, "县级以上人民政府", "加强在婴幼儿照护服务、入户指导等方面的支持和帮扶，增强家庭和其他照护人员的科学育儿能力", false⟩
theorem rule_4194510abf6d_35 (xs : List Entry) :
    review check_4194510abf6d_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4194510abf6d_35 x :=
  witness _ _
example : tests check_4194510abf6d_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第三十八条（节选）　县级以上人民政府卫生健康等部门应当落实婚前保健、孕产期保健制度，构建预防、筛查、诊断、治疗、康复全程服务的出生缺陷防治体系，组织开展生殖保健技术的研究开发与应用，提高出生婴儿健康水平。
县级以上职责
-/
def check_4194510abf6d_38 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康等部门", "落实婚前保健、孕产期保健制度，构建预防、筛查、诊断、治疗、康复全程服务的出生缺陷防治体系，组织开展生殖保健技术的研究开发与应用，提高出生婴儿健康水平", false⟩
theorem rule_4194510abf6d_38 (xs : List Entry) :
    review check_4194510abf6d_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4194510abf6d_38 x :=
  witness _ _
example : tests check_4194510abf6d_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第十条（节选）　乡镇人民政府、街道办事处负责本管辖区域内的人口与计划生育工作，贯彻落实人口与计划生育实施方案。
机构身份与职责记录
-/
def check_4194510abf6d_10 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "本管辖区域内的人口与计划生育工作，贯彻落实人口与计划生育实施方案", .responsible⟩
theorem rule_4194510abf6d_10 (e : Evidence) :
    review check_4194510abf6d_10 e = finding check_4194510abf6d_10.role true ↔ e.sameCase = true ∧
    e.identity check_4194510abf6d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4194510abf6d_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4194510abf6d_10.office check_4194510abf6d_10.remit = .yes :=
  seen_iff check_4194510abf6d_10 e
example : tests check_4194510abf6d_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第十二条（节选）　机关、社会团体、企业事业单位和其他组织法定代表人或者负责人负责本单位计划生育服务管理工作。
机构身份与职责记录
-/
def check_4194510abf6d_12 : Rule :=
  ⟨"机关、社会团体、企业事业单位和其他组织法定代表人或者负责人", "本单位计划生育服务管理工作", .responsible⟩
theorem rule_4194510abf6d_12 (e : Evidence) :
    review check_4194510abf6d_12 e = finding check_4194510abf6d_12.role true ↔ e.sameCase = true ∧
    e.identity check_4194510abf6d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4194510abf6d_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4194510abf6d_12.office check_4194510abf6d_12.remit = .yes :=
  seen_iff check_4194510abf6d_12 e
example : tests check_4194510abf6d_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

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

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第十一条（节选）　村民委员会、居民委员会应当明确工作人员负责计划生育工作。
村居委员会职责
-/
def check_4194510abf6d_11 : Rule := ⟨.committees, "村民委员会、居民委员会", "明确工作人员负责计划生育工作", false⟩
theorem rule_4194510abf6d_11 (xs : List Entry) :
    review check_4194510abf6d_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4194510abf6d_11 x :=
  witness _ _
example : tests check_4194510abf6d_11 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第十三条（节选）　人口与计划生育服务管理工作应当依法向社会公开，
公示公开要求
-/
def check_4194510abf6d_13 : Rule := ⟨"人口与计划生育服务管理工作", some "依法", "向社会", none, .publish, "公开", ""⟩
theorem rule_4194510abf6d_13 (e : Evidence) :
    review check_4194510abf6d_13 e = .missing ↔ gap check_4194510abf6d_13 e :=
  gap_iff check_4194510abf6d_13 e
example : tests check_4194510abf6d_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第十四条（节选）　流动人口的计划生育工作由流动人口户籍所在地和现居住地的人民政府共同负责，以现居住地人民政府为主，户籍所在地人民政府予以配合。
指定主体共同办理的核对
-/
def check_4194510abf6d_14 : Rule :=
  ⟨"流动人口的计划生育工作由", "流动人口户籍所在地和现居住地的人民政府", "共同负责，以现居住地人民政府为主，户籍所在地人民政府予以配合", .coordination⟩
theorem rule_4194510abf6d_14 (e : Evidence) :
    completed check_4194510abf6d_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_4194510abf6d_14.scope = .yes ∧
    e.identity check_4194510abf6d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4194510abf6d_14.office check_4194510abf6d_14.task = .yes ∧
    e.recorded check_4194510abf6d_14.office check_4194510abf6d_14.task = .yes ∧ routeCheck check_4194510abf6d_14.route e = .yes :=
  completed_iff check_4194510abf6d_14 e
example : tests check_4194510abf6d_14 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第十六条（节选）　发展改革、教育、公安、民政、人力资源社会保障、住房城乡建设、卫生健康、统计、医疗保障、大数据等部门，应当对有关人口信息资源实行共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4194510abf6d_16 : Rule :=
  ⟨"发展改革、教育、公安、民政、人力资源社会保障、住房城乡建设、卫生健康、统计、医疗保障、大数据等部门，", "本分句依上下文确定的适用主体", "", "对有关人口信息资源实行共享", .duty⟩
theorem rule_4194510abf6d_16 (e : Evidence) :
    review check_4194510abf6d_16 e = outcome check_4194510abf6d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4194510abf6d_16.context = .yes ∧ e.party check_4194510abf6d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4194510abf6d_16.action = .yes ∧ qualification check_4194510abf6d_16 e = .yes :=
  review_iff check_4194510abf6d_16 e
example : tests check_4194510abf6d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第十八条（节选）　鼓励、引导科研机构、高等学校、医疗机构加强相关领域的学科和专业建设，开展科学研究和对外交流与合作。
政策表述与事项
-/
def check_4194510abf6d_18 : Rule := ⟨"", [.encourage, .guide], .none, "科研机构、高等学校、医疗机构加强相关领域的学科和专业建设，开展科学研究和对外交流与合作"⟩
theorem rule_4194510abf6d_18 (e : Evidence) (cs : List Claim) :
    review check_4194510abf6d_18 e cs = .matchesText ↔ applies check_4194510abf6d_18 e cs :=
  matches_iff check_4194510abf6d_18 e cs
example : tests check_4194510abf6d_18 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第十九条（节选）　夫妻可以自行选择生育子女的时间，
可选办理方式
-/
def check_4194510abf6d_19 : Rule := ⟨"夫妻", none, some "自行", .method, "选择", "生育子女的时间"⟩
theorem rule_4194510abf6d_19 (e : Evidence) (c : Claim) :
    review check_4194510abf6d_19 e c = .supported ↔ supported check_4194510abf6d_19 e c :=
  supported_iff check_4194510abf6d_19 e c
example : tests check_4194510abf6d_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第二十一条（节选）　育龄夫妻有权自主选择避孕节育措施，预防和减少非意愿妊娠。
适用语境与行使权利
-/
def check_4194510abf6d_21 : Rule :=
  ⟨"育龄夫妻", "育龄夫妻", "", "自主选择避孕节育措施，预防和减少非意愿妊娠", .right⟩
theorem rule_4194510abf6d_21 (e : Evidence) :
    review check_4194510abf6d_21 e = outcome check_4194510abf6d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_4194510abf6d_21.context = .yes ∧ e.party check_4194510abf6d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4194510abf6d_21.action = .yes ∧ qualification check_4194510abf6d_21 e = .yes :=
  review_iff check_4194510abf6d_21 e
example : tests check_4194510abf6d_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第二十三条（节选）　禁止歧视、虐待生育女婴的妇女和不育的妇女。
直接禁止行为
-/
def check_4194510abf6d_23 : Rule := ⟨.direct, "", "", "歧视、虐待生育女婴的妇女和不育的妇女"⟩
theorem rule_4194510abf6d_23 (e : Evidence) :
    review check_4194510abf6d_23 e = .conflict ↔ conflictFacts check_4194510abf6d_23 e :=
  conflict_iff check_4194510abf6d_23 e
example : tests check_4194510abf6d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第二十四条（节选）　本省居民涉外生育，涉及香港、澳门、台湾同胞的生育以及归国华侨和出国留学人员的生育，按照国家有关规定办理。
单类引用要求核对
-/
def check_4194510abf6d_24 : Rule :=
  ⟨"本省居民涉外生育，涉及香港、澳门、台湾同胞的生育以及归国华侨和出国留学人员的生育，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_4194510abf6d_24 (e : Evidence) :
    review check_4194510abf6d_24 e = .conforms ↔ aligned check_4194510abf6d_24 e :=
  aligned_iff check_4194510abf6d_24 e
example : tests check_4194510abf6d_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第二十五条（节选）　县级以上人民政府建立生育补贴制度，并完善配套支持措施。
工作措施与目标分列核对
-/
def check_4194510abf6d_25 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "生育补贴制度，并完善配套支持措施"⟩
theorem rule_4194510abf6d_25 (e : Evidence) (f : String → Fact) :
    ((review check_4194510abf6d_25 e).1 = .recorded ↔
      check_4194510abf6d_25.verbs ≠ [] ∧ e.scope check_4194510abf6d_25.context = .yes ∧
      e.sameSubject check_4194510abf6d_25.subject = .yes ∧
      ∀ v ∈ check_4194510abf6d_25.verbs, e.measure v check_4194510abf6d_25.subject = .yes) ∧
    review check_4194510abf6d_25 {e with outcome := f} = ((review check_4194510abf6d_25 e).1, f check_4194510abf6d_25.subject) :=
  ⟨recorded_iff check_4194510abf6d_25 e, outcome_independent check_4194510abf6d_25 e f⟩
example : tests check_4194510abf6d_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文
第二十七条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的夫妻，发给《独生子女父母光荣证》。获得《独生子女父母光荣证》或者符合国家和省计划生育家庭奖励扶助制度的夫妻，享受下列奖励、扶助：
（一）独生子女年满十八周岁前，每月领取奖励费；
（二）退休或者年满六十周岁时，领取一次性养老补贴、补助或者定期领取奖励扶助金；
（三）对实行计划生育的困难家庭，在贷款、产业发展、社会救济、公共租赁住房、划分宅基地等方面给予优先照顾。
前款规定的奖励费、养老补贴补助、奖励扶助金标准以及发放办法，由省人民政府另行制定。
年满周岁 · 「年满十八周岁」
-/
def check_4194510abf6d_27 := floorMet 18
theorem rule_4194510abf6d_27 (actual : Nat) : check_4194510abf6d_27 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_4194510abf6d_27 17, check_4194510abf6d_27 18, check_4194510abf6d_27 19) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第二十八条（节选）　对领取《独生子女父母光荣证》后又生育的，不再凭证享受各种优待。
完整前件与排除分支
-/
def check_4194510abf6d_28 : Rule :=
  ⟨"对领取《独生子女父母光荣证》后又生育的", "不再凭证享受各种优待", .exclusion⟩
theorem rule_4194510abf6d_28 (e : Evidence) :
    applyRule check_4194510abf6d_28 e = result check_4194510abf6d_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4194510abf6d_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4194510abf6d_28.response = .yes :=
  triggered_iff check_4194510abf6d_28 e
example : tests check_4194510abf6d_28 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第二十九条（节选）　获得《独生子女父母光荣证》的夫妻，独生子女残疾或者死亡，符合国家和省规定情形的，领取特别扶助金，并可以享有下列扶助：（一）住房困难的，优先获得住房保障；（二）符合经济困难老年人补贴条件的，按照标准领取补贴；（三）符合条件的优先入住公办养老机构；（四）各级人民政府规定的其他扶助待遇。
按项核对可选方式
-/
def check_4194510abf6d_29 : Rule :=
  ⟨"获得《独生子女父母光荣证》的夫妻，独生子女残疾或者死亡，符合国家和省规定情形的，领取特别扶助金，并可以享有下列扶助：", .option, ["住房困难的，优先获得住房保障", "符合经济困难老年人补贴条件的，按照标准领取补贴", "符合条件的优先入住公办养老机构", "各级人民政府规定的其他扶助待遇"]⟩
theorem rule_4194510abf6d_29 (i : Nat) (e : Evidence) :
    review check_4194510abf6d_29 i e = positive check_4194510abf6d_29.mode ↔
    e.scope check_4194510abf6d_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4194510abf6d_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4194510abf6d_29 i e
example : tests check_4194510abf6d_29 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第三十一条（节选）　设区的市、县（市）人民政府卫生健康主管部门应当会同自然资源等部门，根据本行政区域国土空间规划、婴幼儿分布以及变动情况，制定、调整托育机构规划布局，纳入公共服务设施专项规划，报本级人民政府批准实施。
明示主体的整句履行义务
-/
def check_4194510abf6d_31 : Rule :=
  ⟨"设区的市、县（市）人民政府卫生健康主管部门", "设区的市、县（市）人民政府卫生健康主管部门", "", "会同自然资源等部门，根据本行政区域国土空间规划、婴幼儿分布以及变动情况，制定、调整托育机构规划布局，纳入公共服务设施专项规划，报本级人民政府批准实施", .duty⟩
theorem rule_4194510abf6d_31 (e : Evidence) :
    review check_4194510abf6d_31 e = outcome check_4194510abf6d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_4194510abf6d_31.context = .yes ∧ e.party check_4194510abf6d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4194510abf6d_31.action = .yes ∧ qualification check_4194510abf6d_31 e = .yes :=
  review_iff check_4194510abf6d_31 e
example : tests check_4194510abf6d_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第三十二条（节选）　县级以上人民政府自然资源部门在提出居住用地规划条件时，应当明确配套托育机构同步规划设计要求，
明确事项核对
-/
def check_4194510abf6d_32 : Rule := ⟨"县级以上人民政府自然资源部门在提出居住用地规划条件时，", .specify, none, "明确", "配套托育机构同步规划设计要求", []⟩
theorem rule_4194510abf6d_32 (e : Evidence) :
    review check_4194510abf6d_32 e = .unmet ↔ deficient check_4194510abf6d_32 e :=
  gap_iff check_4194510abf6d_32 e
example : tests check_4194510abf6d_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第三十三条（节选）　托育机构应当向县（市、区）人民政府卫生健康主管部门备案。
登记备案要求
-/
def check_4194510abf6d_33 : Rule := ⟨"托育机构", none, "向县（市、区）人民政府卫生健康主管部门", none, .register, "备案", ""⟩
theorem rule_4194510abf6d_33 (e : Evidence) :
    review check_4194510abf6d_33 e = .missing ↔ gap check_4194510abf6d_33 e :=
  gap_iff check_4194510abf6d_33 e
example : tests check_4194510abf6d_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第三十六条（节选）　六十周岁以上的老年人患病住院的，其子女所在单位应当支持护理照料，
支持职责核对
-/
def check_4194510abf6d_36 : Rule := ⟨"六十周岁以上的老年人患病住院的，其子女所在单位", .assistance, "支持", "护理照料"⟩
theorem rule_4194510abf6d_36 (e : Evidence) :
    review check_4194510abf6d_36 e = .met ↔ fulfilled check_4194510abf6d_36 e :=
  met_iff check_4194510abf6d_36 e
example : tests check_4194510abf6d_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第三十七条（节选）　县级以上人民政府可以设立计划生育公益金。
主体许可行为
-/
def check_4194510abf6d_37 : Rule := ⟨.may, none, some "县级以上人民政府", "设立计划生育公益金"⟩
theorem rule_4194510abf6d_37 (x : Request) :
    basis check_4194510abf6d_37 x = .allowed ↔ established check_4194510abf6d_37 x :=
  basis_iff check_4194510abf6d_37 x
example : tests check_4194510abf6d_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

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

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第四十条（节选）　医疗卫生机构应当加强高龄、高危等孕产妇妊娠风险筛查和评估，并实行专案管理。
并列义务
-/
def check_4194510abf6d_40 : Clause := .both "医疗卫生机构" "加强高龄、高危等孕产妇妊娠风险筛查和评估" "实行专案管理"
theorem rule_4194510abf6d_40 (f : Key → Fact) :
    evaluate check_4194510abf6d_40 f = .opposed ↔ Opposed check_4194510abf6d_40 f :=
  opposed_iff _ _
example : probes check_4194510abf6d_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第四十一条（节选）　严禁利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4194510abf6d_41 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_4194510abf6d_41 (e : Evidence) :
    review check_4194510abf6d_41 e = outcome check_4194510abf6d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4194510abf6d_41.context = .yes ∧ e.party check_4194510abf6d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4194510abf6d_41.action = .yes ∧ qualification check_4194510abf6d_41 e = .yes :=
  review_iff check_4194510abf6d_41 e
example : tests check_4194510abf6d_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_4194510abf6d_42 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_4194510abf6d_42 (e : Evidence) (action : String) :
    (review check_4194510abf6d_42 e = .refer check_4194510abf6d_42.referral ↔
      ready check_4194510abf6d_42 e ∧ e.provision check_4194510abf6d_42.sources check_4194510abf6d_42.criterion = .yes) ∧
    (review check_4194510abf6d_42 e = .applyLocal action ↔ ready check_4194510abf6d_42 e ∧
      e.provision check_4194510abf6d_42.sources check_4194510abf6d_42.criterion = .no ∧
      ∃ c, check_4194510abf6d_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4194510abf6d_42 e action
example : tests check_4194510abf6d_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第四十三条（节选）　违反本条例规定，各级人民政府和卫生健康部门以及其他有关部门有下列行为之一的，责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制、落实人口发展专项规划和人口与计划生育实施方案的；（二）虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的；（三）截留、克扣、挪用、贪污人口与计划生育经费的；（四）未按照规定落实人口与计划生育奖励和社会保障措施的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为择一核对
-/
def check_4194510abf6d_43 : Rule := ⟨"违反本条例规定，各级人民政府和卫生健康部门以及其他有关部门有", "下列行为之一的，责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任",
    "未按照规定编制、落实人口发展专项规划和人口与计划生育实施方案的", "虚报、瞒报、伪造、篡改或者拒报人口与计划生育统计数据的", ["截留、克扣、挪用、贪污人口与计划生育经费的", "未按照规定落实人口与计划生育奖励和社会保障措施的", "其他滥用职权、玩忽职守、徇私舞弊的行为"], some "其他滥用职权、玩忽职守、徇私舞弊的行为"⟩
theorem rule_4194510abf6d_43 (e : Evidence) :
    review check_4194510abf6d_43 e = .triggered ↔ hit check_4194510abf6d_43 e :=
  hit_iff check_4194510abf6d_43 e
example : tests check_4194510abf6d_43 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第四十四条（节选）　违反本条例规定，用人单位未按照规定落实婚假、产假、陪产假、育儿假、护理假以及相关待遇的，职工有权要求有关部门依法处理，或者依法申请劳动人事争议仲裁，提起诉讼。
分句明示条件·完整前件与行权分支
-/
def check_4194510abf6d_44 : Rule :=
  ⟨"违反本条例规定，用人单位未按照规定落实婚假、产假、陪产假、育儿假、护理假以及相关待遇的", "职工有权要求有关部门依法处理，或者依法申请劳动人事争议仲裁，提起诉讼", .right⟩
theorem rule_4194510abf6d_44 (e : Evidence) :
    applyRule check_4194510abf6d_44 e = result check_4194510abf6d_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4194510abf6d_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4194510abf6d_44.response = .yes :=
  triggered_iff check_4194510abf6d_44 e
example : tests check_4194510abf6d_44 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第四十五条（节选）　公民、法人和其他组织认为行政机关在人口与计划生育工作中侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_4194510abf6d_45 : Rule := ⟨.may, some "公民、法人和其他组织认为行政机关在人口与计划生育工作中侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_4194510abf6d_45 (x : Request) :
    basis check_4194510abf6d_45 x = .allowed ↔ established check_4194510abf6d_45 x :=
  basis_iff check_4194510abf6d_45 x
example : tests check_4194510abf6d_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《山东省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512f976d8667b
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4194510abf6d_46 (published day : Nat) := reached published day
theorem rule_4194510abf6d_46 (published d later : Nat) (h : check_4194510abf6d_46 published d) (le : d ≤ later) :
    check_4194510abf6d_46 published later := reached_later h le
example : ¬ check_4194510abf6d_46 20240229 20240228 := by
  unfold check_4194510abf6d_46 reached
  decide
example : check_4194510abf6d_46 20240229 20240229 ∧ check_4194510abf6d_46 20240229 20240301 := by
  unfold check_4194510abf6d_46 reached
  decide

end LocalLaw.Supplement
