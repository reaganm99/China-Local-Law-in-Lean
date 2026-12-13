import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第四十五条（节选）　建立以信任为基础的人才使用机制，充分发挥人才自身专长和特点，鼓励创新、宽容失败，让人才价值得到充分尊重和实现。
地方行动与政策成效分开记录
-/
def check_fd0676113048_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "以信任为基础的人才使用机制，充分发挥人才自身专长和特点，鼓励创新、宽容失败，让人才价值得到充分尊重和实现"⟩
theorem rule_fd0676113048_45 (e : Evidence) (f : String → Fact) :
    ((review check_fd0676113048_45 e).1 = .recorded ↔
      check_fd0676113048_45.verbs ≠ [] ∧ e.scope check_fd0676113048_45.context = .yes ∧
      e.sameSubject check_fd0676113048_45.subject = .yes ∧
      ∀ v ∈ check_fd0676113048_45.verbs, e.measure v check_fd0676113048_45.subject = .yes) ∧
    review check_fd0676113048_45 {e with outcome := f} = ((review check_fd0676113048_45 e).1, f check_fd0676113048_45.subject) :=
  ⟨recorded_iff check_fd0676113048_45 e, outcome_independent check_fd0676113048_45 e f⟩
example : tests check_fd0676113048_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第三条（节选）　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方行动与政策成效分开记录
-/
def check_9873515ea450_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益"⟩
theorem rule_9873515ea450_3 (e : Evidence) (f : String → Fact) :
    ((review check_9873515ea450_3 e).1 = .recorded ↔
      check_9873515ea450_3.verbs ≠ [] ∧ e.scope check_9873515ea450_3.context = .yes ∧
      e.sameSubject check_9873515ea450_3.subject = .yes ∧
      ∀ v ∈ check_9873515ea450_3.verbs, e.measure v check_9873515ea450_3.subject = .yes) ∧
    review check_9873515ea450_3 {e with outcome := f} = ((review check_9873515ea450_3 e).1, f check_9873515ea450_3.subject) :=
  ⟨recorded_iff check_9873515ea450_3 e, outcome_independent check_9873515ea450_3 e f⟩
example : tests check_9873515ea450_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第三条（节选）　市人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方行动与政策成效分开记录
-/
def check_ba56b5dabdff_3 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益"⟩
theorem rule_ba56b5dabdff_3 (e : Evidence) (f : String → Fact) :
    ((review check_ba56b5dabdff_3 e).1 = .recorded ↔
      check_ba56b5dabdff_3.verbs ≠ [] ∧ e.scope check_ba56b5dabdff_3.context = .yes ∧
      e.sameSubject check_ba56b5dabdff_3.subject = .yes ∧
      ∀ v ∈ check_ba56b5dabdff_3.verbs, e.measure v check_ba56b5dabdff_3.subject = .yes) ∧
    review check_ba56b5dabdff_3 {e with outcome := f} = ((review check_ba56b5dabdff_3 e).1, f check_ba56b5dabdff_3.subject) :=
  ⟨recorded_iff check_ba56b5dabdff_3 e, outcome_independent check_ba56b5dabdff_3 e f⟩
example : tests check_ba56b5dabdff_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第十九条（节选）　培育发展各类行业协会、商会，支持行业协会、商会加强行业自律，及时反映行业诉求，参与制定和推广实施符合高质量发展要求的行业发展标准、技术服务标准，为经营主体提供信息咨询、宣传培训、市场拓展、权益保护、纠纷处理以及人才评价等方面的服务。
地方行动与政策成效分开记录
-/
def check_45549668c7df_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育"], "发展各类行业协会、商会，支持行业协会、商会加强行业自律，及时反映行业诉求，参与制定和推广实施符合高质量发展要求的行业发展标准、技术服务标准，为经营主体提供信息咨询、宣传培训、市场拓展、权益保护、纠纷处理以及人才评价等方面的服务"⟩
theorem rule_45549668c7df_19 (e : Evidence) (f : String → Fact) :
    ((review check_45549668c7df_19 e).1 = .recorded ↔
      check_45549668c7df_19.verbs ≠ [] ∧ e.scope check_45549668c7df_19.context = .yes ∧
      e.sameSubject check_45549668c7df_19.subject = .yes ∧
      ∀ v ∈ check_45549668c7df_19.verbs, e.measure v check_45549668c7df_19.subject = .yes) ∧
    review check_45549668c7df_19 {e with outcome := f} = ((review check_45549668c7df_19 e).1, f check_45549668c7df_19.subject) :=
  ⟨recorded_iff check_45549668c7df_19 e, outcome_independent check_45549668c7df_19 e f⟩
