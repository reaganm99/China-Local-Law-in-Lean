import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第二十六条（节选）　常务委员会决定提请省人民代表大会会议审议的地方性法规案，常务委员会办公厅应当在会议举行的一个月前将地方性法规草案发给代表，
月数提前量核对
-/
def check_1760ab9b4aa8_26 : Rule := ⟨"常务委员会决定提请省人民代表大会会议审议的地方性法规案，常务委员会办公厅", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_1760ab9b4aa8_26 (e : Evidence) :
    review check_1760ab9b4aa8_26 e = .met ↔ fulfilled check_1760ab9b4aa8_26 e :=
  met_iff check_1760ab9b4aa8_26 e
example : tests check_1760ab9b4aa8_26 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第三十九条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_1760ab9b4aa8_39 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_1760ab9b4aa8_39 (e : Evidence) :
    review check_1760ab9b4aa8_39 e = .met ↔ fulfilled check_1760ab9b4aa8_39 e :=
  met_iff check_1760ab9b4aa8_39 e
example : tests check_1760ab9b4aa8_39 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第三十五条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将报告送交省人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见；
日数提前量核对
-/
def check_ccd1be703674_35 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院", "常务委员会举行会议的", "由其办事机构将报告送交省人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_ccd1be703674_35 (e : Evidence) :
    review check_ccd1be703674_35 e = .met ↔ fulfilled check_ccd1be703674_35 e :=
  met_iff check_ccd1be703674_35 e
example : tests check_ccd1be703674_35 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第二十条（节选）　平等协商双方应当在平等协商会议召开的七日前，将拟协商的事项和参加协商代表名单通知对方。
日数提前量核对
-/
def check_88b13df21348_20 : Rule := ⟨"平等协商双方", "平等协商会议召开的", "将拟协商的事项和参加协商代表名单通知对方", .days, 7, false⟩
theorem rule_88b13df21348_20 (e : Evidence) :
    review check_88b13df21348_20 e = .met ↔ fulfilled check_88b13df21348_20 e :=
  met_iff check_88b13df21348_20 e
example : tests check_88b13df21348_20 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
