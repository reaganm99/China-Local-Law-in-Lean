import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第六十九条（节选）　违反本条例规定，未经审查批准发布或者变相发布中医医疗、中药药品广告的，由县级以上人民政府市场监管部门、中医药主管部门责令改正，并按照《中华人民共和国广告法》相关规定处理。
明示条件分句·责令事项及前提核对
-/
def check_4702428dd60a_69 : Rule :=
  ⟨"违反本条例规定，未经审查批准发布或者变相发布中医医疗、中药药品广告的", "由县级以上人民政府市场监管部门、中医药主管部门责令改正，并按照《中华人民共和国广告法》相关规定处理", .rectify⟩
theorem rule_4702428dd60a_69 (e : Evidence) :
    inspectCase check_4702428dd60a_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4702428dd60a_69.situation = .yes ∧ e.responseScope check_4702428dd60a_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4702428dd60a_69.branch e = .yes ∧
    e.record check_4702428dd60a_69.branch check_4702428dd60a_69.response = .yes :=
  documented_iff check_4702428dd60a_69 e
example : tests check_4702428dd60a_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第二十八条（节选）　违反本条例第二十三条规定的，由县级以上气象主管机构按照权限责令改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_ee558237ce8d_28 : Rule :=
  ⟨"违反本条例第二十三条规定的", "由县级以上气象主管机构按照权限责令改正，给予警告", .impose⟩
theorem rule_ee558237ce8d_28 (e : Evidence) :
    inspectCase check_ee558237ce8d_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee558237ce8d_28.situation = .yes ∧ e.responseScope check_ee558237ce8d_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee558237ce8d_28.branch e = .yes ∧
    e.record check_ee558237ce8d_28.branch check_ee558237ce8d_28.response = .yes :=
  documented_iff check_ee558237ce8d_28 e
example : tests check_ee558237ce8d_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第十七条（节选）　按照本规定应当由省人大常委会讨论、决定的重大事项，省人民政府、省监察委员会、省高级人民法院、省人民检察院擅自作出决定的，省人大常委会应当责令其限期改正或者依法予以撤销。
明示条件分句·责令事项及前提核对
-/
def check_a4ac14d3c07d_17 : Rule :=
  ⟨"按照本规定应当由省人大常委会讨论、决定的重大事项，省人民政府、省监察委员会、省高级人民法院、省人民检察院擅自作出决定的", "省人大常委会应当责令其限期改正或者依法予以撤销", .rectify⟩
theorem rule_a4ac14d3c07d_17 (e : Evidence) :
    inspectCase check_a4ac14d3c07d_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a4ac14d3c07d_17.situation = .yes ∧ e.responseScope check_a4ac14d3c07d_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a4ac14d3c07d_17.branch e = .yes ∧
    e.record check_a4ac14d3c07d_17.branch check_a4ac14d3c07d_17.response = .yes :=
  documented_iff check_a4ac14d3c07d_17 e
example : tests check_a4ac14d3c07d_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第二十八条（节选）　企业违反本条例第十四条第一款规定的，由劳动和社会保障行政部门给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_6b718a41a3f5_28 : Rule :=
  ⟨"企业违反本条例第十四条第一款规定的", "由劳动和社会保障行政部门给予警告，责令改正", .impose⟩
theorem rule_6b718a41a3f5_28 (e : Evidence) :
    inspectCase check_6b718a41a3f5_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b718a41a3f5_28.situation = .yes ∧ e.responseScope check_6b718a41a3f5_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b718a41a3f5_28.branch e = .yes ∧
    e.record check_6b718a41a3f5_28.branch check_6b718a41a3f5_28.response = .yes :=
  documented_iff check_6b718a41a3f5_28 e
example : tests check_6b718a41a3f5_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第七十八条（节选）　公用企业事业单位、中介服务机构和行业协会商会违反本条例规定损害营商环境的，除依照有关法律、法规承担法律责任外，有关部门应当按照国家和省有关规定将违法情况纳入信用信息公示系统和信用信息共享平台。
明示条件分句·追责前提及认定核对
-/
def check_dfdc5c01499e_78 : Rule :=
  ⟨"公用企业事业单位、中介服务机构和行业协会商会违反本条例规定损害营商环境的", "除依照有关法律、法规承担法律责任外，有关部门应当按照国家和省有关规定将违法情况纳入信用信息公示系统和信用信息共享平台", .liability⟩
