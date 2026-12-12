import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第二十一条（节选）　经主任会议审议，拟调整立法规划和年度立法计划的，应当重新报请市委审核批准。
条件履责分支核对
-/
def check_a4984693d1e8_21 : Rule := ⟨"经主任会议审议，拟调整立法规划和年度立法计划的", .caseFact, "", .duty, "重新报请市委审核批准"⟩
theorem rule_a4984693d1e8_21 (e : Evidence) :
    favorable (review check_a4984693d1e8_21 e) ↔ supported check_a4984693d1e8_21 e :=
  review_iff check_a4984693d1e8_21 e
example : tests check_a4984693d1e8_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第五十七条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，法制工作委员会可以对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_a4984693d1e8_57 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "法制工作委员会", .permission, "对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_a4984693d1e8_57 (e : Evidence) :
    favorable (review check_a4984693d1e8_57 e) ↔ supported check_a4984693d1e8_57 e :=
  review_iff check_a4984693d1e8_57 e
example : tests check_a4984693d1e8_57 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第十七条（节选）　已经投入使用的医院、学校、商贸区、居民住宅区等停车矛盾突出的重点区域未配建停车场或者未达到停车场配建标准的，市、县（市、区）人民政府应当组织、督促相关单位实施改造，扩大区域停车容量，缓解停车矛盾。
条件履责分支核对
-/
def check_75f9b2eea2da_17 : Rule := ⟨"已经投入使用的医院、学校、商贸区、居民住宅区等停车矛盾突出的重点区域未配建停车场或者未达到停车场配建标准的", .caseFact, "市、县（市、区）人民政府", .duty, "组织、督促相关单位实施改造，扩大区域停车容量，缓解停车矛盾"⟩
theorem rule_75f9b2eea2da_17 (e : Evidence) :
    favorable (review check_75f9b2eea2da_17 e) ↔ supported check_75f9b2eea2da_17 e :=
  review_iff check_75f9b2eea2da_17 e
example : tests check_75f9b2eea2da_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第十七条（节选）　业主委员会委员经递补人数仍不过半数，或者业主委员会拒不依法履行职责损害业主权益的，物业所在地街道办事处、乡（镇）人民政府应当组织召开业主大会临时会议，重新选举业主委员会。
条件履责分支核对
-/
def check_c1de956f4ed7_17 : Rule := ⟨"业主委员会委员经递补人数仍不过半数，或者业主委员会拒不依法履行职责损害业主权益的", .caseFact, "物业所在地街道办事处、乡（镇）人民政府", .duty, "组织召开业主大会临时会议，重新选举业主委员会"⟩
theorem rule_c1de956f4ed7_17 (e : Evidence) :
    favorable (review check_c1de956f4ed7_17 e) ↔ supported check_c1de956f4ed7_17 e :=
  review_iff check_c1de956f4ed7_17 e
example : tests check_c1de956f4ed7_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第三十二条（节选）　发生电梯事故、存在严重事故隐患未及时消除，或者存在其他安全问题的，市场监督管理部门可以约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除安全隐患。
条件授权分支核对
-/
def check_902c95b2f951_32 : Rule := ⟨"发生电梯事故、存在严重事故隐患未及时消除，或者存在其他安全问题的", .caseFact, "市场监督管理部门", .permission, "约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除安全隐患"⟩
theorem rule_902c95b2f951_32 (e : Evidence) :
    favorable (review check_902c95b2f951_32 e) ↔ supported check_902c95b2f951_32 e :=
  review_iff check_902c95b2f951_32 e
example : tests check_902c95b2f951_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
