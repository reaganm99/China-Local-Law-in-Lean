import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第三十八条（节选）　破坏地质公园的行为情节严重构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_c8471662bcb3_38 : Rule :=
  ⟨"破坏地质公园的行为情节严重构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c8471662bcb3_38 (e : Evidence) :
    inspectCase check_c8471662bcb3_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8471662bcb3_38.situation = .yes ∧ e.responseScope check_c8471662bcb3_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8471662bcb3_38.branch e = .yes ∧
    e.record check_c8471662bcb3_38.branch check_c8471662bcb3_38.response = .yes :=
  documented_iff check_c8471662bcb3_38 e
example : tests check_c8471662bcb3_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第四十七条（节选）　处置未按期有效解决事项涉及市场主体的违法行为，相关部门依法处罚后，应当支持市场主体正常生产经营。
处罚条件及认定核对
-/
def check_d525f3e32ae3_47 : Rule :=
  ⟨"处置未按期有效解决事项涉及市场主体的违法行为", "相关部门依法处罚后，应当支持市场主体正常生产经营", .impose⟩
theorem rule_d525f3e32ae3_47 (e : Evidence) :
    inspectCase check_d525f3e32ae3_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d525f3e32ae3_47.situation = .yes ∧ e.responseScope check_d525f3e32ae3_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d525f3e32ae3_47.branch e = .yes ∧
    e.record check_d525f3e32ae3_47.branch check_d525f3e32ae3_47.response = .yes :=
  documented_iff check_d525f3e32ae3_47 e
example : tests check_d525f3e32ae3_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第九十一条（节选）　法律、行政法规以及国务院对优化营商环境、深化“放管服”改革有责任追究规定的，依照其规定；没有规定的，按照本条例规定追究责任。
处理依据转引核对
-/
def check_d525f3e32ae3_91 : Rule :=
  ⟨"法律、行政法规以及国务院对优化营商环境、深化“放管服”改革有责任追究规定的", "依照其规定", .refer⟩
theorem rule_d525f3e32ae3_91 (e : Evidence) :
    inspectCase check_d525f3e32ae3_91 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d525f3e32ae3_91.situation = .yes ∧ e.responseScope check_d525f3e32ae3_91.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d525f3e32ae3_91.branch e = .yes ∧
    e.record check_d525f3e32ae3_91.branch check_d525f3e32ae3_91.response = .yes :=
  documented_iff check_d525f3e32ae3_91 e
example : tests check_d525f3e32ae3_91 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第九十二条（节选）　营商环境主管部门发现各级人民政府和有关部门及其工作人员违法取得财物，应当责令退赔、退还或者上缴国库。
责令事项及前提核对
-/
def check_d525f3e32ae3_92 : Rule :=
  ⟨"营商环境主管部门发现各级人民政府和有关部门及其工作人员违法取得财物", "应当责令退赔、退还或者上缴国库", .rectify⟩
theorem rule_d525f3e32ae3_92 (e : Evidence) :
    inspectCase check_d525f3e32ae3_92 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d525f3e32ae3_92.situation = .yes ∧ e.responseScope check_d525f3e32ae3_92.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d525f3e32ae3_92.branch e = .yes ∧
    e.record check_d525f3e32ae3_92.branch check_d525f3e32ae3_92.response = .yes :=
  documented_iff check_d525f3e32ae3_92 e
example : tests check_d525f3e32ae3_92 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第九十七条（节选）　适用告知承诺制方式办理政务服务事项，办理该政务服务事项的部门核查发现未履行承诺或者虚假承诺的，应当依法予以指导并责令限期整改；拒不履行承诺、逾期未整改或者整改后仍不符合法定条件的，依法撤销有关决定或者依法予以行政处罚，并纳入信用记录。
责令事项及前提核对
-/
def check_d525f3e32ae3_97 : Rule :=
  ⟨"适用告知承诺制方式办理政务服务事项，办理该政务服务事项的部门核查发现未履行承诺或者虚假承诺的", "应当依法予以指导并责令限期整改", .rectify⟩
theorem rule_d525f3e32ae3_97 (e : Evidence) :
    inspectCase check_d525f3e32ae3_97 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d525f3e32ae3_97.situation = .yes ∧ e.responseScope check_d525f3e32ae3_97.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d525f3e32ae3_97.branch e = .yes ∧
    e.record check_d525f3e32ae3_97.branch check_d525f3e32ae3_97.response = .yes :=
  documented_iff check_d525f3e32ae3_97 e
example : tests check_d525f3e32ae3_97 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第二十三条（节选）　（二）违反本条例，未取得体育行业特有工种职业资格证书，擅自从事有关体育经营活动的，责令其停止经营活动，并处500元至2000元罚款。
责令事项及前提核对
-/
def check_cb96892ab8e8_23 : Rule :=
  ⟨"（二）违反本条例，未取得体育行业特有工种职业资格证书，擅自从事有关体育经营活动的", "责令其停止经营活动，并处500元至2000元罚款", .rectify⟩
theorem rule_cb96892ab8e8_23 (e : Evidence) :
    inspectCase check_cb96892ab8e8_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb96892ab8e8_23.situation = .yes ∧ e.responseScope check_cb96892ab8e8_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb96892ab8e8_23.branch e = .yes ∧
    e.record check_cb96892ab8e8_23.branch check_cb96892ab8e8_23.response = .yes :=
  documented_iff check_cb96892ab8e8_23 e
example : tests check_cb96892ab8e8_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第四十六条（节选）　违反本条例规定，县级以上人民政府科学技术行政部门和其他有关部门及其工作人员在科技成果转化中滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法依规追究责任。
追责前提及认定核对
-/
def check_e2406d99cb28_46 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府科学技术行政部门和其他有关部门及其工作人员在科技成果转化中滥用职权、玩忽职守、徇私舞弊的", "由有权机关对直接负责的主管人员和其他直接责任人员依法依规追究责任", .liability⟩
theorem rule_e2406d99cb28_46 (e : Evidence) :
    inspectCase check_e2406d99cb28_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2406d99cb28_46.situation = .yes ∧ e.responseScope check_e2406d99cb28_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2406d99cb28_46.branch e = .yes ∧
    e.record check_e2406d99cb28_46.branch check_e2406d99cb28_46.response = .yes :=
  documented_iff check_e2406d99cb28_46 e
example : tests check_e2406d99cb28_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第三十三条（节选）　旅馆业的工作人员对住宿的旅客不按规定登记的，处以二百元以上五百元以下罚款。
处罚条件及认定核对
-/
def check_864f6caba34a_33 : Rule :=
  ⟨"旅馆业的工作人员对住宿的旅客不按规定登记的", "处以二百元以上五百元以下罚款", .impose⟩
