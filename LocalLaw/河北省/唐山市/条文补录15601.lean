import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第三十条（节选）　建立涉企诉求帮办机制，健全市、县分工协作、上下联动的帮办服务网络，确保助企专单一派到底、直达办件人，为企业提供公开公平公正的全流程帮办服务。
地方行动与政策成效分开记录
-/
def check_1880feb9a82f_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "涉企诉求帮办机制，健全市、县分工协作、上下联动的帮办服务网络，确保助企专单一派到底、直达办件人，为企业提供公开公平公正的全流程帮办服务"⟩
theorem rule_1880feb9a82f_30 (e : Evidence) (f : String → Fact) :
    ((review check_1880feb9a82f_30 e).1 = .recorded ↔
      check_1880feb9a82f_30.verbs ≠ [] ∧ e.scope check_1880feb9a82f_30.context = .yes ∧
      e.sameSubject check_1880feb9a82f_30.subject = .yes ∧
      ∀ v ∈ check_1880feb9a82f_30.verbs, e.measure v check_1880feb9a82f_30.subject = .yes) ∧
    review check_1880feb9a82f_30 {e with outcome := f} = ((review check_1880feb9a82f_30 e).1, f check_1880feb9a82f_30.subject) :=
  ⟨recorded_iff check_1880feb9a82f_30 e, outcome_independent check_1880feb9a82f_30 e f⟩
example : tests check_1880feb9a82f_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第十二条（节选）　优化适应新业态新领域新模式发展需要的市场准入环境，支持经营主体创新发展，因地制宜加快发展新质生产力，建立与市场准入相适应的监管模式，推动形成政府监管、企业自觉、行业自律、社会监督的格局。
地方行动与政策成效分开记录
-/
def check_e0e297951f33_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "适应新业态新领域新模式发展需要的市场准入环境，支持经营主体创新发展，因地制宜加快发展新质生产力，建立与市场准入相适应的监管模式，推动形成政府监管、企业自觉、行业自律、社会监督的格局"⟩
theorem rule_e0e297951f33_12 (e : Evidence) (f : String → Fact) :
    ((review check_e0e297951f33_12 e).1 = .recorded ↔
      check_e0e297951f33_12.verbs ≠ [] ∧ e.scope check_e0e297951f33_12.context = .yes ∧
      e.sameSubject check_e0e297951f33_12.subject = .yes ∧
      ∀ v ∈ check_e0e297951f33_12.verbs, e.measure v check_e0e297951f33_12.subject = .yes) ∧
    review check_e0e297951f33_12 {e with outcome := f} = ((review check_e0e297951f33_12 e).1, f check_e0e297951f33_12.subject) :=
  ⟨recorded_iff check_e0e297951f33_12 e, outcome_independent check_e0e297951f33_12 e f⟩
example : tests check_e0e297951f33_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第十七条（节选）　建立并完善促进知识产权发展的激励机制，完善知识产权市场化定价和交易机制，鼓励和支持企业自主研发、自主创新，加大知识产权投入，培育高价值专利、高知名度品牌、精品版权，优化企业知识产权国内国外布局。
地方行动与政策成效分开记录
-/
def check_e0e297951f33_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "并完善促进知识产权发展的激励机制，完善知识产权市场化定价和交易机制，鼓励和支持企业自主研发、自主创新，加大知识产权投入，培育高价值专利、高知名度品牌、精品版权，优化企业知识产权国内国外布局"⟩
theorem rule_e0e297951f33_17 (e : Evidence) (f : String → Fact) :
    ((review check_e0e297951f33_17 e).1 = .recorded ↔
      check_e0e297951f33_17.verbs ≠ [] ∧ e.scope check_e0e297951f33_17.context = .yes ∧
      e.sameSubject check_e0e297951f33_17.subject = .yes ∧
      ∀ v ∈ check_e0e297951f33_17.verbs, e.measure v check_e0e297951f33_17.subject = .yes) ∧
    review check_e0e297951f33_17 {e with outcome := f} = ((review check_e0e297951f33_17 e).1, f check_e0e297951f33_17.subject) :=
  ⟨recorded_iff check_e0e297951f33_17 e, outcome_independent check_e0e297951f33_17 e f⟩
