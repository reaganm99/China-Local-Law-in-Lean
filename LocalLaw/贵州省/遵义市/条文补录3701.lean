import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第九条（节选）　因历史文化名城保护需要，造成公民、法人或者其他组织财产损失的，有关人民政府应当依法给予补偿。
条件履责分支核对
-/
def check_44cd8f29d895_9 : Rule := ⟨"因历史文化名城保护需要，造成公民、法人或者其他组织财产损失的", .caseFact, "有关人民政府", .duty, "依法给予补偿"⟩
theorem rule_44cd8f29d895_9 (e : Evidence) :
    favorable (review check_44cd8f29d895_9 e) ↔ supported check_44cd8f29d895_9 e :=
  review_iff check_44cd8f29d895_9 e
example : tests check_44cd8f29d895_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第十九条（节选）　因工程建设需要占用、挖掘农村公路或者使农村公路改线的，以及在施工期间造成农村公路损坏的，建设单位应当按照不低于该路段原有技术标准予以修复、改建，或者按照破坏、损坏程度给予相应的经济赔偿。
条件履责分支核对
-/
def check_be816bd445be_19 : Rule := ⟨"因工程建设需要占用、挖掘农村公路或者使农村公路改线的，以及在施工期间造成农村公路损坏的", .caseFact, "建设单位", .duty, "按照不低于该路段原有技术标准予以修复、改建，或者按照破坏、损坏程度给予相应的经济赔偿"⟩
theorem rule_be816bd445be_19 (e : Evidence) :
    favorable (review check_be816bd445be_19 e) ↔ supported check_be816bd445be_19 e :=
  review_iff check_be816bd445be_19 e
example : tests check_be816bd445be_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第三十七条（节选）　法制委员会和有关专门委员会审议法规案时，认为需要修改或者废止其他法规相关规定的，应当提出处理意见。
条件履责分支核对
-/
def check_125278d274f5_37 : Rule := ⟨"法制委员会和有关专门委员会审议法规案时，认为需要修改或者废止其他法规相关规定的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_125278d274f5_37 (e : Evidence) :
    favorable (review check_125278d274f5_37 e) ↔ supported check_125278d274f5_37 e :=
  review_iff check_125278d274f5_37 e
example : tests check_125278d274f5_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第三十九条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_125278d274f5_39 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_125278d274f5_39 (e : Evidence) :
    favorable (review check_125278d274f5_39 e) ↔ supported check_125278d274f5_39 e :=
  review_iff check_125278d274f5_39 e
example : tests check_125278d274f5_39 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第六十三条（节选）　有关专门委员会、法制工作机构在审查中认为规章与宪法、法律、行政法规以及省、本市地方性法规相抵触，或者存在其他合法性问题的，可以向市人民政府提出书面审查意见；
条件授权分支核对
-/
def check_125278d274f5_63 : Rule := ⟨"有关专门委员会、法制工作机构在审查中认为规章与宪法、法律、行政法规以及省、本市地方性法规相抵触，或者存在其他合法性问题的", .caseFact, "", .permission, "向市人民政府提出书面审查意见"⟩
theorem rule_125278d274f5_63 (e : Evidence) :
    favorable (review check_125278d274f5_63 e) ↔ supported check_125278d274f5_63 e :=
  review_iff check_125278d274f5_63 e
example : tests check_125278d274f5_63 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第六条（节选）　市、县级人民政府有关部门发现违反本条例规定的，应当及时将有关线索移交同级燃气管理部门处理。
条件履责分支核对
-/
def check_4d130ce14541_6 : Rule := ⟨"市、县级人民政府有关部门发现违反本条例规定的", .caseFact, "", .duty, "及时将有关线索移交同级燃气管理部门处理"⟩
theorem rule_4d130ce14541_6 (e : Evidence) :
    favorable (review check_4d130ce14541_6 e) ↔ supported check_4d130ce14541_6 e :=
  review_iff check_4d130ce14541_6 e
example : tests check_4d130ce14541_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第十二条（节选）　因红色文化遗存保护需要，造成公民、法人或者其他组织财产损失的，市、县级人民政府应当依法给予补偿。
条件履责分支核对
-/
def check_450d4ff73c7e_12 : Rule := ⟨"因红色文化遗存保护需要，造成公民、法人或者其他组织财产损失的", .caseFact, "市、县级人民政府", .duty, "依法给予补偿"⟩
theorem rule_450d4ff73c7e_12 (e : Evidence) :
    favorable (review check_450d4ff73c7e_12 e) ↔ supported check_450d4ff73c7e_12 e :=
  review_iff check_450d4ff73c7e_12 e
example : tests check_450d4ff73c7e_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第十三条（节选）　无法实施原址保护，需要迁移异地保护或者拆除的，应当严格按照国家有关规定履行报批程序。
条件履责分支核对
-/
def check_450d4ff73c7e_13 : Rule := ⟨"无法实施原址保护，需要迁移异地保护或者拆除的", .caseFact, "", .duty, "严格按照国家有关规定履行报批程序"⟩
theorem rule_450d4ff73c7e_13 (e : Evidence) :
    favorable (review check_450d4ff73c7e_13 e) ↔ supported check_450d4ff73c7e_13 e :=
  review_iff check_450d4ff73c7e_13 e
example : tests check_450d4ff73c7e_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第三十二条（节选）　由县级以上人民政府责成有关部门采取强制措施或者实施强制拆除时，违法建设所在地的乡镇人民政府、街道办事处、村（居）民委员会、物业服务企业应当予以配合；
当时履责分支核对
-/
def check_a47651b214d0_32 : Rule := ⟨"由县级以上人民政府责成有关部门采取强制措施或者实施强制拆除时", .atEvent, "违法建设所在地的乡镇人民政府、街道办事处、村（居）民委员会、物业服务企业", .duty, "予以配合"⟩
theorem rule_a47651b214d0_32 (e : Evidence) :
    favorable (review check_a47651b214d0_32 e) ↔ supported check_a47651b214d0_32 e :=
  review_iff check_a47651b214d0_32 e
example : tests check_a47651b214d0_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
