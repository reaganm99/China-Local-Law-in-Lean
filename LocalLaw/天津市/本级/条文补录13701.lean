import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第七十二条（节选）　不动产登记机构登记错误给他人造成损害，或者当事人提供虚假材料申请登记给他人造成损害的，依照《中华人民共和国物权法》的规定承担赔偿责任。
处理依据转引核对
-/
def check_33d26e8efb13_72 : Rule :=
  ⟨"不动产登记机构登记错误给他人造成损害，或者当事人提供虚假材料申请登记给他人造成损害的", "依照《中华人民共和国物权法》的规定承担赔偿责任", .refer⟩
theorem rule_33d26e8efb13_72 (e : Evidence) :
    inspectCase check_33d26e8efb13_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_33d26e8efb13_72.situation = .yes ∧ e.responseScope check_33d26e8efb13_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_33d26e8efb13_72.branch e = .yes ∧
    e.record check_33d26e8efb13_72.branch check_33d26e8efb13_72.response = .yes :=
  documented_iff check_33d26e8efb13_72 e
example : tests check_33d26e8efb13_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第七十五条（节选）　不动产登记机构、不动产登记信息共享单位及其工作人员，查询不动产登记资料的单位或者个人违反国家规定，泄露不动产登记资料、登记信息，或者利用不动产登记资料、登记信息进行不正当活动，给他人造成损害的，依法承担赔偿责任；对有关责任人员依法给予处分；有关责任人员构成犯罪的，依法追究刑事责任。
赔偿和致损归属核对
-/
def check_33d26e8efb13_75 : Rule :=
  ⟨"不动产登记机构、不动产登记信息共享单位及其工作人员，查询不动产登记资料的单位或者个人违反国家规定，泄露不动产登记资料、登记信息，或者利用不动产登记资料、登记信息进行不正当活动，给他人造成损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_33d26e8efb13_75 (e : Evidence) :
    inspectCase check_33d26e8efb13_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_33d26e8efb13_75.situation = .yes ∧ e.responseScope check_33d26e8efb13_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_33d26e8efb13_75.branch e = .yes ∧
    e.record check_33d26e8efb13_75.branch check_33d26e8efb13_75.response = .yes :=
  documented_iff check_33d26e8efb13_75 e
example : tests check_33d26e8efb13_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第三十八条（节选）　涉及人口与计划生育的其他违法行为，依据《中华人民共和国人口与计划生育法》和其他法律、法规追究其相应的法律责任。
处理依据转引核对
-/
def check_a0fc0b3c2f55_38 : Rule :=
  ⟨"涉及人口与计划生育的其他违法行为", "依据《中华人民共和国人口与计划生育法》和其他法律、法规追究其相应的法律责任", .refer⟩
theorem rule_a0fc0b3c2f55_38 (e : Evidence) :
    inspectCase check_a0fc0b3c2f55_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0fc0b3c2f55_38.situation = .yes ∧ e.responseScope check_a0fc0b3c2f55_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0fc0b3c2f55_38.branch e = .yes ∧
    e.record check_a0fc0b3c2f55_38.branch check_a0fc0b3c2f55_38.response = .yes :=
  documented_iff check_a0fc0b3c2f55_38 e
example : tests check_a0fc0b3c2f55_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第五十条（节选）　违反本条例规定，以欺骗手段提取本人住房公积金账户内的存储余额的，由市住房公积金管理中心责令限期退回违法所提款额。
责令事项及前提核对
-/
def check_545467a8a381_50 : Rule :=
  ⟨"违反本条例规定，以欺骗手段提取本人住房公积金账户内的存储余额的", "由市住房公积金管理中心责令限期退回违法所提款额", .rectify⟩
theorem rule_545467a8a381_50 (e : Evidence) :
    inspectCase check_545467a8a381_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_545467a8a381_50.situation = .yes ∧ e.responseScope check_545467a8a381_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_545467a8a381_50.branch e = .yes ∧
    e.record check_545467a8a381_50.branch check_545467a8a381_50.response = .yes :=
  documented_iff check_545467a8a381_50 e
