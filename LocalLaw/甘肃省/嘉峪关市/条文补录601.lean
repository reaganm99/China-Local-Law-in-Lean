import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第二十六条（节选）　从事犬只经营、诊疗活动的，应当依法办理登记注册，并接受市场监督管理部门和农业农村部门的监督检查。
条件下的两项义务
-/
def check_16ad97ea7912_26 : Branch := ⟨.dd, "从事犬只经营、诊疗活动的", "", "依法办理登记注册", "接受市场监督管理部门和农业农村部门的监督检查"⟩
theorem rule_16ad97ea7912_26 (e) :
    evaluate check_16ad97ea7912_26 e = .opposed ↔ Violated check_16ad97ea7912_26 e :=
  conflict_iff _ _
example : tests check_16ad97ea7912_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第二十七条（节选）　从事犬只经营、诊疗活动的，应当按照规定对经营的犬只进行免疫接种；
分句条件义务
-/
def check_16ad97ea7912_27 : Branch := ⟨.d, "从事犬只经营、诊疗活动的", "", "按照规定对经营的犬只进行免疫接种", ""⟩
theorem rule_16ad97ea7912_27 (e) :
    evaluate check_16ad97ea7912_27 e = .opposed ↔ Violated check_16ad97ea7912_27 e :=
  conflict_iff _ _
example : tests check_16ad97ea7912_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第十四条（节选）　资料不齐全的，应当在约定时间内补齐。
分句条件义务
-/
def check_7aabbf2f887c_14 : Branch := ⟨.d, "资料不齐全的", "", "在约定时间内补齐", ""⟩
theorem rule_7aabbf2f887c_14 (e) :
    evaluate check_7aabbf2f887c_14 e = .opposed ↔ Violated check_7aabbf2f887c_14 e :=
  conflict_iff _ _
example : tests check_7aabbf2f887c_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第六十四条（节选）　业主、物业使用人装饰装修房屋的，应当事先告知物业服务人，并配合其进行必要的现场检查。
条件下的两项义务
-/
def check_7aabbf2f887c_64 : Branch := ⟨.dd, "业主、物业使用人装饰装修房屋的", "", "事先告知物业服务人", "配合其进行必要的现场检查"⟩
theorem rule_7aabbf2f887c_64 (e) :
    evaluate check_7aabbf2f887c_64 e = .opposed ↔ Violated check_7aabbf2f887c_64 e :=
  conflict_iff _ _
example : tests check_7aabbf2f887c_64 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第二十二条（节选）　新建城市道路时，应当按照林荫道路标准建设；
分句条件义务
-/
def check_8abb29f24d27_22 : Branch := ⟨.d, "新建城市道路时", "", "按照林荫道路标准建设", ""⟩
theorem rule_8abb29f24d27_22 (e) :
    evaluate check_8abb29f24d27_22 e = .opposed ↔ Violated check_8abb29f24d27_22 e :=
  conflict_iff _ _
example : tests check_8abb29f24d27_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第三十二条（节选）　任何单位和个人不得擅自改变城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被，不得擅自占用城市绿化用地。
两项禁止
-/
def check_8abb29f24d27_32 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被", "擅自占用城市绿化用地"⟩
theorem rule_8abb29f24d27_32 (e) :
    evaluate check_8abb29f24d27_32 e = .opposed ↔ Violated check_8abb29f24d27_32 e :=
  conflict_iff _ _
example : tests check_8abb29f24d27_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第三十六条（节选）　因树木生长影响人身、交通、管线等安全或者采光的，绿化管护责任人应当按照绿地养护技术规范及时组织修剪树木、消除影响；
分句条件义务
-/
def check_8abb29f24d27_36 : Branch := ⟨.d, "因树木生长影响人身、交通、管线等安全或者采光的", "绿化管护责任人", "按照绿地养护技术规范及时组织修剪树木、消除影响", ""⟩
theorem rule_8abb29f24d27_36 (e) :
    evaluate check_8abb29f24d27_36 e = .opposed ↔ Violated check_8abb29f24d27_36 e :=
  conflict_iff _ _
example : tests check_8abb29f24d27_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
