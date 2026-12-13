import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第二十四条（节选）　违反本条例规定，在正常教学时间内出租、出借中小学校、幼儿园教学用房的，由教育主管部门给予警告，责令限期改正，并对直接负责的主管人员和其他直接责任人员给予行政处分。
明示条件分句·处罚条件及认定核对
-/
def check_913ff38b5243_24 : Rule :=
  ⟨"违反本条例规定，在正常教学时间内出租、出借中小学校、幼儿园教学用房的", "由教育主管部门给予警告，责令限期改正，并对直接负责的主管人员和其他直接责任人员给予行政处分", .impose⟩
theorem rule_913ff38b5243_24 (e : Evidence) :
    inspectCase check_913ff38b5243_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_913ff38b5243_24.situation = .yes ∧ e.responseScope check_913ff38b5243_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_913ff38b5243_24.branch e = .yes ∧
    e.record check_913ff38b5243_24.branch check_913ff38b5243_24.response = .yes :=
  documented_iff check_913ff38b5243_24 e
example : tests check_913ff38b5243_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第四十七条（节选）　违反本条例规定，经营性停车场经营管理者或者相关责任人未按照规定对不规范停放车辆的驾驶人进行劝阻，造成妨碍其他车辆、行人通行，影响停车场交通安全的，由公安机关交通管理部门责令改正，处一百元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ed070bb04c60_47 : Rule :=
  ⟨"违反本条例规定，经营性停车场经营管理者或者相关责任人未按照规定对不规范停放车辆的驾驶人进行劝阻，造成妨碍其他车辆、行人通行，影响停车场交通安全的", "由公安机关交通管理部门责令改正，处一百元的罚款", .impose⟩
theorem rule_ed070bb04c60_47 (e : Evidence) :
    inspectCase check_ed070bb04c60_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed070bb04c60_47.situation = .yes ∧ e.responseScope check_ed070bb04c60_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed070bb04c60_47.branch e = .yes ∧
    e.record check_ed070bb04c60_47.branch check_ed070bb04c60_47.response = .yes :=
  documented_iff check_ed070bb04c60_47 e
example : tests check_ed070bb04c60_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第二十八条（节选）　旅游主管部门以及有关主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门依法给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_1f28022bcdd8_28 : Rule :=
  ⟨"旅游主管部门以及有关主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级主管部门依法给予行政处分", .discipline⟩
theorem rule_1f28022bcdd8_28 (e : Evidence) :
    inspectCase check_1f28022bcdd8_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1f28022bcdd8_28.situation = .yes ∧ e.responseScope check_1f28022bcdd8_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1f28022bcdd8_28.branch e = .yes ∧
    e.record check_1f28022bcdd8_28.branch check_1f28022bcdd8_28.response = .yes :=
  documented_iff check_1f28022bcdd8_28 e
example : tests check_1f28022bcdd8_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第七十二条（节选）　物业服务企业及其从业人员违反本条例规定的，除给予行政处罚外，由市物业主管部门作为不良信用记录记入企业和物业从业人员信用档案，并予以通报。
明示条件分句·处罚条件及认定核对
-/
def check_c722dd296872_72 : Rule :=
  ⟨"物业服务企业及其从业人员违反本条例规定的", "除给予行政处罚外，由市物业主管部门作为不良信用记录记入企业和物业从业人员信用档案，并予以通报", .impose⟩
theorem rule_c722dd296872_72 (e : Evidence) :
    inspectCase check_c722dd296872_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c722dd296872_72.situation = .yes ∧ e.responseScope check_c722dd296872_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c722dd296872_72.branch e = .yes ∧
    e.record check_c722dd296872_72.branch check_c722dd296872_72.response = .yes :=
  documented_iff check_c722dd296872_72 e
example : tests check_c722dd296872_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第三十三条（节选）　违反本条例规定，在遗产区（保护范围）内涂污、刻划、张贴、踩踏、攀爬或者以其他方式故意损坏文物保护设施的，由文物行政部门处警告或者五百元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_0214f6837fd9_33 : Rule :=
  ⟨"违反本条例规定，在遗产区（保护范围）内涂污、刻划、张贴、踩踏、攀爬或者以其他方式故意损坏文物保护设施的", "由文物行政部门处警告或者五百元以下的罚款", .impose⟩
theorem rule_0214f6837fd9_33 (e : Evidence) :
    inspectCase check_0214f6837fd9_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0214f6837fd9_33.situation = .yes ∧ e.responseScope check_0214f6837fd9_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0214f6837fd9_33.branch e = .yes ∧
    e.record check_0214f6837fd9_33.branch check_0214f6837fd9_33.response = .yes :=
  documented_iff check_0214f6837fd9_33 e
example : tests check_0214f6837fd9_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第三十六条（节选）　违反本条例规定，干扰、阻碍餐厨垃圾主管部门及其执法人员正常履行监管职责的，由公安机关按照《中华人民共和国治安管理处罚法》的规定予以处理。
明示条件分句·处罚条件及认定核对
-/
def check_9ae426393193_36 : Rule :=
  ⟨"违反本条例规定，干扰、阻碍餐厨垃圾主管部门及其执法人员正常履行监管职责的", "由公安机关按照《中华人民共和国治安管理处罚法》的规定予以处理", .impose⟩
theorem rule_9ae426393193_36 (e : Evidence) :
    inspectCase check_9ae426393193_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ae426393193_36.situation = .yes ∧ e.responseScope check_9ae426393193_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ae426393193_36.branch e = .yes ∧
    e.record check_9ae426393193_36.branch check_9ae426393193_36.response = .yes :=
  documented_iff check_9ae426393193_36 e
example : tests check_9ae426393193_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
