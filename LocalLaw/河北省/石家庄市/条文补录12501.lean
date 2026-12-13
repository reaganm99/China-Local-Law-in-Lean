import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第十二条（节选）　制定机关按照所提书面意见对该规范性文件进行修改或者撤销的，该次审查终止；制定机关未予修改或者撤销的，报经主任会议研究同意后，由常务委员会办公厅（室）向制定机关提出书面审查意见，建议制定机关自行修改或者撤销。
两处明示条件及对应事项核对
-/
def check_70986d3f0121_12 : Rule :=
  ⟨"制定机关按照所提书面意见对该规范性文件进行修改或者撤销的", "该次审查终止", "制定机关未予修改或者撤销的", "报经主任会议研究同意后，由常务委员会办公厅（室）向制定机关提出书面审查意见，建议制定机关自行修改或者撤销", .independent⟩
theorem rule_70986d3f0121_12 (e : Evidence) :
    ((review check_70986d3f0121_12 e).1 = .refer check_70986d3f0121_12.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_70986d3f0121_12.first = .yes) ∧
    ((review check_70986d3f0121_12 e).2 = .refer check_70986d3f0121_12.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_70986d3f0121_12.second = .yes ∧ additional check_70986d3f0121_12 e = .yes) :=
  review_iff check_70986d3f0121_12 e
set_option maxRecDepth 4096 in
example : tests check_70986d3f0121_12 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第二十一条（节选）　制定机关未按照规定时限和要求报送规范性文件的和对审查意见进行反馈的，由负责备案的人大常委会责令限期改正；逾期未改正的，给予通报批评。
后续条件和初始情形分开核对
-/
def check_70986d3f0121_21 : Rule :=
  ⟨"制定机关未按照规定时限和要求报送规范性文件的和对审查意见进行反馈的", "由负责备案的人大常委会责令限期改正", "逾期未改正的", "给予通报批评", .later⟩
theorem rule_70986d3f0121_21 (e : Evidence) :
    ((review check_70986d3f0121_21 e).1 = .refer check_70986d3f0121_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_70986d3f0121_21.first = .yes) ∧
    ((review check_70986d3f0121_21 e).2 = .refer check_70986d3f0121_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_70986d3f0121_21.second = .yes ∧ additional check_70986d3f0121_21 e = .yes) :=
  review_iff check_70986d3f0121_21 e
set_option maxRecDepth 4096 in
example : tests check_70986d3f0121_21 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
