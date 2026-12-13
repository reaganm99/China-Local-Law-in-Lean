import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第二十一条（节选）　邮政企业、快递企业及其工作人员在收寄、分拣、投递等环节，应当确保邮件、快件的安全性，发现违禁物品，应当立即向市邮政管理机构、公安机关和国家安全机关报告，并按有关规定处理。
并列分句核对义务与义务
-/
def check_eb4dafc7cff9_21 : Rule :=
  ⟨⟨"邮政企业、快递企业及其工作人员在收寄、分拣、投递等环节，", .duty, "确保邮件、快件的安全性，发现违禁物品"⟩, ⟨"", .duty, "立即向市邮政管理机构、公安机关和国家安全机关报告，并按有关规定处理"⟩⟩
theorem rule_eb4dafc7cff9_21 (a b : Evidence) :
    review check_eb4dafc7cff9_21 a b =
      (interpret check_eb4dafc7cff9_21.first.mode .yes, interpret check_eb4dafc7cff9_21.second.mode .yes) ↔
      (a.applies check_eb4dafc7cff9_21.first = .yes ∧ a.occurrence check_eb4dafc7cff9_21.first = .yes) ∧
      (b.applies check_eb4dafc7cff9_21.second = .yes ∧ b.occurrence check_eb4dafc7cff9_21.second = .yes) :=
  review_iff check_eb4dafc7cff9_21 a b
example : tests check_eb4dafc7cff9_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
