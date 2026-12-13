import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第七条（节选）　市人民代表大会会议举行前，市人大常委会人事代表工作委员会（代表工作机构）应当对代表建议、批评和意见提出工作进行安排部署，各县（市、区）人大常委会应当组织代表进行专题视察，开展调查研究，为代表提出建议、批评和意见，提供指导帮助和相关服务。
同句分段核对义务与义务
-/
def check_880eefcdc7c9_7 : Rule :=
  ⟨⟨"市人民代表大会会议举行前，市人大常委会人事代表工作委员会（代表工作机构）", .duty, "对代表建议、批评和意见提出工作进行安排部署"⟩, ⟨"各县（市、区）人大常委会", .duty, "组织代表进行专题视察，开展调查研究，为代表提出建议、批评和意见，提供指导帮助和相关服务"⟩⟩
theorem rule_880eefcdc7c9_7 (a b : Evidence) :
    review check_880eefcdc7c9_7 a b =
      (interpret check_880eefcdc7c9_7.first.mode .yes, interpret check_880eefcdc7c9_7.second.mode .yes) ↔
      (a.applies check_880eefcdc7c9_7.first = .yes ∧ a.occurrence check_880eefcdc7c9_7.first = .yes) ∧
      (b.applies check_880eefcdc7c9_7.second = .yes ∧ b.occurrence check_880eefcdc7c9_7.second = .yes) :=
  review_iff check_880eefcdc7c9_7 a b
example : tests check_880eefcdc7c9_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
