import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第三条（节选）　本省建立健全由和解、调解、行政裁决、行政复议、仲裁、诉讼等途径有机衔接、协调联动、高效便捷的纠纷多元化解机制，合理配置纠纷化解资源，为当事人提供适宜的纠纷化解渠道。
工作措施与目标分列核对
-/
def check_9c7edd3960be_3 : Rule :=
  ⟨"本省", ["建立"], "健全由和解、调解、行政裁决、行政复议、仲裁、诉讼等途径有机衔接、协调联动、高效便捷的纠纷多元化解机制，合理配置纠纷化解资源，为当事人提供适宜的纠纷化解渠道"⟩
theorem rule_9c7edd3960be_3 (e : Evidence) (f : String → Fact) :
    ((review check_9c7edd3960be_3 e).1 = .recorded ↔
      check_9c7edd3960be_3.verbs ≠ [] ∧ e.scope check_9c7edd3960be_3.context = .yes ∧
      e.sameSubject check_9c7edd3960be_3.subject = .yes ∧
      ∀ v ∈ check_9c7edd3960be_3.verbs, e.measure v check_9c7edd3960be_3.subject = .yes) ∧
    review check_9c7edd3960be_3 {e with outcome := f} = ((review check_9c7edd3960be_3 e).1, f check_9c7edd3960be_3.subject) :=
  ⟨recorded_iff check_9c7edd3960be_3 e, outcome_independent check_9c7edd3960be_3 e f⟩
example : tests check_9c7edd3960be_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第十九条（节选）　鼓励和引导当事人优先选择成本较低、对抗性较弱、有利于修复关系的途径化解纠纷。
两项措施逐项核对
-/
def check_9c7edd3960be_19 : Rule :=
  ⟨"", ["鼓励", "引导"], "当事人优先选择成本较低、对抗性较弱、有利于修复关系的途径化解纠纷"⟩
theorem rule_9c7edd3960be_19 (e : Evidence) (f : String → Fact) :
    ((review check_9c7edd3960be_19 e).1 = .recorded ↔
      check_9c7edd3960be_19.verbs ≠ [] ∧ e.scope check_9c7edd3960be_19.context = .yes ∧
      e.sameSubject check_9c7edd3960be_19.subject = .yes ∧
      ∀ v ∈ check_9c7edd3960be_19.verbs, e.measure v check_9c7edd3960be_19.subject = .yes) ∧
    review check_9c7edd3960be_19 {e with outcome := f} = ((review check_9c7edd3960be_19 e).1, f check_9c7edd3960be_19.subject) :=
  ⟨recorded_iff check_9c7edd3960be_19 e, outcome_independent check_9c7edd3960be_19 e f⟩
example : tests check_9c7edd3960be_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第四十九条（节选）　鼓励和支持人民调解员、律师、基层法律服务工作者、社会志愿者设立调解工作室。
两项措施逐项核对
-/
def check_9c7edd3960be_49 : Rule :=
  ⟨"", ["鼓励", "支持"], "人民调解员、律师、基层法律服务工作者、社会志愿者设立调解工作室"⟩
theorem rule_9c7edd3960be_49 (e : Evidence) (f : String → Fact) :
    ((review check_9c7edd3960be_49 e).1 = .recorded ↔
      check_9c7edd3960be_49.verbs ≠ [] ∧ e.scope check_9c7edd3960be_49.context = .yes ∧
      e.sameSubject check_9c7edd3960be_49.subject = .yes ∧
      ∀ v ∈ check_9c7edd3960be_49.verbs, e.measure v check_9c7edd3960be_49.subject = .yes) ∧
    review check_9c7edd3960be_49 {e with outcome := f} = ((review check_9c7edd3960be_49 e).1, f check_9c7edd3960be_49.subject) :=
  ⟨recorded_iff check_9c7edd3960be_49 e, outcome_independent check_9c7edd3960be_49 e f⟩
example : tests check_9c7edd3960be_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第五十条（节选）　鼓励和支持律师协会、律师事务所建立律师调解员队伍，为纠纷化解提供服务。
两项措施逐项核对
-/
def check_9c7edd3960be_50 : Rule :=
  ⟨"", ["鼓励", "支持"], "律师协会、律师事务所建立律师调解员队伍，为纠纷化解提供服务"⟩
theorem rule_9c7edd3960be_50 (e : Evidence) (f : String → Fact) :
    ((review check_9c7edd3960be_50 e).1 = .recorded ↔
      check_9c7edd3960be_50.verbs ≠ [] ∧ e.scope check_9c7edd3960be_50.context = .yes ∧
      e.sameSubject check_9c7edd3960be_50.subject = .yes ∧
      ∀ v ∈ check_9c7edd3960be_50.verbs, e.measure v check_9c7edd3960be_50.subject = .yes) ∧
    review check_9c7edd3960be_50 {e with outcome := f} = ((review check_9c7edd3960be_50 e).1, f check_9c7edd3960be_50.subject) :=
  ⟨recorded_iff check_9c7edd3960be_50 e, outcome_independent check_9c7edd3960be_50 e f⟩
