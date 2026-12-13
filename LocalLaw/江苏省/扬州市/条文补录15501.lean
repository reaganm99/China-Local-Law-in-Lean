import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第三十七条（节选）　市、县（市、区）人民政府及其有关部门工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_a3dfeb309317_37 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_a3dfeb309317_37 (e : Evidence) :
    inspectCase check_a3dfeb309317_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3dfeb309317_37.situation = .yes ∧ e.responseScope check_a3dfeb309317_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3dfeb309317_37.branch e = .yes ∧
    e.record check_a3dfeb309317_37.branch check_a3dfeb309317_37.response = .yes :=
  documented_iff check_a3dfeb309317_37 e
example : tests check_a3dfeb309317_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第四十六条（节选）　违反本条例第三十九条规定，携带犬类进入犬类禁入的公园，劝阻无效的，由公安机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_8f2a63b7cb35_46 : Rule :=
  ⟨"违反本条例第三十九条规定，携带犬类进入犬类禁入的公园，劝阻无效的", "由公安机关责令改正", .rectify⟩
theorem rule_8f2a63b7cb35_46 (e : Evidence) :
    inspectCase check_8f2a63b7cb35_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f2a63b7cb35_46.situation = .yes ∧ e.responseScope check_8f2a63b7cb35_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f2a63b7cb35_46.branch e = .yes ∧
    e.record check_8f2a63b7cb35_46.branch check_8f2a63b7cb35_46.response = .yes :=
  documented_iff check_8f2a63b7cb35_46 e
example : tests check_8f2a63b7cb35_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第四十六条（节选）　违反本条例第十四条第三款规定，擅自停用或者改变配建停车场用途的，由公安机关交通管理部门按照道路交通安全管理法律、法规的规定依法处理。
明示条件分句·处理依据转引核对
-/
def check_0512061ac914_46 : Rule :=
  ⟨"违反本条例第十四条第三款规定，擅自停用或者改变配建停车场用途的", "由公安机关交通管理部门按照道路交通安全管理法律、法规的规定依法处理", .refer⟩
theorem rule_0512061ac914_46 (e : Evidence) :
    inspectCase check_0512061ac914_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0512061ac914_46.situation = .yes ∧ e.responseScope check_0512061ac914_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0512061ac914_46.branch e = .yes ∧
    e.record check_0512061ac914_46.branch check_0512061ac914_46.response = .yes :=
  documented_iff check_0512061ac914_46 e
example : tests check_0512061ac914_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第四十八条（节选）　违反本条例第二十七条第二款规定，在住宅区消防车通道停放车辆，妨碍消防车通行的，由负有消防监管职能的有关部门、机构按照消防法律、法规的规定依法处理。
明示条件分句·处理依据转引核对
-/
def check_0512061ac914_48 : Rule :=
  ⟨"违反本条例第二十七条第二款规定，在住宅区消防车通道停放车辆，妨碍消防车通行的", "由负有消防监管职能的有关部门、机构按照消防法律、法规的规定依法处理", .refer⟩
theorem rule_0512061ac914_48 (e : Evidence) :
    inspectCase check_0512061ac914_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0512061ac914_48.situation = .yes ∧ e.responseScope check_0512061ac914_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0512061ac914_48.branch e = .yes ∧
    e.record check_0512061ac914_48.branch check_0512061ac914_48.response = .yes :=
  documented_iff check_0512061ac914_48 e
example : tests check_0512061ac914_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第四十九条（节选）　违反本条例第三十三条第一项规定，擅自设置道路停车泊位的，由公安机关交通管理部门责令改正，处五百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_0512061ac914_49 : Rule :=
  ⟨"违反本条例第三十三条第一项规定，擅自设置道路停车泊位的", "由公安机关交通管理部门责令改正，处五百元罚款", .impose⟩
theorem rule_0512061ac914_49 (e : Evidence) :
    inspectCase check_0512061ac914_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0512061ac914_49.situation = .yes ∧ e.responseScope check_0512061ac914_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0512061ac914_49.branch e = .yes ∧
    e.record check_0512061ac914_49.branch check_0512061ac914_49.response = .yes :=
  documented_iff check_0512061ac914_49 e
example : tests check_0512061ac914_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第二十七条（节选）　违反本条例第十八条第四款规定，未建设污染防治配套设施或者自行建设的配套设施不合格，也未委托他人对畜禽养殖废弃物进行综合利用和无害化处理，畜禽养殖场（小区）即投入生产、使用，或者建设的污染防治配套设施未正常运行的，对畜禽养殖场（小区），由生态环境主管部门责令停止生产或者使用，可以处一万以上十万元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_71acaa7a4db3_27 : Rule :=
  ⟨"违反本条例第十八条第四款规定，未建设污染防治配套设施或者自行建设的配套设施不合格，也未委托他人对畜禽养殖废弃物进行综合利用和无害化处理，畜禽养殖场（小区）即投入生产、使用，或者建设的污染防治配套设施未正常运行的", "对畜禽养殖场（小区），由生态环境主管部门责令停止生产或者使用，可以处一万以上十万元以下的罚款", .impose⟩
theorem rule_71acaa7a4db3_27 (e : Evidence) :
    inspectCase check_71acaa7a4db3_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_71acaa7a4db3_27.situation = .yes ∧ e.responseScope check_71acaa7a4db3_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_71acaa7a4db3_27.branch e = .yes ∧
    e.record check_71acaa7a4db3_27.branch check_71acaa7a4db3_27.response = .yes :=
  documented_iff check_71acaa7a4db3_27 e
example : tests check_71acaa7a4db3_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
