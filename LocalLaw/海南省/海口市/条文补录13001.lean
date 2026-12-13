import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第二十一条（节选）　市人大常委会代表工作机构应当综合研究代表建议、批评和意见及办理情况，可以提出列入市人大常委会听取和审议专项工作报告、执法检查等监督事项的建议。
同句分段核对义务与可选行为
-/
def check_d452c2f4128a_21 : Rule :=
  ⟨⟨"市人大常委会代表工作机构", .duty, "综合研究代表建议、批评和意见及办理情况"⟩, ⟨"", .option, "提出列入市人大常委会听取和审议专项工作报告、执法检查等监督事项的建议"⟩⟩
theorem rule_d452c2f4128a_21 (a b : Evidence) :
    review check_d452c2f4128a_21 a b =
      (interpret check_d452c2f4128a_21.first.mode .yes, interpret check_d452c2f4128a_21.second.mode .yes) ↔
      (a.applies check_d452c2f4128a_21.first = .yes ∧ a.occurrence check_d452c2f4128a_21.first = .yes) ∧
      (b.applies check_d452c2f4128a_21.second = .yes ∧ b.occurrence check_d452c2f4128a_21.second = .yes) :=
  review_iff check_d452c2f4128a_21 a b
example : tests check_d452c2f4128a_21 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第十九条（节选）　房地产中介服务机构和人员不得通过监管账户以外的账户代收代付定金、购房款等存量房交易资金，不得侵占、挪用或者拖延支付交易资金。
同句分段核对禁止与禁止
-/
def check_30a32e3b248e_19 : Rule :=
  ⟨⟨"房地产中介服务机构和人员", .ban, "通过监管账户以外的账户代收代付定金、购房款等存量房交易资金"⟩, ⟨"", .ban, "侵占、挪用或者拖延支付交易资金"⟩⟩
theorem rule_30a32e3b248e_19 (a b : Evidence) :
    review check_30a32e3b248e_19 a b =
      (interpret check_30a32e3b248e_19.first.mode .yes, interpret check_30a32e3b248e_19.second.mode .yes) ↔
      (a.applies check_30a32e3b248e_19.first = .yes ∧ a.occurrence check_30a32e3b248e_19.first = .yes) ∧
      (b.applies check_30a32e3b248e_19.second = .yes ∧ b.occurrence check_30a32e3b248e_19.second = .yes) :=
  review_iff check_30a32e3b248e_19 a b
example : tests check_30a32e3b248e_19 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
