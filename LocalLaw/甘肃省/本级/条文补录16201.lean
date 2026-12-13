import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第十三条（节选）　省人民政府公安机关会同同级机构编制、财政、人力资源和社会保障等部门，按照合理控制规模、提高质量、倾斜基层的原则，制定全省公安机关警务辅助人员额度管理办法，报省人民政府批准后实施。
分句明示机构与承办事项
-/
def check_0038ef84349d_13 : Rule :=
  ⟨"省人民政府公安机关", "会同同级机构编制、财政、人力资源和社会保障等部门，按照合理控制规模、提高质量、倾斜基层的原则，制定全省公安机关警务辅助人员额度管理办法，报省人民政府批准后实施", .responsible⟩
theorem rule_0038ef84349d_13 (e : Evidence) :
    review check_0038ef84349d_13 e = finding check_0038ef84349d_13.role true ↔ e.sameCase = true ∧
    e.identity check_0038ef84349d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0038ef84349d_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0038ef84349d_13.office check_0038ef84349d_13.remit = .yes :=
  seen_iff check_0038ef84349d_13 e
example : tests check_0038ef84349d_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第四十一条（节选）　城市轨道交通建设单位、运营单位依法承担建设、运营安全主体责任。
分句明示机构与承办事项
-/
def check_2c9bd9d35166_41 : Rule :=
  ⟨"城市轨道交通建设单位、运营单位", "依法承担建设、运营安全主体责任", .responsible⟩
theorem rule_2c9bd9d35166_41 (e : Evidence) :
    review check_2c9bd9d35166_41 e = finding check_2c9bd9d35166_41.role true ↔ e.sameCase = true ∧
    e.identity check_2c9bd9d35166_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2c9bd9d35166_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2c9bd9d35166_41.office check_2c9bd9d35166_41.remit = .yes :=
  seen_iff check_2c9bd9d35166_41 e
example : tests check_2c9bd9d35166_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第四条（节选）　县级以上人民政府对本行政区域内野生动物保护工作负责，统筹解决野生动物保护工作中的重大问题，并将野生动物保护经费纳入预算。
分句明示机构与承办事项
-/
def check_32cd9c7b7453_4 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内野生动物保护工作负责，统筹解决野生动物保护工作中的重大问题，并将野生动物保护经费纳入预算", .responsible⟩
theorem rule_32cd9c7b7453_4 (e : Evidence) :
    review check_32cd9c7b7453_4 e = finding check_32cd9c7b7453_4.role true ↔ e.sameCase = true ∧
    e.identity check_32cd9c7b7453_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32cd9c7b7453_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32cd9c7b7453_4.office check_32cd9c7b7453_4.remit = .yes :=
  seen_iff check_32cd9c7b7453_4 e
example : tests check_32cd9c7b7453_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第十二条（节选）　县级以上人民政府野生动物保护主管部门根据野生动物及其栖息地调查、监测和评估情况，对种群数量明显超过生态环境容量的物种，按照国家规定实施种群调控。
分句明示机构与承办事项
-/
def check_32cd9c7b7453_12 : Rule :=
  ⟨"县级以上人民政府野生动物保护主管部门", "根据野生动物及其栖息地调查、监测和评估情况，对种群数量明显超过生态环境容量的物种，按照国家规定实施种群调控", .responsible⟩
theorem rule_32cd9c7b7453_12 (e : Evidence) :
    review check_32cd9c7b7453_12 e = finding check_32cd9c7b7453_12.role true ↔ e.sameCase = true ∧
    e.identity check_32cd9c7b7453_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32cd9c7b7453_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32cd9c7b7453_12.office check_32cd9c7b7453_12.remit = .yes :=
  seen_iff check_32cd9c7b7453_12 e
example : tests check_32cd9c7b7453_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会以及其他社会组织协助人民政府开展促进就业工作，引导和帮助劳动者实现就业，依法维护劳动者的劳动权利。
分句明示机构与承办事项
-/
def check_dfe0c77d9a1e_7 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会以及其他社会组织", "协助人民政府开展促进就业工作，引导和帮助劳动者实现就业，依法维护劳动者的劳动权利", .responsible⟩
theorem rule_dfe0c77d9a1e_7 (e : Evidence) :
    review check_dfe0c77d9a1e_7 e = finding check_dfe0c77d9a1e_7.role true ↔ e.sameCase = true ∧
    e.identity check_dfe0c77d9a1e_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dfe0c77d9a1e_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dfe0c77d9a1e_7.office check_dfe0c77d9a1e_7.remit = .yes :=
  seen_iff check_dfe0c77d9a1e_7 e
example : tests check_dfe0c77d9a1e_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第三条（节选）　县级以上民族事务行政主管部门负责组织本条例的实施。
分句明示机构与承办事项
-/
def check_feaacc421ac2_3 : Rule :=
  ⟨"县级以上民族事务行政主管部门", "负责组织本条例的实施", .responsible⟩
