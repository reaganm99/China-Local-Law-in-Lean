import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第十一条（节选）　规划预留的公办义务教育用地，确需变更为民办义务教育用地的，应当采取政府购买服务或者与民办学校举办者签订协议的形式，保证普及区内适龄儿童、少年享受公办义务教育政策的同等待遇入学。
条件履责分支核对
-/
def check_cd641ea89486_11 : Rule := ⟨"规划预留的公办义务教育用地，确需变更为民办义务教育用地的", .caseFact, "", .duty, "采取政府购买服务或者与民办学校举办者签订协议的形式，保证普及区内适龄儿童、少年享受公办义务教育政策的同等待遇入学"⟩
theorem rule_cd641ea89486_11 (e : Evidence) :
    favorable (review check_cd641ea89486_11 e) ↔ supported check_cd641ea89486_11 e :=
  review_iff check_cd641ea89486_11 e
example : tests check_cd641ea89486_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第二十二条（节选）　校内建筑因安全问题或学校发展需要拆除在原址重建，不超过原有高度或者超过原有高度但不影响周边采光、日照的，应当予以审批。
条件履责分支核对
-/
def check_cd641ea89486_22 : Rule := ⟨"校内建筑因安全问题或学校发展需要拆除在原址重建，不超过原有高度或者超过原有高度但不影响周边采光、日照的", .caseFact, "", .duty, "予以审批"⟩
theorem rule_cd641ea89486_22 (e : Evidence) :
    favorable (review check_cd641ea89486_22 e) ↔ supported check_cd641ea89486_22 e :=
  review_iff check_cd641ea89486_22 e
example : tests check_cd641ea89486_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第三十五条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，有关专门委员会、常务委员会有关工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_2653133ec44d_35 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "有关专门委员会、常务委员会有关工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_2653133ec44d_35 (e : Evidence) :
    favorable (review check_2653133ec44d_35 e) ↔ supported check_2653133ec44d_35 e :=
  review_iff check_2653133ec44d_35 e
example : tests check_2653133ec44d_35 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第三十六条（节选）　市、县（区）精神文明建设工作指导机构对有关部门未履行或者未正确履行文明行为促进工作职责的，可以发出提示函，要求其限期改正。
条件授权分支核对
-/
def check_cbbd90c03a4a_36 : Rule := ⟨"市、县（区）精神文明建设工作指导机构对有关部门未履行或者未正确履行文明行为促进工作职责的", .caseFact, "", .permission, "发出提示函，要求其限期改正"⟩
theorem rule_cbbd90c03a4a_36 (e : Evidence) :
    favorable (review check_cbbd90c03a4a_36 e) ↔ supported check_cbbd90c03a4a_36 e :=
  review_iff check_cbbd90c03a4a_36 e
example : tests check_cbbd90c03a4a_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第二十八条（节选）　在河湖岸线保护范围内从事桥梁、码头、道路、渡口、管道、缆线、取水口、排污口和沿河滨溪绿地、绿道、公园等工程建设活动，因施工需要建设有关临时设施或者占用河湖工程及其配套设施的，施工单位应当在施工结束后或者使用期限届满前拆除有关临时设施，并在工程竣工验收前完成有关修复、清淤和废渣废料清理等工作，恢复河湖自然形态。
条件履责分支核对
-/
def check_e0ba4add2a02_28 : Rule := ⟨"在河湖岸线保护范围内从事桥梁、码头、道路、渡口、管道、缆线、取水口、排污口和沿河滨溪绿地、绿道、公园等工程建设活动，因施工需要建设有关临时设施或者占用河湖工程及其配套设施的", .caseFact, "施工单位", .duty, "在施工结束后或者使用期限届满前拆除有关临时设施，并在工程竣工验收前完成有关修复、清淤和废渣废料清理等工作，恢复河湖自然形态"⟩
theorem rule_e0ba4add2a02_28 (e : Evidence) :
    favorable (review check_e0ba4add2a02_28 e) ↔ supported check_e0ba4add2a02_28 e :=
  review_iff check_e0ba4add2a02_28 e
example : tests check_e0ba4add2a02_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
