import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第二十七条（节选）　示范区引进国内外金融机构，设立各类要素交易所，构建多层次多元化的投融资体系和金融市场，建设资本特区，为示范区发展提供金融服务。
制度和政策行动的记录与成效分核
-/
def check_db4bbb9103b7_27 : Rule :=
  ⟨"示范区引进国内外金融机构，", ["设立"], "各类要素交易所，构建多层次多元化的投融资体系和金融市场，建设资本特区，为示范区发展提供金融服务"⟩
theorem rule_db4bbb9103b7_27 (e : Evidence) (f : String → Fact) :
    ((review check_db4bbb9103b7_27 e).1 = .recorded ↔
      check_db4bbb9103b7_27.verbs ≠ [] ∧ e.scope check_db4bbb9103b7_27.context = .yes ∧
      e.sameSubject check_db4bbb9103b7_27.subject = .yes ∧
      ∀ v ∈ check_db4bbb9103b7_27.verbs, e.measure v check_db4bbb9103b7_27.subject = .yes) ∧
    review check_db4bbb9103b7_27 {e with outcome := f} = ((review check_db4bbb9103b7_27 e).1, f check_db4bbb9103b7_27.subject) :=
  ⟨recorded_iff check_db4bbb9103b7_27 e, outcome_independent check_db4bbb9103b7_27 e f⟩
example : tests check_db4bbb9103b7_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第四十四条（节选）　在自贸试验区内建立生态环境硬约束机制，明确环境质量要求，促进自贸试验区绿色产业集聚发展。
制度和政策行动的记录与成效分核
-/
def check_42a3bf1a96dd_44 : Rule :=
  ⟨"在自贸试验区内", ["建立"], "生态环境硬约束机制，明确环境质量要求，促进自贸试验区绿色产业集聚发展"⟩
theorem rule_42a3bf1a96dd_44 (e : Evidence) (f : String → Fact) :
    ((review check_42a3bf1a96dd_44 e).1 = .recorded ↔
      check_42a3bf1a96dd_44.verbs ≠ [] ∧ e.scope check_42a3bf1a96dd_44.context = .yes ∧
      e.sameSubject check_42a3bf1a96dd_44.subject = .yes ∧
      ∀ v ∈ check_42a3bf1a96dd_44.verbs, e.measure v check_42a3bf1a96dd_44.subject = .yes) ∧
    review check_42a3bf1a96dd_44 {e with outcome := f} = ((review check_42a3bf1a96dd_44 e).1, f check_42a3bf1a96dd_44.subject) :=
  ⟨recorded_iff check_42a3bf1a96dd_44 e, outcome_independent check_42a3bf1a96dd_44 e f⟩
example : tests check_42a3bf1a96dd_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第四十六条（节选）　推进中欧班列在自贸试验区的发展，优化、拓展班列线路。
制度和政策行动的记录与成效分核
-/
def check_42a3bf1a96dd_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "中欧班列在自贸试验区的发展，优化、拓展班列线路"⟩
theorem rule_42a3bf1a96dd_46 (e : Evidence) (f : String → Fact) :
    ((review check_42a3bf1a96dd_46 e).1 = .recorded ↔
      check_42a3bf1a96dd_46.verbs ≠ [] ∧ e.scope check_42a3bf1a96dd_46.context = .yes ∧
      e.sameSubject check_42a3bf1a96dd_46.subject = .yes ∧
      ∀ v ∈ check_42a3bf1a96dd_46.verbs, e.measure v check_42a3bf1a96dd_46.subject = .yes) ∧
    review check_42a3bf1a96dd_46 {e with outcome := f} = ((review check_42a3bf1a96dd_46 e).1, f check_42a3bf1a96dd_46.subject) :=
  ⟨recorded_iff check_42a3bf1a96dd_46 e, outcome_independent check_42a3bf1a96dd_46 e f⟩
example : tests check_42a3bf1a96dd_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第五十条（节选）　增强口岸服务辐射功能，推进自贸试验区与中部、长江经济带其他地区口岸互联互通，探索开展货物通关、贸易统计、经认证的经营者互认、检验检测认证等方面合作，打造中部和长江经济带国际贸易大通道。
制度和政策行动的记录与成效分核
-/
def check_42a3bf1a96dd_50 : Rule :=
  ⟨"增强口岸服务辐射功能，", ["推进"], "自贸试验区与中部、长江经济带其他地区口岸互联互通，探索开展货物通关、贸易统计、经认证的经营者互认、检验检测认证等方面合作，打造中部和长江经济带国际贸易大通道"⟩
