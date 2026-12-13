import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第三十一条（节选）　营利法人以其教育、医疗卫生、养老等性质的建设用地使用权及房屋所有权等不动产权利设立抵押权，已办理国有建设用地使用权或者房屋所有权首次登记的，当事人可以申请办理抵押登记。
按条内指引核对完整前件与可选分支
-/
def check_7def60b050f4_31 : Rule :=
  ⟨"营利法人以其教育、医疗卫生、养老等性质的建设用地使用权及房屋所有权等不动产权利设立抵押权，已办理国有建设用地使用权或者房屋所有权首次登记的", "当事人可以申请办理抵押登记", .option⟩
theorem rule_7def60b050f4_31 (e : Evidence) :
    applyRule check_7def60b050f4_31 e = result check_7def60b050f4_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7def60b050f4_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7def60b050f4_31.response = .yes :=
  triggered_iff check_7def60b050f4_31 e
example : tests check_7def60b050f4_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第二十条（节选）　有关法律、法规规定生产经营单位应当配备的专职安全生产管理人员数量高于本条例规定的，适用其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_bf01e52da037_20 : Rule :=
  ⟨"有关法律、法规规定生产经营单位应当配备的专职安全生产管理人员数量高于本条例规定的", "适用其规定", .referral⟩
theorem rule_bf01e52da037_20 (e : Evidence) :
    applyRule check_bf01e52da037_20 e = result check_bf01e52da037_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf01e52da037_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf01e52da037_20.response = .yes :=
  triggered_iff check_bf01e52da037_20 e
example : tests check_bf01e52da037_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第四十七条（节选）　快递企业及其从业人员违反本条例第二十五条第二款、第二十六条规定，出售、泄露或者非法使用在服务过程中获得的用户个人信息的，在为用户提供快递服务前未尽告知义务的，或者在处理用户个人信息时未采取相关保护措施的，由履行个人信息保护职责的部门依照《中华人民共和国个人信息保护法》予以处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_66dcc5a3f5d9_47 : Rule :=
  ⟨"快递企业及其从业人员违反本条例第二十五条第二款、第二十六条规定，出售、泄露或者非法使用在服务过程中获得的用户个人信息的，在为用户提供快递服务前未尽告知义务的，或者在处理用户个人信息时未采取相关保护措施的", "由履行个人信息保护职责的部门依照《中华人民共和国个人信息保护法》予以处罚", .assignment⟩
theorem rule_66dcc5a3f5d9_47 (e : Evidence) :
    applyRule check_66dcc5a3f5d9_47 e = result check_66dcc5a3f5d9_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_66dcc5a3f5d9_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_66dcc5a3f5d9_47.response = .yes :=
  triggered_iff check_66dcc5a3f5d9_47 e
example : tests check_66dcc5a3f5d9_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第四十九条（节选）　父母或者其他监护人应当预防和制止未成年人阅读、观看、收听不适宜未成年人的图书、报刊、影视节目、音像制品、网络视频、电子出版物等，对不适宜其单独阅读、观看、收听的，父母或者其他监护人应当陪同并给予指导。
按条内指引核对完整前件与应办分支
-/
def check_d166b0c88325_49 : Rule :=
  ⟨"父母或者其他监护人应当预防和制止未成年人阅读、观看、收听不适宜未成年人的图书、报刊、影视节目、音像制品、网络视频、电子出版物等，对不适宜其单独阅读、观看、收听的", "父母或者其他监护人应当陪同并给予指导", .duty⟩
theorem rule_d166b0c88325_49 (e : Evidence) :
    applyRule check_d166b0c88325_49 e = result check_d166b0c88325_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d166b0c88325_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d166b0c88325_49.response = .yes :=
  triggered_iff check_d166b0c88325_49 e
example : tests check_d166b0c88325_49 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第二十五条（节选）　将应火化的遗体土葬的，在公墓和农村的公益性墓地以外的地方埋葬遗体的，重建新建宗族墓地或者建造寿穴的，在公益性墓地收埋非本地村民的遗体、骨殖、骨灰的，擅自迁坟异地重葬的，由民政部门视情况责令限期起葬火化、迁坟，恢复原状。
按条内指引核对完整前件与指定办理分支
-/
def check_32b2fa54186e_25 : Rule :=
  ⟨"将应火化的遗体土葬的，在公墓和农村的公益性墓地以外的地方埋葬遗体的，重建新建宗族墓地或者建造寿穴的，在公益性墓地收埋非本地村民的遗体、骨殖、骨灰的，擅自迁坟异地重葬的", "由民政部门视情况责令限期起葬火化、迁坟，恢复原状", .assignment⟩
theorem rule_32b2fa54186e_25 (e : Evidence) :
    applyRule check_32b2fa54186e_25 e = result check_32b2fa54186e_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32b2fa54186e_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32b2fa54186e_25.response = .yes :=
  triggered_iff check_32b2fa54186e_25 e
example : tests check_32b2fa54186e_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第五十七条（节选）　违反本条例第二十三条第一款、第二款规定，未经水务行政主管部门对其工程建设方案审查同意或者未按照审查批准的位置、界限，在河道、河涌、湖泊、山塘、水库管理范围内从事工程设施建设活动的，由水务行政主管部门依照《中华人民共和国防洪法》的有关规定进行查处。
按条内指引核对完整前件与指定办理分支
-/
def check_ec3525720597_57 : Rule :=
  ⟨"违反本条例第二十三条第一款、第二款规定，未经水务行政主管部门对其工程建设方案审查同意或者未按照审查批准的位置、界限，在河道、河涌、湖泊、山塘、水库管理范围内从事工程设施建设活动的", "由水务行政主管部门依照《中华人民共和国防洪法》的有关规定进行查处", .assignment⟩
theorem rule_ec3525720597_57 (e : Evidence) :
    applyRule check_ec3525720597_57 e = result check_ec3525720597_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ec3525720597_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ec3525720597_57.response = .yes :=
  triggered_iff check_ec3525720597_57 e
example : tests check_ec3525720597_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第十九条（节选）　饮用水水源保护区内的土地、建筑物、构筑物以及相关设施的所有权人、使用权人、物业管理人发现承租人或者承借人从事直接排放工业废水或者医疗、生活污水等法律法规禁止的生产经营项目和活动的，应当及时向所在地生态环境主管部门报告。
按条内指引核对完整前件与应办分支
-/
def check_3f6dbab5c7fe_19 : Rule :=
  ⟨"饮用水水源保护区内的土地、建筑物、构筑物以及相关设施的所有权人、使用权人、物业管理人发现承租人或者承借人从事直接排放工业废水或者医疗、生活污水等法律法规禁止的生产经营项目和活动的", "应当及时向所在地生态环境主管部门报告", .duty⟩
theorem rule_3f6dbab5c7fe_19 (e : Evidence) :
    applyRule check_3f6dbab5c7fe_19 e = result check_3f6dbab5c7fe_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f6dbab5c7fe_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f6dbab5c7fe_19.response = .yes :=
  triggered_iff check_3f6dbab5c7fe_19 e
example : tests check_3f6dbab5c7fe_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