theorem rule_dfdc5c01499e_78 (e : Evidence) :
    inspectCase check_dfdc5c01499e_78 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dfdc5c01499e_78.situation = .yes ∧ e.responseScope check_dfdc5c01499e_78.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dfdc5c01499e_78.branch e = .yes ∧
    e.record check_dfdc5c01499e_78.branch check_dfdc5c01499e_78.response = .yes :=
  documented_iff check_dfdc5c01499e_78 e
example : tests check_dfdc5c01499e_78 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第四十五条（节选）　公安机关和有关部门及其工作人员在辅警招聘、使用、管理和监督工作中，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_0eed7c43ff5b_45 : Rule :=
  ⟨"公安机关和有关部门及其工作人员在辅警招聘、使用、管理和监督工作中，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_0eed7c43ff5b_45 (e : Evidence) :
    inspectCase check_0eed7c43ff5b_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0eed7c43ff5b_45.situation = .yes ∧ e.responseScope check_0eed7c43ff5b_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0eed7c43ff5b_45.branch e = .yes ∧
    e.record check_0eed7c43ff5b_45.branch check_0eed7c43ff5b_45.response = .yes :=
  documented_iff check_0eed7c43ff5b_45 e
example : tests check_0eed7c43ff5b_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第四十八条（节选）　辅警违反本条例规定的，由公安机关按照辅警管理相关规定依法处理。
明示条件分句·处理依据转引核对
-/
def check_0eed7c43ff5b_48 : Rule :=
  ⟨"辅警违反本条例规定的", "由公安机关按照辅警管理相关规定依法处理", .refer⟩
theorem rule_0eed7c43ff5b_48 (e : Evidence) :
    inspectCase check_0eed7c43ff5b_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0eed7c43ff5b_48.situation = .yes ∧ e.responseScope check_0eed7c43ff5b_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0eed7c43ff5b_48.branch e = .yes ∧
    e.record check_0eed7c43ff5b_48.branch check_0eed7c43ff5b_48.response = .yes :=
  documented_iff check_0eed7c43ff5b_48 e
example : tests check_0eed7c43ff5b_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第六十三条（节选）　违反本条例第二十八条第一项、第二项、第四项规定，开展对基地生产有害的活动的，由县级以上人民政府农业农村主管部门或者其他有关部门责令限期改正、没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_b2202d0dd9e2_63 : Rule :=
  ⟨"违反本条例第二十八条第一项、第二项、第四项规定，开展对基地生产有害的活动的", "由县级以上人民政府农业农村主管部门或者其他有关部门责令限期改正、没收违法所得", .impose⟩
theorem rule_b2202d0dd9e2_63 (e : Evidence) :
    inspectCase check_b2202d0dd9e2_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b2202d0dd9e2_63.situation = .yes ∧ e.responseScope check_b2202d0dd9e2_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b2202d0dd9e2_63.branch e = .yes ∧
    e.record check_b2202d0dd9e2_63.branch check_b2202d0dd9e2_63.response = .yes :=
  documented_iff check_b2202d0dd9e2_63 e
example : tests check_b2202d0dd9e2_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_77cfc6987009_43 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_77cfc6987009_43 (e : Evidence) :
    inspectCase check_77cfc6987009_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77cfc6987009_43.situation = .yes ∧ e.responseScope check_77cfc6987009_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77cfc6987009_43.branch e = .yes ∧
    e.record check_77cfc6987009_43.branch check_77cfc6987009_43.response = .yes :=
  documented_iff check_77cfc6987009_43 e
