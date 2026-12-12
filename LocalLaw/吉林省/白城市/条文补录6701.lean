import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第三条（节选）　养犬管理应当遵循政府部门监管，
同一记录办理事项核对
-/
def check_811d9e33df94_3 : Rule :=
  ⟨"养犬管理应当", false, .actFollow, "政府部门监管"⟩
theorem rule_811d9e33df94_3 (e : Evidence) :
    review check_811d9e33df94_3 e = .matched ↔ backed check_811d9e33df94_3 e :=
  matched_iff check_811d9e33df94_3 e
example : tests check_811d9e33df94_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第十九条（节选）　市、区人民政府在不影响城市交通、环境卫生和居民生活的前提下，可以划定临时设摊经营区域。
同一记录可选事项核对
-/
def check_3bc1c66bd82d_19 : Rule :=
  ⟨"市、区人民政府在不影响城市交通、环境卫生和居民生活的前提下，可以", true, .actDemarcate, "临时设摊经营区域"⟩
theorem rule_3bc1c66bd82d_19 (e : Evidence) :
    review check_3bc1c66bd82d_19 e = .matched ↔ backed check_3bc1c66bd82d_19 e :=
  matched_iff check_3bc1c66bd82d_19 e
example : tests check_3bc1c66bd82d_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第二十七条（节选）　城市管理有关执法部门应当落实行政执法责任制度，
同一记录办理事项核对
-/
def check_3bc1c66bd82d_27 : Rule :=
  ⟨"城市管理有关执法部门应当", false, .actImplement, "行政执法责任制度"⟩
theorem rule_3bc1c66bd82d_27 (e : Evidence) :
    review check_3bc1c66bd82d_27 e = .matched ↔ backed check_3bc1c66bd82d_27 e :=
  matched_iff check_3bc1c66bd82d_27 e
example : tests check_3bc1c66bd82d_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第二十一条（节选）　产权人对城市桥涵设施应当实施经常性检查、定期检测、特殊检测，
同一记录办理事项核对
-/
def check_6e6f0c4a01d3_21 : Rule :=
  ⟨"产权人对城市桥涵设施应当", false, .actApply, "经常性检查、定期检测、特殊检测"⟩
theorem rule_6e6f0c4a01d3_21 (e : Evidence) :
    review check_6e6f0c4a01d3_21 e = .matched ↔ backed check_6e6f0c4a01d3_21 e :=
  matched_iff check_6e6f0c4a01d3_21 e
example : tests check_6e6f0c4a01d3_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第三十六条（节选）　行政执法部门、新闻媒体应当设立不文明行为曝光平台，
同一记录办理事项核对
-/
def check_54c40e0d3ebe_36 : Rule :=
  ⟨"行政执法部门、新闻媒体应当", false, .actCreate, "不文明行为曝光平台"⟩
theorem rule_54c40e0d3ebe_36 (e : Evidence) :
    review check_54c40e0d3ebe_36 e = .matched ↔ backed check_54c40e0d3ebe_36 e :=
  matched_iff check_54c40e0d3ebe_36 e
example : tests check_54c40e0d3ebe_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
