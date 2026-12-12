import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第二十六条（节选）　承办单位在办理代表建议、批评和意见过程中，应当密切与代表联系，通过电话、走访、座谈、邀请视察等方式，充分听取和征求代表对办理工作的意见和要求。
期间履责分支核对
-/
def check_f8b6c7fc22d6_26 : Rule := ⟨"承办单位在办理代表建议、批评和意见过程中", .during, "", .duty, "密切与代表联系，通过电话、走访、座谈、邀请视察等方式，充分听取和征求代表对办理工作的意见和要求"⟩
theorem rule_f8b6c7fc22d6_26 (e : Evidence) :
    favorable (review check_f8b6c7fc22d6_26 e) ↔ supported check_f8b6c7fc22d6_26 e :=
  review_iff check_f8b6c7fc22d6_26 e
example : tests check_f8b6c7fc22d6_26 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第十七条（节选）　用人单位实行计件工资制的，安排劳动者在完成计件定额任务后延长劳动时间或者安排劳动者在休息日、法定休假日工作的，用人单位应当以计件单价为基数，分别按照本条例第十五条第一项、第二项、第三项规定支付工资报酬。
条件履责分支核对
-/
def check_6a04c9e59538_17 : Rule := ⟨"用人单位实行计件工资制的，安排劳动者在完成计件定额任务后延长劳动时间或者安排劳动者在休息日、法定休假日工作的", .caseFact, "用人单位", .duty, "以计件单价为基数，分别按照本条例第十五条第一项、第二项、第三项规定支付工资报酬"⟩
theorem rule_6a04c9e59538_17 (e : Evidence) :
    favorable (review check_6a04c9e59538_17 e) ↔ supported check_6a04c9e59538_17 e :=
  review_iff check_6a04c9e59538_17 e
example : tests check_6a04c9e59538_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第十九条（节选）　经劳动和社会保障行政部门批准实行不定时工作制的劳动者，用人单位安排其在法定休假日工作的，应当按照本条例第十五条第三项规定支付工资报酬。
条件履责分支核对
-/
def check_6a04c9e59538_19 : Rule := ⟨"经劳动和社会保障行政部门批准实行不定时工作制的劳动者，用人单位安排其在法定休假日工作的", .caseFact, "", .duty, "按照本条例第十五条第三项规定支付工资报酬"⟩
theorem rule_6a04c9e59538_19 (e : Evidence) :
    favorable (review check_6a04c9e59538_19 e) ↔ supported check_6a04c9e59538_19 e :=
  review_iff check_6a04c9e59538_19 e
example : tests check_6a04c9e59538_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第四十三条（节选）　确需改建、扩建或者改变使用功能的，应当按照本条例第二十八条、第三十条的规定重新申办规划许可。
条件履责分支核对
-/
def check_480b70ef33e5_43 : Rule := ⟨"确需改建、扩建或者改变使用功能的", .caseFact, "", .duty, "按照本条例第二十八条、第三十条的规定重新申办规划许可"⟩
theorem rule_480b70ef33e5_43 (e : Evidence) :
    favorable (review check_480b70ef33e5_43 e) ↔ supported check_480b70ef33e5_43 e :=
  review_iff check_480b70ef33e5_43 e
example : tests check_480b70ef33e5_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第二十六条（节选）　从事车辆清洗、修理以及废品收购和废弃物收集、运输作业的，应当保持经营场所周围环境卫生整洁，采取措施防止污水外流或者废弃物向外散落。
条件履责分支核对
-/
def check_d60bbb56fa37_26 : Rule := ⟨"从事车辆清洗、修理以及废品收购和废弃物收集、运输作业的", .caseFact, "", .duty, "保持经营场所周围环境卫生整洁，采取措施防止污水外流或者废弃物向外散落"⟩
theorem rule_d60bbb56fa37_26 (e : Evidence) :
    favorable (review check_d60bbb56fa37_26 e) ↔ supported check_d60bbb56fa37_26 e :=
  review_iff check_d60bbb56fa37_26 e
example : tests check_d60bbb56fa37_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第三十八条（节选）　因前二款规定的情形，对有关单位或者个人造成损失的，应当予以适当补偿。
条件履责分支核对
-/
def check_18b1a9e58074_38 : Rule := ⟨"因前二款规定的情形，对有关单位或者个人造成损失的", .caseFact, "", .duty, "予以适当补偿"⟩
theorem rule_18b1a9e58074_38 (e : Evidence) :
    favorable (review check_18b1a9e58074_38 e) ↔ supported check_18b1a9e58074_38 e :=
  review_iff check_18b1a9e58074_38 e
