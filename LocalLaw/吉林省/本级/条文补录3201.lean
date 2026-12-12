import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第八条（节选）　常务委员会举行会议，应当在会议举行七日前，将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员和列席人员；
日数提前量核对
-/
def check_f38deb8c9401_8 : Rule := ⟨"常务委员会举行会议，", "会议举行", "将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员和列席人员", .days, 7, false⟩
theorem rule_f38deb8c9401_8 (e : Evidence) :
    review check_f38deb8c9401_8 e = .met ↔ fulfilled check_f38deb8c9401_8 e :=
  met_iff check_f38deb8c9401_8 e
example : tests check_f38deb8c9401_8 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第十六条（节选）　常务委员会决定提请省人民代表大会会议审议的法规案，应当在会议举行的一个月前将法规草案发给代表，
月数提前量核对
-/
def check_cd18224d19e5_16 : Rule := ⟨"常务委员会决定提请省人民代表大会会议审议的法规案，", "会议举行的", "将法规草案发给代表", .months, 1, false⟩
theorem rule_cd18224d19e5_16 (e : Evidence) :
    review check_cd18224d19e5_16 e = .met ↔ fulfilled check_cd18224d19e5_16 e :=
  met_iff check_cd18224d19e5_16 e
example : tests check_cd18224d19e5_16 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第二十八条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_cd18224d19e5_28 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_cd18224d19e5_28 (e : Evidence) :
    review check_cd18224d19e5_28 e = .met ↔ fulfilled check_cd18224d19e5_28 e :=
  met_iff check_cd18224d19e5_28 e
example : tests check_cd18224d19e5_28 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第十七条（节选）　人民法院缺席审判刑事案件，被告人及其近亲属没有委托辩护人的，人民法院应当在开庭十五日前书面通知所在地同级司法行政部门所属法律援助机构指派律师为其提供辩护。
日数提前量核对
-/
def check_b04da6b8ebff_17 : Rule := ⟨"人民法院缺席审判刑事案件，被告人及其近亲属没有委托辩护人的，人民法院", "开庭", "书面通知所在地同级司法行政部门所属法律援助机构指派律师为其提供辩护", .days, 15, false⟩
theorem rule_b04da6b8ebff_17 (e : Evidence) :
    review check_b04da6b8ebff_17 e = .met ↔ fulfilled check_b04da6b8ebff_17 e :=
  met_iff check_b04da6b8ebff_17 e
example : tests check_b04da6b8ebff_17 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第十八条（节选）　强制医疗案件中的被申请人或者被告人，没有委托诉讼代理人的，人民法院应当在开庭十五日前书面通知所在地同级司法行政部门所属法律援助机构为其提供法律帮助。
日数提前量核对
-/
def check_b04da6b8ebff_18 : Rule := ⟨"强制医疗案件中的被申请人或者被告人，没有委托诉讼代理人的，人民法院", "开庭", "书面通知所在地同级司法行政部门所属法律援助机构为其提供法律帮助", .days, 15, false⟩
theorem rule_b04da6b8ebff_18 (e : Evidence) :
    review check_b04da6b8ebff_18 e = .met ↔ fulfilled check_b04da6b8ebff_18 e :=
  met_iff check_b04da6b8ebff_18 e
example : tests check_b04da6b8ebff_18 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第三十六条（节选）　由人民法院通知辩护的案件，人民法院应当在开庭十五日前将通知辩护公函以及起诉书、判决书、抗诉书、申诉立案通知书等相关法律文书副本或者复印件送交法律援助机构。
日数提前量核对
-/
def check_b04da6b8ebff_36 : Rule := ⟨"由人民法院通知辩护的案件，人民法院", "开庭", "将通知辩护公函以及起诉书、判决书、抗诉书、申诉立案通知书等相关法律文书副本或者复印件送交法律援助机构", .days, 15, false⟩
theorem rule_b04da6b8ebff_36 (e : Evidence) :
    review check_b04da6b8ebff_36 e = .met ↔ fulfilled check_b04da6b8ebff_36 e :=
  met_iff check_b04da6b8ebff_36 e
example : tests check_b04da6b8ebff_36 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
