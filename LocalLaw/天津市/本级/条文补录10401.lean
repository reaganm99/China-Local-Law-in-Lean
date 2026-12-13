import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第七条（节选）　自贸试验区建立权责明确、管理高效、信息公开、运转协调的行政管理体制。
工作措施与目标分列核对
-/
def check_fa197034e485_7 : Rule :=
  ⟨"自贸试验区", ["建立"], "权责明确、管理高效、信息公开、运转协调的行政管理体制"⟩
theorem rule_fa197034e485_7 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_7 e).1 = .recorded ↔
      check_fa197034e485_7.verbs ≠ [] ∧ e.scope check_fa197034e485_7.context = .yes ∧
      e.sameSubject check_fa197034e485_7.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_7.verbs, e.measure v check_fa197034e485_7.subject = .yes) ∧
    review check_fa197034e485_7 {e with outcome := f} = ((review check_fa197034e485_7 e).1, f check_fa197034e485_7.subject) :=
  ⟨recorded_iff check_fa197034e485_7 e, outcome_independent check_fa197034e485_7 e f⟩
example : tests check_fa197034e485_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第二十六条（节选）　自贸试验区支持国家新一代人工智能创新发展试验区建设，推动建设人工智能产业研发、制造、检测、应用中心，探索设立人工智能产业领域社会组织，开展人工智能重大问题研究、标准研制、试点示范、产业推进和国际合作。
工作措施与目标分列核对
-/
def check_fa197034e485_26 : Rule :=
  ⟨"自贸试验区", ["支持"], "国家新一代人工智能创新发展试验区建设，推动建设人工智能产业研发、制造、检测、应用中心，探索设立人工智能产业领域社会组织，开展人工智能重大问题研究、标准研制、试点示范、产业推进和国际合作"⟩
theorem rule_fa197034e485_26 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_26 e).1 = .recorded ↔
      check_fa197034e485_26.verbs ≠ [] ∧ e.scope check_fa197034e485_26.context = .yes ∧
      e.sameSubject check_fa197034e485_26.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_26.verbs, e.measure v check_fa197034e485_26.subject = .yes) ∧
    review check_fa197034e485_26 {e with outcome := f} = ((review check_fa197034e485_26 e).1, f check_fa197034e485_26.subject) :=
  ⟨recorded_iff check_fa197034e485_26 e, outcome_independent check_fa197034e485_26 e f⟩
example : tests check_fa197034e485_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第三十三条（节选）　自贸试验区支持建设亚太经济合作组织绿色供应链合作网络天津示范中心，探索建立绿色供应链管理体系，实施绿色产品清单制度，鼓励开展绿色贸易。
工作措施与目标分列核对
-/
def check_fa197034e485_33 : Rule :=
  ⟨"自贸试验区", ["支持"], "建设亚太经济合作组织绿色供应链合作网络天津示范中心，探索建立绿色供应链管理体系，实施绿色产品清单制度，鼓励开展绿色贸易"⟩
theorem rule_fa197034e485_33 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_33 e).1 = .recorded ↔
      check_fa197034e485_33.verbs ≠ [] ∧ e.scope check_fa197034e485_33.context = .yes ∧
      e.sameSubject check_fa197034e485_33.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_33.verbs, e.measure v check_fa197034e485_33.subject = .yes) ∧
    review check_fa197034e485_33 {e with outcome := f} = ((review check_fa197034e485_33 e).1, f check_fa197034e485_33.subject) :=
  ⟨recorded_iff check_fa197034e485_33 e, outcome_independent check_fa197034e485_33 e f⟩
example : tests check_fa197034e485_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第三十五条（节选）　自贸试验区支持发展网络货运等平台经济新业态，鼓励平台企业依法合规开展模式创新，探索建立适应平台经济发展的监管模式，构建与平台经济创新发展相适应的制度环境。
工作措施与目标分列核对
-/
def check_fa197034e485_35 : Rule :=
  ⟨"自贸试验区", ["支持"], "发展网络货运等平台经济新业态，鼓励平台企业依法合规开展模式创新，探索建立适应平台经济发展的监管模式，构建与平台经济创新发展相适应的制度环境"⟩
theorem rule_fa197034e485_35 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_35 e).1 = .recorded ↔
      check_fa197034e485_35.verbs ≠ [] ∧ e.scope check_fa197034e485_35.context = .yes ∧
      e.sameSubject check_fa197034e485_35.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_35.verbs, e.measure v check_fa197034e485_35.subject = .yes) ∧
    review check_fa197034e485_35 {e with outcome := f} = ((review check_fa197034e485_35 e).1, f check_fa197034e485_35.subject) :=
  ⟨recorded_iff check_fa197034e485_35 e, outcome_independent check_fa197034e485_35 e f⟩
example : tests check_fa197034e485_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第三十六条（节选）　自贸试验区支持国家数字服务出口基地建设，打造数字服务贸易创新平台，培育发展数据经纪、数据运营、数据质量评估等新业态，推进数字贸易创新发展。
工作措施与目标分列核对
-/
def check_fa197034e485_36 : Rule :=
  ⟨"自贸试验区", ["支持"], "国家数字服务出口基地建设，打造数字服务贸易创新平台，培育发展数据经纪、数据运营、数据质量评估等新业态，推进数字贸易创新发展"⟩
theorem rule_fa197034e485_36 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_36 e).1 = .recorded ↔
      check_fa197034e485_36.verbs ≠ [] ∧ e.scope check_fa197034e485_36.context = .yes ∧
      e.sameSubject check_fa197034e485_36.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_36.verbs, e.measure v check_fa197034e485_36.subject = .yes) ∧
    review check_fa197034e485_36 {e with outcome := f} = ((review check_fa197034e485_36 e).1, f check_fa197034e485_36.subject) :=
  ⟨recorded_iff check_fa197034e485_36 e, outcome_independent check_fa197034e485_36 e f⟩
example : tests check_fa197034e485_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第四十三条（节选）　自贸试验区支持商业保理行业创新集聚发展，鼓励区内符合资质要求的商业保理企业开展离岸、跨境、跨省市国际保理业务。
工作措施与目标分列核对
-/
def check_fa197034e485_43 : Rule :=
  ⟨"自贸试验区", ["支持"], "商业保理行业创新集聚发展，鼓励区内符合资质要求的商业保理企业开展离岸、跨境、跨省市国际保理业务"⟩
theorem rule_fa197034e485_43 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_43 e).1 = .recorded ↔
      check_fa197034e485_43.verbs ≠ [] ∧ e.scope check_fa197034e485_43.context = .yes ∧
      e.sameSubject check_fa197034e485_43.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_43.verbs, e.measure v check_fa197034e485_43.subject = .yes) ∧
    review check_fa197034e485_43 {e with outcome := f} = ((review check_fa197034e485_43 e).1, f check_fa197034e485_43.subject) :=
  ⟨recorded_iff check_fa197034e485_43 e, outcome_independent check_fa197034e485_43 e f⟩
example : tests check_fa197034e485_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第四十四条（节选）　自贸试验区支持供应链金融创新发展，鼓励银行等金融机构为产业链提供结算、融资和财务管理等系统化的综合解决方案，提高金融服务的整体性和协同性。
工作措施与目标分列核对
-/
def check_fa197034e485_44 : Rule :=
  ⟨"自贸试验区", ["支持"], "供应链金融创新发展，鼓励银行等金融机构为产业链提供结算、融资和财务管理等系统化的综合解决方案，提高金融服务的整体性和协同性"⟩
theorem rule_fa197034e485_44 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_44 e).1 = .recorded ↔
      check_fa197034e485_44.verbs ≠ [] ∧ e.scope check_fa197034e485_44.context = .yes ∧
      e.sameSubject check_fa197034e485_44.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_44.verbs, e.measure v check_fa197034e485_44.subject = .yes) ∧
    review check_fa197034e485_44 {e with outcome := f} = ((review check_fa197034e485_44 e).1, f check_fa197034e485_44.subject) :=
  ⟨recorded_iff check_fa197034e485_44 e, outcome_independent check_fa197034e485_44 e f⟩
example : tests check_fa197034e485_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第四十六条（节选）　自贸试验区落实中小微企业贷款风险补偿金机制，鼓励银行等金融机构向中小微企业提供贷款等支持。
工作措施与目标分列核对
-/
def check_fa197034e485_46 : Rule :=
  ⟨"自贸试验区", ["落实"], "中小微企业贷款风险补偿金机制，鼓励银行等金融机构向中小微企业提供贷款等支持"⟩
theorem rule_fa197034e485_46 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_46 e).1 = .recorded ↔
      check_fa197034e485_46.verbs ≠ [] ∧ e.scope check_fa197034e485_46.context = .yes ∧
      e.sameSubject check_fa197034e485_46.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_46.verbs, e.measure v check_fa197034e485_46.subject = .yes) ∧
    review check_fa197034e485_46 {e with outcome := f} = ((review check_fa197034e485_46 e).1, f check_fa197034e485_46.subject) :=
  ⟨recorded_iff check_fa197034e485_46 e, outcome_independent check_fa197034e485_46 e f⟩
example : tests check_fa197034e485_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第五十九条（节选）　自贸试验区加强知识产权保护工作，健全与国际接轨的知识产权管理体制机制和保护制度，优化知识产权行政保护与司法保护的衔接机制，搭建便利化的知识产权公共服务平台，完善知识产权服务体系。
工作措施与目标分列核对
-/
def check_fa197034e485_59 : Rule :=
  ⟨"自贸试验区", ["加强"], "知识产权保护工作，健全与国际接轨的知识产权管理体制机制和保护制度，优化知识产权行政保护与司法保护的衔接机制，搭建便利化的知识产权公共服务平台，完善知识产权服务体系"⟩
theorem rule_fa197034e485_59 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_59 e).1 = .recorded ↔
      check_fa197034e485_59.verbs ≠ [] ∧ e.scope check_fa197034e485_59.context = .yes ∧
      e.sameSubject check_fa197034e485_59.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_59.verbs, e.measure v check_fa197034e485_59.subject = .yes) ∧
    review check_fa197034e485_59 {e with outcome := f} = ((review check_fa197034e485_59 e).1, f check_fa197034e485_59.subject) :=
  ⟨recorded_iff check_fa197034e485_59 e, outcome_independent check_fa197034e485_59 e f⟩
example : tests check_fa197034e485_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第六十条（节选）　自贸试验区依法加强环境保护，鼓励区内企业实行国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放。
工作措施与目标分列核对
-/
def check_fa197034e485_60 : Rule :=
  ⟨"自贸试验区依法", ["加强"], "环境保护，鼓励区内企业实行国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放"⟩
theorem rule_fa197034e485_60 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_60 e).1 = .recorded ↔
      check_fa197034e485_60.verbs ≠ [] ∧ e.scope check_fa197034e485_60.context = .yes ∧
      e.sameSubject check_fa197034e485_60.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_60.verbs, e.measure v check_fa197034e485_60.subject = .yes) ∧
    review check_fa197034e485_60 {e with outcome := f} = ((review check_fa197034e485_60 e).1, f check_fa197034e485_60.subject) :=
  ⟨recorded_iff check_fa197034e485_60 e, outcome_independent check_fa197034e485_60 e f⟩
example : tests check_fa197034e485_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第六十一条（节选）　自贸试验区实行信用分级分类管理，依法实施守信激励和失信惩戒，建立健全信用承诺制度，构建以信用为基础的新型监督管理机制。
工作措施与目标分列核对
-/
def check_fa197034e485_61 : Rule :=
  ⟨"自贸试验区", ["实行"], "信用分级分类管理，依法实施守信激励和失信惩戒，建立健全信用承诺制度，构建以信用为基础的新型监督管理机制"⟩
theorem rule_fa197034e485_61 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_61 e).1 = .recorded ↔
      check_fa197034e485_61.verbs ≠ [] ∧ e.scope check_fa197034e485_61.context = .yes ∧
      e.sameSubject check_fa197034e485_61.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_61.verbs, e.measure v check_fa197034e485_61.subject = .yes) ∧
    review check_fa197034e485_61 {e with outcome := f} = ((review check_fa197034e485_61 e).1, f check_fa197034e485_61.subject) :=
  ⟨recorded_iff check_fa197034e485_61 e, outcome_independent check_fa197034e485_61 e f⟩
example : tests check_fa197034e485_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第十八条（节选）　鼓励企业、高等学校、研究开发机构等在示范区设立创新创业孵化服务机构，建设专业技术平台和公共服务平台，为创新创业主体提供技术资源支持、信息资源整合以及融资对接等创新创业服务。
工作措施与目标分列核对
-/
def check_3a3560ea55e1_18 : Rule :=
  ⟨"", ["鼓励"], "企业、高等学校、研究开发机构等在示范区设立创新创业孵化服务机构，建设专业技术平台和公共服务平台，为创新创业主体提供技术资源支持、信息资源整合以及融资对接等创新创业服务"⟩
theorem rule_3a3560ea55e1_18 (e : Evidence) (f : String → Fact) :
    ((review check_3a3560ea55e1_18 e).1 = .recorded ↔
      check_3a3560ea55e1_18.verbs ≠ [] ∧ e.scope check_3a3560ea55e1_18.context = .yes ∧
      e.sameSubject check_3a3560ea55e1_18.subject = .yes ∧
      ∀ v ∈ check_3a3560ea55e1_18.verbs, e.measure v check_3a3560ea55e1_18.subject = .yes) ∧
    review check_3a3560ea55e1_18 {e with outcome := f} = ((review check_3a3560ea55e1_18 e).1, f check_3a3560ea55e1_18.subject) :=
  ⟨recorded_iff check_3a3560ea55e1_18 e, outcome_independent check_3a3560ea55e1_18 e f⟩
example : tests check_3a3560ea55e1_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第二十七条（节选）　鼓励企业开展股份制改造和挂牌上市，支持企业开展股份转让、融资、并购等，利用多层次资本市场加快发展。
工作措施与目标分列核对
-/
def check_3a3560ea55e1_27 : Rule :=
  ⟨"", ["鼓励"], "企业开展股份制改造和挂牌上市，支持企业开展股份转让、融资、并购等，利用多层次资本市场加快发展"⟩
theorem rule_3a3560ea55e1_27 (e : Evidence) (f : String → Fact) :
    ((review check_3a3560ea55e1_27 e).1 = .recorded ↔
      check_3a3560ea55e1_27.verbs ≠ [] ∧ e.scope check_3a3560ea55e1_27.context = .yes ∧
      e.sameSubject check_3a3560ea55e1_27.subject = .yes ∧
      ∀ v ∈ check_3a3560ea55e1_27.verbs, e.measure v check_3a3560ea55e1_27.subject = .yes) ∧
    review check_3a3560ea55e1_27 {e with outcome := f} = ((review check_3a3560ea55e1_27 e).1, f check_3a3560ea55e1_27.subject) :=
  ⟨recorded_iff check_3a3560ea55e1_27 e, outcome_independent check_3a3560ea55e1_27 e f⟩
example : tests check_3a3560ea55e1_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第六条（节选）　市规划和自然资源行政主管部门建立全市统一的不动产登记簿和不动产登记信息系统，制定统一的不动产登记规范。
工作措施与目标分列核对
-/
def check_33d26e8efb13_6 : Rule :=
  ⟨"市规划和自然资源行政主管部门", ["建立"], "全市统一的不动产登记簿和不动产登记信息系统，制定统一的不动产登记规范"⟩
theorem rule_33d26e8efb13_6 (e : Evidence) (f : String → Fact) :
    ((review check_33d26e8efb13_6 e).1 = .recorded ↔
      check_33d26e8efb13_6.verbs ≠ [] ∧ e.scope check_33d26e8efb13_6.context = .yes ∧
      e.sameSubject check_33d26e8efb13_6.subject = .yes ∧
      ∀ v ∈ check_33d26e8efb13_6.verbs, e.measure v check_33d26e8efb13_6.subject = .yes) ∧
    review check_33d26e8efb13_6 {e with outcome := f} = ((review check_33d26e8efb13_6 e).1, f check_33d26e8efb13_6.subject) :=
  ⟨recorded_iff check_33d26e8efb13_6 e, outcome_independent check_33d26e8efb13_6 e f⟩
example : tests check_33d26e8efb13_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第十五条（节选）　本市优化人工智能相关产业的专利布局，推动智能芯片、类脑智能计算、生成式大模型、脑机交互、虚拟现实、具身智能等领域的专利培育，促进人工智能相关技术的专利申请。
工作措施与目标分列核对
-/
def check_2e1a026705c4_15 : Rule :=
  ⟨"本市", ["优化"], "人工智能相关产业的专利布局，推动智能芯片、类脑智能计算、生成式大模型、脑机交互、虚拟现实、具身智能等领域的专利培育，促进人工智能相关技术的专利申请"⟩
theorem rule_2e1a026705c4_15 (e : Evidence) (f : String → Fact) :
    ((review check_2e1a026705c4_15 e).1 = .recorded ↔
      check_2e1a026705c4_15.verbs ≠ [] ∧ e.scope check_2e1a026705c4_15.context = .yes ∧
      e.sameSubject check_2e1a026705c4_15.subject = .yes ∧
      ∀ v ∈ check_2e1a026705c4_15.verbs, e.measure v check_2e1a026705c4_15.subject = .yes) ∧
    review check_2e1a026705c4_15 {e with outcome := f} = ((review check_2e1a026705c4_15 e).1, f check_2e1a026705c4_15.subject) :=
  ⟨recorded_iff check_2e1a026705c4_15 e, outcome_independent check_2e1a026705c4_15 e f⟩
example : tests check_2e1a026705c4_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第二十条（节选）　本市建立专利公开实施清单制度。
工作措施与目标分列核对
-/
def check_2e1a026705c4_20 : Rule :=
  ⟨"本市", ["建立"], "专利公开实施清单制度"⟩
theorem rule_2e1a026705c4_20 (e : Evidence) (f : String → Fact) :
    ((review check_2e1a026705c4_20 e).1 = .recorded ↔
      check_2e1a026705c4_20.verbs ≠ [] ∧ e.scope check_2e1a026705c4_20.context = .yes ∧
      e.sameSubject check_2e1a026705c4_20.subject = .yes ∧
      ∀ v ∈ check_2e1a026705c4_20.verbs, e.measure v check_2e1a026705c4_20.subject = .yes) ∧
    review check_2e1a026705c4_20 {e with outcome := f} = ((review check_2e1a026705c4_20 e).1, f check_2e1a026705c4_20.subject) :=
  ⟨recorded_iff check_2e1a026705c4_20 e, outcome_independent check_2e1a026705c4_20 e f⟩
example : tests check_2e1a026705c4_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第七条（节选）　鼓励和加强绿化植树的科学研究，总结推广先进经验和先进技术，提高植树质量和管理水平。
两项措施逐项核对
-/
def check_89eb8488d368_7 : Rule :=
  ⟨"", ["鼓励", "加强"], "绿化植树的科学研究，总结推广先进经验和先进技术，提高植树质量和管理水平"⟩
theorem rule_89eb8488d368_7 (e : Evidence) (f : String → Fact) :
    ((review check_89eb8488d368_7 e).1 = .recorded ↔
      check_89eb8488d368_7.verbs ≠ [] ∧ e.scope check_89eb8488d368_7.context = .yes ∧
      e.sameSubject check_89eb8488d368_7.subject = .yes ∧
      ∀ v ∈ check_89eb8488d368_7.verbs, e.measure v check_89eb8488d368_7.subject = .yes) ∧
    review check_89eb8488d368_7 {e with outcome := f} = ((review check_89eb8488d368_7 e).1, f check_89eb8488d368_7.subject) :=
  ⟨recorded_iff check_89eb8488d368_7 e, outcome_independent check_89eb8488d368_7 e f⟩
example : tests check_89eb8488d368_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第八条（节选）　本市加快构建现代都市型农业产业体系、生产体系、经营体系，坚持科技兴农、质量兴农、绿色兴农、品牌强农，推进农业供给侧结构性改革，提高农业综合效益和竞争力。
工作措施与目标分列核对
-/
def check_a8975c7c9aa4_8 : Rule :=
  ⟨"本市", ["加快"], "构建现代都市型农业产业体系、生产体系、经营体系，坚持科技兴农、质量兴农、绿色兴农、品牌强农，推进农业供给侧结构性改革，提高农业综合效益和竞争力"⟩
theorem rule_a8975c7c9aa4_8 (e : Evidence) (f : String → Fact) :
    ((review check_a8975c7c9aa4_8 e).1 = .recorded ↔
      check_a8975c7c9aa4_8.verbs ≠ [] ∧ e.scope check_a8975c7c9aa4_8.context = .yes ∧
      e.sameSubject check_a8975c7c9aa4_8.subject = .yes ∧
      ∀ v ∈ check_a8975c7c9aa4_8.verbs, e.measure v check_a8975c7c9aa4_8.subject = .yes) ∧
    review check_a8975c7c9aa4_8 {e with outcome := f} = ((review check_a8975c7c9aa4_8 e).1, f check_a8975c7c9aa4_8.subject) :=
  ⟨recorded_iff check_a8975c7c9aa4_8 e, outcome_independent check_a8975c7c9aa4_8 e f⟩
