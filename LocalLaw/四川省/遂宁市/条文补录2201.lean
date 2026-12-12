import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第六十一条（节选）　报请批准地方性法规的议案、文本及其说明和有关资料的准备工作，由常务委员会法制工作机构负责办理。
办理管理主体
-/
def check_2b25cd94db11_61 : Rule := ⟨"报请批准地方性法规的议案、文本及其说明和有关资料的准备工作，", "常务委员会法制工作机构", .administer, "负责办理", false, false⟩
theorem rule_2b25cd94db11_61 (e : Evidence) :
    review check_2b25cd94db11_61 e = .missing ↔ gap check_2b25cd94db11_61 e :=
  gap_iff check_2b25cd94db11_61 e
example : tests check_2b25cd94db11_61 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文节选
第十六条（节选）　机动车公共停车场的收费标准及其监管办法由市人民政府制定并向社会公布，
制定编制主体
-/
def check_fe72df39421f_16 : Rule := ⟨"机动车公共停车场的收费标准及其监管办法", "市人民政府", .prepare, "制定并向社会公布", false, false⟩
theorem rule_fe72df39421f_16 (e : Evidence) :
    review check_fe72df39421f_16 e = .missing ↔ gap check_fe72df39421f_16 e :=
  gap_iff check_fe72df39421f_16 e
example : tests check_fe72df39421f_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第二条（节选）　城市建成区及其他实行城市化管理区域的具体范围，由市、县（市、区）人民政府确定并向社会公布。
决定审批主体
-/
def check_b6a3b6533ec8_2 : Rule := ⟨"城市建成区及其他实行城市化管理区域的具体范围，", "市、县（市、区）人民政府", .decide, "确定并向社会公布", false, false⟩
theorem rule_b6a3b6533ec8_2 (e : Evidence) :
    review check_b6a3b6533ec8_2 e = .missing ↔ gap check_b6a3b6533ec8_2 e :=
  gap_iff check_b6a3b6533ec8_2 e
example : tests check_b6a3b6533ec8_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第四十四条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_7a4e2b8569ae_44 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_7a4e2b8569ae_44 (e : Evidence) :
    review check_7a4e2b8569ae_44 e = .missing ↔ gap check_7a4e2b8569ae_44 e :=
  gap_iff check_7a4e2b8569ae_44 e
example : tests check_7a4e2b8569ae_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第四十六条（节选）　过渡期由市人民政府确定。
决定审批主体
-/
def check_7a4e2b8569ae_46 : Rule := ⟨"过渡期", "市人民政府", .decide, "确定", false, false⟩
theorem rule_7a4e2b8569ae_46 (e : Evidence) :
    review check_7a4e2b8569ae_46 e = .missing ↔ gap check_7a4e2b8569ae_46 e :=
  gap_iff check_7a4e2b8569ae_46 e
example : tests check_7a4e2b8569ae_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第三十一条（节选）　表彰奖励和支持保障的具体办法，由市人民政府制定。
制定编制主体
-/
def check_5414b83900be_31 : Rule := ⟨"表彰奖励和支持保障的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_5414b83900be_31 (e : Evidence) :
    review check_5414b83900be_31 e = .missing ↔ gap check_5414b83900be_31 e :=
  gap_iff check_5414b83900be_31 e
example : tests check_5414b83900be_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第十四条（节选）　已产生业主委员会的，业主大会会议由业主委员会组织召开。
组织实施主体
-/
def check_8fcc0df56b5b_14 : Rule := ⟨"已产生业主委员会的，业主大会会议", "业主委员会", .organize, "组织召开", false, false⟩
theorem rule_8fcc0df56b5b_14 (e : Evidence) :
    review check_8fcc0df56b5b_14 e = .missing ↔ gap check_8fcc0df56b5b_14 e :=
  gap_iff check_8fcc0df56b5b_14 e
example : tests check_8fcc0df56b5b_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第四十三条（节选）　物业服务区域内电力容量不足的，由业主委员会向物业所在地的供电专业经营单位提出扩容申请；
制定编制主体
-/
def check_8fcc0df56b5b_43 : Rule := ⟨"物业服务区域内电力容量不足的，", "业主委员会向物业所在地的供电专业经营单位", .prepare, "提出扩容申请", false, false⟩
theorem rule_8fcc0df56b5b_43 (e : Evidence) :
    review check_8fcc0df56b5b_43 e = .missing ↔ gap check_8fcc0df56b5b_43 e :=
  gap_iff check_8fcc0df56b5b_43 e
example : tests check_8fcc0df56b5b_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第十二条（节选）　县级集中式饮用水水源的保护区划定，由县（市、区）人民政府组织论证后提出方案，
组织实施主体
-/
def check_8b097fe53623_12 : Rule := ⟨"县级集中式饮用水水源的保护区划定，", "县（市、区）人民政府", .organize, "组织论证后提出方案", false, false⟩
theorem rule_8b097fe53623_12 (e : Evidence) :
    review check_8b097fe53623_12 e = .missing ↔ gap check_8b097fe53623_12 e :=
  gap_iff check_8b097fe53623_12 e
example : tests check_8b097fe53623_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
