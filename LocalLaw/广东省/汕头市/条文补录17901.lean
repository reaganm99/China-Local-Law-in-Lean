import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第十五条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_bc010170df86_15 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_bc010170df86_15 (e : Evidence) (f : String → Fact) :
    ((review check_bc010170df86_15 e).1 = .recorded ↔
      check_bc010170df86_15.verbs ≠ [] ∧ e.scope check_bc010170df86_15.context = .yes ∧
      e.sameSubject check_bc010170df86_15.subject = .yes ∧
      ∀ v ∈ check_bc010170df86_15.verbs, e.measure v check_bc010170df86_15.subject = .yes) ∧
    review check_bc010170df86_15 {e with outcome := f} = ((review check_bc010170df86_15 e).1, f check_bc010170df86_15.subject) :=
  ⟨recorded_iff check_bc010170df86_15 e, outcome_independent check_bc010170df86_15 e f⟩
example : tests check_bc010170df86_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第三条（节选）　市政设施管理实行统一规划、配套建设、协调发展，统一领导与分级管理相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_cd6c3d1270a5_3 : Rule :=
  ⟨"市政设施管理", ["实行"], "统一规划、配套建设、协调发展，统一领导与分级管理相结合的原则"⟩
theorem rule_cd6c3d1270a5_3 (e : Evidence) (f : String → Fact) :
    ((review check_cd6c3d1270a5_3 e).1 = .recorded ↔
      check_cd6c3d1270a5_3.verbs ≠ [] ∧ e.scope check_cd6c3d1270a5_3.context = .yes ∧
      e.sameSubject check_cd6c3d1270a5_3.subject = .yes ∧
      ∀ v ∈ check_cd6c3d1270a5_3.verbs, e.measure v check_cd6c3d1270a5_3.subject = .yes) ∧
    review check_cd6c3d1270a5_3 {e with outcome := f} = ((review check_cd6c3d1270a5_3 e).1, f check_cd6c3d1270a5_3.subject) :=
  ⟨recorded_iff check_cd6c3d1270a5_3 e, outcome_independent check_cd6c3d1270a5_3 e f⟩
example : tests check_cd6c3d1270a5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第二十二条（节选）　开发汕头港内湾等公共旅游资源从事旅游经营活动，依法实行特许经营。
制度和政策行动的记录与成效分核
-/
def check_80080adb45c9_22 : Rule :=
  ⟨"开发汕头港内湾等公共旅游资源从事旅游经营活动，依法", ["实行"], "特许经营"⟩
theorem rule_80080adb45c9_22 (e : Evidence) (f : String → Fact) :
    ((review check_80080adb45c9_22 e).1 = .recorded ↔
      check_80080adb45c9_22.verbs ≠ [] ∧ e.scope check_80080adb45c9_22.context = .yes ∧
      e.sameSubject check_80080adb45c9_22.subject = .yes ∧
      ∀ v ∈ check_80080adb45c9_22.verbs, e.measure v check_80080adb45c9_22.subject = .yes) ∧
    review check_80080adb45c9_22 {e with outcome := f} = ((review check_80080adb45c9_22 e).1, f check_80080adb45c9_22.subject) :=
  ⟨recorded_iff check_80080adb45c9_22 e, outcome_independent check_80080adb45c9_22 e f⟩
example : tests check_80080adb45c9_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第三条（节选）　河长制工作坚持生态优先、绿色发展，河长领导、部门联动，强化监督、严格考核的原则。
制度和政策行动的记录与成效分核
-/
def check_41ed45dc8920_3 : Rule :=
  ⟨"河长制工作", ["坚持"], "生态优先、绿色发展，河长领导、部门联动，强化监督、严格考核的原则"⟩
theorem rule_41ed45dc8920_3 (e : Evidence) (f : String → Fact) :
    ((review check_41ed45dc8920_3 e).1 = .recorded ↔
      check_41ed45dc8920_3.verbs ≠ [] ∧ e.scope check_41ed45dc8920_3.context = .yes ∧
      e.sameSubject check_41ed45dc8920_3.subject = .yes ∧
      ∀ v ∈ check_41ed45dc8920_3.verbs, e.measure v check_41ed45dc8920_3.subject = .yes) ∧
    review check_41ed45dc8920_3 {e with outcome := f} = ((review check_41ed45dc8920_3 e).1, f check_41ed45dc8920_3.subject) :=
  ⟨recorded_iff check_41ed45dc8920_3 e, outcome_independent check_41ed45dc8920_3 e f⟩
example : tests check_41ed45dc8920_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第四条（节选）　行政执法监督遵循有错必纠、违法必究，保障法律、法规和规章正确实施的原则。
制度和政策行动的记录与成效分核
-/
def check_b08768e9fe3f_4 : Rule :=
  ⟨"行政执法监督", ["遵循"], "有错必纠、违法必究，保障法律、法规和规章正确实施的原则"⟩
theorem rule_b08768e9fe3f_4 (e : Evidence) (f : String → Fact) :
    ((review check_b08768e9fe3f_4 e).1 = .recorded ↔
      check_b08768e9fe3f_4.verbs ≠ [] ∧ e.scope check_b08768e9fe3f_4.context = .yes ∧
      e.sameSubject check_b08768e9fe3f_4.subject = .yes ∧
      ∀ v ∈ check_b08768e9fe3f_4.verbs, e.measure v check_b08768e9fe3f_4.subject = .yes) ∧
    review check_b08768e9fe3f_4 {e with outcome := f} = ((review check_b08768e9fe3f_4 e).1, f check_b08768e9fe3f_4.subject) :=
  ⟨recorded_iff check_b08768e9fe3f_4 e, outcome_independent check_b08768e9fe3f_4 e f⟩
example : tests check_b08768e9fe3f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
