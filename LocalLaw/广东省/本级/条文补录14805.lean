import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第十六条（节选）　以县级以上行政区域名称冠名的地方综合年鉴经同级人民政府或者其确定的地方志工作机构批准，方可以公开出版。
同一记录可选事项核对
-/
def check_86e00acbdc40_16 : Rule :=
  ⟨"以县级以上行政区域名称冠名的地方综合年鉴经同级人民政府或者其确定的地方志工作机构批准，方可以", true, .actDisclose, "出版"⟩
theorem rule_86e00acbdc40_16 (e : Evidence) :
    review check_86e00acbdc40_16 e = .matched ↔ backed check_86e00acbdc40_16 e :=
  matched_iff check_86e00acbdc40_16 e
example : tests check_86e00acbdc40_16 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