theorem rule_42a3bf1a96dd_50 (e : Evidence) (f : String → Fact) :
    ((review check_42a3bf1a96dd_50 e).1 = .recorded ↔
      check_42a3bf1a96dd_50.verbs ≠ [] ∧ e.scope check_42a3bf1a96dd_50.context = .yes ∧
      e.sameSubject check_42a3bf1a96dd_50.subject = .yes ∧
      ∀ v ∈ check_42a3bf1a96dd_50.verbs, e.measure v check_42a3bf1a96dd_50.subject = .yes) ∧
    review check_42a3bf1a96dd_50 {e with outcome := f} = ((review check_42a3bf1a96dd_50 e).1, f check_42a3bf1a96dd_50.subject) :=
  ⟨recorded_iff check_42a3bf1a96dd_50 e, outcome_independent check_42a3bf1a96dd_50 e f⟩
example : tests check_42a3bf1a96dd_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第五十一条（节选）　构建区域商品交易集散中心、信息中心和价格形成中心，支持中部地区产权交易市场、技术交易市场、排污权交易市场和碳排放权交易市场在自贸试验区内开展业务。
制度和政策行动的记录与成效分核
-/
def check_42a3bf1a96dd_51 : Rule :=
  ⟨"构建区域商品交易集散中心、信息中心和价格形成中心，", ["支持"], "中部地区产权交易市场、技术交易市场、排污权交易市场和碳排放权交易市场在自贸试验区内开展业务"⟩
theorem rule_42a3bf1a96dd_51 (e : Evidence) (f : String → Fact) :
    ((review check_42a3bf1a96dd_51 e).1 = .recorded ↔
      check_42a3bf1a96dd_51.verbs ≠ [] ∧ e.scope check_42a3bf1a96dd_51.context = .yes ∧
      e.sameSubject check_42a3bf1a96dd_51.subject = .yes ∧
      ∀ v ∈ check_42a3bf1a96dd_51.verbs, e.measure v check_42a3bf1a96dd_51.subject = .yes) ∧
    review check_42a3bf1a96dd_51 {e with outcome := f} = ((review check_42a3bf1a96dd_51 e).1, f check_42a3bf1a96dd_51.subject) :=
  ⟨recorded_iff check_42a3bf1a96dd_51 e, outcome_independent check_42a3bf1a96dd_51 e f⟩
example : tests check_42a3bf1a96dd_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第四十二条（节选）　鼓励企业运用现代技术工艺开展中药材精深加工，研发中医特色诊疗设备、中医健身器械，发展中药保健食品等中药材料新产品。
制度和政策行动的记录与成效分核
-/
def check_b4d0975baf0a_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业运用现代技术工艺开展中药材精深加工，研发中医特色诊疗设备、中医健身器械，发展中药保健食品等中药材料新产品"⟩
theorem rule_b4d0975baf0a_42 (e : Evidence) (f : String → Fact) :
    ((review check_b4d0975baf0a_42 e).1 = .recorded ↔
      check_b4d0975baf0a_42.verbs ≠ [] ∧ e.scope check_b4d0975baf0a_42.context = .yes ∧
      e.sameSubject check_b4d0975baf0a_42.subject = .yes ∧
      ∀ v ∈ check_b4d0975baf0a_42.verbs, e.measure v check_b4d0975baf0a_42.subject = .yes) ∧
    review check_b4d0975baf0a_42 {e with outcome := f} = ((review check_b4d0975baf0a_42 e).1, f check_b4d0975baf0a_42.subject) :=
  ⟨recorded_iff check_b4d0975baf0a_42 e, outcome_independent check_b4d0975baf0a_42 e f⟩
example : tests check_b4d0975baf0a_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第三条（节选）　省人民代表大会坚持以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，维护人民利益，接受人民监督。
制度和政策行动的记录与成效分核
-/
def check_84590a6880d3_3 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，维护人民利益，接受人民监督"⟩
theorem rule_84590a6880d3_3 (e : Evidence) (f : String → Fact) :
    ((review check_84590a6880d3_3 e).1 = .recorded ↔
      check_84590a6880d3_3.verbs ≠ [] ∧ e.scope check_84590a6880d3_3.context = .yes ∧
      e.sameSubject check_84590a6880d3_3.subject = .yes ∧
      ∀ v ∈ check_84590a6880d3_3.verbs, e.measure v check_84590a6880d3_3.subject = .yes) ∧
    review check_84590a6880d3_3 {e with outcome := f} = ((review check_84590a6880d3_3 e).1, f check_84590a6880d3_3.subject) :=
  ⟨recorded_iff check_84590a6880d3_3 e, outcome_independent check_84590a6880d3_3 e f⟩
example : tests check_84590a6880d3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第三条（节选）　促进革命老区发展坚持政府主导、部门帮扶、社会参与、自我发展，实行统筹兼顾与突出重点相结合、产业发展与基础设施建设相结合、经济发展与生态文明建设相结合、政策扶持与社会多元投入相结合、多方帮扶与自力更生相结合。
制度和政策行动的记录与成效分核
-/
def check_c07c8100ec8d_3 : Rule :=
  ⟨"促进革命老区发展", ["坚持"], "政府主导、部门帮扶、社会参与、自我发展，实行统筹兼顾与突出重点相结合、产业发展与基础设施建设相结合、经济发展与生态文明建设相结合、政策扶持与社会多元投入相结合、多方帮扶与自力更生相结合"⟩