example : tests check_a8975c7c9aa4_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第五十八条（节选）　支持符合条件的涉农企业上市挂牌融资，鼓励符合条件的涉农企业通过发行债券融资，拓宽直接融资渠道。
工作措施与目标分列核对
-/
def check_a8975c7c9aa4_58 : Rule :=
  ⟨"", ["支持"], "符合条件的涉农企业上市挂牌融资，鼓励符合条件的涉农企业通过发行债券融资，拓宽直接融资渠道"⟩
theorem rule_a8975c7c9aa4_58 (e : Evidence) (f : String → Fact) :
    ((review check_a8975c7c9aa4_58 e).1 = .recorded ↔
      check_a8975c7c9aa4_58.verbs ≠ [] ∧ e.scope check_a8975c7c9aa4_58.context = .yes ∧
      e.sameSubject check_a8975c7c9aa4_58.subject = .yes ∧
      ∀ v ∈ check_a8975c7c9aa4_58.verbs, e.measure v check_a8975c7c9aa4_58.subject = .yes) ∧
    review check_a8975c7c9aa4_58 {e with outcome := f} = ((review check_a8975c7c9aa4_58 e).1, f check_a8975c7c9aa4_58.subject) :=
  ⟨recorded_iff check_a8975c7c9aa4_58 e, outcome_independent check_a8975c7c9aa4_58 e f⟩
example : tests check_a8975c7c9aa4_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第十七条（节选）　本市采取财政、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担。
工作措施与目标分列核对
-/
def check_a0fc0b3c2f55_17 : Rule :=
  ⟨"本市", ["采取"], "财政、保险、教育、住房、就业等支持措施，减轻家庭生育、养育、教育负担"⟩
theorem rule_a0fc0b3c2f55_17 (e : Evidence) (f : String → Fact) :
    ((review check_a0fc0b3c2f55_17 e).1 = .recorded ↔
      check_a0fc0b3c2f55_17.verbs ≠ [] ∧ e.scope check_a0fc0b3c2f55_17.context = .yes ∧
      e.sameSubject check_a0fc0b3c2f55_17.subject = .yes ∧
      ∀ v ∈ check_a0fc0b3c2f55_17.verbs, e.measure v check_a0fc0b3c2f55_17.subject = .yes) ∧
    review check_a0fc0b3c2f55_17 {e with outcome := f} = ((review check_a0fc0b3c2f55_17 e).1, f check_a0fc0b3c2f55_17.subject) :=
  ⟨recorded_iff check_a0fc0b3c2f55_17 e, outcome_independent check_a0fc0b3c2f55_17 e f⟩
example : tests check_a0fc0b3c2f55_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第十条（节选）　本市加强对优秀人才和先进典型的宣传，营造尊重劳动、尊重知识、尊重人才、尊重创造的氛围。
工作措施与目标分列核对
-/
def check_78f151ec4977_10 : Rule :=
  ⟨"本市", ["加强"], "对优秀人才和先进典型的宣传，营造尊重劳动、尊重知识、尊重人才、尊重创造的氛围"⟩
theorem rule_78f151ec4977_10 (e : Evidence) (f : String → Fact) :
    ((review check_78f151ec4977_10 e).1 = .recorded ↔
      check_78f151ec4977_10.verbs ≠ [] ∧ e.scope check_78f151ec4977_10.context = .yes ∧
      e.sameSubject check_78f151ec4977_10.subject = .yes ∧
      ∀ v ∈ check_78f151ec4977_10.verbs, e.measure v check_78f151ec4977_10.subject = .yes) ∧
    review check_78f151ec4977_10 {e with outcome := f} = ((review check_78f151ec4977_10 e).1, f check_78f151ec4977_10.subject) :=
  ⟨recorded_iff check_78f151ec4977_10 e, outcome_independent check_78f151ec4977_10 e f⟩
example : tests check_78f151ec4977_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第十九条（节选）　本市积极推进卓越工程科技人才队伍建设。
工作措施与目标分列核对
-/
def check_78f151ec4977_19 : Rule :=
  ⟨"本市积极", ["推进"], "卓越工程科技人才队伍建设"⟩
theorem rule_78f151ec4977_19 (e : Evidence) (f : String → Fact) :
    ((review check_78f151ec4977_19 e).1 = .recorded ↔
      check_78f151ec4977_19.verbs ≠ [] ∧ e.scope check_78f151ec4977_19.context = .yes ∧
      e.sameSubject check_78f151ec4977_19.subject = .yes ∧
      ∀ v ∈ check_78f151ec4977_19.verbs, e.measure v check_78f151ec4977_19.subject = .yes) ∧
    review check_78f151ec4977_19 {e with outcome := f} = ((review check_78f151ec4977_19 e).1, f check_78f151ec4977_19.subject) :=
  ⟨recorded_iff check_78f151ec4977_19 e, outcome_independent check_78f151ec4977_19 e f⟩
example : tests check_78f151ec4977_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第五十四条（节选）　乡、民族乡、镇的人民代表大会和区人大常委会在街道设立的工作机构开展备案审查工作，参照适用本条例的有关规定。
工作措施与目标分列核对
-/
def check_0c36f6d1d318_54 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会和区人大常委会在街道设立的工作机构", ["开展"], "备案审查工作，参照适用本条例的有关规定"⟩
theorem rule_0c36f6d1d318_54 (e : Evidence) (f : String → Fact) :
    ((review check_0c36f6d1d318_54 e).1 = .recorded ↔
      check_0c36f6d1d318_54.verbs ≠ [] ∧ e.scope check_0c36f6d1d318_54.context = .yes ∧
      e.sameSubject check_0c36f6d1d318_54.subject = .yes ∧
      ∀ v ∈ check_0c36f6d1d318_54.verbs, e.measure v check_0c36f6d1d318_54.subject = .yes) ∧
    review check_0c36f6d1d318_54 {e with outcome := f} = ((review check_0c36f6d1d318_54 e).1, f check_0c36f6d1d318_54.subject) :=
  ⟨recorded_iff check_0c36f6d1d318_54 e, outcome_independent check_0c36f6d1d318_54 e f⟩
example : tests check_0c36f6d1d318_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第五条（节选）　本市建立讨论、决定重大事项协调机制。
工作措施与目标分列核对
-/
def check_d4c2df3fc5cd_5 : Rule :=
  ⟨"本市", ["建立"], "讨论、决定重大事项协调机制"⟩
theorem rule_d4c2df3fc5cd_5 (e : Evidence) (f : String → Fact) :
    ((review check_d4c2df3fc5cd_5 e).1 = .recorded ↔
      check_d4c2df3fc5cd_5.verbs ≠ [] ∧ e.scope check_d4c2df3fc5cd_5.context = .yes ∧
      e.sameSubject check_d4c2df3fc5cd_5.subject = .yes ∧
      ∀ v ∈ check_d4c2df3fc5cd_5.verbs, e.measure v check_d4c2df3fc5cd_5.subject = .yes) ∧
    review check_d4c2df3fc5cd_5 {e with outcome := f} = ((review check_d4c2df3fc5cd_5 e).1, f check_d4c2df3fc5cd_5.subject) :=
  ⟨recorded_iff check_d4c2df3fc5cd_5 e, outcome_independent check_d4c2df3fc5cd_5 e f⟩
example : tests check_d4c2df3fc5cd_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第五条（节选）　市人民代表大会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_afc2181346ad_5 : Rule :=
  ⟨"市人民代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_afc2181346ad_5 (e : Evidence) (f : String → Fact) :
    ((review check_afc2181346ad_5 e).1 = .recorded ↔
      check_afc2181346ad_5.verbs ≠ [] ∧ e.scope check_afc2181346ad_5.context = .yes ∧
      e.sameSubject check_afc2181346ad_5.subject = .yes ∧
      ∀ v ∈ check_afc2181346ad_5.verbs, e.measure v check_afc2181346ad_5.subject = .yes) ∧
    review check_afc2181346ad_5 {e with outcome := f} = ((review check_afc2181346ad_5 e).1, f check_afc2181346ad_5.subject) :=
  ⟨recorded_iff check_afc2181346ad_5 e, outcome_independent check_afc2181346ad_5 e f⟩
example : tests check_afc2181346ad_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第十五条（节选）　市人民政府建立政务一网通平台，实行跨区域、跨部门政务数据共享，利用互联网端、移动终端、自助终端等智能化办事渠道，推动实现政务服务事项全程网上办理，并与政务服务中心窗口办理融合互通。
工作措施与目标分列核对
-/
def check_f1fa9058ea0b_15 : Rule :=
  ⟨"市人民政府", ["建立"], "政务一网通平台，实行跨区域、跨部门政务数据共享，利用互联网端、移动终端、自助终端等智能化办事渠道，推动实现政务服务事项全程网上办理，并与政务服务中心窗口办理融合互通"⟩
theorem rule_f1fa9058ea0b_15 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_15 e).1 = .recorded ↔
      check_f1fa9058ea0b_15.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_15.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_15.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_15.verbs, e.measure v check_f1fa9058ea0b_15.subject = .yes) ∧
    review check_f1fa9058ea0b_15 {e with outcome := f} = ((review check_f1fa9058ea0b_15 e).1, f check_f1fa9058ea0b_15.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_15 e, outcome_independent check_f1fa9058ea0b_15 e f⟩
example : tests check_f1fa9058ea0b_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第三十四条（节选）　本市加强海港空港对内对外开放，推进铁路物流基地、港口物流枢纽、航空转运中心、快递物流园区等物流中心建设。
工作措施与目标分列核对
-/
def check_f1fa9058ea0b_34 : Rule :=
  ⟨"本市", ["加强"], "海港空港对内对外开放，推进铁路物流基地、港口物流枢纽、航空转运中心、快递物流园区等物流中心建设"⟩
theorem rule_f1fa9058ea0b_34 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_34 e).1 = .recorded ↔
      check_f1fa9058ea0b_34.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_34.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_34.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_34.verbs, e.measure v check_f1fa9058ea0b_34.subject = .yes) ∧
    review check_f1fa9058ea0b_34 {e with outcome := f} = ((review check_f1fa9058ea0b_34 e).1, f check_f1fa9058ea0b_34.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_34 e, outcome_independent check_f1fa9058ea0b_34 e f⟩
example : tests check_f1fa9058ea0b_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第五十三条（节选）　本市促进文化繁荣发展，丰富文化产品和服务，推动文化资源整合共享，提高文化开放与包容度，营造尊重和鼓励创新、亲商安商富商的文化氛围。
工作措施与目标分列核对
-/
def check_f1fa9058ea0b_53 : Rule :=
  ⟨"本市", ["促进"], "文化繁荣发展，丰富文化产品和服务，推动文化资源整合共享，提高文化开放与包容度，营造尊重和鼓励创新、亲商安商富商的文化氛围"⟩
theorem rule_f1fa9058ea0b_53 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_53 e).1 = .recorded ↔
      check_f1fa9058ea0b_53.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_53.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_53.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_53.verbs, e.measure v check_f1fa9058ea0b_53.subject = .yes) ∧
    review check_f1fa9058ea0b_53 {e with outcome := f} = ((review check_f1fa9058ea0b_53 e).1, f check_f1fa9058ea0b_53.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_53 e, outcome_independent check_f1fa9058ea0b_53 e f⟩
example : tests check_f1fa9058ea0b_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第五十九条（节选）　本市加快构建具有国际竞争力的会展产业体系，完善会展管理机制，加大国际会展的引进培育力度，提高举办国际会展的服务承载能力。
工作措施与目标分列核对
-/
def check_f1fa9058ea0b_59 : Rule :=
  ⟨"本市", ["加快"], "构建具有国际竞争力的会展产业体系，完善会展管理机制，加大国际会展的引进培育力度，提高举办国际会展的服务承载能力"⟩
theorem rule_f1fa9058ea0b_59 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_59 e).1 = .recorded ↔
      check_f1fa9058ea0b_59.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_59.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_59.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_59.verbs, e.measure v check_f1fa9058ea0b_59.subject = .yes) ∧
    review check_f1fa9058ea0b_59 {e with outcome := f} = ((review check_f1fa9058ea0b_59 e).1, f check_f1fa9058ea0b_59.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_59 e, outcome_independent check_f1fa9058ea0b_59 e f⟩
example : tests check_f1fa9058ea0b_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第六十七条（节选）　鼓励新闻媒体发挥舆论监督作用，对损害营商环境的行为和典型案件予以曝光。
工作措施与目标分列核对
-/
def check_f1fa9058ea0b_67 : Rule :=
  ⟨"", ["鼓励"], "新闻媒体发挥舆论监督作用，对损害营商环境的行为和典型案件予以曝光"⟩
theorem rule_f1fa9058ea0b_67 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_67 e).1 = .recorded ↔
      check_f1fa9058ea0b_67.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_67.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_67.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_67.verbs, e.measure v check_f1fa9058ea0b_67.subject = .yes) ∧
    review check_f1fa9058ea0b_67 {e with outcome := f} = ((review check_f1fa9058ea0b_67 e).1, f check_f1fa9058ea0b_67.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_67 e, outcome_independent check_f1fa9058ea0b_67 e f⟩
example : tests check_f1fa9058ea0b_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第五条（节选）　本市鼓励和扶持供热科学技术研究，推广先进供热用热节能环保技术，加强供热信息化建设，推进供热计量，提高供热科学技术和管理水平。
两项措施逐项核对
-/
def check_0ce0f903c0b2_5 : Rule :=
  ⟨"本市", ["鼓励", "扶持"], "供热科学技术研究，推广先进供热用热节能环保技术，加强供热信息化建设，推进供热计量，提高供热科学技术和管理水平"⟩
theorem rule_0ce0f903c0b2_5 (e : Evidence) (f : String → Fact) :
    ((review check_0ce0f903c0b2_5 e).1 = .recorded ↔
      check_0ce0f903c0b2_5.verbs ≠ [] ∧ e.scope check_0ce0f903c0b2_5.context = .yes ∧
      e.sameSubject check_0ce0f903c0b2_5.subject = .yes ∧
      ∀ v ∈ check_0ce0f903c0b2_5.verbs, e.measure v check_0ce0f903c0b2_5.subject = .yes) ∧
    review check_0ce0f903c0b2_5 {e with outcome := f} = ((review check_0ce0f903c0b2_5 e).1, f check_0ce0f903c0b2_5.subject) :=
  ⟨recorded_iff check_0ce0f903c0b2_5 e, outcome_independent check_0ce0f903c0b2_5 e f⟩
example : tests check_0ce0f903c0b2_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第二十条（节选）　鼓励和支持民间资本、境外资本在本市依法设立创业投资、私募股权投资企业或者机构，引导其投资、支持中小企业发展。
两项措施逐项核对
-/
def check_fd08311c2ccb_20 : Rule :=
  ⟨"", ["鼓励", "支持"], "民间资本、境外资本在本市依法设立创业投资、私募股权投资企业或者机构，引导其投资、支持中小企业发展"⟩
theorem rule_fd08311c2ccb_20 (e : Evidence) (f : String → Fact) :
    ((review check_fd08311c2ccb_20 e).1 = .recorded ↔
      check_fd08311c2ccb_20.verbs ≠ [] ∧ e.scope check_fd08311c2ccb_20.context = .yes ∧
      e.sameSubject check_fd08311c2ccb_20.subject = .yes ∧
      ∀ v ∈ check_fd08311c2ccb_20.verbs, e.measure v check_fd08311c2ccb_20.subject = .yes) ∧
    review check_fd08311c2ccb_20 {e with outcome := f} = ((review check_fd08311c2ccb_20 e).1, f check_fd08311c2ccb_20.subject) :=
  ⟨recorded_iff check_fd08311c2ccb_20 e, outcome_independent check_fd08311c2ccb_20 e f⟩
example : tests check_fd08311c2ccb_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第三十九条（节选）　鼓励和支持中小企业专业化、精细化、特色化、新颖化发展，支持其产品、技术的研发和产业化应用。
两项措施逐项核对
-/
def check_fd08311c2ccb_39 : Rule :=
  ⟨"", ["鼓励", "支持"], "中小企业专业化、精细化、特色化、新颖化发展，支持其产品、技术的研发和产业化应用"⟩
theorem rule_fd08311c2ccb_39 (e : Evidence) (f : String → Fact) :
    ((review check_fd08311c2ccb_39 e).1 = .recorded ↔
      check_fd08311c2ccb_39.verbs ≠ [] ∧ e.scope check_fd08311c2ccb_39.context = .yes ∧
      e.sameSubject check_fd08311c2ccb_39.subject = .yes ∧
      ∀ v ∈ check_fd08311c2ccb_39.verbs, e.measure v check_fd08311c2ccb_39.subject = .yes) ∧
    review check_fd08311c2ccb_39 {e with outcome := f} = ((review check_fd08311c2ccb_39 e).1, f check_fd08311c2ccb_39.subject) :=
  ⟨recorded_iff check_fd08311c2ccb_39 e, outcome_independent check_fd08311c2ccb_39 e f⟩
example : tests check_fd08311c2ccb_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第二十八条（节选）　鼓励商业银行、保险、信托等金融机构创新金融产品，优化服务方式，为会展业发展提供资金支持。
工作措施与目标分列核对
-/
def check_cadd6af4b158_28 : Rule :=
  ⟨"", ["鼓励"], "商业银行、保险、信托等金融机构创新金融产品，优化服务方式，为会展业发展提供资金支持"⟩
theorem rule_cadd6af4b158_28 (e : Evidence) (f : String → Fact) :
    ((review check_cadd6af4b158_28 e).1 = .recorded ↔
      check_cadd6af4b158_28.verbs ≠ [] ∧ e.scope check_cadd6af4b158_28.context = .yes ∧
      e.sameSubject check_cadd6af4b158_28.subject = .yes ∧
      ∀ v ∈ check_cadd6af4b158_28.verbs, e.measure v check_cadd6af4b158_28.subject = .yes) ∧
    review check_cadd6af4b158_28 {e with outcome := f} = ((review check_cadd6af4b158_28 e).1, f check_cadd6af4b158_28.subject) :=
  ⟨recorded_iff check_cadd6af4b158_28 e, outcome_independent check_cadd6af4b158_28 e f⟩
example : tests check_cadd6af4b158_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第三十五条（节选）　鼓励发挥中介组织作用，支持金融、技术、咨询、策划、人力资源等服务企业为会展活动提供各种专业服务。
工作措施与目标分列核对
-/
def check_cadd6af4b158_35 : Rule :=
  ⟨"", ["鼓励"], "发挥中介组织作用，支持金融、技术、咨询、策划、人力资源等服务企业为会展活动提供各种专业服务"⟩
theorem rule_cadd6af4b158_35 (e : Evidence) (f : String → Fact) :
    ((review check_cadd6af4b158_35 e).1 = .recorded ↔
      check_cadd6af4b158_35.verbs ≠ [] ∧ e.scope check_cadd6af4b158_35.context = .yes ∧
      e.sameSubject check_cadd6af4b158_35.subject = .yes ∧
      ∀ v ∈ check_cadd6af4b158_35.verbs, e.measure v check_cadd6af4b158_35.subject = .yes) ∧
    review check_cadd6af4b158_35 {e with outcome := f} = ((review check_cadd6af4b158_35 e).1, f check_cadd6af4b158_35.subject) :=
  ⟨recorded_iff check_cadd6af4b158_35 e, outcome_independent check_cadd6af4b158_35 e f⟩
example : tests check_cadd6af4b158_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第十四条（节选）　市和区县人民政府引导各类投资主体利用历史文化、民俗文化、产业文化等资源，建设具有地方特色和民族特色的美食、购物、文化、休闲娱乐等商业街区。
工作措施与目标分列核对
-/
def check_40171d116b14_14 : Rule :=
  ⟨"市和区县人民政府", ["引导"], "各类投资主体利用历史文化、民俗文化、产业文化等资源，建设具有地方特色和民族特色的美食、购物、文化、休闲娱乐等商业街区"⟩
theorem rule_40171d116b14_14 (e : Evidence) (f : String → Fact) :
    ((review check_40171d116b14_14 e).1 = .recorded ↔
      check_40171d116b14_14.verbs ≠ [] ∧ e.scope check_40171d116b14_14.context = .yes ∧
      e.sameSubject check_40171d116b14_14.subject = .yes ∧
      ∀ v ∈ check_40171d116b14_14.verbs, e.measure v check_40171d116b14_14.subject = .yes) ∧
    review check_40171d116b14_14 {e with outcome := f} = ((review check_40171d116b14_14 e).1, f check_40171d116b14_14.subject) :=
  ⟨recorded_iff check_40171d116b14_14 e, outcome_independent check_40171d116b14_14 e f⟩
example : tests check_40171d116b14_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第十六条（节选）　本市支持发展电子商务，创新发展电子商务模式，鼓励依托本市产业优势发展专业电子商务平台，支持各类企业应用电子商务开展企业对企业、企业对消费者等多种形式的交易活动。
工作措施与目标分列核对
-/
def check_40171d116b14_16 : Rule :=
  ⟨"本市", ["支持"], "发展电子商务，创新发展电子商务模式，鼓励依托本市产业优势发展专业电子商务平台，支持各类企业应用电子商务开展企业对企业、企业对消费者等多种形式的交易活动"⟩
theorem rule_40171d116b14_16 (e : Evidence) (f : String → Fact) :
    ((review check_40171d116b14_16 e).1 = .recorded ↔
      check_40171d116b14_16.verbs ≠ [] ∧ e.scope check_40171d116b14_16.context = .yes ∧
      e.sameSubject check_40171d116b14_16.subject = .yes ∧
      ∀ v ∈ check_40171d116b14_16.verbs, e.measure v check_40171d116b14_16.subject = .yes) ∧
    review check_40171d116b14_16 {e with outcome := f} = ((review check_40171d116b14_16 e).1, f check_40171d116b14_16.subject) :=
  ⟨recorded_iff check_40171d116b14_16 e, outcome_independent check_40171d116b14_16 e f⟩
example : tests check_40171d116b14_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第五十一条（节选）　鼓励数据保护关键技术和数据安全监管支撑技术创新和研究，支持科研机构、高等院校和企业开展数据安全关键技术攻关，推动政府、行业、企业间防范数据风险信息共享。
工作措施与目标分列核对
-/
def check_2523c83fab3b_51 : Rule :=
  ⟨"", ["鼓励"], "数据保护关键技术和数据安全监管支撑技术创新和研究，支持科研机构、高等院校和企业开展数据安全关键技术攻关，推动政府、行业、企业间防范数据风险信息共享"⟩
theorem rule_2523c83fab3b_51 (e : Evidence) (f : String → Fact) :
    ((review check_2523c83fab3b_51 e).1 = .recorded ↔
      check_2523c83fab3b_51.verbs ≠ [] ∧ e.scope check_2523c83fab3b_51.context = .yes ∧
      e.sameSubject check_2523c83fab3b_51.subject = .yes ∧
      ∀ v ∈ check_2523c83fab3b_51.verbs, e.measure v check_2523c83fab3b_51.subject = .yes) ∧
    review check_2523c83fab3b_51 {e with outcome := f} = ((review check_2523c83fab3b_51 e).1, f check_2523c83fab3b_51.subject) :=
  ⟨recorded_iff check_2523c83fab3b_51 e, outcome_independent check_2523c83fab3b_51 e f⟩
example : tests check_2523c83fab3b_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第十二条（节选）　本市鼓励在天开高教科创园建设和发展过程中勇于改革探索、敢于承担风险，营造鼓励创新、宽容失败的良好氛围。
工作措施与目标分列核对
-/
def check_02801c824f6b_12 : Rule :=
  ⟨"本市", ["鼓励"], "在天开高教科创园建设和发展过程中勇于改革探索、敢于承担风险，营造鼓励创新、宽容失败的良好氛围"⟩
theorem rule_02801c824f6b_12 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_12 e).1 = .recorded ↔
      check_02801c824f6b_12.verbs ≠ [] ∧ e.scope check_02801c824f6b_12.context = .yes ∧
      e.sameSubject check_02801c824f6b_12.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_12.verbs, e.measure v check_02801c824f6b_12.subject = .yes) ∧
    review check_02801c824f6b_12 {e with outcome := f} = ((review check_02801c824f6b_12 e).1, f check_02801c824f6b_12.subject) :=
  ⟨recorded_iff check_02801c824f6b_12 e, outcome_independent check_02801c824f6b_12 e f⟩
