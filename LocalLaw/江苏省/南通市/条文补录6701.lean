import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第二十一条（节选）　拓宽职业发展通道，符合条件的高技能人才可以申请评定工程技术员以上相应等次的专业技术资格。
同一记录可选事项核对
-/
def check_dc288d5eb02b_21 : Rule :=
  ⟨"拓宽职业发展通道，符合条件的高技能人才可以", true, .actApplyFor, "评定工程技术员以上相应等次的专业技术资格"⟩
theorem rule_dc288d5eb02b_21 (e : Evidence) :
    review check_dc288d5eb02b_21 e = .matched ↔ backed check_dc288d5eb02b_21 e :=
  matched_iff check_dc288d5eb02b_21 e
example : tests check_dc288d5eb02b_21 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第四条（节选）　立法应当遵循《中华人民共和国立法法》确定的基本原则，
同一记录办理事项核对
-/
def check_87603b381bc0_4 : Rule :=
  ⟨"立法应当", false, .actFollow, "《中华人民共和国立法法》确定的基本原则"⟩
theorem rule_87603b381bc0_4 (e : Evidence) :
    review check_87603b381bc0_4 e = .matched ↔ backed check_87603b381bc0_4 e :=
  matched_iff check_87603b381bc0_4 e
example : tests check_87603b381bc0_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第六十二条（节选）　编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以开展立法协商，
同一记录可选事项核对
-/
def check_87603b381bc0_62 : Rule :=
  ⟨"编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以", true, .actCarryOut, "立法协商"⟩
theorem rule_87603b381bc0_62 (e : Evidence) :
    review check_87603b381bc0_62 e = .matched ↔ backed check_87603b381bc0_62 e :=
  matched_iff check_87603b381bc0_62 e
example : tests check_87603b381bc0_62 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第八条（节选）　总体规划应当明确风景区的范围以及核心景区的范围。
同一记录办理事项核对
-/
def check_a3db6795d574_8 : Rule :=
  ⟨"总体规划应当", false, .actSpecify, "风景区的范围以及核心景区的范围"⟩
theorem rule_a3db6795d574_8 (e : Evidence) :
    review check_a3db6795d574_8 e = .matched ↔ backed check_a3db6795d574_8 e :=
  matched_iff check_a3db6795d574_8 e
example : tests check_a3db6795d574_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第三十七条（节选）　风景区管理机构应当建立健全投诉举报制度，
同一记录办理事项核对
-/
def check_a3db6795d574_37 : Rule :=
  ⟨"风景区管理机构应当", false, .actBuildAndImprove, "投诉举报制度"⟩
theorem rule_a3db6795d574_37 (e : Evidence) :
    review check_a3db6795d574_37 e = .matched ↔ backed check_a3db6795d574_37 e :=
  matched_iff check_a3db6795d574_37 e
example : tests check_a3db6795d574_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第二十一条（节选）　轨道交通线网规划批准后，应当设立规划线路控制保护区，
同一记录办理事项核对
-/
def check_512384e65fdf_21 : Rule :=
  ⟨"轨道交通线网规划批准后，应当", false, .actCreate, "规划线路控制保护区"⟩
theorem rule_512384e65fdf_21 (e : Evidence) :
    review check_512384e65fdf_21 e = .matched ↔ backed check_512384e65fdf_21 e :=
  matched_iff check_512384e65fdf_21 e
example : tests check_512384e65fdf_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文节选
第十九条（节选）　游客在森林公园景区范围内应当遵守文明敬香的规定，
同一记录办理事项核对
-/
def check_8ff9306daebf_19 : Rule :=
  ⟨"游客在森林公园景区范围内应当", false, .actObserve, "文明敬香的规定"⟩
theorem rule_8ff9306daebf_19 (e : Evidence) :
    review check_8ff9306daebf_19 e = .matched ↔ backed check_8ff9306daebf_19 e :=
  matched_iff check_8ff9306daebf_19 e
example : tests check_8ff9306daebf_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
