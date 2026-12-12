import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第三十九条（节选）　拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前，市人民代表大会常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_f406f8e72cc4_39 : Rule := ⟨"拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "市人民代表大会常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_f406f8e72cc4_39 (e : Evidence) :
    favorable (review check_f406f8e72cc4_39 e) ↔ supported check_f406f8e72cc4_39 e :=
  review_iff check_f406f8e72cc4_39 e
example : tests check_f406f8e72cc4_39 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第五十八条（节选）　国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与市的其他地方性法规不协调，或者不适应新的形势要求的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议。
条件授权分支核对
-/
def check_f406f8e72cc4_58 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与市的其他地方性法规不协调，或者不适应新的形势要求的", .caseFact, "", .permission, "向市人民代表大会常务委员会提出修改和废止的意见、建议"⟩
theorem rule_f406f8e72cc4_58 (e : Evidence) :
    favorable (review check_f406f8e72cc4_58 e) ↔ supported check_f406f8e72cc4_58 e :=
  review_iff check_f406f8e72cc4_58 e
example : tests check_f406f8e72cc4_58 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第二十四条（节选）　对于造成保护区环境污染、生态破坏的行为，法律规定的机关和有关组织依法提起环境公益诉讼的，保护区管理机构和有关部门应当予以支持。
条件履责分支核对
-/
def check_8ea69aa23dd1_24 : Rule := ⟨"对于造成保护区环境污染、生态破坏的行为，法律规定的机关和有关组织依法提起环境公益诉讼的", .caseFact, "保护区管理机构和有关部门", .duty, "予以支持"⟩
theorem rule_8ea69aa23dd1_24 (e : Evidence) :
    favorable (review check_8ea69aa23dd1_24 e) ↔ supported check_8ea69aa23dd1_24 e :=
  review_iff check_8ea69aa23dd1_24 e
example : tests check_8ea69aa23dd1_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第八条（节选）　申请从事巡游车经营的，应当先取得营运权，签订营运权使用合同，按照国家和省的规定向市、县交通运输主管部门申请办理巡游车经营许可。
条件履责分支核对
-/
def check_f6201bbfb285_8 : Rule := ⟨"申请从事巡游车经营的", .caseFact, "", .duty, "先取得营运权，签订营运权使用合同，按照国家和省的规定向市、县交通运输主管部门申请办理巡游车经营许可"⟩
theorem rule_f6201bbfb285_8 (e : Evidence) :
    favorable (review check_f6201bbfb285_8 e) ↔ supported check_f6201bbfb285_8 e :=
  review_iff check_f6201bbfb285_8 e
example : tests check_f6201bbfb285_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第九条（节选）　申请从事网约车平台经营的，应当符合国家规定的条件，具备线上、线下服务能力，向市、县交通运输主管部门申请办理网约车经营许可证。
条件履责分支核对
-/
def check_f6201bbfb285_9 : Rule := ⟨"申请从事网约车平台经营的", .caseFact, "", .duty, "符合国家规定的条件，具备线上、线下服务能力，向市、县交通运输主管部门申请办理网约车经营许可证"⟩
theorem rule_f6201bbfb285_9 (e : Evidence) :
    favorable (review check_f6201bbfb285_9 e) ↔ supported check_f6201bbfb285_9 e :=
  review_iff check_f6201bbfb285_9 e
example : tests check_f6201bbfb285_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第二十三条（节选）　电梯使用年限超过十五年且运行故障率高，需要继续使用的，电梯使用单位应当委托电梯检验、检测机构按照安全技术规范的要求开展安全评估，并根据评估结论确定是否继续使用电梯或者对电梯进行修理、改造、更新。
条件履责分支核对
-/
def check_c08b5b96b71b_23 : Rule := ⟨"电梯使用年限超过十五年且运行故障率高，需要继续使用的", .caseFact, "电梯使用单位", .duty, "委托电梯检验、检测机构按照安全技术规范的要求开展安全评估，并根据评估结论确定是否继续使用电梯或者对电梯进行修理、改造、更新"⟩
theorem rule_c08b5b96b71b_23 (e : Evidence) :
    favorable (review check_c08b5b96b71b_23 e) ↔ supported check_c08b5b96b71b_23 e :=
  review_iff check_c08b5b96b71b_23 e
example : tests check_c08b5b96b71b_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
