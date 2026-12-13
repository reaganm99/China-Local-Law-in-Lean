import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第三十二条（节选）　违反本条例的行为，按照有关法律、法规的规定进行处罚。
处理依据转引核对
-/
def check_e068ee31c40a_32 : Rule :=
  ⟨"违反本条例的行为", "按照有关法律、法规的规定进行处罚", .refer⟩
theorem rule_e068ee31c40a_32 (e : Evidence) :
    inspectCase check_e068ee31c40a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e068ee31c40a_32.situation = .yes ∧ e.responseScope check_e068ee31c40a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e068ee31c40a_32.branch e = .yes ∧
    e.record check_e068ee31c40a_32.branch check_e068ee31c40a_32.response = .yes :=
  documented_iff check_e068ee31c40a_32 e
example : tests check_e068ee31c40a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第二十二条（节选）　违反本条例规定的，由有关主管部门按照《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律法规予以处罚。
处罚条件及认定核对
-/
def check_88fd3e1c00e3_22 : Rule :=
  ⟨"违反本条例规定的", "由有关主管部门按照《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律法规予以处罚", .impose⟩
theorem rule_88fd3e1c00e3_22 (e : Evidence) :
    inspectCase check_88fd3e1c00e3_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_88fd3e1c00e3_22.situation = .yes ∧ e.responseScope check_88fd3e1c00e3_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_88fd3e1c00e3_22.branch e = .yes ∧
    e.record check_88fd3e1c00e3_22.branch check_88fd3e1c00e3_22.response = .yes :=
  documented_iff check_88fd3e1c00e3_22 e
example : tests check_88fd3e1c00e3_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第六十五条（节选）　单位和个人有本条例第五十四条规定情形，被暂扣车辆超过30日不履行行政处罚决定的，由交通运输行政主管部门依据《中华人民共和国行政处罚法》第五十一条规定处理。
处罚条件及认定核对
-/
def check_b5fb1aad4ce3_65 : Rule :=
  ⟨"单位和个人有本条例第五十四条规定情形，被暂扣车辆超过30日不履行行政处罚决定的", "由交通运输行政主管部门依据《中华人民共和国行政处罚法》第五十一条规定处理", .impose⟩
theorem rule_b5fb1aad4ce3_65 (e : Evidence) :
    inspectCase check_b5fb1aad4ce3_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5fb1aad4ce3_65.situation = .yes ∧ e.responseScope check_b5fb1aad4ce3_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5fb1aad4ce3_65.branch e = .yes ∧
    e.record check_b5fb1aad4ce3_65.branch check_b5fb1aad4ce3_65.response = .yes :=
  documented_iff check_b5fb1aad4ce3_65 e
example : tests check_b5fb1aad4ce3_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第四十八条（节选）　违反本条例规定，有关部门的工作人员未依法履行职责，玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者其他有权机关依法追究责任。
追责前提及认定核对
-/
def check_8bb90a4ad258_48 : Rule :=
  ⟨"违反本条例规定，有关部门的工作人员未依法履行职责，玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者其他有权机关依法追究责任", .liability⟩
theorem rule_8bb90a4ad258_48 (e : Evidence) :
    inspectCase check_8bb90a4ad258_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8bb90a4ad258_48.situation = .yes ∧ e.responseScope check_8bb90a4ad258_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8bb90a4ad258_48.branch e = .yes ∧
    e.record check_8bb90a4ad258_48.branch check_8bb90a4ad258_48.response = .yes :=
  documented_iff check_8bb90a4ad258_48 e
example : tests check_8bb90a4ad258_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第五十三条（节选）　交通运输部门及其工作人员在客运出租汽车客运经营管理工作中，未履行法定职责或者玩忽职守、徇私舞弊、滥用职权的，由有权机关依法追究责任。
追责前提及认定核对
-/
def check_cde91cab2cd8_53 : Rule :=
  ⟨"交通运输部门及其工作人员在客运出租汽车客运经营管理工作中，未履行法定职责或者玩忽职守、徇私舞弊、滥用职权的", "由有权机关依法追究责任", .liability⟩
theorem rule_cde91cab2cd8_53 (e : Evidence) :
    inspectCase check_cde91cab2cd8_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cde91cab2cd8_53.situation = .yes ∧ e.responseScope check_cde91cab2cd8_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cde91cab2cd8_53.branch e = .yes ∧
    e.record check_cde91cab2cd8_53.branch check_cde91cab2cd8_53.response = .yes :=
  documented_iff check_cde91cab2cd8_53 e
example : tests check_cde91cab2cd8_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第四十五条（节选）　住房和城乡建设等部门和机构及其工作人员在房地产经纪管理工作中，未履行法定职责或者玩忽职守、徇私舞弊、滥用职权的，由有权机关依法追究责任。
追责前提及认定核对
-/
def check_149080b38a14_45 : Rule :=
  ⟨"住房和城乡建设等部门和机构及其工作人员在房地产经纪管理工作中，未履行法定职责或者玩忽职守、徇私舞弊、滥用职权的", "由有权机关依法追究责任", .liability⟩
