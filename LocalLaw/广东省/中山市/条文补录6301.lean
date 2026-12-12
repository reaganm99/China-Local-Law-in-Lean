import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第十六条（节选）　市住房和城乡建设、水行政、交通运输等主管部门应当按职责对建设项目中海绵城市建设内容实施质量监督，
明示办理依据核对
-/
def check_946b43d36635_16 : Rule :=
  ⟨"市住房和城乡建设、水行政、交通运输等主管部门应当", false, "按职责", "对建设项目中海绵城市建设内容实施质量监督", .division, false⟩
theorem rule_946b43d36635_16 (e : Evidence) :
    review check_946b43d36635_16 e = .met ↔ observed check_946b43d36635_16 e :=
  met_iff check_946b43d36635_16 e
example : tests check_946b43d36635_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
