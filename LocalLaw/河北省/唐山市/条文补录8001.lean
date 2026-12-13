import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第二十条（节选）　除法律、法规另有规定外，旅游资源的所有权、管理权、经营权可以实行分离；
另有规定例外核对
-/
def check_7d91180beef9_20 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，旅游资源的所有权、管理权、经营权可以实行分离", .law, [.regulation], false⟩
theorem rule_7d91180beef9_20 (e : Evidence) :
    review check_7d91180beef9_20 e = branch check_7d91180beef9_20 ↔ matched check_7d91180beef9_20 e :=
  branch_iff check_7d91180beef9_20 e
example : tests check_7d91180beef9_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第二十条（节选）　法律、法规对专项规划编制和修改另有规定的，从其规定。
另有规定援引核对
-/
def check_67ab0d795a1d_20 : Rule :=
  ⟨"", "法律、法规对专项规划编制和修改另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_67ab0d795a1d_20 (e : Evidence) :
    review check_67ab0d795a1d_20 e = branch check_67ab0d795a1d_20 ↔ matched check_67ab0d795a1d_20 e :=
  branch_iff check_67ab0d795a1d_20 e
example : tests check_67ab0d795a1d_20 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第四十一条（节选）　本条例规定的行政处罚，由市、县级人民政府城市市容和环境卫生主管部门实施，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_2c9bd2872cb0_41 : Rule :=
  ⟨"本条例规定的行政处罚，由市、县级人民政府城市市容和环境卫生主管部门实施，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_2c9bd2872cb0_41 (e : Evidence) :
    review check_2c9bd2872cb0_41 e = branch check_2c9bd2872cb0_41 ↔ matched check_2c9bd2872cb0_41 e :=
  branch_iff check_2c9bd2872cb0_41 e
example : tests check_2c9bd2872cb0_41 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第三十四条（节选）　当事人另有约定的，按照其约定。
另有约定援引核对
-/
def check_988c0010ec3c_34 : Rule :=
  ⟨"", "当事人另有约定", "的，按照其约定", .agreement, [], true⟩
theorem rule_988c0010ec3c_34 (e : Evidence) :
    review check_988c0010ec3c_34 e = branch check_988c0010ec3c_34 ↔ matched check_988c0010ec3c_34 e :=
  branch_iff check_988c0010ec3c_34 e
example : tests check_988c0010ec3c_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第五十二条（节选）　对违反本条例的其他行为，法律、法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_f9474c35c808_52 : Rule :=
  ⟨"对违反本条例的其他行为，", "法律、法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_f9474c35c808_52 (e : Evidence) :
    review check_f9474c35c808_52 e = branch check_f9474c35c808_52 ↔ matched check_f9474c35c808_52 e :=
  branch_iff check_f9474c35c808_52 e
example : tests check_f9474c35c808_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第四十四条（节选）　涉及未成年人个人社会信用信息的，应当征得未成年人的父母或者其他监护人同意，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_a34b40b41280_44 : Rule :=
  ⟨"涉及未成年人个人社会信用信息的，应当征得未成年人的父母或者其他监护人同意，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_a34b40b41280_44 (e : Evidence) :
    review check_a34b40b41280_44 e = branch check_a34b40b41280_44 ↔ matched check_a34b40b41280_44 e :=
  branch_iff check_a34b40b41280_44 e
example : tests check_a34b40b41280_44 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
