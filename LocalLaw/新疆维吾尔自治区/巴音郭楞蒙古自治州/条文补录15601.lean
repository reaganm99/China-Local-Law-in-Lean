import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第二十条（节选）　鼓励和支持巴音布鲁克羊生产经营者与专业检测机构合作，开展巴音布鲁克羊肉营养成分专业检测与系统分析，深度挖掘巴音布鲁克羊品质特征，促进优质巴音布鲁克羊肉推广，实现产品优质优价。
同一事项的两项地方行动记录
-/
def check_07393a494025_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "巴音布鲁克羊生产经营者与专业检测机构合作，开展巴音布鲁克羊肉营养成分专业检测与系统分析，深度挖掘巴音布鲁克羊品质特征，促进优质巴音布鲁克羊肉推广，实现产品优质优价"⟩
theorem rule_07393a494025_20 (e : Evidence) (f : String → Fact) :
    ((review check_07393a494025_20 e).1 = .recorded ↔
      check_07393a494025_20.verbs ≠ [] ∧ e.scope check_07393a494025_20.context = .yes ∧
      e.sameSubject check_07393a494025_20.subject = .yes ∧
      ∀ v ∈ check_07393a494025_20.verbs, e.measure v check_07393a494025_20.subject = .yes) ∧
    review check_07393a494025_20 {e with outcome := f} = ((review check_07393a494025_20 e).1, f check_07393a494025_20.subject) :=
  ⟨recorded_iff check_07393a494025_20 e, outcome_independent check_07393a494025_20 e f⟩
example : tests check_07393a494025_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第二十二条（节选）　支持巴音布鲁克羊生产经营者实施品牌战略，建立产品品牌专卖店、体验店，拓展上下游产业链，拓宽交易渠道，建设实体和网络交易平台，开展活体交易和线上线下产品销售，开发国内外市场。
地方行动与政策成效分开记录
-/
def check_07393a494025_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "巴音布鲁克羊生产经营者实施品牌战略，建立产品品牌专卖店、体验店，拓展上下游产业链，拓宽交易渠道，建设实体和网络交易平台，开展活体交易和线上线下产品销售，开发国内外市场"⟩
theorem rule_07393a494025_22 (e : Evidence) (f : String → Fact) :
    ((review check_07393a494025_22 e).1 = .recorded ↔
      check_07393a494025_22.verbs ≠ [] ∧ e.scope check_07393a494025_22.context = .yes ∧
      e.sameSubject check_07393a494025_22.subject = .yes ∧
      ∀ v ∈ check_07393a494025_22.verbs, e.measure v check_07393a494025_22.subject = .yes) ∧
    review check_07393a494025_22 {e with outcome := f} = ((review check_07393a494025_22 e).1, f check_07393a494025_22.subject) :=
  ⟨recorded_iff check_07393a494025_22 e, outcome_independent check_07393a494025_22 e f⟩
example : tests check_07393a494025_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第二十七条（节选）　支持保险机构扩大巴音布鲁克羊商业保险覆盖面，引导巴音布鲁克羊生产经营者投保养殖商业保险，建立养殖业保险和病死羊无害化处理联动机制，提高养殖风险防控能力。
地方行动与政策成效分开记录
-/
def check_07393a494025_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "保险机构扩大巴音布鲁克羊商业保险覆盖面，引导巴音布鲁克羊生产经营者投保养殖商业保险，建立养殖业保险和病死羊无害化处理联动机制，提高养殖风险防控能力"⟩
theorem rule_07393a494025_27 (e : Evidence) (f : String → Fact) :
    ((review check_07393a494025_27 e).1 = .recorded ↔
      check_07393a494025_27.verbs ≠ [] ∧ e.scope check_07393a494025_27.context = .yes ∧
      e.sameSubject check_07393a494025_27.subject = .yes ∧
      ∀ v ∈ check_07393a494025_27.verbs, e.measure v check_07393a494025_27.subject = .yes) ∧
    review check_07393a494025_27 {e with outcome := f} = ((review check_07393a494025_27 e).1, f check_07393a494025_27.subject) :=
  ⟨recorded_iff check_07393a494025_27 e, outcome_independent check_07393a494025_27 e f⟩
example : tests check_07393a494025_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第三十四条（节选）　市人民政府鼓励和支持有关动物保护组织、爱犬协会组织或者公民个人等依法设立收容领养流浪犬只场所。
同一事项的两项地方行动记录
-/
def check_abde26052107_34 : Rule :=
  ⟨"市人民政府", ["鼓励", "支持"], "有关动物保护组织、爱犬协会组织或者公民个人等依法设立收容领养流浪犬只场所"⟩
theorem rule_abde26052107_34 (e : Evidence) (f : String → Fact) :
    ((review check_abde26052107_34 e).1 = .recorded ↔
      check_abde26052107_34.verbs ≠ [] ∧ e.scope check_abde26052107_34.context = .yes ∧
      e.sameSubject check_abde26052107_34.subject = .yes ∧
      ∀ v ∈ check_abde26052107_34.verbs, e.measure v check_abde26052107_34.subject = .yes) ∧
    review check_abde26052107_34 {e with outcome := f} = ((review check_abde26052107_34 e).1, f check_abde26052107_34.subject) :=
  ⟨recorded_iff check_abde26052107_34 e, outcome_independent check_abde26052107_34 e f⟩
example : tests check_abde26052107_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