example : tests check_45549668c7df_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第六十条（节选）　加快构建具有国际竞争力的会展产业体系，完善会展管理机制，加大国际会展的引进培育力度，提高举办国际会展的服务承载能力。
地方行动与政策成效分开记录
-/
def check_45549668c7df_60 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "构建具有国际竞争力的会展产业体系，完善会展管理机制，加大国际会展的引进培育力度，提高举办国际会展的服务承载能力"⟩
theorem rule_45549668c7df_60 (e : Evidence) (f : String → Fact) :
    ((review check_45549668c7df_60 e).1 = .recorded ↔
      check_45549668c7df_60.verbs ≠ [] ∧ e.scope check_45549668c7df_60.context = .yes ∧
      e.sameSubject check_45549668c7df_60.subject = .yes ∧
      ∀ v ∈ check_45549668c7df_60.verbs, e.measure v check_45549668c7df_60.subject = .yes) ∧
    review check_45549668c7df_60 {e with outcome := f} = ((review check_45549668c7df_60 e).1, f check_45549668c7df_60.subject) :=
  ⟨recorded_iff check_45549668c7df_60 e, outcome_independent check_45549668c7df_60 e f⟩
example : tests check_45549668c7df_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第七十三条（节选）　强化执行难源头治理制度建设，推动完善执行联动机制。
地方行动与政策成效分开记录
-/
def check_45549668c7df_73 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["强化"], "执行难源头治理制度建设，推动完善执行联动机制"⟩
theorem rule_45549668c7df_73 (e : Evidence) (f : String → Fact) :
    ((review check_45549668c7df_73 e).1 = .recorded ↔
      check_45549668c7df_73.verbs ≠ [] ∧ e.scope check_45549668c7df_73.context = .yes ∧
      e.sameSubject check_45549668c7df_73.subject = .yes ∧
      ∀ v ∈ check_45549668c7df_73.verbs, e.measure v check_45549668c7df_73.subject = .yes) ∧
    review check_45549668c7df_73 {e with outcome := f} = ((review check_45549668c7df_73 e).1, f check_45549668c7df_73.subject) :=
  ⟨recorded_iff check_45549668c7df_73 e, outcome_independent check_45549668c7df_73 e f⟩
example : tests check_45549668c7df_73 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第七十五条（节选）　完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接的多元化纠纷解决机制，为经营主体提供高效、便捷的纠纷解决途径；
地方行动与政策成效分开记录
-/
def check_45549668c7df_75 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接的多元化纠纷解决机制，为经营主体提供高效、便捷的纠纷解决途径"⟩
theorem rule_45549668c7df_75 (e : Evidence) (f : String → Fact) :
    ((review check_45549668c7df_75 e).1 = .recorded ↔
      check_45549668c7df_75.verbs ≠ [] ∧ e.scope check_45549668c7df_75.context = .yes ∧
      e.sameSubject check_45549668c7df_75.subject = .yes ∧
      ∀ v ∈ check_45549668c7df_75.verbs, e.measure v check_45549668c7df_75.subject = .yes) ∧
    review check_45549668c7df_75 {e with outcome := f} = ((review check_45549668c7df_75 e).1, f check_45549668c7df_75.subject) :=
  ⟨recorded_iff check_45549668c7df_75 e, outcome_independent check_45549668c7df_75 e f⟩
example : tests check_45549668c7df_75 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第七十六条（节选）　加强专业人才队伍培养，形成集公共法律服务、理论研究、教育培训、智慧法务、法治文化等为一体的法治创新聚集区、专业法律服务综合体、一站式的法律服务功能聚集区。
地方行动与政策成效分开记录
-/
def check_45549668c7df_76 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "专业人才队伍培养，形成集公共法律服务、理论研究、教育培训、智慧法务、法治文化等为一体的法治创新聚集区、专业法律服务综合体、一站式的法律服务功能聚集区"⟩
theorem rule_45549668c7df_76 (e : Evidence) (f : String → Fact) :
    ((review check_45549668c7df_76 e).1 = .recorded ↔
      check_45549668c7df_76.verbs ≠ [] ∧ e.scope check_45549668c7df_76.context = .yes ∧
      e.sameSubject check_45549668c7df_76.subject = .yes ∧
      ∀ v ∈ check_45549668c7df_76.verbs, e.measure v check_45549668c7df_76.subject = .yes) ∧
    review check_45549668c7df_76 {e with outcome := f} = ((review check_45549668c7df_76 e).1, f check_45549668c7df_76.subject) :=
  ⟨recorded_iff check_45549668c7df_76 e, outcome_independent check_45549668c7df_76 e f⟩
