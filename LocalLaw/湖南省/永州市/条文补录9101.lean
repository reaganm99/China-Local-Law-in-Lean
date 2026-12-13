import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第十条（节选）　县（区）、乡镇人民政府应当通过政府网站、政务大厅、村级服务平台等，公开乡村建房的申请条件、申请资料目录、申请受理机关、审批机关、审批权限、审批程序、审批时限以及乡村建房年度用地计划等，并定期公布审批情况。
义务履行逐份记录核对
-/
def check_60a7b5b6846c_10 : Rule :=
  ⟨"县（区）、乡镇人民政府", .duty, "通过政府网站、政务大厅、村级服务平台等，公开乡村建房的申请条件、申请资料目录、申请受理机关、审批机关、审批权限、审批程序、审批时限以及乡村建房年度用地计划等，并定期公布审批情况"⟩
theorem rule_60a7b5b6846c_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_60a7b5b6846c_10 s allSeen xs = positive check_60a7b5b6846c_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_60a7b5b6846c_10 x) ∧
    (review check_60a7b5b6846c_10 s allSeen xs = negative check_60a7b5b6846c_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_60a7b5b6846c_10 xs = .no) :=
  ⟨positive_iff check_60a7b5b6846c_10 s allSeen xs, negative_iff check_60a7b5b6846c_10 s allSeen xs⟩
example : tests check_60a7b5b6846c_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第二十七条（节选）　县级以上人民政府可以根据本条例制定乡村房屋建设管理办法。
可选行为逐份记录核对
-/
def check_60a7b5b6846c_27 : Rule :=
  ⟨"县级以上人民政府", .permission, "根据本条例制定乡村房屋建设管理办法"⟩
theorem rule_60a7b5b6846c_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_60a7b5b6846c_27 s allSeen xs = positive check_60a7b5b6846c_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_60a7b5b6846c_27 x) ∧
    (review check_60a7b5b6846c_27 s allSeen xs = negative check_60a7b5b6846c_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_60a7b5b6846c_27 xs = .no) :=
  ⟨positive_iff check_60a7b5b6846c_27 s allSeen xs, negative_iff check_60a7b5b6846c_27 s allSeen xs⟩
example : tests check_60a7b5b6846c_27 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第二十八条（节选）　居（村）民委员会、物业服务企业应当指定建筑垃圾收集地点，收纳居（村）民装饰装修房屋过程中产生的建筑垃圾。
义务履行逐份记录核对
-/
def check_4d364b380e72_28 : Rule :=
  ⟨"居（村）民委员会、物业服务企业", .duty, "指定建筑垃圾收集地点，收纳居（村）民装饰装修房屋过程中产生的建筑垃圾"⟩
theorem rule_4d364b380e72_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_4d364b380e72_28 s allSeen xs = positive check_4d364b380e72_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4d364b380e72_28 x) ∧
    (review check_4d364b380e72_28 s allSeen xs = negative check_4d364b380e72_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4d364b380e72_28 xs = .no) :=
  ⟨positive_iff check_4d364b380e72_28 s allSeen xs, negative_iff check_4d364b380e72_28 s allSeen xs⟩
example : tests check_4d364b380e72_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第六条（节选）　国家机关、企业事业单位、社会团体、其他组织和公民应当支持、参与文明行为促进工作。
义务履行逐份记录核对
-/
def check_3ac8cd2d41a5_6 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、其他组织和公民", .duty, "支持、参与文明行为促进工作"⟩
theorem rule_3ac8cd2d41a5_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_3ac8cd2d41a5_6 s allSeen xs = positive check_3ac8cd2d41a5_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3ac8cd2d41a5_6 x) ∧
    (review check_3ac8cd2d41a5_6 s allSeen xs = negative check_3ac8cd2d41a5_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3ac8cd2d41a5_6 xs = .no) :=
  ⟨positive_iff check_3ac8cd2d41a5_6 s allSeen xs, negative_iff check_3ac8cd2d41a5_6 s allSeen xs⟩
example : tests check_3ac8cd2d41a5_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
