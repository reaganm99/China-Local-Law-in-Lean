import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第十六条（节选）　建设工程项目的附属绿化工程设计方案，按照基本建设程序审批时，应当有同级城市绿化行政主管部门参加审查。
当时履责分支核对
-/
def check_c638dae2c9b7_16 : Rule := ⟨"建设工程项目的附属绿化工程设计方案，按照基本建设程序审批时", .atEvent, "", .duty, "有同级城市绿化行政主管部门参加审查"⟩
theorem rule_c638dae2c9b7_16 (e : Evidence) :
    favorable (review check_c638dae2c9b7_16 e) ↔ supported check_c638dae2c9b7_16 e :=
  review_iff check_c638dae2c9b7_16 e
example : tests check_c638dae2c9b7_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第二十条（节选）　公共服务设施的建筑适宜屋顶绿化的，应当按照本条例第十二条的规定实施屋顶绿化。
条件履责分支核对
-/
def check_c638dae2c9b7_20 : Rule := ⟨"公共服务设施的建筑适宜屋顶绿化的", .caseFact, "", .duty, "按照本条例第十二条的规定实施屋顶绿化"⟩
theorem rule_c638dae2c9b7_20 (e : Evidence) :
    favorable (review check_c638dae2c9b7_20 e) ↔ supported check_c638dae2c9b7_20 e :=
  review_iff check_c638dae2c9b7_20 e
example : tests check_c638dae2c9b7_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第十七条（节选）　新建、改建、扩建建设项目，需要取水或者取水事项发生较大变更的，建设单位应当自行或者委托有关单位对其建设项目进行水资源论证，及时向水行政主管部门提交建设项目水资源论证报告书或者水资源论证表。
条件履责分支核对
-/
def check_15da487a9699_17 : Rule := ⟨"新建、改建、扩建建设项目，需要取水或者取水事项发生较大变更的", .caseFact, "建设单位", .duty, "自行或者委托有关单位对其建设项目进行水资源论证，及时向水行政主管部门提交建设项目水资源论证报告书或者水资源论证表"⟩
theorem rule_15da487a9699_17 (e : Evidence) :
    favorable (review check_15da487a9699_17 e) ↔ supported check_15da487a9699_17 e :=
  review_iff check_15da487a9699_17 e
example : tests check_15da487a9699_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第十六条（节选）　市人民代表大会及其常务委员会制定涉及贾鲁河保护的地方性法规时，应当加强与郑州市、开封市、许昌市在立项、起草等环节的沟通协调，为贾鲁河流域协同保护提供法治保障。
当时履责分支核对
-/
def check_d6b620e80e3c_16 : Rule := ⟨"市人民代表大会及其常务委员会制定涉及贾鲁河保护的地方性法规时", .atEvent, "", .duty, "加强与郑州市、开封市、许昌市在立项、起草等环节的沟通协调，为贾鲁河流域协同保护提供法治保障"⟩
theorem rule_d6b620e80e3c_16 (e : Evidence) :
    favorable (review check_d6b620e80e3c_16 e) ↔ supported check_d6b620e80e3c_16 e :=
  review_iff check_d6b620e80e3c_16 e
example : tests check_d6b620e80e3c_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第二十一条（节选）　政府投资的高标准农田建设项目竣工验收后，县（市）、区人民政府农业农村部门应当与项目所在地乡镇人民政府办理高标准农田建设工程移交手续，明确管护责任。
事后履责分支核对
-/
def check_04415d1bb956_21 : Rule := ⟨"政府投资的高标准农田建设项目竣工验收后", .after, "县（市）、区人民政府农业农村部门", .duty, "与项目所在地乡镇人民政府办理高标准农田建设工程移交手续，明确管护责任"⟩
theorem rule_04415d1bb956_21 (e : Evidence) :
    favorable (review check_04415d1bb956_21 e) ↔ supported check_04415d1bb956_21 e :=
  review_iff check_04415d1bb956_21 e
example : tests check_04415d1bb956_21 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
