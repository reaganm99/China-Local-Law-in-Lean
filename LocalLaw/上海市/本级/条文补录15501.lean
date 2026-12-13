import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第五十五条（节选）　违反本条例规定的行为，《中华人民共和国中医药法》和有关法律、行政法规已有处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_081afdb5775d_55 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国中医药法》和有关法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_081afdb5775d_55 (e : Evidence) :
    inspectCase check_081afdb5775d_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_081afdb5775d_55.situation = .yes ∧ e.responseScope check_081afdb5775d_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_081afdb5775d_55.branch e = .yes ∧
    e.record check_081afdb5775d_55.branch check_081afdb5775d_55.response = .yes :=
  documented_iff check_081afdb5775d_55 e
example : tests check_081afdb5775d_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第十四条（节选）　依照本规定应当向市人大常委会报告的重大事项，有关国家机关未按要求报告的，市人大常委会应当责令限期报告。
明示条件分句·责令事项及前提核对
-/
def check_d5224918ca12_14 : Rule :=
  ⟨"依照本规定应当向市人大常委会报告的重大事项，有关国家机关未按要求报告的", "市人大常委会应当责令限期报告", .rectify⟩
theorem rule_d5224918ca12_14 (e : Evidence) :
    inspectCase check_d5224918ca12_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5224918ca12_14.situation = .yes ∧ e.responseScope check_d5224918ca12_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5224918ca12_14.branch e = .yes ∧
    e.record check_d5224918ca12_14.branch check_d5224918ca12_14.response = .yes :=
  documented_iff check_d5224918ca12_14 e
example : tests check_d5224918ca12_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第三十八条（节选）　价格监督检查人员滥用职权、徇私舞弊、贪污受贿、玩忽职守、泄露国家价格机密或者经营者的技术秘密、商业秘密的，依照国家有关规定给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_af5ba4684db7_38 : Rule :=
  ⟨"价格监督检查人员滥用职权、徇私舞弊、贪污受贿、玩忽职守、泄露国家价格机密或者经营者的技术秘密、商业秘密的", "依照国家有关规定给予行政处分", .discipline⟩
theorem rule_af5ba4684db7_38 (e : Evidence) :
    inspectCase check_af5ba4684db7_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af5ba4684db7_38.situation = .yes ∧ e.responseScope check_af5ba4684db7_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af5ba4684db7_38.branch e = .yes ∧
    e.record check_af5ba4684db7_38.branch check_af5ba4684db7_38.response = .yes :=
  documented_iff check_af5ba4684db7_38 e
example : tests check_af5ba4684db7_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第十七条（节选）　单位不依法办理住房公积金缴存登记，不为本单位职工办理住房公积金账户设立手续，逾期不依法缴存住房公积金，或者少缴住房公积金的，由市公积金管理中心依照国务院《住房公积金管理条例》的规定予以处理。
明示条件分句·处理依据转引核对
-/
def check_0ef1299d72aa_17 : Rule :=
  ⟨"单位不依法办理住房公积金缴存登记，不为本单位职工办理住房公积金账户设立手续，逾期不依法缴存住房公积金，或者少缴住房公积金的", "由市公积金管理中心依照国务院《住房公积金管理条例》的规定予以处理", .refer⟩
theorem rule_0ef1299d72aa_17 (e : Evidence) :
    inspectCase check_0ef1299d72aa_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ef1299d72aa_17.situation = .yes ∧ e.responseScope check_0ef1299d72aa_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ef1299d72aa_17.branch e = .yes ∧
    e.record check_0ef1299d72aa_17.branch check_0ef1299d72aa_17.response = .yes :=
  documented_iff check_0ef1299d72aa_17 e
example : tests check_0ef1299d72aa_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第四十六条（节选）　乘客违反第二十五条第二款，造成车辆损失的，应当予以赔偿；
明示条件分句·赔偿和致损归属核对
-/
def check_b73823c17155_46 : Rule :=
  ⟨"乘客违反第二十五条第二款，造成车辆损失的", "应当予以赔偿", .compensate⟩
theorem rule_b73823c17155_46 (e : Evidence) :
    inspectCase check_b73823c17155_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b73823c17155_46.situation = .yes ∧ e.responseScope check_b73823c17155_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b73823c17155_46.branch e = .yes ∧
    e.record check_b73823c17155_46.branch check_b73823c17155_46.response = .yes :=
  documented_iff check_b73823c17155_46 e
