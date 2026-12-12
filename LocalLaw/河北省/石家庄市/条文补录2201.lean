import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第三十六条（节选）　具体收费办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_9320edbd03ef_36 : Rule := ⟨"具体收费办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_9320edbd03ef_36 (e : Evidence) :
    review check_9320edbd03ef_36 e = .missing ↔ gap check_9320edbd03ef_36 e :=
  gap_iff check_9320edbd03ef_36 e
example : tests check_9320edbd03ef_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第八条（节选）　公园名录由市园林部门组织编制并向社会公布。
组织实施主体
-/
def check_89b2e074d9b3_8 : Rule := ⟨"公园名录", "市园林部门", .organize, "组织编制并向社会公布", false, false⟩
theorem rule_89b2e074d9b3_8 (e : Evidence) :
    review check_89b2e074d9b3_8 e = .missing ↔ gap check_89b2e074d9b3_8 e :=
  gap_iff check_89b2e074d9b3_8 e
example : tests check_89b2e074d9b3_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第三十二条（节选）　开闭园（灯）时间由园林部门确定，
决定审批主体
-/
def check_89b2e074d9b3_32 : Rule := ⟨"开闭园（灯）时间", "园林部门", .decide, "确定", false, false⟩
theorem rule_89b2e074d9b3_32 (e : Evidence) :
    review check_89b2e074d9b3_32 e = .missing ↔ gap check_89b2e074d9b3_32 e :=
  gap_iff check_89b2e074d9b3_32 e
example : tests check_89b2e074d9b3_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第十六条（节选）　市人民政府提出的法规案，由市人民政府有关部门负责草拟。
办理管理主体
-/
def check_9c707c404940_16 : Rule := ⟨"市人民政府提出的法规案，", "市人民政府有关部门", .administer, "负责草拟", false, false⟩
theorem rule_9c707c404940_16 (e : Evidence) :
    review check_9c707c404940_16 e = .missing ↔ gap check_9c707c404940_16 e :=
  gap_iff check_9c707c404940_16 e
example : tests check_9c707c404940_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第四十条（节选）　法规案在常务委员会会议第一次审议前，由有关的专门委员会提出审议意见，
制定编制主体
-/
def check_9c707c404940_40 : Rule := ⟨"法规案在常务委员会会议第一次审议前，", "有关的专门委员会", .prepare, "提出审议意见", false, false⟩
theorem rule_9c707c404940_40 (e : Evidence) :
    review check_9c707c404940_40 e = .missing ↔ gap check_9c707c404940_40 e :=
  gap_iff check_9c707c404940_40 e
example : tests check_9c707c404940_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第五十六条（节选）　报请批准法规案的书面报告、法规文本及其说明和有关资料的准备工作，由常务委员会法制工作机构负责办理。
办理管理主体
-/
def check_9c707c404940_56 : Rule := ⟨"报请批准法规案的书面报告、法规文本及其说明和有关资料的准备工作，", "常务委员会法制工作机构", .administer, "负责办理", false, false⟩
theorem rule_9c707c404940_56 (e : Evidence) :
    review check_9c707c404940_56 e = .missing ↔ gap check_9c707c404940_56 e :=
  gap_iff check_9c707c404940_56 e
example : tests check_9c707c404940_56 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第九条（节选）　县人民政府所在地镇的总体规划由县人民政府组织编制，
组织实施主体
-/
def check_c9f8eb2faa87_9 : Rule := ⟨"县人民政府所在地镇的总体规划", "县人民政府", .organize, "组织编制", false, false⟩
theorem rule_c9f8eb2faa87_9 (e : Evidence) :
    review check_c9f8eb2faa87_9 e = .missing ↔ gap check_c9f8eb2faa87_9 e :=
  gap_iff check_c9f8eb2faa87_9 e
example : tests check_c9f8eb2faa87_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第十六条（节选）　城市供水设施维护责任以结算水表为界，结算水表用水端以前的，由供水单位负责管理和维护；
办理管理主体
-/
def check_6b8c23510926_16 : Rule := ⟨"城市供水设施维护责任以结算水表为界，结算水表用水端以前的，", "供水单位", .administer, "负责管理和维护", false, false⟩
theorem rule_6b8c23510926_16 (e : Evidence) :
    review check_6b8c23510926_16 e = .missing ↔ gap check_6b8c23510926_16 e :=
  gap_iff check_6b8c23510926_16 e
example : tests check_6b8c23510926_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第十条（节选）　本市行政区域绿地系统规划由市人民政府园林部门依据国土空间规划组织编制，
制定编制主体
-/
def check_0e413a032353_10 : Rule := ⟨"本市行政区域绿地系统规划", "市人民政府园林部门依据国土空间规划组织", .prepare, "编制", false, false⟩
theorem rule_0e413a032353_10 (e : Evidence) :
    review check_0e413a032353_10 e = .missing ↔ gap check_0e413a032353_10 e :=
  gap_iff check_0e413a032353_10 e
example : tests check_0e413a032353_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第四十七条（节选）　移植补植树木、恢复绿地由建设单位负责实施，
办理管理主体
-/
def check_0e413a032353_47 : Rule := ⟨"移植补植树木、恢复绿地", "建设单位", .administer, "负责实施", false, false⟩
theorem rule_0e413a032353_47 (e : Evidence) :
    review check_0e413a032353_47 e = .missing ↔ gap check_0e413a032353_47 e :=
  gap_iff check_0e413a032353_47 e