example : tests check_02801c824f6b_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第十五条（节选）　支持天开高教科创园的大中小企业按照市场化、法治化的原则融通发展，鼓励各类大型企业与中小企业资源共享、渠道共用、深度融合、产业链协同发展，打造协同、高效、融合、顺畅的大中小企业融通创新生态。
工作措施与目标分列核对
-/
def check_02801c824f6b_15 : Rule :=
  ⟨"", ["支持"], "天开高教科创园的大中小企业按照市场化、法治化的原则融通发展，鼓励各类大型企业与中小企业资源共享、渠道共用、深度融合、产业链协同发展，打造协同、高效、融合、顺畅的大中小企业融通创新生态"⟩
theorem rule_02801c824f6b_15 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_15 e).1 = .recorded ↔
      check_02801c824f6b_15.verbs ≠ [] ∧ e.scope check_02801c824f6b_15.context = .yes ∧
      e.sameSubject check_02801c824f6b_15.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_15.verbs, e.measure v check_02801c824f6b_15.subject = .yes) ∧
    review check_02801c824f6b_15 {e with outcome := f} = ((review check_02801c824f6b_15 e).1, f check_02801c824f6b_15.subject) :=
  ⟨recorded_iff check_02801c824f6b_15 e, outcome_independent check_02801c824f6b_15 e f⟩
example : tests check_02801c824f6b_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第十九条（节选）　本市统筹科技创新资源，支持技术创新中心、产业创新中心、制造业创新中心、工程研究中心等国家级、市级创新平台和重大科技基础设施在天开高教科创园布局，推动实现源头创新和科技瓶颈突破。
工作措施与目标分列核对
-/
def check_02801c824f6b_19 : Rule :=
  ⟨"本市", ["统筹"], "科技创新资源，支持技术创新中心、产业创新中心、制造业创新中心、工程研究中心等国家级、市级创新平台和重大科技基础设施在天开高教科创园布局，推动实现源头创新和科技瓶颈突破"⟩
theorem rule_02801c824f6b_19 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_19 e).1 = .recorded ↔
      check_02801c824f6b_19.verbs ≠ [] ∧ e.scope check_02801c824f6b_19.context = .yes ∧
      e.sameSubject check_02801c824f6b_19.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_19.verbs, e.measure v check_02801c824f6b_19.subject = .yes) ∧
    review check_02801c824f6b_19 {e with outcome := f} = ((review check_02801c824f6b_19 e).1, f check_02801c824f6b_19.subject) :=
  ⟨recorded_iff check_02801c824f6b_19 e, outcome_independent check_02801c824f6b_19 e f⟩
example : tests check_02801c824f6b_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第二十三条（节选）　鼓励符合条件的高等学校、科研院所探索将职务科技成果长期使用权赋予完成成果的科研人员，并支持其在天开高教科创园开展成果转化。
工作措施与目标分列核对
-/
def check_02801c824f6b_23 : Rule :=
  ⟨"", ["鼓励"], "符合条件的高等学校、科研院所探索将职务科技成果长期使用权赋予完成成果的科研人员，并支持其在天开高教科创园开展成果转化"⟩
theorem rule_02801c824f6b_23 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_23 e).1 = .recorded ↔
      check_02801c824f6b_23.verbs ≠ [] ∧ e.scope check_02801c824f6b_23.context = .yes ∧
      e.sameSubject check_02801c824f6b_23.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_23.verbs, e.measure v check_02801c824f6b_23.subject = .yes) ∧
    review check_02801c824f6b_23 {e with outcome := f} = ((review check_02801c824f6b_23 e).1, f check_02801c824f6b_23.subject) :=
  ⟨recorded_iff check_02801c824f6b_23 e, outcome_independent check_02801c824f6b_23 e f⟩
example : tests check_02801c824f6b_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第十六条（节选）　本市深化智能制造推广应用，聚焦企业、行业、区域转型升级需要，开展多场景、全链条、多层次应用示范，培育推广智能制造新模式。
工作措施与目标分列核对
-/
def check_e318fffd971c_16 : Rule :=
  ⟨"本市", ["深化"], "智能制造推广应用，聚焦企业、行业、区域转型升级需要，开展多场景、全链条、多层次应用示范，培育推广智能制造新模式"⟩
theorem rule_e318fffd971c_16 (e : Evidence) (f : String → Fact) :
    ((review check_e318fffd971c_16 e).1 = .recorded ↔
      check_e318fffd971c_16.verbs ≠ [] ∧ e.scope check_e318fffd971c_16.context = .yes ∧
      e.sameSubject check_e318fffd971c_16.subject = .yes ∧
      ∀ v ∈ check_e318fffd971c_16.verbs, e.measure v check_e318fffd971c_16.subject = .yes) ∧
    review check_e318fffd971c_16 {e with outcome := f} = ((review check_e318fffd971c_16 e).1, f check_e318fffd971c_16.subject) :=
  ⟨recorded_iff check_e318fffd971c_16 e, outcome_independent check_e318fffd971c_16 e f⟩
example : tests check_e318fffd971c_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第二十一条（节选）　本市推动构建完备可靠、先进适用、安全自主的智能制造支撑体系，健全完善相关标准、信息基础设施、人才培养、安全保障、公共服务等发展基础，提高智能制造支撑能力。
工作措施与目标分列核对
-/
def check_e318fffd971c_21 : Rule :=
  ⟨"本市", ["推动"], "构建完备可靠、先进适用、安全自主的智能制造支撑体系，健全完善相关标准、信息基础设施、人才培养、安全保障、公共服务等发展基础，提高智能制造支撑能力"⟩
theorem rule_e318fffd971c_21 (e : Evidence) (f : String → Fact) :
    ((review check_e318fffd971c_21 e).1 = .recorded ↔
      check_e318fffd971c_21.verbs ≠ [] ∧ e.scope check_e318fffd971c_21.context = .yes ∧
      e.sameSubject check_e318fffd971c_21.subject = .yes ∧
      ∀ v ∈ check_e318fffd971c_21.verbs, e.measure v check_e318fffd971c_21.subject = .yes) ∧
    review check_e318fffd971c_21 {e with outcome := f} = ((review check_e318fffd971c_21 e).1, f check_e318fffd971c_21.subject) :=
  ⟨recorded_iff check_e318fffd971c_21 e, outcome_independent check_e318fffd971c_21 e f⟩
example : tests check_e318fffd971c_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第十八条（节选）　本市支持海水淡化行业、企业围绕海水淡化产业发展需求，制定完善海水淡化与综合利用技术、产品和管理相关标准规范，支持科研机构、企业、高等院校参与国际标准和国家标准的制定和修订。
工作措施与目标分列核对
-/
def check_7dd19bbaff8f_18 : Rule :=
  ⟨"本市", ["支持"], "海水淡化行业、企业围绕海水淡化产业发展需求，制定完善海水淡化与综合利用技术、产品和管理相关标准规范，支持科研机构、企业、高等院校参与国际标准和国家标准的制定和修订"⟩
theorem rule_7dd19bbaff8f_18 (e : Evidence) (f : String → Fact) :
    ((review check_7dd19bbaff8f_18 e).1 = .recorded ↔
      check_7dd19bbaff8f_18.verbs ≠ [] ∧ e.scope check_7dd19bbaff8f_18.context = .yes ∧
      e.sameSubject check_7dd19bbaff8f_18.subject = .yes ∧
      ∀ v ∈ check_7dd19bbaff8f_18.verbs, e.measure v check_7dd19bbaff8f_18.subject = .yes) ∧
    review check_7dd19bbaff8f_18 {e with outcome := f} = ((review check_7dd19bbaff8f_18 e).1, f check_7dd19bbaff8f_18.subject) :=
  ⟨recorded_iff check_7dd19bbaff8f_18 e, outcome_independent check_7dd19bbaff8f_18 e f⟩
example : tests check_7dd19bbaff8f_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第二十九条（节选）　本市鼓励企业在研究开发方向选择、项目实施和成果应用等方面发挥主体作用，支持企业加大研发投入，建立技术研发机构，开展关键、核心技术研发，承接转化国内外科技成果。
工作措施与目标分列核对
-/
def check_6fa23c517bf7_29 : Rule :=
  ⟨"本市", ["鼓励"], "企业在研究开发方向选择、项目实施和成果应用等方面发挥主体作用，支持企业加大研发投入，建立技术研发机构，开展关键、核心技术研发，承接转化国内外科技成果"⟩
theorem rule_6fa23c517bf7_29 (e : Evidence) (f : String → Fact) :
    ((review check_6fa23c517bf7_29 e).1 = .recorded ↔
      check_6fa23c517bf7_29.verbs ≠ [] ∧ e.scope check_6fa23c517bf7_29.context = .yes ∧
      e.sameSubject check_6fa23c517bf7_29.subject = .yes ∧
      ∀ v ∈ check_6fa23c517bf7_29.verbs, e.measure v check_6fa23c517bf7_29.subject = .yes) ∧
    review check_6fa23c517bf7_29 {e with outcome := f} = ((review check_6fa23c517bf7_29 e).1, f check_6fa23c517bf7_29.subject) :=
  ⟨recorded_iff check_6fa23c517bf7_29 e, outcome_independent check_6fa23c517bf7_29 e f⟩
example : tests check_6fa23c517bf7_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第三十六条（节选）　本市鼓励保险机构开发涉及技术转移、自主研发、知识产权等领域的关键设备研发、研发中断、产品质量保证、新产品试用等专属保险产品，推进面向科技企业的保投联动，为科技成果转化提供支持。
工作措施与目标分列核对
-/
def check_6fa23c517bf7_36 : Rule :=
  ⟨"本市", ["鼓励"], "保险机构开发涉及技术转移、自主研发、知识产权等领域的关键设备研发、研发中断、产品质量保证、新产品试用等专属保险产品，推进面向科技企业的保投联动，为科技成果转化提供支持"⟩
theorem rule_6fa23c517bf7_36 (e : Evidence) (f : String → Fact) :
    ((review check_6fa23c517bf7_36 e).1 = .recorded ↔
      check_6fa23c517bf7_36.verbs ≠ [] ∧ e.scope check_6fa23c517bf7_36.context = .yes ∧
      e.sameSubject check_6fa23c517bf7_36.subject = .yes ∧
      ∀ v ∈ check_6fa23c517bf7_36.verbs, e.measure v check_6fa23c517bf7_36.subject = .yes) ∧
    review check_6fa23c517bf7_36 {e with outcome := f} = ((review check_6fa23c517bf7_36 e).1, f check_6fa23c517bf7_36.subject) :=
  ⟨recorded_iff check_6fa23c517bf7_36 e, outcome_independent check_6fa23c517bf7_36 e f⟩
example : tests check_6fa23c517bf7_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第十九条（节选）　生态环境部门应当加强生态环境保护法律法规宣传普及，引导全社会树立生态文明意识,倡导简约适度、绿色低碳的生活方式，动员全民参与生态环境保护，推进生态环境保护社会行动体系建设。
工作措施与目标分列核对
-/
def check_11b3d906f18f_19 : Rule :=
  ⟨"生态环境部门应当", ["加强"], "生态环境保护法律法规宣传普及，引导全社会树立生态文明意识,倡导简约适度、绿色低碳的生活方式，动员全民参与生态环境保护，推进生态环境保护社会行动体系建设"⟩
theorem rule_11b3d906f18f_19 (e : Evidence) (f : String → Fact) :
    ((review check_11b3d906f18f_19 e).1 = .recorded ↔
      check_11b3d906f18f_19.verbs ≠ [] ∧ e.scope check_11b3d906f18f_19.context = .yes ∧
      e.sameSubject check_11b3d906f18f_19.subject = .yes ∧
      ∀ v ∈ check_11b3d906f18f_19.verbs, e.measure v check_11b3d906f18f_19.subject = .yes) ∧
    review check_11b3d906f18f_19 {e with outcome := f} = ((review check_11b3d906f18f_19 e).1, f check_11b3d906f18f_19.subject) :=
  ⟨recorded_iff check_11b3d906f18f_19 e, outcome_independent check_11b3d906f18f_19 e f⟩
example : tests check_11b3d906f18f_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第十七条（节选）　本市鼓励和支持民族、民间、民俗优秀传统体育项目的发掘、整理、保护、推广和创新，重点支持传统武术、龙舟、中国式摔跤、风筝等特色体育项目。
两项措施逐项核对
-/
def check_ccea61a72eec_17 : Rule :=
  ⟨"本市", ["鼓励", "支持"], "民族、民间、民俗优秀传统体育项目的发掘、整理、保护、推广和创新，重点支持传统武术、龙舟、中国式摔跤、风筝等特色体育项目"⟩
theorem rule_ccea61a72eec_17 (e : Evidence) (f : String → Fact) :
    ((review check_ccea61a72eec_17 e).1 = .recorded ↔
      check_ccea61a72eec_17.verbs ≠ [] ∧ e.scope check_ccea61a72eec_17.context = .yes ∧
      e.sameSubject check_ccea61a72eec_17.subject = .yes ∧
      ∀ v ∈ check_ccea61a72eec_17.verbs, e.measure v check_ccea61a72eec_17.subject = .yes) ∧
    review check_ccea61a72eec_17 {e with outcome := f} = ((review check_ccea61a72eec_17 e).1, f check_ccea61a72eec_17.subject) :=
  ⟨recorded_iff check_ccea61a72eec_17 e, outcome_independent check_ccea61a72eec_17 e f⟩
example : tests check_ccea61a72eec_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第四十二条（节选）　本市支持、引导发展体育旅游产业，鼓励依托全民健身场地设施、赛事活动，开发滨海运动休闲、水上、山地、冰雪、户外等体育旅游精品项目和线路，培育体育旅游精品项目品牌，推进体育旅游精品示范区建设。
两项措施逐项核对
-/
def check_ccea61a72eec_42 : Rule :=
  ⟨"本市", ["支持", "引导"], "发展体育旅游产业，鼓励依托全民健身场地设施、赛事活动，开发滨海运动休闲、水上、山地、冰雪、户外等体育旅游精品项目和线路，培育体育旅游精品项目品牌，推进体育旅游精品示范区建设"⟩
theorem rule_ccea61a72eec_42 (e : Evidence) (f : String → Fact) :
    ((review check_ccea61a72eec_42 e).1 = .recorded ↔
      check_ccea61a72eec_42.verbs ≠ [] ∧ e.scope check_ccea61a72eec_42.context = .yes ∧
      e.sameSubject check_ccea61a72eec_42.subject = .yes ∧
      ∀ v ∈ check_ccea61a72eec_42.verbs, e.measure v check_ccea61a72eec_42.subject = .yes) ∧
    review check_ccea61a72eec_42 {e with outcome := f} = ((review check_ccea61a72eec_42 e).1, f check_ccea61a72eec_42.subject) :=
  ⟨recorded_iff check_ccea61a72eec_42 e, outcome_independent check_ccea61a72eec_42 e f⟩
example : tests check_ccea61a72eec_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第七条（节选）　本市加强全民阅读资源区域间互通共享，积极推动京津冀全民阅读工作协同与合作。
工作措施与目标分列核对
-/
def check_9bfd96fc31c7_7 : Rule :=
  ⟨"本市", ["加强"], "全民阅读资源区域间互通共享，积极推动京津冀全民阅读工作协同与合作"⟩
theorem rule_9bfd96fc31c7_7 (e : Evidence) (f : String → Fact) :
    ((review check_9bfd96fc31c7_7 e).1 = .recorded ↔
      check_9bfd96fc31c7_7.verbs ≠ [] ∧ e.scope check_9bfd96fc31c7_7.context = .yes ∧
      e.sameSubject check_9bfd96fc31c7_7.subject = .yes ∧
      ∀ v ∈ check_9bfd96fc31c7_7.verbs, e.measure v check_9bfd96fc31c7_7.subject = .yes) ∧
    review check_9bfd96fc31c7_7 {e with outcome := f} = ((review check_9bfd96fc31c7_7 e).1, f check_9bfd96fc31c7_7.subject) :=
  ⟨recorded_iff check_9bfd96fc31c7_7 e, outcome_independent check_9bfd96fc31c7_7 e f⟩
example : tests check_9bfd96fc31c7_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第十条（节选）　本市加强公共文化资源的共建共享，推动跨区域文化交流，创建区域公共文化品牌，促进公共文化服务一体化发展。
工作措施与目标分列核对
-/
def check_41fc1e2ce7db_10 : Rule :=
  ⟨"本市", ["加强"], "公共文化资源的共建共享，推动跨区域文化交流，创建区域公共文化品牌，促进公共文化服务一体化发展"⟩
theorem rule_41fc1e2ce7db_10 (e : Evidence) (f : String → Fact) :
    ((review check_41fc1e2ce7db_10 e).1 = .recorded ↔
      check_41fc1e2ce7db_10.verbs ≠ [] ∧ e.scope check_41fc1e2ce7db_10.context = .yes ∧
      e.sameSubject check_41fc1e2ce7db_10.subject = .yes ∧
      ∀ v ∈ check_41fc1e2ce7db_10.verbs, e.measure v check_41fc1e2ce7db_10.subject = .yes) ∧
    review check_41fc1e2ce7db_10 {e with outcome := f} = ((review check_41fc1e2ce7db_10 e).1, f check_41fc1e2ce7db_10.subject) :=
  ⟨recorded_iff check_41fc1e2ce7db_10 e, outcome_independent check_41fc1e2ce7db_10 e f⟩
example : tests check_41fc1e2ce7db_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第二十条（节选）　本市推动公共文化设施管理单位根据其功能定位建立健全法人治理结构，吸收有关方面的代表、专业人士和公众参与管理，提升管理水平和服务效能。
工作措施与目标分列核对
-/
def check_41fc1e2ce7db_20 : Rule :=
  ⟨"本市", ["推动"], "公共文化设施管理单位根据其功能定位建立健全法人治理结构，吸收有关方面的代表、专业人士和公众参与管理，提升管理水平和服务效能"⟩
theorem rule_41fc1e2ce7db_20 (e : Evidence) (f : String → Fact) :
    ((review check_41fc1e2ce7db_20 e).1 = .recorded ↔
      check_41fc1e2ce7db_20.verbs ≠ [] ∧ e.scope check_41fc1e2ce7db_20.context = .yes ∧
      e.sameSubject check_41fc1e2ce7db_20.subject = .yes ∧
      ∀ v ∈ check_41fc1e2ce7db_20.verbs, e.measure v check_41fc1e2ce7db_20.subject = .yes) ∧
    review check_41fc1e2ce7db_20 {e with outcome := f} = ((review check_41fc1e2ce7db_20 e).1, f check_41fc1e2ce7db_20.subject) :=
  ⟨recorded_iff check_41fc1e2ce7db_20 e, outcome_independent check_41fc1e2ce7db_20 e f⟩