example : tests check_b73823c17155_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第九十一条（节选）　违反本条例第四十四条第三款规定，在用机动车车主或者驾驶人员，以及在航机动船经营人员或者船员拒绝、阻挠公安交通、海事或者生态环境部门对机动车和机动船排气污染监督抽测的，由公安交通、海事或者生态环境部门依照有关法律、法规处理。
明示条件分句·处理依据转引核对
-/
def check_8cf39f0bccc5_91 : Rule :=
  ⟨"违反本条例第四十四条第三款规定，在用机动车车主或者驾驶人员，以及在航机动船经营人员或者船员拒绝、阻挠公安交通、海事或者生态环境部门对机动车和机动船排气污染监督抽测的", "由公安交通、海事或者生态环境部门依照有关法律、法规处理", .refer⟩
theorem rule_8cf39f0bccc5_91 (e : Evidence) :
    inspectCase check_8cf39f0bccc5_91 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cf39f0bccc5_91.situation = .yes ∧ e.responseScope check_8cf39f0bccc5_91.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cf39f0bccc5_91.branch e = .yes ∧
    e.record check_8cf39f0bccc5_91.branch check_8cf39f0bccc5_91.response = .yes :=
  documented_iff check_8cf39f0bccc5_91 e
example : tests check_8cf39f0bccc5_91 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第九十三条（节选）　违反本条例第四十六条规定，污染物排放超过规定标准无法修复的在用机动车上路行驶的，公安交通管理部门应当依照有关规定予以收缴、强制报废，并对机动车驾驶人依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_8cf39f0bccc5_93 : Rule :=
  ⟨"违反本条例第四十六条规定，污染物排放超过规定标准无法修复的在用机动车上路行驶的", "公安交通管理部门应当依照有关规定予以收缴、强制报废，并对机动车驾驶人依法予以处罚", .impose⟩
theorem rule_8cf39f0bccc5_93 (e : Evidence) :
    inspectCase check_8cf39f0bccc5_93 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cf39f0bccc5_93.situation = .yes ∧ e.responseScope check_8cf39f0bccc5_93.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cf39f0bccc5_93.branch e = .yes ∧
    e.record check_8cf39f0bccc5_93.branch check_8cf39f0bccc5_93.response = .yes :=
  documented_iff check_8cf39f0bccc5_93 e
example : tests check_8cf39f0bccc5_93 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第一百零二条（节选）　企事业单位和其他生产经营者违反本条例，除第二十九条、第三十三条、第六十二条规定的情形外，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
明示条件分句·处罚条件及认定核对
-/
def check_8cf39f0bccc5_102 : Rule :=
  ⟨"企事业单位和其他生产经营者违反本条例，除第二十九条、第三十三条、第六十二条规定的情形外，受到罚款处罚，被责令改正，拒不改正的", "依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚", .impose⟩
theorem rule_8cf39f0bccc5_102 (e : Evidence) :
    inspectCase check_8cf39f0bccc5_102 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cf39f0bccc5_102.situation = .yes ∧ e.responseScope check_8cf39f0bccc5_102.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cf39f0bccc5_102.branch e = .yes ∧
    e.record check_8cf39f0bccc5_102.branch check_8cf39f0bccc5_102.response = .yes :=
  documented_iff check_8cf39f0bccc5_102 e
example : tests check_8cf39f0bccc5_102 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第五十一条（节选）　农民专业合作社及其管理人员采取弄虚作假、隐瞒真实情况等方式，套取政府扶持项目和资金的，由有关部门追回项目资金，并依法追究相应责任。
明示条件分句·追责前提及认定核对
-/
def check_e04cbaf9dbe2_51 : Rule :=
  ⟨"农民专业合作社及其管理人员采取弄虚作假、隐瞒真实情况等方式，套取政府扶持项目和资金的", "由有关部门追回项目资金，并依法追究相应责任", .liability⟩
theorem rule_e04cbaf9dbe2_51 (e : Evidence) :
    inspectCase check_e04cbaf9dbe2_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e04cbaf9dbe2_51.situation = .yes ∧ e.responseScope check_e04cbaf9dbe2_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e04cbaf9dbe2_51.branch e = .yes ∧
    e.record check_e04cbaf9dbe2_51.branch check_e04cbaf9dbe2_51.response = .yes :=
  documented_iff check_e04cbaf9dbe2_51 e
example : tests check_e04cbaf9dbe2_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第四十二条（节选）　审计机关聘请的专业人员在参加审计工作中有徇私舞弊或者故意隐瞒审计发现的重要问题、泄露国家秘密、利用所掌握的商业秘密谋取私利等行为的，依法追究责任。
明示条件分句·追责前提及认定核对
-/
def check_6bc15019d46f_42 : Rule :=
  ⟨"审计机关聘请的专业人员在参加审计工作中有徇私舞弊或者故意隐瞒审计发现的重要问题、泄露国家秘密、利用所掌握的商业秘密谋取私利等行为的", "依法追究责任", .liability⟩