example : tests check_0e413a032353_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第十一条（节选）　未实行物业服务企业管理，有产权单位的，由产权单位负责；
办理管理主体
-/
def check_8483990dde02_11 : Rule := ⟨"未实行物业服务企业管理，有产权单位的，", "产权单位", .administer, "负责", false, false⟩
theorem rule_8483990dde02_11 (e : Evidence) :
    review check_8483990dde02_11 e = .missing ↔ gap check_8483990dde02_11 e :=
  gap_iff check_8483990dde02_11 e
example : tests check_8483990dde02_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第二十九条（节选）　具体办法由市、县(市、区)人民政府制定。
制定编制主体
-/
def check_8483990dde02_29 : Rule := ⟨"具体办法", "市、县(市、区)人民政府", .prepare, "制定", false, false⟩
theorem rule_8483990dde02_29 (e : Evidence) :
    review check_8483990dde02_29 e = .missing ↔ gap check_8483990dde02_29 e :=
  gap_iff check_8483990dde02_29 e
example : tests check_8483990dde02_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第十七条（节选）　移交后的城市公共排水设施,由养护维修责任单位负责维护管理,并承担相应的法律责任。
办理管理主体
-/
def check_8af34adee6d2_17 : Rule := ⟨"移交后的城市公共排水设施,", "养护维修责任单位", .administer, "负责维护管理,并承担相应的法律责任", false, false⟩
theorem rule_8af34adee6d2_17 (e : Evidence) :
    review check_8af34adee6d2_17 e = .missing ↔ gap check_8af34adee6d2_17 e :=
  gap_iff check_8af34adee6d2_17 e
example : tests check_8af34adee6d2_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第十三条（节选）　市城市管理综合行政执法部门和市内长安区、桥西区、新华区、裕华区、藁城区、鹿泉区、栾城区的城市管理综合行政执法部门在城市管理领域的执法事项由市人民政府确定。
决定审批主体
-/
def check_9a37abb5fb9a_13 : Rule := ⟨"市城市管理综合行政执法部门和市内长安区、桥西区、新华区、裕华区、藁城区、鹿泉区、栾城区的城市管理综合行政执法部门在城市管理领域的执法事项", "市人民政府", .decide, "确定", false, false⟩
theorem rule_9a37abb5fb9a_13 (e : Evidence) :
    review check_9a37abb5fb9a_13 e = .missing ↔ gap check_9a37abb5fb9a_13 e :=
  gap_iff check_9a37abb5fb9a_13 e
example : tests check_9a37abb5fb9a_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第十四条（节选）　城市管理综合行政执法部门与其他行政主管部门对执法职责发生争议的，由本级人民政府协调处理。
组织实施主体
-/
def check_9a37abb5fb9a_14 : Rule := ⟨"城市管理综合行政执法部门与其他行政主管部门对执法职责发生争议的，", "本级人民政府", .organize, "协调处理", false, false⟩
theorem rule_9a37abb5fb9a_14 (e : Evidence) :
    review check_9a37abb5fb9a_14 e = .missing ↔ gap check_9a37abb5fb9a_14 e :=
  gap_iff check_9a37abb5fb9a_14 e
example : tests check_9a37abb5fb9a_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第十八条（节选）　在准保护区内已经建成的工业企业强制性清洁生产不合格的，由县级以上人民政府发展改革主管部门责令限期改正；
责令改正主体
-/
def check_4af2a121340d_18 : Rule := ⟨"在准保护区内已经建成的工业企业强制性清洁生产不合格的，", "县级以上人民政府发展改革主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_4af2a121340d_18 (e : Evidence) :
    review check_4af2a121340d_18 e = .missing ↔ gap check_4af2a121340d_18 e :=
  gap_iff check_4af2a121340d_18 e
example : tests check_4af2a121340d_18 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第二十二条（节选）　实行火葬区域内医疗单位所属的太平间由当地殡葬管理机构管理。
办理管理主体
-/
def check_dca72305f2b7_22 : Rule := ⟨"实行火葬区域内医疗单位所属的太平间", "当地殡葬管理机构", .administer, "管理", false, false⟩
theorem rule_dca72305f2b7_22 (e : Evidence) :
    review check_dca72305f2b7_22 e = .missing ↔ gap check_dca72305f2b7_22 e :=
  gap_iff check_dca72305f2b7_22 e
example : tests check_dca72305f2b7_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第六条（节选）　太平河、环城水系、民心河、总退水渠、石家庄市城区南北防洪堤由相应主管部门实施管理。
组织实施主体
-/
def check_9f9076951686_6 : Rule := ⟨"太平河、环城水系、民心河、总退水渠、石家庄市城区南北防洪堤", "相应主管部门", .organize, "实施管理", false, false⟩
theorem rule_9f9076951686_6 (e : Evidence) :
    review check_9f9076951686_6 e = .missing ↔ gap check_9f9076951686_6 e :=
  gap_iff check_9f9076951686_6 e
example : tests check_9f9076951686_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第二条（节选）　本市生活垃圾分类管理工作实施方案由市人民政府确定，
决定审批主体
-/
def check_675c1008128c_2 : Rule := ⟨"本市生活垃圾分类管理工作实施方案", "市人民政府", .decide, "确定", false, false⟩
theorem rule_675c1008128c_2 (e : Evidence) :
    review check_675c1008128c_2 e = .missing ↔ gap check_675c1008128c_2 e :=
  gap_iff check_675c1008128c_2 e
example : tests check_675c1008128c_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
