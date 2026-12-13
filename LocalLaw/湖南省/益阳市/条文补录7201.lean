import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第二十七条（节选）　县（市、区）人民政府建立农村村民住房建设管理联席会议制度，
制度建设动作核对
-/
def check_22518f8f11f9_27 : Rule :=
  ⟨"县（市、区）人民政府", .stated, "", .establish, none, "农村村民住房建设管理联席会议制度"⟩
theorem rule_22518f8f11f9_27 (e : Evidence) :
    review check_22518f8f11f9_27 e = .matched ↔ confirmed check_22518f8f11f9_27 e :=
  matched_iff check_22518f8f11f9_27 e
example : tests check_22518f8f11f9_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第二十八条（节选）　市、县（市、区）人民政府建立农村村民住房建设管理考核制度，
制度建设动作核对
-/
def check_22518f8f11f9_28 : Rule :=
  ⟨"市、县（市、区）人民政府", .stated, "", .establish, none, "农村村民住房建设管理考核制度"⟩
theorem rule_22518f8f11f9_28 (e : Evidence) :
    review check_22518f8f11f9_28 e = .matched ↔ confirmed check_22518f8f11f9_28 e :=
  matched_iff check_22518f8f11f9_28 e
example : tests check_22518f8f11f9_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第四十条（节选）　市人民政府与邵阳市、娄底市人民政府共同建立跨市联席会议协调联动机制，
制度建设动作核对
-/
def check_3903067399c5_40 : Rule :=
  ⟨"市人民政府与邵阳市、娄底市人民政府", .stated, "共同", .establish, none, "跨市联席会议协调联动机制"⟩
theorem rule_3903067399c5_40 (e : Evidence) :
    review check_3903067399c5_40 e = .matched ↔ confirmed check_3903067399c5_40 e :=
  matched_iff check_3903067399c5_40 e
example : tests check_3903067399c5_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第四十一条（节选）　市人民政府与邵阳市、娄底市人民政府组织有关部门共同建立信息共享机制，
制度建设动作核对
-/
def check_3903067399c5_41 : Rule :=
  ⟨"市人民政府与邵阳市、娄底市人民政府组织有关部门", .stated, "共同", .establish, none, "信息共享机制"⟩
theorem rule_3903067399c5_41 (e : Evidence) :
    review check_3903067399c5_41 e = .matched ↔ confirmed check_3903067399c5_41 e :=
  matched_iff check_3903067399c5_41 e
example : tests check_3903067399c5_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第四十二条（节选）　市人民政府与邵阳市、娄底市人民政府共同建立河道联动保洁机制，
制度建设动作核对
-/
def check_3903067399c5_42 : Rule :=
  ⟨"市人民政府与邵阳市、娄底市人民政府", .stated, "共同", .establish, none, "河道联动保洁机制"⟩
theorem rule_3903067399c5_42 (e : Evidence) :
    review check_3903067399c5_42 e = .matched ↔ confirmed check_3903067399c5_42 e :=
  matched_iff check_3903067399c5_42 e
example : tests check_3903067399c5_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《益阳市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc
原文节选
第一条（节选）　本市城市建成区、县城建成区和市、县（市、区）人民政府确定实施城市综合管理的其他区域的餐饮业油烟污染防治及其相关监督管理，
制度运行与推行核对
-/
def check_adc1c9c70277_1 : Rule :=
  ⟨"本市城市建成区、县城建成区和市、县（市、区）人民政府确定", .stated, "", .implement, none, "城市综合管理的其他区域的餐饮业油烟污染防治及其相关监督管理"⟩
theorem rule_adc1c9c70277_1 (e : Evidence) :
    review check_adc1c9c70277_1 e = .matched ↔ confirmed check_adc1c9c70277_1 e :=
  matched_iff check_adc1c9c70277_1 e
example : tests check_adc1c9c70277_1 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
