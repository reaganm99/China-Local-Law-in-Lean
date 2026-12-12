import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第二十三条（节选）　县级以上人民政府住房和城乡建设、自然资源、水务、气象等部门，应当按照职责分工，通过工程质量监督、技术审查等方式，
明示办理依据核对
-/
def check_e478f5c14a75_23 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设、自然资源、水务、气象等部门，应当", false, "按照职责分工", "通过工程质量监督、技术审查等方式", .division, false⟩
theorem rule_e478f5c14a75_23 (e : Evidence) :
    review check_e478f5c14a75_23 e = .met ↔ observed check_e478f5c14a75_23 e :=
  met_iff check_e478f5c14a75_23 e
example : tests check_e478f5c14a75_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
