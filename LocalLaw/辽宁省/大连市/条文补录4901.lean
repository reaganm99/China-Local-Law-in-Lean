import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第七条（节选）　有关职能部门应当将听证意见作为审批依据。市商品流通管理部门应当在接到申请之日起一个月内举行听证会。
两项义务分句核对
-/
def check_fbce7f0e6a3a_7 : Rule :=
  ⟨⟨"有关职能部门", .must, "将听证意见作为审批依据"⟩, ⟨"市商品流通管理部门", .must, "在接到申请之日起一个月内举行听证会"⟩⟩
theorem rule_fbce7f0e6a3a_7 (e : Evidence) :
    review check_fbce7f0e6a3a_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fbce7f0e6a3a_7.first = .yes ∧ e.happened true check_fbce7f0e6a3a_7.first = desired .must) ∧
      (e.applies false check_fbce7f0e6a3a_7.second = .yes ∧ e.happened false check_fbce7f0e6a3a_7.second = desired .must) :=
  both_iff check_fbce7f0e6a3a_7 e
example : tests check_fbce7f0e6a3a_7 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第四条（节选）　生产经营单位必须遵守安全生产的法律、法规和国家标准或者行业标准，加强安全生产管理，建立健全全员安全生产责任制和安全生产规章制度，加大对安全生产资金、物资、技术、人员的投入保障力度，改善安全生产条件，加强安全生产标准化、信息化建设，构建安全风险分级管控和隐患排查治理双重预防机制，健全风险防范化解机制，提高安全生产水平，确保安全生产。平台经济等新兴行业、领域的生产经营单位应当根据本行业、领域的特点，建立健全并落实全员安全生产责任制，加强从业人员安全生产教育和培训，履行法律、法规和国家标准或者行业标准规定的有关安全生产义务。
两项义务分句核对
-/
def check_a35407d43299_4 : Rule :=
  ⟨⟨"生产经营单位", .must, "遵守安全生产的法律、法规和国家标准或者行业标准，加强安全生产管理，建立健全全员安全生产责任制和安全生产规章制度，加大对安全生产资金、物资、技术、人员的投入保障力度，改善安全生产条件，加强安全生产标准化、信息化建设，构建安全风险分级管控和隐患排查治理双重预防机制，健全风险防范化解机制，提高安全生产水平，确保安全生产"⟩, ⟨"平台经济等新兴行业、领域的生产经营单位", .must, "根据本行业、领域的特点，建立健全并落实全员安全生产责任制，加强从业人员安全生产教育和培训，履行法律、法规和国家标准或者行业标准规定的有关安全生产义务"⟩⟩
theorem rule_a35407d43299_4 (e : Evidence) :
    review check_a35407d43299_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a35407d43299_4.first = .yes ∧ e.happened true check_a35407d43299_4.first = desired .must) ∧
      (e.applies false check_a35407d43299_4.second = .yes ∧ e.happened false check_a35407d43299_4.second = desired .must) :=
  both_iff check_a35407d43299_4 e
example : tests check_a35407d43299_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第三十条（节选）　市、区（市）县人民政府及其有关部门应当加强政府采购、政府和社会资本合作、招商引资等领域的政务诚信建设，严格履行依法作出的政策承诺和订立的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行、不完全履行或者迟延履行。
先义务后禁止分句核对
-/
def check_7ac28435bc4a_30 : Rule :=
  ⟨⟨"市、区（市）县人民政府及其有关部门", .must, "加强政府采购、政府和社会资本合作、招商引资等领域的政务诚信建设，严格履行依法作出的政策承诺和订立的合同"⟩, ⟨"市、区（市）县人民政府及其有关部门", .mustNot, "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行、不完全履行或者迟延履行"⟩⟩
theorem rule_7ac28435bc4a_30 (e : Evidence) :
    review check_7ac28435bc4a_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7ac28435bc4a_30.first = .yes ∧ e.happened true check_7ac28435bc4a_30.first = desired .must) ∧
      (e.applies false check_7ac28435bc4a_30.second = .yes ∧ e.happened false check_7ac28435bc4a_30.second = desired .mustNot) :=
  both_iff check_7ac28435bc4a_30 e
example : tests check_7ac28435bc4a_30 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第二十六条（节选）　轨道交通建设、运营单位应当按照国家有关标准和规定，在车站周边、车站出入口以及车站内醒目位置设置轨道交通导向标识、安全标识等运营服务标志。轨道交通运营单位应当做好运营服务标志的日常维护工作。
两项义务分句核对
-/
def check_146540e08c10_26 : Rule :=
  ⟨⟨"轨道交通建设、运营单位", .must, "按照国家有关标准和规定，在车站周边、车站出入口以及车站内醒目位置设置轨道交通导向标识、安全标识等运营服务标志"⟩, ⟨"轨道交通运营单位", .must, "做好运营服务标志的日常维护工作"⟩⟩
theorem rule_146540e08c10_26 (e : Evidence) :
    review check_146540e08c10_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_146540e08c10_26.first = .yes ∧ e.happened true check_146540e08c10_26.first = desired .must) ∧
      (e.applies false check_146540e08c10_26.second = .yes ∧ e.happened false check_146540e08c10_26.second = desired .must) :=
  both_iff check_146540e08c10_26 e
example : tests check_146540e08c10_26 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