theorem rule_c07c8100ec8d_3 (e : Evidence) (f : String → Fact) :
    ((review check_c07c8100ec8d_3 e).1 = .recorded ↔
      check_c07c8100ec8d_3.verbs ≠ [] ∧ e.scope check_c07c8100ec8d_3.context = .yes ∧
      e.sameSubject check_c07c8100ec8d_3.subject = .yes ∧
      ∀ v ∈ check_c07c8100ec8d_3.verbs, e.measure v check_c07c8100ec8d_3.subject = .yes) ∧
    review check_c07c8100ec8d_3 {e with outcome := f} = ((review check_c07c8100ec8d_3 e).1, f check_c07c8100ec8d_3.subject) :=
  ⟨recorded_iff check_c07c8100ec8d_3 e, outcome_independent check_c07c8100ec8d_3 e f⟩
example : tests check_c07c8100ec8d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第三条（节选）　农产品质量安全工作坚持预防为主，实行源头治理、风险管理、全程控制，建立科学、严格的监督管理制度，落实农产品生产经营者主体责任、政府属地管理责任、部门监督管理责任，构建协同、高效的社会共治体系。
制度和政策行动的记录与成效分核
-/
def check_c543ab12af9d_3 : Rule :=
  ⟨"农产品质量安全工作", ["坚持"], "预防为主，实行源头治理、风险管理、全程控制，建立科学、严格的监督管理制度，落实农产品生产经营者主体责任、政府属地管理责任、部门监督管理责任，构建协同、高效的社会共治体系"⟩
theorem rule_c543ab12af9d_3 (e : Evidence) (f : String → Fact) :
    ((review check_c543ab12af9d_3 e).1 = .recorded ↔
      check_c543ab12af9d_3.verbs ≠ [] ∧ e.scope check_c543ab12af9d_3.context = .yes ∧
      e.sameSubject check_c543ab12af9d_3.subject = .yes ∧
      ∀ v ∈ check_c543ab12af9d_3.verbs, e.measure v check_c543ab12af9d_3.subject = .yes) ∧
    review check_c543ab12af9d_3 {e with outcome := f} = ((review check_c543ab12af9d_3 e).1, f check_c543ab12af9d_3.subject) :=
  ⟨recorded_iff check_c543ab12af9d_3 e, outcome_independent check_c543ab12af9d_3 e f⟩
example : tests check_c543ab12af9d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第十一条（节选）　分洪区应合理利用土地，调整农业结构，开展多种经营。
制度和政策行动的记录与成效分核
-/
def check_65e679f0a48d_11 : Rule :=
  ⟨"分洪区应合理利用土地，调整农业结构，", ["开展"], "多种经营"⟩
theorem rule_65e679f0a48d_11 (e : Evidence) (f : String → Fact) :
    ((review check_65e679f0a48d_11 e).1 = .recorded ↔
      check_65e679f0a48d_11.verbs ≠ [] ∧ e.scope check_65e679f0a48d_11.context = .yes ∧
      e.sameSubject check_65e679f0a48d_11.subject = .yes ∧
      ∀ v ∈ check_65e679f0a48d_11.verbs, e.measure v check_65e679f0a48d_11.subject = .yes) ∧
    review check_65e679f0a48d_11 {e with outcome := f} = ((review check_65e679f0a48d_11 e).1, f check_65e679f0a48d_11.subject) :=
  ⟨recorded_iff check_65e679f0a48d_11 e, outcome_independent check_65e679f0a48d_11 e f⟩
example : tests check_65e679f0a48d_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第三条（节选）　地质环境管理坚持积极保护与合理利用的原则，实行谁开发谁保护、谁受益谁出资、谁破坏谁治理。
制度和政策行动的记录与成效分核
-/
def check_0c3a3bae48f9_3 : Rule :=
  ⟨"地质环境管理", ["坚持"], "积极保护与合理利用的原则，实行谁开发谁保护、谁受益谁出资、谁破坏谁治理"⟩
theorem rule_0c3a3bae48f9_3 (e : Evidence) (f : String → Fact) :
    ((review check_0c3a3bae48f9_3 e).1 = .recorded ↔
      check_0c3a3bae48f9_3.verbs ≠ [] ∧ e.scope check_0c3a3bae48f9_3.context = .yes ∧
      e.sameSubject check_0c3a3bae48f9_3.subject = .yes ∧
      ∀ v ∈ check_0c3a3bae48f9_3.verbs, e.measure v check_0c3a3bae48f9_3.subject = .yes) ∧
    review check_0c3a3bae48f9_3 {e with outcome := f} = ((review check_0c3a3bae48f9_3 e).1, f check_0c3a3bae48f9_3.subject) :=
  ⟨recorded_iff check_0c3a3bae48f9_3 e, outcome_independent check_0c3a3bae48f9_3 e f⟩