theorem rule_6bc15019d46f_42 (e : Evidence) :
    inspectCase check_6bc15019d46f_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bc15019d46f_42.situation = .yes ∧ e.responseScope check_6bc15019d46f_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bc15019d46f_42.branch e = .yes ∧
    e.record check_6bc15019d46f_42.branch check_6bc15019d46f_42.response = .yes :=
  documented_iff check_6bc15019d46f_42 e
example : tests check_6bc15019d46f_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第五十三条（节选）　有关单位和个人有违反本条例规定行为的，除依法追究相应法律责任外，相关部门还应当按照规定，将相关信息向本市公共信用信息服务平台归集，并依法采取惩戒措施。
明示条件分句·追责前提及认定核对
-/
def check_104aa92e6ec7_53 : Rule :=
  ⟨"有关单位和个人有违反本条例规定行为的", "除依法追究相应法律责任外，相关部门还应当按照规定，将相关信息向本市公共信用信息服务平台归集，并依法采取惩戒措施", .liability⟩
theorem rule_104aa92e6ec7_53 (e : Evidence) :
    inspectCase check_104aa92e6ec7_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_104aa92e6ec7_53.situation = .yes ∧ e.responseScope check_104aa92e6ec7_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_104aa92e6ec7_53.branch e = .yes ∧
    e.record check_104aa92e6ec7_53.branch check_104aa92e6ec7_53.response = .yes :=
  documented_iff check_104aa92e6ec7_53 e
example : tests check_104aa92e6ec7_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第四十二条（节选）　违反本条例规定，应当予以处分、处罚而有关部门未予处分、处罚的，市和区、县人民政府征兵办公室可以制发建议书，督促有关部门依法实施处分、处罚。
明示条件分句·处罚条件及认定核对
-/
def check_881baf7c18cf_42 : Rule :=
  ⟨"违反本条例规定，应当予以处分、处罚而有关部门未予处分、处罚的", "市和区、县人民政府征兵办公室可以制发建议书，督促有关部门依法实施处分、处罚", .impose⟩
theorem rule_881baf7c18cf_42 (e : Evidence) :
    inspectCase check_881baf7c18cf_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_881baf7c18cf_42.situation = .yes ∧ e.responseScope check_881baf7c18cf_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_881baf7c18cf_42.branch e = .yes ∧
    e.record check_881baf7c18cf_42.branch check_881baf7c18cf_42.response = .yes :=
  documented_iff check_881baf7c18cf_42 e
example : tests check_881baf7c18cf_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市新建住宅交付使用许可规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1
原文节选
第十条（节选）　市房屋行政管理部门或者区房屋行政管理部门违反本规定第六条、第八条规定，不依法颁发新建住宅交付使用许可证，或者接到对违反本规定行为的举报不依法及时调查处理的，应当承担行政责任；
明示条件分句·追责前提及认定核对
-/
def check_9f837567d3ad_10 : Rule :=
  ⟨"市房屋行政管理部门或者区房屋行政管理部门违反本规定第六条、第八条规定，不依法颁发新建住宅交付使用许可证，或者接到对违反本规定行为的举报不依法及时调查处理的", "应当承担行政责任", .liability⟩
theorem rule_9f837567d3ad_10 (e : Evidence) :
    inspectCase check_9f837567d3ad_10 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9f837567d3ad_10.situation = .yes ∧ e.responseScope check_9f837567d3ad_10.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9f837567d3ad_10.branch e = .yes ∧
    e.record check_9f837567d3ad_10.branch check_9f837567d3ad_10.response = .yes :=
  documented_iff check_9f837567d3ad_10 e
example : tests check_9f837567d3ad_10 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第七十五条（节选）　违规占用无障碍停车位拒不驶离或者强行停车，扰乱停车场公共秩序的，由公安机关责令改正，依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_8ffd735b1987_75 : Rule :=
  ⟨"违规占用无障碍停车位拒不驶离或者强行停车，扰乱停车场公共秩序的", "由公安机关责令改正，依法予以处罚", .impose⟩
theorem rule_8ffd735b1987_75 (e : Evidence) :
    inspectCase check_8ffd735b1987_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8ffd735b1987_75.situation = .yes ∧ e.responseScope check_8ffd735b1987_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8ffd735b1987_75.branch e = .yes ∧
    e.record check_8ffd735b1987_75.branch check_8ffd735b1987_75.response = .yes :=
  documented_iff check_8ffd735b1987_75 e
