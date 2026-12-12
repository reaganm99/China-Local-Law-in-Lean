import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第二十条（节选）　公安、经济和信息化、交通运输、网信、数据管理等部门应当加强对智能网联车辆创新应用活动的安全监管与风险监测，
加强工作
-/
def check_88b65eb38de8_20 : Rule := ⟨"公安、经济和信息化、交通运输、网信、数据管理等部门", .strengthen, "对智能网联车辆创新应用活动的安全监管与风险监测"⟩
theorem rule_88b65eb38de8_20 (e : Evidence) :
    review check_88b65eb38de8_20 e = .missing ↔ gap check_88b65eb38de8_20 e :=
  gap_iff check_88b65eb38de8_20 e
example : tests check_88b65eb38de8_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第三十四条（节选）　业主委员会应当组织业主共同对物业服务人进行服务质量评价。
组织活动
-/
def check_4b20664d0edc_34 : Rule := ⟨"业主委员会", .organize, "业主共同对物业服务人进行服务质量评价"⟩
theorem rule_4b20664d0edc_34 (e : Evidence) :
    review check_4b20664d0edc_34 e = .missing ↔ gap check_4b20664d0edc_34 e :=
  gap_iff check_4b20664d0edc_34 e
example : tests check_4b20664d0edc_34 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第四十条（节选）　物业服务人应当加强对垃圾分类、车辆充电、健身、通讯、智能快递等便民设施的巡查，
加强工作
-/
def check_4b20664d0edc_40 : Rule := ⟨"物业服务人", .strengthen, "对垃圾分类、车辆充电、健身、通讯、智能快递等便民设施的巡查"⟩
theorem rule_4b20664d0edc_40 (e : Evidence) :
    review check_4b20664d0edc_40 e = .missing ↔ gap check_4b20664d0edc_40 e :=
  gap_iff check_4b20664d0edc_40 e
example : tests check_4b20664d0edc_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第四十三条（节选）　物业服务人应当加强日常巡查，
加强工作
-/
def check_4b20664d0edc_43 : Rule := ⟨"物业服务人", .strengthen, "日常巡查"⟩
theorem rule_4b20664d0edc_43 (e : Evidence) :
    review check_4b20664d0edc_43 e = .missing ↔ gap check_4b20664d0edc_43 e :=
  gap_iff check_4b20664d0edc_43 e
example : tests check_4b20664d0edc_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第五十八条（节选）　市、区县人民政府及其有关部门应当组织开展生态文化资源调查、认定，
组织开展活动
-/
def check_8e345b48dcf6_58 : Rule := ⟨"市、区县人民政府及其有关部门", .organizeConduct, "生态文化资源调查、认定"⟩
theorem rule_8e345b48dcf6_58 (e : Evidence) :
    review check_8e345b48dcf6_58 e = .missing ↔ gap check_8e345b48dcf6_58 e :=
  gap_iff check_8e345b48dcf6_58 e
example : tests check_8e345b48dcf6_58 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第三条（节选）　市、县（区）人民政府应当加强对本行政区域内电梯使用安全工作的领导，
加强工作
-/
def check_f53673ae11d6_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内电梯使用安全工作的领导"⟩
theorem rule_f53673ae11d6_3 (e : Evidence) :
    review check_f53673ae11d6_3 e = .missing ↔ gap check_f53673ae11d6_3 e :=
  gap_iff check_f53673ae11d6_3 e
example : tests check_f53673ae11d6_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第四条（节选）　市、区县人民政府应当加强对绿色金融改革创新工作的领导,将其纳入国民经济和社会发展规划,建立领导协调机制,推进绿色金融体系建设,解决改革创新中的重大问题。
加强工作
-/
def check_27125dec9468_4 : Rule := ⟨"市、区县人民政府", .strengthen, "对绿色金融改革创新工作的领导,将其纳入国民经济和社会发展规划,建立领导协调机制,推进绿色金融体系建设,解决改革创新中的重大问题"⟩
theorem rule_27125dec9468_4 (e : Evidence) :
    review check_27125dec9468_4 e = .missing ↔ gap check_27125dec9468_4 e :=
  gap_iff check_27125dec9468_4 e
example : tests check_27125dec9468_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第三十六条（节选）　市、区县人民政府应当加强对绿色金融人才的引进和培育,完善使用、评价、激励等机制,激发绿色金融改革创新活力。
加强工作
-/
def check_27125dec9468_36 : Rule := ⟨"市、区县人民政府", .strengthen, "对绿色金融人才的引进和培育,完善使用、评价、激励等机制,激发绿色金融改革创新活力"⟩
theorem rule_27125dec9468_36 (e : Evidence) :
    review check_27125dec9468_36 e = .missing ↔ gap check_27125dec9468_36 e :=
  gap_iff check_27125dec9468_36 e
example : tests check_27125dec9468_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第十一条（节选）　市、区县人民政府应当加强政府性投入资源的统筹，
加强工作
-/
def check_bc287a6484ac_11 : Rule := ⟨"市、区县人民政府", .strengthen, "政府性投入资源的统筹"⟩
theorem rule_bc287a6484ac_11 (e : Evidence) :
    review check_bc287a6484ac_11 e = .missing ↔ gap check_bc287a6484ac_11 e :=
  gap_iff check_bc287a6484ac_11 e
example : tests check_bc287a6484ac_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
