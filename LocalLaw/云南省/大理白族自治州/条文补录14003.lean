import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第三十五条（节选）　自治州、县（市）人民政府文化行政主管部门根据工作需要，经机构编制管理机关批准，可以设立非物质文化遗产保护机构，
同一记录可选事项核对
-/
def check_c2540e3171f2_35 : Rule :=
  ⟨"自治州、县（市）人民政府文化行政主管部门根据工作需要，经机构编制管理机关批准，可以", true, .actCreate, "非物质文化遗产保护机构"⟩
theorem rule_c2540e3171f2_35 (e : Evidence) :
    review check_c2540e3171f2_35 e = .matched ↔ backed check_c2540e3171f2_35 e :=
  matched_iff check_c2540e3171f2_35 e
example : tests check_c2540e3171f2_35 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