example : tests check_545467a8a381_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第五十五条（节选）　国家机关工作人员和市住房公积金管理中心的工作人员在住房公积金监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_545467a8a381_55 : Rule :=
  ⟨"国家机关工作人员和市住房公积金管理中心的工作人员在住房公积金监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_545467a8a381_55 (e : Evidence) :
    inspectCase check_545467a8a381_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_545467a8a381_55.situation = .yes ∧ e.responseScope check_545467a8a381_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_545467a8a381_55.branch e = .yes ∧
    e.record check_545467a8a381_55.branch check_545467a8a381_55.response = .yes :=
  documented_iff check_545467a8a381_55 e
example : tests check_545467a8a381_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第五十七条（节选）　违反本条例规定，法律、行政法规对行政强制、行政处罚已有规定的，依照其规定处理。
处理依据转引核对
-/
def check_14204e7dde11_57 : Rule :=
  ⟨"违反本条例规定，法律、行政法规对行政强制、行政处罚已有规定的", "依照其规定处理", .refer⟩
theorem rule_14204e7dde11_57 (e : Evidence) :
    inspectCase check_14204e7dde11_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14204e7dde11_57.situation = .yes ∧ e.responseScope check_14204e7dde11_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14204e7dde11_57.branch e = .yes ∧
    e.record check_14204e7dde11_57.branch check_14204e7dde11_57.response = .yes :=
  documented_iff check_14204e7dde11_57 e
example : tests check_14204e7dde11_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第三十二条（节选）　违反本条例第十七条第四款、第二十五条规定的，由畜牧部门依照国家法律、法规规定处罚。
处罚条件及认定核对
-/
def check_47538edad17c_32 : Rule :=
  ⟨"违反本条例第十七条第四款、第二十五条规定的", "由畜牧部门依照国家法律、法规规定处罚", .impose⟩
theorem rule_47538edad17c_32 (e : Evidence) :
    inspectCase check_47538edad17c_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47538edad17c_32.situation = .yes ∧ e.responseScope check_47538edad17c_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47538edad17c_32.branch e = .yes ∧
    e.record check_47538edad17c_32.branch check_47538edad17c_32.response = .yes :=
  documented_iff check_47538edad17c_32 e
example : tests check_47538edad17c_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第三十九条（节选）　农民专业合作社及其管理人员弄虚作假套取国家财政直接补助资金或者侵占、挪用、私分农民专业合作社财产以及侵犯其成员生产经营自主权的，依法追究法律责任。
追责前提及认定核对
-/
def check_d0155772349b_39 : Rule :=
  ⟨"农民专业合作社及其管理人员弄虚作假套取国家财政直接补助资金或者侵占、挪用、私分农民专业合作社财产以及侵犯其成员生产经营自主权的", "依法追究法律责任", .liability⟩
theorem rule_d0155772349b_39 (e : Evidence) :
    inspectCase check_d0155772349b_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0155772349b_39.situation = .yes ∧ e.responseScope check_d0155772349b_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0155772349b_39.branch e = .yes ∧
    e.record check_d0155772349b_39.branch check_d0155772349b_39.response = .yes :=
  documented_iff check_d0155772349b_39 e
example : tests check_d0155772349b_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第二十一条（节选）　用人单位违反劳动保障法律、法规，事实清楚、证据确凿的，劳动保障监察人员可以依据法律、法规规定，当场下达限期整改决定或者作出行政处罚决定。
处罚条件及认定核对
-/
def check_fdd56c4e47df_21 : Rule :=
  ⟨"用人单位违反劳动保障法律、法规，事实清楚、证据确凿的", "劳动保障监察人员可以依据法律、法规规定，当场下达限期整改决定或者作出行政处罚决定", .impose⟩
theorem rule_fdd56c4e47df_21 (e : Evidence) :
    inspectCase check_fdd56c4e47df_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fdd56c4e47df_21.situation = .yes ∧ e.responseScope check_fdd56c4e47df_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fdd56c4e47df_21.branch e = .yes ∧
    e.record check_fdd56c4e47df_21.branch check_fdd56c4e47df_21.response = .yes :=
  documented_iff check_fdd56c4e47df_21 e
example : tests check_fdd56c4e47df_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第四十条（节选）　违反本条例第二十条第（三）项规定的，由市或者区房地产行政管理部门责令限期迁移，并可处以五万元以上二十万元以下罚款。
责令事项及前提核对
-/
def check_69180cb24895_40 : Rule :=
  ⟨"违反本条例第二十条第（三）项规定的", "由市或者区房地产行政管理部门责令限期迁移，并可处以五万元以上二十万元以下罚款", .rectify⟩
