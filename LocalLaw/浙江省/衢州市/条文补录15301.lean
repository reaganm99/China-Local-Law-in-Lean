import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第五条（节选）　市、县（市、区）人民政府应当将养犬管理工作纳入基层治理体系，建立养犬管理工作协调和保障机制，将养犬管理工作经费纳入本级财政预算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19c6fb9332c4_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "将养犬管理工作纳入基层治理体系，建立养犬管理工作协调和保障机制，将养犬管理工作经费纳入本级财政预算", .duty⟩
theorem rule_19c6fb9332c4_5 (e : Evidence) :
    review check_19c6fb9332c4_5 e = outcome check_19c6fb9332c4_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_19c6fb9332c4_5.context = .yes ∧ e.party check_19c6fb9332c4_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19c6fb9332c4_5.action = .yes ∧ qualification check_19c6fb9332c4_5 e = .yes :=
  review_iff check_19c6fb9332c4_5 e
example : tests check_19c6fb9332c4_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第六条（节选）　财政、卫生健康、住房和城乡建设、交通运输等部门应当在职责范围内协助做好养犬管理的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19c6fb9332c4_6 : Rule :=
  ⟨"财政、卫生健康、住房和城乡建设、交通运输等部门", "财政、卫生健康、住房和城乡建设、交通运输等部门", "", "在职责范围内协助做好养犬管理的相关工作", .duty⟩
theorem rule_19c6fb9332c4_6 (e : Evidence) :
    review check_19c6fb9332c4_6 e = outcome check_19c6fb9332c4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_19c6fb9332c4_6.context = .yes ∧ e.party check_19c6fb9332c4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19c6fb9332c4_6.action = .yes ∧ qualification check_19c6fb9332c4_6 e = .yes :=
  review_iff check_19c6fb9332c4_6 e
example : tests check_19c6fb9332c4_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第十七条（节选）　养犬登记有效期届满后未办理延续登记的，综合行政执法部门应当予以注销养犬登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19c6fb9332c4_17 : Rule :=
  ⟨"养犬登记有效期届满后未办理延续登记的", "综合行政执法部门", "", "予以注销养犬登记", .duty⟩
theorem rule_19c6fb9332c4_17 (e : Evidence) :
    review check_19c6fb9332c4_17 e = outcome check_19c6fb9332c4_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_19c6fb9332c4_17.context = .yes ∧ e.party check_19c6fb9332c4_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19c6fb9332c4_17.action = .yes ∧ qualification check_19c6fb9332c4_17 e = .yes :=
  review_iff check_19c6fb9332c4_17 e
example : tests check_19c6fb9332c4_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第二十七条（节选）　建筑施工企业或者农村建筑工匠不得为未取得宅基地用地审批和乡村建设规划许可的建房村民提供施工服务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7005fb61a04_27 : Rule :=
  ⟨"建筑施工企业或者农村建筑工匠", "本分句依上下文确定的适用主体", "", "为未取得宅基地用地审批和乡村建设规划许可的建房村民提供施工服务", .ban⟩
theorem rule_b7005fb61a04_27 (e : Evidence) :
    review check_b7005fb61a04_27 e = outcome check_b7005fb61a04_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7005fb61a04_27.context = .yes ∧ e.party check_b7005fb61a04_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7005fb61a04_27.action = .yes ∧ qualification check_b7005fb61a04_27 e = .yes :=
  review_iff check_b7005fb61a04_27 e
example : tests check_b7005fb61a04_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第十五条（节选）　公安机关交通管理部门在办理电动自行车登记时，应当采取发放安全驾驶宣传资料、播放录像等方式，对驾驶人进行道路交通安全法律法规教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1fa2ea23285b_15 : Rule :=
  ⟨"公安机关交通管理部门在办理电动自行车登记时，", "本分句依上下文确定的适用主体", "", "采取发放安全驾驶宣传资料、播放录像等方式，对驾驶人进行道路交通安全法律法规教育", .duty⟩
theorem rule_1fa2ea23285b_15 (e : Evidence) :
    review check_1fa2ea23285b_15 e = outcome check_1fa2ea23285b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fa2ea23285b_15.context = .yes ∧ e.party check_1fa2ea23285b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fa2ea23285b_15.action = .yes ∧ qualification check_1fa2ea23285b_15 e = .yes :=
  review_iff check_1fa2ea23285b_15 e
example : tests check_1fa2ea23285b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第十五条（节选）　业主共有的电梯，未委托物业服务企业或者他人管理的，共有人应当协商确定管理责任人；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3bfcc3faa787_15 : Rule :=
  ⟨"业主共有的电梯，未委托物业服务企业或者他人管理的，共有人", "本分句依上下文确定的适用主体", "", "协商确定管理责任人", .duty⟩
theorem rule_3bfcc3faa787_15 (e : Evidence) :
    review check_3bfcc3faa787_15 e = outcome check_3bfcc3faa787_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bfcc3faa787_15.context = .yes ∧ e.party check_3bfcc3faa787_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bfcc3faa787_15.action = .yes ∧ qualification check_3bfcc3faa787_15 e = .yes :=
  review_iff check_3bfcc3faa787_15 e
example : tests check_3bfcc3faa787_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第二十条（节选）　县（市、区）社会治安综合治理机构和乡（镇）、街道矛盾纠纷受理平台应当实行矛盾纠纷一窗受理、精准分流、依法办理、闭环管理，并通过对受理的矛盾纠纷赋码或者其他方式为当事人查询办理进度、结果等信息提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f84fb5fab109_20 : Rule :=
  ⟨"县（市、区）社会治安综合治理机构和乡（镇）、街道矛盾纠纷受理平台", "本分句依上下文确定的适用主体", "", "实行矛盾纠纷一窗受理、精准分流、依法办理、闭环管理，并通过对受理的矛盾纠纷赋码或者其他方式为当事人查询办理进度、结果等信息提供便利", .duty⟩
theorem rule_f84fb5fab109_20 (e : Evidence) :
    review check_f84fb5fab109_20 e = outcome check_f84fb5fab109_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f84fb5fab109_20.context = .yes ∧ e.party check_f84fb5fab109_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f84fb5fab109_20.action = .yes ∧ qualification check_f84fb5fab109_20 e = .yes :=
  review_iff check_f84fb5fab109_20 e
example : tests check_f84fb5fab109_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
