import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第十七条（节选）　城市道路及其他公共场所设置的邮政、通讯、电力、电信、有线电视、电子媒体等设施出现破旧、污损或者丢失的，由维护管理单位负责维修、更换、清洗或者补设。
明示承办与办理环节
-/
def check_aca150766727_17 : Rule :=
  ⟨"城市道路及其他公共场所设置的邮政、通讯、电力、电信、有线电视、电子媒体等设施出现破旧、污损或者丢失的，", false, .unit, "维护管理单位", .operation, "负责维修、更换、清洗或者补设"⟩
theorem rule_aca150766727_17 (e : Evidence) :
    review check_aca150766727_17 e = .matched ↔ confirmed check_aca150766727_17 e :=
  matched_iff check_aca150766727_17 e
example : tests check_aca150766727_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
