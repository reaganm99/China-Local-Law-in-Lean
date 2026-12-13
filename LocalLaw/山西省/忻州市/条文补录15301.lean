import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第三十四条（节选）　农药经营者应当在其经营场所设立农药包装废弃物回收设备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e42f7b6b9aee_34 : Rule :=
  ⟨"农药经营者", "农药经营者", "", "在其经营场所设立农药包装废弃物回收设备", .duty⟩
theorem rule_e42f7b6b9aee_34 (e : Evidence) :
    review check_e42f7b6b9aee_34 e = outcome check_e42f7b6b9aee_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e42f7b6b9aee_34.context = .yes ∧ e.party check_e42f7b6b9aee_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e42f7b6b9aee_34.action = .yes ∧ qualification check_e42f7b6b9aee_34 e = .yes :=
  review_iff check_e42f7b6b9aee_34 e
example : tests check_e42f7b6b9aee_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第十一条（节选）　五台山风景名胜区内的山体、岩石、水体、林草植被、野生动植物、地形地貌等自然景物及其所处环境，园林建筑、文物古迹、石雕石刻、寺庙等人文景物及其所处环境，佛教文化（包含佛教音乐）、民俗民风和红色文化及其纪念地等历史文化和习俗，均属风景名胜资源，应当依法予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0862ef7bf1b2_11 : Rule :=
  ⟨"五台山风景名胜区内的山体、岩石、水体、林草植被、野生动植物、地形地貌等自然景物及其所处环境，园林建筑、文物古迹、石雕石刻、寺庙等人文景物及其所处环境，佛教文化（包含佛教音乐）、民俗民风和红色文化及其纪念地等历史文化和习俗，均属风景名胜资源，", "本分句依上下文确定的适用主体", "依法", "予以保护", .duty⟩
theorem rule_0862ef7bf1b2_11 (e : Evidence) :
    review check_0862ef7bf1b2_11 e = outcome check_0862ef7bf1b2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0862ef7bf1b2_11.context = .yes ∧ e.party check_0862ef7bf1b2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0862ef7bf1b2_11.action = .yes ∧ qualification check_0862ef7bf1b2_11 e = .yes :=
  review_iff check_0862ef7bf1b2_11 e
example : tests check_0862ef7bf1b2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第二十四条（节选）　五台山风景名胜区内具有文化旅游服务资质的经营者，应当在规划的地点按照核定的经营范围从事经营活动，做到文明待客、诚信服务和价格公开公道；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0862ef7bf1b2_24 : Rule :=
  ⟨"五台山风景名胜区内具有文化旅游服务资质的经营者，", "本分句依上下文确定的适用主体", "", "在规划的地点按照核定的经营范围从事经营活动，做到文明待客、诚信服务和价格公开公道", .duty⟩
theorem rule_0862ef7bf1b2_24 (e : Evidence) :
    review check_0862ef7bf1b2_24 e = outcome check_0862ef7bf1b2_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0862ef7bf1b2_24.context = .yes ∧ e.party check_0862ef7bf1b2_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0862ef7bf1b2_24.action = .yes ∧ qualification check_0862ef7bf1b2_24 e = .yes :=
  review_iff check_0862ef7bf1b2_24 e
example : tests check_0862ef7bf1b2_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第十三条（节选）　在城市道路范围内，公安机关交通管理部门根据道路交通情况和机动车停放需求，可以适当设置限时停车、夜间停车等分时段临时占用道路的路内停车泊位。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e15bc0ea569d_13 : Rule :=
  ⟨"在城市道路范围内，公安机关交通管理部门根据道路交通情况和机动车停放需求，", "本分句依上下文确定的适用主体", "", "适当设置限时停车、夜间停车等分时段临时占用道路的路内停车泊位", .choice⟩
theorem rule_e15bc0ea569d_13 (e : Evidence) :
    review check_e15bc0ea569d_13 e = outcome check_e15bc0ea569d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e15bc0ea569d_13.context = .yes ∧ e.party check_e15bc0ea569d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e15bc0ea569d_13.action = .yes ∧ qualification check_e15bc0ea569d_13 e = .yes :=
  review_iff check_e15bc0ea569d_13 e
example : tests check_e15bc0ea569d_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第十一条（节选）　电动车生产者、维修者应当提供电动车废旧电池更换、回收服务，建立台账，并将收集的废旧电池交由生产商回收利用或者交由具有危险废物经营资质的单位统一处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9a31a5a3abc_11 : Rule :=
  ⟨"电动车生产者、维修者", "本分句依上下文确定的适用主体", "", "提供电动车废旧电池更换、回收服务，建立台账，并将收集的废旧电池交由生产商回收利用或者交由具有危险废物经营资质的单位统一处理", .duty⟩
theorem rule_b9a31a5a3abc_11 (e : Evidence) :
    review check_b9a31a5a3abc_11 e = outcome check_b9a31a5a3abc_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9a31a5a3abc_11.context = .yes ∧ e.party check_b9a31a5a3abc_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9a31a5a3abc_11.action = .yes ∧ qualification check_b9a31a5a3abc_11 e = .yes :=
  review_iff check_b9a31a5a3abc_11 e
example : tests check_b9a31a5a3abc_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第十九条（节选）　已登记的电动车被盗、遗失、灭失、不再使用以及因质量原因退车等情形，电动车所有人应当向公安机关交通管理部门申请办理注销登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9a31a5a3abc_19 : Rule :=
  ⟨"已登记的电动车被盗、遗失、灭失、不再使用以及因质量原因退车等情形", "电动车所有人", "", "向公安机关交通管理部门申请办理注销登记", .duty⟩
theorem rule_b9a31a5a3abc_19 (e : Evidence) :
    review check_b9a31a5a3abc_19 e = outcome check_b9a31a5a3abc_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9a31a5a3abc_19.context = .yes ∧ e.party check_b9a31a5a3abc_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9a31a5a3abc_19.action = .yes ∧ qualification check_b9a31a5a3abc_19 e = .yes :=
  review_iff check_b9a31a5a3abc_19 e
example : tests check_b9a31a5a3abc_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
