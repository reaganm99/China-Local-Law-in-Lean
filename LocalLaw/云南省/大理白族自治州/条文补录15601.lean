import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第二十六条（节选）　鼓励和支持科研院所、高等学校、中等职业学校与民宿经营者合作，开展民宿经营者和从业人员培训，提升经营管理能力和服务水平，培养民宿管家等应用型专业人才，研发特色旅游产品。
同一事项的两项地方行动记录
-/
def check_49f3d306932f_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "科研院所、高等学校、中等职业学校与民宿经营者合作，开展民宿经营者和从业人员培训，提升经营管理能力和服务水平，培养民宿管家等应用型专业人才，研发特色旅游产品"⟩
theorem rule_49f3d306932f_26 (e : Evidence) (f : String → Fact) :
    ((review check_49f3d306932f_26 e).1 = .recorded ↔
      check_49f3d306932f_26.verbs ≠ [] ∧ e.scope check_49f3d306932f_26.context = .yes ∧
      e.sameSubject check_49f3d306932f_26.subject = .yes ∧
      ∀ v ∈ check_49f3d306932f_26.verbs, e.measure v check_49f3d306932f_26.subject = .yes) ∧
    review check_49f3d306932f_26 {e with outcome := f} = ((review check_49f3d306932f_26 e).1, f check_49f3d306932f_26.subject) :=
  ⟨recorded_iff check_49f3d306932f_26 e, outcome_independent check_49f3d306932f_26 e f⟩
example : tests check_49f3d306932f_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第三十一条（节选）　鼓励和支持民宿经营者投保公众责任险、火灾事故险、人身意外伤害险、食品安全责任险、财产险等商业保险，防范经营风险。
同一事项的两项地方行动记录
-/
def check_49f3d306932f_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "民宿经营者投保公众责任险、火灾事故险、人身意外伤害险、食品安全责任险、财产险等商业保险，防范经营风险"⟩
theorem rule_49f3d306932f_31 (e : Evidence) (f : String → Fact) :
    ((review check_49f3d306932f_31 e).1 = .recorded ↔
      check_49f3d306932f_31.verbs ≠ [] ∧ e.scope check_49f3d306932f_31.context = .yes ∧
      e.sameSubject check_49f3d306932f_31.subject = .yes ∧
      ∀ v ∈ check_49f3d306932f_31.verbs, e.measure v check_49f3d306932f_31.subject = .yes) ∧
    review check_49f3d306932f_31 {e with outcome := f} = ((review check_49f3d306932f_31 e).1, f check_49f3d306932f_31.subject) :=
  ⟨recorded_iff check_49f3d306932f_31 e, outcome_independent check_49f3d306932f_31 e f⟩
example : tests check_49f3d306932f_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第七条（节选）　自治州、县（市）人民政府鼓励、支持单位和个人通过设立非物质文化遗产保护基金，捐赠非物质文化遗产相关资料、实物、资金以及开展志愿服务等方式，参与非物质文化遗产保护工作，并对做出显著成绩的单位和个人给予表彰。
同一事项的两项地方行动记录
-/
def check_c2540e3171f2_7 : Rule :=
  ⟨"自治州、县（市）人民政府", ["鼓励", "支持"], "单位和个人通过设立非物质文化遗产保护基金，捐赠非物质文化遗产相关资料、实物、资金以及开展志愿服务等方式，参与非物质文化遗产保护工作，并对做出显著成绩的单位和个人给予表彰"⟩
theorem rule_c2540e3171f2_7 (e : Evidence) (f : String → Fact) :
    ((review check_c2540e3171f2_7 e).1 = .recorded ↔
      check_c2540e3171f2_7.verbs ≠ [] ∧ e.scope check_c2540e3171f2_7.context = .yes ∧
      e.sameSubject check_c2540e3171f2_7.subject = .yes ∧
      ∀ v ∈ check_c2540e3171f2_7.verbs, e.measure v check_c2540e3171f2_7.subject = .yes) ∧
    review check_c2540e3171f2_7 {e with outcome := f} = ((review check_c2540e3171f2_7 e).1, f check_c2540e3171f2_7.subject) :=
  ⟨recorded_iff check_c2540e3171f2_7 e, outcome_independent check_c2540e3171f2_7 e f⟩
example : tests check_c2540e3171f2_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
