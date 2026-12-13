import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第十二条（节选）　行政机关所属事业单位、主管的社会组织及其举办的企业不得开展与本机关所负责行政审批相关的中介服务，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_0935029951d5_12 : Rule :=
  ⟨"行政机关所属事业单位、主管的社会组织及其举办的企业不得开展与本机关所负责行政审批相关的中介服务，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_0935029951d5_12 (e : Evidence) :
    review check_0935029951d5_12 e = branch check_0935029951d5_12 ↔ matched check_0935029951d5_12 e :=
  branch_iff check_0935029951d5_12 e
example : tests check_0935029951d5_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第二十四条（节选）　电子证照与实体证照具有同等法律效力,法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_0935029951d5_24 : Rule :=
  ⟨"电子证照与实体证照具有同等法律效力,", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_0935029951d5_24 (e : Evidence) :
    review check_0935029951d5_24 e = branch check_0935029951d5_24 ↔ matched check_0935029951d5_24 e :=
  branch_iff check_0935029951d5_24 e
example : tests check_0935029951d5_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第三十九条（节选）　行政执法机关应当在部门门户网站公开行政处罚裁量基准和处罚结果信息，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_0935029951d5_39 : Rule :=
  ⟨"行政执法机关应当在部门门户网站公开行政处罚裁量基准和处罚结果信息，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_0935029951d5_39 (e : Evidence) :
    review check_0935029951d5_39 e = branch check_0935029951d5_39 ↔ matched check_0935029951d5_39 e :=
  branch_iff check_0935029951d5_39 e
example : tests check_0935029951d5_39 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_91d11344c4e4_30 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_91d11344c4e4_30 (e : Evidence) :
    review check_91d11344c4e4_30 e = branch check_91d11344c4e4_30 ↔ matched check_91d11344c4e4_30 e :=
  branch_iff check_91d11344c4e4_30 e
example : tests check_91d11344c4e4_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第四十七条（节选）　违反本条例规定实施不文明行为，其他法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_b1296230f444_47 : Rule :=
  ⟨"违反本条例规定实施不文明行为，", "其他法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_b1296230f444_47 (e : Evidence) :
    review check_b1296230f444_47 e = branch check_b1296230f444_47 ↔ matched check_b1296230f444_47 e :=
  branch_iff check_b1296230f444_47 e
example : tests check_b1296230f444_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第三十四条（节选）　违反本条例的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_7edc535ebdf6_34 : Rule :=
  ⟨"违反本条例的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_7edc535ebdf6_34 (e : Evidence) :
    review check_7edc535ebdf6_34 e = branch check_7edc535ebdf6_34 ↔ matched check_7edc535ebdf6_34 e :=
  branch_iff check_7edc535ebdf6_34 e
example : tests check_7edc535ebdf6_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
