import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第四十七条（节选）　法律、法规对违反本条例的法律责任另有规定的，从其规定。
另有规定援引核对
-/
def check_e27151783690_47 : Rule :=
  ⟨"", "法律、法规对违反本条例的法律责任另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_e27151783690_47 (e : Evidence) :
    review check_e27151783690_47 e = branch check_e27151783690_47 ↔ matched check_e27151783690_47 e :=
  branch_iff check_e27151783690_47 e
example : tests check_e27151783690_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第三十三条（节选）　未经社会信用主体书面同意授权，任何单位和个人不得查询其非公开的社会信用信息，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_c3f7e276aea0_33 : Rule :=
  ⟨"未经社会信用主体书面同意授权，任何单位和个人不得查询其非公开的社会信用信息，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_c3f7e276aea0_33 (e : Evidence) :
    review check_c3f7e276aea0_33 e = branch check_c3f7e276aea0_33 ↔ matched check_c3f7e276aea0_33 e :=
  branch_iff check_c3f7e276aea0_33 e
example : tests check_c3f7e276aea0_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