example : tests check_77cfc6987009_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第三十四条（节选）　被申请人违反人身安全保护令的，除依法处罚外，可以由人民法院纳入失信被执行人员名单，实行失信联合惩戒。
明示条件分句·处罚条件及认定核对
-/
def check_3bca8d2c5830_34 : Rule :=
  ⟨"被申请人违反人身安全保护令的", "除依法处罚外，可以由人民法院纳入失信被执行人员名单，实行失信联合惩戒", .impose⟩
theorem rule_3bca8d2c5830_34 (e : Evidence) :
    inspectCase check_3bca8d2c5830_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bca8d2c5830_34.situation = .yes ∧ e.responseScope check_3bca8d2c5830_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bca8d2c5830_34.branch e = .yes ∧
    e.record check_3bca8d2c5830_34.branch check_3bca8d2c5830_34.response = .yes :=
  documented_iff check_3bca8d2c5830_34 e
example : tests check_3bca8d2c5830_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第三十五条（节选）　幼儿园、学校、村（居）民委员会、医疗机构、社会工作服务机构、救助管理机构、福利机构、临时庇护场所及其工作人员，违反本条例第二十二条规定，未向公安机关报案，造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_3bca8d2c5830_35 : Rule :=
  ⟨"幼儿园、学校、村（居）民委员会、医疗机构、社会工作服务机构、救助管理机构、福利机构、临时庇护场所及其工作人员，违反本条例第二十二条规定，未向公安机关报案，造成严重后果的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_3bca8d2c5830_35 (e : Evidence) :
    inspectCase check_3bca8d2c5830_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bca8d2c5830_35.situation = .yes ∧ e.responseScope check_3bca8d2c5830_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bca8d2c5830_35.branch e = .yes ∧
    e.record check_3bca8d2c5830_35.branch check_3bca8d2c5830_35.response = .yes :=
  documented_iff check_3bca8d2c5830_35 e
example : tests check_3bca8d2c5830_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第三十六条（节选）　学校、村（居）民委员会和妇联等社会组织及其工作人员，违反本条例第二十三条规定，未向公安机关报案，造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_3bca8d2c5830_36 : Rule :=
  ⟨"学校、村（居）民委员会和妇联等社会组织及其工作人员，违反本条例第二十三条规定，未向公安机关报案，造成严重后果的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_3bca8d2c5830_36 (e : Evidence) :
    inspectCase check_3bca8d2c5830_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bca8d2c5830_36.situation = .yes ∧ e.responseScope check_3bca8d2c5830_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bca8d2c5830_36.branch e = .yes ∧
    e.record check_3bca8d2c5830_36.branch check_3bca8d2c5830_36.response = .yes :=
  documented_iff check_3bca8d2c5830_36 e
example : tests check_3bca8d2c5830_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第五十一条（节选）　违反本条例第二十八条规定，产生噪声干扰他人正常生活，经劝阻、调节和处理未能制止，持续干扰他人正常生活、工作和学习，或者有其他扰乱公共秩序、妨害社会管理等违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b581e6e7ef0b_51 : Rule :=
  ⟨"违反本条例第二十八条规定，产生噪声干扰他人正常生活，经劝阻、调节和处理未能制止，持续干扰他人正常生活、工作和学习，或者有其他扰乱公共秩序、妨害社会管理等违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_b581e6e7ef0b_51 (e : Evidence) :
    inspectCase check_b581e6e7ef0b_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b581e6e7ef0b_51.situation = .yes ∧ e.responseScope check_b581e6e7ef0b_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b581e6e7ef0b_51.branch e = .yes ∧
    e.record check_b581e6e7ef0b_51.branch check_b581e6e7ef0b_51.response = .yes :=
  documented_iff check_b581e6e7ef0b_51 e
example : tests check_b581e6e7ef0b_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第五十一条（节选）　城市公共交通车辆驾驶人4年内累计2次服务质量信誉考核不合格的，吊销其从业资格证。
明示条件分句·处罚条件及认定核对
-/
def check_92abd2f60118_51 : Rule :=
  ⟨"城市公共交通车辆驾驶人4年内累计2次服务质量信誉考核不合格的", "吊销其从业资格证", .impose⟩
