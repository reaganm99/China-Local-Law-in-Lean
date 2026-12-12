import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第二十六条（节选）　因新建公共设施需要修剪树木的，修剪费用由建设单位承担；
办理管理主体
-/
def check_0905b5692c5c_26 : Rule := ⟨"因新建公共设施需要修剪树木的，修剪费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_0905b5692c5c_26 (e : Evidence) :
    review check_0905b5692c5c_26 e = .missing ↔ gap check_0905b5692c5c_26 e :=
  gap_iff check_0905b5692c5c_26 e
example : tests check_0905b5692c5c_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第二十三条（节选）　秸秆综合利用政策优惠和资金补贴的具体办法，由市、县（区）人民政府制定。
制定编制主体
-/
def check_40c11a770837_23 : Rule := ⟨"秸秆综合利用政策优惠和资金补贴的具体办法，", "市、县（区）人民政府", .prepare, "制定", false, false⟩
theorem rule_40c11a770837_23 (e : Evidence) :
    review check_40c11a770837_23 e = .missing ↔ gap check_40c11a770837_23 e :=
  gap_iff check_40c11a770837_23 e
example : tests check_40c11a770837_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第十一条（节选）　立法规划需要调整的，由常务委员会法制工作机构提出意见，
制定编制主体
-/
def check_89df44f09412_11 : Rule := ⟨"立法规划需要调整的，", "常务委员会法制工作机构", .prepare, "提出意见", false, false⟩
theorem rule_89df44f09412_11 (e : Evidence) :
    review check_89df44f09412_11 e = .missing ↔ gap check_89df44f09412_11 e :=
  gap_iff check_89df44f09412_11 e
example : tests check_89df44f09412_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第十六条（节选）　列入年度立法计划的地方性法规草案一般由市人民政府有关部门负责起草；
办理管理主体
-/
def check_89df44f09412_16 : Rule := ⟨"列入年度立法计划的地方性法规草案一般", "市人民政府有关部门", .administer, "负责起草", false, false⟩
theorem rule_89df44f09412_16 (e : Evidence) :
    review check_89df44f09412_16 e = .missing ↔ gap check_89df44f09412_16 e :=
  gap_iff check_89df44f09412_16 e
example : tests check_89df44f09412_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第三十三条（节选）　主任会议向常务委员会提出的法规案，由常务委员会会议审议。
决定审批主体
-/
def check_89df44f09412_33 : Rule := ⟨"主任会议向常务委员会提出的法规案，", "常务委员会会议", .decide, "审议", false, false⟩
theorem rule_89df44f09412_33 (e : Evidence) :
    review check_89df44f09412_33 e = .missing ↔ gap check_89df44f09412_33 e :=
  gap_iff check_89df44f09412_33 e
example : tests check_89df44f09412_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第五十一条（节选）　法制监察司法委员会根据会议审议意见进行修改，提出审议结果的报告和法规草案表决稿，由主任会议决定提请常务委员会全体会议表决。
决定审批主体
-/
def check_89df44f09412_51 : Rule := ⟨"法制监察司法委员会根据会议审议意见进行修改，提出审议结果的报告和法规草案表决稿，", "主任会议", .decide, "决定提请常务委员会全体会议表决", false, false⟩
theorem rule_89df44f09412_51 (e : Evidence) :
    review check_89df44f09412_51 e = .missing ↔ gap check_89df44f09412_51 e :=
  gap_iff check_89df44f09412_51 e
example : tests check_89df44f09412_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
