import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第十条（节选）　除法律、法规另有规定外，任何单位和个人不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向市场主体收费或者变相收费；
另有规定例外核对
-/
def check_3d593e3ad18e_10 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向市场主体收费或者变相收费", .law, [.regulation], false⟩
theorem rule_3d593e3ad18e_10 (e : Evidence) :
    review check_3d593e3ad18e_10 e = branch check_3d593e3ad18e_10 ↔ matched check_3d593e3ad18e_10 e :=
  branch_iff check_3d593e3ad18e_10 e
example : tests check_3d593e3ad18e_10 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第十三条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_3d593e3ad18e_13 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_3d593e3ad18e_13 (e : Evidence) :
    review check_3d593e3ad18e_13 e = branch check_3d593e3ad18e_13 ↔ matched check_3d593e3ad18e_13 e :=
  branch_iff check_3d593e3ad18e_13 e
example : tests check_3d593e3ad18e_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第四十六条（节选）　确需采取普遍停产停业等措施的，应当提前书面通知企业或者向社会公告，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_3d593e3ad18e_46 : Rule :=
  ⟨"确需采取普遍停产停业等措施的，应当提前书面通知企业或者向社会公告，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_3d593e3ad18e_46 (e : Evidence) :
    review check_3d593e3ad18e_46 e = branch check_3d593e3ad18e_46 ↔ matched check_3d593e3ad18e_46 e :=
  branch_iff check_3d593e3ad18e_46 e
example : tests check_3d593e3ad18e_46 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第十七条（节选）　除法律法规另有规定外，专项规划由本级人民政府审批。
另有规定例外核对
-/
def check_adfa622165bf_17 : Rule :=
  ⟨"除", "法律法规另有规定", "外，专项规划由本级人民政府审批", .law, [.regulation], false⟩
theorem rule_adfa622165bf_17 (e : Evidence) :
    review check_adfa622165bf_17 e = branch check_adfa622165bf_17 ↔ matched check_adfa622165bf_17 e :=
  branch_iff check_adfa622165bf_17 e
example : tests check_adfa622165bf_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第四十三条（节选）　经评估需要修改的，应当由组织编制机关报原审批机关同意后组织修改，按照原审批程序报批和备案，并重新向社会公布，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_adfa622165bf_43 : Rule :=
  ⟨"经评估需要修改的，应当由组织编制机关报原审批机关同意后组织修改，按照原审批程序报批和备案，并重新向社会公布，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_adfa622165bf_43 (e : Evidence) :
    review check_adfa622165bf_43 e = branch check_adfa622165bf_43 ↔ matched check_adfa622165bf_43 e :=
  branch_iff check_adfa622165bf_43 e
example : tests check_adfa622165bf_43 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