theorem rule_92abd2f60118_51 (e : Evidence) :
    inspectCase check_92abd2f60118_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92abd2f60118_51.situation = .yes ∧ e.responseScope check_92abd2f60118_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92abd2f60118_51.branch e = .yes ∧
    e.record check_92abd2f60118_51.branch check_92abd2f60118_51.response = .yes :=
  documented_iff check_92abd2f60118_51 e
example : tests check_92abd2f60118_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第二十九条（节选）　拒绝、阻碍基本农田管理工作人员依法履行职务的，按照治安管理法律、法规的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_a5f4787c5811_29 : Rule :=
  ⟨"拒绝、阻碍基本农田管理工作人员依法履行职务的", "按照治安管理法律、法规的规定处罚", .refer⟩
theorem rule_a5f4787c5811_29 (e : Evidence) :
    inspectCase check_a5f4787c5811_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5f4787c5811_29.situation = .yes ∧ e.responseScope check_a5f4787c5811_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5f4787c5811_29.branch e = .yes ∧
    e.record check_a5f4787c5811_29.branch check_a5f4787c5811_29.response = .yes :=
  documented_iff check_a5f4787c5811_29 e
example : tests check_a5f4787c5811_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第三十六条（节选）　为学校建设校舍、提供场地、设备、交通工具、食品及其他消费与服务的单位或者个人，或者学校以外的活动组织者造成学生人身伤害事故的，依法承担责任。
明示条件分句·追责前提及认定核对
-/
def check_df810be7c986_36 : Rule :=
  ⟨"为学校建设校舍、提供场地、设备、交通工具、食品及其他消费与服务的单位或者个人，或者学校以外的活动组织者造成学生人身伤害事故的", "依法承担责任", .liability⟩
theorem rule_df810be7c986_36 (e : Evidence) :
    inspectCase check_df810be7c986_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df810be7c986_36.situation = .yes ∧ e.responseScope check_df810be7c986_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df810be7c986_36.branch e = .yes ∧
    e.record check_df810be7c986_36.branch check_df810be7c986_36.response = .yes :=
  documented_iff check_df810be7c986_36 e
example : tests check_df810be7c986_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第三十七条（节选）　因学校教职工实施非职务行为，造成学生人身伤害的，由教职工依法承担相应的责任。
明示条件分句·追责前提及认定核对
-/
def check_df810be7c986_37 : Rule :=
  ⟨"因学校教职工实施非职务行为，造成学生人身伤害的", "由教职工依法承担相应的责任", .liability⟩
theorem rule_df810be7c986_37 (e : Evidence) :
    inspectCase check_df810be7c986_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df810be7c986_37.situation = .yes ∧ e.responseScope check_df810be7c986_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df810be7c986_37.branch e = .yes ∧
    e.record check_df810be7c986_37.branch check_df810be7c986_37.response = .yes :=
  documented_iff check_df810be7c986_37 e
example : tests check_df810be7c986_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第二十六条（节选）　在举行集会、游行、示威过程中，破坏公私财物，或者侵害他人身体造成伤亡的，除依照法律、法规的有关规定予以处罚外，还应当依法承担赔偿责任。
明示条件分句·处罚条件及认定核对
-/
def check_e270f298d61e_26 : Rule :=
  ⟨"在举行集会、游行、示威过程中，破坏公私财物，或者侵害他人身体造成伤亡的", "除依照法律、法规的有关规定予以处罚外，还应当依法承担赔偿责任", .impose⟩
theorem rule_e270f298d61e_26 (e : Evidence) :
    inspectCase check_e270f298d61e_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e270f298d61e_26.situation = .yes ∧ e.responseScope check_e270f298d61e_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e270f298d61e_26.branch e = .yes ∧
    e.record check_e270f298d61e_26.branch check_e270f298d61e_26.response = .yes :=
  documented_iff check_e270f298d61e_26 e
example : tests check_e270f298d61e_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第八十二条（节选）　违反本条例第十九条第一款、第二十一条第一款、第三十一条规定的，由公安、教育、卫生健康等部门按照职责分工责令改正；
明示条件分句·责令事项及前提核对
-/
def check_89d8fa268aac_82 : Rule :=
  ⟨"违反本条例第十九条第一款、第二十一条第一款、第三十一条规定的", "由公安、教育、卫生健康等部门按照职责分工责令改正", .rectify⟩
