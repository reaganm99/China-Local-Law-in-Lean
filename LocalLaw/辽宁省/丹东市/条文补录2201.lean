import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第十八条（节选）　地方立法规划和地方立法计划在执行过程中需要对个别立法项目进行调整的，由法制工作委员会提出意见，
制定编制主体
-/
def check_ceb1fe453721_18 : Rule := ⟨"地方立法规划和地方立法计划在执行过程中需要对个别立法项目进行调整的，", "法制工作委员会", .prepare, "提出意见", false, false⟩
theorem rule_ceb1fe453721_18 (e : Evidence) :
    review check_ceb1fe453721_18 e = .missing ↔ gap check_ceb1fe453721_18 e :=
  gap_iff check_ceb1fe453721_18 e
example : tests check_ceb1fe453721_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第六十一条（节选）　法制工作委员会负责拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_ceb1fe453721_61 : Rule := ⟨"法制工作委员会负责拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_ceb1fe453721_61 (e : Evidence) :
    review check_ceb1fe453721_61 e = .missing ↔ gap check_ceb1fe453721_61 e :=
  gap_iff check_ceb1fe453721_61 e
example : tests check_ceb1fe453721_61 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第七十一条（节选）　报请辽宁省人民代表大会常务委员会批准地方性法规的文本、书面报告、说明、法律依据等有关材料，由法制工作委员会负责起草、收集整理。
办理管理主体
-/
def check_ceb1fe453721_71 : Rule := ⟨"报请辽宁省人民代表大会常务委员会批准地方性法规的文本、书面报告、说明、法律依据等有关材料，", "法制工作委员会", .administer, "负责起草、收集整理", false, false⟩
theorem rule_ceb1fe453721_71 (e : Evidence) :
    review check_ceb1fe453721_71 e = .missing ↔ gap check_ceb1fe453721_71 e :=
  gap_iff check_ceb1fe453721_71 e
example : tests check_ceb1fe453721_71 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第六条（节选）　会议召开的日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_62d3c5eccecc_6 : Rule := ⟨"会议召开的日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_62d3c5eccecc_6 (e : Evidence) :
    review check_62d3c5eccecc_6 e = .missing ↔ gap check_62d3c5eccecc_6 e :=
  gap_iff check_62d3c5eccecc_6 e
example : tests check_62d3c5eccecc_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第十六条（节选）　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_62d3c5eccecc_16 : Rule := ⟨"代表团审议议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_62d3c5eccecc_16 (e : Evidence) :
    review check_62d3c5eccecc_16 e = .missing ↔ gap check_62d3c5eccecc_16 e :=
  gap_iff check_62d3c5eccecc_16 e
example : tests check_62d3c5eccecc_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第二十四条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_62d3c5eccecc_24 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_62d3c5eccecc_24 (e : Evidence) :
    review check_62d3c5eccecc_24 e = .missing ↔ gap check_62d3c5eccecc_24 e :=
  gap_iff check_62d3c5eccecc_24 e
example : tests check_62d3c5eccecc_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第六十九条（节选）　本规则在市人民代表大会会议期间，由市人民代表大会主席团负责解释；
办理管理主体
-/
def check_62d3c5eccecc_69 : Rule := ⟨"本规则在市人民代表大会会议期间，", "市人民代表大会主席团", .administer, "负责解释", false, false⟩
theorem rule_62d3c5eccecc_69 (e : Evidence) :
    review check_62d3c5eccecc_69 e = .missing ↔ gap check_62d3c5eccecc_69 e :=
  gap_iff check_62d3c5eccecc_69 e
example : tests check_62d3c5eccecc_69 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第十条（节选）　其他镇总体规划和乡规划由镇、乡人民政府组织编制，
组织实施主体
-/
def check_afed4ad3c930_10 : Rule := ⟨"其他镇总体规划和乡规划", "镇、乡人民政府", .organize, "组织编制", false, false⟩
theorem rule_afed4ad3c930_10 (e : Evidence) :
    review check_afed4ad3c930_10 e = .missing ↔ gap check_afed4ad3c930_10 e :=
  gap_iff check_afed4ad3c930_10 e
example : tests check_afed4ad3c930_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第十三条（节选）　区属镇的控制性详细规划，由镇人民政府组织编制，
组织实施主体
-/
def check_afed4ad3c930_13 : Rule := ⟨"区属镇的控制性详细规划，", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_afed4ad3c930_13 (e : Evidence) :
    review check_afed4ad3c930_13 e = .missing ↔ gap check_afed4ad3c930_13 e :=
  gap_iff check_afed4ad3c930_13 e
example : tests check_afed4ad3c930_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第十一条（节选）　对管理中出现的责任争议协商不成的，由上一级水行政主管部门协调予以明确，
组织实施主体
-/
def check_094012389146_11 : Rule := ⟨"对管理中出现的责任争议协商不成的，", "上一级水行政主管部门", .organize, "协调予以明确", false, false⟩
theorem rule_094012389146_11 (e : Evidence) :
    review check_094012389146_11 e = .missing ↔ gap check_094012389146_11 e :=
  gap_iff check_094012389146_11 e
example : tests check_094012389146_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第二十二条（节选）　水域、滩涂跨行政区域的，由共同的上一级人民政府核发养殖证。
办理管理主体
-/
def check_094012389146_22 : Rule := ⟨"水域、滩涂跨行政区域的，", "共同的上一级人民政府", .administer, "核发养殖证", false, false⟩
theorem rule_094012389146_22 (e : Evidence) :
    review check_094012389146_22 e = .missing ↔ gap check_094012389146_22 e :=
  gap_iff check_094012389146_22 e
example : tests check_094012389146_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第六条（节选）　由自然保护区管理机构制定联合管理委员会的工作章程，
制定编制主体
-/
def check_402e035083e1_6 : Rule := ⟨"", "自然保护区管理机构", .prepare, "制定联合管理委员会的工作章程", false, false⟩
theorem rule_402e035083e1_6 (e : Evidence) :
    review check_402e035083e1_6 e = .missing ↔ gap check_402e035083e1_6 e :=
  gap_iff check_402e035083e1_6 e
example : tests check_402e035083e1_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
