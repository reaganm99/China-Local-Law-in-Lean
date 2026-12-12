import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第十四条（节选）　市、县、区人民政府在城市建设、旧城改造和零星住宅区改造时，应当根据中小学校、幼儿园布局规划和现有的中小学校、幼儿园用地面积，按照先建后拆的原则，做好中小学校、幼儿园的就近补偿建设或者异地重新建设工作。
当时履责分支核对
-/
def check_27540e950a77_14 : Rule := ⟨"市、县、区人民政府在城市建设、旧城改造和零星住宅区改造时", .atEvent, "", .duty, "根据中小学校、幼儿园布局规划和现有的中小学校、幼儿园用地面积，按照先建后拆的原则，做好中小学校、幼儿园的就近补偿建设或者异地重新建设工作"⟩
theorem rule_27540e950a77_14 (e : Evidence) :
    favorable (review check_27540e950a77_14 e) ↔ supported check_27540e950a77_14 e :=
  review_iff check_27540e950a77_14 e
example : tests check_27540e950a77_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第十一条（节选）　市人民代表大会及其常务委员会、市人民政府制定涉及卫河保护的地方性法规、政府规章时，应当加强与焦作市、新乡市、鹤壁市、安阳市在立项、起草和实施等环节的沟通协调，为卫河流域协同保护提供法治保障。
当时履责分支核对
-/
def check_ade3587b5d82_11 : Rule := ⟨"市人民代表大会及其常务委员会、市人民政府制定涉及卫河保护的地方性法规、政府规章时", .atEvent, "", .duty, "加强与焦作市、新乡市、鹤壁市、安阳市在立项、起草和实施等环节的沟通协调，为卫河流域协同保护提供法治保障"⟩
theorem rule_ade3587b5d82_11 (e : Evidence) :
    favorable (review check_ade3587b5d82_11 e) ↔ supported check_ade3587b5d82_11 e :=
  review_iff check_ade3587b5d82_11 e
example : tests check_ade3587b5d82_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第四十八条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_8197d3d17f94_48 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_8197d3d17f94_48 (e : Evidence) :
    favorable (review check_8197d3d17f94_48 e) ↔ supported check_8197d3d17f94_48 e :=
  review_iff check_8197d3d17f94_48 e
example : tests check_8197d3d17f94_48 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第七条（节选）　市、县人民政府自然资源和规划部门在拟定国有建设用地使用权出让方案时，应当将规划条件确定的居家社区养老服务设施位置要求、建设标准等建设意见以及产权移交等要求作为土地供应的条件，纳入出让公告和出让须知，同时在国有建设用地使用权出让合同中予以明确。
当时履责分支核对
-/
def check_5d1db6630303_7 : Rule := ⟨"市、县人民政府自然资源和规划部门在拟定国有建设用地使用权出让方案时", .atEvent, "", .duty, "将规划条件确定的居家社区养老服务设施位置要求、建设标准等建设意见以及产权移交等要求作为土地供应的条件，纳入出让公告和出让须知，同时在国有建设用地使用权出让合同中予以明确"⟩
theorem rule_5d1db6630303_7 (e : Evidence) :
    favorable (review check_5d1db6630303_7 e) ↔ supported check_5d1db6630303_7 e :=
  review_iff check_5d1db6630303_7 e
example : tests check_5d1db6630303_7 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第二十一条（节选）　企业事业单位和其他生产经营者违反法律法规规定向马颊河保护范围内排放污染物，造成或者可能造成严重污染环境、破坏生态等后果，或者有关证据可能灭失、被隐匿的，负有生态环境保护监督管理职责的部门可以依法查封、扣押造成污染物排放的场所、船舶、设施、设备、工具、物品。
条件授权分支核对
-/
def check_64efa20cae60_21 : Rule := ⟨"企业事业单位和其他生产经营者违反法律法规规定向马颊河保护范围内排放污染物，造成或者可能造成严重污染环境、破坏生态等后果，或者有关证据可能灭失、被隐匿的", .caseFact, "负有生态环境保护监督管理职责的部门", .permission, "依法查封、扣押造成污染物排放的场所、船舶、设施、设备、工具、物品"⟩
theorem rule_64efa20cae60_21 (e : Evidence) :
    favorable (review check_64efa20cae60_21 e) ↔ supported check_64efa20cae60_21 e :=
  review_iff check_64efa20cae60_21 e
example : tests check_64efa20cae60_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
