import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第二十八条（节选）　因暴雨、地震等不可抗力因素危及城市道路照明设施安全运行的，城市照明主管部门可以采取紧急措施先行修剪、砍伐树木，并及时报告城市绿化主管部门。
许可条件与完整事项
-/
def check_d4a65dce4aa6_28 : Rule := ⟨.may, some "因暴雨、地震等不可抗力因素危及城市道路照明设施安全运行的", some "城市照明主管部门", .none, "采取紧急措施先行修剪、砍伐树木，并及时报告城市绿化主管部门"⟩
theorem rule_d4a65dce4aa6_28 (e : Evidence) :
    review check_d4a65dce4aa6_28 e = .allowed ↔ established check_d4a65dce4aa6_28 e :=
  established_iff check_d4a65dce4aa6_28 e
example : tests check_d4a65dce4aa6_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第五十一条（节选）　街道办事处、社区居民委员会可以从热心公益的人员中聘请文明行为协管员、监督员，在车站、码头、道路、广场等公共场所开展文明行为监督、引导工作，协助做好文明行为宣传和不文明行为劝阻、制止、纠正等工作。
许可条件与完整事项
-/
def check_44829883b391_51 : Rule := ⟨.may, none, some "街道办事处、社区居民委员会", .none, "从热心公益的人员中聘请文明行为协管员、监督员，在车站、码头、道路、广场等公共场所开展文明行为监督、引导工作，协助做好文明行为宣传和不文明行为劝阻、制止、纠正等工作"⟩
theorem rule_44829883b391_51 (e : Evidence) :
    review check_44829883b391_51 e = .allowed ↔ established check_44829883b391_51 e :=
  established_iff check_44829883b391_51 e
example : tests check_44829883b391_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第四条（节选）　市、县（区）人民政府可以根据本行政区域经济社会发展水平、生活垃圾的特性、处理方式等，制定生活垃圾分类指南，定期修订并公布。
许可条件与完整事项
-/
def check_49cfae28f287_4 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "根据本行政区域经济社会发展水平、生活垃圾的特性、处理方式等，制定生活垃圾分类指南，定期修订并公布"⟩
theorem rule_49cfae28f287_4 (e : Evidence) :
    review check_49cfae28f287_4 e = .allowed ↔ established check_49cfae28f287_4 e :=
  established_iff check_49cfae28f287_4 e
example : tests check_49cfae28f287_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第十八条（节选）　市人民政府可以根据本行政区域旧住宅区改造和老旧电梯安全管理的需要，建立电梯修理、改造、更新经费筹措机制。
许可条件与依据
-/
def check_c8d1b7493e21_18 : Rule := ⟨.may, none, some "市人民政府", .basis "根据本行政区域旧住宅区改造和老旧电梯安全管理的需要", "建立电梯修理、改造、更新经费筹措机制"⟩
theorem rule_c8d1b7493e21_18 (e : Evidence) :
    review check_c8d1b7493e21_18 e = .allowed ↔ established check_c8d1b7493e21_18 e :=
  established_iff check_c8d1b7493e21_18 e
example : tests check_c8d1b7493e21_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
