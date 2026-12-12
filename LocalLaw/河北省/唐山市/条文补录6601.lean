import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第六十二条（节选）　通过电子商务平台（企业网站）经营旅游业务，未取得相应经营资质、营业执照、经营许可的，由旅游主管部门或者市场监督管理部门依照有关法律、法规的规定予以处罚。
机关承办候选逐项核对
-/
def check_7d91180beef9_62 : Rule :=
  ⟨"通过电子商务平台（企业网站）经营旅游业务，未取得相应经营资质、营业执照、经营许可的，", "旅游主管部门", "市场监督管理部门", "依照有关法律、法规的规定予以处罚"⟩
theorem rule_7d91180beef9_62 (e : Evidence) :
    review check_7d91180beef9_62 e = .found ↔ (e check_7d91180beef9_62).applicable = .yes ∧
      (documented check_7d91180beef9_62 e check_7d91180beef9_62.first ∨ documented check_7d91180beef9_62 e check_7d91180beef9_62.second) :=
  found_iff check_7d91180beef9_62 e
example : tests check_7d91180beef9_62 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