example : tests check_0c3a3bae48f9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第二十一条（节选）　对一级天然林实行全面封禁、永久保护。
制度和政策行动的记录与成效分核
-/
def check_a4ed74d30762_21 : Rule :=
  ⟨"对一级天然林", ["实行"], "全面封禁、永久保护"⟩
theorem rule_a4ed74d30762_21 (e : Evidence) (f : String → Fact) :
    ((review check_a4ed74d30762_21 e).1 = .recorded ↔
      check_a4ed74d30762_21.verbs ≠ [] ∧ e.scope check_a4ed74d30762_21.context = .yes ∧
      e.sameSubject check_a4ed74d30762_21.subject = .yes ∧
      ∀ v ∈ check_a4ed74d30762_21.verbs, e.measure v check_a4ed74d30762_21.subject = .yes) ∧
    review check_a4ed74d30762_21 {e with outcome := f} = ((review check_a4ed74d30762_21 e).1, f check_a4ed74d30762_21.subject) :=
  ⟨recorded_iff check_a4ed74d30762_21 e, outcome_independent check_a4ed74d30762_21 e f⟩
example : tests check_a4ed74d30762_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第五条（节选）　各宗教坚持中国化方向，践行社会主义核心价值观；
制度和政策行动的记录与成效分核
-/
def check_eb60720ae008_5 : Rule :=
  ⟨"各宗教", ["坚持"], "中国化方向，践行社会主义核心价值观"⟩
theorem rule_eb60720ae008_5 (e : Evidence) (f : String → Fact) :
    ((review check_eb60720ae008_5 e).1 = .recorded ↔
      check_eb60720ae008_5.verbs ≠ [] ∧ e.scope check_eb60720ae008_5.context = .yes ∧
      e.sameSubject check_eb60720ae008_5.subject = .yes ∧
      ∀ v ∈ check_eb60720ae008_5.verbs, e.measure v check_eb60720ae008_5.subject = .yes) ∧
    review check_eb60720ae008_5 {e with outcome := f} = ((review check_eb60720ae008_5 e).1, f check_eb60720ae008_5.subject) :=
  ⟨recorded_iff check_eb60720ae008_5 e, outcome_independent check_eb60720ae008_5 e f⟩
example : tests check_eb60720ae008_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第二十二条（节选）　居民委员会所在地的机关、团体、部队、企事业单位及其职工、家属应尊重居民委员会的自治权利，遵守居民公约，支持居民委员会的工作。
制度和政策行动的记录与成效分核
-/
def check_8fce6ce59e44_22 : Rule :=
  ⟨"居民委员会所在地的机关、团体、部队、企事业单位及其职工、家属应尊重居民委员会的自治权利，遵守居民公约，", ["支持"], "居民委员会的工作"⟩
theorem rule_8fce6ce59e44_22 (e : Evidence) (f : String → Fact) :
    ((review check_8fce6ce59e44_22 e).1 = .recorded ↔
      check_8fce6ce59e44_22.verbs ≠ [] ∧ e.scope check_8fce6ce59e44_22.context = .yes ∧
      e.sameSubject check_8fce6ce59e44_22.subject = .yes ∧
      ∀ v ∈ check_8fce6ce59e44_22.verbs, e.measure v check_8fce6ce59e44_22.subject = .yes) ∧
    review check_8fce6ce59e44_22 {e with outcome := f} = ((review check_8fce6ce59e44_22 e).1, f check_8fce6ce59e44_22.subject) :=
  ⟨recorded_iff check_8fce6ce59e44_22 e, outcome_independent check_8fce6ce59e44_22 e f⟩
example : tests check_8fce6ce59e44_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第三条（节选）　保障老年人合法权益是全社会的共同责任，遵循政府主导、社会参与、家庭关爱的原则，促进应对人口老龄化与经济社会协调发展。
制度和政策行动的记录与成效分核
-/
def check_ae7d3f2562ee_3 : Rule :=
  ⟨"保障老年人合法权益是全社会的共同责任，", ["遵循"], "政府主导、社会参与、家庭关爱的原则，促进应对人口老龄化与经济社会协调发展"⟩
theorem rule_ae7d3f2562ee_3 (e : Evidence) (f : String → Fact) :
    ((review check_ae7d3f2562ee_3 e).1 = .recorded ↔
      check_ae7d3f2562ee_3.verbs ≠ [] ∧ e.scope check_ae7d3f2562ee_3.context = .yes ∧
      e.sameSubject check_ae7d3f2562ee_3.subject = .yes ∧
      ∀ v ∈ check_ae7d3f2562ee_3.verbs, e.measure v check_ae7d3f2562ee_3.subject = .yes) ∧
    review check_ae7d3f2562ee_3 {e with outcome := f} = ((review check_ae7d3f2562ee_3 e).1, f check_ae7d3f2562ee_3.subject) :=
  ⟨recorded_iff check_ae7d3f2562ee_3 e, outcome_independent check_ae7d3f2562ee_3 e f⟩
