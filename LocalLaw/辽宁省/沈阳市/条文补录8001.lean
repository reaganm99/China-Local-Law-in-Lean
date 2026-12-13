import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第二条（节选）　法律另有规定的除外。
另有规定例外核对
-/
def check_9eb3f11d76c3_2 : Rule :=
  ⟨"", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_9eb3f11d76c3_2 (e : Evidence) :
    review check_9eb3f11d76c3_2 e = branch check_9eb3f11d76c3_2 ↔ matched check_9eb3f11d76c3_2 e :=
  branch_iff check_9eb3f11d76c3_2 e
example : tests check_9eb3f11d76c3_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第六条（节选）　凡有益于经济建设、社会发展和科技进步的技术，均可进入技术市场，国家另有规定的除外。
另有规定例外核对
-/
def check_9eb3f11d76c3_6 : Rule :=
  ⟨"凡有益于经济建设、社会发展和科技进步的技术，均可进入技术市场，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_9eb3f11d76c3_6 (e : Evidence) :
    review check_9eb3f11d76c3_6 e = branch check_9eb3f11d76c3_6 ↔ matched check_9eb3f11d76c3_6 e :=
  branch_iff check_9eb3f11d76c3_6 e
example : tests check_9eb3f11d76c3_6 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第二十二条（节选）　政务部门办理公民、法人和其他组织的申请事项，凡是能够通过共享平台获取政务数据资源的，不得要求重复提交，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_b0fc2a046ba2_22 : Rule :=
  ⟨"政务部门办理公民、法人和其他组织的申请事项，凡是能够通过共享平台获取政务数据资源的，不得要求重复提交，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_b0fc2a046ba2_22 (e : Evidence) :
    review check_b0fc2a046ba2_22 e = branch check_b0fc2a046ba2_22 ↔ matched check_b0fc2a046ba2_22 e :=
  branch_iff check_b0fc2a046ba2_22 e
example : tests check_b0fc2a046ba2_22 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第二条（节选）　国家法律、法规另有规定的除外。
另有规定例外核对
-/
def check_f70145dd7620_2 : Rule :=
  ⟨"", "国家法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_f70145dd7620_2 (e : Evidence) :
    review check_f70145dd7620_2 e = branch check_f70145dd7620_2 ↔ matched check_f70145dd7620_2 e :=
  branch_iff check_f70145dd7620_2 e
example : tests check_f70145dd7620_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第四十三条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_2fdd046dfc54_43 : Rule :=
  ⟨"违反本条例规定的其他行为，", "有关法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_2fdd046dfc54_43 (e : Evidence) :
    review check_2fdd046dfc54_43 e = branch check_2fdd046dfc54_43 ↔ matched check_2fdd046dfc54_43 e :=
  branch_iff check_2fdd046dfc54_43 e
example : tests check_2fdd046dfc54_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第六十条（节选）　违反本条例规定的行为，法律、法规已有规定的，依照其规定。
另有规定援引核对
-/
def check_c66ead70a2b7_60 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_c66ead70a2b7_60 (e : Evidence) :
    review check_c66ead70a2b7_60 e = branch check_c66ead70a2b7_60 ↔ matched check_c66ead70a2b7_60 e :=
  branch_iff check_c66ead70a2b7_60 e
example : tests check_c66ead70a2b7_60 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