theorem rule_69180cb24895_40 (e : Evidence) :
    inspectCase check_69180cb24895_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_69180cb24895_40.situation = .yes ∧ e.responseScope check_69180cb24895_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_69180cb24895_40.branch e = .yes ∧
    e.record check_69180cb24895_40.branch check_69180cb24895_40.response = .yes :=
  documented_iff check_69180cb24895_40 e
example : tests check_69180cb24895_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第四十四条（节选）　司法行政部门或者其他有关部门工作人员在司法鉴定管理工作中滥用职权、玩忽职守、徇私舞弊等造成严重后果的，依法追究相应的法律责任。
追责前提及认定核对
-/
def check_ee98dc9bc782_44 : Rule :=
  ⟨"司法行政部门或者其他有关部门工作人员在司法鉴定管理工作中滥用职权、玩忽职守、徇私舞弊等造成严重后果的", "依法追究相应的法律责任", .liability⟩
theorem rule_ee98dc9bc782_44 (e : Evidence) :
    inspectCase check_ee98dc9bc782_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee98dc9bc782_44.situation = .yes ∧ e.responseScope check_ee98dc9bc782_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee98dc9bc782_44.branch e = .yes ∧
    e.record check_ee98dc9bc782_44.branch check_ee98dc9bc782_44.response = .yes :=
  documented_iff check_ee98dc9bc782_44 e
example : tests check_ee98dc9bc782_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第四十条（节选）　违反本条例第三十条、第三十一条、第三十二条规定的，工商行政管理部门依照《中华人民共和国广告法》的有关规定予以处罚。
处罚条件及认定核对
-/
def check_9e9379235293_40 : Rule :=
  ⟨"违反本条例第三十条、第三十一条、第三十二条规定的", "工商行政管理部门依照《中华人民共和国广告法》的有关规定予以处罚", .impose⟩
theorem rule_9e9379235293_40 (e : Evidence) :
    inspectCase check_9e9379235293_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9e9379235293_40.situation = .yes ∧ e.responseScope check_9e9379235293_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9e9379235293_40.branch e = .yes ∧
    e.record check_9e9379235293_40.branch check_9e9379235293_40.response = .yes :=
  documented_iff check_9e9379235293_40 e
example : tests check_9e9379235293_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第三十三条（节选）　违反本条例规定的行为，依照《出版管理条例》、《印刷业管理条例》和其他法律法规的有关规定予以处罚。
处理依据转引核对
-/
def check_b45572ad6059_33 : Rule :=
  ⟨"违反本条例规定的行为", "依照《出版管理条例》、《印刷业管理条例》和其他法律法规的有关规定予以处罚", .refer⟩
theorem rule_b45572ad6059_33 (e : Evidence) :
    inspectCase check_b45572ad6059_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b45572ad6059_33.situation = .yes ∧ e.responseScope check_b45572ad6059_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b45572ad6059_33.branch e = .yes ∧
    e.record check_b45572ad6059_33.branch check_b45572ad6059_33.response = .yes :=
  documented_iff check_b45572ad6059_33 e
example : tests check_b45572ad6059_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第四十五条（节选）　违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行地下空间建设的，由城乡规划主管部门依照《中华人民共和国城乡规划法》等有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_d03b7849f840_45 : Rule :=
  ⟨"违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行地下空间建设的", "由城乡规划主管部门依照《中华人民共和国城乡规划法》等有关法律、法规的规定予以处罚", .impose⟩
theorem rule_d03b7849f840_45 (e : Evidence) :
    inspectCase check_d03b7849f840_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d03b7849f840_45.situation = .yes ∧ e.responseScope check_d03b7849f840_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d03b7849f840_45.branch e = .yes ∧
    e.record check_d03b7849f840_45.branch check_d03b7849f840_45.response = .yes :=
  documented_iff check_d03b7849f840_45 e