example : tests check_45549668c7df_76 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第八十一条（节选）　建立优化营商环境社会监督员制度，聘请人大代表、政协委员、民主党派成员、专家学者、企业代表、媒体记者、行业协会商会负责人、群众代表等担任监督员，对营商环境工作进行监督。
地方行动与政策成效分开记录
-/
def check_45549668c7df_81 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "优化营商环境社会监督员制度，聘请人大代表、政协委员、民主党派成员、专家学者、企业代表、媒体记者、行业协会商会负责人、群众代表等担任监督员，对营商环境工作进行监督"⟩
theorem rule_45549668c7df_81 (e : Evidence) (f : String → Fact) :
    ((review check_45549668c7df_81 e).1 = .recorded ↔
      check_45549668c7df_81.verbs ≠ [] ∧ e.scope check_45549668c7df_81.context = .yes ∧
      e.sameSubject check_45549668c7df_81.subject = .yes ∧
      ∀ v ∈ check_45549668c7df_81.verbs, e.measure v check_45549668c7df_81.subject = .yes) ∧
    review check_45549668c7df_81 {e with outcome := f} = ((review check_45549668c7df_81 e).1, f check_45549668c7df_81.subject) :=
  ⟨recorded_iff check_45549668c7df_81 e, outcome_independent check_45549668c7df_81 e f⟩
example : tests check_45549668c7df_81 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第三十二条（节选）　鼓励有条件的住宅区设立专门的遛犬场所。
地方行动与政策成效分开记录
-/
def check_f608e370159b_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "有条件的住宅区设立专门的遛犬场所"⟩
theorem rule_f608e370159b_32 (e : Evidence) (f : String → Fact) :
    ((review check_f608e370159b_32 e).1 = .recorded ↔
      check_f608e370159b_32.verbs ≠ [] ∧ e.scope check_f608e370159b_32.context = .yes ∧
      e.sameSubject check_f608e370159b_32.subject = .yes ∧
      ∀ v ∈ check_f608e370159b_32.verbs, e.measure v check_f608e370159b_32.subject = .yes) ∧
    review check_f608e370159b_32 {e with outcome := f} = ((review check_f608e370159b_32 e).1, f check_f608e370159b_32.subject) :=
  ⟨recorded_iff check_f608e370159b_32 e, outcome_independent check_f608e370159b_32 e f⟩
example : tests check_f608e370159b_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第二十三条（节选）　建立志愿服务积分兑换制度，鼓励公民、法人和其他组织参与各类社区志愿服务，推进社区志愿服务制度化、常态化。
地方行动与政策成效分开记录
-/
def check_913c11d90d70_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "志愿服务积分兑换制度，鼓励公民、法人和其他组织参与各类社区志愿服务，推进社区志愿服务制度化、常态化"⟩
theorem rule_913c11d90d70_23 (e : Evidence) (f : String → Fact) :
    ((review check_913c11d90d70_23 e).1 = .recorded ↔
      check_913c11d90d70_23.verbs ≠ [] ∧ e.scope check_913c11d90d70_23.context = .yes ∧
      e.sameSubject check_913c11d90d70_23.subject = .yes ∧
      ∀ v ∈ check_913c11d90d70_23.verbs, e.measure v check_913c11d90d70_23.subject = .yes) ∧
    review check_913c11d90d70_23 {e with outcome := f} = ((review check_913c11d90d70_23 e).1, f check_913c11d90d70_23.subject) :=
  ⟨recorded_iff check_913c11d90d70_23 e, outcome_independent check_913c11d90d70_23 e f⟩
example : tests check_913c11d90d70_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第七条（节选）　鼓励推进物联网、大数据、移动互联网等现代信息技术在城市公共汽电车客运运营、服务和管理方面的应用，支持“车路云一体化”建设，提升运营效率和管理水平。
地方行动与政策成效分开记录
-/
def check_73c706626289_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "推进物联网、大数据、移动互联网等现代信息技术在城市公共汽电车客运运营、服务和管理方面的应用，支持“车路云一体化”建设，提升运营效率和管理水平"⟩
theorem rule_73c706626289_7 (e : Evidence) (f : String → Fact) :
    ((review check_73c706626289_7 e).1 = .recorded ↔
      check_73c706626289_7.verbs ≠ [] ∧ e.scope check_73c706626289_7.context = .yes ∧
      e.sameSubject check_73c706626289_7.subject = .yes ∧
      ∀ v ∈ check_73c706626289_7.verbs, e.measure v check_73c706626289_7.subject = .yes) ∧
    review check_73c706626289_7 {e with outcome := f} = ((review check_73c706626289_7 e).1, f check_73c706626289_7.subject) :=
  ⟨recorded_iff check_73c706626289_7 e, outcome_independent check_73c706626289_7 e f⟩
