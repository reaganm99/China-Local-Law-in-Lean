import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第三十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_64a97f9c26ef_35 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_64a97f9c26ef_35 (e : Evidence) :
    favorable (review check_64a97f9c26ef_35 e) ↔ supported check_64a97f9c26ef_35 e :=
  review_iff check_64a97f9c26ef_35 e
example : tests check_64a97f9c26ef_35 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第四十四条（节选）　法制委员会和有关的专门委员会审议地方性法规案时，认为需要修改或者废止其他地方性法规相关规定的，应当提出处理意见。
条件履责分支核对
-/
def check_64a97f9c26ef_44 : Rule := ⟨"法制委员会和有关的专门委员会审议地方性法规案时，认为需要修改或者废止其他地方性法规相关规定的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_64a97f9c26ef_44 (e : Evidence) :
    favorable (review check_64a97f9c26ef_44 e) ↔ supported check_64a97f9c26ef_44 e :=
  review_iff check_64a97f9c26ef_44 e
example : tests check_64a97f9c26ef_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第二十九条（节选）　城市道路两侧门店、广场、娱乐经营场所等，使用音响或者其他可能产生环境噪声污染的设备、设施时，应当控制音量或者采取其他有效降噪措施，避免对周围居民生活和公共环境造成噪声污染。
当时履责分支核对
-/
def check_acc75c4018f7_29 : Rule := ⟨"城市道路两侧门店、广场、娱乐经营场所等，使用音响或者其他可能产生环境噪声污染的设备、设施时", .atEvent, "", .duty, "控制音量或者采取其他有效降噪措施，避免对周围居民生活和公共环境造成噪声污染"⟩
theorem rule_acc75c4018f7_29 (e : Evidence) :
    favorable (review check_acc75c4018f7_29 e) ↔ supported check_acc75c4018f7_29 e :=
  review_iff check_acc75c4018f7_29 e
example : tests check_acc75c4018f7_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第三十四条（节选）　对违反本条例规定且享受政府救济等优惠政策的，相关部门可以视具体情节限制享受相应的优惠政策。
条件授权分支核对
-/
def check_80f7b6d93112_34 : Rule := ⟨"对违反本条例规定且享受政府救济等优惠政策的", .caseFact, "相关部门", .permission, "视具体情节限制享受相应的优惠政策"⟩
theorem rule_80f7b6d93112_34 (e : Evidence) :
    favorable (review check_80f7b6d93112_34 e) ↔ supported check_80f7b6d93112_34 e :=
  review_iff check_80f7b6d93112_34 e
example : tests check_80f7b6d93112_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第二十七条（节选）　中心城区内的经营场所、广场、公园等休闲场所，使用音响或者其他可能产生环境噪声污染的设备、设施时，应当控制音量或者采取其他有效降噪措施，避免对周围居民生活和公共环境造成噪声污染。
当时履责分支核对
-/
def check_bb8826a2bb84_27 : Rule := ⟨"中心城区内的经营场所、广场、公园等休闲场所，使用音响或者其他可能产生环境噪声污染的设备、设施时", .atEvent, "", .duty, "控制音量或者采取其他有效降噪措施，避免对周围居民生活和公共环境造成噪声污染"⟩
theorem rule_bb8826a2bb84_27 (e : Evidence) :
    favorable (review check_bb8826a2bb84_27 e) ↔ supported check_bb8826a2bb84_27 e :=
  review_iff check_bb8826a2bb84_27 e
example : tests check_bb8826a2bb84_27 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