example : tests check_8ffd735b1987_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第四十九条（节选）　从事母婴保健工作的人员违反本条例规定，出具有关虚假医学证明或者进行胎儿性别鉴定的，由医疗保健机构或者卫生行政部门给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_014077948906_49 : Rule :=
  ⟨"从事母婴保健工作的人员违反本条例规定，出具有关虚假医学证明或者进行胎儿性别鉴定的", "由医疗保健机构或者卫生行政部门给予行政处分", .discipline⟩
theorem rule_014077948906_49 (e : Evidence) :
    inspectCase check_014077948906_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_014077948906_49.situation = .yes ∧ e.responseScope check_014077948906_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_014077948906_49.branch e = .yes ∧
    e.record check_014077948906_49.branch check_014077948906_49.response = .yes :=
  documented_iff check_014077948906_49 e
example : tests check_014077948906_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第四十五条（节选）　对违反本条例规定的行为，除本条例已规定处罚的外，其他有关法律规定应当予以处罚的，由有关部门依法予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_aca421d320bd_45 : Rule :=
  ⟨"对违反本条例规定的行为，除本条例已规定处罚的外，其他有关法律规定应当予以处罚的", "由有关部门依法予以处罚", .impose⟩
theorem rule_aca421d320bd_45 (e : Evidence) :
    inspectCase check_aca421d320bd_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aca421d320bd_45.situation = .yes ∧ e.responseScope check_aca421d320bd_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aca421d320bd_45.branch e = .yes ∧
    e.record check_aca421d320bd_45.branch check_aca421d320bd_45.response = .yes :=
  documented_iff check_aca421d320bd_45 e
example : tests check_aca421d320bd_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第八十一条（节选）　有关单位和个人有违反本条例规定行为的，除依法追究相应法律责任外，相关部门还应当按照规定，将相关信息向本市公共信用信息服务平台归集，并依法采取惩戒措施。
明示条件分句·追责前提及认定核对
-/
def check_f4f5dee5a30b_81 : Rule :=
  ⟨"有关单位和个人有违反本条例规定行为的", "除依法追究相应法律责任外，相关部门还应当按照规定，将相关信息向本市公共信用信息服务平台归集，并依法采取惩戒措施", .liability⟩
theorem rule_f4f5dee5a30b_81 (e : Evidence) :
    inspectCase check_f4f5dee5a30b_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f4f5dee5a30b_81.situation = .yes ∧ e.responseScope check_f4f5dee5a30b_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f4f5dee5a30b_81.branch e = .yes ∧
    e.record check_f4f5dee5a30b_81.branch check_f4f5dee5a30b_81.response = .yes :=
  documented_iff check_f4f5dee5a30b_81 e
example : tests check_f4f5dee5a30b_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第二十二条（节选）　违反本条例第七条第一款规定，未按照规定登记并报送从业人员信息的，由公安机关责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_645beb1a974f_22 : Rule :=
  ⟨"违反本条例第七条第一款规定，未按照规定登记并报送从业人员信息的", "由公安机关责令限期改正", .rectify⟩
theorem rule_645beb1a974f_22 (e : Evidence) :
    inspectCase check_645beb1a974f_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_645beb1a974f_22.situation = .yes ∧ e.responseScope check_645beb1a974f_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_645beb1a974f_22.branch e = .yes ∧
    e.record check_645beb1a974f_22.branch check_645beb1a974f_22.response = .yes :=
  documented_iff check_645beb1a974f_22 e
example : tests check_645beb1a974f_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第二十四条（节选）　违反本条例第十二条第一款规定，未采取有效措施防止场所内发生组织或者胁迫未成年人从事有偿陪侍的，由公安机关处警告或者一千元以上一万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_645beb1a974f_24 : Rule :=
  ⟨"违反本条例第十二条第一款规定，未采取有效措施防止场所内发生组织或者胁迫未成年人从事有偿陪侍的", "由公安机关处警告或者一千元以上一万元以下罚款", .impose⟩
theorem rule_645beb1a974f_24 (e : Evidence) :
    inspectCase check_645beb1a974f_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_645beb1a974f_24.situation = .yes ∧ e.responseScope check_645beb1a974f_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_645beb1a974f_24.branch e = .yes ∧
    e.record check_645beb1a974f_24.branch check_645beb1a974f_24.response = .yes :=
  documented_iff check_645beb1a974f_24 e