example : tests check_ae7d3f2562ee_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第四条（节选）　节能工作遵循政府引导、市场调节、技术推进、政策激励和社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_60eb3371f326_4 : Rule :=
  ⟨"节能工作", ["遵循"], "政府引导、市场调节、技术推进、政策激励和社会参与的原则"⟩
theorem rule_60eb3371f326_4 (e : Evidence) (f : String → Fact) :
    ((review check_60eb3371f326_4 e).1 = .recorded ↔
      check_60eb3371f326_4.verbs ≠ [] ∧ e.scope check_60eb3371f326_4.context = .yes ∧
      e.sameSubject check_60eb3371f326_4.subject = .yes ∧
      ∀ v ∈ check_60eb3371f326_4.verbs, e.measure v check_60eb3371f326_4.subject = .yes) ∧
    review check_60eb3371f326_4 {e with outcome := f} = ((review check_60eb3371f326_4 e).1, f check_60eb3371f326_4.subject) :=
  ⟨recorded_iff check_60eb3371f326_4 e, outcome_independent check_60eb3371f326_4 e f⟩
example : tests check_60eb3371f326_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第一条（节选）　根据《中华人民共和国集会游行示威法》（以下简称《集会游行示威法》），结合本省实际，制定本实施办法。
制度和政策行动的记录与成效分核
-/
def check_f5ce9bba9c43_1 : Rule :=
  ⟨"根据《中华人民共和国集会游行示威法》（以下简称《集会游行示威法》），结合本省实际，", ["制定"], "本实施办法"⟩
theorem rule_f5ce9bba9c43_1 (e : Evidence) (f : String → Fact) :
    ((review check_f5ce9bba9c43_1 e).1 = .recorded ↔
      check_f5ce9bba9c43_1.verbs ≠ [] ∧ e.scope check_f5ce9bba9c43_1.context = .yes ∧
      e.sameSubject check_f5ce9bba9c43_1.subject = .yes ∧
      ∀ v ∈ check_f5ce9bba9c43_1.verbs, e.measure v check_f5ce9bba9c43_1.subject = .yes) ∧
    review check_f5ce9bba9c43_1 {e with outcome := f} = ((review check_f5ce9bba9c43_1 e).1, f check_f5ce9bba9c43_1.subject) :=
  ⟨recorded_iff check_f5ce9bba9c43_1 e, outcome_independent check_f5ce9bba9c43_1 e f⟩
example : tests check_f5ce9bba9c43_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第三条（节选）　平安建设坚持中国共产党的领导，坚持人民至上，坚持总体国家安全观，坚持统筹发展和安全，坚持系统治理、依法治理、综合治理、源头治理和专项治理相结合，坚持与法治湖北建设一体推进。
制度和政策行动的记录与成效分核
-/
def check_1f657c3caf6d_3 : Rule :=
  ⟨"平安建设", ["坚持"], "中国共产党的领导，坚持人民至上，坚持总体国家安全观，坚持统筹发展和安全，坚持系统治理、依法治理、综合治理、源头治理和专项治理相结合，坚持与法治湖北建设一体推进"⟩
theorem rule_1f657c3caf6d_3 (e : Evidence) (f : String → Fact) :
    ((review check_1f657c3caf6d_3 e).1 = .recorded ↔
      check_1f657c3caf6d_3.verbs ≠ [] ∧ e.scope check_1f657c3caf6d_3.context = .yes ∧
      e.sameSubject check_1f657c3caf6d_3.subject = .yes ∧
      ∀ v ∈ check_1f657c3caf6d_3.verbs, e.measure v check_1f657c3caf6d_3.subject = .yes) ∧
    review check_1f657c3caf6d_3 {e with outcome := f} = ((review check_1f657c3caf6d_3 e).1, f check_1f657c3caf6d_3.subject) :=
  ⟨recorded_iff check_1f657c3caf6d_3 e, outcome_independent check_1f657c3caf6d_3 e f⟩
example : tests check_1f657c3caf6d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第二十三条（节选）　有线电视基本收视维护费和相关服务收费实行政府定价；
制度和政策行动的记录与成效分核
-/
def check_361ff688f952_23 : Rule :=
  ⟨"有线电视基本收视维护费和相关服务收费", ["实行"], "政府定价"⟩
theorem rule_361ff688f952_23 (e : Evidence) (f : String → Fact) :
    ((review check_361ff688f952_23 e).1 = .recorded ↔
      check_361ff688f952_23.verbs ≠ [] ∧ e.scope check_361ff688f952_23.context = .yes ∧
      e.sameSubject check_361ff688f952_23.subject = .yes ∧
      ∀ v ∈ check_361ff688f952_23.verbs, e.measure v check_361ff688f952_23.subject = .yes) ∧
    review check_361ff688f952_23 {e with outcome := f} = ((review check_361ff688f952_23 e).1, f check_361ff688f952_23.subject) :=
  ⟨recorded_iff check_361ff688f952_23 e, outcome_independent check_361ff688f952_23 e f⟩
