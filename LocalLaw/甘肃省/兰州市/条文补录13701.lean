import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第六十六条（节选）　违反本条例规定的行为，依照法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_e0f019f0edb5_66 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定予以处罚", .refer⟩
theorem rule_e0f019f0edb5_66 (e : Evidence) :
    inspectCase check_e0f019f0edb5_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e0f019f0edb5_66.situation = .yes ∧ e.responseScope check_e0f019f0edb5_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e0f019f0edb5_66.branch e = .yes ∧
    e.record check_e0f019f0edb5_66.branch check_e0f019f0edb5_66.response = .yes :=
  documented_iff check_e0f019f0edb5_66 e
example : tests check_e0f019f0edb5_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第四十一条（节选）　违反本条例规定，存在违反森林防火规定行为的，依照《森林防火条例》追究相应的法律责任。
处理依据转引核对
-/
def check_c7b9dc5af577_41 : Rule :=
  ⟨"违反本条例规定，存在违反森林防火规定行为的", "依照《森林防火条例》追究相应的法律责任", .refer⟩
theorem rule_c7b9dc5af577_41 (e : Evidence) :
    inspectCase check_c7b9dc5af577_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7b9dc5af577_41.situation = .yes ∧ e.responseScope check_c7b9dc5af577_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7b9dc5af577_41.branch e = .yes ∧
    e.record check_c7b9dc5af577_41.branch check_c7b9dc5af577_41.response = .yes :=
  documented_iff check_c7b9dc5af577_41 e
example : tests check_c7b9dc5af577_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第三十八条（节选）　违反本办法第二十八条规定，擅自拆除环境卫生设施的，由市容环境卫生主管部门责令其停止违法行为，限期采取补救措施；逾期不改正的，处该设施建筑造价一至三倍的罚款。
责令事项及前提核对
-/
def check_1fa8fa7fea79_38 : Rule :=
  ⟨"违反本办法第二十八条规定，擅自拆除环境卫生设施的", "由市容环境卫生主管部门责令其停止违法行为，限期采取补救措施", .rectify⟩
theorem rule_1fa8fa7fea79_38 (e : Evidence) :
    inspectCase check_1fa8fa7fea79_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1fa8fa7fea79_38.situation = .yes ∧ e.responseScope check_1fa8fa7fea79_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1fa8fa7fea79_38.branch e = .yes ∧
    e.record check_1fa8fa7fea79_38.branch check_1fa8fa7fea79_38.response = .yes :=
  documented_iff check_1fa8fa7fea79_38 e
example : tests check_1fa8fa7fea79_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第五十五条（节选）　违反本条例规定，客运出租汽车经营者未按照规定投保承运人责任险的，由市、县（区）交通运输主管部门责令限期投保；拒不投保的，吊销道路运输经营许可证。
责令事项及前提核对
-/
def check_b5f79c8eeb78_55 : Rule :=
  ⟨"违反本条例规定，客运出租汽车经营者未按照规定投保承运人责任险的", "由市、县（区）交通运输主管部门责令限期投保", .rectify⟩
theorem rule_b5f79c8eeb78_55 (e : Evidence) :
    inspectCase check_b5f79c8eeb78_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5f79c8eeb78_55.situation = .yes ∧ e.responseScope check_b5f79c8eeb78_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5f79c8eeb78_55.branch e = .yes ∧
    e.record check_b5f79c8eeb78_55.branch check_b5f79c8eeb78_55.response = .yes :=
  documented_iff check_b5f79c8eeb78_55 e
example : tests check_b5f79c8eeb78_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第五十三条（节选）　违反本条例规定的行为，依照法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_24ab4220355f_53 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定予以处罚", .refer⟩
theorem rule_24ab4220355f_53 (e : Evidence) :
    inspectCase check_24ab4220355f_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_24ab4220355f_53.situation = .yes ∧ e.responseScope check_24ab4220355f_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_24ab4220355f_53.branch e = .yes ∧
    e.record check_24ab4220355f_53.branch check_24ab4220355f_53.response = .yes :=
  documented_iff check_24ab4220355f_53 e
example : tests check_24ab4220355f_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第三十一条（节选）　未经批准擅自占用无公害蔬菜基地的，由自然资源管理部门责令恢复土地原状，并按照相关规定处罚。
责令事项及前提核对
-/
def check_903d833d992e_31 : Rule :=
  ⟨"未经批准擅自占用无公害蔬菜基地的", "由自然资源管理部门责令恢复土地原状，并按照相关规定处罚", .rectify⟩