example : tests check_41fc1e2ce7db_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第四十八条（节选）　本市鼓励和引导相关社会组织参与公共文化服务，为公共文化服务提供法律、政策、金融、技术、管理和市场信息等方面的支持。
两项措施逐项核对
-/
def check_41fc1e2ce7db_48 : Rule :=
  ⟨"本市", ["鼓励", "引导"], "相关社会组织参与公共文化服务，为公共文化服务提供法律、政策、金融、技术、管理和市场信息等方面的支持"⟩
theorem rule_41fc1e2ce7db_48 (e : Evidence) (f : String → Fact) :
    ((review check_41fc1e2ce7db_48 e).1 = .recorded ↔
      check_41fc1e2ce7db_48.verbs ≠ [] ∧ e.scope check_41fc1e2ce7db_48.context = .yes ∧
      e.sameSubject check_41fc1e2ce7db_48.subject = .yes ∧
      ∀ v ∈ check_41fc1e2ce7db_48.verbs, e.measure v check_41fc1e2ce7db_48.subject = .yes) ∧
    review check_41fc1e2ce7db_48 {e with outcome := f} = ((review check_41fc1e2ce7db_48 e).1, f check_41fc1e2ce7db_48.subject) :=
  ⟨recorded_iff check_41fc1e2ce7db_48 e, outcome_independent check_41fc1e2ce7db_48 e f⟩
example : tests check_41fc1e2ce7db_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第三十九条（节选）　本市逐步推进长期护理保险制度，为需要长期护理的失能老年人提供基本护理保障。
工作措施与目标分列核对
-/
def check_c1f051990a50_39 : Rule :=
  ⟨"本市逐步", ["推进"], "长期护理保险制度，为需要长期护理的失能老年人提供基本护理保障"⟩
theorem rule_c1f051990a50_39 (e : Evidence) (f : String → Fact) :
    ((review check_c1f051990a50_39 e).1 = .recorded ↔
      check_c1f051990a50_39.verbs ≠ [] ∧ e.scope check_c1f051990a50_39.context = .yes ∧
      e.sameSubject check_c1f051990a50_39.subject = .yes ∧
      ∀ v ∈ check_c1f051990a50_39.verbs, e.measure v check_c1f051990a50_39.subject = .yes) ∧
    review check_c1f051990a50_39 {e with outcome := f} = ((review check_c1f051990a50_39 e).1, f check_c1f051990a50_39.subject) :=
  ⟨recorded_iff check_c1f051990a50_39 e, outcome_independent check_c1f051990a50_39 e f⟩
example : tests check_c1f051990a50_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第六条（节选）　本市各级侨联组织依法维护华侨的合法权益，反映华侨的意见和诉求，为华侨提供有关咨询服务。
工作措施与目标分列核对
-/
def check_afcb3a1cbe7d_6 : Rule :=
  ⟨"本市各级侨联组织依法", ["维护"], "华侨的合法权益，反映华侨的意见和诉求，为华侨提供有关咨询服务"⟩
theorem rule_afcb3a1cbe7d_6 (e : Evidence) (f : String → Fact) :
    ((review check_afcb3a1cbe7d_6 e).1 = .recorded ↔
      check_afcb3a1cbe7d_6.verbs ≠ [] ∧ e.scope check_afcb3a1cbe7d_6.context = .yes ∧
      e.sameSubject check_afcb3a1cbe7d_6.subject = .yes ∧
      ∀ v ∈ check_afcb3a1cbe7d_6.verbs, e.measure v check_afcb3a1cbe7d_6.subject = .yes) ∧
    review check_afcb3a1cbe7d_6 {e with outcome := f} = ((review check_afcb3a1cbe7d_6 e).1, f check_afcb3a1cbe7d_6.subject) :=
  ⟨recorded_iff check_afcb3a1cbe7d_6 e, outcome_independent check_afcb3a1cbe7d_6 e f⟩
example : tests check_afcb3a1cbe7d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第三十七条（节选）　本市推动历史文化名城、名镇、名村、街区等的传承利用与城市更新、乡村全面振兴、文商旅融合发展相结合，支持相关区人民政府依法建立与历史文化名城、名镇、名村、街区等的保护和传承利用相适应的工作模式和运行机制。
工作措施与目标分列核对
-/
def check_cb0a147a2168_37 : Rule :=
  ⟨"本市", ["推动"], "历史文化名城、名镇、名村、街区等的传承利用与城市更新、乡村全面振兴、文商旅融合发展相结合，支持相关区人民政府依法建立与历史文化名城、名镇、名村、街区等的保护和传承利用相适应的工作模式和运行机制"⟩
theorem rule_cb0a147a2168_37 (e : Evidence) (f : String → Fact) :
    ((review check_cb0a147a2168_37 e).1 = .recorded ↔
      check_cb0a147a2168_37.verbs ≠ [] ∧ e.scope check_cb0a147a2168_37.context = .yes ∧
      e.sameSubject check_cb0a147a2168_37.subject = .yes ∧
      ∀ v ∈ check_cb0a147a2168_37.verbs, e.measure v check_cb0a147a2168_37.subject = .yes) ∧
    review check_cb0a147a2168_37 {e with outcome := f} = ((review check_cb0a147a2168_37 e).1, f check_cb0a147a2168_37.subject) :=
  ⟨recorded_iff check_cb0a147a2168_37 e, outcome_independent check_cb0a147a2168_37 e f⟩
example : tests check_cb0a147a2168_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第三十八条（节选）　鼓励、支持境内外单位和个人以各种形式投资，对本市历史风貌建筑进行保护利用和恢复重建，发展与保护历史风貌建筑相适应的旅游业和相关产业。
两项措施逐项核对
-/
def check_69180cb24895_38 : Rule :=
  ⟨"", ["鼓励", "支持"], "境内外单位和个人以各种形式投资，对本市历史风貌建筑进行保护利用和恢复重建，发展与保护历史风貌建筑相适应的旅游业和相关产业"⟩
theorem rule_69180cb24895_38 (e : Evidence) (f : String → Fact) :
    ((review check_69180cb24895_38 e).1 = .recorded ↔
      check_69180cb24895_38.verbs ≠ [] ∧ e.scope check_69180cb24895_38.context = .yes ∧
      e.sameSubject check_69180cb24895_38.subject = .yes ∧
      ∀ v ∈ check_69180cb24895_38.verbs, e.measure v check_69180cb24895_38.subject = .yes) ∧
    review check_69180cb24895_38 {e with outcome := f} = ((review check_69180cb24895_38 e).1, f check_69180cb24895_38.subject) :=
  ⟨recorded_iff check_69180cb24895_38 e, outcome_independent check_69180cb24895_38 e f⟩
example : tests check_69180cb24895_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第四十四条（节选）　本市依法实行国有土地有偿使用制度。
工作措施与目标分列核对
-/
def check_a4b35057b5bb_44 : Rule :=
  ⟨"本市依法", ["实行"], "国有土地有偿使用制度"⟩
theorem rule_a4b35057b5bb_44 (e : Evidence) (f : String → Fact) :
    ((review check_a4b35057b5bb_44 e).1 = .recorded ↔
      check_a4b35057b5bb_44.verbs ≠ [] ∧ e.scope check_a4b35057b5bb_44.context = .yes ∧
      e.sameSubject check_a4b35057b5bb_44.subject = .yes ∧
      ∀ v ∈ check_a4b35057b5bb_44.verbs, e.measure v check_a4b35057b5bb_44.subject = .yes) ∧
    review check_a4b35057b5bb_44 {e with outcome := f} = ((review check_a4b35057b5bb_44 e).1, f check_a4b35057b5bb_44.subject) :=
  ⟨recorded_iff check_a4b35057b5bb_44 e, outcome_independent check_a4b35057b5bb_44 e f⟩
example : tests check_a4b35057b5bb_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_2f5eb3d9452c_49 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_2f5eb3d9452c_49 (e : Evidence) (f : String → Fact) :
    ((review check_2f5eb3d9452c_49 e).1 = .recorded ↔
      check_2f5eb3d9452c_49.verbs ≠ [] ∧ e.scope check_2f5eb3d9452c_49.context = .yes ∧
      e.sameSubject check_2f5eb3d9452c_49.subject = .yes ∧
      ∀ v ∈ check_2f5eb3d9452c_49.verbs, e.measure v check_2f5eb3d9452c_49.subject = .yes) ∧
    review check_2f5eb3d9452c_49 {e with outcome := f} = ((review check_2f5eb3d9452c_49 e).1, f check_2f5eb3d9452c_49.subject) :=
  ⟨recorded_iff check_2f5eb3d9452c_49 e, outcome_independent check_2f5eb3d9452c_49 e f⟩
example : tests check_2f5eb3d9452c_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第六十八条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_2f5eb3d9452c_68 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_2f5eb3d9452c_68 (e : Evidence) (f : String → Fact) :
    ((review check_2f5eb3d9452c_68 e).1 = .recorded ↔
      check_2f5eb3d9452c_68.verbs ≠ [] ∧ e.scope check_2f5eb3d9452c_68.context = .yes ∧
      e.sameSubject check_2f5eb3d9452c_68.subject = .yes ∧
      ∀ v ∈ check_2f5eb3d9452c_68.verbs, e.measure v check_2f5eb3d9452c_68.subject = .yes) ∧
    review check_2f5eb3d9452c_68 {e with outcome := f} = ((review check_2f5eb3d9452c_68 e).1, f check_2f5eb3d9452c_68.subject) :=
  ⟨recorded_iff check_2f5eb3d9452c_68 e, outcome_independent check_2f5eb3d9452c_68 e f⟩
example : tests check_2f5eb3d9452c_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第八条（节选）　鼓励地方金融组织依法建立行业自律组织，发挥服务、协调和行业自律作用，引导地方金融组织合法经营，公平竞争。
工作措施与目标分列核对
-/
def check_c6df7d35eabf_8 : Rule :=
  ⟨"", ["鼓励"], "地方金融组织依法建立行业自律组织，发挥服务、协调和行业自律作用，引导地方金融组织合法经营，公平竞争"⟩
theorem rule_c6df7d35eabf_8 (e : Evidence) (f : String → Fact) :
    ((review check_c6df7d35eabf_8 e).1 = .recorded ↔
      check_c6df7d35eabf_8.verbs ≠ [] ∧ e.scope check_c6df7d35eabf_8.context = .yes ∧
      e.sameSubject check_c6df7d35eabf_8.subject = .yes ∧
      ∀ v ∈ check_c6df7d35eabf_8.verbs, e.measure v check_c6df7d35eabf_8.subject = .yes) ∧
    review check_c6df7d35eabf_8 {e with outcome := f} = ((review check_c6df7d35eabf_8 e).1, f check_c6df7d35eabf_8.subject) :=
  ⟨recorded_iff check_c6df7d35eabf_8 e, outcome_independent check_c6df7d35eabf_8 e f⟩
example : tests check_c6df7d35eabf_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第六条（节选）　本市实行有利于城市供水事业发展的政策，鼓励城市供水用水、节水科学技术研究，推广先进技术，提升用水效率，提高城市供水用水的现代化水平。
工作措施与目标分列核对
-/
def check_bbd99c4fbf77_6 : Rule :=
  ⟨"本市", ["实行"], "有利于城市供水事业发展的政策，鼓励城市供水用水、节水科学技术研究，推广先进技术，提升用水效率，提高城市供水用水的现代化水平"⟩
theorem rule_bbd99c4fbf77_6 (e : Evidence) (f : String → Fact) :
    ((review check_bbd99c4fbf77_6 e).1 = .recorded ↔
      check_bbd99c4fbf77_6.verbs ≠ [] ∧ e.scope check_bbd99c4fbf77_6.context = .yes ∧
      e.sameSubject check_bbd99c4fbf77_6.subject = .yes ∧
      ∀ v ∈ check_bbd99c4fbf77_6.verbs, e.measure v check_bbd99c4fbf77_6.subject = .yes) ∧
    review check_bbd99c4fbf77_6 {e with outcome := f} = ((review check_bbd99c4fbf77_6 e).1, f check_bbd99c4fbf77_6.subject) :=
  ⟨recorded_iff check_bbd99c4fbf77_6 e, outcome_independent check_bbd99c4fbf77_6 e f⟩
example : tests check_bbd99c4fbf77_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第二十六条（节选）　提倡公众绿色出行，优先选择公共交通、自行车、步行的出行方式，鼓励使用清洁能源机动车，减少机动车排放污染。
工作措施与目标分列核对
-/
def check_9a0d228dba15_26 : Rule :=
  ⟨"", ["提倡"], "公众绿色出行，优先选择公共交通、自行车、步行的出行方式，鼓励使用清洁能源机动车，减少机动车排放污染"⟩
theorem rule_9a0d228dba15_26 (e : Evidence) (f : String → Fact) :
    ((review check_9a0d228dba15_26 e).1 = .recorded ↔
      check_9a0d228dba15_26.verbs ≠ [] ∧ e.scope check_9a0d228dba15_26.context = .yes ∧
      e.sameSubject check_9a0d228dba15_26.subject = .yes ∧
      ∀ v ∈ check_9a0d228dba15_26.verbs, e.measure v check_9a0d228dba15_26.subject = .yes) ∧
    review check_9a0d228dba15_26 {e with outcome := f} = ((review check_9a0d228dba15_26 e).1, f check_9a0d228dba15_26.subject) :=
  ⟨recorded_iff check_9a0d228dba15_26 e, outcome_independent check_9a0d228dba15_26 e f⟩
example : tests check_9a0d228dba15_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第九条（节选）　本市加强对大运河文化遗产保护、传承和利用的宣传，积极推动社会力量广泛参与，讲好大运河文化故事，传播大运河承载的当代价值和时代精神。
工作措施与目标分列核对
-/
def check_3456a7933764_9 : Rule :=
  ⟨"本市", ["加强"], "对大运河文化遗产保护、传承和利用的宣传，积极推动社会力量广泛参与，讲好大运河文化故事，传播大运河承载的当代价值和时代精神"⟩
theorem rule_3456a7933764_9 (e : Evidence) (f : String → Fact) :
    ((review check_3456a7933764_9 e).1 = .recorded ↔
      check_3456a7933764_9.verbs ≠ [] ∧ e.scope check_3456a7933764_9.context = .yes ∧
      e.sameSubject check_3456a7933764_9.subject = .yes ∧
      ∀ v ∈ check_3456a7933764_9.verbs, e.measure v check_3456a7933764_9.subject = .yes) ∧
    review check_3456a7933764_9 {e with outcome := f} = ((review check_3456a7933764_9 e).1, f check_3456a7933764_9.subject) :=
  ⟨recorded_iff check_3456a7933764_9 e, outcome_independent check_3456a7933764_9 e f⟩
example : tests check_3456a7933764_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第七条（节选）　鼓励公民、法人、专业教育集团和其他组织，依法举办幼儿园或者以各种形式支持学前教育事业。
工作措施与目标分列核对
-/
def check_14e681cbdce0_7 : Rule :=
  ⟨"", ["鼓励"], "公民、法人、专业教育集团和其他组织，依法举办幼儿园或者以各种形式支持学前教育事业"⟩
theorem rule_14e681cbdce0_7 (e : Evidence) (f : String → Fact) :
    ((review check_14e681cbdce0_7 e).1 = .recorded ↔
      check_14e681cbdce0_7.verbs ≠ [] ∧ e.scope check_14e681cbdce0_7.context = .yes ∧
      e.sameSubject check_14e681cbdce0_7.subject = .yes ∧
      ∀ v ∈ check_14e681cbdce0_7.verbs, e.measure v check_14e681cbdce0_7.subject = .yes) ∧
    review check_14e681cbdce0_7 {e with outcome := f} = ((review check_14e681cbdce0_7 e).1, f check_14e681cbdce0_7.subject) :=
  ⟨recorded_iff check_14e681cbdce0_7 e, outcome_independent check_14e681cbdce0_7 e f⟩
example : tests check_14e681cbdce0_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第三十三条（节选）　市和区人民政府采取购买服务、减免租金、奖补结合、派驻公办教师等方式，引导和支持民办幼儿园提供普惠性服务。
工作措施与目标分列核对
-/
def check_14e681cbdce0_33 : Rule :=
  ⟨"市和区人民政府", ["采取"], "购买服务、减免租金、奖补结合、派驻公办教师等方式，引导和支持民办幼儿园提供普惠性服务"⟩
theorem rule_14e681cbdce0_33 (e : Evidence) (f : String → Fact) :
    ((review check_14e681cbdce0_33 e).1 = .recorded ↔
      check_14e681cbdce0_33.verbs ≠ [] ∧ e.scope check_14e681cbdce0_33.context = .yes ∧
      e.sameSubject check_14e681cbdce0_33.subject = .yes ∧
      ∀ v ∈ check_14e681cbdce0_33.verbs, e.measure v check_14e681cbdce0_33.subject = .yes) ∧
    review check_14e681cbdce0_33 {e with outcome := f} = ((review check_14e681cbdce0_33 e).1, f check_14e681cbdce0_33.subject) :=
  ⟨recorded_iff check_14e681cbdce0_33 e, outcome_independent check_14e681cbdce0_33 e f⟩
example : tests check_14e681cbdce0_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第二十九条（节选）　本市各级人民政府保障教师工资福利和社会保险待遇。
工作措施与目标分列核对
-/
def check_a5d0d9d206bc_29 : Rule :=
  ⟨"本市各级人民政府", ["保障"], "教师工资福利和社会保险待遇"⟩
theorem rule_a5d0d9d206bc_29 (e : Evidence) (f : String → Fact) :
    ((review check_a5d0d9d206bc_29 e).1 = .recorded ↔
      check_a5d0d9d206bc_29.verbs ≠ [] ∧ e.scope check_a5d0d9d206bc_29.context = .yes ∧
      e.sameSubject check_a5d0d9d206bc_29.subject = .yes ∧
      ∀ v ∈ check_a5d0d9d206bc_29.verbs, e.measure v check_a5d0d9d206bc_29.subject = .yes) ∧
    review check_a5d0d9d206bc_29 {e with outcome := f} = ((review check_a5d0d9d206bc_29 e).1, f check_a5d0d9d206bc_29.subject) :=
  ⟨recorded_iff check_a5d0d9d206bc_29 e, outcome_independent check_a5d0d9d206bc_29 e f⟩
example : tests check_a5d0d9d206bc_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第五条（节选）　工会加强对职工的思想政治引领，教育职工不断提高思想道德、技术业务和科学文化素质，建设有理想、有道德、有文化、有纪律的职工队伍。
工作措施与目标分列核对
-/
def check_e3ecc4fc9aeb_5 : Rule :=
  ⟨"工会", ["加强"], "对职工的思想政治引领，教育职工不断提高思想道德、技术业务和科学文化素质，建设有理想、有道德、有文化、有纪律的职工队伍"⟩
theorem rule_e3ecc4fc9aeb_5 (e : Evidence) (f : String → Fact) :
    ((review check_e3ecc4fc9aeb_5 e).1 = .recorded ↔
      check_e3ecc4fc9aeb_5.verbs ≠ [] ∧ e.scope check_e3ecc4fc9aeb_5.context = .yes ∧
      e.sameSubject check_e3ecc4fc9aeb_5.subject = .yes ∧
      ∀ v ∈ check_e3ecc4fc9aeb_5.verbs, e.measure v check_e3ecc4fc9aeb_5.subject = .yes) ∧
    review check_e3ecc4fc9aeb_5 {e with outcome := f} = ((review check_e3ecc4fc9aeb_5 e).1, f check_e3ecc4fc9aeb_5.subject) :=
  ⟨recorded_iff check_e3ecc4fc9aeb_5 e, outcome_independent check_e3ecc4fc9aeb_5 e f⟩
example : tests check_e3ecc4fc9aeb_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第七条（节选）　本市加强对工会法律法规及政策的宣传，营造维护职工合法权益、关心爱护职工群众、重视支持工会工作的氛围。
工作措施与目标分列核对
-/
def check_e3ecc4fc9aeb_7 : Rule :=
  ⟨"本市", ["加强"], "对工会法律法规及政策的宣传，营造维护职工合法权益、关心爱护职工群众、重视支持工会工作的氛围"⟩
theorem rule_e3ecc4fc9aeb_7 (e : Evidence) (f : String → Fact) :
    ((review check_e3ecc4fc9aeb_7 e).1 = .recorded ↔
      check_e3ecc4fc9aeb_7.verbs ≠ [] ∧ e.scope check_e3ecc4fc9aeb_7.context = .yes ∧
      e.sameSubject check_e3ecc4fc9aeb_7.subject = .yes ∧
      ∀ v ∈ check_e3ecc4fc9aeb_7.verbs, e.measure v check_e3ecc4fc9aeb_7.subject = .yes) ∧
    review check_e3ecc4fc9aeb_7 {e with outcome := f} = ((review check_e3ecc4fc9aeb_7 e).1, f check_e3ecc4fc9aeb_7.subject) :=
  ⟨recorded_iff check_e3ecc4fc9aeb_7 e, outcome_independent check_e3ecc4fc9aeb_7 e f⟩