example : tests check_361ff688f952_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第十条（节选）　森林经营单位应按照以林为主、多种经营、综合利用和以短养长的经营方针，加强森林资源培育，发展速生丰产用材林和经济林，充分利用森林资源，发展多种产业和林产品的深度加工。
制度和政策行动的记录与成效分核
-/
def check_f689939c800a_10 : Rule :=
  ⟨"森林经营单位应按照以林为主、多种经营、综合利用和以短养长的经营方针，", ["加强"], "森林资源培育，发展速生丰产用材林和经济林，充分利用森林资源，发展多种产业和林产品的深度加工"⟩
theorem rule_f689939c800a_10 (e : Evidence) (f : String → Fact) :
    ((review check_f689939c800a_10 e).1 = .recorded ↔
      check_f689939c800a_10.verbs ≠ [] ∧ e.scope check_f689939c800a_10.context = .yes ∧
      e.sameSubject check_f689939c800a_10.subject = .yes ∧
      ∀ v ∈ check_f689939c800a_10.verbs, e.measure v check_f689939c800a_10.subject = .yes) ∧
    review check_f689939c800a_10 {e with outcome := f} = ((review check_f689939c800a_10 e).1, f check_f689939c800a_10.subject) :=
  ⟨recorded_iff check_f689939c800a_10 e, outcome_independent check_f689939c800a_10 e f⟩
example : tests check_f689939c800a_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第三条（节选）　水污染防治坚持预防为主、严防严治、综合治理、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_11584eabb1f8_3 : Rule :=
  ⟨"水污染防治", ["坚持"], "预防为主、严防严治、综合治理、公众参与、损害担责的原则"⟩
theorem rule_11584eabb1f8_3 (e : Evidence) (f : String → Fact) :
    ((review check_11584eabb1f8_3 e).1 = .recorded ↔
      check_11584eabb1f8_3.verbs ≠ [] ∧ e.scope check_11584eabb1f8_3.context = .yes ∧
      e.sameSubject check_11584eabb1f8_3.subject = .yes ∧
      ∀ v ∈ check_11584eabb1f8_3.verbs, e.measure v check_11584eabb1f8_3.subject = .yes) ∧
    review check_11584eabb1f8_3 {e with outcome := f} = ((review check_11584eabb1f8_3 e).1, f check_11584eabb1f8_3.subject) :=
  ⟨recorded_iff check_11584eabb1f8_3 e, outcome_independent check_11584eabb1f8_3 e f⟩
example : tests check_11584eabb1f8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第十四条（节选）　航道建设、养护以政府投入为主，鼓励以多种方式筹集资金。
制度和政策行动的记录与成效分核
-/
def check_9e49b8e8a7f1_14 : Rule :=
  ⟨"航道建设、养护以政府投入为主，", ["鼓励"], "以多种方式筹集资金"⟩
theorem rule_9e49b8e8a7f1_14 (e : Evidence) (f : String → Fact) :
    ((review check_9e49b8e8a7f1_14 e).1 = .recorded ↔
      check_9e49b8e8a7f1_14.verbs ≠ [] ∧ e.scope check_9e49b8e8a7f1_14.context = .yes ∧
      e.sameSubject check_9e49b8e8a7f1_14.subject = .yes ∧
      ∀ v ∈ check_9e49b8e8a7f1_14.verbs, e.measure v check_9e49b8e8a7f1_14.subject = .yes) ∧
    review check_9e49b8e8a7f1_14 {e with outcome := f} = ((review check_9e49b8e8a7f1_14 e).1, f check_9e49b8e8a7f1_14.subject) :=
  ⟨recorded_iff check_9e49b8e8a7f1_14 e, outcome_independent check_9e49b8e8a7f1_14 e f⟩
example : tests check_9e49b8e8a7f1_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第七条（节选）　汉江流域实行河（湖）长制。
制度和政策行动的记录与成效分核
-/
def check_c678db679fa1_7 : Rule :=
  ⟨"汉江流域", ["实行"], "河（湖）长制"⟩
theorem rule_c678db679fa1_7 (e : Evidence) (f : String → Fact) :
    ((review check_c678db679fa1_7 e).1 = .recorded ↔
      check_c678db679fa1_7.verbs ≠ [] ∧ e.scope check_c678db679fa1_7.context = .yes ∧
      e.sameSubject check_c678db679fa1_7.subject = .yes ∧
      ∀ v ∈ check_c678db679fa1_7.verbs, e.measure v check_c678db679fa1_7.subject = .yes) ∧
    review check_c678db679fa1_7 {e with outcome := f} = ((review check_c678db679fa1_7 e).1, f check_c678db679fa1_7.subject) :=
  ⟨recorded_iff check_c678db679fa1_7 e, outcome_independent check_c678db679fa1_7 e f⟩
