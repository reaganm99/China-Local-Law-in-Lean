import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第三十九条（节选）　养犬相关行业协会、动物保护组织等社会团体经市公安机关批准，可以开展犬只的收留、领养工作，
首项明确行为的选择办理
-/
def check_8d9d6755b5dc_39 : Rule :=
  ⟨"养犬相关行业协会、动物保护组织等社会团体经市公安机关批准，", "本分句依上下文确定的适用主体", "", "开展犬只的收留、领养工作", .choice⟩
theorem rule_8d9d6755b5dc_39 (e : Evidence) :
    review check_8d9d6755b5dc_39 e = outcome check_8d9d6755b5dc_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d9d6755b5dc_39.context = .yes ∧ e.party check_8d9d6755b5dc_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d9d6755b5dc_39.action = .yes ∧ qualification check_8d9d6755b5dc_39 e = .yes :=
  review_iff check_8d9d6755b5dc_39 e
example : tests check_8d9d6755b5dc_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第三十五条（节选）　市、县（市、区）人民政府市场监督管理部门应当加强对食用动物产品的食品安全日常监管，
首项明确行为的履行义务
-/
def check_6db6170ec30e_35 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府市场监督管理部门", "", "加强对食用动物产品的食品安全日常监管", .duty⟩
theorem rule_6db6170ec30e_35 (e : Evidence) :
    review check_6db6170ec30e_35 e = outcome check_6db6170ec30e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6db6170ec30e_35.context = .yes ∧ e.party check_6db6170ec30e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6db6170ec30e_35.action = .yes ∧ qualification check_6db6170ec30e_35 e = .yes :=
  review_iff check_6db6170ec30e_35 e
example : tests check_6db6170ec30e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第二十八条（节选）　公安机关等有关部门应当推进平安社区建设，
首项明确行为的履行义务
-/
def check_d8e921adfebe_28 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关等有关部门", "", "推进平安社区建设", .duty⟩
theorem rule_d8e921adfebe_28 (e : Evidence) :
    review check_d8e921adfebe_28 e = outcome check_d8e921adfebe_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8e921adfebe_28.context = .yes ∧ e.party check_d8e921adfebe_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8e921adfebe_28.action = .yes ∧ qualification check_d8e921adfebe_28 e = .yes :=
  review_iff check_d8e921adfebe_28 e
example : tests check_d8e921adfebe_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第二十八条（节选）　地下管线产权单位或者管理单位应当对所属或者管理的地下管线的安全负责，
首项明确行为的履行义务
-/
def check_95e8e9156565_28 : Rule :=
  ⟨"本条适用范围与共同条件", "地下管线产权单位或者管理单位", "", "对所属或者管理的地下管线的安全负责", .duty⟩
theorem rule_95e8e9156565_28 (e : Evidence) :
    review check_95e8e9156565_28 e = outcome check_95e8e9156565_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_95e8e9156565_28.context = .yes ∧ e.party check_95e8e9156565_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95e8e9156565_28.action = .yes ∧ qualification check_95e8e9156565_28 e = .yes :=
  review_iff check_95e8e9156565_28 e
example : tests check_95e8e9156565_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第二十六条（节选）　学校应当依法履行消防安全职责，
首项明确行为的履行义务
-/
def check_be0e44880a10_26 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "依法", "履行消防安全职责", .duty⟩
theorem rule_be0e44880a10_26 (e : Evidence) :
    review check_be0e44880a10_26 e = outcome check_be0e44880a10_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_be0e44880a10_26.context = .yes ∧ e.party check_be0e44880a10_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be0e44880a10_26.action = .yes ∧ qualification check_be0e44880a10_26 e = .yes :=
  review_iff check_be0e44880a10_26 e
example : tests check_be0e44880a10_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第十六条（节选）　管理文物保护单位的专门机构或者文物保护单位的所有人、使用人应当建立健全规章制度，
首项明确行为的履行义务
-/
def check_b305528cc6c1_16 : Rule :=
  ⟨"管理文物保护单位的专门机构或者文物保护单位的所有人、使用人", "本分句依上下文确定的适用主体", "", "建立健全规章制度", .duty⟩
