import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第二十四条（节选）　乡镇企业项目建设必须符合国家产业政策和省产业发展方向，避免低水平重复建设。
同一义务下的连续要求记录
-/
def check_be3312706a53_24 : Rule :=
  ⟨"乡镇企业项目建设", ["符合国家产业政策和省产业发展方向", "避免低水平重复建设"]⟩
theorem rule_be3312706a53_24 (e : Evidence) :
    complete check_be3312706a53_24 e = true ↔ e.sameCase = true ∧ e.context check_be3312706a53_24.subject = .yes ∧
      (∃ a ∈ check_be3312706a53_24.actions, documented check_be3312706a53_24 e a = true) ∧
      ∀ a ∈ check_be3312706a53_24.actions, e.applicable a = .no ∨ documented check_be3312706a53_24 e a = true :=
  complete_iff check_be3312706a53_24 e
set_option maxRecDepth 4096 in
example : tests check_be3312706a53_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第二十条（节选）　各级人民政府、社科联应当加强哲学社会科学普及区域交流合作，推动哲学社会科学普及资源的整合共享。
同一义务下的连续要求记录
-/
def check_0f36afe8b8b3_20 : Rule :=
  ⟨"各级人民政府、社科联", ["加强哲学社会科学普及区域交流合作", "推动哲学社会科学普及资源的整合共享"]⟩
theorem rule_0f36afe8b8b3_20 (e : Evidence) :
    complete check_0f36afe8b8b3_20 e = true ↔ e.sameCase = true ∧ e.context check_0f36afe8b8b3_20.subject = .yes ∧
      (∃ a ∈ check_0f36afe8b8b3_20.actions, documented check_0f36afe8b8b3_20 e a = true) ∧
      ∀ a ∈ check_0f36afe8b8b3_20.actions, e.applicable a = .no ∨ documented check_0f36afe8b8b3_20 e a = true :=
  complete_iff check_0f36afe8b8b3_20 e
set_option maxRecDepth 4096 in
example : tests check_0f36afe8b8b3_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第三条（节选）　奶户、场和企业、奶站应当加强行业自律，规范经营行为，建立风险共担、利益共享、互惠互利、长期稳定的协作关系。
同一义务下的连续要求记录
-/
def check_0256bb63654b_3 : Rule :=
  ⟨"奶户、场和企业、奶站", ["加强行业自律", "规范经营行为", "建立风险共担、利益共享、互惠互利、长期稳定的协作关系"]⟩
theorem rule_0256bb63654b_3 (e : Evidence) :
    complete check_0256bb63654b_3 e = true ↔ e.sameCase = true ∧ e.context check_0256bb63654b_3.subject = .yes ∧
      (∃ a ∈ check_0256bb63654b_3.actions, documented check_0256bb63654b_3 e a = true) ∧
      ∀ a ∈ check_0256bb63654b_3.actions, e.applicable a = .no ∨ documented check_0256bb63654b_3 e a = true :=
  complete_iff check_0256bb63654b_3 e
set_option maxRecDepth 4096 in
example : tests check_0256bb63654b_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第十二条（节选）　受赠人应当对受赠款项的使用情况进行定期自查，接受政府有关部门的财务审计，并将自查、审计结果向捐赠人反馈并报主管部门。
同一义务下的连续要求记录
-/
def check_7cfc5bd2fa3b_12 : Rule :=
  ⟨"受赠人", ["对受赠款项的使用情况进行定期自查", "接受政府有关部门的财务审计", "并将自查、审计结果向捐赠人反馈并报主管部门"]⟩
theorem rule_7cfc5bd2fa3b_12 (e : Evidence) :
    complete check_7cfc5bd2fa3b_12 e = true ↔ e.sameCase = true ∧ e.context check_7cfc5bd2fa3b_12.subject = .yes ∧
      (∃ a ∈ check_7cfc5bd2fa3b_12.actions, documented check_7cfc5bd2fa3b_12 e a = true) ∧
      ∀ a ∈ check_7cfc5bd2fa3b_12.actions, e.applicable a = .no ∨ documented check_7cfc5bd2fa3b_12 e a = true :=
  complete_iff check_7cfc5bd2fa3b_12 e
set_option maxRecDepth 4096 in
example : tests check_7cfc5bd2fa3b_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第三条（节选）　科协应当坚持科学技术是第一生产力的思想，贯彻科学技术方面的法律、法规，促进科学技术的繁荣和发展，促进科学技术的普及和推广，促进科学技术与经济的结合，促进科学技术人才的成长与提高，为社会主义物质文明和精神文明建设服务。
同一义务下的连续要求记录
-/
def check_c65493e8105c_3 : Rule :=
  ⟨"科协", ["坚持科学技术是第一生产力的思想", "贯彻科学技术方面的法律、法规", "促进科学技术的繁荣和发展", "促进科学技术的普及和推广", "促进科学技术与经济的结合", "促进科学技术人才的成长与提高", "为社会主义物质文明和精神文明建设服务"]⟩
theorem rule_c65493e8105c_3 (e : Evidence) :
    complete check_c65493e8105c_3 e = true ↔ e.sameCase = true ∧ e.context check_c65493e8105c_3.subject = .yes ∧
      (∃ a ∈ check_c65493e8105c_3.actions, documented check_c65493e8105c_3 e a = true) ∧
      ∀ a ∈ check_c65493e8105c_3.actions, e.applicable a = .no ∨ documented check_c65493e8105c_3 e a = true :=
  complete_iff check_c65493e8105c_3 e
set_option maxRecDepth 4096 in
example : tests check_c65493e8105c_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第四条（节选）　科协应当依法行使民主权利，反映科学技术工作者的意见和要求，维护科学技术工作者的合法权益，为科学技术工作者服务。
同一义务下的连续要求记录
-/
def check_c65493e8105c_4 : Rule :=
  ⟨"科协", ["依法行使民主权利", "反映科学技术工作者的意见和要求", "维护科学技术工作者的合法权益", "为科学技术工作者服务"]⟩
theorem rule_c65493e8105c_4 (e : Evidence) :
    complete check_c65493e8105c_4 e = true ↔ e.sameCase = true ∧ e.context check_c65493e8105c_4.subject = .yes ∧
      (∃ a ∈ check_c65493e8105c_4.actions, documented check_c65493e8105c_4 e a = true) ∧
      ∀ a ∈ check_c65493e8105c_4.actions, e.applicable a = .no ∨ documented check_c65493e8105c_4 e a = true :=
  complete_iff check_c65493e8105c_4 e
set_option maxRecDepth 4096 in
example : tests check_c65493e8105c_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第四条（节选）　合作区应当为国内外投资者提供良好的投资环境和工作、生活条件，为兴办企业提供必要的基础设施和公共设施。
同一义务下的连续要求记录
-/
def check_dbb87c3a9025_4 : Rule :=
  ⟨"合作区", ["为国内外投资者提供良好的投资环境和工作、生活条件", "为兴办企业提供必要的基础设施和公共设施"]⟩
theorem rule_dbb87c3a9025_4 (e : Evidence) :
    complete check_dbb87c3a9025_4 e = true ↔ e.sameCase = true ∧ e.context check_dbb87c3a9025_4.subject = .yes ∧
      (∃ a ∈ check_dbb87c3a9025_4.actions, documented check_dbb87c3a9025_4 e a = true) ∧
      ∀ a ∈ check_dbb87c3a9025_4.actions, e.applicable a = .no ∨ documented check_dbb87c3a9025_4 e a = true :=
  complete_iff check_dbb87c3a9025_4 e
set_option maxRecDepth 4096 in
example : tests check_dbb87c3a9025_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
