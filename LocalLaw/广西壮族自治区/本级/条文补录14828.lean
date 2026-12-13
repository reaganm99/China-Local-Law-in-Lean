import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第四条（节选）　在本自治区的国家自然保护区，由国家林业主管部门或者自治区林业主管部门管理；
机关承办候选逐项核对
-/
def check_ad12079c27ff_4 : Rule :=
  ⟨"在本自治区的国家自然保护区，", "国家林业主管部门", "自治区林业主管部门", "管理"⟩
theorem rule_ad12079c27ff_4 (e : Evidence) :
    review check_ad12079c27ff_4 e = .found ↔ (e check_ad12079c27ff_4).applicable = .yes ∧
      (documented check_ad12079c27ff_4 e check_ad12079c27ff_4.first ∨ documented check_ad12079c27ff_4 e check_ad12079c27ff_4.second) :=
  found_iff check_ad12079c27ff_4 e
example : tests check_ad12079c27ff_4 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
