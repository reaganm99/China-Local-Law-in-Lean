import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第三十六条（节选）　支持和鼓励合法的民间犬只救助机构和爱犬人士依法从事犬只救助活动。
两项措施逐项核对
-/
def check_3ff74e0b5e16_36 : Rule :=
  ⟨"", ["支持", "鼓励"], "合法的民间犬只救助机构和爱犬人士依法从事犬只救助活动"⟩
theorem rule_3ff74e0b5e16_36 (e : Evidence) (f : String → Fact) :
    ((review check_3ff74e0b5e16_36 e).1 = .recorded ↔
      check_3ff74e0b5e16_36.verbs ≠ [] ∧ e.scope check_3ff74e0b5e16_36.context = .yes ∧
      e.sameSubject check_3ff74e0b5e16_36.subject = .yes ∧
      ∀ v ∈ check_3ff74e0b5e16_36.verbs, e.measure v check_3ff74e0b5e16_36.subject = .yes) ∧
    review check_3ff74e0b5e16_36 {e with outcome := f} = ((review check_3ff74e0b5e16_36 e).1, f check_3ff74e0b5e16_36.subject) :=
  ⟨recorded_iff check_3ff74e0b5e16_36 e, outcome_independent check_3ff74e0b5e16_36 e f⟩
example : tests check_3ff74e0b5e16_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第三十条（节选）　鼓励有条件的单位或者个人将专用停车场（库）或者停车泊位有偿错时开放共享。
工作措施与目标分列核对
-/
def check_2801b7164ddf_30 : Rule :=
  ⟨"", ["鼓励"], "有条件的单位或者个人将专用停车场（库）或者停车泊位有偿错时开放共享"⟩
theorem rule_2801b7164ddf_30 (e : Evidence) (f : String → Fact) :
    ((review check_2801b7164ddf_30 e).1 = .recorded ↔
      check_2801b7164ddf_30.verbs ≠ [] ∧ e.scope check_2801b7164ddf_30.context = .yes ∧
      e.sameSubject check_2801b7164ddf_30.subject = .yes ∧
      ∀ v ∈ check_2801b7164ddf_30.verbs, e.measure v check_2801b7164ddf_30.subject = .yes) ∧
    review check_2801b7164ddf_30 {e with outcome := f} = ((review check_2801b7164ddf_30 e).1, f check_2801b7164ddf_30.subject) :=
  ⟨recorded_iff check_2801b7164ddf_30 e, outcome_independent check_2801b7164ddf_30 e f⟩
example : tests check_2801b7164ddf_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第二十三条（节选）　鼓励、支持非物质文化遗产代表性项目传承人传承弘扬黄河文化，加强对花儿、临夏砖雕、河州木雕、保安腰刀锻制技艺、河州贤孝、古建筑修复技艺、生铁冶铸技艺、东乡擀毡技艺等黄河文化遗产的传承弘扬。
两项措施逐项核对
-/
def check_0ad06c494d1c_23 : Rule :=
  ⟨"", ["鼓励", "支持"], "非物质文化遗产代表性项目传承人传承弘扬黄河文化，加强对花儿、临夏砖雕、河州木雕、保安腰刀锻制技艺、河州贤孝、古建筑修复技艺、生铁冶铸技艺、东乡擀毡技艺等黄河文化遗产的传承弘扬"⟩
theorem rule_0ad06c494d1c_23 (e : Evidence) (f : String → Fact) :
    ((review check_0ad06c494d1c_23 e).1 = .recorded ↔
      check_0ad06c494d1c_23.verbs ≠ [] ∧ e.scope check_0ad06c494d1c_23.context = .yes ∧
      e.sameSubject check_0ad06c494d1c_23.subject = .yes ∧
      ∀ v ∈ check_0ad06c494d1c_23.verbs, e.measure v check_0ad06c494d1c_23.subject = .yes) ∧
    review check_0ad06c494d1c_23 {e with outcome := f} = ((review check_0ad06c494d1c_23 e).1, f check_0ad06c494d1c_23.subject) :=
  ⟨recorded_iff check_0ad06c494d1c_23 e, outcome_independent check_0ad06c494d1c_23 e f⟩
example : tests check_0ad06c494d1c_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第二十六条（节选）　鼓励、支持文化、餐饮、住宿、旅游等经营者参与黄河文化集中展示展演活动。
两项措施逐项核对
-/
def check_0ad06c494d1c_26 : Rule :=
  ⟨"", ["鼓励", "支持"], "文化、餐饮、住宿、旅游等经营者参与黄河文化集中展示展演活动"⟩
theorem rule_0ad06c494d1c_26 (e : Evidence) (f : String → Fact) :
    ((review check_0ad06c494d1c_26 e).1 = .recorded ↔
      check_0ad06c494d1c_26.verbs ≠ [] ∧ e.scope check_0ad06c494d1c_26.context = .yes ∧
      e.sameSubject check_0ad06c494d1c_26.subject = .yes ∧
      ∀ v ∈ check_0ad06c494d1c_26.verbs, e.measure v check_0ad06c494d1c_26.subject = .yes) ∧
    review check_0ad06c494d1c_26 {e with outcome := f} = ((review check_0ad06c494d1c_26 e).1, f check_0ad06c494d1c_26.subject) :=
  ⟨recorded_iff check_0ad06c494d1c_26 e, outcome_independent check_0ad06c494d1c_26 e f⟩
example : tests check_0ad06c494d1c_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
