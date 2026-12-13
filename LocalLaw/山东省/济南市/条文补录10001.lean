import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第五条（节选）　公民举行集会、游行、示威，必须依法向主管机关提出申请，经许可后举行。
义务限定核对·依据或标准
-/
def check_e679374f2202_5 : Rule :=
  ⟨"公民举行集会、游行、示威，必须", .basis, "依法向主管机关提出申请，经许可后举行"⟩
theorem rule_e679374f2202_5 (e : Evidence) :
    (review check_e679374f2202_5 e = .matched ↔
      e.scope check_e679374f2202_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_e679374f2202_5.conduct = .yes ∧ e.qualification check_e679374f2202_5.aspect check_e679374f2202_5.conduct = .yes) ∧
    (review check_e679374f2202_5 e = .wrongQualification ↔
      e.scope check_e679374f2202_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_e679374f2202_5.conduct = .yes ∧ e.qualification check_e679374f2202_5.aspect check_e679374f2202_5.conduct = .no) :=
  outcomes check_e679374f2202_5 e
example : tests check_e679374f2202_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第六条（节选）　涉及城乡规划的制定、修改等重大事项决策时,其审议意见应当作为政府的决策依据。
义务限定核对·用途限定
-/
def check_e171b07aa5df_6 : Rule :=
  ⟨"涉及城乡规划的制定、修改等重大事项决策时,其审议意见应当", .purpose, "作为政府的决策依据"⟩
theorem rule_e171b07aa5df_6 (e : Evidence) :
    (review check_e171b07aa5df_6 e = .matched ↔
      e.scope check_e171b07aa5df_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_e171b07aa5df_6.conduct = .yes ∧ e.qualification check_e171b07aa5df_6.aspect check_e171b07aa5df_6.conduct = .yes) ∧
    (review check_e171b07aa5df_6 e = .wrongQualification ↔
      e.scope check_e171b07aa5df_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_e171b07aa5df_6.conduct = .yes ∧ e.qualification check_e171b07aa5df_6.aspect check_e171b07aa5df_6.conduct = .no) :=
  outcomes check_e171b07aa5df_6 e
example : tests check_e171b07aa5df_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第三十条（节选）　建筑垃圾消纳场应当在出入口处设置车辆清洗专用场地，配备车辆清洗保洁设施，采取围挡、覆盖、喷淋、道路硬化或者其他防尘降尘措施，并实施分区作业。
义务限定核对·时间地点或场合
-/
def check_c779bbecc27a_30 : Rule :=
  ⟨"建筑垃圾消纳场应当", .occasion, "在出入口处设置车辆清洗专用场地，配备车辆清洗保洁设施，采取围挡、覆盖、喷淋、道路硬化或者其他防尘降尘措施，并实施分区作业"⟩
theorem rule_c779bbecc27a_30 (e : Evidence) :
    (review check_c779bbecc27a_30 e = .matched ↔
      e.scope check_c779bbecc27a_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_c779bbecc27a_30.conduct = .yes ∧ e.qualification check_c779bbecc27a_30.aspect check_c779bbecc27a_30.conduct = .yes) ∧
    (review check_c779bbecc27a_30 e = .wrongQualification ↔
      e.scope check_c779bbecc27a_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_c779bbecc27a_30.conduct = .yes ∧ e.qualification check_c779bbecc27a_30.aspect check_c779bbecc27a_30.conduct = .no) :=
  outcomes check_c779bbecc27a_30 e
example : tests check_c779bbecc27a_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第七十七条（节选）　高新区管委会应当按照市人民政府关于市政设施管理事项的授权，行使有关职责。
义务限定核对·依据或标准
-/
def check_1d68ba7b3e30_77 : Rule :=
  ⟨"高新区管委会应当", .basis, "按照市人民政府关于市政设施管理事项的授权，行使有关职责"⟩