theorem rule_864f6caba34a_33 (e : Evidence) :
    inspectCase check_864f6caba34a_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_864f6caba34a_33.situation = .yes ∧ e.responseScope check_864f6caba34a_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_864f6caba34a_33.branch e = .yes ∧
    e.record check_864f6caba34a_33.branch check_864f6caba34a_33.response = .yes :=
  documented_iff check_864f6caba34a_33 e
example : tests check_864f6caba34a_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第四十条（节选）　交通主管部门、公路管理机构的管理人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_847340ced319_40 : Rule :=
  ⟨"交通主管部门、公路管理机构的管理人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_847340ced319_40 (e : Evidence) :
    inspectCase check_847340ced319_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_847340ced319_40.situation = .yes ∧ e.responseScope check_847340ced319_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_847340ced319_40.branch e = .yes ∧
    e.record check_847340ced319_40.branch check_847340ced319_40.response = .yes :=
  documented_iff check_847340ced319_40 e
example : tests check_847340ced319_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第三十条（节选）　违反本条例规定使用农产品气候品质评价标识的，依照《中华人民共和国农产品质量安全法》、《中华人民共和国商标法》、《中华人民共和国商标法实施条例》等相关法律、行政法规规定处罚。
处理依据转引核对
-/
def check_d1fd2b37119a_30 : Rule :=
  ⟨"违反本条例规定使用农产品气候品质评价标识的", "依照《中华人民共和国农产品质量安全法》、《中华人民共和国商标法》、《中华人民共和国商标法实施条例》等相关法律、行政法规规定处罚", .refer⟩
theorem rule_d1fd2b37119a_30 (e : Evidence) :
    inspectCase check_d1fd2b37119a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d1fd2b37119a_30.situation = .yes ∧ e.responseScope check_d1fd2b37119a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d1fd2b37119a_30.branch e = .yes ∧
    e.record check_d1fd2b37119a_30.branch check_d1fd2b37119a_30.response = .yes :=
  documented_iff check_d1fd2b37119a_30 e
example : tests check_d1fd2b37119a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第三十五条（节选）　对弄虚作假套取项目资金从事其他活动，或者有其他违纪行为的，由有关部门对相关责任人给予行政处分。
处分对象及认定核对
-/
def check_fbffbd5cd8bd_35 : Rule :=
  ⟨"对弄虚作假套取项目资金从事其他活动，或者有其他违纪行为的", "由有关部门对相关责任人给予行政处分", .discipline⟩
theorem rule_fbffbd5cd8bd_35 (e : Evidence) :
    inspectCase check_fbffbd5cd8bd_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbffbd5cd8bd_35.situation = .yes ∧ e.responseScope check_fbffbd5cd8bd_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbffbd5cd8bd_35.branch e = .yes ∧
    e.record check_fbffbd5cd8bd_35.branch check_fbffbd5cd8bd_35.response = .yes :=
  documented_iff check_fbffbd5cd8bd_35 e
example : tests check_fbffbd5cd8bd_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第五十三条（节选）　违反本条例规定，进行收益分配的，责令限期改正；逾期拒不改正的，对直接责任人员处以其所获得分配收入的二倍罚款。
责令事项及前提核对
-/
def check_dfdb2f762c2a_53 : Rule :=
  ⟨"违反本条例规定，进行收益分配的", "责令限期改正", .rectify⟩
theorem rule_dfdb2f762c2a_53 (e : Evidence) :
    inspectCase check_dfdb2f762c2a_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dfdb2f762c2a_53.situation = .yes ∧ e.responseScope check_dfdb2f762c2a_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dfdb2f762c2a_53.branch e = .yes ∧
    e.record check_dfdb2f762c2a_53.branch check_dfdb2f762c2a_53.response = .yes :=
  documented_iff check_dfdb2f762c2a_53 e
example : tests check_dfdb2f762c2a_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第五十四条（节选）　违反本条例规定，理事长或者职业经理擅自作出决策，给本集体经济组织造成损失的，责令赔偿；拒不按照审计整改意见进行整改的，对直接责任人员处以一万元罚款。
责令事项及前提核对
-/
def check_dfdb2f762c2a_54 : Rule :=
  ⟨"违反本条例规定，理事长或者职业经理擅自作出决策，给本集体经济组织造成损失的", "责令赔偿", .rectify⟩
theorem rule_dfdb2f762c2a_54 (e : Evidence) :
    inspectCase check_dfdb2f762c2a_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dfdb2f762c2a_54.situation = .yes ∧ e.responseScope check_dfdb2f762c2a_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dfdb2f762c2a_54.branch e = .yes ∧
    e.record check_dfdb2f762c2a_54.branch check_dfdb2f762c2a_54.response = .yes :=
  documented_iff check_dfdb2f762c2a_54 e
example : tests check_dfdb2f762c2a_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第十八条（节选）　违反本条例构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_5381e953ac77_18 : Rule :=
  ⟨"违反本条例构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5381e953ac77_18 (e : Evidence) :
    inspectCase check_5381e953ac77_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5381e953ac77_18.situation = .yes ∧ e.responseScope check_5381e953ac77_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5381e953ac77_18.branch e = .yes ∧
    e.record check_5381e953ac77_18.branch check_5381e953ac77_18.response = .yes :=
  documented_iff check_5381e953ac77_18 e
example : tests check_5381e953ac77_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第三十五条（节选）　用人单位违法使用童工的，由人力资源和社会保障行政部门责令全部退回，并按照每使用一名童工每月五千元的标准处以罚款；逾期仍不将童工送交其父母或者其他监护人的，从责令限期改正之日起，由人力资源和社会保障行政部门按照每使用一名童工每月一万元的标准处以罚款，并由有关部门吊销许可证或者撤销民办非企业单位登记。
处罚条件及认定核对
-/
def check_87247e0a3ac6_35 : Rule :=
  ⟨"用人单位违法使用童工的", "由人力资源和社会保障行政部门责令全部退回，并按照每使用一名童工每月五千元的标准处以罚款", .impose⟩
theorem rule_87247e0a3ac6_35 (e : Evidence) :
    inspectCase check_87247e0a3ac6_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87247e0a3ac6_35.situation = .yes ∧ e.responseScope check_87247e0a3ac6_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87247e0a3ac6_35.branch e = .yes ∧
    e.record check_87247e0a3ac6_35.branch check_87247e0a3ac6_35.response = .yes :=
  documented_iff check_87247e0a3ac6_35 e