example : tests check_c678db679fa1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第二十八条（节选）　建立行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系，构建权界清晰、分工合理、责权一致、运转高效的保护机制，综合运用法律、行政、经济、技术、社会治理等多种手段，维护知识产权权利人合法权益。
制度和政策行动的记录与成效分核
-/
def check_770b46c47394_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系，构建权界清晰、分工合理、责权一致、运转高效的保护机制，综合运用法律、行政、经济、技术、社会治理等多种手段，维护知识产权权利人合法权益"⟩
theorem rule_770b46c47394_28 (e : Evidence) (f : String → Fact) :
    ((review check_770b46c47394_28 e).1 = .recorded ↔
      check_770b46c47394_28.verbs ≠ [] ∧ e.scope check_770b46c47394_28.context = .yes ∧
      e.sameSubject check_770b46c47394_28.subject = .yes ∧
      ∀ v ∈ check_770b46c47394_28.verbs, e.measure v check_770b46c47394_28.subject = .yes) ∧
    review check_770b46c47394_28 {e with outcome := f} = ((review check_770b46c47394_28 e).1, f check_770b46c47394_28.subject) :=
  ⟨recorded_iff check_770b46c47394_28 e, outcome_independent check_770b46c47394_28 e f⟩
example : tests check_770b46c47394_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第五条（节选）　科协坚持民主办会的原则，依照法律、法规和章程独立自主地开展工作。
制度和政策行动的记录与成效分核
-/
def check_bdaaecb9f166_5 : Rule :=
  ⟨"科协", ["坚持"], "民主办会的原则，依照法律、法规和章程独立自主地开展工作"⟩
theorem rule_bdaaecb9f166_5 (e : Evidence) (f : String → Fact) :
    ((review check_bdaaecb9f166_5 e).1 = .recorded ↔
      check_bdaaecb9f166_5.verbs ≠ [] ∧ e.scope check_bdaaecb9f166_5.context = .yes ∧
      e.sameSubject check_bdaaecb9f166_5.subject = .yes ∧
      ∀ v ∈ check_bdaaecb9f166_5.verbs, e.measure v check_bdaaecb9f166_5.subject = .yes) ∧
    review check_bdaaecb9f166_5 {e with outcome := f} = ((review check_bdaaecb9f166_5 e).1, f check_bdaaecb9f166_5.subject) :=
  ⟨recorded_iff check_bdaaecb9f166_5 e, outcome_independent check_bdaaecb9f166_5 e f⟩
example : tests check_bdaaecb9f166_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第十条（节选）　科协围绕区域经济社会发展战略和自主创新示范区、科技园区建设以及重要合作发展事项，开展项目合作、专题论坛、成果示范、科技咨询、人才举荐等活动，发挥科技的支撑引领作用。
制度和政策行动的记录与成效分核
-/
def check_bdaaecb9f166_10 : Rule :=
  ⟨"科协围绕区域经济社会发展战略和自主创新示范区、科技园区建设以及重要合作发展事项，", ["开展"], "项目合作、专题论坛、成果示范、科技咨询、人才举荐等活动，发挥科技的支撑引领作用"⟩
theorem rule_bdaaecb9f166_10 (e : Evidence) (f : String → Fact) :
    ((review check_bdaaecb9f166_10 e).1 = .recorded ↔
      check_bdaaecb9f166_10.verbs ≠ [] ∧ e.scope check_bdaaecb9f166_10.context = .yes ∧
      e.sameSubject check_bdaaecb9f166_10.subject = .yes ∧
      ∀ v ∈ check_bdaaecb9f166_10.verbs, e.measure v check_bdaaecb9f166_10.subject = .yes) ∧
    review check_bdaaecb9f166_10 {e with outcome := f} = ((review check_bdaaecb9f166_10 e).1, f check_bdaaecb9f166_10.subject) :=
  ⟨recorded_iff check_bdaaecb9f166_10 e, outcome_independent check_bdaaecb9f166_10 e f⟩
example : tests check_bdaaecb9f166_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第十一条（节选）　科协积极组织学术交流活动，搭建多形式、多层次的学术交流平台，建立国内外科学组织、学术团体和科技工作者的合作关系，推动科技工作者之间、科技工作者与决策者之间的交流，活跃学术思想，推广学术成果，促进学科发展，推动自主创新。
制度和政策行动的记录与成效分核
-/
def check_bdaaecb9f166_11 : Rule :=
  ⟨"科协积极组织学术交流活动，搭建多形式、多层次的学术交流平台，", ["建立"], "国内外科学组织、学术团体和科技工作者的合作关系，推动科技工作者之间、科技工作者与决策者之间的交流，活跃学术思想，推广学术成果，促进学科发展，推动自主创新"⟩