theorem rule_89d8fa268aac_82 (e : Evidence) :
    inspectCase check_89d8fa268aac_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89d8fa268aac_82.situation = .yes ∧ e.responseScope check_89d8fa268aac_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89d8fa268aac_82.branch e = .yes ∧
    e.record check_89d8fa268aac_82.branch check_89d8fa268aac_82.response = .yes :=
  documented_iff check_89d8fa268aac_82 e
example : tests check_89d8fa268aac_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第二十七条（节选）　殡葬服务单位违反本条例给死者近亲属造成损害的，应当依法赔偿；
明示条件分句·赔偿和致损归属核对
-/
def check_d2ece5196b79_27 : Rule :=
  ⟨"殡葬服务单位违反本条例给死者近亲属造成损害的", "应当依法赔偿", .compensate⟩
theorem rule_d2ece5196b79_27 (e : Evidence) :
    inspectCase check_d2ece5196b79_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2ece5196b79_27.situation = .yes ∧ e.responseScope check_d2ece5196b79_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2ece5196b79_27.branch e = .yes ∧
    e.record check_d2ece5196b79_27.branch check_d2ece5196b79_27.response = .yes :=
  documented_iff check_d2ece5196b79_27 e
example : tests check_d2ece5196b79_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第五十二条（节选）　对违反本条例第二十九条、第三十条、第三十一条、第三十二条、第三十四条、第三十五条、第三十六条、第三十七条规定的，由机场管理机构分别按照有关经营管理、公共交通管理、道路运政管理、道路桥梁管理、绿化管理、市容和环境卫生管理等方面法律、法规和规章的规定实施行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_c16980c9bd82_52 : Rule :=
  ⟨"对违反本条例第二十九条、第三十条、第三十一条、第三十二条、第三十四条、第三十五条、第三十六条、第三十七条规定的", "由机场管理机构分别按照有关经营管理、公共交通管理、道路运政管理、道路桥梁管理、绿化管理、市容和环境卫生管理等方面法律、法规和规章的规定实施行政处罚", .impose⟩
theorem rule_c16980c9bd82_52 (e : Evidence) :
    inspectCase check_c16980c9bd82_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c16980c9bd82_52.situation = .yes ∧ e.responseScope check_c16980c9bd82_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c16980c9bd82_52.branch e = .yes ∧
    e.record check_c16980c9bd82_52.branch check_c16980c9bd82_52.response = .yes :=
  documented_iff check_c16980c9bd82_52 e
example : tests check_c16980c9bd82_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第二十四条（节选）　拒绝、阻碍执法人员依法执行公务，或者侮辱、威胁、殴打执法人员的，由公安机关依照治安管理处罚的有关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_75633743746a_24 : Rule :=
  ⟨"拒绝、阻碍执法人员依法执行公务，或者侮辱、威胁、殴打执法人员的", "由公安机关依照治安管理处罚的有关规定予以处罚", .impose⟩
theorem rule_75633743746a_24 (e : Evidence) :
    inspectCase check_75633743746a_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75633743746a_24.situation = .yes ∧ e.responseScope check_75633743746a_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75633743746a_24.branch e = .yes ∧
    e.record check_75633743746a_24.branch check_75633743746a_24.response = .yes :=
  documented_iff check_75633743746a_24 e
example : tests check_75633743746a_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第二十五条（节选）　生态环境主管部门或者其他负有生态环境保护监督管理职责的部门在查处生态环境违法案件时，发现涉嫌治安管理违法的，应当在作出行政处罚决定后及时将案件移送公安机关依法处理。
明示条件分句·处罚条件及认定核对
-/
def check_99ecb89ee271_25 : Rule :=
  ⟨"生态环境主管部门或者其他负有生态环境保护监督管理职责的部门在查处生态环境违法案件时，发现涉嫌治安管理违法的", "应当在作出行政处罚决定后及时将案件移送公安机关依法处理", .impose⟩