example : tests check_87247e0a3ac6_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第三十三条（节选）　违反本条例规定，未经批准擅自设立职业中介机构或者未经批准擅自从事职业介绍活动的，由人力资源和社会保障行政部门予以取缔，并处以１万元至３万元罚款；有违法所得的，没收违法所得。
处罚条件及认定核对
-/
def check_84da2867285b_33 : Rule :=
  ⟨"违反本条例规定，未经批准擅自设立职业中介机构或者未经批准擅自从事职业介绍活动的", "由人力资源和社会保障行政部门予以取缔，并处以１万元至３万元罚款", .impose⟩
theorem rule_84da2867285b_33 (e : Evidence) :
    inspectCase check_84da2867285b_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84da2867285b_33.situation = .yes ∧ e.responseScope check_84da2867285b_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84da2867285b_33.branch e = .yes ∧
    e.record check_84da2867285b_33.branch check_84da2867285b_33.response = .yes :=
  documented_iff check_84da2867285b_33 e
example : tests check_84da2867285b_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第三十七条（节选）　违反本条例第二十三条规定，由价格主管部门依法予以处罚。
处罚条件及认定核对
-/
def check_84da2867285b_37 : Rule :=
  ⟨"违反本条例第二十三条规定", "由价格主管部门依法予以处罚", .impose⟩
theorem rule_84da2867285b_37 (e : Evidence) :
    inspectCase check_84da2867285b_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84da2867285b_37.situation = .yes ∧ e.responseScope check_84da2867285b_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84da2867285b_37.branch e = .yes ∧
    e.record check_84da2867285b_37.branch check_84da2867285b_37.response = .yes :=
  documented_iff check_84da2867285b_37 e
example : tests check_84da2867285b_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第三十五条（节选）　违反本条例规定的行为，其他法律、法规另有规定的，由有关部门依照其规定处罚。
处罚条件及认定核对
-/
def check_edfff2d48ad5_35 : Rule :=
  ⟨"违反本条例规定的行为，其他法律、法规另有规定的", "由有关部门依照其规定处罚", .impose⟩
theorem rule_edfff2d48ad5_35 (e : Evidence) :
    inspectCase check_edfff2d48ad5_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edfff2d48ad5_35.situation = .yes ∧ e.responseScope check_edfff2d48ad5_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edfff2d48ad5_35.branch e = .yes ∧
    e.record check_edfff2d48ad5_35.branch check_edfff2d48ad5_35.response = .yes :=
  documented_iff check_edfff2d48ad5_35 e
example : tests check_edfff2d48ad5_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第三十九条（节选）　工商行政管理部门或者其他有关部门违法行使职权，给当事人造成损害的，依法承担行政赔偿责任。
赔偿和致损归属核对
-/
def check_edfff2d48ad5_39 : Rule :=
  ⟨"工商行政管理部门或者其他有关部门违法行使职权，给当事人造成损害的", "依法承担行政赔偿责任", .compensate⟩
theorem rule_edfff2d48ad5_39 (e : Evidence) :
    inspectCase check_edfff2d48ad5_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edfff2d48ad5_39.situation = .yes ∧ e.responseScope check_edfff2d48ad5_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edfff2d48ad5_39.branch e = .yes ∧
    e.record check_edfff2d48ad5_39.branch check_edfff2d48ad5_39.response = .yes :=
  documented_iff check_edfff2d48ad5_39 e
example : tests check_edfff2d48ad5_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第四十条（节选）　违反本条例规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_edfff2d48ad5_40 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_edfff2d48ad5_40 (e : Evidence) :
    inspectCase check_edfff2d48ad5_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edfff2d48ad5_40.situation = .yes ∧ e.responseScope check_edfff2d48ad5_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edfff2d48ad5_40.branch e = .yes ∧
    e.record check_edfff2d48ad5_40.branch check_edfff2d48ad5_40.response = .yes :=
  documented_iff check_edfff2d48ad5_40 e
example : tests check_edfff2d48ad5_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第十九条（节选）　经营者违反本条例第十六条规定，对工商行政管理部门要求修改的格式条款在规定期限内拒不修改，经工商行政管理部门向社会公告后仍继续使用，损害消费者合法权益的，由工商行政管理部门按照《中华人民共和国消费者权益保护法》的有关规定给予处罚。
处罚条件及认定核对
-/
def check_89e90b813dbc_19 : Rule :=
  ⟨"经营者违反本条例第十六条规定，对工商行政管理部门要求修改的格式条款在规定期限内拒不修改，经工商行政管理部门向社会公告后仍继续使用，损害消费者合法权益的", "由工商行政管理部门按照《中华人民共和国消费者权益保护法》的有关规定给予处罚", .impose⟩
theorem rule_89e90b813dbc_19 (e : Evidence) :
    inspectCase check_89e90b813dbc_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89e90b813dbc_19.situation = .yes ∧ e.responseScope check_89e90b813dbc_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89e90b813dbc_19.branch e = .yes ∧
    e.record check_89e90b813dbc_19.branch check_89e90b813dbc_19.response = .yes :=
  documented_iff check_89e90b813dbc_19 e
example : tests check_89e90b813dbc_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第五十四条（节选）　有义务协助代表执行代表职务而拒绝履行义务的，有关单位应当予以批评教育，直至给予处分。
处分对象及认定核对
-/
def check_84ad85b43a94_54 : Rule :=
  ⟨"有义务协助代表执行代表职务而拒绝履行义务的", "有关单位应当予以批评教育，直至给予处分", .discipline⟩
theorem rule_84ad85b43a94_54 (e : Evidence) :
    inspectCase check_84ad85b43a94_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84ad85b43a94_54.situation = .yes ∧ e.responseScope check_84ad85b43a94_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84ad85b43a94_54.branch e = .yes ∧
    e.record check_84ad85b43a94_54.branch check_84ad85b43a94_54.response = .yes :=
  documented_iff check_84ad85b43a94_54 e
example : tests check_84ad85b43a94_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第二十五条（节选）　违反本条例规定，开发项目验收不合格，擅自交付使用的，由有关部门依法予以处罚。
处罚条件及认定核对
-/
def check_cd1a5c8936f2_25 : Rule :=
  ⟨"违反本条例规定，开发项目验收不合格，擅自交付使用的", "由有关部门依法予以处罚", .impose⟩
theorem rule_cd1a5c8936f2_25 (e : Evidence) :
    inspectCase check_cd1a5c8936f2_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd1a5c8936f2_25.situation = .yes ∧ e.responseScope check_cd1a5c8936f2_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd1a5c8936f2_25.branch e = .yes ∧
    e.record check_cd1a5c8936f2_25.branch check_cd1a5c8936f2_25.response = .yes :=
  documented_iff check_cd1a5c8936f2_25 e
