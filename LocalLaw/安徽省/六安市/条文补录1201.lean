import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第十九条（节选）　犬只伤害他人的，养犬人应当及时将被伤害人送至医疗机构诊治。
及时办理
-/
def check_eca105f5abf1_19 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "及时", "将被伤害人送至医疗机构诊治"⟩
theorem rule_eca105f5abf1_19 (e : Evidence) :
    review check_eca105f5abf1_19 e = .complete ↔ fulfilled check_eca105f5abf1_19 e :=
  complete_iff check_eca105f5abf1_19 e
example : tests check_eca105f5abf1_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第二十一条（节选）　犬只因病死亡或者死因不明的，应当按照国家有关规定做好无害化处理，
依指定依据办理
-/
def check_eca105f5abf1_21 : Rule := ⟨.basis, "犬只因病死亡或者死因不明的，", "按照国家有关规定", "做好无害化处理"⟩
theorem rule_eca105f5abf1_21 (e : Evidence) :
    review check_eca105f5abf1_21 e = .complete ↔ fulfilled check_eca105f5abf1_21 e :=
  complete_iff check_eca105f5abf1_21 e
example : tests check_eca105f5abf1_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第十九条（节选）　当事人逾期未按照要求接受处理的，城市管理行政执法部门应当书面通知通信企业，
书面方式
-/
def check_dd412df72c76_19 : Rule := ⟨.written, "当事人逾期未按照要求接受处理的，城市管理行政执法部门", "书面", "通知通信企业"⟩
theorem rule_dd412df72c76_19 (e : Evidence) :
    review check_dd412df72c76_19 e = .complete ↔ fulfilled check_dd412df72c76_19 e :=
  complete_iff check_dd412df72c76_19 e
example : tests check_dd412df72c76_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第二十六条（节选）　移送案件的处理情况或者结果，应当及时书面告知移送部门。
及时办理
-/
def check_dd412df72c76_26 : Rule := ⟨.time, "移送案件的处理情况或者结果，", "及时", "书面告知移送部门"⟩
theorem rule_dd412df72c76_26 (e : Evidence) :
    review check_dd412df72c76_26 e = .complete ↔ fulfilled check_dd412df72c76_26 e :=
  complete_iff check_dd412df72c76_26 e
example : tests check_dd412df72c76_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