theorem rule_99ecb89ee271_25 (e : Evidence) :
    inspectCase check_99ecb89ee271_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99ecb89ee271_25.situation = .yes ∧ e.responseScope check_99ecb89ee271_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99ecb89ee271_25.branch e = .yes ∧
    e.record check_99ecb89ee271_25.branch check_99ecb89ee271_25.response = .yes :=
  documented_iff check_99ecb89ee271_25 e
example : tests check_99ecb89ee271_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第四十一条（节选）　违反本条例规定，破坏、损毁、涂污、侵占或者歪曲、丑化、亵渎、否定红色资源的，由有关主管部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_de3c6091d0b1_41 : Rule :=
  ⟨"违反本条例规定，破坏、损毁、涂污、侵占或者歪曲、丑化、亵渎、否定红色资源的", "由有关主管部门责令改正", .rectify⟩
theorem rule_de3c6091d0b1_41 (e : Evidence) :
    inspectCase check_de3c6091d0b1_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_de3c6091d0b1_41.situation = .yes ∧ e.responseScope check_de3c6091d0b1_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_de3c6091d0b1_41.branch e = .yes ∧
    e.record check_de3c6091d0b1_41.branch check_de3c6091d0b1_41.response = .yes :=
  documented_iff check_de3c6091d0b1_41 e
example : tests check_de3c6091d0b1_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第五十四条（节选）　违反本条例规定，固定资产投资项目建设单位开工建设不符合强制性节能标准的项目或者将该项目投入生产、使用的，由县级以上人民政府节能主管部门责令停止建设或者停止生产、使用，限期改造；
明示条件分句·责令事项及前提核对
-/
def check_ff441e9bcb99_54 : Rule :=
  ⟨"违反本条例规定，固定资产投资项目建设单位开工建设不符合强制性节能标准的项目或者将该项目投入生产、使用的", "由县级以上人民政府节能主管部门责令停止建设或者停止生产、使用，限期改造", .rectify⟩
theorem rule_ff441e9bcb99_54 (e : Evidence) :
    inspectCase check_ff441e9bcb99_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff441e9bcb99_54.situation = .yes ∧ e.responseScope check_ff441e9bcb99_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff441e9bcb99_54.branch e = .yes ∧
    e.record check_ff441e9bcb99_54.branch check_ff441e9bcb99_54.response = .yes :=
  documented_iff check_ff441e9bcb99_54 e
example : tests check_ff441e9bcb99_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第五十条（节选）　参加机动车交通事故责任强制保险的机动车，发生交通事故造成本车人员、被保险人以外的受害人人身伤亡或者财产损失的，由承保的保险公司在机动车交通事故责任强制保险责任限额内赔偿；
明示条件分句·赔偿和致损归属核对
-/
def check_38af5d638033_50 : Rule :=
  ⟨"参加机动车交通事故责任强制保险的机动车，发生交通事故造成本车人员、被保险人以外的受害人人身伤亡或者财产损失的", "由承保的保险公司在机动车交通事故责任强制保险责任限额内赔偿", .compensate⟩
theorem rule_38af5d638033_50 (e : Evidence) :
    inspectCase check_38af5d638033_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_50.situation = .yes ∧ e.responseScope check_38af5d638033_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_50.branch e = .yes ∧
    e.record check_38af5d638033_50.branch check_38af5d638033_50.response = .yes :=
  documented_iff check_38af5d638033_50 e
example : tests check_38af5d638033_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第五十二条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_38af5d638033_52 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的", "由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_38af5d638033_52 (e : Evidence) :
    inspectCase check_38af5d638033_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_52.situation = .yes ∧ e.responseScope check_38af5d638033_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_52.branch e = .yes ∧
    e.record check_38af5d638033_52.branch check_38af5d638033_52.response = .yes :=
  documented_iff check_38af5d638033_52 e
