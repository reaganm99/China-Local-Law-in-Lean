import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第二十一条（节选）　鼓励引导社会资本通过多种方式投资地理信息产业，鼓励运用政府与社会资本合作模式，推动地理信息产业及其相关产业集群化、规范化发展。
工作措施与目标分列核对
-/
def check_e85c6ecd56fb_21 : Rule :=
  ⟨"", ["鼓励"], "引导社会资本通过多种方式投资地理信息产业，鼓励运用政府与社会资本合作模式，推动地理信息产业及其相关产业集群化、规范化发展"⟩
theorem rule_e85c6ecd56fb_21 (e : Evidence) (f : String → Fact) :
    ((review check_e85c6ecd56fb_21 e).1 = .recorded ↔
      check_e85c6ecd56fb_21.verbs ≠ [] ∧ e.scope check_e85c6ecd56fb_21.context = .yes ∧
      e.sameSubject check_e85c6ecd56fb_21.subject = .yes ∧
      ∀ v ∈ check_e85c6ecd56fb_21.verbs, e.measure v check_e85c6ecd56fb_21.subject = .yes) ∧
    review check_e85c6ecd56fb_21 {e with outcome := f} = ((review check_e85c6ecd56fb_21 e).1, f check_e85c6ecd56fb_21.subject) :=
  ⟨recorded_iff check_e85c6ecd56fb_21 e, outcome_independent check_e85c6ecd56fb_21 e f⟩
example : tests check_e85c6ecd56fb_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第二十条（节选）　本市实行装修垃圾管理责任区、责任人制度。
工作措施与目标分列核对
-/
def check_4308aac2db1e_20 : Rule :=
  ⟨"本市", ["实行"], "装修垃圾管理责任区、责任人制度"⟩
theorem rule_4308aac2db1e_20 (e : Evidence) (f : String → Fact) :
    ((review check_4308aac2db1e_20 e).1 = .recorded ↔
      check_4308aac2db1e_20.verbs ≠ [] ∧ e.scope check_4308aac2db1e_20.context = .yes ∧
      e.sameSubject check_4308aac2db1e_20.subject = .yes ∧
      ∀ v ∈ check_4308aac2db1e_20.verbs, e.measure v check_4308aac2db1e_20.subject = .yes) ∧
    review check_4308aac2db1e_20 {e with outcome := f} = ((review check_4308aac2db1e_20 e).1, f check_4308aac2db1e_20.subject) :=
  ⟨recorded_iff check_4308aac2db1e_20 e, outcome_independent check_4308aac2db1e_20 e f⟩
example : tests check_4308aac2db1e_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第三十一条（节选）　本市推进长三角区域志愿服务一体化发展，建立与对口支援、山海协作地区志愿服务合作机制，积极参与国际志愿服务交流与合作，传播中国特色志愿服务文化。
工作措施与目标分列核对
-/
def check_47fe2886eb36_31 : Rule :=
  ⟨"本市", ["推进"], "长三角区域志愿服务一体化发展，建立与对口支援、山海协作地区志愿服务合作机制，积极参与国际志愿服务交流与合作，传播中国特色志愿服务文化"⟩
theorem rule_47fe2886eb36_31 (e : Evidence) (f : String → Fact) :
    ((review check_47fe2886eb36_31 e).1 = .recorded ↔
      check_47fe2886eb36_31.verbs ≠ [] ∧ e.scope check_47fe2886eb36_31.context = .yes ∧
      e.sameSubject check_47fe2886eb36_31.subject = .yes ∧
      ∀ v ∈ check_47fe2886eb36_31.verbs, e.measure v check_47fe2886eb36_31.subject = .yes) ∧
    review check_47fe2886eb36_31 {e with outcome := f} = ((review check_47fe2886eb36_31 e).1, f check_47fe2886eb36_31.subject) :=
  ⟨recorded_iff check_47fe2886eb36_31 e, outcome_independent check_47fe2886eb36_31 e f⟩
