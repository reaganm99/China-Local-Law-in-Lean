import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第十三条（节选）　市、县（区）人民政府及其有关行政部门对企业不依照本条例的规定实行企务公开的，责令其改正，并给予通报批评；对弄虚作假，欺骗职工的，责令其改正，并给予有关责任人员批评教育或者行政处分；对拒不改正或者打击报复举报人、控告人、依法履行企务公开的职责的工作人员的，依法给予有关责任人员行政处分。
责令事项及前提核对
-/
def check_feb4429d0b5c_13 : Rule :=
  ⟨"市、县（区）人民政府及其有关行政部门对企业不依照本条例的规定实行企务公开的", "责令其改正，并给予通报批评", .rectify⟩
theorem rule_feb4429d0b5c_13 (e : Evidence) :
    inspectCase check_feb4429d0b5c_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_feb4429d0b5c_13.situation = .yes ∧ e.responseScope check_feb4429d0b5c_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_feb4429d0b5c_13.branch e = .yes ∧
    e.record check_feb4429d0b5c_13.branch check_feb4429d0b5c_13.response = .yes :=
  documented_iff check_feb4429d0b5c_13 e
example : tests check_feb4429d0b5c_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第三十一条（节选）　未依法取得营业执照擅自从事再生资源回收经营业务的，由市场监督管理部门依照《无照经营查处取缔办法》予以处罚。
处罚条件及认定核对
-/
def check_b32ac3500a45_31 : Rule :=
  ⟨"未依法取得营业执照擅自从事再生资源回收经营业务的", "由市场监督管理部门依照《无照经营查处取缔办法》予以处罚", .impose⟩
theorem rule_b32ac3500a45_31 (e : Evidence) :
    inspectCase check_b32ac3500a45_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b32ac3500a45_31.situation = .yes ∧ e.responseScope check_b32ac3500a45_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b32ac3500a45_31.branch e = .yes ∧
    e.record check_b32ac3500a45_31.branch check_b32ac3500a45_31.response = .yes :=
  documented_iff check_b32ac3500a45_31 e
example : tests check_b32ac3500a45_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第四十五条（节选）　违反本条例规定，建设单位施工危害城市公共供水设施的，由城市供水行政主管部门责令其停止违法行为；造成经济损失的，由责任方依法赔偿。
责令事项及前提核对
-/
def check_5134dad0058b_45 : Rule :=
  ⟨"违反本条例规定，建设单位施工危害城市公共供水设施的", "由城市供水行政主管部门责令其停止违法行为", .rectify⟩
theorem rule_5134dad0058b_45 (e : Evidence) :
    inspectCase check_5134dad0058b_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5134dad0058b_45.situation = .yes ∧ e.responseScope check_5134dad0058b_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5134dad0058b_45.branch e = .yes ∧
    e.record check_5134dad0058b_45.branch check_5134dad0058b_45.response = .yes :=
  documented_iff check_5134dad0058b_45 e
example : tests check_5134dad0058b_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第三十五条（节选）　学校违反本条例规定，市、县（区）教育行政管理部门应当对学校的负责人和直接责任人给予行政处分。
处分对象及认定核对
-/
def check_ad8cd816021b_35 : Rule :=
  ⟨"学校违反本条例规定", "市、县（区）教育行政管理部门应当对学校的负责人和直接责任人给予行政处分", .discipline⟩
theorem rule_ad8cd816021b_35 (e : Evidence) :
    inspectCase check_ad8cd816021b_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad8cd816021b_35.situation = .yes ∧ e.responseScope check_ad8cd816021b_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad8cd816021b_35.branch e = .yes ∧
    e.record check_ad8cd816021b_35.branch check_ad8cd816021b_35.response = .yes :=
  documented_iff check_ad8cd816021b_35 e
example : tests check_ad8cd816021b_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第五十条（节选）　违反本条例规定，非星级饭店冒用星级名义或者称谓进行经营活动的，由市、县（区）市场监督管理部门依据《中华人民共和国商标法》《中华人民共和国广告法》等法律法规的规定追究法律责任。
追责前提及认定核对
-/
def check_6749ea80942f_50 : Rule :=
  ⟨"违反本条例规定，非星级饭店冒用星级名义或者称谓进行经营活动的", "由市、县（区）市场监督管理部门依据《中华人民共和国商标法》《中华人民共和国广告法》等法律法规的规定追究法律责任", .liability⟩
theorem rule_6749ea80942f_50 (e : Evidence) :
    inspectCase check_6749ea80942f_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6749ea80942f_50.situation = .yes ∧ e.responseScope check_6749ea80942f_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6749ea80942f_50.branch e = .yes ∧
    e.record check_6749ea80942f_50.branch check_6749ea80942f_50.response = .yes :=
  documented_iff check_6749ea80942f_50 e
example : tests check_6749ea80942f_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第十九条（节选）　市、县（区）、乡（镇）人民政府及其有关行政部门对村民委员会不依照本条例的规定实行村务公开或者公布的事项不真实、不全面的，应当给予通报批评并责令其限期改正；对于弄虚作假、打击报复举报人、控告人的，依法给予处理。
责令事项及前提核对
-/
def check_6b9f14cb7402_19 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府及其有关行政部门对村民委员会不依照本条例的规定实行村务公开或者公布的事项不真实、不全面的", "应当给予通报批评并责令其限期改正", .rectify⟩
theorem rule_6b9f14cb7402_19 (e : Evidence) :
    inspectCase check_6b9f14cb7402_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b9f14cb7402_19.situation = .yes ∧ e.responseScope check_6b9f14cb7402_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b9f14cb7402_19.branch e = .yes ∧
    e.record check_6b9f14cb7402_19.branch check_6b9f14cb7402_19.response = .yes :=
  documented_iff check_6b9f14cb7402_19 e