example : tests check_e3ecc4fc9aeb_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第四十二条（节选）　鼓励推广使用高效、安全的种子生产技术和先进适用的种子生产机械，将种子生产机械纳入农机具购置补贴范围。
工作措施与目标分列核对
-/
def check_cde4d7109e23_42 : Rule :=
  ⟨"", ["鼓励"], "推广使用高效、安全的种子生产技术和先进适用的种子生产机械，将种子生产机械纳入农机具购置补贴范围"⟩
theorem rule_cde4d7109e23_42 (e : Evidence) (f : String → Fact) :
    ((review check_cde4d7109e23_42 e).1 = .recorded ↔
      check_cde4d7109e23_42.verbs ≠ [] ∧ e.scope check_cde4d7109e23_42.context = .yes ∧
      e.sameSubject check_cde4d7109e23_42.subject = .yes ∧
      ∀ v ∈ check_cde4d7109e23_42.verbs, e.measure v check_cde4d7109e23_42.subject = .yes) ∧
    review check_cde4d7109e23_42 {e with outcome := f} = ((review check_cde4d7109e23_42 e).1, f check_cde4d7109e23_42.subject) :=
  ⟨recorded_iff check_cde4d7109e23_42 e, outcome_independent check_cde4d7109e23_42 e f⟩
example : tests check_cde4d7109e23_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第八条（节选）　倡导有老年人、孕产妇、儿童、残疾人、慢性病患者、严重精神障碍患者的家庭为上述居民签订家庭医生服务协议。
工作措施与目标分列核对
-/
def check_6fb6a990c229_8 : Rule :=
  ⟨"", ["倡导"], "有老年人、孕产妇、儿童、残疾人、慢性病患者、严重精神障碍患者的家庭为上述居民签订家庭医生服务协议"⟩
theorem rule_6fb6a990c229_8 (e : Evidence) (f : String → Fact) :
    ((review check_6fb6a990c229_8 e).1 = .recorded ↔
      check_6fb6a990c229_8.verbs ≠ [] ∧ e.scope check_6fb6a990c229_8.context = .yes ∧
      e.sameSubject check_6fb6a990c229_8.subject = .yes ∧
      ∀ v ∈ check_6fb6a990c229_8.verbs, e.measure v check_6fb6a990c229_8.subject = .yes) ∧
    review check_6fb6a990c229_8 {e with outcome := f} = ((review check_6fb6a990c229_8 e).1, f check_6fb6a990c229_8.subject) :=
  ⟨recorded_iff check_6fb6a990c229_8 e, outcome_independent check_6fb6a990c229_8 e f⟩
example : tests check_6fb6a990c229_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第五条（节选）　本市鼓励社会力量支持帮助少数民族经济、文化、教育、卫生、体育等事业发展。
工作措施与目标分列核对
-/
def check_ff8bfe264e50_5 : Rule :=
  ⟨"本市", ["鼓励"], "社会力量支持帮助少数民族经济、文化、教育、卫生、体育等事业发展"⟩
theorem rule_ff8bfe264e50_5 (e : Evidence) (f : String → Fact) :
    ((review check_ff8bfe264e50_5 e).1 = .recorded ↔
      check_ff8bfe264e50_5.verbs ≠ [] ∧ e.scope check_ff8bfe264e50_5.context = .yes ∧
      e.sameSubject check_ff8bfe264e50_5.subject = .yes ∧
      ∀ v ∈ check_ff8bfe264e50_5.verbs, e.measure v check_ff8bfe264e50_5.subject = .yes) ∧
    review check_ff8bfe264e50_5 {e with outcome := f} = ((review check_ff8bfe264e50_5 e).1, f check_ff8bfe264e50_5.subject) :=
  ⟨recorded_iff check_ff8bfe264e50_5 e, outcome_independent check_ff8bfe264e50_5 e f⟩
example : tests check_ff8bfe264e50_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第四条（节选）　市和区人民政府建立促进就业工作协调机制，组织人力社保、发展改革、经济、商务、农业农村、建设、教育、交通、财政等部门和有关人民团体，定期召开联席会议，协调解决重大问题，推动全市促进就业工作。
工作措施与目标分列核对
-/
def check_afe5a4bb5fd6_4 : Rule :=
  ⟨"市和区人民政府", ["建立"], "促进就业工作协调机制，组织人力社保、发展改革、经济、商务、农业农村、建设、教育、交通、财政等部门和有关人民团体，定期召开联席会议，协调解决重大问题，推动全市促进就业工作"⟩
theorem rule_afe5a4bb5fd6_4 (e : Evidence) (f : String → Fact) :
    ((review check_afe5a4bb5fd6_4 e).1 = .recorded ↔
      check_afe5a4bb5fd6_4.verbs ≠ [] ∧ e.scope check_afe5a4bb5fd6_4.context = .yes ∧
      e.sameSubject check_afe5a4bb5fd6_4.subject = .yes ∧
      ∀ v ∈ check_afe5a4bb5fd6_4.verbs, e.measure v check_afe5a4bb5fd6_4.subject = .yes) ∧
    review check_afe5a4bb5fd6_4 {e with outcome := f} = ((review check_afe5a4bb5fd6_4 e).1, f check_afe5a4bb5fd6_4.subject) :=
  ⟨recorded_iff check_afe5a4bb5fd6_4 e, outcome_independent check_afe5a4bb5fd6_4 e f⟩
example : tests check_afe5a4bb5fd6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第三十九条（节选）　鼓励有关组织和单位依托社区服务设施、单位职工活动中心等建设志愿服务站，为志愿者开展志愿服务活动提供支持和帮助。
工作措施与目标分列核对
-/
def check_b53dc4842997_39 : Rule :=
  ⟨"", ["鼓励"], "有关组织和单位依托社区服务设施、单位职工活动中心等建设志愿服务站，为志愿者开展志愿服务活动提供支持和帮助"⟩
theorem rule_b53dc4842997_39 (e : Evidence) (f : String → Fact) :
    ((review check_b53dc4842997_39 e).1 = .recorded ↔
      check_b53dc4842997_39.verbs ≠ [] ∧ e.scope check_b53dc4842997_39.context = .yes ∧
      e.sameSubject check_b53dc4842997_39.subject = .yes ∧
      ∀ v ∈ check_b53dc4842997_39.verbs, e.measure v check_b53dc4842997_39.subject = .yes) ∧
    review check_b53dc4842997_39 {e with outcome := f} = ((review check_b53dc4842997_39 e).1, f check_b53dc4842997_39.subject) :=
  ⟨recorded_iff check_b53dc4842997_39 e, outcome_independent check_b53dc4842997_39 e f⟩
example : tests check_b53dc4842997_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第十六条（节选）　鼓励志愿者组织、其他组织和个人通过各种形式，参与控制吸烟工作或者为控制吸烟工作提供支持。
工作措施与目标分列核对
-/
def check_50f9571e3ab5_16 : Rule :=
  ⟨"", ["鼓励"], "志愿者组织、其他组织和个人通过各种形式，参与控制吸烟工作或者为控制吸烟工作提供支持"⟩
theorem rule_50f9571e3ab5_16 (e : Evidence) (f : String → Fact) :
    ((review check_50f9571e3ab5_16 e).1 = .recorded ↔
      check_50f9571e3ab5_16.verbs ≠ [] ∧ e.scope check_50f9571e3ab5_16.context = .yes ∧
      e.sameSubject check_50f9571e3ab5_16.subject = .yes ∧
      ∀ v ∈ check_50f9571e3ab5_16.verbs, e.measure v check_50f9571e3ab5_16.subject = .yes) ∧
    review check_50f9571e3ab5_16 {e with outcome := f} = ((review check_50f9571e3ab5_16 e).1, f check_50f9571e3ab5_16.subject) :=
  ⟨recorded_iff check_50f9571e3ab5_16 e, outcome_independent check_50f9571e3ab5_16 e f⟩
example : tests check_50f9571e3ab5_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第十五条（节选）　有关部门积极推动增加社会保障卡的业务应用功能，推进公共服务事项集成办理。
工作措施与目标分列核对
-/
def check_40bc20663135_15 : Rule :=
  ⟨"有关部门积极", ["推动"], "增加社会保障卡的业务应用功能，推进公共服务事项集成办理"⟩
theorem rule_40bc20663135_15 (e : Evidence) (f : String → Fact) :
    ((review check_40bc20663135_15 e).1 = .recorded ↔
      check_40bc20663135_15.verbs ≠ [] ∧ e.scope check_40bc20663135_15.context = .yes ∧
      e.sameSubject check_40bc20663135_15.subject = .yes ∧
      ∀ v ∈ check_40bc20663135_15.verbs, e.measure v check_40bc20663135_15.subject = .yes) ∧
    review check_40bc20663135_15 {e with outcome := f} = ((review check_40bc20663135_15 e).1, f check_40bc20663135_15.subject) :=
  ⟨recorded_iff check_40bc20663135_15 e, outcome_independent check_40bc20663135_15 e f⟩
example : tests check_40bc20663135_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第九条（节选）　本市推进整合港口资源，完善港区发展格局，科学划定港区边界，优化港区功能布局，促进专业化、规模化、现代化港区建设。
工作措施与目标分列核对
-/
def check_72f30b0c0fa3_9 : Rule :=
  ⟨"本市", ["推进"], "整合港口资源，完善港区发展格局，科学划定港区边界，优化港区功能布局，促进专业化、规模化、现代化港区建设"⟩
