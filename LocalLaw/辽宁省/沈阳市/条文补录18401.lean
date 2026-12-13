import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第四条（节选）　城市地下空间的开发利用管理应当遵循规划引领、公共优先、分层利用、共享互连、安全可控、节约集约、绿色环保的原则，
首项明确行为的履行义务
-/
def check_bb6f50f8b131_4 : Rule :=
  ⟨"本条适用范围与共同条件", "城市地下空间的开发利用管理", "", "遵循规划引领、公共优先、分层利用、共享互连、安全可控、节约集约、绿色环保的原则", .duty⟩
theorem rule_bb6f50f8b131_4 (e : Evidence) :
    review check_bb6f50f8b131_4 e = outcome check_bb6f50f8b131_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb6f50f8b131_4.context = .yes ∧ e.party check_bb6f50f8b131_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb6f50f8b131_4.action = .yes ∧ qualification check_bb6f50f8b131_4 e = .yes :=
  review_iff check_bb6f50f8b131_4 e
example : tests check_bb6f50f8b131_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第十九条（节选）　国家、省有关主管部门已经批准的涉及空间的规划，与战略规划或者一张蓝图不一致的，应当由市人民政府对不一致的内容及时依法处理，
首项明确行为的履行义务
-/
def check_0126f2501054_19 : Rule :=
  ⟨"国家、省有关主管部门已经批准的涉及空间的规划，与战略规划或者一张蓝图不一致的，", "本分句依上下文确定的适用主体", "", "由市人民政府对不一致的内容及时依法处理", .duty⟩
theorem rule_0126f2501054_19 (e : Evidence) :
    review check_0126f2501054_19 e = outcome check_0126f2501054_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0126f2501054_19.context = .yes ∧ e.party check_0126f2501054_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0126f2501054_19.action = .yes ∧ qualification check_0126f2501054_19 e = .yes :=
  review_iff check_0126f2501054_19 e
example : tests check_0126f2501054_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第二十条（节选）　有关行政管理部门应当依法作出处理，
首项明确行为的履行义务
-/
def check_fe5935cf430c_20 : Rule :=
  ⟨"本条适用范围与共同条件", "有关行政管理部门", "依法", "作出处理", .duty⟩
theorem rule_fe5935cf430c_20 (e : Evidence) :
    review check_fe5935cf430c_20 e = outcome check_fe5935cf430c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe5935cf430c_20.context = .yes ∧ e.party check_fe5935cf430c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe5935cf430c_20.action = .yes ∧ qualification check_fe5935cf430c_20 e = .yes :=
  review_iff check_fe5935cf430c_20 e
example : tests check_fe5935cf430c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第二十三条（节选）　政务部门通过共享平台获取的政务数据资源，只能用于本部门履行职责需要，不得以任何形式提供给第三方，
首项明确行为的禁止行为
-/
def check_b0fc2a046ba2_23 : Rule :=
  ⟨"政务部门通过共享平台获取的政务数据资源，只能用于本部门履行职责需要，", "本分句依上下文确定的适用主体", "", "以任何形式提供给第三方", .ban⟩
theorem rule_b0fc2a046ba2_23 (e : Evidence) :
    review check_b0fc2a046ba2_23 e = outcome check_b0fc2a046ba2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0fc2a046ba2_23.context = .yes ∧ e.party check_b0fc2a046ba2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0fc2a046ba2_23.action = .yes ∧ qualification check_b0fc2a046ba2_23 e = .yes :=
  review_iff check_b0fc2a046ba2_23 e
example : tests check_b0fc2a046ba2_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第二十七条（节选）　用人单位应当依法履行以下告知义务，
首项明确行为的履行义务
-/
def check_2510e7210ace_27 : Rule :=
  ⟨"本条适用范围与共同条件", "用人单位", "依法", "履行以下告知义务", .duty⟩
theorem rule_2510e7210ace_27 (e : Evidence) :
    review check_2510e7210ace_27 e = outcome check_2510e7210ace_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2510e7210ace_27.context = .yes ∧ e.party check_2510e7210ace_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2510e7210ace_27.action = .yes ∧ qualification check_2510e7210ace_27 e = .yes :=
  review_iff check_2510e7210ace_27 e
example : tests check_2510e7210ace_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
