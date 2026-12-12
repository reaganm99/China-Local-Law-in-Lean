import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第九条（节选）　常务委员会举行会议，应当在会议召开七日前，将开会日期、建议会议审议的主要事项，通知常务委员会组成人员和列席会议的人员。
日数提前量核对
-/
def check_b7c33371cae0_9 : Rule := ⟨"常务委员会举行会议，", "会议召开", "将开会日期、建议会议审议的主要事项，通知常务委员会组成人员和列席会议的人员", .days, 7, false⟩
theorem rule_b7c33371cae0_9 (e : Evidence) :
    review check_b7c33371cae0_9 e = .met ↔ fulfilled check_b7c33371cae0_9 e :=
  met_iff check_b7c33371cae0_9 e
example : tests check_b7c33371cae0_9 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第三十四条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将报告送交省人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见；
日数提前量核对
-/
def check_b7c33371cae0_34 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院", "常务委员会举行会议的", "由其办事机构将报告送交省人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_b7c33371cae0_34 (e : Evidence) :
    review check_b7c33371cae0_34 e = .met ↔ fulfilled check_b7c33371cae0_34 e :=
  met_iff check_b7c33371cae0_34 e
example : tests check_b7c33371cae0_34 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第四十条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案及其说明发给常务委员会组成人员。
日数提前量核对
-/
def check_5801dd930fe3_40 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案及其说明发给常务委员会组成人员", .days, 7, true⟩
theorem rule_5801dd930fe3_40 (e : Evidence) :
    review check_5801dd930fe3_40 e = .met ↔ fulfilled check_5801dd930fe3_40 e :=
  met_iff check_5801dd930fe3_40 e
example : tests check_5801dd930fe3_40 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第十二条（节选）　需延长勘查期限的，探矿权人应当在勘查许可证有效期届满的30日前，到原发证机关办理延续登记。
日数提前量核对
-/
def check_d758c040305c_12 : Rule := ⟨"需延长勘查期限的，探矿权人", "勘查许可证有效期届满的", "到原发证机关办理延续登记", .days, 30, false⟩
theorem rule_d758c040305c_12 (e : Evidence) :
    review check_d758c040305c_12 e = .met ↔ fulfilled check_d758c040305c_12 e :=
  met_iff check_d758c040305c_12 e
example : tests check_d758c040305c_12 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
