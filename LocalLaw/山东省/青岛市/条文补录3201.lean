import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第八条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前，将地方性法规草案发给代表。
月数提前量核对
-/
def check_031b63057dbd_8 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_031b63057dbd_8 (e : Evidence) :
    review check_031b63057dbd_8 e = .met ↔ fulfilled check_031b63057dbd_8 e :=
  met_iff check_031b63057dbd_8 e
example : tests check_031b63057dbd_8 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第二十一条（节选）　列入常务委员会会议议程的地方性法规案，应当在会议举行的七日前，将地方性法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_031b63057dbd_21 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，", "会议举行的", "将地方性法规草案发给常务委员会组成人员", .days, 7, false⟩
theorem rule_031b63057dbd_21 (e : Evidence) :
    review check_031b63057dbd_21 e = .met ↔ fulfilled check_031b63057dbd_21 e :=
  met_iff check_031b63057dbd_21 e
example : tests check_031b63057dbd_21 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第十二条（节选）　巡游车车辆经营权使用期限届满，持有人拟继续从事经营的，应当在期限届满六十日前向市交通运输主管部门提出延续申请。
日数提前量核对
-/
def check_ad6801cd932a_12 : Rule := ⟨"巡游车车辆经营权使用期限届满，持有人拟继续从事经营的，", "期限届满", "向市交通运输主管部门提出延续申请", .days, 60, false⟩
theorem rule_ad6801cd932a_12 (e : Evidence) :
    review check_ad6801cd932a_12 e = .met ↔ fulfilled check_ad6801cd932a_12 e :=
  met_iff check_ad6801cd932a_12 e
example : tests check_ad6801cd932a_12 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
