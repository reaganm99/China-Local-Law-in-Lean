import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第三十一条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_a7ab5fc4ae73_31 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_a7ab5fc4ae73_31 (e : Evidence) :
    favorable (review check_a7ab5fc4ae73_31 e) ↔ supported check_a7ab5fc4ae73_31 e :=
  review_iff check_a7ab5fc4ae73_31 e
example : tests check_a7ab5fc4ae73_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第五十五条（节选）　经立法后评估认为需要对地方性法规进行修改、废止的，可以由有提案权的提案人依照法定程序向市人民代表大会或者常务委员会提出修改、废止的议案。
条件授权分支核对
-/
def check_a7ab5fc4ae73_55 : Rule := ⟨"经立法后评估认为需要对地方性法规进行修改、废止的", .caseFact, "", .permission, "由有提案权的提案人依照法定程序向市人民代表大会或者常务委员会提出修改、废止的议案"⟩
theorem rule_a7ab5fc4ae73_55 (e : Evidence) :
    favorable (review check_a7ab5fc4ae73_55 e) ↔ supported check_a7ab5fc4ae73_55 e :=
  review_iff check_a7ab5fc4ae73_55 e
example : tests check_a7ab5fc4ae73_55 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第十六条（节选）　安装施工在墙体开孔打洞的，施工单位应当及时修补，保持原有的形态和色彩。
条件履责分支核对
-/
def check_70b5883bd33c_16 : Rule := ⟨"安装施工在墙体开孔打洞的", .caseFact, "施工单位", .duty, "及时修补，保持原有的形态和色彩"⟩
theorem rule_70b5883bd33c_16 (e : Evidence) :
    favorable (review check_70b5883bd33c_16 e) ↔ supported check_70b5883bd33c_16 e :=
  review_iff check_70b5883bd33c_16 e
example : tests check_70b5883bd33c_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第二十一条（节选）　确因建设等特殊需要，经城乡规划或者市容和环境卫生管理部门批准临时堆放物料、搭建非永久性建(构)筑物和其他设施的，应当保持周围环境整洁，并在规定期限内清理、拆除。
条件履责分支核对
-/
def check_70b5883bd33c_21 : Rule := ⟨"确因建设等特殊需要，经城乡规划或者市容和环境卫生管理部门批准临时堆放物料、搭建非永久性建(构)筑物和其他设施的", .caseFact, "", .duty, "保持周围环境整洁，并在规定期限内清理、拆除"⟩
theorem rule_70b5883bd33c_21 (e : Evidence) :
    favorable (review check_70b5883bd33c_21 e) ↔ supported check_70b5883bd33c_21 e :=
  review_iff check_70b5883bd33c_21 e
example : tests check_70b5883bd33c_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第四十一条（节选）　从事车辆清洗、维修，废品收购和废弃物接纳作业的，应当保持经营场所周围环境卫生整洁，防止污水外流或者废弃物散落。
条件履责分支核对
-/
def check_70b5883bd33c_41 : Rule := ⟨"从事车辆清洗、维修，废品收购和废弃物接纳作业的", .caseFact, "", .duty, "保持经营场所周围环境卫生整洁，防止污水外流或者废弃物散落"⟩
theorem rule_70b5883bd33c_41 (e : Evidence) :
    favorable (review check_70b5883bd33c_41 e) ↔ supported check_70b5883bd33c_41 e :=
  review_iff check_70b5883bd33c_41 e
example : tests check_70b5883bd33c_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第二十二条（节选）　对仍不分类的，可以拒绝接收，同时向所在地城市市容和环境卫生主管部门报告。
条件授权分支核对
-/
def check_640436e9e365_22 : Rule := ⟨"对仍不分类的", .caseFact, "", .permission, "拒绝接收，同时向所在地城市市容和环境卫生主管部门报告"⟩
theorem rule_640436e9e365_22 (e : Evidence) :
    favorable (review check_640436e9e365_22 e) ↔ supported check_640436e9e365_22 e :=
  review_iff check_640436e9e365_22 e
example : tests check_640436e9e365_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