example : tests check_e0e297951f33_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第二十五条（节选）　健全政府守信践诺机制，逐步建立完善政府承诺合法性审查制度和政府失信补偿、赔偿与追究制度，重点治理债务融资、政府采购、招投标、招商引资等领域的政府失信行为，畅通政府失信投诉举报渠道，完善治理长效机制。
地方行动与政策成效分开记录
-/
def check_e0e297951f33_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "政府守信践诺机制，逐步建立完善政府承诺合法性审查制度和政府失信补偿、赔偿与追究制度，重点治理债务融资、政府采购、招投标、招商引资等领域的政府失信行为，畅通政府失信投诉举报渠道，完善治理长效机制"⟩
theorem rule_e0e297951f33_25 (e : Evidence) (f : String → Fact) :
    ((review check_e0e297951f33_25 e).1 = .recorded ↔
      check_e0e297951f33_25.verbs ≠ [] ∧ e.scope check_e0e297951f33_25.context = .yes ∧
      e.sameSubject check_e0e297951f33_25.subject = .yes ∧
      ∀ v ∈ check_e0e297951f33_25.verbs, e.measure v check_e0e297951f33_25.subject = .yes) ∧
    review check_e0e297951f33_25 {e with outcome := f} = ((review check_e0e297951f33_25 e).1, f check_e0e297951f33_25.subject) :=
  ⟨recorded_iff check_e0e297951f33_25 e, outcome_independent check_e0e297951f33_25 e f⟩
example : tests check_e0e297951f33_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第三十八条（节选）　建立健全出租汽车监管服务信息系统，利用网络平台、大数据等，实现指挥调度、服务评价和行业监管的信息化。
地方行动与政策成效分开记录
-/
def check_339beb2e424b_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "出租汽车监管服务信息系统，利用网络平台、大数据等，实现指挥调度、服务评价和行业监管的信息化"⟩
theorem rule_339beb2e424b_38 (e : Evidence) (f : String → Fact) :
    ((review check_339beb2e424b_38 e).1 = .recorded ↔
      check_339beb2e424b_38.verbs ≠ [] ∧ e.scope check_339beb2e424b_38.context = .yes ∧
      e.sameSubject check_339beb2e424b_38.subject = .yes ∧
      ∀ v ∈ check_339beb2e424b_38.verbs, e.measure v check_339beb2e424b_38.subject = .yes) ∧
    review check_339beb2e424b_38 {e with outcome := f} = ((review check_339beb2e424b_38 e).1, f check_339beb2e424b_38.subject) :=
  ⟨recorded_iff check_339beb2e424b_38 e, outcome_independent check_339beb2e424b_38 e f⟩
example : tests check_339beb2e424b_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第二十六条（节选）　鼓励强化工业遗产保护与利用学术研究，开展专业培训及国内外交流合作，培育支持专业服务机构发展，提升工业遗产保护与利用水平和能力，扩大社会影响。
地方行动与政策成效分开记录
-/
def check_ea45c1d5c9d0_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "强化工业遗产保护与利用学术研究，开展专业培训及国内外交流合作，培育支持专业服务机构发展，提升工业遗产保护与利用水平和能力，扩大社会影响"⟩
theorem rule_ea45c1d5c9d0_26 (e : Evidence) (f : String → Fact) :
    ((review check_ea45c1d5c9d0_26 e).1 = .recorded ↔
      check_ea45c1d5c9d0_26.verbs ≠ [] ∧ e.scope check_ea45c1d5c9d0_26.context = .yes ∧
      e.sameSubject check_ea45c1d5c9d0_26.subject = .yes ∧
      ∀ v ∈ check_ea45c1d5c9d0_26.verbs, e.measure v check_ea45c1d5c9d0_26.subject = .yes) ∧
    review check_ea45c1d5c9d0_26 {e with outcome := f} = ((review check_ea45c1d5c9d0_26 e).1, f check_ea45c1d5c9d0_26.subject) :=
  ⟨recorded_iff check_ea45c1d5c9d0_26 e, outcome_independent check_ea45c1d5c9d0_26 e f⟩
