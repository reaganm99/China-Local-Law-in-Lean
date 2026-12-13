import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第三十九条（节选）　参与政府采购的中小微企业供应商可以凭借中标通知书、成交通知书或者政府采购合同向金融机构申请融资，政府采购人应当支持配合中标的中小微企业供应商办理政府采购合同融资业务。
同句分段核对可选行为与义务
-/
def check_29b4573f3cc0_39 : Rule :=
  ⟨⟨"参与政府采购的中小微企业供应商", .option, "凭借中标通知书、成交通知书或者政府采购合同向金融机构申请融资"⟩, ⟨"政府采购人", .duty, "支持配合中标的中小微企业供应商办理政府采购合同融资业务"⟩⟩
theorem rule_29b4573f3cc0_39 (a b : Evidence) :
    review check_29b4573f3cc0_39 a b =
      (interpret check_29b4573f3cc0_39.first.mode .yes, interpret check_29b4573f3cc0_39.second.mode .yes) ↔
      (a.applies check_29b4573f3cc0_39.first = .yes ∧ a.occurrence check_29b4573f3cc0_39.first = .yes) ∧
      (b.applies check_29b4573f3cc0_39.second = .yes ∧ b.occurrence check_29b4573f3cc0_39.second = .yes) :=
  review_iff check_29b4573f3cc0_39 a b
example : tests check_29b4573f3cc0_39 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