example : tests check_73c706626289_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第十二条（节选）　实行新建商品房预售资金、存量房交易资金和从事转租经营的住房租赁企业的住房租赁资金监管制度。
地方行动与政策成效分开记录
-/
def check_264a0976f5e9_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "新建商品房预售资金、存量房交易资金和从事转租经营的住房租赁企业的住房租赁资金监管制度"⟩
theorem rule_264a0976f5e9_12 (e : Evidence) (f : String → Fact) :
    ((review check_264a0976f5e9_12 e).1 = .recorded ↔
      check_264a0976f5e9_12.verbs ≠ [] ∧ e.scope check_264a0976f5e9_12.context = .yes ∧
      e.sameSubject check_264a0976f5e9_12.subject = .yes ∧
      ∀ v ∈ check_264a0976f5e9_12.verbs, e.measure v check_264a0976f5e9_12.subject = .yes) ∧
    review check_264a0976f5e9_12 {e with outcome := f} = ((review check_264a0976f5e9_12 e).1, f check_264a0976f5e9_12.subject) :=
  ⟨recorded_iff check_264a0976f5e9_12 e, outcome_independent check_264a0976f5e9_12 e f⟩
example : tests check_264a0976f5e9_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第三十一条（节选）　建立城市节约用水项目发展资金，专项用于节约用水新工艺、新设备的开发和节约用水设施的改造。
地方行动与政策成效分开记录
-/
def check_fcab172d4a99_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "城市节约用水项目发展资金，专项用于节约用水新工艺、新设备的开发和节约用水设施的改造"⟩
theorem rule_fcab172d4a99_31 (e : Evidence) (f : String → Fact) :
    ((review check_fcab172d4a99_31 e).1 = .recorded ↔
      check_fcab172d4a99_31.verbs ≠ [] ∧ e.scope check_fcab172d4a99_31.context = .yes ∧
      e.sameSubject check_fcab172d4a99_31.subject = .yes ∧
      ∀ v ∈ check_fcab172d4a99_31.verbs, e.measure v check_fcab172d4a99_31.subject = .yes) ∧
    review check_fcab172d4a99_31 {e with outcome := f} = ((review check_fcab172d4a99_31 e).1, f check_fcab172d4a99_31.subject) :=
  ⟨recorded_iff check_fcab172d4a99_31 e, outcome_independent check_fcab172d4a99_31 e f⟩
example : tests check_fcab172d4a99_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第二十二条（节选）　建立区域旅游合作机制，加强区域性宣传推广、产品开发、资源共享、客源互送、市场监管等合作，推进区域旅游一体化，提升区域旅游竞争力。
地方行动与政策成效分开记录
-/
def check_a355a167776d_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "区域旅游合作机制，加强区域性宣传推广、产品开发、资源共享、客源互送、市场监管等合作，推进区域旅游一体化，提升区域旅游竞争力"⟩
theorem rule_a355a167776d_22 (e : Evidence) (f : String → Fact) :
    ((review check_a355a167776d_22 e).1 = .recorded ↔
      check_a355a167776d_22.verbs ≠ [] ∧ e.scope check_a355a167776d_22.context = .yes ∧
      e.sameSubject check_a355a167776d_22.subject = .yes ∧
      ∀ v ∈ check_a355a167776d_22.verbs, e.measure v check_a355a167776d_22.subject = .yes) ∧
    review check_a355a167776d_22 {e with outcome := f} = ((review check_a355a167776d_22 e).1, f check_a355a167776d_22.subject) :=
  ⟨recorded_iff check_a355a167776d_22 e, outcome_independent check_a355a167776d_22 e f⟩
example : tests check_a355a167776d_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第三条（节选）　本市坚持科技创新在现代化建设全局中的核心地位，把科技自立自强作为发展的战略支撑，面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，完善科技创新体系和科技创新治理体系，营造良好创新生态，催生发展新动能，推动科技优势转化为发展优势。
地方行动与政策成效分开记录
-/
def check_61cff7ee9619_3 : Rule :=
  ⟨"本市", ["坚持"], "科技创新在现代化建设全局中的核心地位，把科技自立自强作为发展的战略支撑，面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，完善科技创新体系和科技创新治理体系，营造良好创新生态，催生发展新动能，推动科技优势转化为发展优势"⟩
