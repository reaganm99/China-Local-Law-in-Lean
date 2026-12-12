import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第五十三条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作委员会可以对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_5da7cfe53458_53 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会法制工作委员会", .permission, "对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_5da7cfe53458_53 (e : Evidence) :
    favorable (review check_5da7cfe53458_53 e) ↔ supported check_5da7cfe53458_53 e :=
  review_iff check_5da7cfe53458_53 e
example : tests check_5da7cfe53458_53 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第十五条（节选）　因设备安装、线路敷设和维修，需临时占用、挖掘消防车通道和消防车登高操作场地，有可能影响灭火救援的，有关单位必须事先通知当地消防救援机构、居民住宅区的物业服务企业或者其消防安全管理人，并及时恢复原状。
条件履责分支核对
-/
def check_f236c8fc8fb0_15 : Rule := ⟨"因设备安装、线路敷设和维修，需临时占用、挖掘消防车通道和消防车登高操作场地，有可能影响灭火救援的", .caseFact, "有关单位", .duty, "事先通知当地消防救援机构、居民住宅区的物业服务企业或者其消防安全管理人，并及时恢复原状"⟩
theorem rule_f236c8fc8fb0_15 (e : Evidence) :
    favorable (review check_f236c8fc8fb0_15 e) ↔ supported check_f236c8fc8fb0_15 e :=
  review_iff check_f236c8fc8fb0_15 e
example : tests check_f236c8fc8fb0_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第二十一条（节选）　市人民政府和流域内县（市、区）人民政府水行政主管部门开发、利用和调节、调度水资源时，应当统筹兼顾，维持河道的合理流量和湖泊、水库以及地下水体的合理水位，保障基本生态用水。
当时履责分支核对
-/
def check_9e1b5bf1216a_21 : Rule := ⟨"市人民政府和流域内县（市、区）人民政府水行政主管部门开发、利用和调节、调度水资源时", .atEvent, "", .duty, "统筹兼顾，维持河道的合理流量和湖泊、水库以及地下水体的合理水位，保障基本生态用水"⟩
theorem rule_9e1b5bf1216a_21 (e : Evidence) :
    favorable (review check_9e1b5bf1216a_21 e) ↔ supported check_9e1b5bf1216a_21 e :=
  review_iff check_9e1b5bf1216a_21 e
example : tests check_9e1b5bf1216a_21 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第四十三条（节选）　发生电梯事故、存在事故隐患未及时消除或者存在其他安全管理问题的，电梯所在地县（市、区）人民政府特种设备安全监督管理部门可以约谈有关单位负责人，督促其落实电梯安全责任。
条件授权分支核对
-/
def check_06d3b005f081_43 : Rule := ⟨"发生电梯事故、存在事故隐患未及时消除或者存在其他安全管理问题的", .caseFact, "电梯所在地县（市、区）人民政府特种设备安全监督管理部门", .permission, "约谈有关单位负责人，督促其落实电梯安全责任"⟩
theorem rule_06d3b005f081_43 (e : Evidence) :
    favorable (review check_06d3b005f081_43 e) ↔ supported check_06d3b005f081_43 e :=
  review_iff check_06d3b005f081_43 e
example : tests check_06d3b005f081_43 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
