import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第二条（节选）　市级传统村落申报、认定的具体办法由市人民政府制定。
制定编制主体
-/
def check_eb7ff3bd2059_2 : Rule := ⟨"市级传统村落申报、认定的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_eb7ff3bd2059_2 (e : Evidence) :
    review check_eb7ff3bd2059_2 e = .missing ↔ gap check_eb7ff3bd2059_2 e :=
  gap_iff check_eb7ff3bd2059_2 e
example : tests check_eb7ff3bd2059_2 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第十一条（节选）　跨行政区域的，由共同的上一级人民政府市容环境卫生行政主管部门确定。
决定审批主体
-/
def check_4a0e015fb313_11 : Rule := ⟨"跨行政区域的，", "共同的上一级人民政府市容环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_4a0e015fb313_11 (e : Evidence) :
    review check_4a0e015fb313_11 e = .missing ↔ gap check_4a0e015fb313_11 e :=
  gap_iff check_4a0e015fb313_11 e
example : tests check_4a0e015fb313_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第四十五条（节选）　环境卫生作业规范由市市容环境卫生行政主管部门制定。
制定编制主体
-/
def check_4a0e015fb313_45 : Rule := ⟨"环境卫生作业规范", "市市容环境卫生行政主管部门", .prepare, "制定", false, false⟩
theorem rule_4a0e015fb313_45 (e : Evidence) :
    review check_4a0e015fb313_45 e = .missing ↔ gap check_4a0e015fb313_45 e :=
  gap_iff check_4a0e015fb313_45 e
example : tests check_4a0e015fb313_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第十八条（节选）　市域快速轨道的工程验收、不载客试运行、初期运营、正式运营条件和规范由市交通运输主管部门制定并组织实施。
制定编制主体
-/
def check_b709531ec42e_18 : Rule := ⟨"市域快速轨道的工程验收、不载客试运行、初期运营、正式运营条件和规范", "市交通运输主管部门", .prepare, "制定并组织实施", false, false⟩
theorem rule_b709531ec42e_18 (e : Evidence) :
    review check_b709531ec42e_18 e = .missing ↔ gap check_b709531ec42e_18 e :=
  gap_iff check_b709531ec42e_18 e
example : tests check_b709531ec42e_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第二十一条（节选）　具体办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_173307afd12c_21 : Rule := ⟨"具体办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_173307afd12c_21 (e : Evidence) :
    review check_173307afd12c_21 e = .missing ↔ gap check_173307afd12c_21 e :=
  gap_iff check_173307afd12c_21 e
example : tests check_173307afd12c_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第十四条（节选）　首次业主大会会议的筹备经费由建设单位承担。
办理管理主体
-/
def check_2a6797460486_14 : Rule := ⟨"首次业主大会会议的筹备经费", "建设单位", .administer, "承担", false, false⟩
theorem rule_2a6797460486_14 (e : Evidence) :
    review check_2a6797460486_14 e = .missing ↔ gap check_2a6797460486_14 e :=
  gap_iff check_2a6797460486_14 e
example : tests check_2a6797460486_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第十条（节选）　校企合作协议示范文本由市教育行政部门制定。
制定编制主体
-/
def check_1893699d781c_10 : Rule := ⟨"校企合作协议示范文本", "市教育行政部门", .prepare, "制定", false, false⟩
theorem rule_1893699d781c_10 (e : Evidence) :
    review check_1893699d781c_10 e = .missing ↔ gap check_1893699d781c_10 e :=
  gap_iff check_1893699d781c_10 e
example : tests check_1893699d781c_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第十五条（节选）　城墙标志、名称等非物质文化资源由临海市人民政府统筹规划、合理利用。
组织实施主体
-/
def check_898bf84f1a66_15 : Rule := ⟨"城墙标志、名称等非物质文化资源", "临海市人民政府", .organize, "统筹规划、合理利用", false, false⟩
theorem rule_898bf84f1a66_15 (e : Evidence) :
    review check_898bf84f1a66_15 e = .missing ↔ gap check_898bf84f1a66_15 e :=
  gap_iff check_898bf84f1a66_15 e
example : tests check_898bf84f1a66_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
