import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第三十八条（节选）　不履行联合办学造成损失的，由违反协议的一方负责赔偿损失。
赔偿和致损归属核对
-/
def check_a89cd1c9031c_38 : Rule :=
  ⟨"不履行联合办学造成损失的", "由违反协议的一方负责赔偿损失", .compensate⟩
theorem rule_a89cd1c9031c_38 (e : Evidence) :
    inspectCase check_a89cd1c9031c_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a89cd1c9031c_38.situation = .yes ∧ e.responseScope check_a89cd1c9031c_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a89cd1c9031c_38.branch e = .yes ∧
    e.record check_a89cd1c9031c_38.branch check_a89cd1c9031c_38.response = .yes :=
  documented_iff check_a89cd1c9031c_38 e
example : tests check_a89cd1c9031c_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第四十九条（节选）　本市其他法规已有规定的，依照其规定处理。
处理依据转引核对
-/
def check_7b35da58f37a_49 : Rule :=
  ⟨"本市其他法规已有规定的", "依照其规定处理", .refer⟩
theorem rule_7b35da58f37a_49 (e : Evidence) :
    inspectCase check_7b35da58f37a_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7b35da58f37a_49.situation = .yes ∧ e.responseScope check_7b35da58f37a_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7b35da58f37a_49.branch e = .yes ∧
    e.record check_7b35da58f37a_49.branch check_7b35da58f37a_49.response = .yes :=
  documented_iff check_7b35da58f37a_49 e
example : tests check_7b35da58f37a_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第三十六条（节选）　违反本条例有关规定，情节严重，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_c6b6ef9adba5_36 : Rule :=
  ⟨"违反本条例有关规定，情节严重，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c6b6ef9adba5_36 (e : Evidence) :
    inspectCase check_c6b6ef9adba5_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6b6ef9adba5_36.situation = .yes ∧ e.responseScope check_c6b6ef9adba5_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6b6ef9adba5_36.branch e = .yes ∧
    e.record check_c6b6ef9adba5_36.branch check_c6b6ef9adba5_36.response = .yes :=
  documented_iff check_c6b6ef9adba5_36 e
example : tests check_c6b6ef9adba5_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第二十一条（节选）　中介服务机构有本条例第十九条第（六）项规定情形的，由当地价格主管部门依法处罚。
处罚条件及认定核对
-/
def check_985123821291_21 : Rule :=
  ⟨"中介服务机构有本条例第十九条第（六）项规定情形的", "由当地价格主管部门依法处罚", .impose⟩
theorem rule_985123821291_21 (e : Evidence) :
    inspectCase check_985123821291_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_985123821291_21.situation = .yes ∧ e.responseScope check_985123821291_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_985123821291_21.branch e = .yes ∧
    e.record check_985123821291_21.branch check_985123821291_21.response = .yes :=
  documented_iff check_985123821291_21 e
example : tests check_985123821291_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第三十条（节选）　违反本条例规定，涉及其他法律、法规的，由有关行政主管部门依照其他法律、法规予以处罚。
处罚条件及认定核对
-/
def check_f9bcf2b6665a_30 : Rule :=
  ⟨"违反本条例规定，涉及其他法律、法规的", "由有关行政主管部门依照其他法律、法规予以处罚", .impose⟩
theorem rule_f9bcf2b6665a_30 (e : Evidence) :
    inspectCase check_f9bcf2b6665a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9bcf2b6665a_30.situation = .yes ∧ e.responseScope check_f9bcf2b6665a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9bcf2b6665a_30.branch e = .yes ∧
    e.record check_f9bcf2b6665a_30.branch check_f9bcf2b6665a_30.response = .yes :=
  documented_iff check_f9bcf2b6665a_30 e
example : tests check_f9bcf2b6665a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第二十五条（节选）　违反本条例第五条、第十二条、第十四条、第十六条、第十八条、第二十条、第二十二条规定，国务院《殡葬管理条例》和《浙江省殡葬管理条例》已有处罚规定的，按其规定处理。
处理依据转引核对
-/
def check_75aea8d96bfc_25 : Rule :=
  ⟨"违反本条例第五条、第十二条、第十四条、第十六条、第十八条、第二十条、第二十二条规定，国务院《殡葬管理条例》和《浙江省殡葬管理条例》已有处罚规定的", "按其规定处理", .refer⟩
theorem rule_75aea8d96bfc_25 (e : Evidence) :
    inspectCase check_75aea8d96bfc_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75aea8d96bfc_25.situation = .yes ∧ e.responseScope check_75aea8d96bfc_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75aea8d96bfc_25.branch e = .yes ∧
    e.record check_75aea8d96bfc_25.branch check_75aea8d96bfc_25.response = .yes :=
  documented_iff check_75aea8d96bfc_25 e