example : tests check_cd1a5c8936f2_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第二十三条（节选）　未按照规定及时清除冰溜的，责令限期改正；造成损害的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_b7c3712e1ee0_23 : Rule :=
  ⟨"未按照规定及时清除冰溜的", "责令限期改正", .rectify⟩
theorem rule_b7c3712e1ee0_23 (e : Evidence) :
    inspectCase check_b7c3712e1ee0_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7c3712e1ee0_23.situation = .yes ∧ e.responseScope check_b7c3712e1ee0_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7c3712e1ee0_23.branch e = .yes ∧
    e.record check_b7c3712e1ee0_23.branch check_b7c3712e1ee0_23.response = .yes :=
  documented_iff check_b7c3712e1ee0_23 e
example : tests check_b7c3712e1ee0_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第四十九条（节选）　违反本条例规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_fe251720b6fc_49 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_fe251720b6fc_49 (e : Evidence) :
    inspectCase check_fe251720b6fc_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe251720b6fc_49.situation = .yes ∧ e.responseScope check_fe251720b6fc_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe251720b6fc_49.branch e = .yes ∧
    e.record check_fe251720b6fc_49.branch check_fe251720b6fc_49.response = .yes :=
  documented_iff check_fe251720b6fc_49 e
example : tests check_fe251720b6fc_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第二十五条（节选）　用人单位违反本条例第七条第四项、第十七条规定的，县级以上人民政府人力资源和社会保障部门责令改正，处以五千元罚款。
责令事项及前提核对
-/
def check_5fdd8cd342ff_25 : Rule :=
  ⟨"用人单位违反本条例第七条第四项、第十七条规定的", "县级以上人民政府人力资源和社会保障部门责令改正，处以五千元罚款", .rectify⟩
theorem rule_5fdd8cd342ff_25 (e : Evidence) :
    inspectCase check_5fdd8cd342ff_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5fdd8cd342ff_25.situation = .yes ∧ e.responseScope check_5fdd8cd342ff_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5fdd8cd342ff_25.branch e = .yes ∧
    e.record check_5fdd8cd342ff_25.branch check_5fdd8cd342ff_25.response = .yes :=
  documented_iff check_5fdd8cd342ff_25 e
example : tests check_5fdd8cd342ff_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第四十五条（节选）　违反本办法第二十九条第（二）项至第（七）项规定，侵害妇女生命健康权涉嫌违法犯罪的，由有关机关追究责任人的法律责任。
追责前提及认定核对
-/
def check_2e9ac0e0265f_45 : Rule :=
  ⟨"违反本办法第二十九条第（二）项至第（七）项规定，侵害妇女生命健康权涉嫌违法犯罪的", "由有关机关追究责任人的法律责任", .liability⟩
theorem rule_2e9ac0e0265f_45 (e : Evidence) :
    inspectCase check_2e9ac0e0265f_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e9ac0e0265f_45.situation = .yes ∧ e.responseScope check_2e9ac0e0265f_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e9ac0e0265f_45.branch e = .yes ∧
    e.record check_2e9ac0e0265f_45.branch check_2e9ac0e0265f_45.response = .yes :=
  documented_iff check_2e9ac0e0265f_45 e
example : tests check_2e9ac0e0265f_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第二十六条（节选）　违反《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》和本办法，情节较轻的，由有关主管部门给以批评教育、行政处分；情节严重的，依法追究法律责任。
处分对象及认定核对
-/
def check_4a7fc570db0b_26 : Rule :=
  ⟨"违反《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》和本办法，情节较轻的", "由有关主管部门给以批评教育、行政处分", .discipline⟩
theorem rule_4a7fc570db0b_26 (e : Evidence) :
    inspectCase check_4a7fc570db0b_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a7fc570db0b_26.situation = .yes ∧ e.responseScope check_4a7fc570db0b_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a7fc570db0b_26.branch e = .yes ∧
    e.record check_4a7fc570db0b_26.branch check_4a7fc570db0b_26.response = .yes :=
  documented_iff check_4a7fc570db0b_26 e
example : tests check_4a7fc570db0b_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第三十八条（节选）　违反本条例，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_ba49bb382bdf_38 : Rule :=
  ⟨"违反本条例，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ba49bb382bdf_38 (e : Evidence) :
    inspectCase check_ba49bb382bdf_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ba49bb382bdf_38.situation = .yes ∧ e.responseScope check_ba49bb382bdf_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ba49bb382bdf_38.branch e = .yes ∧
    e.record check_ba49bb382bdf_38.branch check_ba49bb382bdf_38.response = .yes :=
  documented_iff check_ba49bb382bdf_38 e
example : tests check_ba49bb382bdf_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第五十五条（节选）　违反本条例规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_b8b5bce993c6_55 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b8b5bce993c6_55 (e : Evidence) :
    inspectCase check_b8b5bce993c6_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b8b5bce993c6_55.situation = .yes ∧ e.responseScope check_b8b5bce993c6_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b8b5bce993c6_55.branch e = .yes ∧
    e.record check_b8b5bce993c6_55.branch check_b8b5bce993c6_55.response = .yes :=
  documented_iff check_b8b5bce993c6_55 e
example : tests check_b8b5bce993c6_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第五十七条（节选）　违反本条例规定，转让监理业务、串通投标、转包、违法发包、违法分包的，依照《中华人民共和国建筑法》、《中华人民共和国招标投标法》、《中华人民共和国招标投标法实施条例》、《建设工程质量管理条例》等法律、行政法规的规定处罚。
处理依据转引核对
-/
def check_ad3088d52116_57 : Rule :=
  ⟨"违反本条例规定，转让监理业务、串通投标、转包、违法发包、违法分包的", "依照《中华人民共和国建筑法》、《中华人民共和国招标投标法》、《中华人民共和国招标投标法实施条例》、《建设工程质量管理条例》等法律、行政法规的规定处罚", .refer⟩
theorem rule_ad3088d52116_57 (e : Evidence) :
    inspectCase check_ad3088d52116_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad3088d52116_57.situation = .yes ∧ e.responseScope check_ad3088d52116_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad3088d52116_57.branch e = .yes ∧
    e.record check_ad3088d52116_57.branch check_ad3088d52116_57.response = .yes :=
  documented_iff check_ad3088d52116_57 e
example : tests check_ad3088d52116_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第四十二条（节选）　有关行政主管部门和单位违反本条例规定的，由有关行政机关或者监察机关依法追究其主管人员和工作人员的行政责任。
追责前提及认定核对
-/
def check_751d72f078e2_42 : Rule :=
  ⟨"有关行政主管部门和单位违反本条例规定的", "由有关行政机关或者监察机关依法追究其主管人员和工作人员的行政责任", .liability⟩
