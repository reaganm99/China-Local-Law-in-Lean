import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文节选
第九条（节选）　市、县（市、区）教育、市场监管、公安、财政、卫生健康等行政部门联合开展监督活动，定期检查膳食经费管理、供餐运营管理、进货查验制度落实、加工制作过程控制、营养配餐等内容，共同做好监督管理工作。
地方行动与政策成效分开记录
-/
def check_c987b08b0e09_9 : Rule :=
  ⟨"市、县（市、区）教育、市场监管、公安、财政、卫生健康等行政部门联合", ["开展"], "监督活动，定期检查膳食经费管理、供餐运营管理、进货查验制度落实、加工制作过程控制、营养配餐等内容，共同做好监督管理工作"⟩
theorem rule_c987b08b0e09_9 (e : Evidence) (f : String → Fact) :
    ((review check_c987b08b0e09_9 e).1 = .recorded ↔
      check_c987b08b0e09_9.verbs ≠ [] ∧ e.scope check_c987b08b0e09_9.context = .yes ∧
      e.sameSubject check_c987b08b0e09_9.subject = .yes ∧
      ∀ v ∈ check_c987b08b0e09_9.verbs, e.measure v check_c987b08b0e09_9.subject = .yes) ∧
    review check_c987b08b0e09_9 {e with outcome := f} = ((review check_c987b08b0e09_9 e).1, f check_c987b08b0e09_9.subject) :=
  ⟨recorded_iff check_c987b08b0e09_9 e, outcome_independent check_c987b08b0e09_9 e f⟩
example : tests check_c987b08b0e09_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第七条（节选）　市人民政府设立历史建筑和历史文化街区保护专家咨询委员会(以下简称专家咨询委员会)。
地方行动与政策成效分开记录
-/
def check_082a4fa46c50_7 : Rule :=
  ⟨"市人民政府", ["设立"], "历史建筑和历史文化街区保护专家咨询委员会(以下简称专家咨询委员会)"⟩
theorem rule_082a4fa46c50_7 (e : Evidence) (f : String → Fact) :
    ((review check_082a4fa46c50_7 e).1 = .recorded ↔
      check_082a4fa46c50_7.verbs ≠ [] ∧ e.scope check_082a4fa46c50_7.context = .yes ∧
      e.sameSubject check_082a4fa46c50_7.subject = .yes ∧
      ∀ v ∈ check_082a4fa46c50_7.verbs, e.measure v check_082a4fa46c50_7.subject = .yes) ∧
    review check_082a4fa46c50_7 {e with outcome := f} = ((review check_082a4fa46c50_7 e).1, f check_082a4fa46c50_7.subject) :=
  ⟨recorded_iff check_082a4fa46c50_7 e, outcome_independent check_082a4fa46c50_7 e f⟩
example : tests check_082a4fa46c50_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第四十条（节选）　建立市、县（市、区）、乡镇（街道）、村（社区）四级社会综合治理体系，推进网格多元共治信息化平台建设，统一网格数据采集系统，开展在线政务服务、在线监管、网格事项在线流转处置，及时回应、解决公民诉求。
地方行动与政策成效分开记录
-/
def check_12f1d109c61f_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "市、县（市、区）、乡镇（街道）、村（社区）四级社会综合治理体系，推进网格多元共治信息化平台建设，统一网格数据采集系统，开展在线政务服务、在线监管、网格事项在线流转处置，及时回应、解决公民诉求"⟩
theorem rule_12f1d109c61f_40 (e : Evidence) (f : String → Fact) :
    ((review check_12f1d109c61f_40 e).1 = .recorded ↔
      check_12f1d109c61f_40.verbs ≠ [] ∧ e.scope check_12f1d109c61f_40.context = .yes ∧
      e.sameSubject check_12f1d109c61f_40.subject = .yes ∧
      ∀ v ∈ check_12f1d109c61f_40.verbs, e.measure v check_12f1d109c61f_40.subject = .yes) ∧
    review check_12f1d109c61f_40 {e with outcome := f} = ((review check_12f1d109c61f_40 e).1, f check_12f1d109c61f_40.subject) :=
  ⟨recorded_iff check_12f1d109c61f_40 e, outcome_independent check_12f1d109c61f_40 e f⟩
example : tests check_12f1d109c61f_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
