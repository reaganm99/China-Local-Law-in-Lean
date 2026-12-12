import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第五条（节选）　本市城乡规划应当包括：（一）本市行政区域内城市总体规划；（二）县（市）人民政府所在地镇和其他镇总体规划、控制性详细规划、乡规划和村庄规划；
列举前两项分别核对
-/
def check_3b41a35a9a30_5 : Rule :=
  ⟨"本市城乡规划应当包括", .must, "本市行政区域内城市总体规划", "县（市）人民政府所在地镇和其他镇总体规划、控制性详细规划、乡规划和村庄规划"⟩
theorem rule_3b41a35a9a30_5 (e : Evidence) (i : Position) :
    review check_3b41a35a9a30_5 e i = .fulfilled ↔
    e.applies check_3b41a35a9a30_5 i (words check_3b41a35a9a30_5 i) = .yes ∧
    e.fact check_3b41a35a9a30_5 i (words check_3b41a35a9a30_5 i) = .yes :=
  positive_iff check_3b41a35a9a30_5 e i
example : tests check_3b41a35a9a30_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第七条（节选）　教育督导机构的主要职责是：（一）统筹规划、组织实施教育督导工作，制定教育督导工作制度；（二）对本级人民政府有关部门、下级人民政府及其有关部门依法履行教育职责的情况进行督导；
列举前两项归类核对
-/
def check_93e1e9685eff_7 : Rule :=
  ⟨"教育督导机构的主要职责是", .member, "统筹规划、组织实施教育督导工作，制定教育督导工作制度", "对本级人民政府有关部门、下级人民政府及其有关部门依法履行教育职责的情况进行督导"⟩
theorem rule_93e1e9685eff_7 (e : Evidence) (i : Position) :
    review check_93e1e9685eff_7 e i = .listed ↔
    e.applies check_93e1e9685eff_7 i (words check_93e1e9685eff_7 i) = .yes ∧
    e.fact check_93e1e9685eff_7 i (words check_93e1e9685eff_7 i) = .yes :=
  positive_iff check_93e1e9685eff_7 e i
example : tests check_93e1e9685eff_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第二十五条（节选）　既有建筑节能改造包括下列内容：（一）建筑围护结构改造；（二）建筑物室内供热系统改造；
列举前两项归类核对
-/
def check_55810b30d087_25 : Rule :=
  ⟨"既有建筑节能改造包括下列内容", .member, "建筑围护结构改造", "建筑物室内供热系统改造"⟩
theorem rule_55810b30d087_25 (e : Evidence) (i : Position) :
    review check_55810b30d087_25 e i = .listed ↔
    e.applies check_55810b30d087_25 i (words check_55810b30d087_25 i) = .yes ∧
    e.fact check_55810b30d087_25 i (words check_55810b30d087_25 i) = .yes :=
  positive_iff check_55810b30d087_25 e i
example : tests check_55810b30d087_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第十二条（节选）　邮政企业、快递企业应当在其营业场所公示或者以其他方式公布以下内容：（一）营业场所名称、服务种类、营业时间、服务范围、服务标准、资费标准；（二）邮件、快件和汇款的查询及损失赔偿办法；
列举前两项分别核对
-/
def check_b4208d65eeef_12 : Rule :=
  ⟨"邮政企业、快递企业应当在其营业场所公示或者以其他方式公布以下内容", .must, "营业场所名称、服务种类、营业时间、服务范围、服务标准、资费标准", "邮件、快件和汇款的查询及损失赔偿办法"⟩
theorem rule_b4208d65eeef_12 (e : Evidence) (i : Position) :
    review check_b4208d65eeef_12 e i = .fulfilled ↔
    e.applies check_b4208d65eeef_12 i (words check_b4208d65eeef_12 i) = .yes ∧
    e.fact check_b4208d65eeef_12 i (words check_b4208d65eeef_12 i) = .yes :=
  positive_iff check_b4208d65eeef_12 e i
example : tests check_b4208d65eeef_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
