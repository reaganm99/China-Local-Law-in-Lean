import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第三十一条（节选）　法律、行政法规另有规定的,从其规定。
另有规定援引核对
-/
def check_5f8ced0e476d_31 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的,从其规定", .law, [.administrative], true⟩
theorem rule_5f8ced0e476d_31 (e : Evidence) :
    review check_5f8ced0e476d_31 e = branch check_5f8ced0e476d_31 ↔ matched check_5f8ced0e476d_31 e :=
  branch_iff check_5f8ced0e476d_31 e
example : tests check_5f8ced0e476d_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第五十三条（节选）　违反本条例规定，侵害妇女合法权益的，法律、法规已有处罚规定的，从其规定；
另有规定援引核对
-/
def check_16696bd43dac_53 : Rule :=
  ⟨"违反本条例规定，侵害妇女合法权益的，", "法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_16696bd43dac_53 (e : Evidence) :
    review check_16696bd43dac_53 e = branch check_16696bd43dac_53 ↔ matched check_16696bd43dac_53 e :=
  branch_iff check_16696bd43dac_53 e
example : tests check_16696bd43dac_53 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第六十一条（节选）　专业工程的行政处罚，法律、行政法规另有规定的，从其规定。
另有规定援引核对
-/
def check_270a545e5fe5_61 : Rule :=
  ⟨"专业工程的行政处罚，", "法律、行政法规另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_270a545e5fe5_61 (e : Evidence) :
    review check_270a545e5fe5_61 e = branch check_270a545e5fe5_61 ↔ matched check_270a545e5fe5_61 e :=
  branch_iff check_270a545e5fe5_61 e
example : tests check_270a545e5fe5_61 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第十八条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_c3bf56cf6a9a_18 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_c3bf56cf6a9a_18 (e : Evidence) :
    review check_c3bf56cf6a9a_18 e = branch check_c3bf56cf6a9a_18 ↔ matched check_c3bf56cf6a9a_18 e :=
  branch_iff check_c3bf56cf6a9a_18 e
example : tests check_c3bf56cf6a9a_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