theorem rule_feaacc421ac2_3 (e : Evidence) :
    review check_feaacc421ac2_3 e = finding check_feaacc421ac2_3.role true ↔ e.sameCase = true ∧
    e.identity check_feaacc421ac2_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_feaacc421ac2_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_feaacc421ac2_3.office check_feaacc421ac2_3.remit = .yes :=
  seen_iff check_feaacc421ac2_3 e
example : tests check_feaacc421ac2_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第三十五条（节选）　县级以上人民政府根据本地区实际，开展生物多样性本底调查，掌握本地区生物多样性现状，完善更新生物多样性本底数据，并向社会公开调查结果报告。
分句明示机构与承办事项
-/
def check_85c5596222b0_35 : Rule :=
  ⟨"县级以上人民政府", "根据本地区实际，开展生物多样性本底调查，掌握本地区生物多样性现状，完善更新生物多样性本底数据，并向社会公开调查结果报告", .responsible⟩
theorem rule_85c5596222b0_35 (e : Evidence) :
    review check_85c5596222b0_35 e = finding check_85c5596222b0_35.role true ↔ e.sameCase = true ∧
    e.identity check_85c5596222b0_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85c5596222b0_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85c5596222b0_35.office check_85c5596222b0_35.remit = .yes :=
  seen_iff check_85c5596222b0_35 e
example : tests check_85c5596222b0_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第八条（节选）　计划生育技术服务机构、医疗保健机构开展终止妊娠业务，分别由市州人民政府人口和计划生育行政部门、县级以上人民政府卫生行政部门批准。
分句明示机构与承办事项
-/
def check_53e39423bf9b_8 : Rule :=
  ⟨"计划生育技术服务机构、医疗保健机构", "开展终止妊娠业务，分别由市州人民政府人口和计划生育行政部门、县级以上人民政府卫生行政部门批准", .responsible⟩
theorem rule_53e39423bf9b_8 (e : Evidence) :
    review check_53e39423bf9b_8 e = finding check_53e39423bf9b_8.role true ↔ e.sameCase = true ∧
    e.identity check_53e39423bf9b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_53e39423bf9b_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_53e39423bf9b_8.office check_53e39423bf9b_8.remit = .yes :=
  seen_iff check_53e39423bf9b_8 e
example : tests check_53e39423bf9b_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第十五条（节选）　县级以上人民政府水行政主管部门会同有关部门，根据用水定额、经济技术条件以及水量分配方案、地下水控制指标等确定的可供本行政区域使用的水量，明确农业、工业、生活及河道外生态用水量控制指标，制定年度用水计划，对年度用水实行总量控制。
分句明示机构与承办事项
-/
def check_6a8723e49c97_15 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "会同有关部门，根据用水定额、经济技术条件以及水量分配方案、地下水控制指标等确定的可供本行政区域使用的水量，明确农业、工业、生活及河道外生态用水量控制指标，制定年度用水计划，对年度用水实行总量控制", .responsible⟩
theorem rule_6a8723e49c97_15 (e : Evidence) :
    review check_6a8723e49c97_15 e = finding check_6a8723e49c97_15.role true ↔ e.sameCase = true ∧
    e.identity check_6a8723e49c97_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6a8723e49c97_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6a8723e49c97_15.office check_6a8723e49c97_15.remit = .yes :=
  seen_iff check_6a8723e49c97_15 e
example : tests check_6a8723e49c97_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第十三条（节选）　农业农村部门依法对上道路行驶的拖拉机、联合收割机等农业机械实施登记、检验，加强对农业机械驾驶人的安全教育，负责拖拉机、联合收割机等农业机械驾驶人考试、发证和审验等工作。
分句明示机构与承办事项
-/
def check_00d78b626194_13 : Rule :=
  ⟨"农业农村部门", "依法对上道路行驶的拖拉机、联合收割机等农业机械实施登记、检验，加强对农业机械驾驶人的安全教育，负责拖拉机、联合收割机等农业机械驾驶人考试、发证和审验等工作", .responsible⟩
theorem rule_00d78b626194_13 (e : Evidence) :
    review check_00d78b626194_13 e = finding check_00d78b626194_13.role true ↔ e.sameCase = true ∧
    e.identity check_00d78b626194_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_00d78b626194_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_00d78b626194_13.office check_00d78b626194_13.remit = .yes :=
  seen_iff check_00d78b626194_13 e
example : tests check_00d78b626194_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第四条（节选）　县级以上人民代表大会审查本级总预算草案及本级总预算执行情况的报告；
分句明示机构与承办事项
-/
def check_82d8b8c1f167_4 : Rule :=
  ⟨"县级以上人民代表大会", "审查本级总预算草案及本级总预算执行情况的报告", .responsible⟩
theorem rule_82d8b8c1f167_4 (e : Evidence) :
    review check_82d8b8c1f167_4 e = finding check_82d8b8c1f167_4.role true ↔ e.sameCase = true ∧
    e.identity check_82d8b8c1f167_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_82d8b8c1f167_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_82d8b8c1f167_4.office check_82d8b8c1f167_4.remit = .yes :=
  seen_iff check_82d8b8c1f167_4 e
example : tests check_82d8b8c1f167_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
