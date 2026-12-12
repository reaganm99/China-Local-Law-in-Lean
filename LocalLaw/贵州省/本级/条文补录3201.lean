import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第九条（节选）　乡、民族乡、镇人民代表大会举行会议的时候，会议文件应当在会议召开的1日前送达代表和列席会议的人员。
日数提前量核对
-/
def check_4e7888ee4e7a_9 : Rule := ⟨"乡、民族乡、镇人民代表大会举行会议的时候，会议文件", "会议召开的", "送达代表和列席会议的人员", .days, 1, false⟩
theorem rule_4e7888ee4e7a_9 (e : Evidence) :
    review check_4e7888ee4e7a_9 e = .met ↔ fulfilled check_4e7888ee4e7a_9 e :=
  met_iff check_4e7888ee4e7a_9 e
example : tests check_4e7888ee4e7a_9 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第十三条（节选）　保健用品生产企业应当在保健用品卫生许可证有效期届满三十日前，向省人民政府卫生行政部门申请延续保健用品卫生许可证。
日数提前量核对
-/
def check_a61d605622df_13 : Rule := ⟨"保健用品生产企业", "保健用品卫生许可证有效期届满", "向省人民政府卫生行政部门申请延续保健用品卫生许可证", .days, 30, false⟩
theorem rule_a61d605622df_13 (e : Evidence) :
    review check_a61d605622df_13 e = .met ↔ fulfilled check_a61d605622df_13 e :=
  met_iff check_a61d605622df_13 e
example : tests check_a61d605622df_13 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第十三条（节选）　人民政府、监察委员会、人民法院或者人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见；
日数提前量核对
-/
def check_dd21c7ed0347_13 : Rule := ⟨"人民政府、监察委员会、人民法院或者人民检察院", "常务委员会举行会议的", "由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见", .days, 20, false⟩
theorem rule_dd21c7ed0347_13 (e : Evidence) :
    review check_dd21c7ed0347_13 e = .met ↔ fulfilled check_dd21c7ed0347_13 e :=
  met_iff check_dd21c7ed0347_13 e
example : tests check_dd21c7ed0347_13 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第十条（节选）　省人民代表大会常务委员会决定提请省人民代表大会会议审议的法规案，应当在会议举行的三十日前将法规草案发给代表，
日数提前量核对
-/
def check_3f94a88eb82f_10 : Rule := ⟨"省人民代表大会常务委员会决定提请省人民代表大会会议审议的法规案，", "会议举行的", "将法规草案发给代表", .days, 30, false⟩
theorem rule_3f94a88eb82f_10 (e : Evidence) :
    review check_3f94a88eb82f_10 e = .met ↔ fulfilled check_3f94a88eb82f_10 e :=
  met_iff check_3f94a88eb82f_10 e
example : tests check_3f94a88eb82f_10 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第三十三条（节选）　乡镇人民政府应当在本级人民代表大会会议举行的7日前，将预算调整方案的正式文本送达本级人民代表大会主席团。
日数提前量核对
-/
def check_143ab9313683_33 : Rule := ⟨"乡镇人民政府", "本级人民代表大会会议举行的", "将预算调整方案的正式文本送达本级人民代表大会主席团", .days, 7, false⟩
theorem rule_143ab9313683_33 (e : Evidence) :
    review check_143ab9313683_33 e = .met ↔ fulfilled check_143ab9313683_33 e :=
  met_iff check_143ab9313683_33 e
example : tests check_143ab9313683_33 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
