import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_4ca40e61779d_39 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_4ca40e61779d_39 (e : Evidence) :
    inspectCase check_4ca40e61779d_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ca40e61779d_39.situation = .yes ∧ e.responseScope check_4ca40e61779d_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ca40e61779d_39.branch e = .yes ∧
    e.record check_4ca40e61779d_39.branch check_4ca40e61779d_39.response = .yes :=
  documented_iff check_4ca40e61779d_39 e
example : tests check_4ca40e61779d_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第十八条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_7fb85d647a08_18 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_7fb85d647a08_18 (e : Evidence) :
    inspectCase check_7fb85d647a08_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7fb85d647a08_18.situation = .yes ∧ e.responseScope check_7fb85d647a08_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7fb85d647a08_18.branch e = .yes ∧
    e.record check_7fb85d647a08_18.branch check_7fb85d647a08_18.response = .yes :=
  documented_iff check_7fb85d647a08_18 e
example : tests check_7fb85d647a08_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第十九条（节选）　违反本条例规定，有关行政管理部门对不符合抗震设防要求的建设工程给予批准、核准的，由上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_7fb85d647a08_19 : Rule :=
  ⟨"违反本条例规定，有关行政管理部门对不符合抗震设防要求的建设工程给予批准、核准的", "由上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_7fb85d647a08_19 (e : Evidence) :
    inspectCase check_7fb85d647a08_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7fb85d647a08_19.situation = .yes ∧ e.responseScope check_7fb85d647a08_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7fb85d647a08_19.branch e = .yes ∧
    e.record check_7fb85d647a08_19.branch check_7fb85d647a08_19.response = .yes :=
  documented_iff check_7fb85d647a08_19 e
example : tests check_7fb85d647a08_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第五十四条（节选）　违反本办法规定，法律、行政法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_824ff4829c3a_54 : Rule :=
  ⟨"违反本办法规定，法律、行政法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_824ff4829c3a_54 (e : Evidence) :
    inspectCase check_824ff4829c3a_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_824ff4829c3a_54.situation = .yes ∧ e.responseScope check_824ff4829c3a_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_824ff4829c3a_54.branch e = .yes ∧
    e.record check_824ff4829c3a_54.branch check_824ff4829c3a_54.response = .yes :=
  documented_iff check_824ff4829c3a_54 e
example : tests check_824ff4829c3a_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第五十七条（节选）　教师违反本办法第三十九条规定的，由所在学校责令改正；有违法所得的，由县级以上人民政府教育行政部门没收违法所得，并给予处分；情节严重的，予以解聘。
责令事项及前提核对
-/
def check_824ff4829c3a_57 : Rule :=
  ⟨"教师违反本办法第三十九条规定的", "由所在学校责令改正", .rectify⟩
theorem rule_824ff4829c3a_57 (e : Evidence) :
    inspectCase check_824ff4829c3a_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_824ff4829c3a_57.situation = .yes ∧ e.responseScope check_824ff4829c3a_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_824ff4829c3a_57.branch e = .yes ∧
    e.record check_824ff4829c3a_57.branch check_824ff4829c3a_57.response = .yes :=
  documented_iff check_824ff4829c3a_57 e
example : tests check_824ff4829c3a_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第六十一条（节选）　违反本办法规定的行为，草原法和有关法律、行政法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_d4ff5d87c899_61 : Rule :=
  ⟨"违反本办法规定的行为，草原法和有关法律、行政法规有处罚规定的", "从其规定", .refer⟩
theorem rule_d4ff5d87c899_61 (e : Evidence) :
    inspectCase check_d4ff5d87c899_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4ff5d87c899_61.situation = .yes ∧ e.responseScope check_d4ff5d87c899_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4ff5d87c899_61.branch e = .yes ∧
    e.record check_d4ff5d87c899_61.branch check_d4ff5d87c899_61.response = .yes :=
  documented_iff check_d4ff5d87c899_61 e
example : tests check_d4ff5d87c899_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第六十三条（节选）　违反本办法规定，破坏草原保护、建设设施的，由县级以上人民政府林业草原主管部门或者草原监督管理机构责令其限期恢复或者折价赔偿。
责令事项及前提核对
-/
def check_d4ff5d87c899_63 : Rule :=
  ⟨"违反本办法规定，破坏草原保护、建设设施的", "由县级以上人民政府林业草原主管部门或者草原监督管理机构责令其限期恢复或者折价赔偿", .rectify⟩
theorem rule_d4ff5d87c899_63 (e : Evidence) :
    inspectCase check_d4ff5d87c899_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4ff5d87c899_63.situation = .yes ∧ e.responseScope check_d4ff5d87c899_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4ff5d87c899_63.branch e = .yes ∧
    e.record check_d4ff5d87c899_63.branch check_d4ff5d87c899_63.response = .yes :=
  documented_iff check_d4ff5d87c899_63 e
example : tests check_d4ff5d87c899_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第三十一条（节选）　违反本条例规定，未履行法定职责的，由其上级机关或者有关部门予以通报批评，并责令改正。
责令事项及前提核对
-/
def check_1c0ae4883950_31 : Rule :=
  ⟨"违反本条例规定，未履行法定职责的", "由其上级机关或者有关部门予以通报批评，并责令改正", .rectify⟩
theorem rule_1c0ae4883950_31 (e : Evidence) :
    inspectCase check_1c0ae4883950_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c0ae4883950_31.situation = .yes ∧ e.responseScope check_1c0ae4883950_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c0ae4883950_31.branch e = .yes ∧
    e.record check_1c0ae4883950_31.branch check_1c0ae4883950_31.response = .yes :=
  documented_iff check_1c0ae4883950_31 e
example : tests check_1c0ae4883950_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第六十二条（节选）　违反本条例规定，有关法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_2b44766a6920_62 : Rule :=
  ⟨"违反本条例规定，有关法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_2b44766a6920_62 (e : Evidence) :
    inspectCase check_2b44766a6920_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b44766a6920_62.situation = .yes ∧ e.responseScope check_2b44766a6920_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b44766a6920_62.branch e = .yes ∧
    e.record check_2b44766a6920_62.branch check_2b44766a6920_62.response = .yes :=
  documented_iff check_2b44766a6920_62 e
example : tests check_2b44766a6920_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
