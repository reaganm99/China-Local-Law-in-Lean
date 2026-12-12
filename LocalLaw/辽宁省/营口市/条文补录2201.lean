import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第六十四条（节选）　法制工作委员会负责拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_0bcc604ae9f4_64 : Rule := ⟨"法制工作委员会负责拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_0bcc604ae9f4_64 (e : Evidence) :
    review check_0bcc604ae9f4_64 e = .missing ↔ gap check_0bcc604ae9f4_64 e :=
  gap_iff check_0bcc604ae9f4_64 e
example : tests check_0bcc604ae9f4_64 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第二十七条（节选）　城市供水设施的管理维护责任按结算水表为界，结算水表用水端以前的供水设施（含水表），由供水单位负责维护；
办理管理主体
-/
def check_32a51c9df1f8_27 : Rule := ⟨"城市供水设施的管理维护责任按结算水表为界，结算水表用水端以前的供水设施（含水表），", "供水单位", .administer, "负责维护", false, false⟩
theorem rule_32a51c9df1f8_27 (e : Evidence) :
    review check_32a51c9df1f8_27 e = .missing ↔ gap check_32a51c9df1f8_27 e :=
  gap_iff check_32a51c9df1f8_27 e
example : tests check_32a51c9df1f8_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第二十四条（节选）　建立由商务主管部门牵头，
组织实施主体
-/
def check_fe5edb0236a4_24 : Rule := ⟨"建立", "商务主管部门", .organize, "牵头", false, false⟩
theorem rule_fe5edb0236a4_24 (e : Evidence) :
    review check_fe5edb0236a4_24 e = .missing ↔ gap check_fe5edb0236a4_24 e :=
  gap_iff check_fe5edb0236a4_24 e
example : tests check_fe5edb0236a4_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第二十八条（节选）　公共信用信息平台建设和管理办法由市人民政府另行制定。
制定编制主体
-/
def check_1af973c245bb_28 : Rule := ⟨"公共信用信息平台建设和管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_1af973c245bb_28 (e : Evidence) :
    review check_1af973c245bb_28 e = .missing ↔ gap check_1af973c245bb_28 e :=
  gap_iff check_1af973c245bb_28 e
example : tests check_1af973c245bb_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第三十九条（节选）　对未划转业主大会管理的住宅专项维修资金，逐步推进由辖区街道办事处负责使用审核。
办理管理主体
-/
def check_c3e7ee6c0924_39 : Rule := ⟨"对未划转业主大会管理的住宅专项维修资金，逐步推进", "辖区街道办事处", .administer, "负责使用审核", false, false⟩
theorem rule_c3e7ee6c0924_39 (e : Evidence) :
    review check_c3e7ee6c0924_39 e = .missing ↔ gap check_c3e7ee6c0924_39 e :=
  gap_iff check_c3e7ee6c0924_39 e
example : tests check_c3e7ee6c0924_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第四十六条（节选）　老旧住宅区的范围由市、县（市）区人民政府确定并公布。
决定审批主体
-/
def check_c3e7ee6c0924_46 : Rule := ⟨"老旧住宅区的范围", "市、县（市）区人民政府", .decide, "确定并公布", false, false⟩
theorem rule_c3e7ee6c0924_46 (e : Evidence) :
    review check_c3e7ee6c0924_46 e = .missing ↔ gap check_c3e7ee6c0924_46 e :=
  gap_iff check_c3e7ee6c0924_46 e
example : tests check_c3e7ee6c0924_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
