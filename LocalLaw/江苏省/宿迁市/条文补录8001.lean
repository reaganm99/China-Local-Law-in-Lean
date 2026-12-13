import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第十七条（节选）　确需采取普遍停产、停业措施的，有权批准的机关应当严格控制实施范围和期限，执行机关应当提前书面通知企业或者向社会公告，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_a7fbb1ecba24_17 : Rule :=
  ⟨"确需采取普遍停产、停业措施的，有权批准的机关应当严格控制实施范围和期限，执行机关应当提前书面通知企业或者向社会公告，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_a7fbb1ecba24_17 (e : Evidence) :
    review check_a7fbb1ecba24_17 e = branch check_a7fbb1ecba24_17 ↔ matched check_a7fbb1ecba24_17 e :=
  branch_iff check_a7fbb1ecba24_17 e
example : tests check_a7fbb1ecba24_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、法规已经作出处罚规定的，依照其规定。
另有规定援引核对
-/
def check_2321b96cf4fd_52 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已经作出处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_2321b96cf4fd_52 (e : Evidence) :
    review check_2321b96cf4fd_52 e = branch check_2321b96cf4fd_52 ↔ matched check_2321b96cf4fd_52 e :=
  branch_iff check_2321b96cf4fd_52 e
example : tests check_2321b96cf4fd_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第二条（节选）　法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_e7605cb52c4c_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_e7605cb52c4c_2 (e : Evidence) :
    review check_e7605cb52c4c_2 e = branch check_e7605cb52c4c_2 ↔ matched check_e7605cb52c4c_2 e :=
  branch_iff check_e7605cb52c4c_2 e
example : tests check_e7605cb52c4c_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第五十六条（节选）　有关法律、法规对行政处罚的决定机关另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_e7605cb52c4c_56 : Rule :=
  ⟨"", "有关法律、法规对行政处罚的决定机关另有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_e7605cb52c4c_56 (e : Evidence) :
    review check_e7605cb52c4c_56 e = branch check_e7605cb52c4c_56 ↔ matched check_e7605cb52c4c_56 e :=
  branch_iff check_e7605cb52c4c_56 e
example : tests check_e7605cb52c4c_56 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第三条（节选）　法律、行政法规对征信、企业信息公示等另有规定的，从其规定。
另有规定援引核对
-/
def check_5079ded6f420_3 : Rule :=
  ⟨"", "法律、行政法规对征信、企业信息公示等另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_5079ded6f420_3 (e : Evidence) :
    review check_5079ded6f420_3 e = branch check_5079ded6f420_3 ↔ matched check_5079ded6f420_3 e :=
  branch_iff check_5079ded6f420_3 e
example : tests check_5079ded6f420_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_5079ded6f420_55 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_5079ded6f420_55 (e : Evidence) :
    review check_5079ded6f420_55 e = branch check_5079ded6f420_55 ↔ matched check_5079ded6f420_55 e :=
  branch_iff check_5079ded6f420_55 e
example : tests check_5079ded6f420_55 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
