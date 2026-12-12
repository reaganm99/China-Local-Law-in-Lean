import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第二十二条（节选）　市、县（区）人民政府可以根据风貌完整程度、活态传承程度、村民保护意愿、地理条件等要素对传统村落进行综合评估，实行分级保护，在资金和项目建设方面统筹安排。
许可条件与完整事项
-/
def check_26db3c0682d0_22 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "根据风貌完整程度、活态传承程度、村民保护意愿、地理条件等要素对传统村落进行综合评估，实行分级保护，在资金和项目建设方面统筹安排"⟩
theorem rule_26db3c0682d0_22 (e : Evidence) :
    review check_26db3c0682d0_22 e = .allowed ↔ established check_26db3c0682d0_22 e :=
  established_iff check_26db3c0682d0_22 e
example : tests check_26db3c0682d0_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第十九条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_625dff11d637_19 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_625dff11d637_19 (e : Evidence) :
    review check_625dff11d637_19 e = .allowed ↔ established check_625dff11d637_19 e :=
  established_iff check_625dff11d637_19 e
example : tests check_625dff11d637_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第十九条（节选）　行业组织可以根据行业特点和发展需要参与职业学校专业建设规划制定，参与校企合作、教育教学、质量评价和行业专业人才培养标准制定等活动，推动职业教育与产业需求精准对接。
许可条件与完整事项
-/
def check_e7f245f3fbe7_19 : Rule := ⟨.may, none, some "行业组织", .none, "根据行业特点和发展需要参与职业学校专业建设规划制定，参与校企合作、教育教学、质量评价和行业专业人才培养标准制定等活动，推动职业教育与产业需求精准对接"⟩
theorem rule_e7f245f3fbe7_19 (e : Evidence) :
    review check_e7f245f3fbe7_19 e = .allowed ↔ established check_e7f245f3fbe7_19 e :=
  established_iff check_e7f245f3fbe7_19 e
example : tests check_e7f245f3fbe7_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