theorem rule_751d72f078e2_42 (e : Evidence) :
    inspectCase check_751d72f078e2_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_751d72f078e2_42.situation = .yes ∧ e.responseScope check_751d72f078e2_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_751d72f078e2_42.branch e = .yes ∧
    e.record check_751d72f078e2_42.branch check_751d72f078e2_42.response = .yes :=
  documented_iff check_751d72f078e2_42 e
example : tests check_751d72f078e2_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第三十二条（节选）　县级以上人民政府财政、价格主管部门和审计机关以及人民银行及其工作人员，在政府非税收入管理工作中有玩忽职守，滥用职权，徇私舞弊，泄露举报人、投诉人信息和举报、投诉内容等行为的，由有权机关依法追究责任。
追责前提及认定核对
-/
def check_c6a58f4084db_32 : Rule :=
  ⟨"县级以上人民政府财政、价格主管部门和审计机关以及人民银行及其工作人员，在政府非税收入管理工作中有玩忽职守，滥用职权，徇私舞弊，泄露举报人、投诉人信息和举报、投诉内容等行为的", "由有权机关依法追究责任", .liability⟩
theorem rule_c6a58f4084db_32 (e : Evidence) :
    inspectCase check_c6a58f4084db_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6a58f4084db_32.situation = .yes ∧ e.responseScope check_c6a58f4084db_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6a58f4084db_32.branch e = .yes ∧
    e.record check_c6a58f4084db_32.branch check_c6a58f4084db_32.response = .yes :=
  documented_iff check_c6a58f4084db_32 e
example : tests check_c6a58f4084db_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第六十四条（节选）　违反本条例第四十条第一款规定的，由主管部门依据国家彩票管理规定给予处罚。
处罚条件及认定核对
-/
def check_8e306630cda0_64 : Rule :=
  ⟨"违反本条例第四十条第一款规定的", "由主管部门依据国家彩票管理规定给予处罚", .impose⟩
theorem rule_8e306630cda0_64 (e : Evidence) :
    inspectCase check_8e306630cda0_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e306630cda0_64.situation = .yes ∧ e.responseScope check_8e306630cda0_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e306630cda0_64.branch e = .yes ∧
    e.record check_8e306630cda0_64.branch check_8e306630cda0_64.response = .yes :=
  documented_iff check_8e306630cda0_64 e
example : tests check_8e306630cda0_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第三十六条（节选）　机关事务管理人员在机关事务管理活动中滥用职权、玩忽职守、徇私舞弊或者贪污受贿的，依法给予处分。
处分对象及认定核对
-/
def check_cfbe950072cf_36 : Rule :=
  ⟨"机关事务管理人员在机关事务管理活动中滥用职权、玩忽职守、徇私舞弊或者贪污受贿的", "依法给予处分", .discipline⟩
theorem rule_cfbe950072cf_36 (e : Evidence) :
    inspectCase check_cfbe950072cf_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cfbe950072cf_36.situation = .yes ∧ e.responseScope check_cfbe950072cf_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cfbe950072cf_36.branch e = .yes ∧
    e.record check_cfbe950072cf_36.branch check_cfbe950072cf_36.response = .yes :=
  documented_iff check_cfbe950072cf_36 e
example : tests check_cfbe950072cf_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第四十三条（节选）　经营者在保险公司投保的商品或者服务，给消费者造成损失，消费者向经营者提出赔偿要求的，经营者应当先行予以赔偿。
赔偿和致损归属核对
-/
def check_5f56872ff003_43 : Rule :=
  ⟨"经营者在保险公司投保的商品或者服务，给消费者造成损失，消费者向经营者提出赔偿要求的", "经营者应当先行予以赔偿", .compensate⟩
theorem rule_5f56872ff003_43 (e : Evidence) :
    inspectCase check_5f56872ff003_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f56872ff003_43.situation = .yes ∧ e.responseScope check_5f56872ff003_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f56872ff003_43.branch e = .yes ∧
    e.record check_5f56872ff003_43.branch check_5f56872ff003_43.response = .yes :=
  documented_iff check_5f56872ff003_43 e
example : tests check_5f56872ff003_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第二十六条（节选）　违反第十二条第三项规定的，对单位负责人处以二百元至五百元，对单位处以五百元至二千元罚款，并责令其限期完成清理工作。
责令事项及前提核对
-/
def check_7ef417de5629_26 : Rule :=
  ⟨"违反第十二条第三项规定的", "对单位负责人处以二百元至五百元，对单位处以五百元至二千元罚款，并责令其限期完成清理工作", .rectify⟩
theorem rule_7ef417de5629_26 (e : Evidence) :
    inspectCase check_7ef417de5629_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ef417de5629_26.situation = .yes ∧ e.responseScope check_7ef417de5629_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ef417de5629_26.branch e = .yes ∧
    e.record check_7ef417de5629_26.branch check_7ef417de5629_26.response = .yes :=
  documented_iff check_7ef417de5629_26 e
example : tests check_7ef417de5629_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规、规章已有处罚规定的，由有关部门按照职责依法处罚。
处罚条件及认定核对
-/
def check_687c4032369b_25 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规、规章已有处罚规定的", "由有关部门按照职责依法处罚", .impose⟩
theorem rule_687c4032369b_25 (e : Evidence) :
    inspectCase check_687c4032369b_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_687c4032369b_25.situation = .yes ∧ e.responseScope check_687c4032369b_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_687c4032369b_25.branch e = .yes ∧
    e.record check_687c4032369b_25.branch check_687c4032369b_25.response = .yes :=
  documented_iff check_687c4032369b_25 e
example : tests check_687c4032369b_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第四十八条（节选）　违反本条例规定情节严重，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_3ad135230c5a_48 : Rule :=
  ⟨"违反本条例规定情节严重，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_3ad135230c5a_48 (e : Evidence) :
    inspectCase check_3ad135230c5a_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3ad135230c5a_48.situation = .yes ∧ e.responseScope check_3ad135230c5a_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3ad135230c5a_48.branch e = .yes ∧
    e.record check_3ad135230c5a_48.branch check_3ad135230c5a_48.response = .yes :=
  documented_iff check_3ad135230c5a_48 e
example : tests check_3ad135230c5a_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第四十七条（节选）　未取得采矿许可证擅自进行采矿的，责令停止开采，没收采出的矿产品和违法所得，处以违法所得百分之五十以下的罚款。
责令事项及前提核对
-/
def check_0ec45ceee83f_47 : Rule :=
  ⟨"未取得采矿许可证擅自进行采矿的", "责令停止开采，没收采出的矿产品和违法所得，处以违法所得百分之五十以下的罚款", .rectify⟩
