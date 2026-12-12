import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第七条（节选）　确需修改的，教育主管部门应当依照本条例规定重新报请批准并向社会公布。
条件履责分支核对
-/
def check_b76a7efce8a9_7 : Rule := ⟨"确需修改的", .caseFact, "教育主管部门", .duty, "依照本条例规定重新报请批准并向社会公布"⟩
theorem rule_b76a7efce8a9_7 (e : Evidence) :
    favorable (review check_b76a7efce8a9_7 e) ↔ supported check_b76a7efce8a9_7 e :=
  review_iff check_b76a7efce8a9_7 e
example : tests check_b76a7efce8a9_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第二十四条（节选）　居民住宅区竣工验收时，配套建设的中小学校、幼儿园不符合规划条件、设计方案、相关标准和土地出让合同约定要求的，相关部门不得办理验收手续。
条件禁令分支核对
-/
def check_b76a7efce8a9_24 : Rule := ⟨"居民住宅区竣工验收时，配套建设的中小学校、幼儿园不符合规划条件、设计方案、相关标准和土地出让合同约定要求的", .caseFact, "相关部门", .ban, "办理验收手续"⟩
theorem rule_b76a7efce8a9_24 (e : Evidence) :
    favorable (review check_b76a7efce8a9_24 e) ↔ supported check_b76a7efce8a9_24 e :=
  review_iff check_b76a7efce8a9_24 e
example : tests check_b76a7efce8a9_24 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第四十一条（节选）　法制委员会审议地方性法规案时，应当邀请有关的专门委员会的成员或者常务委员会有关工作机构负责人列席会议，发表意见。
当时履责分支核对
-/
def check_9a8ce6c14dde_41 : Rule := ⟨"法制委员会审议地方性法规案时", .atEvent, "", .duty, "邀请有关的专门委员会的成员或者常务委员会有关工作机构负责人列席会议，发表意见"⟩
theorem rule_9a8ce6c14dde_41 (e : Evidence) :
    favorable (review check_9a8ce6c14dde_41 e) ↔ supported check_9a8ce6c14dde_41 e :=
  review_iff check_9a8ce6c14dde_41 e
example : tests check_9a8ce6c14dde_41 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第四十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会有关工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_9a8ce6c14dde_45 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会有关工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_9a8ce6c14dde_45 (e : Evidence) :
    favorable (review check_9a8ce6c14dde_45 e) ↔ supported check_9a8ce6c14dde_45 e :=
  review_iff check_9a8ce6c14dde_45 e
example : tests check_9a8ce6c14dde_45 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第十六条（节选）　老年人的子女以及其他赡养、扶养义务人，拒绝履行赡养、扶养义务的，嘎查村民委员会、居民委员会或者赡养人、扶养人所在单位应当给予批评教育，并督促其履行。
条件履责分支核对
-/
def check_9f28d338bd12_16 : Rule := ⟨"老年人的子女以及其他赡养、扶养义务人，拒绝履行赡养、扶养义务的", .caseFact, "嘎查村民委员会、居民委员会或者赡养人、扶养人所在单位", .duty, "给予批评教育，并督促其履行"⟩
theorem rule_9f28d338bd12_16 (e : Evidence) :
    favorable (review check_9f28d338bd12_16 e) ↔ supported check_9f28d338bd12_16 e :=
  review_iff check_9f28d338bd12_16 e
example : tests check_9f28d338bd12_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第十八条（节选）　市、旗区人民政府自然资源主管部门在审查各类建设项目时，应当按照国家、自治区有关规定和本条例规定的城市园林绿地指标审查。
当时履责分支核对
-/
def check_0e45be31b32d_18 : Rule := ⟨"市、旗区人民政府自然资源主管部门在审查各类建设项目时", .atEvent, "", .duty, "按照国家、自治区有关规定和本条例规定的城市园林绿地指标审查"⟩
theorem rule_0e45be31b32d_18 (e : Evidence) :
    favorable (review check_0e45be31b32d_18 e) ↔ supported check_0e45be31b32d_18 e :=
  review_iff check_0e45be31b32d_18 e