example : tests check_d03b7849f840_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第五十三条（节选）　适龄儿童、少年的父母或者其他法定监护人无正当理由未依照义务教育法律、法规规定送适龄儿童、少年入学，接受并完成义务教育的，由当地乡、镇人民政府或者区、县教育行政部门给予批评教育，责令限期改正。
责令事项及前提核对
-/
def check_a5d0d9d206bc_53 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他法定监护人无正当理由未依照义务教育法律、法规规定送适龄儿童、少年入学，接受并完成义务教育的", "由当地乡、镇人民政府或者区、县教育行政部门给予批评教育，责令限期改正", .rectify⟩
theorem rule_a5d0d9d206bc_53 (e : Evidence) :
    inspectCase check_a5d0d9d206bc_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5d0d9d206bc_53.situation = .yes ∧ e.responseScope check_a5d0d9d206bc_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5d0d9d206bc_53.branch e = .yes ∧
    e.record check_a5d0d9d206bc_53.branch check_a5d0d9d206bc_53.response = .yes :=
  documented_iff check_a5d0d9d206bc_53 e
example : tests check_a5d0d9d206bc_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第二十二条（节选）　违反本办法第八条、第九条规定的，由监督检查部门依照《中华人民共和国产品质量法》的规定处罚。
处罚条件及认定核对
-/
def check_c0eb69eaf61a_22 : Rule :=
  ⟨"违反本办法第八条、第九条规定的", "由监督检查部门依照《中华人民共和国产品质量法》的规定处罚", .impose⟩
theorem rule_c0eb69eaf61a_22 (e : Evidence) :
    inspectCase check_c0eb69eaf61a_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c0eb69eaf61a_22.situation = .yes ∧ e.responseScope check_c0eb69eaf61a_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c0eb69eaf61a_22.branch e = .yes ∧
    e.record check_c0eb69eaf61a_22.branch check_c0eb69eaf61a_22.response = .yes :=
  documented_iff check_c0eb69eaf61a_22 e
example : tests check_c0eb69eaf61a_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第四十四条（节选）　违反本办法规定，对依法履行职责的工会工作人员无正当理由调动工作岗位，进行打击报复的，由人力资源和社会保障部门责令改正、恢复原工作；造成损失的，依法承担民事责任。
责令事项及前提核对
-/
def check_e3ecc4fc9aeb_44 : Rule :=
  ⟨"违反本办法规定，对依法履行职责的工会工作人员无正当理由调动工作岗位，进行打击报复的", "由人力资源和社会保障部门责令改正、恢复原工作", .rectify⟩
theorem rule_e3ecc4fc9aeb_44 (e : Evidence) :
    inspectCase check_e3ecc4fc9aeb_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3ecc4fc9aeb_44.situation = .yes ∧ e.responseScope check_e3ecc4fc9aeb_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3ecc4fc9aeb_44.branch e = .yes ∧
    e.record check_e3ecc4fc9aeb_44.branch check_e3ecc4fc9aeb_44.response = .yes :=
  documented_iff check_e3ecc4fc9aeb_44 e
example : tests check_e3ecc4fc9aeb_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第四十三条（节选）　盗伐、滥伐森林或者其他林木，情节严重构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_2e2c415bb730_43 : Rule :=
  ⟨"盗伐、滥伐森林或者其他林木，情节严重构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2e2c415bb730_43 (e : Evidence) :
    inspectCase check_2e2c415bb730_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e2c415bb730_43.situation = .yes ∧ e.responseScope check_2e2c415bb730_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e2c415bb730_43.branch e = .yes ∧
    e.record check_2e2c415bb730_43.branch check_2e2c415bb730_43.response = .yes :=
  documented_iff check_2e2c415bb730_43 e
example : tests check_2e2c415bb730_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第三十七条（节选）　违反本办法规定，跨含水组开采地下水的，由水行政主管部门责令限期封填，并处二万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_47bcc89184c6_37 : Rule :=
  ⟨"违反本办法规定，跨含水组开采地下水的", "由水行政主管部门责令限期封填，并处二万元以上五万元以下罚款", .rectify⟩
theorem rule_47bcc89184c6_37 (e : Evidence) :
    inspectCase check_47bcc89184c6_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47bcc89184c6_37.situation = .yes ∧ e.responseScope check_47bcc89184c6_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47bcc89184c6_37.branch e = .yes ∧
    e.record check_47bcc89184c6_37.branch check_47bcc89184c6_37.response = .yes :=
  documented_iff check_47bcc89184c6_37 e