theorem rule_bdaaecb9f166_11 (e : Evidence) (f : String → Fact) :
    ((review check_bdaaecb9f166_11 e).1 = .recorded ↔
      check_bdaaecb9f166_11.verbs ≠ [] ∧ e.scope check_bdaaecb9f166_11.context = .yes ∧
      e.sameSubject check_bdaaecb9f166_11.subject = .yes ∧
      ∀ v ∈ check_bdaaecb9f166_11.verbs, e.measure v check_bdaaecb9f166_11.subject = .yes) ∧
    review check_bdaaecb9f166_11 {e with outcome := f} = ((review check_bdaaecb9f166_11 e).1, f check_bdaaecb9f166_11.subject) :=
  ⟨recorded_iff check_bdaaecb9f166_11 e, outcome_independent check_bdaaecb9f166_11 e f⟩
example : tests check_bdaaecb9f166_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第五条（节选）　省红十字会在中国红十字会总会指导下，加强省际间红十字会的交流协作，开展同香港特别行政区、澳门特别行政区红十字会和台湾地区红十字组织的交流与合作，发展同国外地方红十字会和红新月会的友好合作关系。
制度和政策行动的记录与成效分核
-/
def check_0bf31ff8f023_5 : Rule :=
  ⟨"省红十字会在中国红十字会总会指导下，", ["加强"], "省际间红十字会的交流协作，开展同香港特别行政区、澳门特别行政区红十字会和台湾地区红十字组织的交流与合作，发展同国外地方红十字会和红新月会的友好合作关系"⟩
theorem rule_0bf31ff8f023_5 (e : Evidence) (f : String → Fact) :
    ((review check_0bf31ff8f023_5 e).1 = .recorded ↔
      check_0bf31ff8f023_5.verbs ≠ [] ∧ e.scope check_0bf31ff8f023_5.context = .yes ∧
      e.sameSubject check_0bf31ff8f023_5.subject = .yes ∧
      ∀ v ∈ check_0bf31ff8f023_5.verbs, e.measure v check_0bf31ff8f023_5.subject = .yes) ∧
    review check_0bf31ff8f023_5 {e with outcome := f} = ((review check_0bf31ff8f023_5 e).1, f check_0bf31ff8f023_5.subject) :=
  ⟨recorded_iff check_0bf31ff8f023_5 e, outcome_independent check_0bf31ff8f023_5 e f⟩
example : tests check_0bf31ff8f023_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第三条（节选）　老年教育坚持党委领导、政府主导、社会参与、公益普惠、开放便捷、平等自愿的原则，实现老有所教、老有所学、老有所乐、老有所为。
制度和政策行动的记录与成效分核
-/
def check_f8543bf344ec_3 : Rule :=
  ⟨"老年教育", ["坚持"], "党委领导、政府主导、社会参与、公益普惠、开放便捷、平等自愿的原则，实现老有所教、老有所学、老有所乐、老有所为"⟩
theorem rule_f8543bf344ec_3 (e : Evidence) (f : String → Fact) :
    ((review check_f8543bf344ec_3 e).1 = .recorded ↔
      check_f8543bf344ec_3.verbs ≠ [] ∧ e.scope check_f8543bf344ec_3.context = .yes ∧
      e.sameSubject check_f8543bf344ec_3.subject = .yes ∧
      ∀ v ∈ check_f8543bf344ec_3.verbs, e.measure v check_f8543bf344ec_3.subject = .yes) ∧
    review check_f8543bf344ec_3 {e with outcome := f} = ((review check_f8543bf344ec_3 e).1, f check_f8543bf344ec_3.subject) :=
  ⟨recorded_iff check_f8543bf344ec_3 e, outcome_independent check_f8543bf344ec_3 e f⟩
example : tests check_f8543bf344ec_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第十六条（节选）　防雷装置实行定期检测制度。
制度和政策行动的记录与成效分核
-/
def check_0be4e1b69f9a_16 : Rule :=
  ⟨"防雷装置", ["实行"], "定期检测制度"⟩
theorem rule_0be4e1b69f9a_16 (e : Evidence) (f : String → Fact) :
    ((review check_0be4e1b69f9a_16 e).1 = .recorded ↔
      check_0be4e1b69f9a_16.verbs ≠ [] ∧ e.scope check_0be4e1b69f9a_16.context = .yes ∧
      e.sameSubject check_0be4e1b69f9a_16.subject = .yes ∧
      ∀ v ∈ check_0be4e1b69f9a_16.verbs, e.measure v check_0be4e1b69f9a_16.subject = .yes) ∧
    review check_0be4e1b69f9a_16 {e with outcome := f} = ((review check_0be4e1b69f9a_16 e).1, f check_0be4e1b69f9a_16.subject) :=
  ⟨recorded_iff check_0be4e1b69f9a_16 e, outcome_independent check_0be4e1b69f9a_16 e f⟩
example : tests check_0be4e1b69f9a_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