example : tests check_18b1a9e58074_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第七条（节选）　归侨离、退休后要求来本市落户的，本人或者其配偶原籍为本市或者原由本市迁出，在本市又有居住条件的，可以随带配偶及未成年子女来厦落户。
条件授权分支核对
-/
def check_7d9ddf058f06_7 : Rule := ⟨"归侨离、退休后要求来本市落户的，本人或者其配偶原籍为本市或者原由本市迁出，在本市又有居住条件的", .caseFact, "", .permission, "随带配偶及未成年子女来厦落户"⟩
theorem rule_7d9ddf058f06_7 (e : Evidence) :
    favorable (review check_7d9ddf058f06_7 e) ↔ supported check_7d9ddf058f06_7 e :=
  review_iff check_7d9ddf058f06_7 e
example : tests check_7d9ddf058f06_7 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第二十五条（节选）　新建、改建或者扩建港口、设施时，建设单位应当按照港口通信、助航、防污染、消防、船舶交通管理等相关要求，建设安全监督配套设施，做到与主体工程同时设计、同时施工、同时投入使用。
当时履责分支核对
-/
def check_476dde04e2fc_25 : Rule := ⟨"新建、改建或者扩建港口、设施时", .atEvent, "建设单位", .duty, "按照港口通信、助航、防污染、消防、船舶交通管理等相关要求，建设安全监督配套设施，做到与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_476dde04e2fc_25 (e : Evidence) :
    favorable (review check_476dde04e2fc_25 e) ↔ supported check_476dde04e2fc_25 e :=
  review_iff check_476dde04e2fc_25 e
example : tests check_476dde04e2fc_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第三十五条（节选）　船舶进出港口和在港内航行，认为有必要护航的，应当采取相应的护航措施。
条件履责分支核对
-/
def check_476dde04e2fc_35 : Rule := ⟨"船舶进出港口和在港内航行，认为有必要护航的", .caseFact, "", .duty, "采取相应的护航措施"⟩
theorem rule_476dde04e2fc_35 (e : Evidence) :
    favorable (review check_476dde04e2fc_35 e) ↔ supported check_476dde04e2fc_35 e :=
  review_iff check_476dde04e2fc_35 e
example : tests check_476dde04e2fc_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第三十七条（节选）　船舶、设施和码头在储存、装卸、运输危险货物时，应当具备安全可靠的设备和条件，遵守关于危险货物管理和运输的规定。
当时履责分支核对
-/
def check_476dde04e2fc_37 : Rule := ⟨"船舶、设施和码头在储存、装卸、运输危险货物时", .atEvent, "", .duty, "具备安全可靠的设备和条件，遵守关于危险货物管理和运输的规定"⟩
theorem rule_476dde04e2fc_37 (e : Evidence) :
    favorable (review check_476dde04e2fc_37 e) ↔ supported check_476dde04e2fc_37 e :=
  review_iff check_476dde04e2fc_37 e
example : tests check_476dde04e2fc_37 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第十三条（节选）　非基本建设使用海域的，在项目进行中和完成后，市海洋行政主管部门应当核查实际用海情况。
事后履责分支核对
-/
def check_f2cb1e6fbf80_13 : Rule := ⟨"非基本建设使用海域的，在项目进行中和完成后", .after, "市海洋行政主管部门", .duty, "核查实际用海情况"⟩
theorem rule_f2cb1e6fbf80_13 (e : Evidence) :
    favorable (review check_f2cb1e6fbf80_13 e) ↔ supported check_f2cb1e6fbf80_13 e :=
  review_iff check_f2cb1e6fbf80_13 e
example : tests check_f2cb1e6fbf80_13 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第二十五条（节选）　海警机构运用倾废船舶管理系统等信息化管理手段，实时追踪倾倒作业船舶轨迹，发现船舶未按照倾倒许可证规定倾倒废弃物的，应当及时依法查处。
条件履责分支核对
-/
def check_e3ad5a99602b_25 : Rule := ⟨"海警机构运用倾废船舶管理系统等信息化管理手段，实时追踪倾倒作业船舶轨迹，发现船舶未按照倾倒许可证规定倾倒废弃物的", .caseFact, "", .duty, "及时依法查处"⟩
theorem rule_e3ad5a99602b_25 (e : Evidence) :
    favorable (review check_e3ad5a99602b_25 e) ↔ supported check_e3ad5a99602b_25 e :=
  review_iff check_e3ad5a99602b_25 e
example : tests check_e3ad5a99602b_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第五条（节选）　市、区人民政府及有关部门在编制区域发展规划、城乡建设规划的过程中，应当进行能源利用情况的分析评价，提出节能对策和措施。
期间履责分支核对
-/
def check_ea9fad361c4a_5 : Rule := ⟨"市、区人民政府及有关部门在编制区域发展规划、城乡建设规划的过程中", .during, "", .duty, "进行能源利用情况的分析评价，提出节能对策和措施"⟩
theorem rule_ea9fad361c4a_5 (e : Evidence) :
    favorable (review check_ea9fad361c4a_5 e) ↔ supported check_ea9fad361c4a_5 e :=
  review_iff check_ea9fad361c4a_5 e
example : tests check_ea9fad361c4a_5 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
