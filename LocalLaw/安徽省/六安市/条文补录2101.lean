import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第五条（节选）　城市管理行政执法部门根据需要，可以按照规定向辖区内乡镇、街道以及特定区域派驻执法机构。
许可条件与完整事项
-/
def check_dd412df72c76_5 : Rule := ⟨.may, some "城市管理行政执法部门根据需要", none, .none, "按照规定向辖区内乡镇、街道以及特定区域派驻执法机构"⟩
theorem rule_dd412df72c76_5 (e : Evidence) :
    review check_dd412df72c76_5 e = .allowed ↔ established check_dd412df72c76_5 e :=
  established_iff check_dd412df72c76_5 e
example : tests check_dd412df72c76_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第十条（节选）　城市管理行政执法部门可以根据规定配备协管人员，配合城市管理执法人员从事宣传教育、日常巡查、信息收集、违法行为劝阻等辅助事务。
许可条件与完整事项
-/
def check_dd412df72c76_10 : Rule := ⟨.may, none, some "城市管理行政执法部门", .none, "根据规定配备协管人员，配合城市管理执法人员从事宣传教育、日常巡查、信息收集、违法行为劝阻等辅助事务"⟩
theorem rule_dd412df72c76_10 (e : Evidence) :
    review check_dd412df72c76_10 e = .allowed ↔ established check_dd412df72c76_10 e :=
  established_iff check_dd412df72c76_10 e
example : tests check_dd412df72c76_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第三十五条（节选）　任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、举报。
行使条件与完整事项
-/
def check_31e7b31fb763_35 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、举报"⟩
theorem rule_31e7b31fb763_35 (e : Evidence) :
    review check_31e7b31fb763_35 e = .entitled ↔ established check_31e7b31fb763_35 e :=
  established_iff check_31e7b31fb763_35 e
example : tests check_31e7b31fb763_35 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第八条（节选）　市、县（区）人民政府可以按照国家和省有关规定，对在生活垃圾分类管理工作中做出显著成绩的单位和个人，给予表彰、奖励。
许可条件与依据
-/
def check_fd6373e643ed_8 : Rule := ⟨.may, none, some "市、县（区）人民政府", .basis "按照国家和省有关规定", "对在生活垃圾分类管理工作中做出显著成绩的单位和个人，给予表彰、奖励"⟩
theorem rule_fd6373e643ed_8 (e : Evidence) :
    review check_fd6373e643ed_8 e = .allowed ↔ established check_fd6373e643ed_8 e :=
  established_iff check_fd6373e643ed_8 e
example : tests check_fd6373e643ed_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第十六条（节选）　行业协会、公证机构、商事仲裁机构以及其他组织可以依法设立商事调解组织，调解投资、贸易、金融、房地产、工程建设、运输、知识产权等领域的矛盾纠纷。
许可条件与完整事项
-/
def check_9f4c4a6d8c16_16 : Rule := ⟨.may, none, some "行业协会、公证机构、商事仲裁机构以及其他组织", .none, "依法设立商事调解组织，调解投资、贸易、金融、房地产、工程建设、运输、知识产权等领域的矛盾纠纷"⟩
theorem rule_9f4c4a6d8c16_16 (e : Evidence) :
    review check_9f4c4a6d8c16_16 e = .allowed ↔ established check_9f4c4a6d8c16_16 e :=
  established_iff check_9f4c4a6d8c16_16 e
example : tests check_9f4c4a6d8c16_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