example : tests check_47fe2886eb36_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第四十四条（节选）　鼓励市和区（县、市）人民政府及其有关部门先行先试有利于数据共享开放、流通交易、产业发展的创新举措，建立鼓励创新、包容创新的容错纠错机制。
工作措施与目标分列核对
-/
def check_17a0f069791d_44 : Rule :=
  ⟨"", ["鼓励"], "市和区（县、市）人民政府及其有关部门先行先试有利于数据共享开放、流通交易、产业发展的创新举措，建立鼓励创新、包容创新的容错纠错机制"⟩
theorem rule_17a0f069791d_44 (e : Evidence) (f : String → Fact) :
    ((review check_17a0f069791d_44 e).1 = .recorded ↔
      check_17a0f069791d_44.verbs ≠ [] ∧ e.scope check_17a0f069791d_44.context = .yes ∧
      e.sameSubject check_17a0f069791d_44.subject = .yes ∧
      ∀ v ∈ check_17a0f069791d_44.verbs, e.measure v check_17a0f069791d_44.subject = .yes) ∧
    review check_17a0f069791d_44 {e with outcome := f} = ((review check_17a0f069791d_44 e).1, f check_17a0f069791d_44.subject) :=
  ⟨recorded_iff check_17a0f069791d_44 e, outcome_independent check_17a0f069791d_44 e f⟩
example : tests check_17a0f069791d_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第八条（节选）　鼓励公民、法人和其他组织参与气候资源的开发利用和保护，支持相关科学技术研究和先进技术的推广使用。
工作措施与目标分列核对
-/
def check_ef22c24a3374_8 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织参与气候资源的开发利用和保护，支持相关科学技术研究和先进技术的推广使用"⟩
theorem rule_ef22c24a3374_8 (e : Evidence) (f : String → Fact) :
    ((review check_ef22c24a3374_8 e).1 = .recorded ↔
      check_ef22c24a3374_8.verbs ≠ [] ∧ e.scope check_ef22c24a3374_8.context = .yes ∧
      e.sameSubject check_ef22c24a3374_8.subject = .yes ∧
      ∀ v ∈ check_ef22c24a3374_8.verbs, e.measure v check_ef22c24a3374_8.subject = .yes) ∧
    review check_ef22c24a3374_8 {e with outcome := f} = ((review check_ef22c24a3374_8 e).1, f check_ef22c24a3374_8.subject) :=
  ⟨recorded_iff check_ef22c24a3374_8 e, outcome_independent check_ef22c24a3374_8 e f⟩
example : tests check_ef22c24a3374_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第三十二条（节选）　鼓励电梯相关行业协会和电梯安装、改造、修理、维护保养单位将工作标准自我声明、服务质量公开承诺、行业自律等信息，接入电梯综合信息服务平台。
工作措施与目标分列核对
-/
def check_9d4dc449bf19_32 : Rule :=
  ⟨"", ["鼓励"], "电梯相关行业协会和电梯安装、改造、修理、维护保养单位将工作标准自我声明、服务质量公开承诺、行业自律等信息，接入电梯综合信息服务平台"⟩
theorem rule_9d4dc449bf19_32 (e : Evidence) (f : String → Fact) :
    ((review check_9d4dc449bf19_32 e).1 = .recorded ↔
      check_9d4dc449bf19_32.verbs ≠ [] ∧ e.scope check_9d4dc449bf19_32.context = .yes ∧
      e.sameSubject check_9d4dc449bf19_32.subject = .yes ∧
      ∀ v ∈ check_9d4dc449bf19_32.verbs, e.measure v check_9d4dc449bf19_32.subject = .yes) ∧
    review check_9d4dc449bf19_32 {e with outcome := f} = ((review check_9d4dc449bf19_32 e).1, f check_9d4dc449bf19_32.subject) :=
  ⟨recorded_iff check_9d4dc449bf19_32 e, outcome_independent check_9d4dc449bf19_32 e f⟩
