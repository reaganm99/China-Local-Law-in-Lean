import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第二十六条（节选）　对人民群众反映强烈、不符合文明行为规范的顽症痼疾和陈规陋习，市、县（市、区）人民政府有关部门应当制定重点治理方案并组织实施，治理情况应当向社会公布。
同句分段核对义务与义务
-/
def check_75944c281c74_26 : Rule :=
  ⟨⟨"对人民群众反映强烈、不符合文明行为规范的顽症痼疾和陈规陋习，市、县（市、区）人民政府有关部门", .duty, "制定重点治理方案并组织实施"⟩, ⟨"治理情况", .duty, "向社会公布"⟩⟩
theorem rule_75944c281c74_26 (a b : Evidence) :
    review check_75944c281c74_26 a b =
      (interpret check_75944c281c74_26.first.mode .yes, interpret check_75944c281c74_26.second.mode .yes) ↔
      (a.applies check_75944c281c74_26.first = .yes ∧ a.occurrence check_75944c281c74_26.first = .yes) ∧
      (b.applies check_75944c281c74_26.second = .yes ∧ b.occurrence check_75944c281c74_26.second = .yes) :=
  review_iff check_75944c281c74_26 a b
example : tests check_75944c281c74_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