example : tests check_47bcc89184c6_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第三十三条（节选）　对违反《中华人民共和国集会游行示威法》和本办法的，依法追究法律责任。
追责前提及认定核对
-/
def check_630fae7820ff_33 : Rule :=
  ⟨"对违反《中华人民共和国集会游行示威法》和本办法的", "依法追究法律责任", .liability⟩
theorem rule_630fae7820ff_33 (e : Evidence) :
    inspectCase check_630fae7820ff_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_630fae7820ff_33.situation = .yes ∧ e.responseScope check_630fae7820ff_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_630fae7820ff_33.branch e = .yes ∧
    e.record check_630fae7820ff_33.branch check_630fae7820ff_33.response = .yes :=
  documented_iff check_630fae7820ff_33 e
example : tests check_630fae7820ff_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第二十九条（节选）　客运出租汽车经营企业和客运出租汽车服务管理组织违反本条例第十八条规定的，由交通运输管理部门责令退还所收费用；拒不退还费用且情节严重的，吊销客运出租汽车经营资格证、客运出租汽车车辆运营证或者取消客运出租汽车服务管理委托。
责令事项及前提核对
-/
def check_1dfc1a041c05_29 : Rule :=
  ⟨"客运出租汽车经营企业和客运出租汽车服务管理组织违反本条例第十八条规定的", "由交通运输管理部门责令退还所收费用", .rectify⟩
theorem rule_1dfc1a041c05_29 (e : Evidence) :
    inspectCase check_1dfc1a041c05_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1dfc1a041c05_29.situation = .yes ∧ e.responseScope check_1dfc1a041c05_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1dfc1a041c05_29.branch e = .yes ∧
    e.record check_1dfc1a041c05_29.branch check_1dfc1a041c05_29.response = .yes :=
  documented_iff check_1dfc1a041c05_29 e
example : tests check_1dfc1a041c05_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第四十三条（节选）　违反本条例第九条规定，建筑师、建造师、结构工程师、监理工程师、造价工程师等人员，未经注册从事执业活动的，按照国家有关规定予以处罚；造成损失的，依法承担赔偿责任。
处理依据转引核对
-/
def check_11269947277d_43 : Rule :=
  ⟨"违反本条例第九条规定，建筑师、建造师、结构工程师、监理工程师、造价工程师等人员，未经注册从事执业活动的", "按照国家有关规定予以处罚", .refer⟩
theorem rule_11269947277d_43 (e : Evidence) :
    inspectCase check_11269947277d_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_11269947277d_43.situation = .yes ∧ e.responseScope check_11269947277d_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_11269947277d_43.branch e = .yes ∧
    e.record check_11269947277d_43.branch check_11269947277d_43.response = .yes :=
  documented_iff check_11269947277d_43 e
example : tests check_11269947277d_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第五十六条（节选）　建设工程安全监督管理人员在工作中索贿受贿、玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_a0e88c5e36be_56 : Rule :=
  ⟨"建设工程安全监督管理人员在工作中索贿受贿、玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a0e88c5e36be_56 (e : Evidence) :
    inspectCase check_a0e88c5e36be_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0e88c5e36be_56.situation = .yes ∧ e.responseScope check_a0e88c5e36be_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0e88c5e36be_56.branch e = .yes ∧
    e.record check_a0e88c5e36be_56.branch check_a0e88c5e36be_56.response = .yes :=
  documented_iff check_a0e88c5e36be_56 e
example : tests check_a0e88c5e36be_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第四十七条（节选）　国家工作人员在建设工程质量监督管理工作中索贿受贿、玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_300eb0c46c61_47 : Rule :=
  ⟨"国家工作人员在建设工程质量监督管理工作中索贿受贿、玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_300eb0c46c61_47 (e : Evidence) :
    inspectCase check_300eb0c46c61_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_300eb0c46c61_47.situation = .yes ∧ e.responseScope check_300eb0c46c61_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_300eb0c46c61_47.branch e = .yes ∧
    e.record check_300eb0c46c61_47.branch check_300eb0c46c61_47.response = .yes :=
  documented_iff check_300eb0c46c61_47 e
