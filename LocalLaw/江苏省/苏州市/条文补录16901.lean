import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第三十条（节选）　建筑幕墙或者外墙外保温系统出现下列情形之一时，房屋使用安全责任人应当委托房屋安全鉴定机构进行安全鉴定：（一）自竣工验收合格之日起，每使用十年的；（二）建筑幕墙面板、连接构件或者局部墙面等出现异常变形、脱落、爆裂等现象的；
按共同前提逐项核对前两项归属
-/
def check_5d58f81c4c83_30 : Rule :=
  ⟨"建筑幕墙或者外墙外保温系统出现下列情形之一时，房屋使用安全责任人应当委托房屋安全鉴定机构进行安全鉴定", .member, "自竣工验收合格之日起，每使用十年的", "建筑幕墙面板、连接构件或者局部墙面等出现异常变形、脱落、爆裂等现象的"⟩
theorem rule_5d58f81c4c83_30 (e : Evidence) (i : Position) :
    review check_5d58f81c4c83_30 e i = .listed ↔
    e.applies check_5d58f81c4c83_30 i (words check_5d58f81c4c83_30 i) = .yes ∧
    e.fact check_5d58f81c4c83_30 i (words check_5d58f81c4c83_30 i) = .yes :=
  positive_iff check_5d58f81c4c83_30 e i
example : tests check_5d58f81c4c83_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第二十七条（节选）　在电信网络方面，重点治理下列不文明行为：（一）违反规定获取、公开或者泄露他人个人信息和隐私；（二）编造、发布、传播互联网不良信息，发生突发事件时发表不当评述；
按共同前提逐项核对前两项归属
-/
def check_92cac1c3cecb_27 : Rule :=
  ⟨"在电信网络方面，重点治理下列不文明行为", .member, "违反规定获取、公开或者泄露他人个人信息和隐私", "编造、发布、传播互联网不良信息，发生突发事件时发表不当评述"⟩
theorem rule_92cac1c3cecb_27 (e : Evidence) (i : Position) :
    review check_92cac1c3cecb_27 e i = .listed ↔
    e.applies check_92cac1c3cecb_27 i (words check_92cac1c3cecb_27 i) = .yes ∧
    e.fact check_92cac1c3cecb_27 i (words check_92cac1c3cecb_27 i) = .yes :=
  positive_iff check_92cac1c3cecb_27 e i
example : tests check_92cac1c3cecb_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
