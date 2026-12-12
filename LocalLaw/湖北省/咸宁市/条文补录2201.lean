import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第五十二条（节选）　常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_e2c60e2ae236_52 : Rule := ⟨"常务委员会工作机构研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_e2c60e2ae236_52 (e : Evidence) :
    review check_e2c60e2ae236_52 e = .missing ↔ gap check_e2c60e2ae236_52 e :=
  gap_iff check_e2c60e2ae236_52 e
example : tests check_e2c60e2ae236_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第十六条（节选）　跨行政区域的，由共同的上一级人民政府环境卫生主管部门确定。
决定审批主体
-/
def check_1e8ce9ade0f5_16 : Rule := ⟨"跨行政区域的，", "共同的上一级人民政府环境卫生主管部门", .decide, "确定", false, false⟩
theorem rule_1e8ce9ade0f5_16 (e : Evidence) :
    review check_1e8ce9ade0f5_16 e = .missing ↔ gap check_1e8ce9ade0f5_16 e :=
  gap_iff check_1e8ce9ade0f5_16 e
example : tests check_1e8ce9ade0f5_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第三十五条（节选）　树龄在三十年以上不满七十年的桂花树，由市人民政府制定保护办法。
制定编制主体
-/
def check_1d395759dc42_35 : Rule := ⟨"树龄在三十年以上不满七十年的桂花树，", "市人民政府", .prepare, "制定保护办法", false, false⟩
theorem rule_1d395759dc42_35 (e : Evidence) :
    review check_1d395759dc42_35 e = .missing ↔ gap check_1d395759dc42_35 e :=
  gap_iff check_1d395759dc42_35 e
example : tests check_1d395759dc42_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第九条（节选）　具体保护范围由市人民政府组织流域县（市、区）人民政府勘界划定和公布。
组织实施主体
-/
def check_d9d13e4a2565_9 : Rule := ⟨"具体保护范围", "市人民政府", .organize, "组织流域县（市、区）人民政府勘界划定和公布", false, false⟩
theorem rule_d9d13e4a2565_9 (e : Evidence) :
    review check_d9d13e4a2565_9 e = .missing ↔ gap check_d9d13e4a2565_9 e :=
  gap_iff check_d9d13e4a2565_9 e
example : tests check_d9d13e4a2565_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第四十三条（节选）　联席会议的日常工作由市人民政府生态环境行政主管部门承担。
办理管理主体
-/
def check_4f9ed77475b2_43 : Rule := ⟨"联席会议的日常工作", "市人民政府生态环境行政主管部门", .administer, "承担", false, false⟩
theorem rule_4f9ed77475b2_43 (e : Evidence) :
    review check_4f9ed77475b2_43 e = .missing ↔ gap check_4f9ed77475b2_43 e :=
  gap_iff check_4f9ed77475b2_43 e
example : tests check_4f9ed77475b2_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第四十八条（节选）　考核办法由市人民政府制定并组织实施，
制定编制主体
-/
def check_4f9ed77475b2_48 : Rule := ⟨"考核办法", "市人民政府", .prepare, "制定并组织实施", false, false⟩
theorem rule_4f9ed77475b2_48 (e : Evidence) :
    review check_4f9ed77475b2_48 e = .missing ↔ gap check_4f9ed77475b2_48 e :=
  gap_iff check_4f9ed77475b2_48 e
example : tests check_4f9ed77475b2_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
