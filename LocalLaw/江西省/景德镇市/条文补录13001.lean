import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第十二条（节选）　“景德镇制”陶瓷生产主体应当按照其公开并执行的团体标准组织生产经营活动，其生产的“景德镇制”陶瓷产品应当符合团体标准的技术要求。
同句分段核对义务与义务
-/
def check_efecfacbb795_12 : Rule :=
  ⟨⟨"“景德镇制”陶瓷生产主体", .duty, "按照其公开并执行的团体标准组织生产经营活动"⟩, ⟨"其生产的“景德镇制”陶瓷产品", .duty, "符合团体标准的技术要求"⟩⟩
theorem rule_efecfacbb795_12 (a b : Evidence) :
    review check_efecfacbb795_12 a b =
      (interpret check_efecfacbb795_12.first.mode .yes, interpret check_efecfacbb795_12.second.mode .yes) ↔
      (a.applies check_efecfacbb795_12.first = .yes ∧ a.occurrence check_efecfacbb795_12.first = .yes) ∧
      (b.applies check_efecfacbb795_12.second = .yes ∧ b.occurrence check_efecfacbb795_12.second = .yes) :=
  review_iff check_efecfacbb795_12 a b
example : tests check_efecfacbb795_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第十八条（节选）　使用人应当按照“景德镇制”地理标志证明商标使用管理规则规范使用“景德镇制”陶瓷专用标识，不得转让、赠与、出借。
同句分段核对义务与禁止
-/
def check_efecfacbb795_18 : Rule :=
  ⟨⟨"使用人", .duty, "按照“景德镇制”地理标志证明商标使用管理规则规范使用“景德镇制”陶瓷专用标识"⟩, ⟨"", .ban, "转让、赠与、出借"⟩⟩
theorem rule_efecfacbb795_18 (a b : Evidence) :
    review check_efecfacbb795_18 a b =
      (interpret check_efecfacbb795_18.first.mode .yes, interpret check_efecfacbb795_18.second.mode .yes) ↔
      (a.applies check_efecfacbb795_18.first = .yes ∧ a.occurrence check_efecfacbb795_18.first = .yes) ∧
      (b.applies check_efecfacbb795_18.second = .yes ∧ b.occurrence check_efecfacbb795_18.second = .yes) :=
  review_iff check_efecfacbb795_18 a b
example : tests check_efecfacbb795_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
