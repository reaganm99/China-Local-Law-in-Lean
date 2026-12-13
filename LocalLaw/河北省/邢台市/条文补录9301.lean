import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第十九条（节选）　邢台历史文化名城保护实行保护责任人制度，保护责任人按照下列规定确定：（一）历史文化名镇、名村、街区的保护责任人为所在地的县级人民政府；（二）历史建筑的保护责任人为所有权人，所有权人下落不明或者权属不清的，使用人为保护责任人；（三）保护对象单独设立保护管理单位的，该单位为保护责任人；（四）保护对象跨辖区的，由共同上一级人民政府指定保护责任人。
按项核对办理规定
-/
def check_30d470be526d_19 : Rule :=
  ⟨"邢台历史文化名城保护实行保护责任人制度，保护责任人按照下列规定确定：", .standard, ["历史文化名镇、名村、街区的保护责任人为所在地的县级人民政府", "历史建筑的保护责任人为所有权人，所有权人下落不明或者权属不清的，使用人为保护责任人", "保护对象单独设立保护管理单位的，该单位为保护责任人", "保护对象跨辖区的，由共同上一级人民政府指定保护责任人"]⟩
theorem rule_30d470be526d_19 (i : Nat) (e : Evidence) :
    review check_30d470be526d_19 i e = positive check_30d470be526d_19.mode ↔
    e.scope check_30d470be526d_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_30d470be526d_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_30d470be526d_19 i e
example : tests check_30d470be526d_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第五条（节选）　市人民代表大会及其常务委员会根据本行政区域的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：（一）为执行法律、行政法规和本省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的；（二）属于地方性事务需要制定地方性法规的；（三）除《中华人民共和国立法法》规定的只能制定法律的事项外，国家尚未制定法律或者行政法规，需要根据本行政区域的具体情况和实际需要，先行制定地方性法规的。
按项核对地方立法事项
-/
def check_fa1053320658_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本行政区域的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和本省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的", "属于地方性事务需要制定地方性法规的", "除《中华人民共和国立法法》规定的只能制定法律的事项外，国家尚未制定法律或者行政法规，需要根据本行政区域的具体情况和实际需要，先行制定地方性法规的"]⟩
theorem rule_fa1053320658_5 (i : Nat) (e : Evidence) :
    review check_fa1053320658_5 i e = positive check_fa1053320658_5.mode ↔
    e.scope check_fa1053320658_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa1053320658_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fa1053320658_5 i e
example : tests check_fa1053320658_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第二十六条（节选）　有关国家机关以及法律、法规授权具有管理公共事务职能的组织等在法定权限范围内，就相关联的事项，可以对失信主体依法采取以下惩戒措施：（一）在办理行政许可过程中，根据实际情况限制其享受信用承诺等便利化措施；（二）在公共资源交易中，给予信用减分、降低信用等级；（三）在日常监管中，列为重点监管对象，增加监管频次，加强现场检查；（四）在财政资金资助等政策扶持中，作相应限制;（五）法律、行政法规和国家有关规定明确的其他惩戒措施。
按项核对可选方式
-/
def check_14e16e130e0d_26 : Rule :=
  ⟨"有关国家机关以及法律、法规授权具有管理公共事务职能的组织等在法定权限范围内，就相关联的事项，可以对失信主体依法采取以下惩戒措施：", .option, ["在办理行政许可过程中，根据实际情况限制其享受信用承诺等便利化措施", "在公共资源交易中，给予信用减分、降低信用等级", "在日常监管中，列为重点监管对象，增加监管频次，加强现场检查", "在财政资金资助等政策扶持中，作相应限制", "法律、行政法规和国家有关规定明确的其他惩戒措施"]⟩
theorem rule_14e16e130e0d_26 (i : Nat) (e : Evidence) :
    review check_14e16e130e0d_26 i e = positive check_14e16e130e0d_26.mode ↔
    e.scope check_14e16e130e0d_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14e16e130e0d_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14e16e130e0d_26 i e
example : tests check_14e16e130e0d_26 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第二十七条（节选）　对列入严重失信主体名单的信用主体，有关国家机关以及法律、法规授权具有管理公共事务职能的组织等应当严格依照法律、行政法规和国家有关规定，就相关联的事项采取下列惩戒措施：（一）限制进入特殊市场；（二）限制进入特定行业；（三）限制相关任职资格；（四）限制申请财政性资金项目；（五）限制享受优惠政策和便利措施；（六）限制参加评先评优；（七）法律、行政法规和国家规定的其他惩戒措施。
按项核对办理要求
-/
def check_14e16e130e0d_27 : Rule :=
  ⟨"对列入严重失信主体名单的信用主体，有关国家机关以及法律、法规授权具有管理公共事务职能的组织等应当严格依照法律、行政法规和国家有关规定，就相关联的事项采取下列惩戒措施：", .duty, ["限制进入特殊市场", "限制进入特定行业", "限制相关任职资格", "限制申请财政性资金项目", "限制享受优惠政策和便利措施", "限制参加评先评优", "法律、行政法规和国家规定的其他惩戒措施"]⟩
theorem rule_14e16e130e0d_27 (i : Nat) (e : Evidence) :
    review check_14e16e130e0d_27 i e = positive check_14e16e130e0d_27.mode ↔
    e.scope check_14e16e130e0d_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14e16e130e0d_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14e16e130e0d_27 i e
example : tests check_14e16e130e0d_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第三十二条（节选）　市人民政府应当就下列事项推动本市与邯郸、保定、唐山、石家庄等市的沟通协调和交流合作：（一）搭建陶瓷企业交流合作平台，推进陶瓷产品质量、原料、器型、色彩等标准化建设；（二）支持建立陶瓷产业联盟，研究制定区域性陶瓷产业发展规划，协同开展品牌建设、技艺传承、产业融合、创新发展等活动；（三）协同开展陶瓷文化研究和传播，支持相关企业、行业协会、博物馆等联合举办陶瓷艺术展、研讨会、技能竞赛等活动，设计打造精品陶瓷文化旅游线路，推动陶瓷文化旅游带建设；（四）推动高等学校、职业学校、科研机构与企业合作开展相关人才培养、技术创新和产业化协作；（五）其他应当依法开展区域协作的事项。
按项核对办理要求
-/
def check_fe77a4f81f68_32 : Rule :=
  ⟨"市人民政府应当就下列事项推动本市与邯郸、保定、唐山、石家庄等市的沟通协调和交流合作：", .duty, ["搭建陶瓷企业交流合作平台，推进陶瓷产品质量、原料、器型、色彩等标准化建设", "支持建立陶瓷产业联盟，研究制定区域性陶瓷产业发展规划，协同开展品牌建设、技艺传承、产业融合、创新发展等活动", "协同开展陶瓷文化研究和传播，支持相关企业、行业协会、博物馆等联合举办陶瓷艺术展、研讨会、技能竞赛等活动，设计打造精品陶瓷文化旅游线路，推动陶瓷文化旅游带建设", "推动高等学校、职业学校、科研机构与企业合作开展相关人才培养、技术创新和产业化协作", "其他应当依法开展区域协作的事项"]⟩
theorem rule_fe77a4f81f68_32 (i : Nat) (e : Evidence) :
    review check_fe77a4f81f68_32 i e = positive check_fe77a4f81f68_32.mode ↔
    e.scope check_fe77a4f81f68_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe77a4f81f68_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fe77a4f81f68_32 i e
example : tests check_fe77a4f81f68_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