example : tests check_ea45c1d5c9d0_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第十八条（节选）　鼓励港口工程建设采用新技术、新设备、新工艺、新材料，推行施工质量和安全标准化管理，加强施工安全风险管控，科学组织建设。
地方行动与政策成效分开记录
-/
def check_931d96bd138a_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "港口工程建设采用新技术、新设备、新工艺、新材料，推行施工质量和安全标准化管理，加强施工安全风险管控，科学组织建设"⟩
theorem rule_931d96bd138a_18 (e : Evidence) (f : String → Fact) :
    ((review check_931d96bd138a_18 e).1 = .recorded ↔
      check_931d96bd138a_18.verbs ≠ [] ∧ e.scope check_931d96bd138a_18.context = .yes ∧
      e.sameSubject check_931d96bd138a_18.subject = .yes ∧
      ∀ v ∈ check_931d96bd138a_18.verbs, e.measure v check_931d96bd138a_18.subject = .yes) ∧
    review check_931d96bd138a_18 {e with outcome := f} = ((review check_931d96bd138a_18 e).1, f check_931d96bd138a_18.subject) :=
  ⟨recorded_iff check_931d96bd138a_18 e, outcome_independent check_931d96bd138a_18 e f⟩
example : tests check_931d96bd138a_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第十三条（节选）　建立健全环境卫生管理长效机制，以老旧小区、城中村、城乡结合部、农贸市场、建筑工地、食品生产经营场所等为重点，组织开展城乡环境卫生综合整治，实施大气、水、土壤污染治理，提升环境卫生网格化、精细化、规范化管理水平。
地方行动与政策成效分开记录
-/
def check_7a147b275d23_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "环境卫生管理长效机制，以老旧小区、城中村、城乡结合部、农贸市场、建筑工地、食品生产经营场所等为重点，组织开展城乡环境卫生综合整治，实施大气、水、土壤污染治理，提升环境卫生网格化、精细化、规范化管理水平"⟩
theorem rule_7a147b275d23_13 (e : Evidence) (f : String → Fact) :
    ((review check_7a147b275d23_13 e).1 = .recorded ↔
      check_7a147b275d23_13.verbs ≠ [] ∧ e.scope check_7a147b275d23_13.context = .yes ∧
      e.sameSubject check_7a147b275d23_13.subject = .yes ∧
      ∀ v ∈ check_7a147b275d23_13.verbs, e.measure v check_7a147b275d23_13.subject = .yes) ∧
    review check_7a147b275d23_13 {e with outcome := f} = ((review check_7a147b275d23_13 e).1, f check_7a147b275d23_13.subject) :=
  ⟨recorded_iff check_7a147b275d23_13 e, outcome_independent check_7a147b275d23_13 e f⟩
example : tests check_7a147b275d23_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第十四条（节选）　加强城乡生活垃圾、污水处理以及医疗废物和污水处置等设施建设，推进生活垃圾分类投放、分类收集、分类运输、分类处理。
地方行动与政策成效分开记录
-/
def check_7a147b275d23_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "城乡生活垃圾、污水处理以及医疗废物和污水处置等设施建设，推进生活垃圾分类投放、分类收集、分类运输、分类处理"⟩
theorem rule_7a147b275d23_14 (e : Evidence) (f : String → Fact) :
    ((review check_7a147b275d23_14 e).1 = .recorded ↔
      check_7a147b275d23_14.verbs ≠ [] ∧ e.scope check_7a147b275d23_14.context = .yes ∧
      e.sameSubject check_7a147b275d23_14.subject = .yes ∧
      ∀ v ∈ check_7a147b275d23_14.verbs, e.measure v check_7a147b275d23_14.subject = .yes) ∧
    review check_7a147b275d23_14 {e with outcome := f} = ((review check_7a147b275d23_14 e).1, f check_7a147b275d23_14.subject) :=
  ⟨recorded_iff check_7a147b275d23_14 e, outcome_independent check_7a147b275d23_14 e f⟩
