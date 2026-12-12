import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第二十八条（节选）　村民委员会、居民委员会应当予以协助。
村居委员会职责
-/
def check_2f77d31f0e78_28 : Rule := ⟨.committees, "村民委员会、居民委员会", "予以协助", false⟩
theorem rule_2f77d31f0e78_28 (xs : List Entry) :
    review check_2f77d31f0e78_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f77d31f0e78_28 x :=
  witness _ _
example : tests check_2f77d31f0e78_28 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第十三条（节选）　任何单位和个人不得侵占、损坏或者擅自拆除公共体育设施。
普遍禁止
-/
def check_e2642e249346_13 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损坏或者擅自拆除公共体育设施", true⟩
theorem rule_e2642e249346_13 (xs : List Entry) :
    review check_e2642e249346_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2642e249346_13 x :=
  witness _ _
example : tests check_e2642e249346_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当支持基层人民调解委员会以及在乡镇、街道设立的劳动争议调解组织依法履行职责，保障其必要的工作条件。
乡镇和街道职责
-/
def check_e4657d5ccd5d_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持基层人民调解委员会以及在乡镇、街道设立的劳动争议调解组织依法履行职责，保障其必要的工作条件", false⟩
theorem rule_e4657d5ccd5d_5 (xs : List Entry) :
    review check_e4657d5ccd5d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4657d5ccd5d_5 x :=
  witness _ _
example : tests check_e4657d5ccd5d_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第十九条（节选）　任何单位和个人不得瞒报、谎报、阻碍他人报告水污染情况。
普遍禁止
-/
def check_f2d8f4d6441a_19 : Rule := ⟨.publicActors, "任何单位和个人", "瞒报、谎报、阻碍他人报告水污染情况", true⟩
theorem rule_f2d8f4d6441a_19 (xs : List Entry) :
    review check_f2d8f4d6441a_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2d8f4d6441a_19 x :=
  witness _ _
example : tests check_f2d8f4d6441a_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第十一条（节选）　任何单位和个人不得侵占公共汽车客运设施用地。
普遍禁止
-/
def check_d2495461dbe2_11 : Rule := ⟨.publicActors, "任何单位和个人", "侵占公共汽车客运设施用地", true⟩
theorem rule_d2495461dbe2_11 (xs : List Entry) :
    review check_d2495461dbe2_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2495461dbe2_11 x :=
  witness _ _
example : tests check_d2495461dbe2_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第三十五条（节选）　任何单位和个人都应当按照市容和环境卫生主管部门划定的责任区域和规定的时限完成除雪任务。
普遍义务
-/
def check_2f130a0cf90e_35 : Rule := ⟨.publicActors, "任何单位和个人都", "按照市容和环境卫生主管部门划定的责任区域和规定的时限完成除雪任务", false⟩
theorem rule_2f130a0cf90e_35 (xs : List Entry) :
    review check_2f130a0cf90e_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f130a0cf90e_35 x :=
  witness _ _
example : tests check_2f130a0cf90e_35 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第四条（节选）　乡（镇）人民政府和街道办事处应当按照区、县（市）人民政府的要求，做好大气污染防治相关工作。
乡镇和街道职责
-/
def check_98dd6e7f29af_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "按照区、县（市）人民政府的要求，做好大气污染防治相关工作", false⟩
theorem rule_98dd6e7f29af_4 (xs : List Entry) :
    review check_98dd6e7f29af_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98dd6e7f29af_4 x :=
  witness _ _
example : tests check_98dd6e7f29af_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第十二条（节选）　任何组织和个人不得以农村集体经济组织中的女性成员未婚、结婚、离婚、丧偶等理由侵害其上述权利。
普遍禁止
-/
def check_6c9e04c59817_12 : Rule := ⟨.publicActors, "任何组织和个人", "以农村集体经济组织中的女性成员未婚、结婚、离婚、丧偶等理由侵害其上述权利", true⟩
theorem rule_6c9e04c59817_12 (xs : List Entry) :
    review check_6c9e04c59817_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c9e04c59817_12 x :=
  witness _ _
example : tests check_6c9e04c59817_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当加强对本辖区内开展志愿服务活动的指导，在场地等方面提供支持和帮助，协助有关部门做好与志愿服务相关的工作。
乡镇和街道职责
-/
def check_f4a13763b3db_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对本辖区内开展志愿服务活动的指导，在场地等方面提供支持和帮助，协助有关部门做好与志愿服务相关的工作", false⟩
theorem rule_f4a13763b3db_6 (xs : List Entry) :
    review check_f4a13763b3db_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4a13763b3db_6 x :=
  witness _ _
example : tests check_f4a13763b3db_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照市和区、县（市）精神文明建设指导委员会的要求，推进本辖区文明行为促进工作的具体落实。
乡镇和街道职责
-/
def check_4d4d502c67ce_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照市和区、县（市）精神文明建设指导委员会的要求，推进本辖区文明行为促进工作的具体落实", false⟩
theorem rule_4d4d502c67ce_5 (xs : List Entry) :
    review check_4d4d502c67ce_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d4d502c67ce_5 x :=
  witness _ _