example : tests check_645beb1a974f_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第一百条（节选）　排污单位或者个人违反环境法律、法规规定，除依法承担相应的行政责任外，造成环境损害或者生态破坏的，还应当承担相应的生态环境损害赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_5065a928fc91_100 : Rule :=
  ⟨"排污单位或者个人违反环境法律、法规规定，除依法承担相应的行政责任外，造成环境损害或者生态破坏的", "还应当承担相应的生态环境损害赔偿责任", .compensate⟩
theorem rule_5065a928fc91_100 (e : Evidence) :
    inspectCase check_5065a928fc91_100 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5065a928fc91_100.situation = .yes ∧ e.responseScope check_5065a928fc91_100.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5065a928fc91_100.branch e = .yes ∧
    e.record check_5065a928fc91_100.branch check_5065a928fc91_100.response = .yes :=
  documented_iff check_5065a928fc91_100 e
example : tests check_5065a928fc91_100 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第三十八条（节选）　对于不履行或者不正确履行社会治安综合治理职责的，以及存在社会治安重大隐患的地区、单位，由所在地综治委或者系统综治委发限期整改通知书，责令限期整改。
明示条件分句·责令事项及前提核对
-/
def check_b665fd80fd95_38 : Rule :=
  ⟨"对于不履行或者不正确履行社会治安综合治理职责的", "以及存在社会治安重大隐患的地区、单位，由所在地综治委或者系统综治委发限期整改通知书，责令限期整改", .rectify⟩
theorem rule_b665fd80fd95_38 (e : Evidence) :
    inspectCase check_b665fd80fd95_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b665fd80fd95_38.situation = .yes ∧ e.responseScope check_b665fd80fd95_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b665fd80fd95_38.branch e = .yes ∧
    e.record check_b665fd80fd95_38.branch check_b665fd80fd95_38.response = .yes :=
  documented_iff check_b665fd80fd95_38 e
example : tests check_b665fd80fd95_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第四十九条（节选）　违反本条例第三十条第三款，冒用他人证件乘车的，由轨道交通企业处五十元以上五百元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_a0188ff8101d_49 : Rule :=
  ⟨"违反本条例第三十条第三款，冒用他人证件乘车的", "由轨道交通企业处五十元以上五百元以下罚款", .impose⟩
theorem rule_a0188ff8101d_49 (e : Evidence) :
    inspectCase check_a0188ff8101d_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0188ff8101d_49.situation = .yes ∧ e.responseScope check_a0188ff8101d_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0188ff8101d_49.branch e = .yes ∧
    e.record check_a0188ff8101d_49.branch check_a0188ff8101d_49.response = .yes :=
  documented_iff check_a0188ff8101d_49 e
example : tests check_a0188ff8101d_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第五十七条（节选）　实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的，公安机关、人民检察院、人民法院应当予以训诫，并可以通过告诫书、督促监护令、家庭教育指导令等形式责令其接受家庭教育指导，督促其履行监护职责。
明示条件分句·责令事项及前提核对
-/
def check_861079669184_57 : Rule :=
  ⟨"实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的", "公安机关、人民检察院、人民法院应当予以训诫，并可以通过告诫书、督促监护令、家庭教育指导令等形式责令其接受家庭教育指导，督促其履行监护职责", .rectify⟩
theorem rule_861079669184_57 (e : Evidence) :
    inspectCase check_861079669184_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_861079669184_57.situation = .yes ∧ e.responseScope check_861079669184_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_861079669184_57.branch e = .yes ∧
    e.record check_861079669184_57.branch check_861079669184_57.response = .yes :=
  documented_iff check_861079669184_57 e
example : tests check_861079669184_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第三十二条（节选）　违反本条例规定，造成饮用水水源污染的，除依法对违法行为人进行处罚外，生态环境、港口、海事等有关行政管理部门还可以责令违法行为人消除污染；
明示条件分句·处罚条件及认定核对
-/
def check_7cffcf441d6c_32 : Rule :=
  ⟨"违反本条例规定，造成饮用水水源污染的", "除依法对违法行为人进行处罚外，生态环境、港口、海事等有关行政管理部门还可以责令违法行为人消除污染", .impose⟩
theorem rule_7cffcf441d6c_32 (e : Evidence) :
    inspectCase check_7cffcf441d6c_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7cffcf441d6c_32.situation = .yes ∧ e.responseScope check_7cffcf441d6c_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7cffcf441d6c_32.branch e = .yes ∧
    e.record check_7cffcf441d6c_32.branch check_7cffcf441d6c_32.response = .yes :=
  documented_iff check_7cffcf441d6c_32 e
example : tests check_7cffcf441d6c_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