theorem rule_0ec45ceee83f_47 (e : Evidence) :
    inspectCase check_0ec45ceee83f_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_47.situation = .yes ∧ e.responseScope check_0ec45ceee83f_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_47.branch e = .yes ∧
    e.record check_0ec45ceee83f_47.branch check_0ec45ceee83f_47.response = .yes :=
  documented_iff check_0ec45ceee83f_47 e
example : tests check_0ec45ceee83f_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第四十八条（节选）　未经批准擅自转让探矿权、采矿权的，责令改正，没收违法所得，处以１万元以上１０万元以下的罚款；情节严重的，吊销勘查许可证、采矿许可证。
责令事项及前提核对
-/
def check_0ec45ceee83f_48 : Rule :=
  ⟨"未经批准擅自转让探矿权、采矿权的", "责令改正，没收违法所得，处以１万元以上１０万元以下的罚款", .rectify⟩
theorem rule_0ec45ceee83f_48 (e : Evidence) :
    inspectCase check_0ec45ceee83f_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_48.situation = .yes ∧ e.responseScope check_0ec45ceee83f_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_48.branch e = .yes ∧
    e.record check_0ec45ceee83f_48.branch check_0ec45ceee83f_48.response = .yes :=
  documented_iff check_0ec45ceee83f_48 e
example : tests check_0ec45ceee83f_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第五十条（节选）　不按规定办理勘查许可证、采矿许可证变更、注销登记手续的，责令限期改正；逾期不改正的，吊销勘查许可证、采矿许可证。
责令事项及前提核对
-/
def check_0ec45ceee83f_50 : Rule :=
  ⟨"不按规定办理勘查许可证、采矿许可证变更、注销登记手续的", "责令限期改正", .rectify⟩
theorem rule_0ec45ceee83f_50 (e : Evidence) :
    inspectCase check_0ec45ceee83f_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_50.situation = .yes ∧ e.responseScope check_0ec45ceee83f_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_50.branch e = .yes ∧
    e.record check_0ec45ceee83f_50.branch check_0ec45ceee83f_50.response = .yes :=
  documented_iff check_0ec45ceee83f_50 e
example : tests check_0ec45ceee83f_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第五十二条（节选）　破坏或者擅自移动矿区范围界桩或者地面标志的，责令限期恢复；情节严重的，处以３000元以上３万元以下的罚款。
责令事项及前提核对
-/
def check_0ec45ceee83f_52 : Rule :=
  ⟨"破坏或者擅自移动矿区范围界桩或者地面标志的", "责令限期恢复", .rectify⟩
theorem rule_0ec45ceee83f_52 (e : Evidence) :
    inspectCase check_0ec45ceee83f_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_52.situation = .yes ∧ e.responseScope check_0ec45ceee83f_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_52.branch e = .yes ∧
    e.record check_0ec45ceee83f_52.branch check_0ec45ceee83f_52.response = .yes :=
  documented_iff check_0ec45ceee83f_52 e
example : tests check_0ec45ceee83f_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第五十七条（节选）　勘查、开采矿产资源造成地质环境破坏或者诱发地质灾害未按规定恢复治理的，责令限期恢复治理，可以并处１万元以上１０万元以下的罚款；情节严重的，吊销勘查许可证、采矿许可证。
责令事项及前提核对
-/
def check_0ec45ceee83f_57 : Rule :=
  ⟨"勘查、开采矿产资源造成地质环境破坏或者诱发地质灾害未按规定恢复治理的", "责令限期恢复治理，可以并处１万元以上１０万元以下的罚款", .rectify⟩
theorem rule_0ec45ceee83f_57 (e : Evidence) :
    inspectCase check_0ec45ceee83f_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_57.situation = .yes ∧ e.responseScope check_0ec45ceee83f_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_57.branch e = .yes ∧
    e.record check_0ec45ceee83f_57.branch check_0ec45ceee83f_57.response = .yes :=
  documented_iff check_0ec45ceee83f_57 e
example : tests check_0ec45ceee83f_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第六十一条（节选）　地质矿产主管部门的工作人员或者其他有关工作人员玩忽职守、滥用职权或者徇私舞弊，违反本条例规定批准勘查、开采矿产资源和颁发勘查许可证、采矿许可证，未按规定时间办理勘查和采矿登记手续，或者对违法勘查、开采矿产资源的行为不依法予以制止、处罚尚不构成犯罪的，由其所在单位或者上级机关给予行政处分，违法颁发的勘查许可证、采矿许可证，上级人民政府地质矿产主管部门有权撤销。
处分对象及认定核对
-/
def check_0ec45ceee83f_61 : Rule :=
  ⟨"地质矿产主管部门的工作人员或者其他有关工作人员玩忽职守、滥用职权或者徇私舞弊，违反本条例规定批准勘查、开采矿产资源和颁发勘查许可证、采矿许可证，未按规定时间办理勘查和采矿登记手续，或者对违法勘查、开采矿产资源的行为不依法予以制止、处罚尚不构成犯罪的", "由其所在单位或者上级机关给予行政处分，违法颁发的勘查许可证、采矿许可证，上级人民政府地质矿产主管部门有权撤销", .discipline⟩
theorem rule_0ec45ceee83f_61 (e : Evidence) :
    inspectCase check_0ec45ceee83f_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_61.situation = .yes ∧ e.responseScope check_0ec45ceee83f_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_61.branch e = .yes ∧
    e.record check_0ec45ceee83f_61.branch check_0ec45ceee83f_61.response = .yes :=
  documented_iff check_0ec45ceee83f_61 e
example : tests check_0ec45ceee83f_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第六十三条（节选）　违反本条例构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_0ec45ceee83f_63 : Rule :=
  ⟨"违反本条例构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0ec45ceee83f_63 (e : Evidence) :
    inspectCase check_0ec45ceee83f_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_63.situation = .yes ∧ e.responseScope check_0ec45ceee83f_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_63.branch e = .yes ∧
    e.record check_0ec45ceee83f_63.branch check_0ec45ceee83f_63.response = .yes :=
  documented_iff check_0ec45ceee83f_63 e
example : tests check_0ec45ceee83f_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第四十四条（节选）　违反本条例规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_b37d833d52df_44 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b37d833d52df_44 (e : Evidence) :
    inspectCase check_b37d833d52df_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b37d833d52df_44.situation = .yes ∧ e.responseScope check_b37d833d52df_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b37d833d52df_44.branch e = .yes ∧
    e.record check_b37d833d52df_44.branch check_b37d833d52df_44.response = .yes :=
  documented_iff check_b37d833d52df_44 e
