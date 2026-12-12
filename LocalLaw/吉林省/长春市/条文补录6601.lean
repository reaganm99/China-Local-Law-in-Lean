import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第六条（节选）　专门委员会的职务被终止的，由代表大会主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_0aaffe2a5415_6 : Rule :=
  ⟨"专门委员会的职务被终止的，", "代表大会主席团", "常务委员会", "予以公告"⟩
theorem rule_0aaffe2a5415_6 (e : Evidence) :
    review check_0aaffe2a5415_6 e = .found ↔ (e check_0aaffe2a5415_6).applicable = .yes ∧
      (documented check_0aaffe2a5415_6 e check_0aaffe2a5415_6.first ∨ documented check_0aaffe2a5415_6 e check_0aaffe2a5415_6.second) :=
  found_iff check_0aaffe2a5415_6 e
example : tests check_0aaffe2a5415_6 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第十八条（节选）　市人民代表大会会议有关报告和议案，由代表团全体会议或者代表小组会议审议。
会议承办候选逐项核对
-/
def check_ba56b5dabdff_18 : Rule :=
  ⟨"市人民代表大会会议有关报告和议案，", "代表团全体会议", "代表小组会议", "审议"⟩
theorem rule_ba56b5dabdff_18 (e : Evidence) :
    review check_ba56b5dabdff_18 e = .found ↔ (e check_ba56b5dabdff_18).applicable = .yes ∧
      (documented check_ba56b5dabdff_18 e check_ba56b5dabdff_18.first ∨ documented check_ba56b5dabdff_18 e check_ba56b5dabdff_18.second) :=
  found_iff check_ba56b5dabdff_18 e
example : tests check_ba56b5dabdff_18 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第四十三条（节选）　依照有关法律、法规的规定和市人民政府确定的，由有关部门或者单位管理的公园，
机关承办候选逐项核对
-/
def check_5dd8178d2b35_43 : Rule :=
  ⟨"依照有关法律、法规的规定和市人民政府确定的，", "有关部门", "单位", "管理的公园"⟩
theorem rule_5dd8178d2b35_43 (e : Evidence) :
    review check_5dd8178d2b35_43 e = .found ↔ (e check_5dd8178d2b35_43).applicable = .yes ∧
      (documented check_5dd8178d2b35_43 e check_5dd8178d2b35_43.first ∨ documented check_5dd8178d2b35_43 e check_5dd8178d2b35_43.second) :=
  found_iff check_5dd8178d2b35_43 e
example : tests check_5dd8178d2b35_43 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第四十七条（节选）　社区居民委员会、村民委员会未按照本条例规定履行职责的，由居民会议或者村民会议予以纠正；
会议承办候选逐项核对
-/
def check_913c11d90d70_47 : Rule :=
  ⟨"社区居民委员会、村民委员会未按照本条例规定履行职责的，", "居民会议", "村民会议", "予以纠正"⟩
theorem rule_913c11d90d70_47 (e : Evidence) :
    review check_913c11d90d70_47 e = .found ↔ (e check_913c11d90d70_47).applicable = .yes ∧
      (documented check_913c11d90d70_47 e check_913c11d90d70_47.first ∨ documented check_913c11d90d70_47 e check_913c11d90d70_47.second) :=
  found_iff check_913c11d90d70_47 e
example : tests check_913c11d90d70_47 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
