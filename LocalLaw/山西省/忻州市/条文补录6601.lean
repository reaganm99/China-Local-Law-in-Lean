import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第三十九条（节选）　决议草案由有关专门委员会或者常务委员会工作机构起草，
机关承办候选逐项核对
-/
def check_8c9aadab148a_39 : Rule :=
  ⟨"决议草案", "有关专门委员会", "常务委员会工作机构", "起草"⟩
theorem rule_8c9aadab148a_39 (e : Evidence) :
    review check_8c9aadab148a_39 e = .found ↔ (e check_8c9aadab148a_39).applicable = .yes ∧
      (documented check_8c9aadab148a_39 e check_8c9aadab148a_39.first ∨ documented check_8c9aadab148a_39 e check_8c9aadab148a_39.second) :=
  found_iff check_8c9aadab148a_39 e
example : tests check_8c9aadab148a_39 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第五十一条（节选）　代表职务被罢免或者终止的，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_7984eee300de_51 : Rule :=
  ⟨"代表职务被罢免或者终止的，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_7984eee300de_51 (e : Evidence) :
    review check_7984eee300de_51 e = .found ↔ (e check_7984eee300de_51).applicable = .yes ∧
      (documented check_7984eee300de_51 e check_7984eee300de_51.first ∨ documented check_7984eee300de_51 e check_7984eee300de_51.second) :=
  found_iff check_7984eee300de_51 e
example : tests check_7984eee300de_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