example : tests check_75aea8d96bfc_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第二十九条（节选）　违反本条例第十一条、第二十条规定，殡仪馆、公墓、公益性墓地以及其他殡葬服务单位违反规定收费的，由价格主管部门依照有关规定处理，并由民政部门按管理权限对责任人予以行政处分。
处分对象及认定核对
-/
def check_75aea8d96bfc_29 : Rule :=
  ⟨"违反本条例第十一条、第二十条规定，殡仪馆、公墓、公益性墓地以及其他殡葬服务单位违反规定收费的", "由价格主管部门依照有关规定处理，并由民政部门按管理权限对责任人予以行政处分", .discipline⟩
theorem rule_75aea8d96bfc_29 (e : Evidence) :
    inspectCase check_75aea8d96bfc_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75aea8d96bfc_29.situation = .yes ∧ e.responseScope check_75aea8d96bfc_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75aea8d96bfc_29.branch e = .yes ∧
    e.record check_75aea8d96bfc_29.branch check_75aea8d96bfc_29.response = .yes :=
  documented_iff check_75aea8d96bfc_29 e
example : tests check_75aea8d96bfc_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第三十二条（节选）　违反本条例规定，未办理取水许可证擅自取水的，水行政主管部门有权责令其停止取水，对已取用水量按超计划用水量收取水资源费、水费。
责令事项及前提核对
-/
def check_684860845023_32 : Rule :=
  ⟨"违反本条例规定，未办理取水许可证擅自取水的", "水行政主管部门有权责令其停止取水，对已取用水量按超计划用水量收取水资源费、水费", .rectify⟩
theorem rule_684860845023_32 (e : Evidence) :
    inspectCase check_684860845023_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_684860845023_32.situation = .yes ∧ e.responseScope check_684860845023_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_684860845023_32.branch e = .yes ∧
    e.record check_684860845023_32.branch check_684860845023_32.response = .yes :=
  documented_iff check_684860845023_32 e
example : tests check_684860845023_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第四十一条（节选）　违反本条例第十七条第二款规定的，由环境保护行政主管部门依照《浙江省海洋环境保护条例》的有关规定予以处罚。
处罚条件及认定核对
-/
def check_28c97f0a803d_41 : Rule :=
  ⟨"违反本条例第十七条第二款规定的", "由环境保护行政主管部门依照《浙江省海洋环境保护条例》的有关规定予以处罚", .impose⟩
theorem rule_28c97f0a803d_41 (e : Evidence) :
    inspectCase check_28c97f0a803d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_28c97f0a803d_41.situation = .yes ∧ e.responseScope check_28c97f0a803d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_28c97f0a803d_41.branch e = .yes ∧
    e.record check_28c97f0a803d_41.branch check_28c97f0a803d_41.response = .yes :=
  documented_iff check_28c97f0a803d_41 e
example : tests check_28c97f0a803d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第四十五条（节选）　违反本条例第三十条、第三十一条、第三十二条规定的，由渔业行政主管部门按照《中华人民共和国渔业法》的有关规定予以处罚。
处罚条件及认定核对
-/
def check_28c97f0a803d_45 : Rule :=
  ⟨"违反本条例第三十条、第三十一条、第三十二条规定的", "由渔业行政主管部门按照《中华人民共和国渔业法》的有关规定予以处罚", .impose⟩
theorem rule_28c97f0a803d_45 (e : Evidence) :
    inspectCase check_28c97f0a803d_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_28c97f0a803d_45.situation = .yes ∧ e.responseScope check_28c97f0a803d_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_28c97f0a803d_45.branch e = .yes ∧
    e.record check_28c97f0a803d_45.branch check_28c97f0a803d_45.response = .yes :=
  documented_iff check_28c97f0a803d_45 e
example : tests check_28c97f0a803d_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第二十条（节选）　违反本条例规定，给保护区造成损失的，依法承担损害赔偿责任。
赔偿和致损归属核对
-/
def check_a390109c28f6_20 : Rule :=
  ⟨"违反本条例规定，给保护区造成损失的", "依法承担损害赔偿责任", .compensate⟩
theorem rule_a390109c28f6_20 (e : Evidence) :
    inspectCase check_a390109c28f6_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a390109c28f6_20.situation = .yes ∧ e.responseScope check_a390109c28f6_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a390109c28f6_20.branch e = .yes ∧
    e.record check_a390109c28f6_20.branch check_a390109c28f6_20.response = .yes :=
  documented_iff check_a390109c28f6_20 e
example : tests check_a390109c28f6_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
