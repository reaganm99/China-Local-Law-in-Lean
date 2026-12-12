import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第二十四条（节选）　有权提出地方性法规案的机关或者人员可以组织起草地方性法规草案。
同一记录可选事项核对
-/
def check_8f14e4ea4198_24 : Rule :=
  ⟨"有权提出地方性法规案的机关或者人员可以", true, .actOrganize, "起草地方性法规草案"⟩
theorem rule_8f14e4ea4198_24 (e : Evidence) :
    review check_8f14e4ea4198_24 e = .matched ↔ backed check_8f14e4ea4198_24 e :=
  matched_iff check_8f14e4ea4198_24 e
example : tests check_8f14e4ea4198_24 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第五十八条（节选）　有关专门委员会审议地方性法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_8f14e4ea4198_58 : Rule :=
  ⟨"有关专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_8f14e4ea4198_58 (e : Evidence) :
    review check_8f14e4ea4198_58 e = .matched ↔ backed check_8f14e4ea4198_58 e :=
  matched_iff check_8f14e4ea4198_58 e
example : tests check_8f14e4ea4198_58 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第十八条（节选）　自然资源主管部门在作出规划许可前，应当征求同级文化旅游主管部门的书面意见，
同一记录办理事项核对
-/
def check_80df0ed8ef3c_18 : Rule :=
  ⟨"自然资源主管部门在作出规划许可前，应当", false, .actSeek, "同级文化旅游主管部门的书面意见"⟩
theorem rule_80df0ed8ef3c_18 (e : Evidence) :
    review check_80df0ed8ef3c_18 e = .matched ↔ backed check_80df0ed8ef3c_18 e :=
  matched_iff check_80df0ed8ef3c_18 e
example : tests check_80df0ed8ef3c_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第十一条（节选）　各窗口服务行业、单位应当制定相关文明行为引导措施，
同一记录办理事项核对
-/
def check_ac42e859a8df_11 : Rule :=
  ⟨"各窗口服务行业、单位应当", false, .actMake, "相关文明行为引导措施"⟩
theorem rule_ac42e859a8df_11 (e : Evidence) :
    review check_ac42e859a8df_11 e = .matched ↔ backed check_ac42e859a8df_11 e :=
  matched_iff check_ac42e859a8df_11 e
example : tests check_ac42e859a8df_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第十九条（节选）　有害垃圾应当建立单独收集点，
同一记录办理事项核对
-/
def check_2c29fa8beeac_19 : Rule :=
  ⟨"有害垃圾应当", false, .actBuild, "单独收集点"⟩
theorem rule_2c29fa8beeac_19 (e : Evidence) :
    review check_2c29fa8beeac_19 e = .matched ↔ backed check_2c29fa8beeac_19 e :=
  matched_iff check_2c29fa8beeac_19 e
example : tests check_2c29fa8beeac_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
