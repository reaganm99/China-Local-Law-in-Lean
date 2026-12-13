import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第三十八条（节选）　违反本条例规定，有下列行为之一的，由相关部门依照有关法律法规的规定追究法律责任：（一）在传统村落保护范围内损坏传统建筑的；（二）在传统村落保护范围内，新建、扩建、改建、重建、修缮和装饰装修建（构）筑物以及设置标识、广告，与传统村落保护与利用规划的要求不符的；（三）在传统村落保护范围内进行违反传统村落保护与利用规划活动的；（四）擅自设置、移动、涂改或者损毁标志牌的；（五）在传统村落保护对象上刻划、涂污、张贴的；（六）其他破坏传统村落的行为。
列举行为择一核对
-/
def check_1a9fd1a0ccfc_38 : Rule := ⟨"违反本条例规定，有", "下列行为之一的，由相关部门依照有关法律法规的规定追究法律责任",
    "在传统村落保护范围内损坏传统建筑的", "在传统村落保护范围内，新建、扩建、改建、重建、修缮和装饰装修建（构）筑物以及设置标识、广告，与传统村落保护与利用规划的要求不符的", ["在传统村落保护范围内进行违反传统村落保护与利用规划活动的", "擅自设置、移动、涂改或者损毁标志牌的", "在传统村落保护对象上刻划、涂污、张贴的", "其他破坏传统村落的行为"], some "其他破坏传统村落的行为"⟩
theorem rule_1a9fd1a0ccfc_38 (e : Evidence) :
    review check_1a9fd1a0ccfc_38 e = .triggered ↔ hit check_1a9fd1a0ccfc_38 e :=
  hit_iff check_1a9fd1a0ccfc_38 e
example : tests check_1a9fd1a0ccfc_38 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
