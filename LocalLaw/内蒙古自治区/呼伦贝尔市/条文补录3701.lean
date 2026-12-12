import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第四十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会有关工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_84393de6381b_41 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会有关工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_84393de6381b_41 (e : Evidence) :
    favorable (review check_84393de6381b_41 e) ↔ supported check_84393de6381b_41 e :=
  review_iff check_84393de6381b_41 e
example : tests check_84393de6381b_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第二十六条（节选）　建设单位对历史建筑实施原址保护、迁移异地保护或者拆除的，应当在实施过程中做好历史建筑的详细测绘、信息记录和档案资料保存工作，并按照建设工程档案管理的有关规定，将有关档案资料及时报送城建档案管理机构存档。
条件履责分支核对
-/
def check_52afc730ab25_26 : Rule := ⟨"建设单位对历史建筑实施原址保护、迁移异地保护或者拆除的", .caseFact, "", .duty, "在实施过程中做好历史建筑的详细测绘、信息记录和档案资料保存工作，并按照建设工程档案管理的有关规定，将有关档案资料及时报送城建档案管理机构存档"⟩
theorem rule_52afc730ab25_26 (e : Evidence) :
    favorable (review check_52afc730ab25_26 e) ↔ supported check_52afc730ab25_26 e :=
  review_iff check_52afc730ab25_26 e
example : tests check_52afc730ab25_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第十二条（节选）　建设工程项目附属绿化工程的设计方案，开展联合审批时，应当有所在地人民政府城镇绿化主管部门参加审查。
当时履责分支核对
-/
def check_716b915a4f5e_12 : Rule := ⟨"建设工程项目附属绿化工程的设计方案，开展联合审批时", .atEvent, "", .duty, "有所在地人民政府城镇绿化主管部门参加审查"⟩
theorem rule_716b915a4f5e_12 (e : Evidence) :
    favorable (review check_716b915a4f5e_12 e) ↔ supported check_716b915a4f5e_12 e :=
  review_iff check_716b915a4f5e_12 e
example : tests check_716b915a4f5e_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第三十八条（节选）　电梯发生安全事故、存在严重事故隐患未及时消除或者存在其他安全问题的，市、旗（市、区）人民政府市场监督管理部门应当约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患。
条件履责分支核对
-/
def check_cfd7fc1dd184_38 : Rule := ⟨"电梯发生安全事故、存在严重事故隐患未及时消除或者存在其他安全问题的", .caseFact, "市、旗（市、区）人民政府市场监督管理部门", .duty, "约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患"⟩
theorem rule_cfd7fc1dd184_38 (e : Evidence) :
    favorable (review check_cfd7fc1dd184_38 e) ↔ supported check_cfd7fc1dd184_38 e :=
  review_iff check_cfd7fc1dd184_38 e
example : tests check_cfd7fc1dd184_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第十二条（节选）　市、旗（市、区）人民政府文化主管部门收到申请材料或者推荐材料后，符合条件的，应当组织专家进行审核并按照程序上报；
条件履责分支核对
-/
def check_091e3df74af0_12 : Rule := ⟨"市、旗（市、区）人民政府文化主管部门收到申请材料或者推荐材料后，符合条件的", .caseFact, "", .duty, "组织专家进行审核并按照程序上报"⟩
theorem rule_091e3df74af0_12 (e : Evidence) :
    favorable (review check_091e3df74af0_12 e) ↔ supported check_091e3df74af0_12 e :=
  review_iff check_091e3df74af0_12 e
example : tests check_091e3df74af0_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
