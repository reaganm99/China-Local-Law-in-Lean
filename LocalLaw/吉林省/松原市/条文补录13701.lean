import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第二十七条（节选）　违反本条例规定的交通参与者，按照相关法律法规进行处罚。
处理依据转引核对
-/
def check_76077ec60450_27 : Rule :=
  ⟨"违反本条例规定的交通参与者", "按照相关法律法规进行处罚", .refer⟩
theorem rule_76077ec60450_27 (e : Evidence) :
    inspectCase check_76077ec60450_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76077ec60450_27.situation = .yes ∧ e.responseScope check_76077ec60450_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76077ec60450_27.branch e = .yes ∧
    e.record check_76077ec60450_27.branch check_76077ec60450_27.response = .yes :=
  documented_iff check_76077ec60450_27 e
example : tests check_76077ec60450_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第二十九条（节选）　违反本条例第十五条规定，未经批准擅自占用城市绿地或临时占用期满未办理延期手续继续占用城市绿地的，责令限期退还，恢复原状；情节严重的，处造成损失金额三至五倍的罚款。
责令事项及前提核对
-/
def check_30543a89d603_29 : Rule :=
  ⟨"违反本条例第十五条规定，未经批准擅自占用城市绿地或临时占用期满未办理延期手续继续占用城市绿地的", "责令限期退还，恢复原状", .rectify⟩
theorem rule_30543a89d603_29 (e : Evidence) :
    inspectCase check_30543a89d603_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30543a89d603_29.situation = .yes ∧ e.responseScope check_30543a89d603_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30543a89d603_29.branch e = .yes ∧
    e.record check_30543a89d603_29.branch check_30543a89d603_29.response = .yes :=
  documented_iff check_30543a89d603_29 e
example : tests check_30543a89d603_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第三十二条（节选）　违反本条例第二十一条规定的，对符合条件的责令补办手续，并按砍伐或者移植树木总价格的二倍处以罚款；对不符合条件的，按砍伐或者移植树木总价格的十倍处以罚款。
责令事项及前提核对
-/
def check_30543a89d603_32 : Rule :=
  ⟨"违反本条例第二十一条规定的", "对符合条件的责令补办手续，并按砍伐或者移植树木总价格的二倍处以罚款", .rectify⟩
theorem rule_30543a89d603_32 (e : Evidence) :
    inspectCase check_30543a89d603_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30543a89d603_32.situation = .yes ∧ e.responseScope check_30543a89d603_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30543a89d603_32.branch e = .yes ∧
    e.record check_30543a89d603_32.branch check_30543a89d603_32.response = .yes :=
  documented_iff check_30543a89d603_32 e
example : tests check_30543a89d603_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第三十条（节选）　建设单位、设计单位、施工图审查机构、施工单位、监理单位违反本条例第十四条至第十八条的规定，依据《建设工程质量管理条例》予以处罚。
处理依据转引核对
-/
def check_cf90b48eede3_30 : Rule :=
  ⟨"建设单位、设计单位、施工图审查机构、施工单位、监理单位违反本条例第十四条至第十八条的规定", "依据《建设工程质量管理条例》予以处罚", .refer⟩
theorem rule_cf90b48eede3_30 (e : Evidence) :
    inspectCase check_cf90b48eede3_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf90b48eede3_30.situation = .yes ∧ e.responseScope check_cf90b48eede3_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf90b48eede3_30.branch e = .yes ∧
    e.record check_cf90b48eede3_30.branch check_cf90b48eede3_30.response = .yes :=
  documented_iff check_cf90b48eede3_30 e
example : tests check_cf90b48eede3_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
