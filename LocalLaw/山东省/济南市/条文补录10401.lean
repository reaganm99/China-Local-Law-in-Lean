import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第十九条（节选）　鼓励建设停车楼、机械式立体停车场。
工作措施与目标分列核对
-/
def check_097c51d32d21_19 : Rule :=
  ⟨"", ["鼓励"], "建设停车楼、机械式立体停车场"⟩
theorem rule_097c51d32d21_19 (e : Evidence) (f : String → Fact) :
    ((review check_097c51d32d21_19 e).1 = .recorded ↔
      check_097c51d32d21_19.verbs ≠ [] ∧ e.scope check_097c51d32d21_19.context = .yes ∧
      e.sameSubject check_097c51d32d21_19.subject = .yes ∧
      ∀ v ∈ check_097c51d32d21_19.verbs, e.measure v check_097c51d32d21_19.subject = .yes) ∧
    review check_097c51d32d21_19 {e with outcome := f} = ((review check_097c51d32d21_19 e).1, f check_097c51d32d21_19.subject) :=
  ⟨recorded_iff check_097c51d32d21_19 e, outcome_independent check_097c51d32d21_19 e f⟩
example : tests check_097c51d32d21_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文节选
第五条（节选）　鼓励创建无吸烟单位。
工作措施与目标分列核对
-/
def check_b2e6a5198328_5 : Rule :=
  ⟨"", ["鼓励"], "创建无吸烟单位"⟩
theorem rule_b2e6a5198328_5 (e : Evidence) (f : String → Fact) :
    ((review check_b2e6a5198328_5 e).1 = .recorded ↔
      check_b2e6a5198328_5.verbs ≠ [] ∧ e.scope check_b2e6a5198328_5.context = .yes ∧
      e.sameSubject check_b2e6a5198328_5.subject = .yes ∧
      ∀ v ∈ check_b2e6a5198328_5.verbs, e.measure v check_b2e6a5198328_5.subject = .yes) ∧
    review check_b2e6a5198328_5 {e with outcome := f} = ((review check_b2e6a5198328_5 e).1, f check_b2e6a5198328_5.subject) :=
  ⟨recorded_iff check_b2e6a5198328_5 e, outcome_independent check_b2e6a5198328_5 e f⟩
example : tests check_b2e6a5198328_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第十条（节选）　市人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_c6e29f0666d5_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_c6e29f0666d5_10 (e : Evidence) (f : String → Fact) :
    ((review check_c6e29f0666d5_10 e).1 = .recorded ↔
      check_c6e29f0666d5_10.verbs ≠ [] ∧ e.scope check_c6e29f0666d5_10.context = .yes ∧
      e.sameSubject check_c6e29f0666d5_10.subject = .yes ∧
      ∀ v ∈ check_c6e29f0666d5_10.verbs, e.measure v check_c6e29f0666d5_10.subject = .yes) ∧
    review check_c6e29f0666d5_10 {e with outcome := f} = ((review check_c6e29f0666d5_10 e).1, f check_c6e29f0666d5_10.subject) :=
  ⟨recorded_iff check_c6e29f0666d5_10 e, outcome_independent check_c6e29f0666d5_10 e f⟩
example : tests check_c6e29f0666d5_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第五条（节选）　市、县（市、区）档案管理部门应当依法加强对本辖区城建档案管理工作的监督和指导。
工作措施与目标分列核对
-/
def check_5c7b1c73ca37_5 : Rule :=
  ⟨"市、县（市、区）档案管理部门应当依法", ["加强"], "对本辖区城建档案管理工作的监督和指导"⟩
theorem rule_5c7b1c73ca37_5 (e : Evidence) (f : String → Fact) :
    ((review check_5c7b1c73ca37_5 e).1 = .recorded ↔
      check_5c7b1c73ca37_5.verbs ≠ [] ∧ e.scope check_5c7b1c73ca37_5.context = .yes ∧
      e.sameSubject check_5c7b1c73ca37_5.subject = .yes ∧
      ∀ v ∈ check_5c7b1c73ca37_5.verbs, e.measure v check_5c7b1c73ca37_5.subject = .yes) ∧
    review check_5c7b1c73ca37_5 {e with outcome := f} = ((review check_5c7b1c73ca37_5 e).1, f check_5c7b1c73ca37_5.subject) :=
  ⟨recorded_iff check_5c7b1c73ca37_5 e, outcome_independent check_5c7b1c73ca37_5 e f⟩
example : tests check_5c7b1c73ca37_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第二十三条（节选）　各级总工会、产业（行业）工会建立困难职工帮扶中心（站点）和法律服务中心（站点），为职工提供困难救助和法律服务。
工作措施与目标分列核对
-/
def check_8565113714bb_23 : Rule :=
  ⟨"各级总工会、产业（行业）工会", ["建立"], "困难职工帮扶中心（站点）和法律服务中心（站点），为职工提供困难救助和法律服务"⟩
