import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第三十四条（节选）　市、县(市)城市绿化行政主管部门、住房和城乡建设行政主管部门应当按照各自职责加强对本辖区内绿化工程质量安全监督管理，
明示办理依据核对
-/
def check_5ac078019551_34 : Rule :=
  ⟨"市、县(市)城市绿化行政主管部门、住房和城乡建设行政主管部门应当", false, "按照各自职责", "加强对本辖区内绿化工程质量安全监督管理", .division, false⟩
theorem rule_5ac078019551_34 (e : Evidence) :
    review check_5ac078019551_34 e = .met ↔ observed check_5ac078019551_34 e :=
  met_iff check_5ac078019551_34 e
example : tests check_5ac078019551_34 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第十七条（节选）　市民应当按照有关规定保持住宅室内卫生清洁，
明示办理依据核对
-/
def check_5665a8b31a23_17 : Rule :=
  ⟨"市民应当", false, "按照有关规定", "保持住宅室内卫生清洁", .rules, false⟩
theorem rule_5665a8b31a23_17 (e : Evidence) :
    review check_5665a8b31a23_17 e = .met ↔ observed check_5665a8b31a23_17 e :=
  met_iff check_5665a8b31a23_17 e
example : tests check_5665a8b31a23_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
