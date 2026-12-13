import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第六条（节选）　本市各级人民政府或者卫生健康部门对在人口与计划生育工作中做出成绩的机关、企业事业单位、社会团体、其他组织和公民给予表彰和奖励。
明示公共机构与工作事项核对
-/
def check_5640cfd8d364_6 : Rule :=
  ⟨"本市各级人民政府或者卫生健康部门", "对在人口与计划生育工作中做出成绩的机关、企业事业单位、社会团体、其他组织和公民给予表彰和奖励", .responsible⟩
theorem rule_5640cfd8d364_6 (e : Evidence) :
    review check_5640cfd8d364_6 e = finding check_5640cfd8d364_6.role true ↔ e.sameCase = true ∧
    e.identity check_5640cfd8d364_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5640cfd8d364_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5640cfd8d364_6.office check_5640cfd8d364_6.remit = .yes :=
  seen_iff check_5640cfd8d364_6 e
example : tests check_5640cfd8d364_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第四十九条（节选）　常务委员会决定任命的国家工作人员，在依照法定程序产生后，公开进行宪法宣誓。
明示公共机构与工作事项核对
-/
def check_69b9fa6a7fff_49 : Rule :=
  ⟨"常务委员会", "决定任命的国家工作人员，在依照法定程序产生后，公开进行宪法宣誓", .responsible⟩
theorem rule_69b9fa6a7fff_49 (e : Evidence) :
    review check_69b9fa6a7fff_49 e = finding check_69b9fa6a7fff_49.role true ↔ e.sameCase = true ∧
    e.identity check_69b9fa6a7fff_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_69b9fa6a7fff_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_69b9fa6a7fff_49.office check_69b9fa6a7fff_49.remit = .yes :=
  seen_iff check_69b9fa6a7fff_49 e
example : tests check_69b9fa6a7fff_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第十条（节选）　市人民代表大会常务委员会指导本市区、乡、民族乡、镇人民代表大会代表的选举工作。
明示公共机构与工作事项核对
-/
def check_ca5e1d356da0_10 : Rule :=
  ⟨"市人民代表大会常务委员会", "指导本市区、乡、民族乡、镇人民代表大会代表的选举工作", .responsible⟩
theorem rule_ca5e1d356da0_10 (e : Evidence) :
    review check_ca5e1d356da0_10 e = finding check_ca5e1d356da0_10.role true ↔ e.sameCase = true ∧
    e.identity check_ca5e1d356da0_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ca5e1d356da0_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ca5e1d356da0_10.office check_ca5e1d356da0_10.remit = .yes :=
  seen_iff check_ca5e1d356da0_10 e
example : tests check_ca5e1d356da0_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第五十七条（节选）　区人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_ca5e1d356da0_57 : Rule :=
  ⟨"区人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_ca5e1d356da0_57 (e : Evidence) :
    review check_ca5e1d356da0_57 e = finding check_ca5e1d356da0_57.role true ↔ e.sameCase = true ∧
    e.identity check_ca5e1d356da0_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ca5e1d356da0_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ca5e1d356da0_57.office check_ca5e1d356da0_57.remit = .yes :=
  seen_iff check_ca5e1d356da0_57 e
example : tests check_ca5e1d356da0_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第三条（节选）　本市各级人民代表大会常务委员会依法开展备案审查工作，坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，实行有件必备、有备必审、有错必纠，切实保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
明示公共机构与工作事项核对
-/
def check_7b82e8237dfb_3 : Rule :=
  ⟨"本市各级人民代表大会常务委员会", "依法开展备案审查工作，坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，实行有件必备、有备必审、有错必纠，切实保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一", .responsible⟩
theorem rule_7b82e8237dfb_3 (e : Evidence) :
    review check_7b82e8237dfb_3 e = finding check_7b82e8237dfb_3.role true ↔ e.sameCase = true ∧
    e.identity check_7b82e8237dfb_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7b82e8237dfb_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7b82e8237dfb_3.office check_7b82e8237dfb_3.remit = .yes :=
  seen_iff check_7b82e8237dfb_3 e