theorem rule_903d833d992e_31 (e : Evidence) :
    inspectCase check_903d833d992e_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_903d833d992e_31.situation = .yes ∧ e.responseScope check_903d833d992e_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_903d833d992e_31.branch e = .yes ∧
    e.record check_903d833d992e_31.branch check_903d833d992e_31.response = .yes :=
  documented_iff check_903d833d992e_31 e
example : tests check_903d833d992e_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第三十二条（节选）　违反本条例第十七条之规定，在无公害蔬菜基地附近新建污染物排放超过国家规定标准工程项目的，由农业行政主管部门会同环境管理部门责令限期改正，并处以五千元以上五万元以下罚款。
责令事项及前提核对
-/
def check_903d833d992e_32 : Rule :=
  ⟨"违反本条例第十七条之规定，在无公害蔬菜基地附近新建污染物排放超过国家规定标准工程项目的", "由农业行政主管部门会同环境管理部门责令限期改正，并处以五千元以上五万元以下罚款", .rectify⟩
theorem rule_903d833d992e_32 (e : Evidence) :
    inspectCase check_903d833d992e_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_903d833d992e_32.situation = .yes ∧ e.responseScope check_903d833d992e_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_903d833d992e_32.branch e = .yes ∧
    e.record check_903d833d992e_32.branch check_903d833d992e_32.response = .yes :=
  documented_iff check_903d833d992e_32 e
example : tests check_903d833d992e_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第四十条（节选）　违反本条例的其他行为，由相关行政管理部门依照有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_903d833d992e_40 : Rule :=
  ⟨"违反本条例的其他行为", "由相关行政管理部门依照有关法律、法规的规定处罚", .impose⟩
theorem rule_903d833d992e_40 (e : Evidence) :
    inspectCase check_903d833d992e_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_903d833d992e_40.situation = .yes ∧ e.responseScope check_903d833d992e_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_903d833d992e_40.branch e = .yes ∧
    e.record check_903d833d992e_40.branch check_903d833d992e_40.response = .yes :=
  documented_iff check_903d833d992e_40 e
example : tests check_903d833d992e_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第七十七条（节选）　违反本条例第六十二条第一款第一、二、三、四项规定的，由市、区（县）住房和城乡建设行政主管部门责令改正；逾期不改正的，处一万元以上五万元以下的罚款。
责令事项及前提核对
-/
def check_1688784fbd3c_77 : Rule :=
  ⟨"违反本条例第六十二条第一款第一、二、三、四项规定的", "由市、区（县）住房和城乡建设行政主管部门责令改正", .rectify⟩
theorem rule_1688784fbd3c_77 (e : Evidence) :
    inspectCase check_1688784fbd3c_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1688784fbd3c_77.situation = .yes ∧ e.responseScope check_1688784fbd3c_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1688784fbd3c_77.branch e = .yes ∧
    e.record check_1688784fbd3c_77.branch check_1688784fbd3c_77.response = .yes :=
  documented_iff check_1688784fbd3c_77 e
example : tests check_1688784fbd3c_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第五十二条（节选）　违反本条例规定的行为，依照法律、法规的规定，予以处罚。
处理依据转引核对
-/
def check_e5b7f3e671d2_52 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定，予以处罚", .refer⟩
theorem rule_e5b7f3e671d2_52 (e : Evidence) :
    inspectCase check_e5b7f3e671d2_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5b7f3e671d2_52.situation = .yes ∧ e.responseScope check_e5b7f3e671d2_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5b7f3e671d2_52.branch e = .yes ∧
    e.record check_e5b7f3e671d2_52.branch check_e5b7f3e671d2_52.response = .yes :=
  documented_iff check_e5b7f3e671d2_52 e
example : tests check_e5b7f3e671d2_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第四十三条（节选）　违反本条例规定的行为，依照法律、法规的规定，予以处罚。
处理依据转引核对
-/
def check_738d7c8bed5c_43 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定，予以处罚", .refer⟩
theorem rule_738d7c8bed5c_43 (e : Evidence) :
    inspectCase check_738d7c8bed5c_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_738d7c8bed5c_43.situation = .yes ∧ e.responseScope check_738d7c8bed5c_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_738d7c8bed5c_43.branch e = .yes ∧
    e.record check_738d7c8bed5c_43.branch check_738d7c8bed5c_43.response = .yes :=
  documented_iff check_738d7c8bed5c_43 e
example : tests check_738d7c8bed5c_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
