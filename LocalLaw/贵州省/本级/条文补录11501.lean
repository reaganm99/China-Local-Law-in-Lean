import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第八条（节选）　除国家征用土地和集体经济组织依法进行产权交易外，任何组织和个人不得擅自改变集体资产的性质。
禁止分支的明文例外
-/
def check_32375b969118_8 : Rule :=
  ⟨"除国家征用土地和集体经济组织依法进行产权交易外，任何组织和个人不得擅自改变集体资产的性质。", "任何组织和个人不得擅自改变集体资产的性质", "国家征用土地和集体经济组织依法进行产权交易", .ban⟩
theorem rule_32375b969118_8 (e : Evidence) :
    (review check_32375b969118_8 e = .setAside ↔ e.generalCase check_32375b969118_8.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_32375b969118_8.exception = .yes) ∧
    (e.generalCase check_32375b969118_8.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_32375b969118_8.exception = .no → review check_32375b969118_8 e = active check_32375b969118_8 e) :=
  ⟨exception_iff check_32375b969118_8 e, ordinary check_32375b969118_8 e⟩
example : tests check_32375b969118_8 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第六十二条（节选）　2005年10月1日前合法取得的城市公共交通特许经营权出让期届满的，可以按照原期限有偿顺延一轮，已经顺延的除外。
选择分支的明文例外
-/
def check_92abd2f60118_62 : Rule :=
  ⟨"2005年10月1日前合法取得的城市公共交通特许经营权出让期届满的，可以按照原期限有偿顺延一轮，已经顺延的除外。", "2005年10月1日前合法取得的城市公共交通特许经营权出让期届满的，可以按照原期限有偿顺延一轮", "已经顺延的", .option⟩
theorem rule_92abd2f60118_62 (e : Evidence) :
    (review check_92abd2f60118_62 e = .setAside ↔ e.generalCase check_92abd2f60118_62.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_92abd2f60118_62.exception = .yes) ∧
    (e.generalCase check_92abd2f60118_62.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_92abd2f60118_62.exception = .no → review check_92abd2f60118_62 e = active check_92abd2f60118_62 e) :=
  ⟨exception_iff check_92abd2f60118_62 e, ordinary check_92abd2f60118_62 e⟩
example : tests check_92abd2f60118_62 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第二十七条（节选）　除茶叶衍生品的生产加工外，禁止在茶叶加工中添加糖分、甜味剂、色素、香精等外源物质。
禁止分支的明文例外
-/
def check_4d625032bfb3_27 : Rule :=
  ⟨"除茶叶衍生品的生产加工外，禁止在茶叶加工中添加糖分、甜味剂、色素、香精等外源物质。", "禁止在茶叶加工中添加糖分、甜味剂、色素、香精等外源物质", "茶叶衍生品的生产加工", .ban⟩
theorem rule_4d625032bfb3_27 (e : Evidence) :
    (review check_4d625032bfb3_27 e = .setAside ↔ e.generalCase check_4d625032bfb3_27.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_4d625032bfb3_27.exception = .yes) ∧
    (e.generalCase check_4d625032bfb3_27.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_4d625032bfb3_27.exception = .no → review check_4d625032bfb3_27 e = active check_4d625032bfb3_27 e) :=
  ⟨exception_iff check_4d625032bfb3_27 e, ordinary check_4d625032bfb3_27 e⟩
example : tests check_4d625032bfb3_27 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
