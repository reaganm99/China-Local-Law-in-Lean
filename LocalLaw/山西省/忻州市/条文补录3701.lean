import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第十二条（节选）　常务委员会举行会议的七日前，常务委员会办事机构应当将有关事项通知常务委员会组成人员和列席会议的人员；
事前履责分支核对
-/
def check_8c9aadab148a_12 : Rule := ⟨"常务委员会举行会议的七日前", .before, "常务委员会办事机构", .duty, "将有关事项通知常务委员会组成人员和列席会议的人员"⟩
theorem rule_8c9aadab148a_12 (e : Evidence) :
    favorable (review check_8c9aadab148a_12 e) ↔ supported check_8c9aadab148a_12 e :=
  review_iff check_8c9aadab148a_12 e
example : tests check_8c9aadab148a_12 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第四十条（节选）　常务委员会分组会议对议案、报告进行审议时，有关部门或者单位应当派人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_8c9aadab148a_40 : Rule := ⟨"常务委员会分组会议对议案、报告进行审议时", .atEvent, "有关部门或者单位", .duty, "派人到会，听取意见，回答询问"⟩
theorem rule_8c9aadab148a_40 (e : Evidence) :
    favorable (review check_8c9aadab148a_40 e) ↔ supported check_8c9aadab148a_40 e :=
  review_iff check_8c9aadab148a_40 e
example : tests check_8c9aadab148a_40 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第四十八条（节选）　代表大会选举或者通过的市级国家机关组成人员，依照法定程序产生后，应当进行宪法宣誓。
事后履责分支核对
-/
def check_7984eee300de_48 : Rule := ⟨"代表大会选举或者通过的市级国家机关组成人员，依照法定程序产生后", .after, "", .duty, "进行宪法宣誓"⟩
theorem rule_7984eee300de_48 (e : Evidence) :
    favorable (review check_7984eee300de_48 e) ↔ supported check_7984eee300de_48 e :=
  review_iff check_7984eee300de_48 e
example : tests check_7984eee300de_48 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第九条（节选）　确因用地困难需要切坡的，应当在乡（镇）人民政府、街道办事处指导下，按照有关技术规范做好坡体防护，确保建房安全。
条件履责分支核对
-/
def check_43854c23a3e5_9 : Rule := ⟨"确因用地困难需要切坡的", .caseFact, "", .duty, "在乡（镇）人民政府、街道办事处指导下，按照有关技术规范做好坡体防护，确保建房安全"⟩
theorem rule_43854c23a3e5_9 (e : Evidence) :
    favorable (review check_43854c23a3e5_9 e) ↔ supported check_43854c23a3e5_9 e :=
  review_iff check_43854c23a3e5_9 e
example : tests check_43854c23a3e5_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第十七条（节选）　建房人在农村自建房屋项目开工前，应当确定设计图，与施工方签订书面合同，约定房屋保修期限和相关责任。
事前履责分支核对
-/
def check_43854c23a3e5_17 : Rule := ⟨"建房人在农村自建房屋项目开工前", .before, "", .duty, "确定设计图，与施工方签订书面合同，约定房屋保修期限和相关责任"⟩
theorem rule_43854c23a3e5_17 (e : Evidence) :
    favorable (review check_43854c23a3e5_17 e) ↔ supported check_43854c23a3e5_17 e :=
  review_iff check_43854c23a3e5_17 e
example : tests check_43854c23a3e5_17 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第三条（节选）　立法权限内规定本市特别重大事项的，规范代表大会活动的，规定代表履行职务的，应当由市人民代表大会通过。
条件履责分支核对
-/
def check_d7404f1a78c8_3 : Rule := ⟨"立法权限内规定本市特别重大事项的，规范代表大会活动的，规定代表履行职务的", .caseFact, "", .duty, "由市人民代表大会通过"⟩
theorem rule_d7404f1a78c8_3 (e : Evidence) :
    favorable (review check_d7404f1a78c8_3 e) ↔ supported check_d7404f1a78c8_3 e :=
  review_iff check_d7404f1a78c8_3 e
example : tests check_d7404f1a78c8_3 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