example : tests check_4d4d502c67ce_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第二十四条（节选）　任何组织和个人不得擅自公布不属于自己所有的档案。
普遍禁止
-/
def check_f70145dd7620_24 : Rule := ⟨.publicActors, "任何组织和个人", "擅自公布不属于自己所有的档案", true⟩
theorem rule_f70145dd7620_24 (xs : List Entry) :
    review check_f70145dd7620_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f70145dd7620_24 x :=
  witness _ _
example : tests check_f70145dd7620_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当确定人员，协助气象主管机构、民政部门开展气象灾害防御知识宣传、应急联络、信息传递、灾害报告和灾情调查等工作。
乡镇和街道职责
-/
def check_2fdd046dfc54_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定人员，协助气象主管机构、民政部门开展气象灾害防御知识宣传、应急联络、信息传递、灾害报告和灾情调查等工作", false⟩
theorem rule_2fdd046dfc54_4 (xs : List Entry) :
    review check_2fdd046dfc54_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2fdd046dfc54_4 x :=
  witness _ _
example : tests check_2fdd046dfc54_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第二十一条（节选）　任何单位和个人不得损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_f52b376657da_21 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志和隔离防护设施", true⟩
theorem rule_f52b376657da_21 (xs : List Entry) :
    review check_f52b376657da_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f52b376657da_21 x :=
  witness _ _
example : tests check_f52b376657da_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第五十一条（节选）　任何单位和个人不得利用雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾废弃物。
普遍禁止
-/
def check_f52b376657da_51 : Rule := ⟨.publicActors, "任何单位和个人", "利用雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾废弃物", true⟩
theorem rule_f52b376657da_51 (xs : List Entry) :
    review check_f52b376657da_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f52b376657da_51 x :=
  witness _ _
example : tests check_f52b376657da_51 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当依法做好湿地保护相关工作，村民委员会、居民委员会予以协助。
乡镇和街道职责
-/
def check_72b2a6ac4a80_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好湿地保护相关工作，村民委员会、居民委员会予以协助", false⟩
theorem rule_72b2a6ac4a80_5 (xs : List Entry) :
    review check_72b2a6ac4a80_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72b2a6ac4a80_5 x :=
  witness _ _
example : tests check_72b2a6ac4a80_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第十二条（节选）　任何单位和个人不得破坏或者擅自改变湿地保护标志。
普遍禁止
-/
def check_72b2a6ac4a80_12 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者擅自改变湿地保护标志", true⟩
theorem rule_72b2a6ac4a80_12 (xs : List Entry) :
    review check_72b2a6ac4a80_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72b2a6ac4a80_12 x :=
  witness _ _
example : tests check_72b2a6ac4a80_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第十二条（节选）　任何单位或者个人都不得违反规划建设瓶组站、天然气的供应站、气化站等非管道燃气供气设施。
普遍禁止
-/
def check_0c4013472330_12 : Rule := ⟨.publicActors, "任何单位或者个人都", "违反规划建设瓶组站、天然气的供应站、气化站等非管道燃气供气设施", true⟩
theorem rule_0c4013472330_12 (xs : List Entry) :
    review check_0c4013472330_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c4013472330_12 x :=
  witness _ _
example : tests check_0c4013472330_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第三十七条（节选）　任何单位或者个人都不得阻挠、干扰。
普遍禁止
-/
def check_0c4013472330_37 : Rule := ⟨.publicActors, "任何单位或者个人都", "阻挠、干扰", true⟩
theorem rule_0c4013472330_37 (xs : List Entry) :
    review check_0c4013472330_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c4013472330_37 x :=
  witness _ _
example : tests check_0c4013472330_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第五条（节选）　居（村）民委员会应当协助街道办事处、乡镇人民政府做好与物业管理有关的工作。
村居委员会职责
-/
def check_81d0ef21968e_5 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、乡镇人民政府做好与物业管理有关的工作", false⟩
theorem rule_81d0ef21968e_5 (xs : List Entry) :
    review check_81d0ef21968e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81d0ef21968e_5 x :=
  witness _ _
example : tests check_81d0ef21968e_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第十八条（节选）　任何单位或者个人都不得采用拆除电梯安全保护装置、短接安全回路等危险方式、方法，危害电梯安全运行。
普遍禁止
-/
def check_14b30ad9922a_18 : Rule := ⟨.publicActors, "任何单位或者个人都", "采用拆除电梯安全保护装置、短接安全回路等危险方式、方法，危害电梯安全运行", true⟩
theorem rule_14b30ad9922a_18 (xs : List Entry) :
    review check_14b30ad9922a_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14b30ad9922a_18 x :=
  witness _ _
example : tests check_14b30ad9922a_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