example : tests check_6b9f14cb7402_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第二十三条（节选）　违反本条例规定，未经水行政主管部门对其工程建设方案审查同意或者未按照水行政主管部门审查批准的位置、界限，在河道管理范围内从事修建开发水利、防治水害、整治河道的各类工程和跨河、穿河、穿堤、临河的建筑物及公共设施建设等活动的，由水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除；逾期不拆除的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_3d83fec97de0_23 : Rule :=
  ⟨"违反本条例规定，未经水行政主管部门对其工程建设方案审查同意或者未按照水行政主管部门审查批准的位置、界限，在河道管理范围内从事修建开发水利、防治水害、整治河道的各类工程和跨河、穿河、穿堤、临河的建筑物及公共设施建设等活动的", "由水行政主管部门责令停止违法行为，限期补办有关手续", .rectify⟩
theorem rule_3d83fec97de0_23 (e : Evidence) :
    inspectCase check_3d83fec97de0_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d83fec97de0_23.situation = .yes ∧ e.responseScope check_3d83fec97de0_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d83fec97de0_23.branch e = .yes ∧
    e.record check_3d83fec97de0_23.branch check_3d83fec97de0_23.response = .yes :=
  documented_iff check_3d83fec97de0_23 e
example : tests check_3d83fec97de0_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第四十六条（节选）　违反本办法规定，煤炭矿山企业矿井采区回采率连续三年达不到国家规定标准的，由市、县（区）规划和自然资源主管部门责令采取有效措施限期改正，并可处以损失资源价值百分之五十以下的罚款；情节严重的，责令停产整顿或者报请原发证机关吊销采矿许可证。
处罚条件及认定核对
-/
def check_a58592d3c24a_46 : Rule :=
  ⟨"违反本办法规定，煤炭矿山企业矿井采区回采率连续三年达不到国家规定标准的", "由市、县（区）规划和自然资源主管部门责令采取有效措施限期改正，并可处以损失资源价值百分之五十以下的罚款", .impose⟩
theorem rule_a58592d3c24a_46 (e : Evidence) :
    inspectCase check_a58592d3c24a_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a58592d3c24a_46.situation = .yes ∧ e.responseScope check_a58592d3c24a_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a58592d3c24a_46.branch e = .yes ∧
    e.record check_a58592d3c24a_46.branch check_a58592d3c24a_46.response = .yes :=
  documented_iff check_a58592d3c24a_46 e
example : tests check_a58592d3c24a_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第二十二条（节选）　业主大会、业主委员会作出的决定违反法律、法规的，物业所在地县、区物业管理主管部门和街道办事处、乡镇人民政府应当责令其限期改正或者撤销其决定，并通告全体业主。
责令事项及前提核对
-/
def check_e3545483c009_22 : Rule :=
  ⟨"业主大会、业主委员会作出的决定违反法律、法规的", "物业所在地县、区物业管理主管部门和街道办事处、乡镇人民政府应当责令其限期改正或者撤销其决定，并通告全体业主", .rectify⟩
theorem rule_e3545483c009_22 (e : Evidence) :
    inspectCase check_e3545483c009_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3545483c009_22.situation = .yes ∧ e.responseScope check_e3545483c009_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3545483c009_22.branch e = .yes ∧
    e.record check_e3545483c009_22.branch check_e3545483c009_22.response = .yes :=
  documented_iff check_e3545483c009_22 e
example : tests check_e3545483c009_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第二十八条（节选）　违反本条例规定，市场监督管理、生态环境等部门可以依照相关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_484ceb686cc5_28 : Rule :=
  ⟨"违反本条例规定", "市场监督管理、生态环境等部门可以依照相关法律、法规的规定予以处罚", .impose⟩
theorem rule_484ceb686cc5_28 (e : Evidence) :
    inspectCase check_484ceb686cc5_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_484ceb686cc5_28.situation = .yes ∧ e.responseScope check_484ceb686cc5_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_484ceb686cc5_28.branch e = .yes ∧
    e.record check_484ceb686cc5_28.branch check_484ceb686cc5_28.response = .yes :=
  documented_iff check_484ceb686cc5_28 e
example : tests check_484ceb686cc5_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第三十六条（节选）　违反本条例规定，市、浑源县人民政府及其有关部门、恒山风景名胜区管理机构及其工作人员玩忽职守、滥用职权、徇私舞弊的，依照国务院《风景名胜区条例》第四十条第二款、第四十七条、第四十八条的有关规定追究法律责任。
处理依据转引核对
-/
def check_3c85cd6c83a1_36 : Rule :=
  ⟨"违反本条例规定，市、浑源县人民政府及其有关部门、恒山风景名胜区管理机构及其工作人员玩忽职守、滥用职权、徇私舞弊的", "依照国务院《风景名胜区条例》第四十条第二款、第四十七条、第四十八条的有关规定追究法律责任", .refer⟩
theorem rule_3c85cd6c83a1_36 (e : Evidence) :
    inspectCase check_3c85cd6c83a1_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3c85cd6c83a1_36.situation = .yes ∧ e.responseScope check_3c85cd6c83a1_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3c85cd6c83a1_36.branch e = .yes ∧
    e.record check_3c85cd6c83a1_36.branch check_3c85cd6c83a1_36.response = .yes :=
  documented_iff check_3c85cd6c83a1_36 e
example : tests check_3c85cd6c83a1_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
