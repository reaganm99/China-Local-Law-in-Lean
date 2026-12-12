import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门在编制国土空间总体规划、详细规划以及教育、卫生健康、民政、全民健身、城市建设、产业发展等相关专项规划时，应当融合体现儿童友好理念要求，推进城市建设适应儿童身心发展，满足儿童服务和活动需求。
当时履责分支核对
-/
def check_004aaa24975e_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门在编制国土空间总体规划、详细规划以及教育、卫生健康、民政、全民健身、城市建设、产业发展等相关专项规划时", .atEvent, "", .duty, "融合体现儿童友好理念要求，推进城市建设适应儿童身心发展，满足儿童服务和活动需求"⟩
theorem rule_004aaa24975e_8 (e : Evidence) :
    favorable (review check_004aaa24975e_8 e) ↔ supported check_004aaa24975e_8 e :=
  review_iff check_004aaa24975e_8 e
example : tests check_004aaa24975e_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第十一条（节选）　已建居民住宅区全民健身设施配置不足的，县（市、区）人民政府应当结合实施城镇老旧小区改造、城乡现代社区建设等城乡有机更新，因地制宜增设多样化的全民健身设施。
条件履责分支核对
-/
def check_3a8e44e9d056_11 : Rule := ⟨"已建居民住宅区全民健身设施配置不足的", .caseFact, "县（市、区）人民政府", .duty, "结合实施城镇老旧小区改造、城乡现代社区建设等城乡有机更新，因地制宜增设多样化的全民健身设施"⟩
theorem rule_3a8e44e9d056_11 (e : Evidence) :
    favorable (review check_3a8e44e9d056_11 e) ↔ supported check_3a8e44e9d056_11 e :=
  review_iff check_3a8e44e9d056_11 e
example : tests check_3a8e44e9d056_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第三十八条（节选）　拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_e2036c93dbaf_38 : Rule := ⟨"拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_e2036c93dbaf_38 (e : Evidence) :
    favorable (review check_e2036c93dbaf_38 e) ↔ supported check_e2036c93dbaf_38 e :=
  review_iff check_e2036c93dbaf_38 e
example : tests check_e2036c93dbaf_38 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第四十九条（节选）　国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与本市其他地方性法规不协调，或者不适应新的形势要求的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议。
条件授权分支核对
-/
def check_e2036c93dbaf_49 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与本市其他地方性法规不协调，或者不适应新的形势要求的", .caseFact, "", .permission, "向市人民代表大会常务委员会提出修改和废止的意见、建议"⟩
theorem rule_e2036c93dbaf_49 (e : Evidence) :
    favorable (review check_e2036c93dbaf_49 e) ↔ supported check_e2036c93dbaf_49 e :=
  review_iff check_e2036c93dbaf_49 e
example : tests check_e2036c93dbaf_49 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第十八条（节选）　主要街道和重点区域建（构）筑物临街一侧，需要设置隔离设施的，应当采用透景或者半透景的围墙、栅栏、绿篱、花坛、草坪等形式，并保持整洁、美观。
条件履责分支核对
-/
def check_82ed56df4de1_18 : Rule := ⟨"主要街道和重点区域建（构）筑物临街一侧，需要设置隔离设施的", .caseFact, "", .duty, "采用透景或者半透景的围墙、栅栏、绿篱、花坛、草坪等形式，并保持整洁、美观"⟩
theorem rule_82ed56df4de1_18 (e : Evidence) :
    favorable (review check_82ed56df4de1_18 e) ↔ supported check_82ed56df4de1_18 e :=
  review_iff check_82ed56df4de1_18 e
example : tests check_82ed56df4de1_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第四十三条（节选）　保护区施工作业对轨道交通影响较大时，作业单位或者个人在作业前，应当与轨道交通建设单位或者运营单位签订安全生产管理协议，明确各方安全责任。
事前履责分支核对
-/
def check_c206b574bfef_43 : Rule := ⟨"保护区施工作业对轨道交通影响较大时，作业单位或者个人在作业前", .before, "", .duty, "与轨道交通建设单位或者运营单位签订安全生产管理协议，明确各方安全责任"⟩
theorem rule_c206b574bfef_43 (e : Evidence) :
    favorable (review check_c206b574bfef_43 e) ↔ supported check_c206b574bfef_43 e :=
  review_iff check_c206b574bfef_43 e
example : tests check_c206b574bfef_43 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