theorem rule_72f30b0c0fa3_9 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_9 e).1 = .recorded ↔
      check_72f30b0c0fa3_9.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_9.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_9.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_9.verbs, e.measure v check_72f30b0c0fa3_9.subject = .yes) ∧
    review check_72f30b0c0fa3_9 {e with outcome := f} = ((review check_72f30b0c0fa3_9 e).1, f check_72f30b0c0fa3_9.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_9 e, outcome_independent check_72f30b0c0fa3_9 e f⟩
example : tests check_72f30b0c0fa3_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第二十二条（节选）　本市加强绿色港口建设，推进碳达峰、碳中和工作，支持天津港建设零碳码头、低碳港区示范区。
工作措施与目标分列核对
-/
def check_72f30b0c0fa3_22 : Rule :=
  ⟨"本市", ["加强"], "绿色港口建设，推进碳达峰、碳中和工作，支持天津港建设零碳码头、低碳港区示范区"⟩
theorem rule_72f30b0c0fa3_22 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_22 e).1 = .recorded ↔
      check_72f30b0c0fa3_22.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_22.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_22.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_22.verbs, e.measure v check_72f30b0c0fa3_22.subject = .yes) ∧
    review check_72f30b0c0fa3_22 {e with outcome := f} = ((review check_72f30b0c0fa3_22 e).1, f check_72f30b0c0fa3_22.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_22 e, outcome_independent check_72f30b0c0fa3_22 e f⟩
example : tests check_72f30b0c0fa3_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第二十三条（节选）　本市鼓励使用清洁环保运输方式，支持港口经营人联合航运企业、铁路运输企业、物流企业优化港口集疏运作业，推动大宗货物集疏港运输向铁路、水运等方式转移。
工作措施与目标分列核对
-/
def check_72f30b0c0fa3_23 : Rule :=
  ⟨"本市", ["鼓励"], "使用清洁环保运输方式，支持港口经营人联合航运企业、铁路运输企业、物流企业优化港口集疏运作业，推动大宗货物集疏港运输向铁路、水运等方式转移"⟩
theorem rule_72f30b0c0fa3_23 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_23 e).1 = .recorded ↔
      check_72f30b0c0fa3_23.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_23.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_23.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_23.verbs, e.measure v check_72f30b0c0fa3_23.subject = .yes) ∧
    review check_72f30b0c0fa3_23 {e with outcome := f} = ((review check_72f30b0c0fa3_23 e).1, f check_72f30b0c0fa3_23.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_23 e, outcome_independent check_72f30b0c0fa3_23 e f⟩
example : tests check_72f30b0c0fa3_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第二十七条（节选）　本市推进航运服务城市发展，加强港口与城乡建设、产业发展布局的有效衔接，促进港城融合发展。
工作措施与目标分列核对
-/
def check_72f30b0c0fa3_27 : Rule :=
  ⟨"本市", ["推进"], "航运服务城市发展，加强港口与城乡建设、产业发展布局的有效衔接，促进港城融合发展"⟩
theorem rule_72f30b0c0fa3_27 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_27 e).1 = .recorded ↔
      check_72f30b0c0fa3_27.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_27.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_27.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_27.verbs, e.measure v check_72f30b0c0fa3_27.subject = .yes) ∧
    review check_72f30b0c0fa3_27 {e with outcome := f} = ((review check_72f30b0c0fa3_27 e).1, f check_72f30b0c0fa3_27.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_27 e, outcome_independent check_72f30b0c0fa3_27 e f⟩
example : tests check_72f30b0c0fa3_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第三十七条（节选）　本市支持航运法律服务业发展，鼓励法律服务机构开展国际交流，拓展航运法律服务领域，为相关企业、个人提供专业的航运法律服务。
工作措施与目标分列核对
-/
def check_72f30b0c0fa3_37 : Rule :=
  ⟨"本市", ["支持"], "航运法律服务业发展，鼓励法律服务机构开展国际交流，拓展航运法律服务领域，为相关企业、个人提供专业的航运法律服务"⟩
theorem rule_72f30b0c0fa3_37 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_37 e).1 = .recorded ↔
      check_72f30b0c0fa3_37.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_37.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_37.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_37.verbs, e.measure v check_72f30b0c0fa3_37.subject = .yes) ∧
    review check_72f30b0c0fa3_37 {e with outcome := f} = ((review check_72f30b0c0fa3_37 e).1, f check_72f30b0c0fa3_37.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_37 e, outcome_independent check_72f30b0c0fa3_37 e f⟩
example : tests check_72f30b0c0fa3_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第三十八条（节选）　本市持续优化口岸营商环境，简化港口经营许可办理流程，逐步推行普通货物港口经营许可告知承诺制。
工作措施与目标分列核对
-/
def check_72f30b0c0fa3_38 : Rule :=
  ⟨"本市持续", ["优化"], "口岸营商环境，简化港口经营许可办理流程，逐步推行普通货物港口经营许可告知承诺制"⟩
theorem rule_72f30b0c0fa3_38 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_38 e).1 = .recorded ↔
      check_72f30b0c0fa3_38.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_38.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_38.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_38.verbs, e.measure v check_72f30b0c0fa3_38.subject = .yes) ∧
    review check_72f30b0c0fa3_38 {e with outcome := f} = ((review check_72f30b0c0fa3_38 e).1, f check_72f30b0c0fa3_38.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_38 e, outcome_independent check_72f30b0c0fa3_38 e f⟩
example : tests check_72f30b0c0fa3_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第七条（节选）　鼓励自然人、法人和其他组织通过捐赠等方式支持文物保护事业，设立文物保护社会基金，专门用于文物保护。
工作措施与目标分列核对
-/
def check_1168d93fa383_7 : Rule :=
  ⟨"", ["鼓励"], "自然人、法人和其他组织通过捐赠等方式支持文物保护事业，设立文物保护社会基金，专门用于文物保护"⟩
theorem rule_1168d93fa383_7 (e : Evidence) (f : String → Fact) :
    ((review check_1168d93fa383_7 e).1 = .recorded ↔
      check_1168d93fa383_7.verbs ≠ [] ∧ e.scope check_1168d93fa383_7.context = .yes ∧
      e.sameSubject check_1168d93fa383_7.subject = .yes ∧
      ∀ v ∈ check_1168d93fa383_7.verbs, e.measure v check_1168d93fa383_7.subject = .yes) ∧
    review check_1168d93fa383_7 {e with outcome := f} = ((review check_1168d93fa383_7 e).1, f check_1168d93fa383_7.subject) :=
  ⟨recorded_iff check_1168d93fa383_7 e, outcome_independent check_1168d93fa383_7 e f⟩
example : tests check_1168d93fa383_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第三十一条（节选）　本市推进智慧旅游公共服务模式创新。
工作措施与目标分列核对
-/
def check_5945dc7423fb_31 : Rule :=
  ⟨"本市", ["推进"], "智慧旅游公共服务模式创新"⟩
theorem rule_5945dc7423fb_31 (e : Evidence) (f : String → Fact) :
    ((review check_5945dc7423fb_31 e).1 = .recorded ↔
      check_5945dc7423fb_31.verbs ≠ [] ∧ e.scope check_5945dc7423fb_31.context = .yes ∧
      e.sameSubject check_5945dc7423fb_31.subject = .yes ∧
      ∀ v ∈ check_5945dc7423fb_31.verbs, e.measure v check_5945dc7423fb_31.subject = .yes) ∧
    review check_5945dc7423fb_31 {e with outcome := f} = ((review check_5945dc7423fb_31 e).1, f check_5945dc7423fb_31.subject) :=
  ⟨recorded_iff check_5945dc7423fb_31 e, outcome_independent check_5945dc7423fb_31 e f⟩
example : tests check_5945dc7423fb_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第七条（节选）　本市鼓励无线电新技术、新产品、新业务的开发与应用，加强无线电技术在数字基础设施、技术创新、政务效率提升中的支撑作用，支持本市智慧港口建设和智能制造、智能网联汽车、低空经济等新兴产业发展，推动相关行业利用无线电技术进行产业升级，促进创新发展。
工作措施与目标分列核对
-/
def check_a9f4e770646b_7 : Rule :=
  ⟨"本市", ["鼓励"], "无线电新技术、新产品、新业务的开发与应用，加强无线电技术在数字基础设施、技术创新、政务效率提升中的支撑作用，支持本市智慧港口建设和智能制造、智能网联汽车、低空经济等新兴产业发展，推动相关行业利用无线电技术进行产业升级，促进创新发展"⟩
theorem rule_a9f4e770646b_7 (e : Evidence) (f : String → Fact) :
    ((review check_a9f4e770646b_7 e).1 = .recorded ↔
      check_a9f4e770646b_7.verbs ≠ [] ∧ e.scope check_a9f4e770646b_7.context = .yes ∧
      e.sameSubject check_a9f4e770646b_7.subject = .yes ∧
      ∀ v ∈ check_a9f4e770646b_7.verbs, e.measure v check_a9f4e770646b_7.subject = .yes) ∧
    review check_a9f4e770646b_7 {e with outcome := f} = ((review check_a9f4e770646b_7 e).1, f check_a9f4e770646b_7.subject) :=
  ⟨recorded_iff check_a9f4e770646b_7 e, outcome_independent check_a9f4e770646b_7 e f⟩
example : tests check_a9f4e770646b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第十四条（节选）　市无线电管理部门根据需要组织开展无线电频率使用评估，对无线电频率使用情况、使用率等进行检查。
工作措施与目标分列核对
-/
def check_a9f4e770646b_14 : Rule :=
  ⟨"市无线电管理部门根据需要", ["组织"], "开展无线电频率使用评估，对无线电频率使用情况、使用率等进行检查"⟩
theorem rule_a9f4e770646b_14 (e : Evidence) (f : String → Fact) :
    ((review check_a9f4e770646b_14 e).1 = .recorded ↔
      check_a9f4e770646b_14.verbs ≠ [] ∧ e.scope check_a9f4e770646b_14.context = .yes ∧
      e.sameSubject check_a9f4e770646b_14.subject = .yes ∧
      ∀ v ∈ check_a9f4e770646b_14.verbs, e.measure v check_a9f4e770646b_14.subject = .yes) ∧
    review check_a9f4e770646b_14 {e with outcome := f} = ((review check_a9f4e770646b_14 e).1, f check_a9f4e770646b_14.subject) :=
  ⟨recorded_iff check_a9f4e770646b_14 e, outcome_independent check_a9f4e770646b_14 e f⟩
example : tests check_a9f4e770646b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第三条（节选）　本市推进智慧交通、绿色交通建设，优化道路设置和运输结构，严格执行大气污染防治标准，加强机动车和非道路移动机械排放污染防治。
工作措施与目标分列核对
-/
def check_2f951d25b636_3 : Rule :=
  ⟨"本市", ["推进"], "智慧交通、绿色交通建设，优化道路设置和运输结构，严格执行大气污染防治标准，加强机动车和非道路移动机械排放污染防治"⟩
theorem rule_2f951d25b636_3 (e : Evidence) (f : String → Fact) :
    ((review check_2f951d25b636_3 e).1 = .recorded ↔
      check_2f951d25b636_3.verbs ≠ [] ∧ e.scope check_2f951d25b636_3.context = .yes ∧
      e.sameSubject check_2f951d25b636_3.subject = .yes ∧
      ∀ v ∈ check_2f951d25b636_3.verbs, e.measure v check_2f951d25b636_3.subject = .yes) ∧
    review check_2f951d25b636_3 {e with outcome := f} = ((review check_2f951d25b636_3 e).1, f check_2f951d25b636_3.subject) :=
  ⟨recorded_iff check_2f951d25b636_3 e, outcome_independent check_2f951d25b636_3 e f⟩
example : tests check_2f951d25b636_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第十条（节选）　本市统筹能源发展相关政策，引导树立绿色发展理念，推进发展清洁能源和新能源，逐步减少化石能源的消耗。
工作措施与目标分列核对
-/
def check_2f951d25b636_10 : Rule :=
  ⟨"本市", ["统筹"], "能源发展相关政策，引导树立绿色发展理念，推进发展清洁能源和新能源，逐步减少化石能源的消耗"⟩
theorem rule_2f951d25b636_10 (e : Evidence) (f : String → Fact) :
    ((review check_2f951d25b636_10 e).1 = .recorded ↔
      check_2f951d25b636_10.verbs ≠ [] ∧ e.scope check_2f951d25b636_10.context = .yes ∧
      e.sameSubject check_2f951d25b636_10.subject = .yes ∧
      ∀ v ∈ check_2f951d25b636_10.verbs, e.measure v check_2f951d25b636_10.subject = .yes) ∧
    review check_2f951d25b636_10 {e with outcome := f} = ((review check_2f951d25b636_10 e).1, f check_2f951d25b636_10.subject) :=
  ⟨recorded_iff check_2f951d25b636_10 e, outcome_independent check_2f951d25b636_10 e f⟩
example : tests check_2f951d25b636_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第十四条（节选）　本市优化道路规划和建设，加强交通精细化管理，改善道路交通状况，减少机动车怠速和低速行驶造成的污染。
工作措施与目标分列核对
-/
def check_2f951d25b636_14 : Rule :=
  ⟨"本市", ["优化"], "道路规划和建设，加强交通精细化管理，改善道路交通状况，减少机动车怠速和低速行驶造成的污染"⟩
theorem rule_2f951d25b636_14 (e : Evidence) (f : String → Fact) :
    ((review check_2f951d25b636_14 e).1 = .recorded ↔
      check_2f951d25b636_14.verbs ≠ [] ∧ e.scope check_2f951d25b636_14.context = .yes ∧
      e.sameSubject check_2f951d25b636_14.subject = .yes ∧
      ∀ v ∈ check_2f951d25b636_14.verbs, e.measure v check_2f951d25b636_14.subject = .yes) ∧
    review check_2f951d25b636_14 {e with outcome := f} = ((review check_2f951d25b636_14 e).1, f check_2f951d25b636_14.subject) :=
  ⟨recorded_iff check_2f951d25b636_14 e, outcome_independent check_2f951d25b636_14 e f⟩
example : tests check_2f951d25b636_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第九条（节选）　本市积极推动参与国际标准化活动，支持企业、社会团体和教育、科研机构等主导或者参与国际标准的研究制定，开展标准化对外合作交流，结合实际合理采用国际标准，推动相关国家和地区采用或者应用本市相关标准。
工作措施与目标分列核对
-/
def check_59b6e4cc1dc8_9 : Rule :=
  ⟨"本市积极", ["推动"], "参与国际标准化活动，支持企业、社会团体和教育、科研机构等主导或者参与国际标准的研究制定，开展标准化对外合作交流，结合实际合理采用国际标准，推动相关国家和地区采用或者应用本市相关标准"⟩
theorem rule_59b6e4cc1dc8_9 (e : Evidence) (f : String → Fact) :
    ((review check_59b6e4cc1dc8_9 e).1 = .recorded ↔
      check_59b6e4cc1dc8_9.verbs ≠ [] ∧ e.scope check_59b6e4cc1dc8_9.context = .yes ∧
      e.sameSubject check_59b6e4cc1dc8_9.subject = .yes ∧
      ∀ v ∈ check_59b6e4cc1dc8_9.verbs, e.measure v check_59b6e4cc1dc8_9.subject = .yes) ∧
    review check_59b6e4cc1dc8_9 {e with outcome := f} = ((review check_59b6e4cc1dc8_9 e).1, f check_59b6e4cc1dc8_9.subject) :=
  ⟨recorded_iff check_59b6e4cc1dc8_9 e, outcome_independent check_59b6e4cc1dc8_9 e f⟩
example : tests check_59b6e4cc1dc8_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第四十六条（节选）　档案主管部门推进档案数字资源共享利用工作，促进档案数字资源跨区域、跨层级、跨部门共享利用。
工作措施与目标分列核对
-/
def check_a01d2347a516_46 : Rule :=
  ⟨"档案主管部门", ["推进"], "档案数字资源共享利用工作，促进档案数字资源跨区域、跨层级、跨部门共享利用"⟩
theorem rule_a01d2347a516_46 (e : Evidence) (f : String → Fact) :
    ((review check_a01d2347a516_46 e).1 = .recorded ↔
      check_a01d2347a516_46.verbs ≠ [] ∧ e.scope check_a01d2347a516_46.context = .yes ∧
      e.sameSubject check_a01d2347a516_46.subject = .yes ∧
      ∀ v ∈ check_a01d2347a516_46.verbs, e.measure v check_a01d2347a516_46.subject = .yes) ∧
    review check_a01d2347a516_46 {e with outcome := f} = ((review check_a01d2347a516_46 e).1, f check_a01d2347a516_46.subject) :=
  ⟨recorded_iff check_a01d2347a516_46 e, outcome_independent check_a01d2347a516_46 e f⟩
example : tests check_a01d2347a516_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第二条（节选）　各级人民政府采取辅助方法和扶持措施，对残疾人给予特别扶助，减轻或者消除残疾影响和外界障碍，保障残疾人权利的实现。
工作措施与目标分列核对
-/
def check_f1feda06fcc4_2 : Rule :=
  ⟨"各级人民政府", ["采取"], "辅助方法和扶持措施，对残疾人给予特别扶助，减轻或者消除残疾影响和外界障碍，保障残疾人权利的实现"⟩
theorem rule_f1feda06fcc4_2 (e : Evidence) (f : String → Fact) :
    ((review check_f1feda06fcc4_2 e).1 = .recorded ↔
      check_f1feda06fcc4_2.verbs ≠ [] ∧ e.scope check_f1feda06fcc4_2.context = .yes ∧
      e.sameSubject check_f1feda06fcc4_2.subject = .yes ∧
      ∀ v ∈ check_f1feda06fcc4_2.verbs, e.measure v check_f1feda06fcc4_2.subject = .yes) ∧
    review check_f1feda06fcc4_2 {e with outcome := f} = ((review check_f1feda06fcc4_2 e).1, f check_f1feda06fcc4_2.subject) :=
  ⟨recorded_iff check_f1feda06fcc4_2 e, outcome_independent check_f1feda06fcc4_2 e f⟩
example : tests check_f1feda06fcc4_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第十二条（节选）　本市全面落实全国统一的市场准入负面清单制度。
工作措施与目标分列核对
-/
def check_faf73ea8e947_12 : Rule :=
  ⟨"本市全面", ["落实"], "全国统一的市场准入负面清单制度"⟩
theorem rule_faf73ea8e947_12 (e : Evidence) (f : String → Fact) :
    ((review check_faf73ea8e947_12 e).1 = .recorded ↔
      check_faf73ea8e947_12.verbs ≠ [] ∧ e.scope check_faf73ea8e947_12.context = .yes ∧
      e.sameSubject check_faf73ea8e947_12.subject = .yes ∧
      ∀ v ∈ check_faf73ea8e947_12.verbs, e.measure v check_faf73ea8e947_12.subject = .yes) ∧
    review check_faf73ea8e947_12 {e with outcome := f} = ((review check_faf73ea8e947_12 e).1, f check_faf73ea8e947_12.subject) :=
  ⟨recorded_iff check_faf73ea8e947_12 e, outcome_independent check_faf73ea8e947_12 e f⟩
example : tests check_faf73ea8e947_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第十五条（节选）　本市保障民营经济组织依法平等使用资金、技术、人力资源、数据、土地以及其他自然资源等各类生产要素和公共服务资源，依法平等适用国家和本市支持发展的政策。
工作措施与目标分列核对
-/
def check_faf73ea8e947_15 : Rule :=
  ⟨"本市", ["保障"], "民营经济组织依法平等使用资金、技术、人力资源、数据、土地以及其他自然资源等各类生产要素和公共服务资源，依法平等适用国家和本市支持发展的政策"⟩
theorem rule_faf73ea8e947_15 (e : Evidence) (f : String → Fact) :
    ((review check_faf73ea8e947_15 e).1 = .recorded ↔
      check_faf73ea8e947_15.verbs ≠ [] ∧ e.scope check_faf73ea8e947_15.context = .yes ∧
      e.sameSubject check_faf73ea8e947_15.subject = .yes ∧
      ∀ v ∈ check_faf73ea8e947_15.verbs, e.measure v check_faf73ea8e947_15.subject = .yes) ∧
    review check_faf73ea8e947_15 {e with outcome := f} = ((review check_faf73ea8e947_15 e).1, f check_faf73ea8e947_15.subject) :=
  ⟨recorded_iff check_faf73ea8e947_15 e, outcome_independent check_faf73ea8e947_15 e f⟩
example : tests check_faf73ea8e947_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第七十六条（节选）　司法行政部门组织协调律师、公证、司法鉴定、基层法律服务、人民调解、商事调解、仲裁等相关机构和法律咨询专家，参与涉及民营经济组织纠纷的化解，为民营经济组织提供有针对性的法律服务。
工作措施与目标分列核对
-/
def check_faf73ea8e947_76 : Rule :=
  ⟨"司法行政部门", ["组织"], "协调律师、公证、司法鉴定、基层法律服务、人民调解、商事调解、仲裁等相关机构和法律咨询专家，参与涉及民营经济组织纠纷的化解，为民营经济组织提供有针对性的法律服务"⟩
theorem rule_faf73ea8e947_76 (e : Evidence) (f : String → Fact) :
    ((review check_faf73ea8e947_76 e).1 = .recorded ↔
      check_faf73ea8e947_76.verbs ≠ [] ∧ e.scope check_faf73ea8e947_76.context = .yes ∧
      e.sameSubject check_faf73ea8e947_76.subject = .yes ∧
      ∀ v ∈ check_faf73ea8e947_76.verbs, e.measure v check_faf73ea8e947_76.subject = .yes) ∧
    review check_faf73ea8e947_76 {e with outcome := f} = ((review check_faf73ea8e947_76 e).1, f check_faf73ea8e947_76.subject) :=
  ⟨recorded_iff check_faf73ea8e947_76 e, outcome_independent check_faf73ea8e947_76 e f⟩
example : tests check_faf73ea8e947_76 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第十八条（节选）　本市加强气候资源保护，有序开展适应气候变化行动，提升自然生态系统和经济社会系统气候韧性，促进韧性城市建设。
工作措施与目标分列核对
-/
def check_b1d0296d60e2_18 : Rule :=
  ⟨"本市", ["加强"], "气候资源保护，有序开展适应气候变化行动，提升自然生态系统和经济社会系统气候韧性，促进韧性城市建设"⟩
theorem rule_b1d0296d60e2_18 (e : Evidence) (f : String → Fact) :
    ((review check_b1d0296d60e2_18 e).1 = .recorded ↔
      check_b1d0296d60e2_18.verbs ≠ [] ∧ e.scope check_b1d0296d60e2_18.context = .yes ∧
      e.sameSubject check_b1d0296d60e2_18.subject = .yes ∧
      ∀ v ∈ check_b1d0296d60e2_18.verbs, e.measure v check_b1d0296d60e2_18.subject = .yes) ∧
    review check_b1d0296d60e2_18 {e with outcome := f} = ((review check_b1d0296d60e2_18 e).1, f check_b1d0296d60e2_18.subject) :=
  ⟨recorded_iff check_b1d0296d60e2_18 e, outcome_independent check_b1d0296d60e2_18 e f⟩
example : tests check_b1d0296d60e2_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第七条（节选）　本市建立市、区、乡镇（街道）、村四级河长制、湖长制，分级分段组织领导河流、湖泊、湿地、坑塘的水污染防治、水环境治理、水生态修复、水资源保护和水域岸线管理等工作。
工作措施与目标分列核对
-/
def check_6796228f520e_7 : Rule :=
  ⟨"本市", ["建立"], "市、区、乡镇（街道）、村四级河长制、湖长制，分级分段组织领导河流、湖泊、湿地、坑塘的水污染防治、水环境治理、水生态修复、水资源保护和水域岸线管理等工作"⟩
theorem rule_6796228f520e_7 (e : Evidence) (f : String → Fact) :
    ((review check_6796228f520e_7 e).1 = .recorded ↔
      check_6796228f520e_7.verbs ≠ [] ∧ e.scope check_6796228f520e_7.context = .yes ∧
      e.sameSubject check_6796228f520e_7.subject = .yes ∧
      ∀ v ∈ check_6796228f520e_7.verbs, e.measure v check_6796228f520e_7.subject = .yes) ∧
    review check_6796228f520e_7 {e with outcome := f} = ((review check_6796228f520e_7 e).1, f check_6796228f520e_7.subject) :=
  ⟨recorded_iff check_6796228f520e_7 e, outcome_independent check_6796228f520e_7 e f⟩
example : tests check_6796228f520e_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第九条（节选）　鼓励支持水污染防治科学技术研究，推广应用先进的水污染防治和节水技术、设备，实施水生态修复，鼓励支持海水淡化和再生水利用。
工作措施与目标分列核对
-/
def check_6796228f520e_9 : Rule :=
  ⟨"", ["鼓励"], "支持水污染防治科学技术研究，推广应用先进的水污染防治和节水技术、设备，实施水生态修复，鼓励支持海水淡化和再生水利用"⟩
theorem rule_6796228f520e_9 (e : Evidence) (f : String → Fact) :
    ((review check_6796228f520e_9 e).1 = .recorded ↔
      check_6796228f520e_9.verbs ≠ [] ∧ e.scope check_6796228f520e_9.context = .yes ∧
      e.sameSubject check_6796228f520e_9.subject = .yes ∧
      ∀ v ∈ check_6796228f520e_9.verbs, e.measure v check_6796228f520e_9.subject = .yes) ∧
    review check_6796228f520e_9 {e with outcome := f} = ((review check_6796228f520e_9 e).1, f check_6796228f520e_9.subject) :=
  ⟨recorded_iff check_6796228f520e_9 e, outcome_independent check_6796228f520e_9 e f⟩
example : tests check_6796228f520e_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第三十四条（节选）　本市加强对永定河流域水资源利用的管理，强化农业节水增效、工业节水减排和城镇节水降损措施，鼓励、推广使用先进节水技术，鼓励节水型生产、生活方式，推动水资源节约集约利用。
工作措施与目标分列核对
-/
def check_1565e1b7abde_34 : Rule :=
  ⟨"本市", ["加强"], "对永定河流域水资源利用的管理，强化农业节水增效、工业节水减排和城镇节水降损措施，鼓励、推广使用先进节水技术，鼓励节水型生产、生活方式，推动水资源节约集约利用"⟩
theorem rule_1565e1b7abde_34 (e : Evidence) (f : String → Fact) :
    ((review check_1565e1b7abde_34 e).1 = .recorded ↔
      check_1565e1b7abde_34.verbs ≠ [] ∧ e.scope check_1565e1b7abde_34.context = .yes ∧
      e.sameSubject check_1565e1b7abde_34.subject = .yes ∧
      ∀ v ∈ check_1565e1b7abde_34.verbs, e.measure v check_1565e1b7abde_34.subject = .yes) ∧
    review check_1565e1b7abde_34 {e with outcome := f} = ((review check_1565e1b7abde_34 e).1, f check_1565e1b7abde_34.subject) :=
  ⟨recorded_iff check_1565e1b7abde_34 e, outcome_independent check_1565e1b7abde_34 e f⟩
example : tests check_1565e1b7abde_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第五十七条（节选）　本市加强对燃气经营企业的信用监管，将相关信息纳入信用信息共享平台，依法实施守信激励和失信惩戒。
工作措施与目标分列核对
-/
def check_df29656f29ec_57 : Rule :=
  ⟨"本市", ["加强"], "对燃气经营企业的信用监管，将相关信息纳入信用信息共享平台，依法实施守信激励和失信惩戒"⟩
theorem rule_df29656f29ec_57 (e : Evidence) (f : String → Fact) :
    ((review check_df29656f29ec_57 e).1 = .recorded ↔
      check_df29656f29ec_57.verbs ≠ [] ∧ e.scope check_df29656f29ec_57.context = .yes ∧
      e.sameSubject check_df29656f29ec_57.subject = .yes ∧
      ∀ v ∈ check_df29656f29ec_57.verbs, e.measure v check_df29656f29ec_57.subject = .yes) ∧
    review check_df29656f29ec_57 {e with outcome := f} = ((review check_df29656f29ec_57 e).1, f check_df29656f29ec_57.subject) :=
  ⟨recorded_iff check_df29656f29ec_57 e, outcome_independent check_df29656f29ec_57 e f⟩
example : tests check_df29656f29ec_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第十五条（节选）　倡导和促进家庭生态文明教育，鼓励形成节约资源、绿色消费、绿色出行的行为习惯，树立崇尚生态文明、践行绿色生活的良好家风。
两项措施逐项核对
-/
def check_23eba352c589_15 : Rule :=
  ⟨"", ["倡导", "促进"], "家庭生态文明教育，鼓励形成节约资源、绿色消费、绿色出行的行为习惯，树立崇尚生态文明、践行绿色生活的良好家风"⟩
theorem rule_23eba352c589_15 (e : Evidence) (f : String → Fact) :
    ((review check_23eba352c589_15 e).1 = .recorded ↔
      check_23eba352c589_15.verbs ≠ [] ∧ e.scope check_23eba352c589_15.context = .yes ∧
      e.sameSubject check_23eba352c589_15.subject = .yes ∧
      ∀ v ∈ check_23eba352c589_15.verbs, e.measure v check_23eba352c589_15.subject = .yes) ∧
    review check_23eba352c589_15 {e with outcome := f} = ((review check_23eba352c589_15 e).1, f check_23eba352c589_15.subject) :=
  ⟨recorded_iff check_23eba352c589_15 e, outcome_independent check_23eba352c589_15 e f⟩
example : tests check_23eba352c589_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第八条（节选）　支持和推进生态环境保护科学技术研究、开发和应用，鼓励生态环境保护产业发展，加强生态环境保护信息化建设，提高生态环境保护科学技术水平。
两项措施逐项核对
-/
def check_bff3b40f8659_8 : Rule :=
  ⟨"", ["支持", "推进"], "生态环境保护科学技术研究、开发和应用，鼓励生态环境保护产业发展，加强生态环境保护信息化建设，提高生态环境保护科学技术水平"⟩
theorem rule_bff3b40f8659_8 (e : Evidence) (f : String → Fact) :
    ((review check_bff3b40f8659_8 e).1 = .recorded ↔
      check_bff3b40f8659_8.verbs ≠ [] ∧ e.scope check_bff3b40f8659_8.context = .yes ∧
      e.sameSubject check_bff3b40f8659_8.subject = .yes ∧
      ∀ v ∈ check_bff3b40f8659_8.verbs, e.measure v check_bff3b40f8659_8.subject = .yes) ∧
    review check_bff3b40f8659_8 {e with outcome := f} = ((review check_bff3b40f8659_8 e).1, f check_bff3b40f8659_8.subject) :=
  ⟨recorded_iff check_bff3b40f8659_8 e, outcome_independent check_bff3b40f8659_8 e f⟩
example : tests check_bff3b40f8659_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第三十六条（节选）　本市采取财政、价格、政府采购等方面的政策和措施，鼓励和支持企业对产品设计、原材料采购、制造、包装、销售、物流、回收和再利用等环节实施绿色改造，提高资源、能源利用效率，提升全产业链的污染预防和控制水平。
工作措施与目标分列核对
-/
def check_bff3b40f8659_36 : Rule :=
  ⟨"本市", ["采取"], "财政、价格、政府采购等方面的政策和措施，鼓励和支持企业对产品设计、原材料采购、制造、包装、销售、物流、回收和再利用等环节实施绿色改造，提高资源、能源利用效率，提升全产业链的污染预防和控制水平"⟩
theorem rule_bff3b40f8659_36 (e : Evidence) (f : String → Fact) :
    ((review check_bff3b40f8659_36 e).1 = .recorded ↔
      check_bff3b40f8659_36.verbs ≠ [] ∧ e.scope check_bff3b40f8659_36.context = .yes ∧
      e.sameSubject check_bff3b40f8659_36.subject = .yes ∧
      ∀ v ∈ check_bff3b40f8659_36.verbs, e.measure v check_bff3b40f8659_36.subject = .yes) ∧
    review check_bff3b40f8659_36 {e with outcome := f} = ((review check_bff3b40f8659_36 e).1, f check_bff3b40f8659_36.subject) :=
  ⟨recorded_iff check_bff3b40f8659_36 e, outcome_independent check_bff3b40f8659_36 e f⟩
example : tests check_bff3b40f8659_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第二十五条（节选）　本市实行生活垃圾分类投放管理责任人制度。
工作措施与目标分列核对
-/
def check_97e8557f0368_25 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人制度"⟩
theorem rule_97e8557f0368_25 (e : Evidence) (f : String → Fact) :
    ((review check_97e8557f0368_25 e).1 = .recorded ↔
      check_97e8557f0368_25.verbs ≠ [] ∧ e.scope check_97e8557f0368_25.context = .yes ∧
      e.sameSubject check_97e8557f0368_25.subject = .yes ∧
      ∀ v ∈ check_97e8557f0368_25.verbs, e.measure v check_97e8557f0368_25.subject = .yes) ∧
    review check_97e8557f0368_25 {e with outcome := f} = ((review check_97e8557f0368_25 e).1, f check_97e8557f0368_25.subject) :=
  ⟨recorded_iff check_97e8557f0368_25 e, outcome_independent check_97e8557f0368_25 e f⟩
example : tests check_97e8557f0368_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第四十六条（节选）　本市加强矛盾纠纷化解信息化建设，运用大数据、人工智能等信息化技术，完善纵向贯通、横向集成、共享共用、安全可靠的社会矛盾纠纷调处化解平台，推动与公共法律服务、诉讼服务、市民热线、智慧信访等信息化平台的信息共享。
工作措施与目标分列核对
-/
def check_2aa8d306f41a_46 : Rule :=
  ⟨"本市", ["加强"], "矛盾纠纷化解信息化建设，运用大数据、人工智能等信息化技术，完善纵向贯通、横向集成、共享共用、安全可靠的社会矛盾纠纷调处化解平台，推动与公共法律服务、诉讼服务、市民热线、智慧信访等信息化平台的信息共享"⟩
theorem rule_2aa8d306f41a_46 (e : Evidence) (f : String → Fact) :
    ((review check_2aa8d306f41a_46 e).1 = .recorded ↔
      check_2aa8d306f41a_46.verbs ≠ [] ∧ e.scope check_2aa8d306f41a_46.context = .yes ∧
      e.sameSubject check_2aa8d306f41a_46.subject = .yes ∧
      ∀ v ∈ check_2aa8d306f41a_46.verbs, e.measure v check_2aa8d306f41a_46.subject = .yes) ∧
    review check_2aa8d306f41a_46 {e with outcome := f} = ((review check_2aa8d306f41a_46 e).1, f check_2aa8d306f41a_46.subject) :=
  ⟨recorded_iff check_2aa8d306f41a_46 e, outcome_independent check_2aa8d306f41a_46 e f⟩
example : tests check_2aa8d306f41a_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第三十五条（节选）　本市加强对管道企业的信用监管，将相关信息纳入信用信息共享平台，依法实施守信激励和失信惩戒。
工作措施与目标分列核对
-/
def check_90dd59f693af_35 : Rule :=
  ⟨"本市", ["加强"], "对管道企业的信用监管，将相关信息纳入信用信息共享平台，依法实施守信激励和失信惩戒"⟩
theorem rule_90dd59f693af_35 (e : Evidence) (f : String → Fact) :
    ((review check_90dd59f693af_35 e).1 = .recorded ↔
      check_90dd59f693af_35.verbs ≠ [] ∧ e.scope check_90dd59f693af_35.context = .yes ∧
      e.sameSubject check_90dd59f693af_35.subject = .yes ∧
      ∀ v ∈ check_90dd59f693af_35.verbs, e.measure v check_90dd59f693af_35.subject = .yes) ∧
    review check_90dd59f693af_35 {e with outcome := f} = ((review check_90dd59f693af_35 e).1, f check_90dd59f693af_35.subject) :=
  ⟨recorded_iff check_90dd59f693af_35 e, outcome_independent check_90dd59f693af_35 e f⟩
example : tests check_90dd59f693af_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第三十四条（节选）　本市倡导绿色低碳生活，反对奢侈浪费，引导和鼓励绿色健康的消费模式和生活方式，开展绿色生活创建活动，营造绿色低碳生活新时尚。
工作措施与目标分列核对
-/
def check_c4127df071bb_34 : Rule :=
  ⟨"本市", ["倡导"], "绿色低碳生活，反对奢侈浪费，引导和鼓励绿色健康的消费模式和生活方式，开展绿色生活创建活动，营造绿色低碳生活新时尚"⟩
theorem rule_c4127df071bb_34 (e : Evidence) (f : String → Fact) :
    ((review check_c4127df071bb_34 e).1 = .recorded ↔
      check_c4127df071bb_34.verbs ≠ [] ∧ e.scope check_c4127df071bb_34.context = .yes ∧
      e.sameSubject check_c4127df071bb_34.subject = .yes ∧
      ∀ v ∈ check_c4127df071bb_34.verbs, e.measure v check_c4127df071bb_34.subject = .yes) ∧
    review check_c4127df071bb_34 {e with outcome := f} = ((review check_c4127df071bb_34 e).1, f check_c4127df071bb_34.subject) :=
  ⟨recorded_iff check_c4127df071bb_34 e, outcome_independent check_c4127df071bb_34 e f⟩
example : tests check_c4127df071bb_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第三十七条（节选）　本市提倡绿色出行，加强绿色出行基础设施建设，鼓励和引导公众优先选择公共交通、自行车、步行等环保、低碳出行方式。
工作措施与目标分列核对
-/
def check_c4127df071bb_37 : Rule :=
  ⟨"本市", ["提倡"], "绿色出行，加强绿色出行基础设施建设，鼓励和引导公众优先选择公共交通、自行车、步行等环保、低碳出行方式"⟩
theorem rule_c4127df071bb_37 (e : Evidence) (f : String → Fact) :
    ((review check_c4127df071bb_37 e).1 = .recorded ↔
      check_c4127df071bb_37.verbs ≠ [] ∧ e.scope check_c4127df071bb_37.context = .yes ∧
      e.sameSubject check_c4127df071bb_37.subject = .yes ∧
      ∀ v ∈ check_c4127df071bb_37.verbs, e.measure v check_c4127df071bb_37.subject = .yes) ∧
    review check_c4127df071bb_37 {e with outcome := f} = ((review check_c4127df071bb_37 e).1, f check_c4127df071bb_37.subject) :=
  ⟨recorded_iff check_c4127df071bb_37 e, outcome_independent check_c4127df071bb_37 e f⟩
example : tests check_c4127df071bb_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第五十七条（节选）　本市加强土壤生态系统的保护，强化农用地的保护和管理，采取科学合理的措施，增强土壤碳汇能力。
工作措施与目标分列核对
-/
def check_c4127df071bb_57 : Rule :=
  ⟨"本市", ["加强"], "土壤生态系统的保护，强化农用地的保护和管理，采取科学合理的措施，增强土壤碳汇能力"⟩
theorem rule_c4127df071bb_57 (e : Evidence) (f : String → Fact) :
    ((review check_c4127df071bb_57 e).1 = .recorded ↔
      check_c4127df071bb_57.verbs ≠ [] ∧ e.scope check_c4127df071bb_57.context = .yes ∧
      e.sameSubject check_c4127df071bb_57.subject = .yes ∧
      ∀ v ∈ check_c4127df071bb_57.verbs, e.measure v check_c4127df071bb_57.subject = .yes) ∧
    review check_c4127df071bb_57 {e with outcome := f} = ((review check_c4127df071bb_57 e).1, f check_c4127df071bb_57.subject) :=
  ⟨recorded_iff check_c4127df071bb_57 e, outcome_independent check_c4127df071bb_57 e f⟩
example : tests check_c4127df071bb_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第六十三条（节选）　鼓励开展碳捕集、利用和封存技术的研发、示范和产业化应用，鼓励火电、钢铁、石化等企业开展碳捕集、利用技术改造。
工作措施与目标分列核对
-/
def check_c4127df071bb_63 : Rule :=
  ⟨"", ["鼓励"], "开展碳捕集、利用和封存技术的研发、示范和产业化应用，鼓励火电、钢铁、石化等企业开展碳捕集、利用技术改造"⟩
theorem rule_c4127df071bb_63 (e : Evidence) (f : String → Fact) :
    ((review check_c4127df071bb_63 e).1 = .recorded ↔
      check_c4127df071bb_63.verbs ≠ [] ∧ e.scope check_c4127df071bb_63.context = .yes ∧
      e.sameSubject check_c4127df071bb_63.subject = .yes ∧
      ∀ v ∈ check_c4127df071bb_63.verbs, e.measure v check_c4127df071bb_63.subject = .yes) ∧
    review check_c4127df071bb_63 {e with outcome := f} = ((review check_c4127df071bb_63 e).1, f check_c4127df071bb_63.subject) :=
  ⟨recorded_iff check_c4127df071bb_63 e, outcome_independent check_c4127df071bb_63 e f⟩
example : tests check_c4127df071bb_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第六十五条（节选）　支持科研机构、高等院校和企业等单位培养碳达峰、碳中和相关专业人才，鼓励引进绿色低碳领域高端人才，推进人才培养和交流平台建设。
工作措施与目标分列核对
-/
def check_c4127df071bb_65 : Rule :=
  ⟨"", ["支持"], "科研机构、高等院校和企业等单位培养碳达峰、碳中和相关专业人才，鼓励引进绿色低碳领域高端人才，推进人才培养和交流平台建设"⟩
theorem rule_c4127df071bb_65 (e : Evidence) (f : String → Fact) :
    ((review check_c4127df071bb_65 e).1 = .recorded ↔
      check_c4127df071bb_65.verbs ≠ [] ∧ e.scope check_c4127df071bb_65.context = .yes ∧
      e.sameSubject check_c4127df071bb_65.subject = .yes ∧
      ∀ v ∈ check_c4127df071bb_65.verbs, e.measure v check_c4127df071bb_65.subject = .yes) ∧
    review check_c4127df071bb_65 {e with outcome := f} = ((review check_c4127df071bb_65 e).1, f check_c4127df071bb_65.subject) :=
  ⟨recorded_iff check_c4127df071bb_65 e, outcome_independent check_c4127df071bb_65 e f⟩
example : tests check_c4127df071bb_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第五十三条（节选）　本市推动高等院校、科研机构、企业开展产学研合作，建设集教学培训、研发孵化于一体的信用产业发展模式，促进人才培养、技术创新、产业发展的深度融合。
工作措施与目标分列核对
-/
def check_3f085cebdfae_53 : Rule :=
  ⟨"本市", ["推动"], "高等院校、科研机构、企业开展产学研合作，建设集教学培训、研发孵化于一体的信用产业发展模式，促进人才培养、技术创新、产业发展的深度融合"⟩
theorem rule_3f085cebdfae_53 (e : Evidence) (f : String → Fact) :
    ((review check_3f085cebdfae_53 e).1 = .recorded ↔
      check_3f085cebdfae_53.verbs ≠ [] ∧ e.scope check_3f085cebdfae_53.context = .yes ∧
      e.sameSubject check_3f085cebdfae_53.subject = .yes ∧
      ∀ v ∈ check_3f085cebdfae_53.verbs, e.measure v check_3f085cebdfae_53.subject = .yes) ∧
    review check_3f085cebdfae_53 {e with outcome := f} = ((review check_3f085cebdfae_53 e).1, f check_3f085cebdfae_53.subject) :=
  ⟨recorded_iff check_3f085cebdfae_53 e, outcome_independent check_3f085cebdfae_53 e f⟩
example : tests check_3f085cebdfae_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第二十条（节选）　本市加强大学科技园、产业技术研究院、科技成果转移转化示范区等成果转化产业化载体建设，加速科技成果向现实生产力转化。
工作措施与目标分列核对
-/
def check_31d3ab42cd18_20 : Rule :=
  ⟨"本市", ["加强"], "大学科技园、产业技术研究院、科技成果转移转化示范区等成果转化产业化载体建设，加速科技成果向现实生产力转化"⟩
theorem rule_31d3ab42cd18_20 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_20 e).1 = .recorded ↔
      check_31d3ab42cd18_20.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_20.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_20.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_20.verbs, e.measure v check_31d3ab42cd18_20.subject = .yes) ∧
    review check_31d3ab42cd18_20 {e with outcome := f} = ((review check_31d3ab42cd18_20 e).1, f check_31d3ab42cd18_20.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_20 e, outcome_independent check_31d3ab42cd18_20 e f⟩
example : tests check_31d3ab42cd18_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第三十四条（节选）　本市支持国内外科学技术研究开发机构、企业在本市建立科学技术研究开发机构和转化基地，鼓励国内外科技行业协会、学会、标准化技术委员会以及相关组织来津建立机构。
工作措施与目标分列核对
-/
def check_31d3ab42cd18_34 : Rule :=
  ⟨"本市", ["支持"], "国内外科学技术研究开发机构、企业在本市建立科学技术研究开发机构和转化基地，鼓励国内外科技行业协会、学会、标准化技术委员会以及相关组织来津建立机构"⟩
theorem rule_31d3ab42cd18_34 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_34 e).1 = .recorded ↔
      check_31d3ab42cd18_34.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_34.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_34.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_34.verbs, e.measure v check_31d3ab42cd18_34.subject = .yes) ∧
    review check_31d3ab42cd18_34 {e with outcome := f} = ((review check_31d3ab42cd18_34 e).1, f check_31d3ab42cd18_34.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_34 e, outcome_independent check_31d3ab42cd18_34 e f⟩
example : tests check_31d3ab42cd18_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第三十五条（节选）　本市完善利用财政性资金设立的科学技术研究开发机构的评估制度，评估结果作为机构设立、支持、调整、终止的依据。
工作措施与目标分列核对
-/
def check_31d3ab42cd18_35 : Rule :=
  ⟨"本市", ["完善"], "利用财政性资金设立的科学技术研究开发机构的评估制度，评估结果作为机构设立、支持、调整、终止的依据"⟩
theorem rule_31d3ab42cd18_35 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_35 e).1 = .recorded ↔
      check_31d3ab42cd18_35.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_35.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_35.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_35.verbs, e.measure v check_31d3ab42cd18_35.subject = .yes) ∧
    review check_31d3ab42cd18_35 {e with outcome := f} = ((review check_31d3ab42cd18_35 e).1, f check_31d3ab42cd18_35.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_35 e, outcome_independent check_31d3ab42cd18_35 e f⟩
example : tests check_31d3ab42cd18_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第四十七条（节选）　本市鼓励科学技术人员自由探索、勇于承担风险，营造鼓励创新、宽容失败的良好氛围。
工作措施与目标分列核对
-/
def check_31d3ab42cd18_47 : Rule :=
  ⟨"本市", ["鼓励"], "科学技术人员自由探索、勇于承担风险，营造鼓励创新、宽容失败的良好氛围"⟩
theorem rule_31d3ab42cd18_47 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_47 e).1 = .recorded ↔
      check_31d3ab42cd18_47.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_47.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_47.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_47.verbs, e.measure v check_31d3ab42cd18_47.subject = .yes) ∧
    review check_31d3ab42cd18_47 {e with outcome := f} = ((review check_31d3ab42cd18_47 e).1, f check_31d3ab42cd18_47.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_47 e, outcome_independent check_31d3ab42cd18_47 e f⟩
example : tests check_31d3ab42cd18_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第五十一条（节选）　本市发挥先进制造研发基地优势，推动天津研发转化优势与北京创新资源紧密衔接，支持和推动共建产业技术联盟、产业技术创新平台和公共服务平台，承接北京基础研究和原创成果在本市应用转化。
工作措施与目标分列核对
-/
def check_31d3ab42cd18_51 : Rule :=
  ⟨"本市", ["发挥"], "先进制造研发基地优势，推动天津研发转化优势与北京创新资源紧密衔接，支持和推动共建产业技术联盟、产业技术创新平台和公共服务平台，承接北京基础研究和原创成果在本市应用转化"⟩
theorem rule_31d3ab42cd18_51 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_51 e).1 = .recorded ↔
      check_31d3ab42cd18_51.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_51.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_51.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_51.verbs, e.measure v check_31d3ab42cd18_51.subject = .yes) ∧
    review check_31d3ab42cd18_51 {e with outcome := f} = ((review check_31d3ab42cd18_51 e).1, f check_31d3ab42cd18_51.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_51 e, outcome_independent check_31d3ab42cd18_51 e f⟩
example : tests check_31d3ab42cd18_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第五十二条（节选）　本市推动京津冀科技创新政策协同互动，强化高新技术企业资质、科技创新券互认和大型科研仪器共享等机制。
工作措施与目标分列核对
-/
def check_31d3ab42cd18_52 : Rule :=
  ⟨"本市", ["推动"], "京津冀科技创新政策协同互动，强化高新技术企业资质、科技创新券互认和大型科研仪器共享等机制"⟩
theorem rule_31d3ab42cd18_52 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_52 e).1 = .recorded ↔
      check_31d3ab42cd18_52.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_52.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_52.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_52.verbs, e.measure v check_31d3ab42cd18_52.subject = .yes) ∧
    review check_31d3ab42cd18_52 {e with outcome := f} = ((review check_31d3ab42cd18_52 e).1, f check_31d3ab42cd18_52.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_52 e, outcome_independent check_31d3ab42cd18_52 e f⟩
example : tests check_31d3ab42cd18_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第五十六条（节选）　市和区人民政府支持本行政区域内国家批准的高新技术产业开发区、农业科技园等园区发展。
工作措施与目标分列核对
-/
def check_31d3ab42cd18_56 : Rule :=
  ⟨"市和区人民政府", ["支持"], "本行政区域内国家批准的高新技术产业开发区、农业科技园等园区发展"⟩
theorem rule_31d3ab42cd18_56 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_56 e).1 = .recorded ↔
      check_31d3ab42cd18_56.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_56.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_56.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_56.verbs, e.measure v check_31d3ab42cd18_56.subject = .yes) ∧
    review check_31d3ab42cd18_56 {e with outcome := f} = ((review check_31d3ab42cd18_56 e).1, f check_31d3ab42cd18_56.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_56 e, outcome_independent check_31d3ab42cd18_56 e f⟩
example : tests check_31d3ab42cd18_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第五十七条（节选）　本市制定科学技术专项计划，聚焦重大战略任务，开展科学技术创新活动。
工作措施与目标分列核对
-/
def check_31d3ab42cd18_57 : Rule :=
  ⟨"本市", ["制定"], "科学技术专项计划，聚焦重大战略任务，开展科学技术创新活动"⟩
theorem rule_31d3ab42cd18_57 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_57 e).1 = .recorded ↔
      check_31d3ab42cd18_57.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_57.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_57.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_57.verbs, e.measure v check_31d3ab42cd18_57.subject = .yes) ∧
    review check_31d3ab42cd18_57 {e with outcome := f} = ((review check_31d3ab42cd18_57 e).1, f check_31d3ab42cd18_57.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_57 e, outcome_independent check_31d3ab42cd18_57 e f⟩
example : tests check_31d3ab42cd18_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第五十八条（节选）　本市加大财政性科学技术资金投入力度，制定和实施产业、金融等相关政策和措施，鼓励、引导社会资金投入科学技术进步活动，逐步提高全社会科学技术研究开发经费占地区生产总值的比例。
工作措施与目标分列核对
-/
def check_31d3ab42cd18_58 : Rule :=
  ⟨"本市", ["加大"], "财政性科学技术资金投入力度，制定和实施产业、金融等相关政策和措施，鼓励、引导社会资金投入科学技术进步活动，逐步提高全社会科学技术研究开发经费占地区生产总值的比例"⟩
theorem rule_31d3ab42cd18_58 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_58 e).1 = .recorded ↔
      check_31d3ab42cd18_58.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_58.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_58.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_58.verbs, e.measure v check_31d3ab42cd18_58.subject = .yes) ∧
    review check_31d3ab42cd18_58 {e with outcome := f} = ((review check_31d3ab42cd18_58 e).1, f check_31d3ab42cd18_58.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_58 e, outcome_independent check_31d3ab42cd18_58 e f⟩
example : tests check_31d3ab42cd18_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第六十二条（节选）　本市统筹发展和安全，提高科技安全治理能力，健全预防和化解科技安全风险的制度机制，加强科学技术研究、开发与应用活动的安全管理，增强科技创新支撑国家安全的能力和水平。
工作措施与目标分列核对
-/
def check_31d3ab42cd18_62 : Rule :=
  ⟨"本市", ["统筹"], "发展和安全，提高科技安全治理能力，健全预防和化解科技安全风险的制度机制，加强科学技术研究、开发与应用活动的安全管理，增强科技创新支撑国家安全的能力和水平"⟩
theorem rule_31d3ab42cd18_62 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_62 e).1 = .recorded ↔
      check_31d3ab42cd18_62.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_62.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_62.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_62.verbs, e.measure v check_31d3ab42cd18_62.subject = .yes) ∧
    review check_31d3ab42cd18_62 {e with outcome := f} = ((review check_31d3ab42cd18_62 e).1, f check_31d3ab42cd18_62.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_62 e, outcome_independent check_31d3ab42cd18_62 e f⟩
example : tests check_31d3ab42cd18_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第十二条（节选）　本市建立红色资源名录管理制度，将经调查并认定的红色资源列入红色资源名录进行管理与保护。
工作措施与目标分列核对
-/
def check_73ae437a02ae_12 : Rule :=
  ⟨"本市", ["建立"], "红色资源名录管理制度，将经调查并认定的红色资源列入红色资源名录进行管理与保护"⟩
theorem rule_73ae437a02ae_12 (e : Evidence) (f : String → Fact) :
    ((review check_73ae437a02ae_12 e).1 = .recorded ↔
      check_73ae437a02ae_12.verbs ≠ [] ∧ e.scope check_73ae437a02ae_12.context = .yes ∧
      e.sameSubject check_73ae437a02ae_12.subject = .yes ∧
      ∀ v ∈ check_73ae437a02ae_12.verbs, e.measure v check_73ae437a02ae_12.subject = .yes) ∧
    review check_73ae437a02ae_12 {e with outcome := f} = ((review check_73ae437a02ae_12 e).1, f check_73ae437a02ae_12.subject) :=
  ⟨recorded_iff check_73ae437a02ae_12 e, outcome_independent check_73ae437a02ae_12 e f⟩
example : tests check_73ae437a02ae_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第二十九条（节选）　党史研究机构、档案部门、高等学校以及社会科学研究机构积极开展红色资源理论研究，加强档案整理和研究，发掘、阐释红色资源的精神内涵和时代价值，为传承弘扬红色资源提供理论支撑。
工作措施与目标分列核对
-/
def check_73ae437a02ae_29 : Rule :=
  ⟨"党史研究机构、档案部门、高等学校以及社会科学研究机构积极", ["开展"], "红色资源理论研究，加强档案整理和研究，发掘、阐释红色资源的精神内涵和时代价值，为传承弘扬红色资源提供理论支撑"⟩
theorem rule_73ae437a02ae_29 (e : Evidence) (f : String → Fact) :
    ((review check_73ae437a02ae_29 e).1 = .recorded ↔
      check_73ae437a02ae_29.verbs ≠ [] ∧ e.scope check_73ae437a02ae_29.context = .yes ∧
      e.sameSubject check_73ae437a02ae_29.subject = .yes ∧
      ∀ v ∈ check_73ae437a02ae_29.verbs, e.measure v check_73ae437a02ae_29.subject = .yes) ∧
    review check_73ae437a02ae_29 {e with outcome := f} = ((review check_73ae437a02ae_29 e).1, f check_73ae437a02ae_29.subject) :=
  ⟨recorded_iff check_73ae437a02ae_29 e, outcome_independent check_73ae437a02ae_29 e f⟩
example : tests check_73ae437a02ae_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第四十条（节选）　本市加快数字化绿色化协同转型发展，发展数字和绿色的融合新技术和产业体系，深化人工智能、大数据、云计算、工业互联网、物联网等在电力能源系统、工农业生产、交通运输、建筑建设、城市运行管理、生态环境治理等领域的应用，以数字化智能化赋能产业绿色化转型。
工作措施与目标分列核对
-/
def check_b60a6dd5fd31_40 : Rule :=
  ⟨"本市", ["加快"], "数字化绿色化协同转型发展，发展数字和绿色的融合新技术和产业体系，深化人工智能、大数据、云计算、工业互联网、物联网等在电力能源系统、工农业生产、交通运输、建筑建设、城市运行管理、生态环境治理等领域的应用，以数字化智能化赋能产业绿色化转型"⟩
theorem rule_b60a6dd5fd31_40 (e : Evidence) (f : String → Fact) :
    ((review check_b60a6dd5fd31_40 e).1 = .recorded ↔
      check_b60a6dd5fd31_40.verbs ≠ [] ∧ e.scope check_b60a6dd5fd31_40.context = .yes ∧
      e.sameSubject check_b60a6dd5fd31_40.subject = .yes ∧
      ∀ v ∈ check_b60a6dd5fd31_40.verbs, e.measure v check_b60a6dd5fd31_40.subject = .yes) ∧
    review check_b60a6dd5fd31_40 {e with outcome := f} = ((review check_b60a6dd5fd31_40 e).1, f check_b60a6dd5fd31_40.subject) :=
  ⟨recorded_iff check_b60a6dd5fd31_40 e, outcome_independent check_b60a6dd5fd31_40 e f⟩
example : tests check_b60a6dd5fd31_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第二十八条（节选）　市人民政府支持设立职业教育产教融合发展智库，发挥智库在战略研究、人才培养、政策宣传、国际交流等方面的重要功能，为职业教育产教融合提供高水平咨政建言和智力支持。
工作措施与目标分列核对
-/
def check_d81165adba48_28 : Rule :=
  ⟨"市人民政府", ["支持"], "设立职业教育产教融合发展智库，发挥智库在战略研究、人才培养、政策宣传、国际交流等方面的重要功能，为职业教育产教融合提供高水平咨政建言和智力支持"⟩
theorem rule_d81165adba48_28 (e : Evidence) (f : String → Fact) :
    ((review check_d81165adba48_28 e).1 = .recorded ↔
      check_d81165adba48_28.verbs ≠ [] ∧ e.scope check_d81165adba48_28.context = .yes ∧
      e.sameSubject check_d81165adba48_28.subject = .yes ∧
      ∀ v ∈ check_d81165adba48_28.verbs, e.measure v check_d81165adba48_28.subject = .yes) ∧
    review check_d81165adba48_28 {e with outcome := f} = ((review check_d81165adba48_28 e).1, f check_d81165adba48_28.subject) :=
  ⟨recorded_iff check_d81165adba48_28 e, outcome_independent check_d81165adba48_28 e f⟩
example : tests check_d81165adba48_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第三十八条（节选）　工业和信息化部门支持企业参与校企合作，将企业参与校企合作的情况作为评选示范企业的重要参考。
工作措施与目标分列核对
-/
def check_d81165adba48_38 : Rule :=
  ⟨"工业和信息化部门", ["支持"], "企业参与校企合作，将企业参与校企合作的情况作为评选示范企业的重要参考"⟩
theorem rule_d81165adba48_38 (e : Evidence) (f : String → Fact) :
    ((review check_d81165adba48_38 e).1 = .recorded ↔
      check_d81165adba48_38.verbs ≠ [] ∧ e.scope check_d81165adba48_38.context = .yes ∧
      e.sameSubject check_d81165adba48_38.subject = .yes ∧
      ∀ v ∈ check_d81165adba48_38.verbs, e.measure v check_d81165adba48_38.subject = .yes) ∧
    review check_d81165adba48_38 {e with outcome := f} = ((review check_d81165adba48_38 e).1, f check_d81165adba48_38.subject) :=
  ⟨recorded_iff check_d81165adba48_38 e, outcome_independent check_d81165adba48_38 e f⟩
example : tests check_d81165adba48_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第三条（节选）　本市统筹职业教育、高等教育、继续教育协同创新，推进职普融通、产教融合、科教融汇，优化职业教育类型定位。
工作措施与目标分列核对
-/
def check_8b2b9d4ca953_3 : Rule :=
  ⟨"本市", ["统筹"], "职业教育、高等教育、继续教育协同创新，推进职普融通、产教融合、科教融汇，优化职业教育类型定位"⟩
theorem rule_8b2b9d4ca953_3 (e : Evidence) (f : String → Fact) :
    ((review check_8b2b9d4ca953_3 e).1 = .recorded ↔
      check_8b2b9d4ca953_3.verbs ≠ [] ∧ e.scope check_8b2b9d4ca953_3.context = .yes ∧
      e.sameSubject check_8b2b9d4ca953_3.subject = .yes ∧
      ∀ v ∈ check_8b2b9d4ca953_3.verbs, e.measure v check_8b2b9d4ca953_3.subject = .yes) ∧
    review check_8b2b9d4ca953_3 {e with outcome := f} = ((review check_8b2b9d4ca953_3 e).1, f check_8b2b9d4ca953_3.subject) :=
  ⟨recorded_iff check_8b2b9d4ca953_3 e, outcome_independent check_8b2b9d4ca953_3 e f⟩
example : tests check_8b2b9d4ca953_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第十五条（节选）　市相关部门支持职业学校建设技能大师工作室、高技能人才培训基地等，开展高技能人才培养和技术攻关、带徒传艺等培训以及技能交流。
工作措施与目标分列核对
-/
def check_8b2b9d4ca953_15 : Rule :=
  ⟨"市相关部门", ["支持"], "职业学校建设技能大师工作室、高技能人才培训基地等，开展高技能人才培养和技术攻关、带徒传艺等培训以及技能交流"⟩
theorem rule_8b2b9d4ca953_15 (e : Evidence) (f : String → Fact) :
    ((review check_8b2b9d4ca953_15 e).1 = .recorded ↔
      check_8b2b9d4ca953_15.verbs ≠ [] ∧ e.scope check_8b2b9d4ca953_15.context = .yes ∧
      e.sameSubject check_8b2b9d4ca953_15.subject = .yes ∧
      ∀ v ∈ check_8b2b9d4ca953_15.verbs, e.measure v check_8b2b9d4ca953_15.subject = .yes) ∧
    review check_8b2b9d4ca953_15 {e with outcome := f} = ((review check_8b2b9d4ca953_15 e).1, f check_8b2b9d4ca953_15.subject) :=
  ⟨recorded_iff check_8b2b9d4ca953_15 e, outcome_independent check_8b2b9d4ca953_15 e f⟩
example : tests check_8b2b9d4ca953_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第二十七条（节选）　市和区人民政府支持开展技术创新竞赛、职业技能竞赛等活动，为技术技能人才提供展示技能、切磋技艺的平台，持续培养更多高素质技术技能人才、能工巧匠和大国工匠。
工作措施与目标分列核对
-/
def check_8b2b9d4ca953_27 : Rule :=
  ⟨"市和区人民政府", ["支持"], "开展技术创新竞赛、职业技能竞赛等活动，为技术技能人才提供展示技能、切磋技艺的平台，持续培养更多高素质技术技能人才、能工巧匠和大国工匠"⟩
theorem rule_8b2b9d4ca953_27 (e : Evidence) (f : String → Fact) :
    ((review check_8b2b9d4ca953_27 e).1 = .recorded ↔
      check_8b2b9d4ca953_27.verbs ≠ [] ∧ e.scope check_8b2b9d4ca953_27.context = .yes ∧
      e.sameSubject check_8b2b9d4ca953_27.subject = .yes ∧
      ∀ v ∈ check_8b2b9d4ca953_27.verbs, e.measure v check_8b2b9d4ca953_27.subject = .yes) ∧
    review check_8b2b9d4ca953_27 {e with outcome := f} = ((review check_8b2b9d4ca953_27 e).1, f check_8b2b9d4ca953_27.subject) :=
  ⟨recorded_iff check_8b2b9d4ca953_27 e, outcome_independent check_8b2b9d4ca953_27 e f⟩
example : tests check_8b2b9d4ca953_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第四十四条（节选）　市人民政府及其有关部门推动创立京津冀跨区域资历框架，建立职业教育与普通教育课程互认、学生学习成果等值互换制度。
工作措施与目标分列核对
-/
def check_8b2b9d4ca953_44 : Rule :=
  ⟨"市人民政府及其有关部门", ["推动"], "创立京津冀跨区域资历框架，建立职业教育与普通教育课程互认、学生学习成果等值互换制度"⟩
theorem rule_8b2b9d4ca953_44 (e : Evidence) (f : String → Fact) :
    ((review check_8b2b9d4ca953_44 e).1 = .recorded ↔
      check_8b2b9d4ca953_44.verbs ≠ [] ∧ e.scope check_8b2b9d4ca953_44.context = .yes ∧
      e.sameSubject check_8b2b9d4ca953_44.subject = .yes ∧
      ∀ v ∈ check_8b2b9d4ca953_44.verbs, e.measure v check_8b2b9d4ca953_44.subject = .yes) ∧
    review check_8b2b9d4ca953_44 {e with outcome := f} = ((review check_8b2b9d4ca953_44 e).1, f check_8b2b9d4ca953_44.subject) :=
  ⟨recorded_iff check_8b2b9d4ca953_44 e, outcome_independent check_8b2b9d4ca953_44 e f⟩
example : tests check_8b2b9d4ca953_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第五十五条（节选）　本市鼓励企业事业单位、社会组织及公民对职业教育捐资助学，或者将图书资源、软件系统、仪器设备等资产的使用权进行捐赠，鼓励境外的组织和个人对职业教育提供资助和捐赠。
工作措施与目标分列核对
-/
def check_8b2b9d4ca953_55 : Rule :=
  ⟨"本市", ["鼓励"], "企业事业单位、社会组织及公民对职业教育捐资助学，或者将图书资源、软件系统、仪器设备等资产的使用权进行捐赠，鼓励境外的组织和个人对职业教育提供资助和捐赠"⟩
theorem rule_8b2b9d4ca953_55 (e : Evidence) (f : String → Fact) :
    ((review check_8b2b9d4ca953_55 e).1 = .recorded ↔
      check_8b2b9d4ca953_55.verbs ≠ [] ∧ e.scope check_8b2b9d4ca953_55.context = .yes ∧
      e.sameSubject check_8b2b9d4ca953_55.subject = .yes ∧
      ∀ v ∈ check_8b2b9d4ca953_55.verbs, e.measure v check_8b2b9d4ca953_55.subject = .yes) ∧
    review check_8b2b9d4ca953_55 {e with outcome := f} = ((review check_8b2b9d4ca953_55 e).1, f check_8b2b9d4ca953_55.subject) :=
  ⟨recorded_iff check_8b2b9d4ca953_55 e, outcome_independent check_8b2b9d4ca953_55 e f⟩
example : tests check_8b2b9d4ca953_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第三条（节选）　本市鼓励生产优质、安全、高效的肥料产品，支持科学施肥、培肥地力、有机肥和化肥配合使用以及相关技术的研究和示范推广。
工作措施与目标分列核对
-/
def check_f226822ee1b4_3 : Rule :=
  ⟨"本市", ["鼓励"], "生产优质、安全、高效的肥料产品，支持科学施肥、培肥地力、有机肥和化肥配合使用以及相关技术的研究和示范推广"⟩
theorem rule_f226822ee1b4_3 (e : Evidence) (f : String → Fact) :
    ((review check_f226822ee1b4_3 e).1 = .recorded ↔
      check_f226822ee1b4_3.verbs ≠ [] ∧ e.scope check_f226822ee1b4_3.context = .yes ∧
      e.sameSubject check_f226822ee1b4_3.subject = .yes ∧
      ∀ v ∈ check_f226822ee1b4_3.verbs, e.measure v check_f226822ee1b4_3.subject = .yes) ∧
    review check_f226822ee1b4_3 {e with outcome := f} = ((review check_f226822ee1b4_3 e).1, f check_f226822ee1b4_3.subject) :=
  ⟨recorded_iff check_f226822ee1b4_3 e, outcome_independent check_f226822ee1b4_3 e f⟩
example : tests check_f226822ee1b4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第十五条（节选）　市质量技术监督部门和市人民政府有关部门依法组织制定并适时修订有关节能的地方标准，完善节能标准体系。
工作措施与目标分列核对
-/
def check_bd5974a5473a_15 : Rule :=
  ⟨"市质量技术监督部门和市人民政府有关部门依法", ["组织"], "制定并适时修订有关节能的地方标准，完善节能标准体系"⟩
theorem rule_bd5974a5473a_15 (e : Evidence) (f : String → Fact) :
    ((review check_bd5974a5473a_15 e).1 = .recorded ↔
      check_bd5974a5473a_15.verbs ≠ [] ∧ e.scope check_bd5974a5473a_15.context = .yes ∧
      e.sameSubject check_bd5974a5473a_15.subject = .yes ∧
      ∀ v ∈ check_bd5974a5473a_15.verbs, e.measure v check_bd5974a5473a_15.subject = .yes) ∧
    review check_bd5974a5473a_15 {e with outcome := f} = ((review check_bd5974a5473a_15 e).1, f check_bd5974a5473a_15.subject) :=
  ⟨recorded_iff check_bd5974a5473a_15 e, outcome_independent check_bd5974a5473a_15 e f⟩
example : tests check_bd5974a5473a_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第四十一条（节选）　本市优先发展公共交通，加大对公共交通的投入，完善公共交通网络和服务体系，降低公共交通能源消耗，鼓励利用公共交通工具和使用非机动交通工具出行。
工作措施与目标分列核对
-/
def check_bd5974a5473a_41 : Rule :=
  ⟨"本市优先", ["发展"], "公共交通，加大对公共交通的投入，完善公共交通网络和服务体系，降低公共交通能源消耗，鼓励利用公共交通工具和使用非机动交通工具出行"⟩
theorem rule_bd5974a5473a_41 (e : Evidence) (f : String → Fact) :
    ((review check_bd5974a5473a_41 e).1 = .recorded ↔
      check_bd5974a5473a_41.verbs ≠ [] ∧ e.scope check_bd5974a5473a_41.context = .yes ∧
      e.sameSubject check_bd5974a5473a_41.subject = .yes ∧
      ∀ v ∈ check_bd5974a5473a_41.verbs, e.measure v check_bd5974a5473a_41.subject = .yes) ∧
    review check_bd5974a5473a_41 {e with outcome := f} = ((review check_bd5974a5473a_41 e).1, f check_bd5974a5473a_41.subject) :=
  ⟨recorded_iff check_bd5974a5473a_41 e, outcome_independent check_bd5974a5473a_41 e f⟩
example : tests check_bd5974a5473a_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第四十二条（节选）　本市采取综合措施，鼓励开发、生产、使用低能耗、低污染的节能环保型车辆、船舶和新能源汽车，鼓励新能源汽车在公共服务领域的示范推广。
工作措施与目标分列核对
-/
def check_bd5974a5473a_42 : Rule :=
  ⟨"本市", ["采取"], "综合措施，鼓励开发、生产、使用低能耗、低污染的节能环保型车辆、船舶和新能源汽车，鼓励新能源汽车在公共服务领域的示范推广"⟩
theorem rule_bd5974a5473a_42 (e : Evidence) (f : String → Fact) :
    ((review check_bd5974a5473a_42 e).1 = .recorded ↔
      check_bd5974a5473a_42.verbs ≠ [] ∧ e.scope check_bd5974a5473a_42.context = .yes ∧
      e.sameSubject check_bd5974a5473a_42.subject = .yes ∧
      ∀ v ∈ check_bd5974a5473a_42.verbs, e.measure v check_bd5974a5473a_42.subject = .yes) ∧
    review check_bd5974a5473a_42 {e with outcome := f} = ((review check_bd5974a5473a_42 e).1, f check_bd5974a5473a_42.subject) :=
  ⟨recorded_iff check_bd5974a5473a_42 e, outcome_independent check_bd5974a5473a_42 e f⟩
example : tests check_bd5974a5473a_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第五条（节选）　市和区市场监督管理部门根据需要，建立社会公用计量标准器具。
工作措施与目标分列核对
-/
def check_7a93d9ae69e7_5 : Rule :=
  ⟨"市和区市场监督管理部门根据需要，", ["建立"], "社会公用计量标准器具"⟩
theorem rule_7a93d9ae69e7_5 (e : Evidence) (f : String → Fact) :
    ((review check_7a93d9ae69e7_5 e).1 = .recorded ↔
      check_7a93d9ae69e7_5.verbs ≠ [] ∧ e.scope check_7a93d9ae69e7_5.context = .yes ∧
      e.sameSubject check_7a93d9ae69e7_5.subject = .yes ∧
      ∀ v ∈ check_7a93d9ae69e7_5.verbs, e.measure v check_7a93d9ae69e7_5.subject = .yes) ∧
    review check_7a93d9ae69e7_5 {e with outcome := f} = ((review check_7a93d9ae69e7_5 e).1, f check_7a93d9ae69e7_5.subject) :=
  ⟨recorded_iff check_7a93d9ae69e7_5 e, outcome_independent check_7a93d9ae69e7_5 e f⟩
example : tests check_7a93d9ae69e7_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第八条（节选）　本市推广运用大数据、云计算、人工智能等现代信息技术，创新道路交通管理方法，运用智能交通管理系统，提升道路交通安全水平。
工作措施与目标分列核对
-/
def check_a97898b6f428_8 : Rule :=
  ⟨"本市", ["推广"], "运用大数据、云计算、人工智能等现代信息技术，创新道路交通管理方法，运用智能交通管理系统，提升道路交通安全水平"⟩
theorem rule_a97898b6f428_8 (e : Evidence) (f : String → Fact) :
    ((review check_a97898b6f428_8 e).1 = .recorded ↔
      check_a97898b6f428_8.verbs ≠ [] ∧ e.scope check_a97898b6f428_8.context = .yes ∧
      e.sameSubject check_a97898b6f428_8.subject = .yes ∧
      ∀ v ∈ check_a97898b6f428_8.verbs, e.measure v check_a97898b6f428_8.subject = .yes) ∧
    review check_a97898b6f428_8 {e with outcome := f} = ((review check_a97898b6f428_8 e).1, f check_a97898b6f428_8.subject) :=
  ⟨recorded_iff check_a97898b6f428_8 e, outcome_independent check_a97898b6f428_8 e f⟩
example : tests check_a97898b6f428_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第十条（节选）　本市推进道路交通安全社会治理创新，坚持部门协调联动，引导社会公众参与，通过广泛开展宣传教育、推广应用先进技术等多种方式，营造安全、有序、畅通、文明的道路交通环境。
工作措施与目标分列核对
-/
def check_a97898b6f428_10 : Rule :=
  ⟨"本市", ["推进"], "道路交通安全社会治理创新，坚持部门协调联动，引导社会公众参与，通过广泛开展宣传教育、推广应用先进技术等多种方式，营造安全、有序、畅通、文明的道路交通环境"⟩
theorem rule_a97898b6f428_10 (e : Evidence) (f : String → Fact) :
    ((review check_a97898b6f428_10 e).1 = .recorded ↔
      check_a97898b6f428_10.verbs ≠ [] ∧ e.scope check_a97898b6f428_10.context = .yes ∧
      e.sameSubject check_a97898b6f428_10.subject = .yes ∧
      ∀ v ∈ check_a97898b6f428_10.verbs, e.measure v check_a97898b6f428_10.subject = .yes) ∧
    review check_a97898b6f428_10 {e with outcome := f} = ((review check_a97898b6f428_10 e).1, f check_a97898b6f428_10.subject) :=
  ⟨recorded_iff check_a97898b6f428_10 e, outcome_independent check_a97898b6f428_10 e f⟩
example : tests check_a97898b6f428_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
