import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第二十条（节选）　除法律、法规另有规定外，不得强制或者变相强制市场主体接受行政审批中介服务。
另有规定例外核对
-/
def check_493a3e7989c6_20 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，不得强制或者变相强制市场主体接受行政审批中介服务", .law, [.regulation], false⟩
theorem rule_493a3e7989c6_20 (e : Evidence) :
    review check_493a3e7989c6_20 e = branch check_493a3e7989c6_20 ↔ matched check_493a3e7989c6_20 e :=
  branch_iff check_493a3e7989c6_20 e
example : tests check_493a3e7989c6_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第二十七条（节选）　除法律、法规、规章另有规定外，不得增设政务服务事项的办理条件和环节。
另有规定例外核对
-/
def check_493a3e7989c6_27 : Rule :=
  ⟨"除", "法律、法规、规章另有规定", "外，不得增设政务服务事项的办理条件和环节", .law, [.regulation, .rules], false⟩
theorem rule_493a3e7989c6_27 (e : Evidence) :
    review check_493a3e7989c6_27 e = branch check_493a3e7989c6_27 ↔ matched check_493a3e7989c6_27 e :=
  branch_iff check_493a3e7989c6_27 e
example : tests check_493a3e7989c6_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第三十条（节选）　城市管理主管部门应当将行政处罚信息纳入城市管理信息共享平台，通过政府网站等方式予以公开，法律法规另有规定的除外。
另有规定例外核对
-/
def check_44fc5c5e9d0f_30 : Rule :=
  ⟨"城市管理主管部门应当将行政处罚信息纳入城市管理信息共享平台，通过政府网站等方式予以公开，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_44fc5c5e9d0f_30 (e : Evidence) :
    review check_44fc5c5e9d0f_30 e = branch check_44fc5c5e9d0f_30 ↔ matched check_44fc5c5e9d0f_30 e :=
  branch_iff check_44fc5c5e9d0f_30 e
example : tests check_44fc5c5e9d0f_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
