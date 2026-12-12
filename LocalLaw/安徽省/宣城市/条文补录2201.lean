import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第四条（节选）　立法计划由常务委员会主任会议组织实施。
组织实施主体
-/
def check_abeffa6fad7c_4 : Rule := ⟨"立法计划", "常务委员会主任会议", .organize, "组织实施", false, false⟩
theorem rule_abeffa6fad7c_4 (e : Evidence) :
    review check_abeffa6fad7c_4 e = .missing ↔ gap check_abeffa6fad7c_4 e :=
  gap_iff check_abeffa6fad7c_4 e
example : tests check_abeffa6fad7c_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定；
决定审批主体
-/
def check_abeffa6fad7c_14 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，", "大会全体会议", .decide, "决定", false, false⟩
theorem rule_abeffa6fad7c_14 (e : Evidence) :
    review check_abeffa6fad7c_14 e = .missing ↔ gap check_abeffa6fad7c_14 e :=
  gap_iff check_abeffa6fad7c_14 e
example : tests check_abeffa6fad7c_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第二十七条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_abeffa6fad7c_27 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_abeffa6fad7c_27 (e : Evidence) :
    review check_abeffa6fad7c_27 e = .missing ↔ gap check_abeffa6fad7c_27 e :=
  gap_iff check_abeffa6fad7c_27 e
example : tests check_abeffa6fad7c_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第十四条（节选）　首次业主大会会议的筹备经费由建设单位承担，
办理管理主体
-/
def check_dab41733de86_14 : Rule := ⟨"首次业主大会会议的筹备经费", "建设单位", .administer, "承担", false, false⟩
theorem rule_dab41733de86_14 (e : Evidence) :
    review check_dab41733de86_14 e = .missing ↔ gap check_dab41733de86_14 e :=
  gap_iff check_dab41733de86_14 e
example : tests check_dab41733de86_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第二十九条（节选）　业主大会成立前，物业管理共用部位、共用设施设备的使用、经营方案由开展物业服务的单位组织制定。
组织实施主体
-/
def check_dab41733de86_29 : Rule := ⟨"业主大会成立前，物业管理共用部位、共用设施设备的使用、经营方案", "开展物业服务的单位", .organize, "组织制定", false, false⟩
theorem rule_dab41733de86_29 (e : Evidence) :
    review check_dab41733de86_29 e = .missing ↔ gap check_dab41733de86_29 e :=
  gap_iff check_dab41733de86_29 e
example : tests check_dab41733de86_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第八条（节选）　风景区规划分为总体规划和详细规划，风景区规划由市人民政府依法编制。
制定编制主体
-/
def check_44669932dc69_8 : Rule := ⟨"风景区规划分为总体规划和详细规划，风景区规划", "市人民政府", .prepare, "编制", true, false⟩
theorem rule_44669932dc69_8 (e : Evidence) :
    review check_44669932dc69_8 e = .missing ↔ gap check_44669932dc69_8 e :=
  gap_iff check_44669932dc69_8 e
example : tests check_44669932dc69_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第十二条（节选）　市管理处管理的水利工程用地的不动产登记，涉及宣州区行政区域的，由市人民政府不动产登记机构办理；
办理管理主体
-/
def check_0ce4f9a2b610_12 : Rule := ⟨"市管理处管理的水利工程用地的不动产登记，涉及宣州区行政区域的，", "市人民政府不动产登记机构", .administer, "办理", false, false⟩
theorem rule_0ce4f9a2b610_12 (e : Evidence) :
    review check_0ce4f9a2b610_12 e = .missing ↔ gap check_0ce4f9a2b610_12 e :=
  gap_iff check_0ce4f9a2b610_12 e
example : tests check_0ce4f9a2b610_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
