import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第三十三条（节选）　市、县（区）人民政府生态环境、水行政、住房和城乡建设等部门或者河流、湖库的管理单位应当按照各自职责对集中式饮用水水源保护区进行巡查，
明示办理依据核对
-/
def check_3287b0b949c7_33 : Rule :=
  ⟨"市、县（区）人民政府生态环境、水行政、住房和城乡建设等部门或者河流、湖库的管理单位应当", false, "按照各自职责", "对集中式饮用水水源保护区进行巡查", .division, false⟩
theorem rule_3287b0b949c7_33 (e : Evidence) :
    review check_3287b0b949c7_33 e = .met ↔ observed check_3287b0b949c7_33 e :=
  met_iff check_3287b0b949c7_33 e
example : tests check_3287b0b949c7_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
