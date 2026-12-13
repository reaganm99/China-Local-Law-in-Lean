import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第十一条（节选）　在维护公共秩序方面，自觉遵守下列文明行为规范：（一）举止得体、着装整洁，语言文明、不大声喧哗；（二）观看电影、演出、比赛和参观展览时，遵守礼仪规范和场馆秩序，不影响他人；
按引导语核对前两项的归属
-/
def check_e609d94b809c_11 : Rule :=
  ⟨"在维护公共秩序方面，自觉遵守下列文明行为规范", .member, "举止得体、着装整洁，语言文明、不大声喧哗", "观看电影、演出、比赛和参观展览时，遵守礼仪规范和场馆秩序，不影响他人"⟩
theorem rule_e609d94b809c_11 (e : Evidence) (i : Position) :
    review check_e609d94b809c_11 e i = .listed ↔
    e.applies check_e609d94b809c_11 i (words check_e609d94b809c_11 i) = .yes ∧
    e.fact check_e609d94b809c_11 i (words check_e609d94b809c_11 i) = .yes :=
  positive_iff check_e609d94b809c_11 e i
example : tests check_e609d94b809c_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第十二条（节选）　在维护公共环境卫生方面，自觉遵守下列文明行为规范：（一）不在禁止吸烟的场所吸烟；（二）不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、口香糖等废弃物；
按引导语核对前两项的归属
-/
def check_e609d94b809c_12 : Rule :=
  ⟨"在维护公共环境卫生方面，自觉遵守下列文明行为规范", .member, "不在禁止吸烟的场所吸烟", "不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、口香糖等废弃物"⟩
theorem rule_e609d94b809c_12 (e : Evidence) (i : Position) :
    review check_e609d94b809c_12 e i = .listed ↔
    e.applies check_e609d94b809c_12 i (words check_e609d94b809c_12 i) = .yes ∧
    e.fact check_e609d94b809c_12 i (words check_e609d94b809c_12 i) = .yes :=
  positive_iff check_e609d94b809c_12 e i
example : tests check_e609d94b809c_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第十三条（节选）　在维护交通秩序方面，自觉遵守下列文明行为规范：（一）按照道路标志、标线、交通信号灯指示通行；（二）驾驶机动车应当按规定使用安全带，规范使用车灯、喇叭，不抢行，礼让行人，避让应急车辆，车内人员不向车外抛掷、抛洒物品；
按引导语核对前两项的归属
-/
def check_e609d94b809c_13 : Rule :=
  ⟨"在维护交通秩序方面，自觉遵守下列文明行为规范", .member, "按照道路标志、标线、交通信号灯指示通行", "驾驶机动车应当按规定使用安全带，规范使用车灯、喇叭，不抢行，礼让行人，避让应急车辆，车内人员不向车外抛掷、抛洒物品"⟩
theorem rule_e609d94b809c_13 (e : Evidence) (i : Position) :
    review check_e609d94b809c_13 e i = .listed ↔
    e.applies check_e609d94b809c_13 i (words check_e609d94b809c_13 i) = .yes ∧
    e.fact check_e609d94b809c_13 i (words check_e609d94b809c_13 i) = .yes :=
  positive_iff check_e609d94b809c_13 e i
example : tests check_e609d94b809c_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第二十四条（节选）　重点治理下列不文明行为：（一）在公共场所大声喧哗、不按顺序排队、插队；（二）随地吐痰、便溺，乱扔烟蒂、纸屑等废弃物，随意倾倒垃圾、污水，随意焚烧垃圾；
按引导语核对前两项的归属
-/
def check_e609d94b809c_24 : Rule :=
  ⟨"重点治理下列不文明行为", .member, "在公共场所大声喧哗、不按顺序排队、插队", "随地吐痰、便溺，乱扔烟蒂、纸屑等废弃物，随意倾倒垃圾、污水，随意焚烧垃圾"⟩
theorem rule_e609d94b809c_24 (e : Evidence) (i : Position) :
    review check_e609d94b809c_24 e i = .listed ↔
    e.applies check_e609d94b809c_24 i (words check_e609d94b809c_24 i) = .yes ∧
    e.fact check_e609d94b809c_24 i (words check_e609d94b809c_24 i) = .yes :=
  positive_iff check_e609d94b809c_24 e i
example : tests check_e609d94b809c_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