example : tests check_9d4dc449bf19_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第十条（节选）　市信用工作机构建立以统一社会信用代码为标识的信用主体的信用档案，用于记录信用主体的信用信息。
工作措施与目标分列核对
-/
def check_ad1ef6f1b9bd_10 : Rule :=
  ⟨"市信用工作机构", ["建立"], "以统一社会信用代码为标识的信用主体的信用档案，用于记录信用主体的信用信息"⟩
theorem rule_ad1ef6f1b9bd_10 (e : Evidence) (f : String → Fact) :
    ((review check_ad1ef6f1b9bd_10 e).1 = .recorded ↔
      check_ad1ef6f1b9bd_10.verbs ≠ [] ∧ e.scope check_ad1ef6f1b9bd_10.context = .yes ∧
      e.sameSubject check_ad1ef6f1b9bd_10.subject = .yes ∧
      ∀ v ∈ check_ad1ef6f1b9bd_10.verbs, e.measure v check_ad1ef6f1b9bd_10.subject = .yes) ∧
    review check_ad1ef6f1b9bd_10 {e with outcome := f} = ((review check_ad1ef6f1b9bd_10 e).1, f check_ad1ef6f1b9bd_10.subject) :=
  ⟨recorded_iff check_ad1ef6f1b9bd_10 e, outcome_independent check_ad1ef6f1b9bd_10 e f⟩
example : tests check_ad1ef6f1b9bd_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第八条（节选）　本市弘扬崇尚科学、尊重人才、诚实守信、开放共享的社会风尚，传承甬商创业创新精神，营造鼓励创新、宽容失败的社会氛围。
工作措施与目标分列核对
-/
def check_934c12544aa9_8 : Rule :=
  ⟨"本市", ["弘扬"], "崇尚科学、尊重人才、诚实守信、开放共享的社会风尚，传承甬商创业创新精神，营造鼓励创新、宽容失败的社会氛围"⟩
theorem rule_934c12544aa9_8 (e : Evidence) (f : String → Fact) :
    ((review check_934c12544aa9_8 e).1 = .recorded ↔
      check_934c12544aa9_8.verbs ≠ [] ∧ e.scope check_934c12544aa9_8.context = .yes ∧
      e.sameSubject check_934c12544aa9_8.subject = .yes ∧
      ∀ v ∈ check_934c12544aa9_8.verbs, e.measure v check_934c12544aa9_8.subject = .yes) ∧
    review check_934c12544aa9_8 {e with outcome := f} = ((review check_934c12544aa9_8 e).1, f check_934c12544aa9_8.subject) :=
  ⟨recorded_iff check_934c12544aa9_8 e, outcome_independent check_934c12544aa9_8 e f⟩
example : tests check_934c12544aa9_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第二十五条（节选）　鼓励企业加强知识产权运用，支持企业以专利权、商标权等知识产权形成的无形资产发行资产证券化产品。
工作措施与目标分列核对
-/
def check_934c12544aa9_25 : Rule :=
  ⟨"", ["鼓励"], "企业加强知识产权运用，支持企业以专利权、商标权等知识产权形成的无形资产发行资产证券化产品"⟩
theorem rule_934c12544aa9_25 (e : Evidence) (f : String → Fact) :
    ((review check_934c12544aa9_25 e).1 = .recorded ↔
      check_934c12544aa9_25.verbs ≠ [] ∧ e.scope check_934c12544aa9_25.context = .yes ∧
      e.sameSubject check_934c12544aa9_25.subject = .yes ∧
      ∀ v ∈ check_934c12544aa9_25.verbs, e.measure v check_934c12544aa9_25.subject = .yes) ∧
    review check_934c12544aa9_25 {e with outcome := f} = ((review check_934c12544aa9_25 e).1, f check_934c12544aa9_25.subject) :=
  ⟨recorded_iff check_934c12544aa9_25 e, outcome_independent check_934c12544aa9_25 e f⟩