example : tests check_7a147b275d23_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第二十条（节选）　大力发展中医药事业，坚持中西医并重、传承与创新相结合，发挥中医药在医疗卫生与健康事业中的独特作用，提升公民全生命周期健康水平。
地方行动与政策成效分开记录
-/
def check_7a147b275d23_20 : Rule :=
  ⟨"大力", ["发展"], "中医药事业，坚持中西医并重、传承与创新相结合，发挥中医药在医疗卫生与健康事业中的独特作用，提升公民全生命周期健康水平"⟩
theorem rule_7a147b275d23_20 (e : Evidence) (f : String → Fact) :
    ((review check_7a147b275d23_20 e).1 = .recorded ↔
      check_7a147b275d23_20.verbs ≠ [] ∧ e.scope check_7a147b275d23_20.context = .yes ∧
      e.sameSubject check_7a147b275d23_20.subject = .yes ∧
      ∀ v ∈ check_7a147b275d23_20.verbs, e.measure v check_7a147b275d23_20.subject = .yes) ∧
    review check_7a147b275d23_20 {e with outcome := f} = ((review check_7a147b275d23_20 e).1, f check_7a147b275d23_20.subject) :=
  ⟨recorded_iff check_7a147b275d23_20 e, outcome_independent check_7a147b275d23_20 e f⟩
example : tests check_7a147b275d23_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第八条（节选）　健全社会信用体系，统筹推进政务诚信、商务诚信、社会诚信和司法公信建设，倡导和褒扬诚实守信，依法对失信行为进行惩戒。
地方行动与政策成效分开记录
-/
def check_a34b40b41280_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "社会信用体系，统筹推进政务诚信、商务诚信、社会诚信和司法公信建设，倡导和褒扬诚实守信，依法对失信行为进行惩戒"⟩
theorem rule_a34b40b41280_8 (e : Evidence) (f : String → Fact) :
    ((review check_a34b40b41280_8 e).1 = .recorded ↔
      check_a34b40b41280_8.verbs ≠ [] ∧ e.scope check_a34b40b41280_8.context = .yes ∧
      e.sameSubject check_a34b40b41280_8.subject = .yes ∧
      ∀ v ∈ check_a34b40b41280_8.verbs, e.measure v check_a34b40b41280_8.subject = .yes) ∧
    review check_a34b40b41280_8 {e with outcome := f} = ((review check_a34b40b41280_8 e).1, f check_a34b40b41280_8.subject) :=
  ⟨recorded_iff check_a34b40b41280_8 e, outcome_independent check_a34b40b41280_8 e f⟩
example : tests check_a34b40b41280_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第三十五条（节选）　鼓励家庭以及学校、幼儿园、养老机构、医院、商场、宾馆等人员密集场所常备地震应急包，应急包内必备维持生命的食物、饮水、药品及简单的生活和求救必需品。
地方行动与政策成效分开记录
-/
def check_514c960d3cd1_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "家庭以及学校、幼儿园、养老机构、医院、商场、宾馆等人员密集场所常备地震应急包，应急包内必备维持生命的食物、饮水、药品及简单的生活和求救必需品"⟩
theorem rule_514c960d3cd1_35 (e : Evidence) (f : String → Fact) :
    ((review check_514c960d3cd1_35 e).1 = .recorded ↔
      check_514c960d3cd1_35.verbs ≠ [] ∧ e.scope check_514c960d3cd1_35.context = .yes ∧
      e.sameSubject check_514c960d3cd1_35.subject = .yes ∧
      ∀ v ∈ check_514c960d3cd1_35.verbs, e.measure v check_514c960d3cd1_35.subject = .yes) ∧
    review check_514c960d3cd1_35 {e with outcome := f} = ((review check_514c960d3cd1_35 e).1, f check_514c960d3cd1_35.subject) :=
  ⟨recorded_iff check_514c960d3cd1_35 e, outcome_independent check_514c960d3cd1_35 e f⟩
example : tests check_514c960d3cd1_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
