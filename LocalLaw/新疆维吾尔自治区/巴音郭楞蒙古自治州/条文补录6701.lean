import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第六十二条（节选）　常务委员会报请自治区人民代表大会常务委员会批准地方性法规、自治条例、单行条例，应当提供报请批准该法规有关书面报告、并附法规文本、法规说明、审议结果的报告、修改情况的报告、有关立法依据及有关参考资料。
同一记录办理事项核对
-/
def check_995ca5643240_62 : Rule :=
  ⟨"常务委员会报请自治区人民代表大会常务委员会批准地方性法规、自治条例、单行条例，应当", false, .actSupply, "报请批准该法规有关书面报告、并附法规文本、法规说明、审议结果的报告、修改情况的报告、有关立法依据及有关参考资料"⟩
theorem rule_995ca5643240_62 (e : Evidence) :
    review check_995ca5643240_62 e = .matched ↔ backed check_995ca5643240_62 e :=
  matched_iff check_995ca5643240_62 e
example : tests check_995ca5643240_62 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第八条（节选）　州、县、乡（镇）、铁门关市人民政府、焉耆垦区团（镇）应当落实湖长制，
同一记录办理事项核对
-/
def check_a6f8fc744702_8 : Rule :=
  ⟨"州、县、乡（镇）、铁门关市人民政府、焉耆垦区团（镇）应当", false, .actImplement, "湖长制"⟩
theorem rule_a6f8fc744702_8 (e : Evidence) :
    review check_a6f8fc744702_8 e = .matched ↔ backed check_a6f8fc744702_8 e :=
  matched_iff check_a6f8fc744702_8 e
example : tests check_a6f8fc744702_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