theorem rule_8565113714bb_23 (e : Evidence) (f : String → Fact) :
    ((review check_8565113714bb_23 e).1 = .recorded ↔
      check_8565113714bb_23.verbs ≠ [] ∧ e.scope check_8565113714bb_23.context = .yes ∧
      e.sameSubject check_8565113714bb_23.subject = .yes ∧
      ∀ v ∈ check_8565113714bb_23.verbs, e.measure v check_8565113714bb_23.subject = .yes) ∧
    review check_8565113714bb_23 {e with outcome := f} = ((review check_8565113714bb_23 e).1, f check_8565113714bb_23.subject) :=
  ⟨recorded_iff check_8565113714bb_23 e, outcome_independent check_8565113714bb_23 e f⟩
example : tests check_8565113714bb_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第六条（节选）　电力企业依法实行自主经营、自负盈亏，并接受电力行政主管部门和相关部门的监督管理。
工作措施与目标分列核对
-/
def check_65a54c721f6f_6 : Rule :=
  ⟨"电力企业依法", ["实行"], "自主经营、自负盈亏，并接受电力行政主管部门和相关部门的监督管理"⟩
theorem rule_65a54c721f6f_6 (e : Evidence) (f : String → Fact) :
    ((review check_65a54c721f6f_6 e).1 = .recorded ↔
      check_65a54c721f6f_6.verbs ≠ [] ∧ e.scope check_65a54c721f6f_6.context = .yes ∧
      e.sameSubject check_65a54c721f6f_6.subject = .yes ∧
      ∀ v ∈ check_65a54c721f6f_6.verbs, e.measure v check_65a54c721f6f_6.subject = .yes) ∧
    review check_65a54c721f6f_6 {e with outcome := f} = ((review check_65a54c721f6f_6 e).1, f check_65a54c721f6f_6.subject) :=
  ⟨recorded_iff check_65a54c721f6f_6 e, outcome_independent check_65a54c721f6f_6 e f⟩
example : tests check_65a54c721f6f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第十五条（节选）　鼓励科研开发机构转制为科技企业或者科技企业集团，成为行业或企业的技术开发中心。
工作措施与目标分列核对
-/
def check_a73b39daba73_15 : Rule :=
  ⟨"", ["鼓励"], "科研开发机构转制为科技企业或者科技企业集团，成为行业或企业的技术开发中心"⟩
theorem rule_a73b39daba73_15 (e : Evidence) (f : String → Fact) :
    ((review check_a73b39daba73_15 e).1 = .recorded ↔
      check_a73b39daba73_15.verbs ≠ [] ∧ e.scope check_a73b39daba73_15.context = .yes ∧
      e.sameSubject check_a73b39daba73_15.subject = .yes ∧
      ∀ v ∈ check_a73b39daba73_15.verbs, e.measure v check_a73b39daba73_15.subject = .yes) ∧
    review check_a73b39daba73_15 {e with outcome := f} = ((review check_a73b39daba73_15 e).1, f check_a73b39daba73_15.subject) :=
  ⟨recorded_iff check_a73b39daba73_15 e, outcome_independent check_a73b39daba73_15 e f⟩
example : tests check_a73b39daba73_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第九条（节选）　鼓励钢结构及其部品配套企业创建建筑产业现代化示范基地，支持房地产开发企业、大型建筑施工企业创建钢结构住宅产业化基地。
工作措施与目标分列核对
-/
def check_f3f9f3acdb3d_9 : Rule :=
  ⟨"", ["鼓励"], "钢结构及其部品配套企业创建建筑产业现代化示范基地，支持房地产开发企业、大型建筑施工企业创建钢结构住宅产业化基地"⟩
theorem rule_f3f9f3acdb3d_9 (e : Evidence) (f : String → Fact) :
    ((review check_f3f9f3acdb3d_9 e).1 = .recorded ↔
      check_f3f9f3acdb3d_9.verbs ≠ [] ∧ e.scope check_f3f9f3acdb3d_9.context = .yes ∧
      e.sameSubject check_f3f9f3acdb3d_9.subject = .yes ∧
      ∀ v ∈ check_f3f9f3acdb3d_9.verbs, e.measure v check_f3f9f3acdb3d_9.subject = .yes) ∧
    review check_f3f9f3acdb3d_9 {e with outcome := f} = ((review check_f3f9f3acdb3d_9 e).1, f check_f3f9f3acdb3d_9.subject) :=
  ⟨recorded_iff check_f3f9f3acdb3d_9 e, outcome_independent check_f3f9f3acdb3d_9 e f⟩
example : tests check_f3f9f3acdb3d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