example : tests check_934c12544aa9_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第三十五条（节选）　本市建立健全海外科学技术人才引进保障支持机制，为海外科学技术人才提供工作许可、居留许可等方面的便利。
工作措施与目标分列核对
-/
def check_934c12544aa9_35 : Rule :=
  ⟨"本市", ["建立"], "健全海外科学技术人才引进保障支持机制，为海外科学技术人才提供工作许可、居留许可等方面的便利"⟩
theorem rule_934c12544aa9_35 (e : Evidence) (f : String → Fact) :
    ((review check_934c12544aa9_35 e).1 = .recorded ↔
      check_934c12544aa9_35.verbs ≠ [] ∧ e.scope check_934c12544aa9_35.context = .yes ∧
      e.sameSubject check_934c12544aa9_35.subject = .yes ∧
      ∀ v ∈ check_934c12544aa9_35.verbs, e.measure v check_934c12544aa9_35.subject = .yes) ∧
    review check_934c12544aa9_35 {e with outcome := f} = ((review check_934c12544aa9_35 e).1, f check_934c12544aa9_35.subject) :=
  ⟨recorded_iff check_934c12544aa9_35 e, outcome_independent check_934c12544aa9_35 e f⟩
example : tests check_934c12544aa9_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第三十一条（节选）　统计、教育等部门依法开展终身教育统计工作，做好统计资料的管理，并定期发布相关信息。
工作措施与目标分列核对
-/
def check_c6d7483ef278_31 : Rule :=
  ⟨"统计、教育等部门依法", ["开展"], "终身教育统计工作，做好统计资料的管理，并定期发布相关信息"⟩
theorem rule_c6d7483ef278_31 (e : Evidence) (f : String → Fact) :
    ((review check_c6d7483ef278_31 e).1 = .recorded ↔
      check_c6d7483ef278_31.verbs ≠ [] ∧ e.scope check_c6d7483ef278_31.context = .yes ∧
      e.sameSubject check_c6d7483ef278_31.subject = .yes ∧
      ∀ v ∈ check_c6d7483ef278_31.verbs, e.measure v check_c6d7483ef278_31.subject = .yes) ∧
    review check_c6d7483ef278_31 {e with outcome := f} = ((review check_c6d7483ef278_31 e).1, f check_c6d7483ef278_31.subject) :=
  ⟨recorded_iff check_c6d7483ef278_31 e, outcome_independent check_c6d7483ef278_31 e f⟩
example : tests check_c6d7483ef278_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第九条（节选）　鼓励和支持行业协会以及节能产品设计、生产、销售单位，推广节能产品，指导用户正确使用节能产品，引导节能型消费。
两项措施逐项核对
-/
def check_1787aa1f89ec_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "行业协会以及节能产品设计、生产、销售单位，推广节能产品，指导用户正确使用节能产品，引导节能型消费"⟩
theorem rule_1787aa1f89ec_9 (e : Evidence) (f : String → Fact) :
    ((review check_1787aa1f89ec_9 e).1 = .recorded ↔
      check_1787aa1f89ec_9.verbs ≠ [] ∧ e.scope check_1787aa1f89ec_9.context = .yes ∧
      e.sameSubject check_1787aa1f89ec_9.subject = .yes ∧
      ∀ v ∈ check_1787aa1f89ec_9.verbs, e.measure v check_1787aa1f89ec_9.subject = .yes) ∧
    review check_1787aa1f89ec_9 {e with outcome := f} = ((review check_1787aa1f89ec_9 e).1, f check_1787aa1f89ec_9.subject) :=
  ⟨recorded_iff check_1787aa1f89ec_9 e, outcome_independent check_1787aa1f89ec_9 e f⟩
example : tests check_1787aa1f89ec_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
