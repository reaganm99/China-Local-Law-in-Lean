import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第四条（节选）　立法计划由常务委员会主任会议组织实施。
组织实施主体
-/
def check_e41234da860d_4 : Rule := ⟨"立法计划", "常务委员会主任会议", .organize, "组织实施", false, false⟩
theorem rule_e41234da860d_4 (e : Evidence) :
    review check_e41234da860d_4 e = .missing ↔ gap check_e41234da860d_4 e :=
  gap_iff check_e41234da860d_4 e
example : tests check_e41234da860d_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定；
决定审批主体
-/
def check_e41234da860d_14 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，", "大会全体会议", .decide, "决定", false, false⟩
theorem rule_e41234da860d_14 (e : Evidence) :
    review check_e41234da860d_14 e = .missing ↔ gap check_e41234da860d_14 e :=
  gap_iff check_e41234da860d_14 e
example : tests check_e41234da860d_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第二十九条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_e41234da860d_29 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_e41234da860d_29 (e : Evidence) :
    review check_e41234da860d_29 e = .missing ↔ gap check_e41234da860d_29 e :=
  gap_iff check_e41234da860d_29 e
example : tests check_e41234da860d_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第十一条（节选）　老旧住宅小区成立首次业主大会所需资料，由街道办事处、乡镇人民政府负责调取，
办理管理主体
-/
def check_abd2098a1b60_11 : Rule := ⟨"老旧住宅小区成立首次业主大会所需资料，", "街道办事处、乡镇人民政府", .administer, "负责调取", false, false⟩
theorem rule_abd2098a1b60_11 (e : Evidence) :
    review check_abd2098a1b60_11 e = .missing ↔ gap check_abd2098a1b60_11 e :=
  gap_iff check_abd2098a1b60_11 e
example : tests check_abd2098a1b60_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第十一条（节选）　在地下水限制开采区，确需取用地下水的，由市水行政主管部门报经省水行政主管部门审查同意，
决定审批主体
-/
def check_399ec06182be_11 : Rule := ⟨"在地下水限制开采区，确需取用地下水的，", "市水行政主管部门报经省水行政主管部门", .decide, "审查同意", false, false⟩
theorem rule_399ec06182be_11 (e : Evidence) :
    review check_399ec06182be_11 e = .missing ↔ gap check_399ec06182be_11 e :=
  gap_iff check_399ec06182be_11 e
example : tests check_399ec06182be_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第二十五条（节选）　公共排水设施及城市道路、桥涵工程配套建设的公共排水设施在正式移交前，由建设单位负责。
办理管理主体
-/
def check_7cad9ed62e72_25 : Rule := ⟨"公共排水设施及城市道路、桥涵工程配套建设的公共排水设施在正式移交前，", "建设单位", .administer, "负责", false, false⟩
theorem rule_7cad9ed62e72_25 (e : Evidence) :
    review check_7cad9ed62e72_25 e = .missing ↔ gap check_7cad9ed62e72_25 e :=
  gap_iff check_7cad9ed62e72_25 e
example : tests check_7cad9ed62e72_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第二十六条（节选）　封闭区域内的排水设施及其与城市公共排水设施连接点间的部分由管理单位负责。
办理管理主体
-/
def check_7cad9ed62e72_26 : Rule := ⟨"封闭区域内的排水设施及其与城市公共排水设施连接点间的部分", "管理单位", .administer, "负责", false, false⟩
theorem rule_7cad9ed62e72_26 (e : Evidence) :
    review check_7cad9ed62e72_26 e = .missing ↔ gap check_7cad9ed62e72_26 e :=
  gap_iff check_7cad9ed62e72_26 e
example : tests check_7cad9ed62e72_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第二十七条（节选）　住宅区建筑红线外与城市公共排水设施连接点间的部分，无产权所有者的，由属地排水主管部门负责。
办理管理主体
-/
def check_7cad9ed62e72_27 : Rule := ⟨"住宅区建筑红线外与城市公共排水设施连接点间的部分，无产权所有者的，", "属地排水主管部门", .administer, "负责", false, false⟩
theorem rule_7cad9ed62e72_27 (e : Evidence) :
    review check_7cad9ed62e72_27 e = .missing ↔ gap check_7cad9ed62e72_27 e :=
  gap_iff check_7cad9ed62e72_27 e
example : tests check_7cad9ed62e72_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第六条（节选）　农村公共消防水源和消防供水设施由县（市、区）人民政府负责建设，
办理管理主体
-/
def check_d5d737dec897_6 : Rule := ⟨"农村公共消防水源和消防供水设施", "县（市、区）人民政府", .administer, "负责建设", false, false⟩
theorem rule_d5d737dec897_6 (e : Evidence) :
    review check_d5d737dec897_6 e = .missing ↔ gap check_d5d737dec897_6 e :=
  gap_iff check_d5d737dec897_6 e
example : tests check_d5d737dec897_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第十九条（节选）　发生一般火灾事故的，由事故发生地县（市、区）人民政府负责组织调查处理；
办理管理主体
-/
def check_d5d737dec897_19 : Rule := ⟨"发生一般火灾事故的，", "事故发生地县（市、区）人民政府", .administer, "负责组织调查处理", false, false⟩
theorem rule_d5d737dec897_19 (e : Evidence) :
    review check_d5d737dec897_19 e = .missing ↔ gap check_d5d737dec897_19 e :=
  gap_iff check_d5d737dec897_19 e
example : tests check_d5d737dec897_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
