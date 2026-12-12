import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第三十五条（节选）　北部山区范围内调配水资源、建设蓄拦水等工程，应当按照规定留足生态基流，
明示办理依据核对
-/
def check_0373655375c3_35 : Rule :=
  ⟨"北部山区范围内调配水资源、建设蓄拦水等工程，应当", false, "按照规定", "留足生态基流", .rules, false⟩
theorem rule_0373655375c3_35 (e : Evidence) :
    review check_0373655375c3_35 e = .met ↔ observed check_0373655375c3_35 e :=
  met_iff check_0373655375c3_35 e
example : tests check_0373655375c3_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第二十七条（节选）　主要街道和重点区域、广场、公园、集贸市场等公共场所，应当按照有关标准配套建设公共卫生间、垃圾收容器等环境卫生设施，
明示办理依据核对
-/
def check_b8fd2ca845e3_27 : Rule :=
  ⟨"主要街道和重点区域、广场、公园、集贸市场等公共场所，应当", false, "按照有关标准", "配套建设公共卫生间、垃圾收容器等环境卫生设施", .standard, false⟩
theorem rule_b8fd2ca845e3_27 (e : Evidence) :
    review check_b8fd2ca845e3_27 e = .met ↔ observed check_b8fd2ca845e3_27 e :=
  met_iff check_b8fd2ca845e3_27 e
example : tests check_b8fd2ca845e3_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
