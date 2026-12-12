import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第二十五条（节选）　入廊管线发生故障时，管线单位应当及时开展应急抢险工作，
及时办理
-/
def check_370a73ff2613_25 : Rule := ⟨.time, "入廊管线发生故障时，管线单位", "及时", "开展应急抢险工作"⟩
theorem rule_370a73ff2613_25 (e : Evidence) :
    review check_370a73ff2613_25 e = .complete ↔ fulfilled check_370a73ff2613_25 e :=
  complete_iff check_370a73ff2613_25 e
example : tests check_370a73ff2613_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第十一条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_d6174c76a2a0_11 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_d6174c76a2a0_11 (e : Evidence) :
    review check_d6174c76a2a0_11 e = .complete ↔ fulfilled check_d6174c76a2a0_11 e :=
  complete_iff check_d6174c76a2a0_11 e
example : tests check_d6174c76a2a0_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
