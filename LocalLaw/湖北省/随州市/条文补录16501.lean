import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第四十三条（节选）　物业保修期满后，发生法律、法规规定的危及人身安全、房屋使用安全、公共安全等紧急情况时，物业服务人、业主委员会或者相关业主应当采取应急措施，并向物业主管部门提出使用住宅专项维修资金的申请，物业主管部门应当即时核准并拨付住宅专项维修资金。
并列分句核对义务与义务
-/
def check_9f9e3262f5df_43 : Rule :=
  ⟨⟨"物业保修期满后，发生法律、法规规定的危及人身安全、房屋使用安全、公共安全等紧急情况时，物业服务人、业主委员会或者相关业主", .duty, "采取应急措施，并向物业主管部门提出使用住宅专项维修资金的申请"⟩, ⟨"物业主管部门", .duty, "即时核准并拨付住宅专项维修资金"⟩⟩
theorem rule_9f9e3262f5df_43 (a b : Evidence) :
    review check_9f9e3262f5df_43 a b =
      (interpret check_9f9e3262f5df_43.first.mode .yes, interpret check_9f9e3262f5df_43.second.mode .yes) ↔
      (a.applies check_9f9e3262f5df_43.first = .yes ∧ a.occurrence check_9f9e3262f5df_43.first = .yes) ∧
      (b.applies check_9f9e3262f5df_43.second = .yes ∧ b.occurrence check_9f9e3262f5df_43.second = .yes) :=
  review_iff check_9f9e3262f5df_43 a b
example : tests check_9f9e3262f5df_43 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
