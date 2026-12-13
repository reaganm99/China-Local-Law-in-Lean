import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第七十五条（节选）　在村规划区内未取得乡村建设规划许可证或者未按照乡村建设规划许可证要求进行建设的，由区（市）县人民政府城乡规划主管部门或者镇（乡）人民政府责令停止建设、限期改正；逾期不改正的，依法拆除。
后续条件和初始情形分开核对
-/
def check_e8fa2328d344_75 : Rule :=
  ⟨"在村规划区内未取得乡村建设规划许可证或者未按照乡村建设规划许可证要求进行建设的", "由区（市）县人民政府城乡规划主管部门或者镇（乡）人民政府责令停止建设、限期改正", "逾期不改正的", "依法拆除", .later⟩
theorem rule_e8fa2328d344_75 (e : Evidence) :
    ((review check_e8fa2328d344_75 e).1 = .refer check_e8fa2328d344_75.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e8fa2328d344_75.first = .yes) ∧
    ((review check_e8fa2328d344_75 e).2 = .refer check_e8fa2328d344_75.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e8fa2328d344_75.second = .yes ∧ additional check_e8fa2328d344_75 e = .yes) :=
  review_iff check_e8fa2328d344_75 e
set_option maxRecDepth 4096 in
example : tests check_e8fa2328d344_75 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第四十七条（节选）　违反本条例第四十四条规定，市和区（市）县人民政府部门将职责范围内的事项转交给居（村）民委员会承担或者直接给居（村）民委员会安排工作任务的，由同级人民政府予以纠正、通报批评；情节较重的，由监察机关对直接负责的主管人员和其他责任人员，依法予以处理。
程度条件与前段情形分开核对
-/
def check_67152250d4cb_47 : Rule :=
  ⟨"违反本条例第四十四条规定，市和区（市）县人民政府部门将职责范围内的事项转交给居（村）民委员会承担或者直接给居（村）民委员会安排工作任务的", "由同级人民政府予以纠正、通报批评", "情节较重的", "由监察机关对直接负责的主管人员和其他责任人员，依法予以处理", .degree⟩
theorem rule_67152250d4cb_47 (e : Evidence) :
    ((review check_67152250d4cb_47 e).1 = .refer check_67152250d4cb_47.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_67152250d4cb_47.first = .yes) ∧
    ((review check_67152250d4cb_47 e).2 = .refer check_67152250d4cb_47.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_67152250d4cb_47.second = .yes ∧ additional check_67152250d4cb_47 e = .yes) :=
  review_iff check_67152250d4cb_47 e
set_option maxRecDepth 4096 in
example : tests check_67152250d4cb_47 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
