import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第十九条（节选）　学校主管部门、学校发现拟聘人员或者在职教职工具有国家规定的可能危害未成年人身心健康或者造成不良影响的情形，应当对有关人员是否符合相应岗位要求进行评估，必要时可以安排有专业资质的第三方机构进行评估，并将相关结论作为是否聘用或者调整工作岗位、解聘的依据。
同句分段核对义务与可选行为
-/
def check_ae4730b3c2da_19 : Rule :=
  ⟨⟨"学校主管部门、学校发现拟聘人员或者在职教职工具有国家规定的可能危害未成年人身心健康或者造成不良影响的情形，", .duty, "对有关人员是否符合相应岗位要求进行评估"⟩, ⟨"必要时", .option, "安排有专业资质的第三方机构进行评估，并将相关结论作为是否聘用或者调整工作岗位、解聘的依据"⟩⟩
theorem rule_ae4730b3c2da_19 (a b : Evidence) :
    review check_ae4730b3c2da_19 a b =
      (interpret check_ae4730b3c2da_19.first.mode .yes, interpret check_ae4730b3c2da_19.second.mode .yes) ↔
      (a.applies check_ae4730b3c2da_19.first = .yes ∧ a.occurrence check_ae4730b3c2da_19.first = .yes) ∧
      (b.applies check_ae4730b3c2da_19.second = .yes ∧ b.occurrence check_ae4730b3c2da_19.second = .yes) :=
  review_iff check_ae4730b3c2da_19 a b
example : tests check_ae4730b3c2da_19 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第二十一条（节选）　对其中家庭经济困难的残疾学生还应当减收一半以上比例的书杂费，对其中贫困家庭的残疾学生还应当免收书杂费。
同句分段核对义务与义务
-/
def check_44d37c6babfb_21 : Rule :=
  ⟨⟨"对其中家庭经济困难的残疾学生还", .duty, "减收一半以上比例的书杂费"⟩, ⟨"对其中贫困家庭的残疾学生还", .duty, "免收书杂费"⟩⟩
theorem rule_44d37c6babfb_21 (a b : Evidence) :
    review check_44d37c6babfb_21 a b =
      (interpret check_44d37c6babfb_21.first.mode .yes, interpret check_44d37c6babfb_21.second.mode .yes) ↔
      (a.applies check_44d37c6babfb_21.first = .yes ∧ a.occurrence check_44d37c6babfb_21.first = .yes) ∧
      (b.applies check_44d37c6babfb_21.second = .yes ∧ b.occurrence check_44d37c6babfb_21.second = .yes) :=
  review_iff check_44d37c6babfb_21 a b
example : tests check_44d37c6babfb_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第二十条（节选）　查处机关认定已建成违法建设不能拆除时，应当会同住房城乡建设等部门组织专家进行论证；案情重大、复杂的，还应当征求该违法建设所在地的区人民政府意见。
同句分段核对义务与义务
-/
def check_a4f4e0273283_20 : Rule :=
  ⟨⟨"查处机关认定已建成违法建设不能拆除时，", .duty, "会同住房城乡建设等部门组织专家进行论证"⟩, ⟨"案情重大、复杂的，还", .duty, "征求该违法建设所在地的区人民政府意见"⟩⟩
theorem rule_a4f4e0273283_20 (a b : Evidence) :
    review check_a4f4e0273283_20 a b =
      (interpret check_a4f4e0273283_20.first.mode .yes, interpret check_a4f4e0273283_20.second.mode .yes) ↔
      (a.applies check_a4f4e0273283_20.first = .yes ∧ a.occurrence check_a4f4e0273283_20.first = .yes) ∧
      (b.applies check_a4f4e0273283_20.second = .yes ∧ b.occurrence check_a4f4e0273283_20.second = .yes) :=
  review_iff check_a4f4e0273283_20 a b
example : tests check_a4f4e0273283_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