theorem rule_b305528cc6c1_16 (e : Evidence) :
    review check_b305528cc6c1_16 e = outcome check_b305528cc6c1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b305528cc6c1_16.context = .yes ∧ e.party check_b305528cc6c1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b305528cc6c1_16.action = .yes ∧ qualification check_b305528cc6c1_16 e = .yes :=
  review_iff check_b305528cc6c1_16 e
example : tests check_b305528cc6c1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第二十六条（节选）　市生态环境主管部门可以会同市规划和自然资源、住房和城乡建设、城乡管理、交通运输、水务、农业农村、市场监督管理、园林等部门，
首项明确行为的选择办理
-/
def check_6ba9e0822b7a_26 : Rule :=
  ⟨"本条适用范围与共同条件", "市生态环境主管部门", "", "会同市规划和自然资源、住房和城乡建设、城乡管理、交通运输、水务、农业农村、市场监督管理、园林等部门", .choice⟩
theorem rule_6ba9e0822b7a_26 (e : Evidence) :
    review check_6ba9e0822b7a_26 e = outcome check_6ba9e0822b7a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ba9e0822b7a_26.context = .yes ∧ e.party check_6ba9e0822b7a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ba9e0822b7a_26.action = .yes ∧ qualification check_6ba9e0822b7a_26 e = .yes :=
  review_iff check_6ba9e0822b7a_26 e
example : tests check_6ba9e0822b7a_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织有关部门宣传、普及残疾预防知识，
首项明确行为的履行义务
-/
def check_5adcd3d18e69_9 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "组织有关部门宣传、普及残疾预防知识", .duty⟩
theorem rule_5adcd3d18e69_9 (e : Evidence) :
    review check_5adcd3d18e69_9 e = outcome check_5adcd3d18e69_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5adcd3d18e69_9.context = .yes ∧ e.party check_5adcd3d18e69_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5adcd3d18e69_9.action = .yes ∧ qualification check_5adcd3d18e69_9 e = .yes :=
  review_iff check_5adcd3d18e69_9 e
example : tests check_5adcd3d18e69_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第三十一条（节选）　对公众聚集场所电梯、既有住宅加装的电梯和投入使用超过十五年的电梯，电梯使用单位应当根据电梯运行的实际状况或者电梯维护保养单位的建议，
首项明确行为的履行义务
-/
def check_efcbc5125ba5_31 : Rule :=
  ⟨"对公众聚集场所电梯、既有住宅加装的电梯和投入使用超过十五年的电梯", "电梯使用单位", "", "根据电梯运行的实际状况或者电梯维护保养单位的建议", .duty⟩
theorem rule_efcbc5125ba5_31 (e : Evidence) :
    review check_efcbc5125ba5_31 e = outcome check_efcbc5125ba5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_efcbc5125ba5_31.context = .yes ∧ e.party check_efcbc5125ba5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efcbc5125ba5_31.action = .yes ∧ qualification check_efcbc5125ba5_31 e = .yes :=
  review_iff check_efcbc5125ba5_31 e
example : tests check_efcbc5125ba5_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第十六条（节选）　立法规划和年度立法计划在实施过程中需要调整的，有关单位应当提出报告，
首项明确行为的履行义务
-/
def check_ed9f88aacf0d_16 : Rule :=
  ⟨"立法规划和年度立法计划在实施过程中需要调整的", "有关单位", "", "提出报告", .duty⟩
theorem rule_ed9f88aacf0d_16 (e : Evidence) :
    review check_ed9f88aacf0d_16 e = outcome check_ed9f88aacf0d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed9f88aacf0d_16.context = .yes ∧ e.party check_ed9f88aacf0d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed9f88aacf0d_16.action = .yes ∧ qualification check_ed9f88aacf0d_16 e = .yes :=
  review_iff check_ed9f88aacf0d_16 e
example : tests check_ed9f88aacf0d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