example : tests check_b37d833d52df_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第六十五条（节选）　违反本条例规定，养老机构及其工作人员未按照国家有关规定开展服务，或者歧视、侮辱、虐待、遗弃老年人以及有其他侵害老年人权益行为的，由有关主管部门依法给予行政处罚。
处罚条件及认定核对
-/
def check_73a0691bbe17_65 : Rule :=
  ⟨"违反本条例规定，养老机构及其工作人员未按照国家有关规定开展服务，或者歧视、侮辱、虐待、遗弃老年人以及有其他侵害老年人权益行为的", "由有关主管部门依法给予行政处罚", .impose⟩
theorem rule_73a0691bbe17_65 (e : Evidence) :
    inspectCase check_73a0691bbe17_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73a0691bbe17_65.situation = .yes ∧ e.responseScope check_73a0691bbe17_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73a0691bbe17_65.branch e = .yes ∧
    e.record check_73a0691bbe17_65.branch check_73a0691bbe17_65.response = .yes :=
  documented_iff check_73a0691bbe17_65 e
example : tests check_73a0691bbe17_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第五十八条（节选）　违反本条例，单位或者个人损毁、非法占用耕地基础设施的，责令停止违法行为，限期恢复原状或者修复，并依法赔偿经济损失；逾期未恢复原状或者未修复的，处以五千元至二万元的罚款。
责令事项及前提核对
-/
def check_cb770fcd9e39_58 : Rule :=
  ⟨"违反本条例，单位或者个人损毁、非法占用耕地基础设施的", "责令停止违法行为，限期恢复原状或者修复，并依法赔偿经济损失", .rectify⟩
theorem rule_cb770fcd9e39_58 (e : Evidence) :
    inspectCase check_cb770fcd9e39_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb770fcd9e39_58.situation = .yes ∧ e.responseScope check_cb770fcd9e39_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb770fcd9e39_58.branch e = .yes ∧
    e.record check_cb770fcd9e39_58.branch check_cb770fcd9e39_58.response = .yes :=
  documented_iff check_cb770fcd9e39_58 e
example : tests check_cb770fcd9e39_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第六十条（节选）　违反本条例，耕地使用者随意丢弃、掩埋或者焚烧地膜，以及使用厚度低于0.01毫米非降解地膜的，责令改正或者限期排除危害；拒不改正或者拒不排除危害，或者无正当理由在规定期限内没有排除危害的，责令对造成的损失依法赔偿，并处以一千元至五千元的罚款，也可以由相关行政主管部门取消其资金补贴等政策支持。
责令事项及前提核对
-/
def check_cb770fcd9e39_60 : Rule :=
  ⟨"违反本条例，耕地使用者随意丢弃、掩埋或者焚烧地膜，以及使用厚度低于0.01毫米非降解地膜的", "责令改正或者限期排除危害", .rectify⟩
theorem rule_cb770fcd9e39_60 (e : Evidence) :
    inspectCase check_cb770fcd9e39_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb770fcd9e39_60.situation = .yes ∧ e.responseScope check_cb770fcd9e39_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb770fcd9e39_60.branch e = .yes ∧
    e.record check_cb770fcd9e39_60.branch check_cb770fcd9e39_60.response = .yes :=
  documented_iff check_cb770fcd9e39_60 e
example : tests check_cb770fcd9e39_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第四十一条（节选）　县级以上人民政府及其水行政主管部门或者其他有关部门未按照本条例规定履行职责的，对直接负责的主管人员和直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_98188cfec13d_41 : Rule :=
  ⟨"县级以上人民政府及其水行政主管部门或者其他有关部门未按照本条例规定履行职责的", "对直接负责的主管人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_98188cfec13d_41 (e : Evidence) :
    inspectCase check_98188cfec13d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98188cfec13d_41.situation = .yes ∧ e.responseScope check_98188cfec13d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98188cfec13d_41.branch e = .yes ∧
    e.record check_98188cfec13d_41.branch check_98188cfec13d_41.response = .yes :=
  documented_iff check_98188cfec13d_41 e
example : tests check_98188cfec13d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第七十条（节选）　国家工作人员在节能管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_bfb2189f743e_70 : Rule :=
  ⟨"国家工作人员在节能管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_bfb2189f743e_70 (e : Evidence) :
    inspectCase check_bfb2189f743e_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bfb2189f743e_70.situation = .yes ∧ e.responseScope check_bfb2189f743e_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bfb2189f743e_70.branch e = .yes ∧
    e.record check_bfb2189f743e_70.branch check_bfb2189f743e_70.response = .yes :=
  documented_iff check_bfb2189f743e_70 e
example : tests check_bfb2189f743e_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第七十条（节选）　行政机关工作人员办理行政许可、实施监督检查，以权谋私，索取或者收受他人财物或者谋取其他利益，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_5c0b07f7e66c_70 : Rule :=
  ⟨"行政机关工作人员办理行政许可、实施监督检查，以权谋私，索取或者收受他人财物或者谋取其他利益，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5c0b07f7e66c_70 (e : Evidence) :
    inspectCase check_5c0b07f7e66c_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c0b07f7e66c_70.situation = .yes ∧ e.responseScope check_5c0b07f7e66c_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c0b07f7e66c_70.branch e = .yes ∧
    e.record check_5c0b07f7e66c_70.branch check_5c0b07f7e66c_70.response = .yes :=
  documented_iff check_5c0b07f7e66c_70 e
example : tests check_5c0b07f7e66c_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第六十四条（节选）　调解员在调解活动中违反本条例有关规定的，由其所在的调解组织给予批评教育、责令改正；情节严重的，由司法行政部门在调解员名册中除名；造成严重后果的，依法追究其相关法律责任。
责令事项及前提核对
-/
def check_018ffe94b876_64 : Rule :=
  ⟨"调解员在调解活动中违反本条例有关规定的", "由其所在的调解组织给予批评教育、责令改正", .rectify⟩
theorem rule_018ffe94b876_64 (e : Evidence) :
    inspectCase check_018ffe94b876_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_018ffe94b876_64.situation = .yes ∧ e.responseScope check_018ffe94b876_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_018ffe94b876_64.branch e = .yes ∧
    e.record check_018ffe94b876_64.branch check_018ffe94b876_64.response = .yes :=
  documented_iff check_018ffe94b876_64 e
example : tests check_018ffe94b876_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百三十九条（节选）　违反规定使用载货车辆载客或者载客车辆载货的，处以五百元罚款。
处罚条件及认定核对
-/
def check_d3f68cd1e21b_139 : Rule :=
  ⟨"违反规定使用载货车辆载客或者载客车辆载货的", "处以五百元罚款", .impose⟩