example : tests check_300eb0c46c61_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第四十四条（节选）　违反本条例规定，侵害志愿者、志愿服务组织、志愿服务对象合法权益的，依法承担相应的法律责任。
追责前提及认定核对
-/
def check_b53dc4842997_44 : Rule :=
  ⟨"违反本条例规定，侵害志愿者、志愿服务组织、志愿服务对象合法权益的", "依法承担相应的法律责任", .liability⟩
theorem rule_b53dc4842997_44 (e : Evidence) :
    inspectCase check_b53dc4842997_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b53dc4842997_44.situation = .yes ∧ e.responseScope check_b53dc4842997_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b53dc4842997_44.branch e = .yes ∧
    e.record check_b53dc4842997_44.branch check_b53dc4842997_44.response = .yes :=
  documented_iff check_b53dc4842997_44 e
example : tests check_b53dc4842997_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第三十八条（节选）　房地产中介服务机构违反本条例第二十二条和第三十二条第四项规定的，由工商行政主管部门依法予以处罚。
处罚条件及认定核对
-/
def check_fd2c5a07b0f7_38 : Rule :=
  ⟨"房地产中介服务机构违反本条例第二十二条和第三十二条第四项规定的", "由工商行政主管部门依法予以处罚", .impose⟩
theorem rule_fd2c5a07b0f7_38 (e : Evidence) :
    inspectCase check_fd2c5a07b0f7_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd2c5a07b0f7_38.situation = .yes ∧ e.responseScope check_fd2c5a07b0f7_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd2c5a07b0f7_38.branch e = .yes ∧
    e.record check_fd2c5a07b0f7_38.branch check_fd2c5a07b0f7_38.response = .yes :=
  documented_iff check_fd2c5a07b0f7_38 e
example : tests check_fd2c5a07b0f7_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第三十九条（节选）　房地产中介服务机构违反本条例第三十二条第五项规定的，由价格行政主管部门依法予以处罚。
处罚条件及认定核对
-/
def check_fd2c5a07b0f7_39 : Rule :=
  ⟨"房地产中介服务机构违反本条例第三十二条第五项规定的", "由价格行政主管部门依法予以处罚", .impose⟩
theorem rule_fd2c5a07b0f7_39 (e : Evidence) :
    inspectCase check_fd2c5a07b0f7_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd2c5a07b0f7_39.situation = .yes ∧ e.responseScope check_fd2c5a07b0f7_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd2c5a07b0f7_39.branch e = .yes ∧
    e.record check_fd2c5a07b0f7_39.branch check_fd2c5a07b0f7_39.response = .yes :=
  documented_iff check_fd2c5a07b0f7_39 e
example : tests check_fd2c5a07b0f7_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第五十四条（节选）　违反本条例规定，利用自然资源开发旅游项目，未制定或者实施生态保护和恢复治理方案的，由有关部门依法予以处罚。
处罚条件及认定核对
-/
def check_5945dc7423fb_54 : Rule :=
  ⟨"违反本条例规定，利用自然资源开发旅游项目，未制定或者实施生态保护和恢复治理方案的", "由有关部门依法予以处罚", .impose⟩
theorem rule_5945dc7423fb_54 (e : Evidence) :
    inspectCase check_5945dc7423fb_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5945dc7423fb_54.situation = .yes ∧ e.responseScope check_5945dc7423fb_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5945dc7423fb_54.branch e = .yes ∧
    e.record check_5945dc7423fb_54.branch check_5945dc7423fb_54.response = .yes :=
  documented_iff check_5945dc7423fb_54 e
example : tests check_5945dc7423fb_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第五十三条（节选）　审批机关及其工作人员侵犯民办学校合法权益或者玩忽职守、滥用职权、徇私舞弊的，依照有关法律、法规规定追究责任。
处理依据转引核对
-/
def check_34d0618c519f_53 : Rule :=
  ⟨"审批机关及其工作人员侵犯民办学校合法权益或者玩忽职守、滥用职权、徇私舞弊的", "依照有关法律、法规规定追究责任", .refer⟩
theorem rule_34d0618c519f_53 (e : Evidence) :
    inspectCase check_34d0618c519f_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34d0618c519f_53.situation = .yes ∧ e.responseScope check_34d0618c519f_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34d0618c519f_53.branch e = .yes ∧
    e.record check_34d0618c519f_53.branch check_34d0618c519f_53.response = .yes :=
  documented_iff check_34d0618c519f_53 e
