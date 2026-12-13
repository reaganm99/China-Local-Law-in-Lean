import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第四十五条（节选）　环境卫生行政主管部门工作人员有下列行为的，根据情节轻重，给予批评教育、责令停止执行职务或者给予行政处分；构成犯罪的，依法追究刑事责任：（一）未出示证件执法的；（二）未使用财政部门印制的罚没专用收据的；
按引导语核对前两项的归属
-/
def check_82213b7c4ea9_45 : Rule :=
  ⟨"环境卫生行政主管部门工作人员有下列行为的，根据情节轻重，给予批评教育、责令停止执行职务或者给予行政处分；构成犯罪的，依法追究刑事责任", .member, "未出示证件执法的", "未使用财政部门印制的罚没专用收据的"⟩
theorem rule_82213b7c4ea9_45 (e : Evidence) (i : Position) :
    review check_82213b7c4ea9_45 e i = .listed ↔
    e.applies check_82213b7c4ea9_45 i (words check_82213b7c4ea9_45 i) = .yes ∧
    e.fact check_82213b7c4ea9_45 i (words check_82213b7c4ea9_45 i) = .yes :=
  positive_iff check_82213b7c4ea9_45 e i
example : tests check_82213b7c4ea9_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第十条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）着装整洁得体，言行举止文明，不得大声喧哗，不使用低俗语言，不争吵谩骂；（二）等候服务、乘坐电梯时依次排队；
按引导语核对前两项的归属
-/
def check_dfe6c882ef56_10 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定", .member, "着装整洁得体，言行举止文明，不得大声喧哗，不使用低俗语言，不争吵谩骂", "等候服务、乘坐电梯时依次排队"⟩
theorem rule_dfe6c882ef56_10 (e : Evidence) (i : Position) :
    review check_dfe6c882ef56_10 e i = .listed ↔
    e.applies check_dfe6c882ef56_10 i (words check_dfe6c882ef56_10 i) = .yes ∧
    e.fact check_dfe6c882ef56_10 i (words check_dfe6c882ef56_10 i) = .yes :=
  positive_iff check_dfe6c882ef56_10 e i
example : tests check_dfe6c882ef56_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第十二条（节选）　公民应当文明出行，自觉遵守下列规定：（一）驾驶机动车辆应当安全、文明，礼让行人，禁止手持使用电话，规范使用灯光、喇叭；在拥堵、缓行路段按顺序通行；低速通过积水路段，防止积水溅起妨碍他人；主动让行消防车、救护车、军（警）车等执行紧急任务的车辆或者有其他紧急情况的车辆，按规定避让校车；（二）应当按照施划的停车泊位有序停放车辆，不得影响城市市容；
按引导语核对前两项的归属
-/
def check_dfe6c882ef56_12 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定", .member, "驾驶机动车辆应当安全、文明，礼让行人，禁止手持使用电话，规范使用灯光、喇叭；在拥堵、缓行路段按顺序通行；低速通过积水路段，防止积水溅起妨碍他人；主动让行消防车、救护车、军（警）车等执行紧急任务的车辆或者有其他紧急情况的车辆，按规定避让校车", "应当按照施划的停车泊位有序停放车辆，不得影响城市市容"⟩
theorem rule_dfe6c882ef56_12 (e : Evidence) (i : Position) :
    review check_dfe6c882ef56_12 e i = .listed ↔
    e.applies check_dfe6c882ef56_12 i (words check_dfe6c882ef56_12 i) = .yes ∧
    e.fact check_dfe6c882ef56_12 i (words check_dfe6c882ef56_12 i) = .yes :=
  positive_iff check_dfe6c882ef56_12 e i
example : tests check_dfe6c882ef56_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
