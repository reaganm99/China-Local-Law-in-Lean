import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第十七条（节选）　名城保护范围内禁止下列行为：（一）建设与整体风貌、建设风格不相协调的建（构）筑物，损害原有建筑风格、景观、视廊、环境的整体性；（二）损毁或者擅自拆除确定保护的历史建筑；
按引导语核对前两项禁止事项
-/
def check_0fee583408cd_17 : Rule :=
  ⟨"名城保护范围内禁止下列行为", .ban, "建设与整体风貌、建设风格不相协调的建（构）筑物，损害原有建筑风格、景观、视廊、环境的整体性", "损毁或者擅自拆除确定保护的历史建筑"⟩
theorem rule_0fee583408cd_17 (e : Evidence) (i : Position) :
    review check_0fee583408cd_17 e i = .prohibited ↔
    e.applies check_0fee583408cd_17 i (words check_0fee583408cd_17 i) = .yes ∧
    e.fact check_0fee583408cd_17 i (words check_0fee583408cd_17 i) = .yes :=
  positive_iff check_0fee583408cd_17 e i
example : tests check_0fee583408cd_17 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第十一条（节选）　公民应当践行社会主义核心价值观，弘扬中华民族传统美德，加强社会公德、职业道德、家庭美德、个人品德修养，遵守下列文明行为规范：（一）遵守公共礼仪，在公共场所着装整洁，举止得体，语言文明；（二）遵守公共秩序，上下楼梯、乘用电梯、乘坐公共交通工具、购买商品和接受服务时，依次有序，主动为老、弱、病、残、孕、幼和怀抱婴儿等需要照顾的特殊乘客让座；
按引导语核对前两项义务
-/
def check_d9f392250866_11 : Rule :=
  ⟨"公民应当践行社会主义核心价值观，弘扬中华民族传统美德，加强社会公德、职业道德、家庭美德、个人品德修养，遵守下列文明行为规范", .must, "遵守公共礼仪，在公共场所着装整洁，举止得体，语言文明", "遵守公共秩序，上下楼梯、乘用电梯、乘坐公共交通工具、购买商品和接受服务时，依次有序，主动为老、弱、病、残、孕、幼和怀抱婴儿等需要照顾的特殊乘客让座"⟩
theorem rule_d9f392250866_11 (e : Evidence) (i : Position) :
    review check_d9f392250866_11 e i = .fulfilled ↔
    e.applies check_d9f392250866_11 i (words check_d9f392250866_11 i) = .yes ∧
    e.fact check_d9f392250866_11 i (words check_d9f392250866_11 i) = .yes :=
  positive_iff check_d9f392250866_11 e i
example : tests check_d9f392250866_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
