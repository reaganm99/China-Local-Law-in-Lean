import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第三十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_7e740532c39c_35 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_7e740532c39c_35 (e : Evidence) :
    favorable (review check_7e740532c39c_35 e) ↔ supported check_7e740532c39c_35 e :=
  review_iff check_7e740532c39c_35 e
example : tests check_7e740532c39c_35 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第四十八条（节选）　列入常务委员会会议议程的地方性法规案，在提请本级人民代表大会常务委员会初次审议的三十日前，应当连同说明及立法依据等资料，送省人民代表大会相关专门委员会征求意见。
事前履责分支核对
-/
def check_7e740532c39c_48 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，在提请本级人民代表大会常务委员会初次审议的三十日前", .before, "", .duty, "连同说明及立法依据等资料，送省人民代表大会相关专门委员会征求意见"⟩
theorem rule_7e740532c39c_48 (e : Evidence) :
    favorable (review check_7e740532c39c_48 e) ↔ supported check_7e740532c39c_48 e :=
  review_iff check_7e740532c39c_48 e
example : tests check_7e740532c39c_48 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第十七条（节选）　承包方在规定期限完成造林绿化任务，承包区内林木覆盖率不低于70%的情况下，征求南北山绿化主管部门意见并经有关部门批准后，可以从事不破坏植被的种植业、养殖业、生态文化旅游服务等多种经营和兴办教学、科研试验示范基地。
事后授权分支核对
-/
def check_313ea1f1c963_17 : Rule := ⟨"承包方在规定期限完成造林绿化任务，承包区内林木覆盖率不低于70%的情况下，征求南北山绿化主管部门意见并经有关部门批准后", .after, "", .permission, "从事不破坏植被的种植业、养殖业、生态文化旅游服务等多种经营和兴办教学、科研试验示范基地"⟩
theorem rule_313ea1f1c963_17 (e : Evidence) :
    favorable (review check_313ea1f1c963_17 e) ↔ supported check_313ea1f1c963_17 e :=
  review_iff check_313ea1f1c963_17 e
example : tests check_313ea1f1c963_17 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第二十九条（节选）　施工图审查机构，在审图过程中，应当依据自然资源规划主管部门审定的修建性详细规划或者建设项目规划设计方案进行审核。
期间履责分支核对
-/
def check_162beafa22b5_29 : Rule := ⟨"施工图审查机构，在审图过程中", .during, "", .duty, "依据自然资源规划主管部门审定的修建性详细规划或者建设项目规划设计方案进行审核"⟩
theorem rule_162beafa22b5_29 (e : Evidence) :
    favorable (review check_162beafa22b5_29 e) ↔ supported check_162beafa22b5_29 e :=
  review_iff check_162beafa22b5_29 e
example : tests check_162beafa22b5_29 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第二十六条（节选）　旅游经营者通过网络交易平台经营旅行社业务的，应当依法取得旅行社业务经营许可，在其网站主页标明业务经营许可证信息。
条件履责分支核对
-/
def check_282bce5024c0_26 : Rule := ⟨"旅游经营者通过网络交易平台经营旅行社业务的", .caseFact, "", .duty, "依法取得旅行社业务经营许可，在其网站主页标明业务经营许可证信息"⟩
theorem rule_282bce5024c0_26 (e : Evidence) :
    favorable (review check_282bce5024c0_26 e) ↔ supported check_282bce5024c0_26 e :=
  review_iff check_282bce5024c0_26 e
example : tests check_282bce5024c0_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第十九条（节选）　诉求办结后，12345热线工作机构应当按照规定时限对诉求人进行回访，核实办理情况，听取诉求人对办理结果的评价。
事后履责分支核对
-/
def check_2940e00c9d87_19 : Rule := ⟨"诉求办结后", .after, "12345热线工作机构", .duty, "按照规定时限对诉求人进行回访，核实办理情况，听取诉求人对办理结果的评价"⟩
theorem rule_2940e00c9d87_19 (e : Evidence) :
    favorable (review check_2940e00c9d87_19 e) ↔ supported check_2940e00c9d87_19 e :=
  review_iff check_2940e00c9d87_19 e
example : tests check_2940e00c9d87_19 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第三十七条（节选）　生活垃圾收集、转运场所位于城市道路两侧的，交通运输和城市管理部门应当根据生活垃圾收集、运输车辆的停放需求，在有条件的道路上设置清运车辆停车区域。
条件履责分支核对
-/
def check_31c67b253720_37 : Rule := ⟨"生活垃圾收集、转运场所位于城市道路两侧的", .caseFact, "交通运输和城市管理部门", .duty, "根据生活垃圾收集、运输车辆的停放需求，在有条件的道路上设置清运车辆停车区域"⟩
theorem rule_31c67b253720_37 (e : Evidence) :
    favorable (review check_31c67b253720_37 e) ↔ supported check_31c67b253720_37 e :=
  review_iff check_31c67b253720_37 e
example : tests check_31c67b253720_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
