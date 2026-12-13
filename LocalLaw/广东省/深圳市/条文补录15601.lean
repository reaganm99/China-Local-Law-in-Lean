import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第三十六条（节选）　实行基层工会委员会岗位津贴制度。
地方行动与政策成效分开记录
-/
def check_9e380eab44db_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "基层工会委员会岗位津贴制度"⟩
theorem rule_9e380eab44db_36 (e : Evidence) (f : String → Fact) :
    ((review check_9e380eab44db_36 e).1 = .recorded ↔
      check_9e380eab44db_36.verbs ≠ [] ∧ e.scope check_9e380eab44db_36.context = .yes ∧
      e.sameSubject check_9e380eab44db_36.subject = .yes ∧
      ∀ v ∈ check_9e380eab44db_36.verbs, e.measure v check_9e380eab44db_36.subject = .yes) ∧
    review check_9e380eab44db_36 {e with outcome := f} = ((review check_9e380eab44db_36 e).1, f check_9e380eab44db_36.subject) :=
  ⟨recorded_iff check_9e380eab44db_36 e, outcome_independent check_9e380eab44db_36 e f⟩
example : tests check_9e380eab44db_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第十二条（节选）　实行建设工程质量监督管理制度。
地方行动与政策成效分开记录
-/
def check_0fff5969e256_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "建设工程质量监督管理制度"⟩
theorem rule_0fff5969e256_12 (e : Evidence) (f : String → Fact) :
    ((review check_0fff5969e256_12 e).1 = .recorded ↔
      check_0fff5969e256_12.verbs ≠ [] ∧ e.scope check_0fff5969e256_12.context = .yes ∧
      e.sameSubject check_0fff5969e256_12.subject = .yes ∧
      ∀ v ∈ check_0fff5969e256_12.verbs, e.measure v check_0fff5969e256_12.subject = .yes) ∧
    review check_0fff5969e256_12 {e with outcome := f} = ((review check_0fff5969e256_12 e).1, f check_0fff5969e256_12.subject) :=
  ⟨recorded_iff check_0fff5969e256_12 e, outcome_independent check_0fff5969e256_12 e f⟩
example : tests check_0fff5969e256_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第三十九条（节选）　支持生活垃圾处理单位研究、开发、更新资源化利用和无害化处理技术。
地方行动与政策成效分开记录
-/
def check_c9757f2a337c_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "生活垃圾处理单位研究、开发、更新资源化利用和无害化处理技术"⟩
theorem rule_c9757f2a337c_39 (e : Evidence) (f : String → Fact) :
    ((review check_c9757f2a337c_39 e).1 = .recorded ↔
      check_c9757f2a337c_39.verbs ≠ [] ∧ e.scope check_c9757f2a337c_39.context = .yes ∧
      e.sameSubject check_c9757f2a337c_39.subject = .yes ∧
      ∀ v ∈ check_c9757f2a337c_39.verbs, e.measure v check_c9757f2a337c_39.subject = .yes) ∧
    review check_c9757f2a337c_39 {e with outcome := f} = ((review check_c9757f2a337c_39 e).1, f check_c9757f2a337c_39.subject) :=
  ⟨recorded_iff check_c9757f2a337c_39 e, outcome_independent check_c9757f2a337c_39 e f⟩
example : tests check_c9757f2a337c_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第十六条（节选）　推行通用大宗包装用品尺寸标准化制度，提高回收复用和再生利用效率。
地方行动与政策成效分开记录
-/
def check_b8df6aa54308_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "通用大宗包装用品尺寸标准化制度，提高回收复用和再生利用效率"⟩
theorem rule_b8df6aa54308_16 (e : Evidence) (f : String → Fact) :
    ((review check_b8df6aa54308_16 e).1 = .recorded ↔
      check_b8df6aa54308_16.verbs ≠ [] ∧ e.scope check_b8df6aa54308_16.context = .yes ∧
      e.sameSubject check_b8df6aa54308_16.subject = .yes ∧
      ∀ v ∈ check_b8df6aa54308_16.verbs, e.measure v check_b8df6aa54308_16.subject = .yes) ∧
    review check_b8df6aa54308_16 {e with outcome := f} = ((review check_b8df6aa54308_16 e).1, f check_b8df6aa54308_16.subject) :=
  ⟨recorded_iff check_b8df6aa54308_16 e, outcome_independent check_b8df6aa54308_16 e f⟩
example : tests check_b8df6aa54308_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第二十九条（节选）　推行城市垃圾分类投放、堆放、收集制度，充分合理利用城市垃圾。
地方行动与政策成效分开记录
-/
def check_b8df6aa54308_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "城市垃圾分类投放、堆放、收集制度，充分合理利用城市垃圾"⟩
theorem rule_b8df6aa54308_29 (e : Evidence) (f : String → Fact) :
    ((review check_b8df6aa54308_29 e).1 = .recorded ↔
      check_b8df6aa54308_29.verbs ≠ [] ∧ e.scope check_b8df6aa54308_29.context = .yes ∧
      e.sameSubject check_b8df6aa54308_29.subject = .yes ∧
      ∀ v ∈ check_b8df6aa54308_29.verbs, e.measure v check_b8df6aa54308_29.subject = .yes) ∧
    review check_b8df6aa54308_29 {e with outcome := f} = ((review check_b8df6aa54308_29 e).1, f check_b8df6aa54308_29.subject) :=
  ⟨recorded_iff check_b8df6aa54308_29 e, outcome_independent check_b8df6aa54308_29 e f⟩
example : tests check_b8df6aa54308_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
