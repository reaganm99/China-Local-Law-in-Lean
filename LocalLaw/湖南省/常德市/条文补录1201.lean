import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文节选
第十四条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_eb20ec0ccf3c_14 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_eb20ec0ccf3c_14 (e : Evidence) :
    review check_eb20ec0ccf3c_14 e = .complete ↔ fulfilled check_eb20ec0ccf3c_14 e :=
  complete_iff check_eb20ec0ccf3c_14 e
example : tests check_eb20ec0ccf3c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第十四条（节选）　施工单位在工程竣工后应当及时清除施工便道、施工围堰以及其他施工设施和废弃物。
及时办理
-/
def check_9be2a5f6bec0_14 : Rule := ⟨.time, "施工单位在工程竣工后", "及时", "清除施工便道、施工围堰以及其他施工设施和废弃物"⟩
theorem rule_9be2a5f6bec0_14 (e : Evidence) :
    review check_9be2a5f6bec0_14 e = .complete ↔ fulfilled check_9be2a5f6bec0_14 e :=
  complete_iff check_9be2a5f6bec0_14 e
example : tests check_9be2a5f6bec0_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第二十四条（节选）　行政机关在城市河湖环境保护执法过程中，发现不属于本机关职责范围内的行政违法案件，应当及时移送有管辖权的行政机关处理；
及时办理
-/
def check_9be2a5f6bec0_24 : Rule := ⟨.time, "行政机关在城市河湖环境保护执法过程中，发现不属于本机关职责范围内的行政违法案件，", "及时", "移送有管辖权的行政机关处理"⟩
theorem rule_9be2a5f6bec0_24 (e : Evidence) :
    review check_9be2a5f6bec0_24 e = .complete ↔ fulfilled check_9be2a5f6bec0_24 e :=
  complete_iff check_9be2a5f6bec0_24 e
example : tests check_9be2a5f6bec0_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第十三条（节选）　共享单车、共享汽车等公共租赁交通工具经营者应当及时检测、维护车辆，
及时办理
-/
def check_4abf8979d4ce_13 : Rule := ⟨.time, "共享单车、共享汽车等公共租赁交通工具经营者", "及时", "检测、维护车辆"⟩
theorem rule_4abf8979d4ce_13 (e : Evidence) :
    review check_4abf8979d4ce_13 e = .complete ↔ fulfilled check_4abf8979d4ce_13 e :=
  complete_iff check_4abf8979d4ce_13 e
example : tests check_4abf8979d4ce_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
