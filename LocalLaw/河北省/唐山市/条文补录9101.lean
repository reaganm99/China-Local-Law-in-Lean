import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第三十四条（节选）　市、相关县级人民政府应当系统梳理本行政区域内陶瓷企业的分布和规模，科学、精准制定和落实监督管理措施，监督、引导和推动陶瓷企业依法履行生态环境保护主体责任。
义务履行逐份记录核对
-/
def check_138f7bc1137a_34 : Rule :=
  ⟨"市、相关县级人民政府", .duty, "系统梳理本行政区域内陶瓷企业的分布和规模，科学、精准制定和落实监督管理措施，监督、引导和推动陶瓷企业依法履行生态环境保护主体责任"⟩
theorem rule_138f7bc1137a_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_138f7bc1137a_34 s allSeen xs = positive check_138f7bc1137a_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_138f7bc1137a_34 x) ∧
    (review check_138f7bc1137a_34 s allSeen xs = negative check_138f7bc1137a_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_138f7bc1137a_34 xs = .no) :=
  ⟨positive_iff check_138f7bc1137a_34 s allSeen xs, negative_iff check_138f7bc1137a_34 s allSeen xs⟩
example : tests check_138f7bc1137a_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第四十八条（节选）　唐山市人民政府可以依照本条例制定实施细则。
可选行为逐份记录核对
-/
def check_935e61382b9c_48 : Rule :=
  ⟨"唐山市人民政府", .permission, "依照本条例制定实施细则"⟩
theorem rule_935e61382b9c_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_935e61382b9c_48 s allSeen xs = positive check_935e61382b9c_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_935e61382b9c_48 x) ∧
    (review check_935e61382b9c_48 s allSeen xs = negative check_935e61382b9c_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_935e61382b9c_48 xs = .no) :=
  ⟨positive_iff check_935e61382b9c_48 s allSeen xs, negative_iff check_935e61382b9c_48 s allSeen xs⟩
example : tests check_935e61382b9c_48 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第八条（节选）　市、县（市）区人力资源社会保障行政部门、工会、企业方代表组织，可以从熟悉劳动保障、经济、法律、财务等工作的人员中聘任工资集体协商指导员，指导、帮助协商双方进行工资集体协商。
可选行为逐份记录核对
-/
def check_eebbfd0624f9_8 : Rule :=
  ⟨"市、县（市）区人力资源社会保障行政部门、工会、企业方代表组织", .permission, "从熟悉劳动保障、经济、法律、财务等工作的人员中聘任工资集体协商指导员，指导、帮助协商双方进行工资集体协商"⟩
theorem rule_eebbfd0624f9_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_eebbfd0624f9_8 s allSeen xs = positive check_eebbfd0624f9_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eebbfd0624f9_8 x) ∧
    (review check_eebbfd0624f9_8 s allSeen xs = negative check_eebbfd0624f9_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eebbfd0624f9_8 xs = .no) :=
  ⟨positive_iff check_eebbfd0624f9_8 s allSeen xs, negative_iff check_eebbfd0624f9_8 s allSeen xs⟩
example : tests check_eebbfd0624f9_8 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