example : tests check_38af5d638033_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第六十条（节选）　对不出具省财政部门统一制发的代收交通违法罚款专用票据的，当事人有权拒绝缴纳罚款，并可以向有关部门举报。
明示条件分句·处罚条件及认定核对
-/
def check_38af5d638033_60 : Rule :=
  ⟨"对不出具省财政部门统一制发的代收交通违法罚款专用票据的", "当事人有权拒绝缴纳罚款，并可以向有关部门举报", .impose⟩
theorem rule_38af5d638033_60 (e : Evidence) :
    inspectCase check_38af5d638033_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_60.situation = .yes ∧ e.responseScope check_38af5d638033_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_60.branch e = .yes ∧
    e.record check_38af5d638033_60.branch check_38af5d638033_60.response = .yes :=
  documented_iff check_38af5d638033_60 e
example : tests check_38af5d638033_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第六十八条（节选）　违反本条例第二十五条规定的，给予警告，责令改正。
明示条件分句·处罚条件及认定核对
-/
def check_38af5d638033_68 : Rule :=
  ⟨"违反本条例第二十五条规定的", "给予警告，责令改正", .impose⟩
theorem rule_38af5d638033_68 (e : Evidence) :
    inspectCase check_38af5d638033_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_68.situation = .yes ∧ e.responseScope check_38af5d638033_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_68.branch e = .yes ∧
    e.record check_38af5d638033_68.branch check_38af5d638033_68.response = .yes :=
  documented_iff check_38af5d638033_68 e
example : tests check_38af5d638033_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第七十三条（节选）　违反本条例第三十五条、第三十六条规定的，对行人、乘车人给予警告，责令改正。
明示条件分句·处罚条件及认定核对
-/
def check_38af5d638033_73 : Rule :=
  ⟨"违反本条例第三十五条、第三十六条规定的", "对行人、乘车人给予警告，责令改正", .impose⟩
theorem rule_38af5d638033_73 (e : Evidence) :
    inspectCase check_38af5d638033_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_73.situation = .yes ∧ e.responseScope check_38af5d638033_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_73.branch e = .yes ∧
    e.record check_38af5d638033_73.branch check_38af5d638033_73.response = .yes :=
  documented_iff check_38af5d638033_73 e
example : tests check_38af5d638033_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第七十六条（节选）　在高等级公路上施工作业未按照规定进行，造成交通事故的，由施工单位及其有关人员承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_38af5d638033_76 : Rule :=
  ⟨"在高等级公路上施工作业未按照规定进行，造成交通事故的", "由施工单位及其有关人员承担相应的法律责任", .liability⟩
theorem rule_38af5d638033_76 (e : Evidence) :
    inspectCase check_38af5d638033_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_76.situation = .yes ∧ e.responseScope check_38af5d638033_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_76.branch e = .yes ∧
    e.record check_38af5d638033_76.branch check_38af5d638033_76.response = .yes :=
  documented_iff check_38af5d638033_76 e
example : tests check_38af5d638033_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第七十七条（节选）　公安机关交通管理部门及其工作人员，在道路交通安全管理工作中，滥用职权、徇私舞弊、玩忽职守的，按照有关法律、法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_38af5d638033_77 : Rule :=
  ⟨"公安机关交通管理部门及其工作人员，在道路交通安全管理工作中，滥用职权、徇私舞弊、玩忽职守的", "按照有关法律、法规的规定处理", .refer⟩
theorem rule_38af5d638033_77 (e : Evidence) :
    inspectCase check_38af5d638033_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38af5d638033_77.situation = .yes ∧ e.responseScope check_38af5d638033_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38af5d638033_77.branch e = .yes ∧
    e.record check_38af5d638033_77.branch check_38af5d638033_77.response = .yes :=
  documented_iff check_38af5d638033_77 e
example : tests check_38af5d638033_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第二十八条（节选）　伪造、变造机动车登记证书、号牌、行驶证、驾驶证的，处以3000元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_7470114e96e0_28 : Rule :=
  ⟨"伪造、变造机动车登记证书、号牌、行驶证、驾驶证的", "处以3000元罚款", .impose⟩
