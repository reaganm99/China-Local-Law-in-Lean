import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第七条（节选）　除法律法规另有规定外，市容环境卫生主管部门应当将相关行政许可、行政处罚等信息在七个工作日内通过政务网站向社会公开。
另有规定例外核对
-/
def check_8af785fc3947_7 : Rule :=
  ⟨"除", "法律法规另有规定", "外，市容环境卫生主管部门应当将相关行政许可、行政处罚等信息在七个工作日内通过政务网站向社会公开", .law, [.regulation], false⟩
theorem rule_8af785fc3947_7 (e : Evidence) :
    review check_8af785fc3947_7 e = branch check_8af785fc3947_7 ↔ matched check_8af785fc3947_7 e :=
  branch_iff check_8af785fc3947_7 e
example : tests check_8af785fc3947_7 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_a1b2cdf143f9_19 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_a1b2cdf143f9_19 (e : Evidence) :
    review check_a1b2cdf143f9_19 e = branch check_a1b2cdf143f9_19 ↔ matched check_a1b2cdf143f9_19 e :=
  branch_iff check_a1b2cdf143f9_19 e
example : tests check_a1b2cdf143f9_19 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_14375d131758_28 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_14375d131758_28 (e : Evidence) :
    review check_14375d131758_28 e = branch check_14375d131758_28 ↔ matched check_14375d131758_28 e :=
  branch_iff check_14375d131758_28 e
example : tests check_14375d131758_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第三十条（节选）　违反本条例规定的其他不文明行为，法律、法规已有规定的，适用其规定。
另有规定援引核对
-/
def check_2555d66fe92e_30 : Rule :=
  ⟨"违反本条例规定的其他不文明行为，", "法律、法规已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_2555d66fe92e_30 (e : Evidence) :
    review check_2555d66fe92e_30 e = branch check_2555d66fe92e_30 ↔ matched check_2555d66fe92e_30 e :=
  branch_iff check_2555d66fe92e_30 e
example : tests check_2555d66fe92e_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《萍乡市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150
原文节选
第十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_ffe1cc57d4f3_15 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_ffe1cc57d4f3_15 (e : Evidence) :
    review check_ffe1cc57d4f3_15 e = branch check_ffe1cc57d4f3_15 ↔ matched check_ffe1cc57d4f3_15 e :=
  branch_iff check_ffe1cc57d4f3_15 e
example : tests check_ffe1cc57d4f3_15 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文节选
第二十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_76e8e76704ba_20 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_76e8e76704ba_20 (e : Evidence) :
    review check_76e8e76704ba_20 e = branch check_76e8e76704ba_20 ↔ matched check_76e8e76704ba_20 e :=
  branch_iff check_76e8e76704ba_20 e
example : tests check_76e8e76704ba_20 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_4128eb28702e_31 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_4128eb28702e_31 (e : Evidence) :
    review check_4128eb28702e_31 e = branch check_4128eb28702e_31 ↔ matched check_4128eb28702e_31 e :=
  branch_iff check_4128eb28702e_31 e
example : tests check_4128eb28702e_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_b44bc086ec0b_28 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_b44bc086ec0b_28 (e : Evidence) :
    review check_b44bc086ec0b_28 e = branch check_b44bc086ec0b_28 ↔ matched check_b44bc086ec0b_28 e :=
  branch_iff check_b44bc086ec0b_28 e
example : tests check_b44bc086ec0b_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
