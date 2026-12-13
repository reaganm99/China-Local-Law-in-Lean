import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第十一条（节选）　除法律、法规另有规定外，不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试等活动。
另有规定例外核对
-/
def check_23826127f011_11 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试等活动", .law, [.regulation], false⟩
theorem rule_23826127f011_11 (e : Evidence) :
    review check_23826127f011_11 e = branch check_23826127f011_11 ↔ matched check_23826127f011_11 e :=
  branch_iff check_23826127f011_11 e
example : tests check_23826127f011_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第三十五条（节选）　除法律、法规另有规定外，同一部门对市场主体实施的多项行政检查能够合并进行的，应当合并进行；
另有规定例外核对
-/
def check_23826127f011_35 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，同一部门对市场主体实施的多项行政检查能够合并进行的，应当合并进行", .law, [.regulation], false⟩
theorem rule_23826127f011_35 (e : Evidence) :
    review check_23826127f011_35 e = branch check_23826127f011_35 ↔ matched check_23826127f011_35 e :=
  branch_iff check_23826127f011_35 e
example : tests check_23826127f011_35 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第十九条（节选）　任何单位和个人不得要求网格员办理超出事项清单范围的工作事项，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_cec95c5852a0_19 : Rule :=
  ⟨"任何单位和个人不得要求网格员办理超出事项清单范围的工作事项，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_cec95c5852a0_19 (e : Evidence) :
    review check_cec95c5852a0_19 e = branch check_cec95c5852a0_19 ↔ matched check_cec95c5852a0_19 e :=
  branch_iff check_cec95c5852a0_19 e
example : tests check_cec95c5852a0_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第二条（节选）　法律、法规对黄河水等水资源节约集约利用和管理另有规定的，依照其规定。
另有规定援引核对
-/
def check_106482520aac_2 : Rule :=
  ⟨"", "法律、法规对黄河水等水资源节约集约利用和管理另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_106482520aac_2 (e : Evidence) :
    review check_106482520aac_2 e = branch check_106482520aac_2 ↔ matched check_106482520aac_2 e :=
  branch_iff check_106482520aac_2 e
example : tests check_106482520aac_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
