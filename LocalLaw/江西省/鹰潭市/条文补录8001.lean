import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_af16bb8c4a13_36 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_af16bb8c4a13_36 (e : Evidence) :
    review check_af16bb8c4a13_36 e = branch check_af16bb8c4a13_36 ↔ matched check_af16bb8c4a13_36 e :=
  branch_iff check_af16bb8c4a13_36 e
example : tests check_af16bb8c4a13_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鹰潭市大上清宫遗址保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
原文节选
第十五条（节选）　违反本规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_af2cd6381c2d_15 : Rule :=
  ⟨"违反本规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_af2cd6381c2d_15 (e : Evidence) :
    review check_af2cd6381c2d_15 e = branch check_af2cd6381c2d_15 ↔ matched check_af2cd6381c2d_15 e :=
  branch_iff check_af2cd6381c2d_15 e
example : tests check_af2cd6381c2d_15 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_5847a1d72e0f_27 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_5847a1d72e0f_27 (e : Evidence) :
    review check_5847a1d72e0f_27 e = branch check_5847a1d72e0f_27 ↔ matched check_5847a1d72e0f_27 e :=
  branch_iff check_5847a1d72e0f_27 e
example : tests check_5847a1d72e0f_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第十四条（节选）　市、区（市）人民政府应当提升电子政务内外网的承载能力，有关部门业务信息系统应当通过电子政务内外网承载，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_bc6261e59dc5_14 : Rule :=
  ⟨"市、区（市）人民政府应当提升电子政务内外网的承载能力，有关部门业务信息系统应当通过电子政务内外网承载，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_bc6261e59dc5_14 (e : Evidence) :
    review check_bc6261e59dc5_14 e = branch check_bc6261e59dc5_14 ↔ matched check_bc6261e59dc5_14 e :=
  branch_iff check_bc6261e59dc5_14 e
example : tests check_bc6261e59dc5_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第十五条（节选）　市、区（市）人民政府和有关部门业务信息系统应当迁移到智慧城市云数据中心，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_bc6261e59dc5_15 : Rule :=
  ⟨"市、区（市）人民政府和有关部门业务信息系统应当迁移到智慧城市云数据中心，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_bc6261e59dc5_15 (e : Evidence) :
    review check_bc6261e59dc5_15 e = branch check_bc6261e59dc5_15 ↔ matched check_bc6261e59dc5_15 e :=
  branch_iff check_bc6261e59dc5_15 e
example : tests check_bc6261e59dc5_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第三十条（节选）　市、区（市）人民政府和有关部门业务信息系统应当接入公共信息交换平台，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_bc6261e59dc5_30 : Rule :=
  ⟨"市、区（市）人民政府和有关部门业务信息系统应当接入公共信息交换平台，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_bc6261e59dc5_30 (e : Evidence) :
    review check_bc6261e59dc5_30 e = branch check_bc6261e59dc5_30 ↔ matched check_bc6261e59dc5_30 e :=
  branch_iff check_bc6261e59dc5_30 e
example : tests check_bc6261e59dc5_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第二十一条（节选）　违反本办法规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_b9c1d544fdb0_21 : Rule :=
  ⟨"违反本办法规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_b9c1d544fdb0_21 (e : Evidence) :
    review check_b9c1d544fdb0_21 e = branch check_b9c1d544fdb0_21 ↔ matched check_b9c1d544fdb0_21 e :=
  branch_iff check_b9c1d544fdb0_21 e
example : tests check_b9c1d544fdb0_21 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
