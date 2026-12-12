import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第三十八条（节选）　市和区（市）县人民政府有关部门及其工作人员未依法履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由本级人民政府或者上级人民政府有关部门依据职权责令改正，
机关承办候选逐项核对
-/
def check_0b453f2f8185_38 : Rule :=
  ⟨"市和区（市）县人民政府有关部门及其工作人员未依法履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，", "本级人民政府", "上级人民政府有关部门", "依据职权责令改正"⟩
theorem rule_0b453f2f8185_38 (e : Evidence) :
    review check_0b453f2f8185_38 e = .found ↔ (e check_0b453f2f8185_38).applicable = .yes ∧
      (documented check_0b453f2f8185_38 e check_0b453f2f8185_38.first ∨ documented check_0b453f2f8185_38 e check_0b453f2f8185_38.second) :=
  found_iff check_0b453f2f8185_38 e
example : tests check_0b453f2f8185_38 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第十九条（节选）　市人民政府提出的法规案，由市级有关部门或者人民团体负责起草；
机关承办候选逐项核对
-/
def check_13842227fe27_19 : Rule :=
  ⟨"市人民政府提出的法规案，", "市级有关部门", "人民团体", "负责起草"⟩
theorem rule_13842227fe27_19 (e : Evidence) :
    review check_13842227fe27_19 e = .found ↔ (e check_13842227fe27_19).applicable = .yes ∧
      (documented check_13842227fe27_19 e check_13842227fe27_19.first ∨ documented check_13842227fe27_19 e check_13842227fe27_19.second) :=
  found_iff check_13842227fe27_19 e
example : tests check_13842227fe27_19 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第四十五条（节选）　街道办事处、镇人民政府不按照本条例第二十条规定出具经济困难证明、回函或者出具虚假证明、回函的，由其上级主管部门或者监察部门责令改正，
机关承办候选逐项核对
-/
def check_05f22fa19209_45 : Rule :=
  ⟨"街道办事处、镇人民政府不按照本条例第二十条规定出具经济困难证明、回函或者出具虚假证明、回函的，", "其上级主管部门", "监察部门", "责令改正"⟩
theorem rule_05f22fa19209_45 (e : Evidence) :
    review check_05f22fa19209_45 e = .found ↔ (e check_05f22fa19209_45).applicable = .yes ∧
      (documented check_05f22fa19209_45 e check_05f22fa19209_45.first ∨ documented check_05f22fa19209_45 e check_05f22fa19209_45.second) :=
  found_iff check_05f22fa19209_45 e
example : tests check_05f22fa19209_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第四十六条（节选）　司法行政部门和法律援助机构的工作人员滥用职权、玩忽职守、徇私舞弊的，由司法行政部门或者监察部门给予政务处分。
机关承办候选逐项核对
-/
def check_05f22fa19209_46 : Rule :=
  ⟨"司法行政部门和法律援助机构的工作人员滥用职权、玩忽职守、徇私舞弊的，", "司法行政部门", "监察部门", "给予政务处分"⟩
theorem rule_05f22fa19209_46 (e : Evidence) :
    review check_05f22fa19209_46 e = .found ↔ (e check_05f22fa19209_46).applicable = .yes ∧
      (documented check_05f22fa19209_46 e check_05f22fa19209_46.first ∨ documented check_05f22fa19209_46 e check_05f22fa19209_46.second) :=
  found_iff check_05f22fa19209_46 e
example : tests check_05f22fa19209_46 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