example : tests check_9c7edd3960be_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第二十五条（节选）　鼓励和支持符合国家规定条件的企业开展机动车零部件、工程机械、矿山机械、机床、办公设备等产品的再制造和废弃电器电子产品、报废机动车船、废轮胎、废铅酸电池等特定产品的再利用,并防止产生再次污染。
两项措施逐项核对
-/
def check_9a5819594652_25 : Rule :=
  ⟨"", ["鼓励", "支持"], "符合国家规定条件的企业开展机动车零部件、工程机械、矿山机械、机床、办公设备等产品的再制造和废弃电器电子产品、报废机动车船、废轮胎、废铅酸电池等特定产品的再利用,并防止产生再次污染"⟩
theorem rule_9a5819594652_25 (e : Evidence) (f : String → Fact) :
    ((review check_9a5819594652_25 e).1 = .recorded ↔
      check_9a5819594652_25.verbs ≠ [] ∧ e.scope check_9a5819594652_25.context = .yes ∧
      e.sameSubject check_9a5819594652_25.subject = .yes ∧
      ∀ v ∈ check_9a5819594652_25.verbs, e.measure v check_9a5819594652_25.subject = .yes) ∧
    review check_9a5819594652_25 {e with outcome := f} = ((review check_9a5819594652_25 e).1, f check_9a5819594652_25.subject) :=
  ⟨recorded_iff check_9a5819594652_25 e, outcome_independent check_9a5819594652_25 e f⟩
example : tests check_9a5819594652_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第三十条（节选）　鼓励和支持种养大户、家庭农场、农民专业合作社和农业龙头企业等新型经营主体开展联合与协作，推进统防统治、种养循环和废弃物资源化利用。
两项措施逐项核对
-/
def check_9a5819594652_30 : Rule :=
  ⟨"", ["鼓励", "支持"], "种养大户、家庭农场、农民专业合作社和农业龙头企业等新型经营主体开展联合与协作，推进统防统治、种养循环和废弃物资源化利用"⟩
theorem rule_9a5819594652_30 (e : Evidence) (f : String → Fact) :
    ((review check_9a5819594652_30 e).1 = .recorded ↔
      check_9a5819594652_30.verbs ≠ [] ∧ e.scope check_9a5819594652_30.context = .yes ∧
      e.sameSubject check_9a5819594652_30.subject = .yes ∧
      ∀ v ∈ check_9a5819594652_30.verbs, e.measure v check_9a5819594652_30.subject = .yes) ∧
    review check_9a5819594652_30 {e with outcome := f} = ((review check_9a5819594652_30 e).1, f check_9a5819594652_30.subject) :=
  ⟨recorded_iff check_9a5819594652_30 e, outcome_independent check_9a5819594652_30 e f⟩
example : tests check_9a5819594652_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第五条（节选）　鼓励境内外企业及其他经济组织和个人在保税港区投资、兴办企业或者设立机构。
工作措施与目标分列核对
-/
def check_39e54b726faf_5 : Rule :=
  ⟨"", ["鼓励"], "境内外企业及其他经济组织和个人在保税港区投资、兴办企业或者设立机构"⟩
theorem rule_39e54b726faf_5 (e : Evidence) (f : String → Fact) :
    ((review check_39e54b726faf_5 e).1 = .recorded ↔
      check_39e54b726faf_5.verbs ≠ [] ∧ e.scope check_39e54b726faf_5.context = .yes ∧
      e.sameSubject check_39e54b726faf_5.subject = .yes ∧
      ∀ v ∈ check_39e54b726faf_5.verbs, e.measure v check_39e54b726faf_5.subject = .yes) ∧
    review check_39e54b726faf_5 {e with outcome := f} = ((review check_39e54b726faf_5 e).1, f check_39e54b726faf_5.subject) :=
  ⟨recorded_iff check_39e54b726faf_5 e, outcome_independent check_39e54b726faf_5 e f⟩
example : tests check_39e54b726faf_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第十一条（节选）　鼓励和支持公民、法人和其他组织向文化主管部门提供非物质文化遗产线索，依法进行非物质文化遗产调查，并在调查结束后将实物图片、资料复制件，提交非物质文化遗产所在地的县（市、区）人民政府文化主管部门。
两项措施逐项核对
-/
def check_362e5db5185c_11 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织向文化主管部门提供非物质文化遗产线索，依法进行非物质文化遗产调查，并在调查结束后将实物图片、资料复制件，提交非物质文化遗产所在地的县（市、区）人民政府文化主管部门"⟩
theorem rule_362e5db5185c_11 (e : Evidence) (f : String → Fact) :
    ((review check_362e5db5185c_11 e).1 = .recorded ↔
      check_362e5db5185c_11.verbs ≠ [] ∧ e.scope check_362e5db5185c_11.context = .yes ∧
      e.sameSubject check_362e5db5185c_11.subject = .yes ∧
      ∀ v ∈ check_362e5db5185c_11.verbs, e.measure v check_362e5db5185c_11.subject = .yes) ∧
    review check_362e5db5185c_11 {e with outcome := f} = ((review check_362e5db5185c_11 e).1, f check_362e5db5185c_11.subject) :=
  ⟨recorded_iff check_362e5db5185c_11 e, outcome_independent check_362e5db5185c_11 e f⟩
example : tests check_362e5db5185c_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