theorem rule_1d68ba7b3e30_77 (e : Evidence) :
    (review check_1d68ba7b3e30_77 e = .matched ↔
      e.scope check_1d68ba7b3e30_77.context = .yes ∧ e.linked = .yes ∧
      e.action check_1d68ba7b3e30_77.conduct = .yes ∧ e.qualification check_1d68ba7b3e30_77.aspect check_1d68ba7b3e30_77.conduct = .yes) ∧
    (review check_1d68ba7b3e30_77 e = .wrongQualification ↔
      e.scope check_1d68ba7b3e30_77.context = .yes ∧ e.linked = .yes ∧
      e.action check_1d68ba7b3e30_77.conduct = .yes ∧ e.qualification check_1d68ba7b3e30_77.aspect check_1d68ba7b3e30_77.conduct = .no) :=
  outcomes check_1d68ba7b3e30_77 e
example : tests check_1d68ba7b3e30_77 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第十四条（节选）　年度绩效目标进展情况应当由绩效管理工作机构向社会公开并接受监督。
义务限定核对·实施方
-/
def check_183554a0a20c_14 : Rule :=
  ⟨"年度绩效目标进展情况应当", .executor, "由绩效管理工作机构向社会公开并接受监督"⟩
theorem rule_183554a0a20c_14 (e : Evidence) :
    (review check_183554a0a20c_14 e = .matched ↔
      e.scope check_183554a0a20c_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_183554a0a20c_14.conduct = .yes ∧ e.qualification check_183554a0a20c_14.aspect check_183554a0a20c_14.conduct = .yes) ∧
    (review check_183554a0a20c_14 e = .wrongQualification ↔
      e.scope check_183554a0a20c_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_183554a0a20c_14.conduct = .yes ∧ e.qualification check_183554a0a20c_14.aspect check_183554a0a20c_14.conduct = .no) :=
  outcomes check_183554a0a20c_14 e
example : tests check_183554a0a20c_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第二十五条（节选）　园林绿化应当坚持适地适树，优先选用耐旱型树木、花草，推广采用喷灌、滴灌等节水型灌溉方式。
义务限定核对·原则要求
-/
def check_284707f7a9b2_25 : Rule :=
  ⟨"园林绿化应当", .principle, "坚持适地适树，优先选用耐旱型树木、花草，推广采用喷灌、滴灌等节水型灌溉方式"⟩
theorem rule_284707f7a9b2_25 (e : Evidence) :
    (review check_284707f7a9b2_25 e = .matched ↔
      e.scope check_284707f7a9b2_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_284707f7a9b2_25.conduct = .yes ∧ e.qualification check_284707f7a9b2_25.aspect check_284707f7a9b2_25.conduct = .yes) ∧
    (review check_284707f7a9b2_25 e = .wrongQualification ↔
      e.scope check_284707f7a9b2_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_284707f7a9b2_25.conduct = .yes ∧ e.qualification check_284707f7a9b2_25.aspect check_284707f7a9b2_25.conduct = .no) :=
  outcomes check_284707f7a9b2_25 e
example : tests check_284707f7a9b2_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第五条（节选）　钢结构建筑应用应当坚持政府引导、市场主导，强化质量、注重标准，龙头带动、集群发展的原则。
义务限定核对·原则要求
-/
def check_f3f9f3acdb3d_5 : Rule :=
  ⟨"钢结构建筑应用应当", .principle, "坚持政府引导、市场主导，强化质量、注重标准，龙头带动、集群发展的原则"⟩
theorem rule_f3f9f3acdb3d_5 (e : Evidence) :
    (review check_f3f9f3acdb3d_5 e = .matched ↔
      e.scope check_f3f9f3acdb3d_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_f3f9f3acdb3d_5.conduct = .yes ∧ e.qualification check_f3f9f3acdb3d_5.aspect check_f3f9f3acdb3d_5.conduct = .yes) ∧
    (review check_f3f9f3acdb3d_5 e = .wrongQualification ↔
      e.scope check_f3f9f3acdb3d_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_f3f9f3acdb3d_5.conduct = .yes ∧ e.qualification check_f3f9f3acdb3d_5.aspect check_f3f9f3acdb3d_5.conduct = .no) :=
  outcomes check_f3f9f3acdb3d_5 e
example : tests check_f3f9f3acdb3d_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
