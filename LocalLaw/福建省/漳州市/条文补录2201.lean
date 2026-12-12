import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第六十六条（节选）　常务委员会对规章作出的撤销决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_a97c2fdcdf8b_66 : Rule := ⟨"常务委员会对规章作出的撤销决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_a97c2fdcdf8b_66 (e : Evidence) :
    review check_a97c2fdcdf8b_66 e = .missing ↔ gap check_a97c2fdcdf8b_66 e :=
  gap_iff check_a97c2fdcdf8b_66 e
example : tests check_a97c2fdcdf8b_66 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第九条（节选）　水土污染综合防治工作办法由市人民政府制定。
制定编制主体
-/
def check_14f6752e9731_9 : Rule := ⟨"水土污染综合防治工作办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_14f6752e9731_9 (e : Evidence) :
    review check_14f6752e9731_9 e = .missing ↔ gap check_14f6752e9731_9 e :=
  gap_iff check_14f6752e9731_9 e
example : tests check_14f6752e9731_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第二条（节选）　城市建成区以及实行城市化管理区域的具体范围由市、县（市）人民政府确定，
决定审批主体
-/
def check_9d8a6119fcd8_2 : Rule := ⟨"城市建成区以及实行城市化管理区域的具体范围", "市、县（市）人民政府", .decide, "确定", false, false⟩
theorem rule_9d8a6119fcd8_2 (e : Evidence) :
    review check_9d8a6119fcd8_2 e = .missing ↔ gap check_9d8a6119fcd8_2 e :=
  gap_iff check_9d8a6119fcd8_2 e
example : tests check_9d8a6119fcd8_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第二条（节选）　城市建成区以及实行城市化管理的区域的具体范围由市、县（区）人民政府确定，
决定审批主体
-/
def check_9f76b7a09ac8_2 : Rule := ⟨"城市建成区以及实行城市化管理的区域的具体范围", "市、县（区）人民政府", .decide, "确定", false, false⟩
theorem rule_9f76b7a09ac8_2 (e : Evidence) :
    review check_9f76b7a09ac8_2 e = .missing ↔ gap check_9f76b7a09ac8_2 e :=
  gap_iff check_9f76b7a09ac8_2 e
example : tests check_9f76b7a09ac8_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第六条（节选）　责任区范围存在争议的，由街道办事处、镇人民政府组织相关责任人协商确定；
组织实施主体
-/
def check_9f76b7a09ac8_6 : Rule := ⟨"责任区范围存在争议的，", "街道办事处、镇人民政府", .organize, "组织相关责任人协商确定", false, false⟩
theorem rule_9f76b7a09ac8_6 (e : Evidence) :
    review check_9f76b7a09ac8_6 e = .missing ↔ gap check_9f76b7a09ac8_6 e :=
  gap_iff check_9f76b7a09ac8_6 e
example : tests check_9f76b7a09ac8_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第二条（节选）　具体范围由市、县人民政府确定，
决定审批主体
-/
def check_cbaa54626751_2 : Rule := ⟨"具体范围", "市、县人民政府", .decide, "确定", false, false⟩
theorem rule_cbaa54626751_2 (e : Evidence) :
    review check_cbaa54626751_2 e = .missing ↔ gap check_cbaa54626751_2 e :=
  gap_iff check_cbaa54626751_2 e
example : tests check_cbaa54626751_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第十九条（节选）　跨行政区域的，由共同的上一级人民政府生活垃圾监督管理部门确定并向责任区域公示。
决定审批主体
-/
def check_cbaa54626751_19 : Rule := ⟨"跨行政区域的，", "共同的上一级人民政府生活垃圾监督管理部门", .decide, "确定并向责任区域公示", false, false⟩
theorem rule_cbaa54626751_19 (e : Evidence) :
    review check_cbaa54626751_19 e = .missing ↔ gap check_cbaa54626751_19 e :=
  gap_iff check_cbaa54626751_19 e
example : tests check_cbaa54626751_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
