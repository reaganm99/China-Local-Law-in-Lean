import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第二十七条（节选）　申请住房保障的家庭或者单身居民，应当按照规定提出书面申请并申报有关材料。
明示办理依据核对
-/
def check_7257f4aa1490_27 : Rule :=
  ⟨"申请住房保障的家庭或者单身居民，应当", false, "按照规定", "提出书面申请并申报有关材料", .rules, false⟩
theorem rule_7257f4aa1490_27 (e : Evidence) :
    review check_7257f4aa1490_27 e = .met ↔ observed check_7257f4aa1490_27 e :=
  met_iff check_7257f4aa1490_27 e
example : tests check_7257f4aa1490_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第三条（节选）　从事特许经营，应当按照规定取得相应的特许经营权。
明示办理依据核对
-/
def check_0549520b35d8_3 : Rule :=
  ⟨"从事特许经营，应当", false, "按照规定", "取得相应的特许经营权", .rules, false⟩
theorem rule_0549520b35d8_3 (e : Evidence) :
    review check_0549520b35d8_3 e = .met ↔ observed check_0549520b35d8_3 e :=
  met_iff check_0549520b35d8_3 e
example : tests check_0549520b35d8_3 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第四十条（节选）　工会经费应当按照有关规定使用，
明示办理依据核对
-/
def check_9e380eab44db_40 : Rule :=
  ⟨"工会经费应当", false, "按照有关规定", "使用", .rules, false⟩
theorem rule_9e380eab44db_40 (e : Evidence) :
    review check_9e380eab44db_40 e = .met ↔ observed check_9e380eab44db_40 e :=
  met_iff check_9e380eab44db_40 e
example : tests check_9e380eab44db_40 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第九条（节选）　船舶应当按照规定悬挂国旗，
明示办理依据核对
-/
def check_160e86615b3c_9 : Rule :=
  ⟨"船舶应当", false, "按照规定", "悬挂国旗", .rules, false⟩
theorem rule_160e86615b3c_9 (e : Evidence) :
    review check_160e86615b3c_9 e = .met ↔ observed check_160e86615b3c_9 e :=
  met_iff check_160e86615b3c_9 e
example : tests check_160e86615b3c_9 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