theorem rule_d3f68cd1e21b_139 (e : Evidence) :
    inspectCase check_d3f68cd1e21b_139 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3f68cd1e21b_139.situation = .yes ∧ e.responseScope check_d3f68cd1e21b_139.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3f68cd1e21b_139.branch e = .yes ∧
    e.record check_d3f68cd1e21b_139.branch check_d3f68cd1e21b_139.response = .yes :=
  documented_iff check_d3f68cd1e21b_139 e
example : tests check_d3f68cd1e21b_139 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第七十五条（节选）　违反本条例规定，旅游经营者使用无合法经营手续的车辆运载游客或者未登记游客身份证件的，由县级以上道路运输管理机构处以一千元罚款。
处罚条件及认定核对
-/
def check_12453068b92d_75 : Rule :=
  ⟨"违反本条例规定，旅游经营者使用无合法经营手续的车辆运载游客或者未登记游客身份证件的", "由县级以上道路运输管理机构处以一千元罚款", .impose⟩
theorem rule_12453068b92d_75 (e : Evidence) :
    inspectCase check_12453068b92d_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_12453068b92d_75.situation = .yes ∧ e.responseScope check_12453068b92d_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_12453068b92d_75.branch e = .yes ∧
    e.record check_12453068b92d_75.branch check_12453068b92d_75.response = .yes :=
  documented_iff check_12453068b92d_75 e
example : tests check_12453068b92d_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第五十二条（节选）　邮政企业及其从业人员在提供邮政普遍服务过程中发生的其他违法行为，按照《中华人民共和国邮政法》和国家有关规定处罚；经营快递业务的企业及其从业人员在提供快递服务过程中发生的其他违法行为，按照《中华人民共和国邮政法》《快递暂行条例》和国家有关规定处罚。
处理依据转引核对
-/
def check_1189bf0ba1b8_52 : Rule :=
  ⟨"邮政企业及其从业人员在提供邮政普遍服务过程中发生的其他违法行为", "按照《中华人民共和国邮政法》和国家有关规定处罚", .refer⟩
theorem rule_1189bf0ba1b8_52 (e : Evidence) :
    inspectCase check_1189bf0ba1b8_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1189bf0ba1b8_52.situation = .yes ∧ e.responseScope check_1189bf0ba1b8_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1189bf0ba1b8_52.branch e = .yes ∧
    e.record check_1189bf0ba1b8_52.branch check_1189bf0ba1b8_52.response = .yes :=
  documented_iff check_1189bf0ba1b8_52 e
example : tests check_1189bf0ba1b8_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第三十条（节选）　逾期未恢复的，由上级行政机关对直接负责的主管人员和其他直接责任人员给予行政处分。
处分对象及认定核对
-/
def check_37a3203e9b91_30 : Rule :=
  ⟨"逾期未恢复的", "由上级行政机关对直接负责的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_37a3203e9b91_30 (e : Evidence) :
    inspectCase check_37a3203e9b91_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_37a3203e9b91_30.situation = .yes ∧ e.responseScope check_37a3203e9b91_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_37a3203e9b91_30.branch e = .yes ∧
    e.record check_37a3203e9b91_30.branch check_37a3203e9b91_30.response = .yes :=
  documented_iff check_37a3203e9b91_30 e
example : tests check_37a3203e9b91_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第五十二条（节选）　违反本条例规定，造成损失的，依法承担民事赔偿责任。
赔偿和致损归属核对
-/
def check_8120980145dc_52 : Rule :=
  ⟨"违反本条例规定，造成损失的", "依法承担民事赔偿责任", .compensate⟩
theorem rule_8120980145dc_52 (e : Evidence) :
    inspectCase check_8120980145dc_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8120980145dc_52.situation = .yes ∧ e.responseScope check_8120980145dc_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8120980145dc_52.branch e = .yes ∧
    e.record check_8120980145dc_52.branch check_8120980145dc_52.response = .yes :=
  documented_iff check_8120980145dc_52 e
example : tests check_8120980145dc_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第四十条（节选）　违反本条例规定，贪污、挪用非物质文化遗产保护资金的，责令退还，并依法追究其相关责任。
责令事项及前提核对
-/
def check_6ca64c738f2d_40 : Rule :=
  ⟨"违反本条例规定，贪污、挪用非物质文化遗产保护资金的", "责令退还，并依法追究其相关责任", .rectify⟩
theorem rule_6ca64c738f2d_40 (e : Evidence) :
    inspectCase check_6ca64c738f2d_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ca64c738f2d_40.situation = .yes ∧ e.responseScope check_6ca64c738f2d_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ca64c738f2d_40.branch e = .yes ∧
    e.record check_6ca64c738f2d_40.branch check_6ca64c738f2d_40.response = .yes :=
  documented_iff check_6ca64c738f2d_40 e
example : tests check_6ca64c738f2d_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第一百二十条（节选）　违反本条例规定，冒用食用农产品质量标志的，由有关主管部门依照《中华人民共和国产品质量法》以及其他法律、法规、规章的规定给予处罚。
处罚条件及认定核对
-/
def check_0060519ef94d_120 : Rule :=
  ⟨"违反本条例规定，冒用食用农产品质量标志的", "由有关主管部门依照《中华人民共和国产品质量法》以及其他法律、法规、规章的规定给予处罚", .impose⟩
theorem rule_0060519ef94d_120 (e : Evidence) :
    inspectCase check_0060519ef94d_120 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0060519ef94d_120.situation = .yes ∧ e.responseScope check_0060519ef94d_120.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0060519ef94d_120.branch e = .yes ∧
    e.record check_0060519ef94d_120.branch check_0060519ef94d_120.response = .yes :=
  documented_iff check_0060519ef94d_120 e
example : tests check_0060519ef94d_120 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第四十六条（节选）　造成损失的，由车辆驾驶人赔偿。
赔偿和致损归属核对
-/
def check_41a05fc83c29_46 : Rule :=
  ⟨"造成损失的", "由车辆驾驶人赔偿", .compensate⟩
theorem rule_41a05fc83c29_46 (e : Evidence) :
    inspectCase check_41a05fc83c29_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_41a05fc83c29_46.situation = .yes ∧ e.responseScope check_41a05fc83c29_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_41a05fc83c29_46.branch e = .yes ∧
    e.record check_41a05fc83c29_46.branch check_41a05fc83c29_46.response = .yes :=
  documented_iff check_41a05fc83c29_46 e
example : tests check_41a05fc83c29_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