example : tests check_34d0618c519f_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第七十九条（节选）　大型企业违反法律、行政法规规定或者合同约定，拒绝或者拖延支付中小民营经济组织账款的，依法承担法律责任。
追责前提及认定核对
-/
def check_faf73ea8e947_79 : Rule :=
  ⟨"大型企业违反法律、行政法规规定或者合同约定，拒绝或者拖延支付中小民营经济组织账款的", "依法承担法律责任", .liability⟩
theorem rule_faf73ea8e947_79 (e : Evidence) :
    inspectCase check_faf73ea8e947_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_faf73ea8e947_79.situation = .yes ∧ e.responseScope check_faf73ea8e947_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_faf73ea8e947_79.branch e = .yes ∧
    e.record check_faf73ea8e947_79.branch check_faf73ea8e947_79.response = .yes :=
  documented_iff check_faf73ea8e947_79 e
example : tests check_faf73ea8e947_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第九十四条（节选）　单位和个人实施违反本条例规定的行为，依据刑法构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_6796228f520e_94 : Rule :=
  ⟨"单位和个人实施违反本条例规定的行为，依据刑法构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6796228f520e_94 (e : Evidence) :
    inspectCase check_6796228f520e_94 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6796228f520e_94.situation = .yes ∧ e.responseScope check_6796228f520e_94.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6796228f520e_94.branch e = .yes ∧
    e.record check_6796228f520e_94.branch check_6796228f520e_94.response = .yes :=
  documented_iff check_6796228f520e_94 e
example : tests check_6796228f520e_94 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第六十四条（节选）　违反本条例规定，气瓶充装单位充装没有设置信息标识的气瓶的，责令限期改正，可以处一万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_d171608ee244_64 : Rule :=
  ⟨"违反本条例规定，气瓶充装单位充装没有设置信息标识的气瓶的", "责令限期改正，可以处一万元以上五万元以下罚款", .rectify⟩
theorem rule_d171608ee244_64 (e : Evidence) :
    inspectCase check_d171608ee244_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d171608ee244_64.situation = .yes ∧ e.responseScope check_d171608ee244_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d171608ee244_64.branch e = .yes ∧
    e.record check_d171608ee244_64.branch check_d171608ee244_64.response = .yes :=
  documented_iff check_d171608ee244_64 e
example : tests check_d171608ee244_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第四十七条（节选）　对违反本条例的行为，法律、行政法规已作出规定的，依照有关规定予以处罚。
处理依据转引核对
-/
def check_51f6bbf57ecc_47 : Rule :=
  ⟨"对违反本条例的行为，法律、行政法规已作出规定的", "依照有关规定予以处罚", .refer⟩
theorem rule_51f6bbf57ecc_47 (e : Evidence) :
    inspectCase check_51f6bbf57ecc_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_51f6bbf57ecc_47.situation = .yes ∧ e.responseScope check_51f6bbf57ecc_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_51f6bbf57ecc_47.branch e = .yes ∧
    e.record check_51f6bbf57ecc_47.branch check_51f6bbf57ecc_47.response = .yes :=
  documented_iff check_51f6bbf57ecc_47 e
example : tests check_51f6bbf57ecc_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第二十八条（节选）　企业和其他组织未办理统计备案的，市或者区、县统计行政管理部门责令限期办理统计备案。
责令事项及前提核对
-/
def check_4f213ae6c14b_28 : Rule :=
  ⟨"企业和其他组织未办理统计备案的", "市或者区、县统计行政管理部门责令限期办理统计备案", .rectify⟩
theorem rule_4f213ae6c14b_28 (e : Evidence) :
    inspectCase check_4f213ae6c14b_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f213ae6c14b_28.situation = .yes ∧ e.responseScope check_4f213ae6c14b_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f213ae6c14b_28.branch e = .yes ∧
    e.record check_4f213ae6c14b_28.branch check_4f213ae6c14b_28.response = .yes :=
  documented_iff check_4f213ae6c14b_28 e
