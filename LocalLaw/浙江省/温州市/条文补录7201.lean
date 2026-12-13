import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第三十条（节选）　市、县（市、区）人民政府建立涉企紧急事态应对机制，
制度建设动作核对
-/
def check_9fe79acee7f5_30 : Rule :=
  ⟨"市、县（市、区）人民政府", .stated, "", .establish, none, "涉企紧急事态应对机制"⟩
theorem rule_9fe79acee7f5_30 (e : Evidence) :
    review check_9fe79acee7f5_30 e = .matched ↔ confirmed check_9fe79acee7f5_30 e :=
  matched_iff check_9fe79acee7f5_30 e
example : tests check_9fe79acee7f5_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第三十三条（节选）　本市推行国家机关、人民团体、事业单位及其工作人员政商交往正面清单和负面清单管理，
制度运行与推行核对
-/
def check_9fe79acee7f5_33 : Rule :=
  ⟨"本市", .stated, "", .promote, none, "国家机关、人民团体、事业单位及其工作人员政商交往正面清单和负面清单管理"⟩
theorem rule_9fe79acee7f5_33 (e : Evidence) :
    review check_9fe79acee7f5_33 e = .matched ↔ confirmed check_9fe79acee7f5_33 e :=
  matched_iff check_9fe79acee7f5_33 e
example : tests check_9fe79acee7f5_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第三十四条（节选）　市、县（市、区）人民政府和人民法院建立健全企业破产联动协调机制，
制度建立和完善分项核对
-/
def check_9fe79acee7f5_34 : Rule :=
  ⟨"市、县（市、区）人民政府和人民法院", .stated, "", .establish, (some .strengthen), "企业破产联动协调机制"⟩
theorem rule_9fe79acee7f5_34 (e : Evidence) :
    review check_9fe79acee7f5_34 e = .matched ↔ confirmed check_9fe79acee7f5_34 e :=
  matched_iff check_9fe79acee7f5_34 e
example : tests check_9fe79acee7f5_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第四条（节选）　限养区内实行养犬重点管理。
制度运行与推行核对
-/
def check_997e8192ec38_4 : Rule :=
  ⟨"限养区内", .stated, "", .operate, none, "养犬重点管理"⟩
theorem rule_997e8192ec38_4 (e : Evidence) :
    review check_997e8192ec38_4 e = .matched ↔ confirmed check_997e8192ec38_4 e :=
  matched_iff check_997e8192ec38_4 e
example : tests check_997e8192ec38_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第三十七条（节选）　市民政部门建立全市统一的居家养老服务质量评估制度，
制度建设动作核对
-/
def check_bbae76bc49ab_37 : Rule :=
  ⟨"市民政部门", .stated, "", .establish, none, "全市统一的居家养老服务质量评估制度"⟩
theorem rule_bbae76bc49ab_37 (e : Evidence) :
    review check_bbae76bc49ab_37 e = .matched ↔ confirmed check_bbae76bc49ab_37 e :=
  matched_iff check_bbae76bc49ab_37 e
example : tests check_bbae76bc49ab_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第十条（节选）　市容环境卫生实行责任区管理制度。
制度运行与推行核对
-/
def check_82ed56df4de1_10 : Rule :=
  ⟨"市容环境卫生", .stated, "", .operate, none, "责任区管理制度"⟩
theorem rule_82ed56df4de1_10 (e : Evidence) :
    review check_82ed56df4de1_10 e = .matched ↔ confirmed check_82ed56df4de1_10 e :=
  matched_iff check_82ed56df4de1_10 e
example : tests check_82ed56df4de1_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第二十二条（节选）　市文化主管部门建立永嘉昆曲保护评估机制，
制度建设动作核对
-/
def check_322ca1b35b72_22 : Rule :=
  ⟨"市文化主管部门", .stated, "", .establish, none, "永嘉昆曲保护评估机制"⟩
theorem rule_322ca1b35b72_22 (e : Evidence) :
    review check_322ca1b35b72_22 e = .matched ↔ confirmed check_322ca1b35b72_22 e :=
  matched_iff check_322ca1b35b72_22 e
example : tests check_322ca1b35b72_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
