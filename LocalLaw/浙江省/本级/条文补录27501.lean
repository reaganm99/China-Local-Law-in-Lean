import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第十四条（节选）　由省农业农村主管部门规定
原句承办机关与指定办理环节
-/
def check_9948e00ffb02_14 : Rule :=
  ⟨"", false, .department, "省农业农村主管部门", .decision, "规定"⟩
theorem rule_9948e00ffb02_14 (e : Evidence) :
    review check_9948e00ffb02_14 e = .matched ↔ confirmed check_9948e00ffb02_14 e :=
  matched_iff check_9948e00ffb02_14 e
example : tests check_9948e00ffb02_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第十四条（节选）　由所在地城市、县人民政府提出申请
原句承办机关与指定办理环节
-/
def check_40b7dda35bc5_14 : Rule :=
  ⟨"", false, .government, "所在地城市、县人民政府", .drafting, "提出申请"⟩
theorem rule_40b7dda35bc5_14 (e : Evidence) :
    review check_40b7dda35bc5_14 e = .matched ↔ confirmed check_40b7dda35bc5_14 e :=
  matched_iff check_40b7dda35bc5_14 e
example : tests check_40b7dda35bc5_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第二十二条（节选）　由县级以上人民政府农业农村主管部门监督销毁
原句承办机关与指定办理环节
-/
def check_ea62e8493e30_22 : Rule :=
  ⟨"", false, .department, "县级以上人民政府农业农村主管部门", .supervision, "监督销毁"⟩
theorem rule_ea62e8493e30_22 (e : Evidence) :
    review check_ea62e8493e30_22 e = .matched ↔ confirmed check_ea62e8493e30_22 e :=
  matched_iff check_ea62e8493e30_22 e
example : tests check_ea62e8493e30_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