theorem rule_7470114e96e0_28 (e : Evidence) :
    inspectCase check_7470114e96e0_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7470114e96e0_28.situation = .yes ∧ e.responseScope check_7470114e96e0_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7470114e96e0_28.branch e = .yes ∧
    e.record check_7470114e96e0_28.branch check_7470114e96e0_28.response = .yes :=
  documented_iff check_7470114e96e0_28 e
example : tests check_7470114e96e0_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第三十四条（节选）　交通警察徇私舞弊、滥用职权，违反规定罚款的，由公安机关交通管理部门依法给予行政处分，并应当及时退还违反规定收取的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_7470114e96e0_34 : Rule :=
  ⟨"交通警察徇私舞弊、滥用职权，违反规定罚款的", "由公安机关交通管理部门依法给予行政处分，并应当及时退还违反规定收取的罚款", .impose⟩
theorem rule_7470114e96e0_34 (e : Evidence) :
    inspectCase check_7470114e96e0_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7470114e96e0_34.situation = .yes ∧ e.responseScope check_7470114e96e0_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7470114e96e0_34.branch e = .yes ∧
    e.record check_7470114e96e0_34.branch check_7470114e96e0_34.response = .yes :=
  documented_iff check_7470114e96e0_34 e
example : tests check_7470114e96e0_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第四十七条（节选）　违反本条例第三十五条，歪曲、丑化、亵渎、虚构、否定长征历史和长征精神以及相关人物、英雄烈士、事件的，由县级以上人民政府文化和旅游或者退役军人主管部门给予批评教育、责令改正；
明示条件分句·责令事项及前提核对
-/
def check_19b0f537fac5_47 : Rule :=
  ⟨"违反本条例第三十五条，歪曲、丑化、亵渎、虚构、否定长征历史和长征精神以及相关人物、英雄烈士、事件的", "由县级以上人民政府文化和旅游或者退役军人主管部门给予批评教育、责令改正", .rectify⟩
theorem rule_19b0f537fac5_47 (e : Evidence) :
    inspectCase check_19b0f537fac5_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_19b0f537fac5_47.situation = .yes ∧ e.responseScope check_19b0f537fac5_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_19b0f537fac5_47.branch e = .yes ∧
    e.record check_19b0f537fac5_47.branch check_19b0f537fac5_47.response = .yes :=
  documented_iff check_19b0f537fac5_47 e
example : tests check_19b0f537fac5_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第四十八条（节选）　违反本条例第四十六条第一款规定，尚不严重的，由公安机关或者文物所在单位给予警告，可以并处100元以上200元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_19b0f537fac5_48 : Rule :=
  ⟨"违反本条例第四十六条第一款规定，尚不严重的", "由公安机关或者文物所在单位给予警告，可以并处100元以上200元以下罚款", .impose⟩
theorem rule_19b0f537fac5_48 (e : Evidence) :
    inspectCase check_19b0f537fac5_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_19b0f537fac5_48.situation = .yes ∧ e.responseScope check_19b0f537fac5_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_19b0f537fac5_48.branch e = .yes ∧
    e.record check_19b0f537fac5_48.branch check_19b0f537fac5_48.response = .yes :=
  documented_iff check_19b0f537fac5_48 e
example : tests check_19b0f537fac5_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第四十一条（节选）　违反本条例第十六条规定，工程建设方案未依照有关规定履行相关审批手续的，由县级以上人民政府水行政部门责令其停止违法行为，限期补办有关手续；
明示条件分句·责令事项及前提核对
-/
def check_a817a50ad380_41 : Rule :=
  ⟨"违反本条例第十六条规定，工程建设方案未依照有关规定履行相关审批手续的", "由县级以上人民政府水行政部门责令其停止违法行为，限期补办有关手续", .rectify⟩
theorem rule_a817a50ad380_41 (e : Evidence) :
    inspectCase check_a817a50ad380_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a817a50ad380_41.situation = .yes ∧ e.responseScope check_a817a50ad380_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a817a50ad380_41.branch e = .yes ∧
    e.record check_a817a50ad380_41.branch check_a817a50ad380_41.response = .yes :=
  documented_iff check_a817a50ad380_41 e
example : tests check_a817a50ad380_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
