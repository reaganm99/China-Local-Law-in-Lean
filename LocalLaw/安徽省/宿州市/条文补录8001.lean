import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第十六条（节选）　除法律、法规和规章另有规定外，同一行政执法部门对市场主体实施的多项检查能够合并进行的，应当合并进行；
另有规定例外核对
-/
def check_6504949c0f4e_16 : Rule :=
  ⟨"除", "法律、法规和规章另有规定", "外，同一行政执法部门对市场主体实施的多项检查能够合并进行的，应当合并进行", .law, [.regulation, .rules], false⟩
theorem rule_6504949c0f4e_16 (e : Evidence) :
    review check_6504949c0f4e_16 e = branch check_6504949c0f4e_16 ↔ matched check_6504949c0f4e_16 e :=
  branch_iff check_6504949c0f4e_16 e
example : tests check_6504949c0f4e_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第二十一条（节选）　法律、行政法规另有规定的，从其规定。
另有规定援引核对
-/
def check_6504949c0f4e_21 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_6504949c0f4e_21 (e : Evidence) :
    review check_6504949c0f4e_21 e = branch check_6504949c0f4e_21 ↔ matched check_6504949c0f4e_21 e :=
  branch_iff check_6504949c0f4e_21 e
example : tests check_6504949c0f4e_21 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第二十三条（节选）　法律、行政法规对采石场修复活动另有规定的,从其规定。
另有规定援引核对
-/
def check_5c8d379578ef_23 : Rule :=
  ⟨"", "法律、行政法规对采石场修复活动另有规定", "的,从其规定", .law, [.administrative], true⟩
theorem rule_5c8d379578ef_23 (e : Evidence) :
    review check_5c8d379578ef_23 e = branch check_5c8d379578ef_23 ↔ matched check_5c8d379578ef_23 e :=
  branch_iff check_5c8d379578ef_23 e
example : tests check_5c8d379578ef_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
