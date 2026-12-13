import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第四十一条（节选）　违反本条例第十八条规定，县（市、区）人民政府有关部门将各自职责范围内事项转交给社区居民委员会承担，或者直接给社区居民委员会安排工作任务的，由同级人民政府予以纠正、通报批评；情节严重的，由有权机关对直接负责的主管人员及其他责任人员依法处理。
程度条件与前段情形分开核对
-/
def check_4c18786bd49a_41 : Rule :=
  ⟨"违反本条例第十八条规定，县（市、区）人民政府有关部门将各自职责范围内事项转交给社区居民委员会承担，或者直接给社区居民委员会安排工作任务的", "由同级人民政府予以纠正、通报批评", "情节严重的", "由有权机关对直接负责的主管人员及其他责任人员依法处理", .degree⟩
theorem rule_4c18786bd49a_41 (e : Evidence) :
    ((review check_4c18786bd49a_41 e).1 = .refer check_4c18786bd49a_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4c18786bd49a_41.first = .yes) ∧
    ((review check_4c18786bd49a_41 e).2 = .refer check_4c18786bd49a_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4c18786bd49a_41.second = .yes ∧ additional check_4c18786bd49a_41 e = .yes) :=
  review_iff check_4c18786bd49a_41 e
set_option maxRecDepth 4096 in
example : tests check_4c18786bd49a_41 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第二十二条（节选）　网络信息内容服务平台违反本办法第十二条第一款、第十三条第一款和第三款、第十四条、第十五条规定的，由网信部门依据职责进行约谈，责令限期改正，给予警告；拒不改正或者情节严重的，责令暂停信息更新，按照有关法律、行政法规的规定予以处理。
后续条件和初始情形分开核对
-/
def check_c0d975ff62b2_22 : Rule :=
  ⟨"网络信息内容服务平台违反本办法第十二条第一款、第十三条第一款和第三款、第十四条、第十五条规定的", "由网信部门依据职责进行约谈，责令限期改正，给予警告", "拒不改正或者情节严重的", "责令暂停信息更新，按照有关法律、行政法规的规定予以处理", .later⟩
theorem rule_c0d975ff62b2_22 (e : Evidence) :
    ((review check_c0d975ff62b2_22 e).1 = .refer check_c0d975ff62b2_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c0d975ff62b2_22.first = .yes) ∧
    ((review check_c0d975ff62b2_22 e).2 = .refer check_c0d975ff62b2_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c0d975ff62b2_22.second = .yes ∧ additional check_c0d975ff62b2_22 e = .yes) :=
  review_iff check_c0d975ff62b2_22 e
set_option maxRecDepth 4096 in
example : tests check_c0d975ff62b2_22 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
