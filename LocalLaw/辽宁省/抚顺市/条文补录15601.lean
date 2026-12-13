import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第三十一条（节选）　鼓励民营经济组织实施创新驱动发展战略。
地方行动与政策成效分开记录
-/
def check_80aaaaa7d9dc_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "民营经济组织实施创新驱动发展战略"⟩
theorem rule_80aaaaa7d9dc_31 (e : Evidence) (f : String → Fact) :
    ((review check_80aaaaa7d9dc_31 e).1 = .recorded ↔
      check_80aaaaa7d9dc_31.verbs ≠ [] ∧ e.scope check_80aaaaa7d9dc_31.context = .yes ∧
      e.sameSubject check_80aaaaa7d9dc_31.subject = .yes ∧
      ∀ v ∈ check_80aaaaa7d9dc_31.verbs, e.measure v check_80aaaaa7d9dc_31.subject = .yes) ∧
    review check_80aaaaa7d9dc_31 {e with outcome := f} = ((review check_80aaaaa7d9dc_31 e).1, f check_80aaaaa7d9dc_31.subject) :=
  ⟨recorded_iff check_80aaaaa7d9dc_31 e, outcome_independent check_80aaaaa7d9dc_31 e f⟩
example : tests check_80aaaaa7d9dc_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第二十二条（节选）　支持和鼓励资源利用率较低的医疗机构转型为提供养老、康复、护理、安宁疗护等服务的医养结合机构。
同一事项的两项地方行动记录
-/
def check_2adb98857260_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持", "鼓励"], "资源利用率较低的医疗机构转型为提供养老、康复、护理、安宁疗护等服务的医养结合机构"⟩
theorem rule_2adb98857260_22 (e : Evidence) (f : String → Fact) :
    ((review check_2adb98857260_22 e).1 = .recorded ↔
      check_2adb98857260_22.verbs ≠ [] ∧ e.scope check_2adb98857260_22.context = .yes ∧
      e.sameSubject check_2adb98857260_22.subject = .yes ∧
      ∀ v ∈ check_2adb98857260_22.verbs, e.measure v check_2adb98857260_22.subject = .yes) ∧
    review check_2adb98857260_22 {e with outcome := f} = ((review check_2adb98857260_22 e).1, f check_2adb98857260_22.subject) :=
  ⟨recorded_iff check_2adb98857260_22 e, outcome_independent check_2adb98857260_22 e f⟩
example : tests check_2adb98857260_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第十四条（节选）　弘扬尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结的家庭美德，培养和传承优良家风家训。
地方行动与政策成效分开记录
-/
def check_87b01219eacf_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结的家庭美德，培养和传承优良家风家训"⟩
theorem rule_87b01219eacf_14 (e : Evidence) (f : String → Fact) :
    ((review check_87b01219eacf_14 e).1 = .recorded ↔
      check_87b01219eacf_14.verbs ≠ [] ∧ e.scope check_87b01219eacf_14.context = .yes ∧
      e.sameSubject check_87b01219eacf_14.subject = .yes ∧
      ∀ v ∈ check_87b01219eacf_14.verbs, e.measure v check_87b01219eacf_14.subject = .yes) ∧
    review check_87b01219eacf_14 {e with outcome := f} = ((review check_87b01219eacf_14 e).1, f check_87b01219eacf_14.subject) :=
  ⟨recorded_iff check_87b01219eacf_14 e, outcome_independent check_87b01219eacf_14 e f⟩
example : tests check_87b01219eacf_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第二十三条（节选）　建立红色资源保护利用监督检查机制，对有关部门履行职责情况开展监督检查。
地方行动与政策成效分开记录
-/
def check_b828ce1a951d_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "红色资源保护利用监督检查机制，对有关部门履行职责情况开展监督检查"⟩
theorem rule_b828ce1a951d_23 (e : Evidence) (f : String → Fact) :
    ((review check_b828ce1a951d_23 e).1 = .recorded ↔
      check_b828ce1a951d_23.verbs ≠ [] ∧ e.scope check_b828ce1a951d_23.context = .yes ∧
      e.sameSubject check_b828ce1a951d_23.subject = .yes ∧
      ∀ v ∈ check_b828ce1a951d_23.verbs, e.measure v check_b828ce1a951d_23.subject = .yes) ∧
    review check_b828ce1a951d_23 {e with outcome := f} = ((review check_b828ce1a951d_23 e).1, f check_b828ce1a951d_23.subject) :=
  ⟨recorded_iff check_b828ce1a951d_23 e, outcome_independent check_b828ce1a951d_23 e f⟩
example : tests check_b828ce1a951d_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第七条（节选）　促进自主创新是全社会的共同责任，弘扬崇尚科学、尊重创造、鼓励创新、宽容失败的社会风尚。
地方行动与政策成效分开记录
-/
def check_a3d245287a44_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "自主创新是全社会的共同责任，弘扬崇尚科学、尊重创造、鼓励创新、宽容失败的社会风尚"⟩
theorem rule_a3d245287a44_7 (e : Evidence) (f : String → Fact) :
    ((review check_a3d245287a44_7 e).1 = .recorded ↔
      check_a3d245287a44_7.verbs ≠ [] ∧ e.scope check_a3d245287a44_7.context = .yes ∧
      e.sameSubject check_a3d245287a44_7.subject = .yes ∧
      ∀ v ∈ check_a3d245287a44_7.verbs, e.measure v check_a3d245287a44_7.subject = .yes) ∧
    review check_a3d245287a44_7 {e with outcome := f} = ((review check_a3d245287a44_7 e).1, f check_a3d245287a44_7.subject) :=
  ⟨recorded_iff check_a3d245287a44_7 e, outcome_independent check_a3d245287a44_7 e f⟩
example : tests check_a3d245287a44_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第十三条（节选）　支持引导企业与高等学校、科研机构开展多种形式的产学研合作。
地方行动与政策成效分开记录
-/
def check_a3d245287a44_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "引导企业与高等学校、科研机构开展多种形式的产学研合作"⟩
theorem rule_a3d245287a44_13 (e : Evidence) (f : String → Fact) :
    ((review check_a3d245287a44_13 e).1 = .recorded ↔
      check_a3d245287a44_13.verbs ≠ [] ∧ e.scope check_a3d245287a44_13.context = .yes ∧
      e.sameSubject check_a3d245287a44_13.subject = .yes ∧
      ∀ v ∈ check_a3d245287a44_13.verbs, e.measure v check_a3d245287a44_13.subject = .yes) ∧
    review check_a3d245287a44_13 {e with outcome := f} = ((review check_a3d245287a44_13 e).1, f check_a3d245287a44_13.subject) :=
  ⟨recorded_iff check_a3d245287a44_13 e, outcome_independent check_a3d245287a44_13 e f⟩
example : tests check_a3d245287a44_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
