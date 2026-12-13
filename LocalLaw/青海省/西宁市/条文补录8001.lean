import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第二十七条（节选）　当事人之间另有约定的，从其约定。
另有约定援引核对
-/
def check_9fb75a0608cc_27 : Rule :=
  ⟨"", "当事人之间另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_9fb75a0608cc_27 (e : Evidence) :
    review check_9fb75a0608cc_27 e = branch check_9fb75a0608cc_27 ↔ matched check_9fb75a0608cc_27 e :=
  branch_iff check_9fb75a0608cc_27 e
example : tests check_9fb75a0608cc_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第十七条（节选）　违反本条例规定的行为，法律、法规已有规定的从其规定。
另有规定援引核对
-/
def check_1d9a8cfb5862_17 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_1d9a8cfb5862_17 (e : Evidence) :
    review check_1d9a8cfb5862_17 e = branch check_1d9a8cfb5862_17 ↔ matched check_1d9a8cfb5862_17 e :=
  branch_iff check_1d9a8cfb5862_17 e
example : tests check_1d9a8cfb5862_17 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第十条（节选）　以政府财政投入为主的科技计划项目适宜招标的，应当招标，法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_c66e1fa99fdb_10 : Rule :=
  ⟨"以政府财政投入为主的科技计划项目适宜招标的，应当招标，", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_c66e1fa99fdb_10 (e : Evidence) :
    review check_c66e1fa99fdb_10 e = branch check_c66e1fa99fdb_10 ↔ matched check_c66e1fa99fdb_10 e :=
  branch_iff check_c66e1fa99fdb_10 e
example : tests check_c66e1fa99fdb_10 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第十七条（节选）　技术中介服务机构应当依法注册登记，国家对资质另有规定的，从其规定。
另有规定援引核对
-/
def check_c66e1fa99fdb_17 : Rule :=
  ⟨"技术中介服务机构应当依法注册登记，", "国家对资质另有规定", "的，从其规定", .state, [], true⟩
theorem rule_c66e1fa99fdb_17 (e : Evidence) :
    review check_c66e1fa99fdb_17 e = branch check_c66e1fa99fdb_17 ↔ matched check_c66e1fa99fdb_17 e :=
  branch_iff check_c66e1fa99fdb_17 e
example : tests check_c66e1fa99fdb_17 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第十七条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_907ec1880fad_17 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_907ec1880fad_17 (e : Evidence) :
    review check_907ec1880fad_17 e = branch check_907ec1880fad_17 ↔ matched check_907ec1880fad_17 e :=
  branch_iff check_907ec1880fad_17 e
example : tests check_907ec1880fad_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
