import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第三十五条（节选）　供水企业应当按照合同约定为用户安装经检定合格的结算水表，使用期限届满，供水企业应当免费更换。
并列分句核对义务与义务
-/
def check_16538e860a12_35 : Rule :=
  ⟨⟨"供水企业", .duty, "按照合同约定为用户安装经检定合格的结算水表，使用期限届满"⟩, ⟨"供水企业", .duty, "免费更换"⟩⟩
theorem rule_16538e860a12_35 (a b : Evidence) :
    review check_16538e860a12_35 a b =
      (interpret check_16538e860a12_35.first.mode .yes, interpret check_16538e860a12_35.second.mode .yes) ↔
      (a.applies check_16538e860a12_35.first = .yes ∧ a.occurrence check_16538e860a12_35.first = .yes) ∧
      (b.applies check_16538e860a12_35.second = .yes ∧ b.occurrence check_16538e860a12_35.second = .yes) :=
  review_iff check_16538e860a12_35 a b
example : tests check_16538e860a12_35 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