theorem rule_61cff7ee9619_3 (e : Evidence) (f : String → Fact) :
    ((review check_61cff7ee9619_3 e).1 = .recorded ↔
      check_61cff7ee9619_3.verbs ≠ [] ∧ e.scope check_61cff7ee9619_3.context = .yes ∧
      e.sameSubject check_61cff7ee9619_3.subject = .yes ∧
      ∀ v ∈ check_61cff7ee9619_3.verbs, e.measure v check_61cff7ee9619_3.subject = .yes) ∧
    review check_61cff7ee9619_3 {e with outcome := f} = ((review check_61cff7ee9619_3 e).1, f check_61cff7ee9619_3.subject) :=
  ⟨recorded_iff check_61cff7ee9619_3 e, outcome_independent check_61cff7ee9619_3 e f⟩
example : tests check_61cff7ee9619_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第十条（节选）　建立饮用水水源保护区制度。
地方行动与政策成效分开记录
-/
def check_5c11ad1a5271_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "饮用水水源保护区制度"⟩
theorem rule_5c11ad1a5271_10 (e : Evidence) (f : String → Fact) :
    ((review check_5c11ad1a5271_10 e).1 = .recorded ↔
      check_5c11ad1a5271_10.verbs ≠ [] ∧ e.scope check_5c11ad1a5271_10.context = .yes ∧
      e.sameSubject check_5c11ad1a5271_10.subject = .yes ∧
      ∀ v ∈ check_5c11ad1a5271_10.verbs, e.measure v check_5c11ad1a5271_10.subject = .yes) ∧
    review check_5c11ad1a5271_10 {e with outcome := f} = ((review check_5c11ad1a5271_10 e).1, f check_5c11ad1a5271_10.subject) :=
  ⟨recorded_iff check_5c11ad1a5271_10 e, outcome_independent check_5c11ad1a5271_10 e f⟩
example : tests check_5c11ad1a5271_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第四条（节选）　长春市人民政府设立长春莲花山生态旅游度假区管理委员会（以下简称度假区管委会），对度假区实行统一管理。
地方行动与政策成效分开记录
-/
def check_1be11c7ab170_4 : Rule :=
  ⟨"长春市人民政府", ["设立"], "长春莲花山生态旅游度假区管理委员会（以下简称度假区管委会），对度假区实行统一管理"⟩
theorem rule_1be11c7ab170_4 (e : Evidence) (f : String → Fact) :
    ((review check_1be11c7ab170_4 e).1 = .recorded ↔
      check_1be11c7ab170_4.verbs ≠ [] ∧ e.scope check_1be11c7ab170_4.context = .yes ∧
      e.sameSubject check_1be11c7ab170_4.subject = .yes ∧
      ∀ v ∈ check_1be11c7ab170_4.verbs, e.measure v check_1be11c7ab170_4.subject = .yes) ∧
    review check_1be11c7ab170_4 {e with outcome := f} = ((review check_1be11c7ab170_4 e).1, f check_1be11c7ab170_4.subject) :=
  ⟨recorded_iff check_1be11c7ab170_4 e, outcome_independent check_1be11c7ab170_4 e f⟩
example : tests check_1be11c7ab170_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第三十二条（节选）　高新区建立高新技术产业发展资金，主要用于高新技术产业发展、重点基础设施建设、技术攻关、成果转化和人才培训。
地方行动与政策成效分开记录
-/
def check_4604e8b75234_32 : Rule :=
  ⟨"高新区", ["建立"], "高新技术产业发展资金，主要用于高新技术产业发展、重点基础设施建设、技术攻关、成果转化和人才培训"⟩
theorem rule_4604e8b75234_32 (e : Evidence) (f : String → Fact) :
    ((review check_4604e8b75234_32 e).1 = .recorded ↔
      check_4604e8b75234_32.verbs ≠ [] ∧ e.scope check_4604e8b75234_32.context = .yes ∧
      e.sameSubject check_4604e8b75234_32.subject = .yes ∧
      ∀ v ∈ check_4604e8b75234_32.verbs, e.measure v check_4604e8b75234_32.subject = .yes) ∧
    review check_4604e8b75234_32 {e with outcome := f} = ((review check_4604e8b75234_32 e).1, f check_4604e8b75234_32.subject) :=
  ⟨recorded_iff check_4604e8b75234_32 e, outcome_independent check_4604e8b75234_32 e f⟩
example : tests check_4604e8b75234_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
