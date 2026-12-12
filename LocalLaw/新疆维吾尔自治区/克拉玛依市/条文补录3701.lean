import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第三十三条（节选）　市人民代表大会举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出工作报告，经各代表团审议后，会议应当作出相应的决议。
事后履责分支核对
-/
def check_7867c84ff0fc_33 : Rule := ⟨"市人民代表大会举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出工作报告，经各代表团审议后", .after, "会议", .duty, "作出相应的决议"⟩
theorem rule_7867c84ff0fc_33 (e : Evidence) :
    favorable (review check_7867c84ff0fc_33 e) ↔ supported check_7867c84ff0fc_33 e :=
  review_iff check_7867c84ff0fc_33 e
example : tests check_7867c84ff0fc_33 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第四十四条（节选）　大会选举或者表决通过的国家工作人员，在依照法定程序产生后，应当进行宪法宣誓。
事后履责分支核对
-/
def check_7867c84ff0fc_44 : Rule := ⟨"大会选举或者表决通过的国家工作人员，在依照法定程序产生后", .after, "", .duty, "进行宪法宣誓"⟩
theorem rule_7867c84ff0fc_44 (e : Evidence) :
    favorable (review check_7867c84ff0fc_44 e) ↔ supported check_7867c84ff0fc_44 e :=
  review_iff check_7867c84ff0fc_44 e
example : tests check_7867c84ff0fc_44 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第三十一条（节选）　在农村院落和牧场饲养的犬只进入城区的，应当按照本条例关于犬只外出、犬只禁入区域的规定执行。
条件履责分支核对
-/
def check_04aa9fbc68e8_31 : Rule := ⟨"在农村院落和牧场饲养的犬只进入城区的", .caseFact, "", .duty, "按照本条例关于犬只外出、犬只禁入区域的规定执行"⟩
theorem rule_04aa9fbc68e8_31 (e : Evidence) :
    favorable (review check_04aa9fbc68e8_31 e) ↔ supported check_04aa9fbc68e8_31 e :=
  review_iff check_04aa9fbc68e8_31 e
example : tests check_04aa9fbc68e8_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第二十九条（节选）　拟提请常务委员会会议审议的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_cfaec50ad22c_29 : Rule := ⟨"拟提请常务委员会会议审议的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_cfaec50ad22c_29 (e : Evidence) :
    favorable (review check_cfaec50ad22c_29 e) ↔ supported check_cfaec50ad22c_29 e :=
  review_iff check_cfaec50ad22c_29 e
example : tests check_cfaec50ad22c_29 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第二十三条（节选）　建设单位或者个人取得建设用地规划许可证后，因转让等原因致使土地使用权人发生变更的，应当向市自然资源主管部门申请变更建设用地规划许可证。
条件履责分支核对
-/
def check_19c1c03c1a7a_23 : Rule := ⟨"建设单位或者个人取得建设用地规划许可证后，因转让等原因致使土地使用权人发生变更的", .caseFact, "", .duty, "向市自然资源主管部门申请变更建设用地规划许可证"⟩
theorem rule_19c1c03c1a7a_23 (e : Evidence) :
    favorable (review check_19c1c03c1a7a_23 e) ↔ supported check_19c1c03c1a7a_23 e :=
  review_iff check_19c1c03c1a7a_23 e
example : tests check_19c1c03c1a7a_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第二十四条（节选）　以出让方式取得建设用地使用权的建设单位或者个人，确需变更规划条件的，应当依法向市自然资源主管部门提出变更申请。
条件履责分支核对
-/
def check_19c1c03c1a7a_24 : Rule := ⟨"以出让方式取得建设用地使用权的建设单位或者个人，确需变更规划条件的", .caseFact, "", .duty, "依法向市自然资源主管部门提出变更申请"⟩
theorem rule_19c1c03c1a7a_24 (e : Evidence) :
    favorable (review check_19c1c03c1a7a_24 e) ↔ supported check_19c1c03c1a7a_24 e :=
  review_iff check_19c1c03c1a7a_24 e
example : tests check_19c1c03c1a7a_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第十五条（节选）　城市规划区范围内具备绿化条件已审批的建设用地，逾期三个月未开工建设的，土地使用权人或者建设单位应当在六个月内进行临时绿化，满足以植物覆盖裸露土地、防止扬尘的要求。
条件履责分支核对
-/
def check_bf6d1108ee5d_15 : Rule := ⟨"城市规划区范围内具备绿化条件已审批的建设用地，逾期三个月未开工建设的", .caseFact, "土地使用权人或者建设单位", .duty, "在六个月内进行临时绿化，满足以植物覆盖裸露土地、防止扬尘的要求"⟩
theorem rule_bf6d1108ee5d_15 (e : Evidence) :
    favorable (review check_bf6d1108ee5d_15 e) ↔ supported check_bf6d1108ee5d_15 e :=
  review_iff check_bf6d1108ee5d_15 e
example : tests check_bf6d1108ee5d_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第十三条（节选）　临时占用城市道路进行绿化养护、清扫保洁、除冰扫雪、洒水抑尘、设施设备维护等作业的，应当避开交通高峰时段，合理安排作业时间和频次，保障车辆和行人安全通行。
条件履责分支核对
-/
def check_d722b24661b9_13 : Rule := ⟨"临时占用城市道路进行绿化养护、清扫保洁、除冰扫雪、洒水抑尘、设施设备维护等作业的", .caseFact, "", .duty, "避开交通高峰时段，合理安排作业时间和频次，保障车辆和行人安全通行"⟩
theorem rule_d722b24661b9_13 (e : Evidence) :
    favorable (review check_d722b24661b9_13 e) ↔ supported check_d722b24661b9_13 e :=
  review_iff check_d722b24661b9_13 e
example : tests check_d722b24661b9_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