theorem rule_149080b38a14_45 (e : Evidence) :
    inspectCase check_149080b38a14_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_149080b38a14_45.situation = .yes ∧ e.responseScope check_149080b38a14_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_149080b38a14_45.branch e = .yes ∧
    e.record check_149080b38a14_45.branch check_149080b38a14_45.response = .yes :=
  documented_iff check_149080b38a14_45 e
example : tests check_149080b38a14_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第三十三条（节选）　违反本条例第十六条规定，非住宅房屋装饰装修变动建筑主体或者承重结构未按照要求备案的，由住房和城乡建设主管部门责令限期备案；逾期不备案的，处一千元罚款。
责令事项及前提核对
-/
def check_5c720787244a_33 : Rule :=
  ⟨"违反本条例第十六条规定，非住宅房屋装饰装修变动建筑主体或者承重结构未按照要求备案的", "由住房和城乡建设主管部门责令限期备案", .rectify⟩
theorem rule_5c720787244a_33 (e : Evidence) :
    inspectCase check_5c720787244a_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c720787244a_33.situation = .yes ∧ e.responseScope check_5c720787244a_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c720787244a_33.branch e = .yes ∧
    e.record check_5c720787244a_33.branch check_5c720787244a_33.response = .yes :=
  documented_iff check_5c720787244a_33 e
example : tests check_5c720787244a_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第三十六条（节选）　违反本条例规定，市、区县（市）人民政府及其有关部门的工作人员在房屋使用安全管理过程中不履行职责，或者滥用职权、玩忽职守、徇私舞弊的，由有权机关依法追究责任。
追责前提及认定核对
-/
def check_5c720787244a_36 : Rule :=
  ⟨"违反本条例规定，市、区县（市）人民政府及其有关部门的工作人员在房屋使用安全管理过程中不履行职责，或者滥用职权、玩忽职守、徇私舞弊的", "由有权机关依法追究责任", .liability⟩
theorem rule_5c720787244a_36 (e : Evidence) :
    inspectCase check_5c720787244a_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c720787244a_36.situation = .yes ∧ e.responseScope check_5c720787244a_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c720787244a_36.branch e = .yes ∧
    e.record check_5c720787244a_36.branch check_5c720787244a_36.response = .yes :=
  documented_iff check_5c720787244a_36 e
example : tests check_5c720787244a_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第三十一条（节选）　违反本条例规定提供虚假技术或者虚假技术信息的，由县级以上科学技术行政部门没收违法所得，可以按照违法所得1倍以上5倍以下处以罚款；给当事人造成损失的，依法承担民事责任。
处罚条件及认定核对
-/
def check_4bb0702fabce_31 : Rule :=
  ⟨"违反本条例规定提供虚假技术或者虚假技术信息的", "由县级以上科学技术行政部门没收违法所得，可以按照违法所得1倍以上5倍以下处以罚款", .impose⟩
theorem rule_4bb0702fabce_31 (e : Evidence) :
    inspectCase check_4bb0702fabce_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4bb0702fabce_31.situation = .yes ∧ e.responseScope check_4bb0702fabce_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4bb0702fabce_31.branch e = .yes ∧
    e.record check_4bb0702fabce_31.branch check_4bb0702fabce_31.response = .yes :=
  documented_iff check_4bb0702fabce_31 e
example : tests check_4bb0702fabce_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda
原文节选
第九条（节选）　交通运输管理部门对违法事实清楚、证据确凿的，处以五千元罚款。
处罚条件及认定核对
-/
def check_f3464ab0702f_9 : Rule :=
  ⟨"交通运输管理部门对违法事实清楚、证据确凿的", "处以五千元罚款", .impose⟩
theorem rule_f3464ab0702f_9 (e : Evidence) :
    inspectCase check_f3464ab0702f_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f3464ab0702f_9.situation = .yes ∧ e.responseScope check_f3464ab0702f_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f3464ab0702f_9.branch e = .yes ∧
    e.record check_f3464ab0702f_9.branch check_f3464ab0702f_9.response = .yes :=
  documented_iff check_f3464ab0702f_9 e
example : tests check_f3464ab0702f_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第三十一条（节选）　（三）在禁止吸烟场所吸烟且不听从经营者或者管理者劝阻的，由有关部门处以二百元罚款，并责令其停止吸烟或者离开禁止吸烟场所。
责令事项及前提核对
-/
def check_0f638236db51_31 : Rule :=
  ⟨"（三）在禁止吸烟场所吸烟且不听从经营者或者管理者劝阻的", "由有关部门处以二百元罚款，并责令其停止吸烟或者离开禁止吸烟场所", .rectify⟩
theorem rule_0f638236db51_31 (e : Evidence) :
    inspectCase check_0f638236db51_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f638236db51_31.situation = .yes ∧ e.responseScope check_0f638236db51_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f638236db51_31.branch e = .yes ∧
    e.record check_0f638236db51_31.branch check_0f638236db51_31.response = .yes :=
  documented_iff check_0f638236db51_31 e