example : tests check_7b82e8237dfb_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第十一条（节选）　市文化和旅游部门会同市政府外事、交通、卫生健康、商务、园林绿化等部门加强外语版旅游公共信息发布和咨询平台建设，提供有关景区、交通、气象、餐饮、住宿、安全风险、医疗急救、旅游者流量和服务质量等信息。
明示公共机构与工作事项核对
-/
def check_e7e0c051a5c6_11 : Rule :=
  ⟨"市文化和旅游部门", "会同市政府外事、交通、卫生健康、商务、园林绿化等部门加强外语版旅游公共信息发布和咨询平台建设，提供有关景区、交通、气象、餐饮、住宿、安全风险、医疗急救、旅游者流量和服务质量等信息", .responsible⟩
theorem rule_e7e0c051a5c6_11 (e : Evidence) :
    review check_e7e0c051a5c6_11 e = finding check_e7e0c051a5c6_11.role true ↔ e.sameCase = true ∧
    e.identity check_e7e0c051a5c6_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7e0c051a5c6_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7e0c051a5c6_11.office check_e7e0c051a5c6_11.remit = .yes :=
  seen_iff check_e7e0c051a5c6_11 e
example : tests check_e7e0c051a5c6_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第七条（节选）　市人民政府对本市的大气污染防治工作负总责，区和乡镇人民政府在各自辖区范围内承担相应责任。
明示公共机构与工作事项核对
-/
def check_070b03337fb1_7 : Rule :=
  ⟨"市人民政府", "对本市的大气污染防治工作负总责，区和乡镇人民政府在各自辖区范围内承担相应责任", .responsible⟩
theorem rule_070b03337fb1_7 (e : Evidence) :
    review check_070b03337fb1_7 e = finding check_070b03337fb1_7.role true ↔ e.sameCase = true ∧
    e.identity check_070b03337fb1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_070b03337fb1_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_070b03337fb1_7.office check_070b03337fb1_7.remit = .yes :=
  seen_iff check_070b03337fb1_7 e
example : tests check_070b03337fb1_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第十八条（节选）　市发展改革部门建立统一的节能公共服务网站，公布节能政策法规、节能服务机构名录，宣传节能知识，介绍节能技术和产品，披露违反节能法律、法规行为的信息，促进节能信息资源共享。
明示公共机构与工作事项核对
-/
def check_5f0023bddd78_18 : Rule :=
  ⟨"市发展改革部门", "建立统一的节能公共服务网站，公布节能政策法规、节能服务机构名录，宣传节能知识，介绍节能技术和产品，披露违反节能法律、法规行为的信息，促进节能信息资源共享", .responsible⟩
theorem rule_5f0023bddd78_18 (e : Evidence) :
    review check_5f0023bddd78_18 e = finding check_5f0023bddd78_18.role true ↔ e.sameCase = true ∧
    e.identity check_5f0023bddd78_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f0023bddd78_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f0023bddd78_18.office check_5f0023bddd78_18.remit = .yes :=
  seen_iff check_5f0023bddd78_18 e
example : tests check_5f0023bddd78_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第十九条（节选）　市、区审计机关分别在市长、区长和上一级审计机关的领导下，对本级预算执行情况、决算草案以及其他财政收支情况进行审计监督，向本级人民政府和上一级审计机关提出审计结果报告。
明示公共机构与工作事项核对
-/
def check_acffbde165ae_19 : Rule :=
  ⟨"市、区审计机关", "分别在市长、区长和上一级审计机关的领导下，对本级预算执行情况、决算草案以及其他财政收支情况进行审计监督，向本级人民政府和上一级审计机关提出审计结果报告", .responsible⟩
theorem rule_acffbde165ae_19 (e : Evidence) :
    review check_acffbde165ae_19 e = finding check_acffbde165ae_19.role true ↔ e.sameCase = true ∧
    e.identity check_acffbde165ae_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_acffbde165ae_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_acffbde165ae_19.office check_acffbde165ae_19.remit = .yes :=
  seen_iff check_acffbde165ae_19 e
example : tests check_acffbde165ae_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第三十九条（节选）　市文物部门会同规划和自然资源、住房城乡建设、消防监管等部门制定本市不可移动文物修缮的消防规范和监管措施。
明示公共机构与工作事项核对
-/
def check_e9ae54ac125c_39 : Rule :=
  ⟨"市文物部门", "会同规划和自然资源、住房城乡建设、消防监管等部门制定本市不可移动文物修缮的消防规范和监管措施", .responsible⟩
