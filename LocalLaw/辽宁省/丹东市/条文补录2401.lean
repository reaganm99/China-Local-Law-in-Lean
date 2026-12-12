import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第十四条（节选）　法制工作委员会应当通过新闻媒体和常务委员会网站发布公告，
公示公开要求
-/
def check_ceb1fe453721_14 : Rule := ⟨"法制工作委员会", none, "通过新闻媒体和常务委员会网站发布", none, .publish, "公告", ""⟩
theorem rule_ceb1fe453721_14 (e : Evidence) :
    review check_ceb1fe453721_14 e = .missing ↔ gap check_ceb1fe453721_14 e :=
  gap_iff check_ceb1fe453721_14 e
example : tests check_ceb1fe453721_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第四十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_ceb1fe453721_48 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ceb1fe453721_48 (e : Evidence) :
    review check_ceb1fe453721_48 e = .missing ↔ gap check_ceb1fe453721_48 e :=
  gap_iff check_ceb1fe453721_48 e
example : tests check_ceb1fe453721_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第四十九条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_ceb1fe453721_49 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ceb1fe453721_49 (e : Evidence) :
    review check_ceb1fe453721_49 e = .missing ↔ gap check_ceb1fe453721_49 e :=
  gap_iff check_ceb1fe453721_49 e
example : tests check_ceb1fe453721_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第十七条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_62d3c5eccecc_17 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_62d3c5eccecc_17 (e : Evidence) :
    review check_62d3c5eccecc_17 e = .missing ↔ gap check_62d3c5eccecc_17 e :=
  gap_iff check_62d3c5eccecc_17 e
example : tests check_62d3c5eccecc_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第三十五条（节选）　养老机构应当公示服务主体资质、服务项目、服务内容、收费标准、收费依据和监督电话。
公示公开要求
-/
def check_76b65bc62918_35 : Rule := ⟨"养老机构", none, "", none, .publish, "公示", "服务主体资质、服务项目、服务内容、收费标准、收费依据和监督电话"⟩
theorem rule_76b65bc62918_35 (e : Evidence) :
    review check_76b65bc62918_35 e = .missing ↔ gap check_76b65bc62918_35 e :=
  gap_iff check_76b65bc62918_35 e
example : tests check_76b65bc62918_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第九条（节选）　红色资源名录应当载明名称、级别、位置、文化内涵、历史价值、产权归属、形成时间、保护管理部门、保护责任人等内容。
登记备案要求
-/
def check_c4f8dae6f95c_9 : Rule := ⟨"红色资源名录", none, "", none, .register, "载明", "名称、级别、位置、文化内涵、历史价值、产权归属、形成时间、保护管理部门、保护责任人等内容"⟩
theorem rule_c4f8dae6f95c_9 (e : Evidence) :
    review check_c4f8dae6f95c_9 e = .missing ↔ gap check_c4f8dae6f95c_9 e :=
  gap_iff check_c4f8dae6f95c_9 e
example : tests check_c4f8dae6f95c_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