example : tests check_0e45be31b32d_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第十九条（节选）　城市的公园绿地、居住区绿地、风景林地、道路绿化带等园林绿化工程设计方案，按照基本建设程序审批时，应当有所在地人民政府城市园林绿化主管部门参加审查。
当时履责分支核对
-/
def check_0e45be31b32d_19 : Rule := ⟨"城市的公园绿地、居住区绿地、风景林地、道路绿化带等园林绿化工程设计方案，按照基本建设程序审批时", .atEvent, "", .duty, "有所在地人民政府城市园林绿化主管部门参加审查"⟩
theorem rule_0e45be31b32d_19 (e : Evidence) :
    favorable (review check_0e45be31b32d_19 e) ↔ supported check_0e45be31b32d_19 e :=
  review_iff check_0e45be31b32d_19 e
example : tests check_0e45be31b32d_19 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第三十九条（节选）　在用重型汽车、船舶、非道路移动机械等未按照规定安装排放控制系统或者排放控制系统不符合要求，不能达标排放的，应当加装或者更换符合要求的排放控制系统，或者采取其他有效措施。
条件履责分支核对
-/
def check_b092dfed780c_39 : Rule := ⟨"在用重型汽车、船舶、非道路移动机械等未按照规定安装排放控制系统或者排放控制系统不符合要求，不能达标排放的", .caseFact, "", .duty, "加装或者更换符合要求的排放控制系统，或者采取其他有效措施"⟩
theorem rule_b092dfed780c_39 (e : Evidence) :
    favorable (review check_b092dfed780c_39 e) ↔ supported check_b092dfed780c_39 e :=
  review_iff check_b092dfed780c_39 e
example : tests check_b092dfed780c_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第十七条（节选）　按照国家标准规定，属于第I类一般工业固体废物的可直接综合利用，属于第II类一般工业固体废物的，应当集中处理为第I类一般工业固体废物后综合利用。
条件履责分支核对
-/
def check_f22cbfba19cb_17 : Rule := ⟨"按照国家标准规定，属于第I类一般工业固体废物的可直接综合利用，属于第II类一般工业固体废物的", .caseFact, "", .duty, "集中处理为第I类一般工业固体废物后综合利用"⟩
theorem rule_f22cbfba19cb_17 (e : Evidence) :
    favorable (review check_f22cbfba19cb_17 e) ↔ supported check_f22cbfba19cb_17 e :=
  review_iff check_f22cbfba19cb_17 e
example : tests check_f22cbfba19cb_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第三十四条（节选）　市、旗区人民政府及其有关部门在作出重大行政决策时，应当遵守公众参与、专家论证、风险评估、合法性审查、集体讨论决定的法定程序，预防和减少因违法、不当决策引发的社会矛盾。
当时履责分支核对
-/
def check_3d709e33ad1e_34 : Rule := ⟨"市、旗区人民政府及其有关部门在作出重大行政决策时", .atEvent, "", .duty, "遵守公众参与、专家论证、风险评估、合法性审查、集体讨论决定的法定程序，预防和减少因违法、不当决策引发的社会矛盾"⟩
theorem rule_3d709e33ad1e_34 (e : Evidence) :
    favorable (review check_3d709e33ad1e_34 e) ↔ supported check_3d709e33ad1e_34 e :=
  review_iff check_3d709e33ad1e_34 e
example : tests check_3d709e33ad1e_34 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第六条（节选）　政务服务事项目录清单实行动态管理，对因承接、下放、取消、调整等事由变动政务服务事项目录清单的，应当及时更新。
条件履责分支核对
-/
def check_6e673c210492_6 : Rule := ⟨"政务服务事项目录清单实行动态管理，对因承接、下放、取消、调整等事由变动政务服务事项目录清单的", .caseFact, "", .duty, "及时更新"⟩
theorem rule_6e673c210492_6 (e : Evidence) :
    favorable (review check_6e673c210492_6 e) ↔ supported check_6e673c210492_6 e :=
  review_iff check_6e673c210492_6 e
example : tests check_6e673c210492_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
