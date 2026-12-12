import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第三十一条（节选）　物业管理区域内发生下列情形之一的，物业服务人应当及时向县（区）相关行政主管部门、乡（镇）人民政府、街道办事处、村（居）民委员会报告：（一）建筑物及其附属设施设备存在安全隐患，不能及时排除，危及业主、物业使用人及建筑物安全；（二）发生群体性事件；（三）发生业主、物业使用人重大人身伤亡事件；（四）其他严重影响业主、物业使用人正常生活或者危及人身安全的事件。
列举情形择一核对
-/
def check_445492ab2ce7_31 : Rule := ⟨"物业管理区域内发生", "下列情形之一的，物业服务人应当及时向县（区）相关行政主管部门、乡（镇）人民政府、街道办事处、村（居）民委员会报告",
    "建筑物及其附属设施设备存在安全隐患，不能及时排除，危及业主、物业使用人及建筑物安全", "发生群体性事件", ["发生业主、物业使用人重大人身伤亡事件", "其他严重影响业主、物业使用人正常生活或者危及人身安全的事件"], some "其他严重影响业主、物业使用人正常生活或者危及人身安全的事件"⟩
theorem rule_445492ab2ce7_31 (e : Evidence) :
    review check_445492ab2ce7_31 e = .triggered ↔ hit check_445492ab2ce7_31 e :=
  hit_iff check_445492ab2ce7_31 e
example : tests check_445492ab2ce7_31 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