example : tests check_4f213ae6c14b_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第二十五条（节选）　违反本规定，在绿色生态屏障管控地区内盗伐林木的，由市和相关区林业主管部门责令限期在原地或者异地补种盗伐株数五倍的树木，并处盗伐林木价值十倍的罚款。
责令事项及前提核对
-/
def check_61ba3e15cbbf_25 : Rule :=
  ⟨"违反本规定，在绿色生态屏障管控地区内盗伐林木的", "由市和相关区林业主管部门责令限期在原地或者异地补种盗伐株数五倍的树木，并处盗伐林木价值十倍的罚款", .rectify⟩
theorem rule_61ba3e15cbbf_25 (e : Evidence) :
    inspectCase check_61ba3e15cbbf_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_61ba3e15cbbf_25.situation = .yes ∧ e.responseScope check_61ba3e15cbbf_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_61ba3e15cbbf_25.branch e = .yes ∧
    e.record check_61ba3e15cbbf_25.branch check_61ba3e15cbbf_25.response = .yes :=
  documented_iff check_61ba3e15cbbf_25 e
example : tests check_61ba3e15cbbf_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第三十八条（节选）　违反本条例规定，提供虚假资料或者采取其他欺骗手段取得肥料登记证的，由土壤肥料管理机构处一万元以上三万元以下罚款，并由发证机关撤销肥料登记证；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_f226822ee1b4_38 : Rule :=
  ⟨"违反本条例规定，提供虚假资料或者采取其他欺骗手段取得肥料登记证的", "由土壤肥料管理机构处一万元以上三万元以下罚款，并由发证机关撤销肥料登记证", .impose⟩
theorem rule_f226822ee1b4_38 (e : Evidence) :
    inspectCase check_f226822ee1b4_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f226822ee1b4_38.situation = .yes ∧ e.responseScope check_f226822ee1b4_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f226822ee1b4_38.branch e = .yes ∧
    e.record check_f226822ee1b4_38.branch check_f226822ee1b4_38.response = .yes :=
  documented_iff check_f226822ee1b4_38 e
example : tests check_f226822ee1b4_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第五十四条（节选）　建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由节水主管部门依照《中华人民共和国水法》有关规定处罚。
处罚条件及认定核对
-/
def check_4d01c3ceb63c_54 : Rule :=
  ⟨"建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的", "由节水主管部门依照《中华人民共和国水法》有关规定处罚", .impose⟩
theorem rule_4d01c3ceb63c_54 (e : Evidence) :
    inspectCase check_4d01c3ceb63c_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d01c3ceb63c_54.situation = .yes ∧ e.responseScope check_4d01c3ceb63c_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d01c3ceb63c_54.branch e = .yes ∧
    e.record check_4d01c3ceb63c_54.branch check_4d01c3ceb63c_54.response = .yes :=
  documented_iff check_4d01c3ceb63c_54 e
example : tests check_4d01c3ceb63c_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第四十九条（节选）　违反本条例受到行政处罚的，按照规定将相关信息纳入信用信息共享平台，依法实施失信惩戒。
处理依据转引核对
-/
def check_c1d7edb43805_49 : Rule :=
  ⟨"违反本条例受到行政处罚的", "按照规定将相关信息纳入信用信息共享平台，依法实施失信惩戒", .refer⟩
theorem rule_c1d7edb43805_49 (e : Evidence) :
    inspectCase check_c1d7edb43805_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c1d7edb43805_49.situation = .yes ∧ e.responseScope check_c1d7edb43805_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c1d7edb43805_49.branch e = .yes ∧
    e.record check_c1d7edb43805_49.branch check_c1d7edb43805_49.response = .yes :=
  documented_iff check_c1d7edb43805_49 e
example : tests check_c1d7edb43805_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第四十五条（节选）　对违反本条例的行为，法律、法规已有处罚规定的，按其规定处罚。
处理依据转引核对
-/
def check_9a1738c56eb8_45 : Rule :=
  ⟨"对违反本条例的行为，法律、法规已有处罚规定的", "按其规定处罚", .refer⟩
theorem rule_9a1738c56eb8_45 (e : Evidence) :
    inspectCase check_9a1738c56eb8_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a1738c56eb8_45.situation = .yes ∧ e.responseScope check_9a1738c56eb8_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a1738c56eb8_45.branch e = .yes ∧
    e.record check_9a1738c56eb8_45.branch check_9a1738c56eb8_45.response = .yes :=
  documented_iff check_9a1738c56eb8_45 e
example : tests check_9a1738c56eb8_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
