import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第五十五条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，也可以分别表决。
同句分段核对可选行为与可选行为
-/
def check_9f0735402250_55 : Rule :=
  ⟨⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", .option, "合并表决"⟩, ⟨"也", .option, "分别表决"⟩⟩
theorem rule_9f0735402250_55 (a b : Evidence) :
    review check_9f0735402250_55 a b =
      (interpret check_9f0735402250_55.first.mode .yes, interpret check_9f0735402250_55.second.mode .yes) ↔
      (a.applies check_9f0735402250_55.first = .yes ∧ a.occurrence check_9f0735402250_55.first = .yes) ∧
      (b.applies check_9f0735402250_55.second = .yes ∧ b.occurrence check_9f0735402250_55.second = .yes) :=
  review_iff check_9f0735402250_55 a b
example : tests check_9f0735402250_55 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第六十条（节选）　有关专门委员会和常务委员会工作机构应当将审查、研究情况向提出审查要求或者建议的国家机关、社会团体、企业事业组织以及公民反馈，并可以向社会公开。
同句分段核对义务与可选行为
-/
def check_9f0735402250_60 : Rule :=
  ⟨⟨"有关专门委员会和常务委员会工作机构", .duty, "将审查、研究情况向提出审查要求或者建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩, ⟨"并", .option, "向社会公开"⟩⟩
theorem rule_9f0735402250_60 (a b : Evidence) :
    review check_9f0735402250_60 a b =
      (interpret check_9f0735402250_60.first.mode .yes, interpret check_9f0735402250_60.second.mode .yes) ↔
      (a.applies check_9f0735402250_60.first = .yes ∧ a.occurrence check_9f0735402250_60.first = .yes) ∧
      (b.applies check_9f0735402250_60.second = .yes ∧ b.occurrence check_9f0735402250_60.second = .yes) :=
  review_iff check_9f0735402250_60 a b
example : tests check_9f0735402250_60 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
