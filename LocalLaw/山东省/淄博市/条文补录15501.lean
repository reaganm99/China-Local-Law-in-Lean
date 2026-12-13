import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第六十二条（节选）　企业无正当理由降低或者拖欠职工代表、职工方协商代表、职工董事和职工监事劳动报酬的，由人力资源和社会保障部门责令补发应得的劳动报酬；
明示条件分句·责令事项及前提核对
-/
def check_450c1c9ee4cc_62 : Rule :=
  ⟨"企业无正当理由降低或者拖欠职工代表、职工方协商代表、职工董事和职工监事劳动报酬的", "由人力资源和社会保障部门责令补发应得的劳动报酬", .rectify⟩
theorem rule_450c1c9ee4cc_62 (e : Evidence) :
    inspectCase check_450c1c9ee4cc_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_450c1c9ee4cc_62.situation = .yes ∧ e.responseScope check_450c1c9ee4cc_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_450c1c9ee4cc_62.branch e = .yes ∧
    e.record check_450c1c9ee4cc_62.branch check_450c1c9ee4cc_62.response = .yes :=
  documented_iff check_450c1c9ee4cc_62 e
example : tests check_450c1c9ee4cc_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第三十条（节选）　违反本条例有关信息安全规定的，由公安机关、国家安全机关、保密部门按照有关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a29dac7b1305_30 : Rule :=
  ⟨"违反本条例有关信息安全规定的", "由公安机关、国家安全机关、保密部门按照有关规定予以处罚", .impose⟩
theorem rule_a29dac7b1305_30 (e : Evidence) :
    inspectCase check_a29dac7b1305_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a29dac7b1305_30.situation = .yes ∧ e.responseScope check_a29dac7b1305_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a29dac7b1305_30.branch e = .yes ∧
    e.record check_a29dac7b1305_30.branch check_a29dac7b1305_30.response = .yes :=
  documented_iff check_a29dac7b1305_30 e
example : tests check_a29dac7b1305_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第三十二条（节选）　因生产和交通事故损坏城市绿化的，事故责任单位或者个人负责赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_367c357a3d58_32 : Rule :=
  ⟨"因生产和交通事故损坏城市绿化的", "事故责任单位或者个人负责赔偿", .compensate⟩
theorem rule_367c357a3d58_32 (e : Evidence) :
    inspectCase check_367c357a3d58_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_367c357a3d58_32.situation = .yes ∧ e.responseScope check_367c357a3d58_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_367c357a3d58_32.branch e = .yes ∧
    e.record check_367c357a3d58_32.branch check_367c357a3d58_32.response = .yes :=
  documented_iff check_367c357a3d58_32 e
example : tests check_367c357a3d58_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第四十七条（节选）　违反本条例规定，规划、设计、施工、监理等注册执业人员未执行民用建筑节能强制性标准的，由住房城乡建设行政主管部门责令停止执业三个月以上一年以下；
明示条件分句·责令事项及前提核对
-/
def check_9dc7230bb69a_47 : Rule :=
  ⟨"违反本条例规定，规划、设计、施工、监理等注册执业人员未执行民用建筑节能强制性标准的", "由住房城乡建设行政主管部门责令停止执业三个月以上一年以下", .rectify⟩
theorem rule_9dc7230bb69a_47 (e : Evidence) :
    inspectCase check_9dc7230bb69a_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9dc7230bb69a_47.situation = .yes ∧ e.responseScope check_9dc7230bb69a_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9dc7230bb69a_47.branch e = .yes ∧
    e.record check_9dc7230bb69a_47.branch check_9dc7230bb69a_47.response = .yes :=
  documented_iff check_9dc7230bb69a_47 e
example : tests check_9dc7230bb69a_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第二十九条（节选）　拒绝、阻碍林业行政执法人员依法执行公务，违反治安管理处罚法的，由公安机关给予治安处罚；
明示条件分句·处罚条件及认定核对
-/
def check_bba5986f57b5_29 : Rule :=
  ⟨"拒绝、阻碍林业行政执法人员依法执行公务，违反治安管理处罚法的", "由公安机关给予治安处罚", .impose⟩
theorem rule_bba5986f57b5_29 (e : Evidence) :
    inspectCase check_bba5986f57b5_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bba5986f57b5_29.situation = .yes ∧ e.responseScope check_bba5986f57b5_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bba5986f57b5_29.branch e = .yes ∧
    e.record check_bba5986f57b5_29.branch check_bba5986f57b5_29.response = .yes :=
  documented_iff check_bba5986f57b5_29 e
example : tests check_bba5986f57b5_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第八十五条（节选）　业主、物业使用人或者物业服务人违反本条例第六十一条规定的，由公安、生态环境、住房城乡建设、卫生健康、市场监督管理、人防、城市管理、消防救援等部门、单位按照各自职责，依据有关法律、法规的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a19fcb1ab656_85 : Rule :=
  ⟨"业主、物业使用人或者物业服务人违反本条例第六十一条规定的", "由公安、生态环境、住房城乡建设、卫生健康、市场监督管理、人防、城市管理、消防救援等部门、单位按照各自职责，依据有关法律、法规的规定予以处罚", .impose⟩
theorem rule_a19fcb1ab656_85 (e : Evidence) :
    inspectCase check_a19fcb1ab656_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a19fcb1ab656_85.situation = .yes ∧ e.responseScope check_a19fcb1ab656_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a19fcb1ab656_85.branch e = .yes ∧
    e.record check_a19fcb1ab656_85.branch check_a19fcb1ab656_85.response = .yes :=
  documented_iff check_a19fcb1ab656_85 e
example : tests check_a19fcb1ab656_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