example : tests check_0f638236db51_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第二十八条（节选）　违反档案管理规定造成档案损失的，市或者区、县（市）档案行政管理部门根据档案的价值、数量，责令其赔偿损失。
责令事项及前提核对
-/
def check_0dff670eab84_28 : Rule :=
  ⟨"违反档案管理规定造成档案损失的", "市或者区、县（市）档案行政管理部门根据档案的价值、数量，责令其赔偿损失", .rectify⟩
theorem rule_0dff670eab84_28 (e : Evidence) :
    inspectCase check_0dff670eab84_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0dff670eab84_28.situation = .yes ∧ e.responseScope check_0dff670eab84_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0dff670eab84_28.branch e = .yes ∧
    e.record check_0dff670eab84_28.branch check_0dff670eab84_28.response = .yes :=
  documented_iff check_0dff670eab84_28 e
example : tests check_0dff670eab84_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第三十一条（节选）　有关单位及其工作人员在生活垃圾分类监督管理过程中，未履行职责或者滥用职权、玩忽职守、徇私舞弊的，依法追究责任。
追责前提及认定核对
-/
def check_c24cfc0948b1_31 : Rule :=
  ⟨"有关单位及其工作人员在生活垃圾分类监督管理过程中，未履行职责或者滥用职权、玩忽职守、徇私舞弊的", "依法追究责任", .liability⟩
theorem rule_c24cfc0948b1_31 (e : Evidence) :
    inspectCase check_c24cfc0948b1_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c24cfc0948b1_31.situation = .yes ∧ e.responseScope check_c24cfc0948b1_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c24cfc0948b1_31.branch e = .yes ∧
    e.record check_c24cfc0948b1_31.branch check_c24cfc0948b1_31.response = .yes :=
  documented_iff check_c24cfc0948b1_31 e
example : tests check_c24cfc0948b1_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第四十一条（节选）　市、区县（市）人民政府和有关部门及其工作人员不履行向市场主体依法作出的承诺、依法订立的合同，或者违约拖欠市场主体的货物、工程、服务等款项的，依法依规追究责任。
追责前提及认定核对
-/
def check_94544702489d_41 : Rule :=
  ⟨"市、区县（市）人民政府和有关部门及其工作人员不履行向市场主体依法作出的承诺、依法订立的合同，或者违约拖欠市场主体的货物、工程、服务等款项的", "依法依规追究责任", .liability⟩
theorem rule_94544702489d_41 (e : Evidence) :
    inspectCase check_94544702489d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94544702489d_41.situation = .yes ∧ e.responseScope check_94544702489d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94544702489d_41.branch e = .yes ∧
    e.record check_94544702489d_41.branch check_94544702489d_41.response = .yes :=
  documented_iff check_94544702489d_41 e
example : tests check_94544702489d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第二十五条（节选）　（二）未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，责令停止建设、限期改正；逾期不改正的，可以拆除。
责令事项及前提核对
-/
def check_348b32b5451e_25 : Rule :=
  ⟨"（二）未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "责令停止建设、限期改正", .rectify⟩
theorem rule_348b32b5451e_25 (e : Evidence) :
    inspectCase check_348b32b5451e_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_348b32b5451e_25.situation = .yes ∧ e.responseScope check_348b32b5451e_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_348b32b5451e_25.branch e = .yes ∧
    e.record check_348b32b5451e_25.branch check_348b32b5451e_25.response = .yes :=
  documented_iff check_348b32b5451e_25 e
example : tests check_348b32b5451e_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第二十七条（节选）　防控查处机关和其他有关部门及其工作人员，在防控和查处违法建设过程中，未履行职责或者滥用职权、包庇纵容、徇私舞弊、玩忽职守的，依法追究责任。
追责前提及认定核对
-/
def check_348b32b5451e_27 : Rule :=
  ⟨"防控查处机关和其他有关部门及其工作人员，在防控和查处违法建设过程中，未履行职责或者滥用职权、包庇纵容、徇私舞弊、玩忽职守的", "依法追究责任", .liability⟩
theorem rule_348b32b5451e_27 (e : Evidence) :
    inspectCase check_348b32b5451e_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_348b32b5451e_27.situation = .yes ∧ e.responseScope check_348b32b5451e_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_348b32b5451e_27.branch e = .yes ∧
    e.record check_348b32b5451e_27.branch check_348b32b5451e_27.response = .yes :=
  documented_iff check_348b32b5451e_27 e
example : tests check_348b32b5451e_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第二十三条（节选）　有关单位及其工作人员在雷电灾害防御工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关依法追究责任。
追责前提及认定核对
-/
def check_3f0691cf53a6_23 : Rule :=
  ⟨"有关单位及其工作人员在雷电灾害防御工作中滥用职权、玩忽职守、徇私舞弊的", "由有权机关依法追究责任", .liability⟩
theorem rule_3f0691cf53a6_23 (e : Evidence) :
    inspectCase check_3f0691cf53a6_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f0691cf53a6_23.situation = .yes ∧ e.responseScope check_3f0691cf53a6_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f0691cf53a6_23.branch e = .yes ∧
    e.record check_3f0691cf53a6_23.branch check_3f0691cf53a6_23.response = .yes :=
  documented_iff check_3f0691cf53a6_23 e
example : tests check_3f0691cf53a6_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
