import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第三十三条（节选）　住宅项目达到配建规模要求的，建设单位应当在住宅建设项目施工现场和房屋销售现场，公示配建幼儿园的办园性质、规模和标准、开工和竣工日期等信息，按照建设工程规划许可证的规定进行建设。
条件履责分支核对
-/
def check_0262f14c67f1_33 : Rule := ⟨"住宅项目达到配建规模要求的", .caseFact, "建设单位", .duty, "在住宅建设项目施工现场和房屋销售现场，公示配建幼儿园的办园性质、规模和标准、开工和竣工日期等信息，按照建设工程规划许可证的规定进行建设"⟩
theorem rule_0262f14c67f1_33 (e : Evidence) :
    favorable (review check_0262f14c67f1_33 e) ↔ supported check_0262f14c67f1_33 e :=
  review_iff check_0262f14c67f1_33 e
example : tests check_0262f14c67f1_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第十一条（节选）　规划未经核实或者核实未通过的，建设单位不得组织竣工验收。
条件禁令分支核对
-/
def check_2a31c16b0e0b_11 : Rule := ⟨"规划未经核实或者核实未通过的", .caseFact, "建设单位", .ban, "组织竣工验收"⟩
theorem rule_2a31c16b0e0b_11 (e : Evidence) :
    favorable (review check_2a31c16b0e0b_11 e) ↔ supported check_2a31c16b0e0b_11 e :=
  review_iff check_2a31c16b0e0b_11 e
example : tests check_2a31c16b0e0b_11 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第十条（节选）　严格控制切坡建设住房，确因用地困难需要切坡的，应当在乡(镇)人民政府以及其他相关部门的指导下，按照有关技术规范做好坡体防护，确保自建房安全。
条件履责分支核对
-/
def check_c6a002628e8d_10 : Rule := ⟨"严格控制切坡建设住房，确因用地困难需要切坡的", .caseFact, "", .duty, "在乡(镇)人民政府以及其他相关部门的指导下，按照有关技术规范做好坡体防护，确保自建房安全"⟩
theorem rule_c6a002628e8d_10 (e : Evidence) :
    favorable (review check_c6a002628e8d_10 e) ↔ supported check_c6a002628e8d_10 e :=
  review_iff check_c6a002628e8d_10 e
example : tests check_c6a002628e8d_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第二十一条（节选）　建房人在农村自建房项目开工前，应当确定设计图，与施工方、监理方签订书面合同，约定房屋保修期限和相关责任。
事前履责分支核对
-/
def check_c6a002628e8d_21 : Rule := ⟨"建房人在农村自建房项目开工前", .before, "", .duty, "确定设计图，与施工方、监理方签订书面合同，约定房屋保修期限和相关责任"⟩
theorem rule_c6a002628e8d_21 (e : Evidence) :
    favorable (review check_c6a002628e8d_21 e) ↔ supported check_c6a002628e8d_21 e :=
  review_iff check_c6a002628e8d_21 e
example : tests check_c6a002628e8d_21 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第二十四条（节选）　因交通事故或者其他原因损坏城市照明设施的，有关责任人应当妥善保护事故现场、防止事故扩大，立即通知相关部门和城市照明主管部门，并依法进行赔偿。
条件履责分支核对
-/
def check_d4a65dce4aa6_24 : Rule := ⟨"因交通事故或者其他原因损坏城市照明设施的", .caseFact, "有关责任人", .duty, "妥善保护事故现场、防止事故扩大，立即通知相关部门和城市照明主管部门，并依法进行赔偿"⟩
theorem rule_d4a65dce4aa6_24 (e : Evidence) :
    favorable (review check_d4a65dce4aa6_24 e) ↔ supported check_d4a65dce4aa6_24 e :=
  review_iff check_d4a65dce4aa6_24 e
example : tests check_d4a65dce4aa6_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第二十二条（节选）　钢铁、石油、有色金属、电力、焦化、建材、化工等企业生产过程中排放粉尘、硫化物和氮氧化物的，应当采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施。
条件履责分支核对
-/
def check_7d1c0d672e3e_22 : Rule := ⟨"钢铁、石油、有色金属、电力、焦化、建材、化工等企业生产过程中排放粉尘、硫化物和氮氧化物的", .caseFact, "", .duty, "采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施"⟩
theorem rule_7d1c0d672e3e_22 (e : Evidence) :
    favorable (review check_7d1c0d672e3e_22 e) ↔ supported check_7d1c0d672e3e_22 e :=
  review_iff check_7d1c0d672e3e_22 e
example : tests check_7d1c0d672e3e_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第五十九条（节选）　行政主管部门在查处、纠正不文明行为时，应当坚持惩处与教育相结合，教育公民、法人、其他组织遵守文明行为规范。
当时履责分支核对
-/
def check_44829883b391_59 : Rule := ⟨"行政主管部门在查处、纠正不文明行为时", .atEvent, "", .duty, "坚持惩处与教育相结合，教育公民、法人、其他组织遵守文明行为规范"⟩
theorem rule_44829883b391_59 (e : Evidence) :
    favorable (review check_44829883b391_59 e) ↔ supported check_44829883b391_59 e :=
  review_iff check_44829883b391_59 e
example : tests check_44829883b391_59 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第四十条（节选）　因见义勇为引起诉讼或者其他纠纷，本人或者其亲属请求法律援助且符合法律援助条件的，法律援助机构应当提供法律援助。
条件履责分支核对
-/
def check_510a1c28f8af_40 : Rule := ⟨"因见义勇为引起诉讼或者其他纠纷，本人或者其亲属请求法律援助且符合法律援助条件的", .caseFact, "法律援助机构", .duty, "提供法律援助"⟩
theorem rule_510a1c28f8af_40 (e : Evidence) :
    favorable (review check_510a1c28f8af_40 e) ↔ supported check_510a1c28f8af_40 e :=
  review_iff check_510a1c28f8af_40 e
example : tests check_510a1c28f8af_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
