import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第三条（节选）　代表建议、批评和意见办理工作坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，坚持全过程人民民主，坚持民有所呼、我有所应，坚持内容高质量、办理高质量，推动解决人民群众最关心最直接最现实的利益问题。
专门事项的工作原则与地方行动
-/
def check_79caa0aa885c_3 : Rule :=
  ⟨"代表建议、批评和意见办理工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，坚持全过程人民民主，坚持民有所呼、我有所应，坚持内容高质量、办理高质量，推动解决人民群众最关心最直接最现实的利益问题"⟩
theorem rule_79caa0aa885c_3 (e : Evidence) (f : String → Fact) :
    ((review check_79caa0aa885c_3 e).1 = .recorded ↔
      check_79caa0aa885c_3.verbs ≠ [] ∧ e.scope check_79caa0aa885c_3.context = .yes ∧
      e.sameSubject check_79caa0aa885c_3.subject = .yes ∧
      ∀ v ∈ check_79caa0aa885c_3.verbs, e.measure v check_79caa0aa885c_3.subject = .yes) ∧
    review check_79caa0aa885c_3 {e with outcome := f} = ((review check_79caa0aa885c_3 e).1, f check_79caa0aa885c_3.subject) :=
  ⟨recorded_iff check_79caa0aa885c_3 e, outcome_independent check_79caa0aa885c_3 e f⟩
example : tests check_79caa0aa885c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第四十二条（节选）　选举实行无记名投票。
专门事项的工作原则与地方行动
-/
def check_9ec180083ac7_42 : Rule :=
  ⟨"选举", ["实行"], "无记名投票"⟩
theorem rule_9ec180083ac7_42 (e : Evidence) (f : String → Fact) :
    ((review check_9ec180083ac7_42 e).1 = .recorded ↔
      check_9ec180083ac7_42.verbs ≠ [] ∧ e.scope check_9ec180083ac7_42.context = .yes ∧
      e.sameSubject check_9ec180083ac7_42.subject = .yes ∧
      ∀ v ∈ check_9ec180083ac7_42.verbs, e.measure v check_9ec180083ac7_42.subject = .yes) ∧
    review check_9ec180083ac7_42 {e with outcome := f} = ((review check_9ec180083ac7_42 e).1, f check_9ec180083ac7_42.subject) :=
  ⟨recorded_iff check_9ec180083ac7_42 e, outcome_independent check_9ec180083ac7_42 e f⟩
example : tests check_9ec180083ac7_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第四条（节选）　县（市、区）人民政府确定的部门协助省无线电管理机构及其派出机构（以下统称无线电管理机构）做好本行政区域内无线电管理的相关工作。
专门事项的工作原则与地方行动
-/
def check_733d5bc98035_4 : Rule :=
  ⟨"县（市、区）人民政府确定的部门", ["协助"], "省无线电管理机构及其派出机构（以下统称无线电管理机构）做好本行政区域内无线电管理的相关工作"⟩
theorem rule_733d5bc98035_4 (e : Evidence) (f : String → Fact) :
    ((review check_733d5bc98035_4 e).1 = .recorded ↔
      check_733d5bc98035_4.verbs ≠ [] ∧ e.scope check_733d5bc98035_4.context = .yes ∧
      e.sameSubject check_733d5bc98035_4.subject = .yes ∧
      ∀ v ∈ check_733d5bc98035_4.verbs, e.measure v check_733d5bc98035_4.subject = .yes) ∧
    review check_733d5bc98035_4 {e with outcome := f} = ((review check_733d5bc98035_4 e).1, f check_733d5bc98035_4.subject) :=
  ⟨recorded_iff check_733d5bc98035_4 e, outcome_independent check_733d5bc98035_4 e f⟩
example : tests check_733d5bc98035_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第三条（节选）　森林消防工作贯彻以人为本、预防为主、积极扑救、有效消灾的方针。
专门事项的工作原则与地方行动
-/
def check_d5c92af4539d_3 : Rule :=
  ⟨"森林消防工作", ["贯彻"], "以人为本、预防为主、积极扑救、有效消灾的方针"⟩
theorem rule_d5c92af4539d_3 (e : Evidence) (f : String → Fact) :
    ((review check_d5c92af4539d_3 e).1 = .recorded ↔
      check_d5c92af4539d_3.verbs ≠ [] ∧ e.scope check_d5c92af4539d_3.context = .yes ∧
      e.sameSubject check_d5c92af4539d_3.subject = .yes ∧
      ∀ v ∈ check_d5c92af4539d_3.verbs, e.measure v check_d5c92af4539d_3.subject = .yes) ∧
    review check_d5c92af4539d_3 {e with outcome := f} = ((review check_d5c92af4539d_3 e).1, f check_d5c92af4539d_3.subject) :=
  ⟨recorded_iff check_d5c92af4539d_3 e, outcome_independent check_d5c92af4539d_3 e f⟩
example : tests check_d5c92af4539d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第十七条（节选）　管理规约自业主大会会议审议通过之日起生效，对全体业主、非业主使用人均具有约束力。
专门事项的工作原则与地方行动
-/
def check_5c9164b4ade8_17 : Rule :=
  ⟨"管理规约自业主大会会议", ["审议"], "通过之日起生效，对全体业主、非业主使用人均具有约束力"⟩
theorem rule_5c9164b4ade8_17 (e : Evidence) (f : String → Fact) :
    ((review check_5c9164b4ade8_17 e).1 = .recorded ↔
      check_5c9164b4ade8_17.verbs ≠ [] ∧ e.scope check_5c9164b4ade8_17.context = .yes ∧
      e.sameSubject check_5c9164b4ade8_17.subject = .yes ∧
      ∀ v ∈ check_5c9164b4ade8_17.verbs, e.measure v check_5c9164b4ade8_17.subject = .yes) ∧
    review check_5c9164b4ade8_17 {e with outcome := f} = ((review check_5c9164b4ade8_17 e).1, f check_5c9164b4ade8_17.subject) :=
  ⟨recorded_iff check_5c9164b4ade8_17 e, outcome_independent check_5c9164b4ade8_17 e f⟩
example : tests check_5c9164b4ade8_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省统计工作监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1
原文节选
第五条（节选）　县级以上人民政府统计机构统一监督管理本行政区域内的统计工作。
专门事项的工作原则与地方行动
-/
def check_c35b945643f9_5 : Rule :=
  ⟨"县级以上人民政府统计机构统一", ["监督"], "管理本行政区域内的统计工作"⟩
theorem rule_c35b945643f9_5 (e : Evidence) (f : String → Fact) :
    ((review check_c35b945643f9_5 e).1 = .recorded ↔
      check_c35b945643f9_5.verbs ≠ [] ∧ e.scope check_c35b945643f9_5.context = .yes ∧
      e.sameSubject check_c35b945643f9_5.subject = .yes ∧
      ∀ v ∈ check_c35b945643f9_5.verbs, e.measure v check_c35b945643f9_5.subject = .yes) ∧
    review check_c35b945643f9_5 {e with outcome := f} = ((review check_c35b945643f9_5 e).1, f check_c35b945643f9_5.subject) :=
  ⟨recorded_iff check_c35b945643f9_5 e, outcome_independent check_c35b945643f9_5 e f⟩
example : tests check_c35b945643f9_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
