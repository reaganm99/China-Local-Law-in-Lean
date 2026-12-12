import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第三十五条（节选）　涉及公共利益和公众权益的农村人居环境治理重大决策或者可能对农村人居环境产生重大影响的建设项目，在作出决策或者项目立项前，应当采取听证、论证、风险评估、专家咨询和社会公示等措施，听取公众意见，接受群众监督。
事前履责分支核对
-/
def check_863980df5f08_35 : Rule := ⟨"涉及公共利益和公众权益的农村人居环境治理重大决策或者可能对农村人居环境产生重大影响的建设项目，在作出决策或者项目立项前", .before, "", .duty, "采取听证、论证、风险评估、专家咨询和社会公示等措施，听取公众意见，接受群众监督"⟩
theorem rule_863980df5f08_35 (e : Evidence) :
    favorable (review check_863980df5f08_35 e) ↔ supported check_863980df5f08_35 e :=
  review_iff check_863980df5f08_35 e
example : tests check_863980df5f08_35 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第十九条（节选）　交通、水利、通信、管网设施等大型基础设施建设项目需要利用农村公路作为施工便道使用的，建设单位应当与有关县（市、区）人民政府交通运输主管部门、乡镇人民政府签订协议，并征求有关村民委员会的意见，落实公路安全保护、环境保护措施。
条件履责分支核对
-/
def check_3fee6be7c462_19 : Rule := ⟨"交通、水利、通信、管网设施等大型基础设施建设项目需要利用农村公路作为施工便道使用的", .caseFact, "建设单位", .duty, "与有关县（市、区）人民政府交通运输主管部门、乡镇人民政府签订协议，并征求有关村民委员会的意见，落实公路安全保护、环境保护措施"⟩
theorem rule_3fee6be7c462_19 (e : Evidence) :
    favorable (review check_3fee6be7c462_19 e) ↔ supported check_3fee6be7c462_19 e :=
  review_iff check_3fee6be7c462_19 e
example : tests check_3fee6be7c462_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第十六条（节选）　建（构）筑物临街一侧需要设置隔离设施的，应当采用透景围墙或者栅栏、绿篱、花坛（池）、草坪等形式，并保持整洁、美观。
条件履责分支核对
-/
def check_7b42560fa6aa_16 : Rule := ⟨"建（构）筑物临街一侧需要设置隔离设施的", .caseFact, "", .duty, "采用透景围墙或者栅栏、绿篱、花坛（池）、草坪等形式，并保持整洁、美观"⟩
theorem rule_7b42560fa6aa_16 (e : Evidence) :
    favorable (review check_7b42560fa6aa_16 e) ↔ supported check_7b42560fa6aa_16 e :=
  review_iff check_7b42560fa6aa_16 e
example : tests check_7b42560fa6aa_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第三十四条（节选）　志愿者因提供志愿服务受伤、致残或者死亡，符合见义勇为人员确认、工伤认定、烈士评定条件的，市、县（市、区）人民政府和有关部门应当依照法律、法规的规定及时予以确认、认定、评定，并落实相应待遇。
条件履责分支核对
-/
def check_17ad3fe628fc_34 : Rule := ⟨"志愿者因提供志愿服务受伤、致残或者死亡，符合见义勇为人员确认、工伤认定、烈士评定条件的", .caseFact, "市、县（市、区）人民政府和有关部门", .duty, "依照法律、法规的规定及时予以确认、认定、评定，并落实相应待遇"⟩
theorem rule_17ad3fe628fc_34 (e : Evidence) :
    favorable (review check_17ad3fe628fc_34 e) ↔ supported check_17ad3fe628fc_34 e :=
  review_iff check_17ad3fe628fc_34 e
example : tests check_17ad3fe628fc_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