theorem rule_e9ae54ac125c_39 (e : Evidence) :
    review check_e9ae54ac125c_39 e = finding check_e9ae54ac125c_39.role true ↔ e.sameCase = true ∧
    e.identity check_e9ae54ac125c_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e9ae54ac125c_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e9ae54ac125c_39.office check_e9ae54ac125c_39.remit = .yes :=
  seen_iff check_e9ae54ac125c_39 e
example : tests check_e9ae54ac125c_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第九条（节选）　街道办事处、乡镇人民政府根据市人民政府确定的行政执法事项清单，依法行使行政执法权，建立综合执法工作机制，加强对住宅小区内违法行为的巡查、检查和处理。
明示公共机构与工作事项核对
-/
def check_f6387d871123_9 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "根据市人民政府确定的行政执法事项清单，依法行使行政执法权，建立综合执法工作机制，加强对住宅小区内违法行为的巡查、检查和处理", .responsible⟩
theorem rule_f6387d871123_9 (e : Evidence) :
    review check_f6387d871123_9 e = finding check_f6387d871123_9.role true ↔ e.sameCase = true ∧
    e.identity check_f6387d871123_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f6387d871123_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f6387d871123_9.office check_f6387d871123_9.remit = .yes :=
  seen_iff check_f6387d871123_9 e
example : tests check_f6387d871123_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第二十三条（节选）　市交通部门会同市经济和信息化、公安机关交通管理等部门，根据本市道路承载能力等实际情况，分阶段、按区域开放重点应用场景，确定相关应用场景车辆的总量，制定并组织实施相关场景落地计划。
明示公共机构与工作事项核对
-/
def check_ef82b6b0f7fb_23 : Rule :=
  ⟨"市交通部门", "会同市经济和信息化、公安机关交通管理等部门，根据本市道路承载能力等实际情况，分阶段、按区域开放重点应用场景，确定相关应用场景车辆的总量，制定并组织实施相关场景落地计划", .responsible⟩
theorem rule_ef82b6b0f7fb_23 (e : Evidence) :
    review check_ef82b6b0f7fb_23 e = finding check_ef82b6b0f7fb_23.role true ↔ e.sameCase = true ∧
    e.identity check_ef82b6b0f7fb_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef82b6b0f7fb_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef82b6b0f7fb_23.office check_ef82b6b0f7fb_23.remit = .yes :=
  seen_iff check_ef82b6b0f7fb_23 e
example : tests check_ef82b6b0f7fb_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第三十一条（节选）　街道办事处指导居民委员会通过社区议事厅等形式，组织社区单位和居民等对涉及切身利益、关系社区发展的公共事务进行沟通和协商，共同解决社区治理问题。
明示公共机构与工作事项核对
-/
def check_bb64a57ec8c1_31 : Rule :=
  ⟨"街道办事处", "指导居民委员会通过社区议事厅等形式，组织社区单位和居民等对涉及切身利益、关系社区发展的公共事务进行沟通和协商，共同解决社区治理问题", .responsible⟩
theorem rule_bb64a57ec8c1_31 (e : Evidence) :
    review check_bb64a57ec8c1_31 e = finding check_bb64a57ec8c1_31.role true ↔ e.sameCase = true ∧
    e.identity check_bb64a57ec8c1_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb64a57ec8c1_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb64a57ec8c1_31.office check_bb64a57ec8c1_31.remit = .yes :=
  seen_iff check_bb64a57ec8c1_31 e
example : tests check_bb64a57ec8c1_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第三十一条（节选）　市交通部门会同公安机关交通管理部门组织制定城市道路空间非机动车停车设施设置规范和标准。
明示公共机构与工作事项核对
-/
def check_3b6d4c5db074_31 : Rule :=
  ⟨"市交通部门", "会同公安机关交通管理部门组织制定城市道路空间非机动车停车设施设置规范和标准", .responsible⟩
theorem rule_3b6d4c5db074_31 (e : Evidence) :
    review check_3b6d4c5db074_31 e = finding check_3b6d4c5db074_31.role true ↔ e.sameCase = true ∧
    e.identity check_3b6d4c5db074_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3b6d4c5db074_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3b6d4c5db074_31.office check_3b6d4c5db074_31.remit = .yes :=
  seen_iff check_3b6d4c5db074_31 e
example : tests check_3b6d4c5db074_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
