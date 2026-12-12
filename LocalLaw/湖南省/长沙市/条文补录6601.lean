import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第二十五条（节选）　凡滥用职权、玩忽职守、徇私舞弊的，由其所在单位或上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_6a80de6dc6a8_25 : Rule :=
  ⟨"凡滥用职权、玩忽职守、徇私舞弊的，", "其所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_6a80de6dc6a8_25 (e : Evidence) :
    review check_6a80de6dc6a8_25 e = .found ↔ (e check_6a80de6dc6a8_25).applicable = .yes ∧
      (documented check_6a80de6dc6a8_25 e check_6a80de6dc6a8_25.first ∨ documented check_6a80de6dc6a8_25 e check_6a80de6dc6a8_25.second) :=
  found_iff check_6a80de6dc6a8_25 e
example : tests check_6a80de6dc6a8_25 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第十六条（节选）　执行和维护本条例成绩显著的单位和个人，由人民政府或者教育行政部门给予表彰、奖励。
机关承办候选逐项核对
-/
def check_d68ae3c5c176_16 : Rule :=
  ⟨"执行和维护本条例成绩显著的单位和个人，", "人民政府", "教育行政部门", "给予表彰、奖励"⟩
theorem rule_d68ae3c5c176_16 (e : Evidence) :
    review check_d68ae3c5c176_16 e = .found ↔ (e check_d68ae3c5c176_16).applicable = .yes ∧
      (documented check_d68ae3c5c176_16 e check_d68ae3c5c176_16.first ∨ documented check_d68ae3c5c176_16 e check_d68ae3c5c176_16.second) :=
  found_iff check_d68ae3c5c176_16 e
example : tests check_d68ae3c5c176_16 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第二十四条（节选）　违反本条例第十条规定，建设严重污染水环境企业的，由浏阳市人民政府或者长沙市人民政府依法责令关闭。
机关承办候选逐项核对
-/
def check_d35091af297d_24 : Rule :=
  ⟨"违反本条例第十条规定，建设严重污染水环境企业的，", "浏阳市人民政府", "长沙市人民政府", "依法责令关闭"⟩
theorem rule_d35091af297d_24 (e : Evidence) :
    review check_d35091af297d_24 e = .found ↔ (e check_d35091af297d_24).applicable = .yes ∧
      (documented check_d35091af297d_24 e check_d35091af297d_24.first ∨ documented check_d35091af297d_24 e check_d35091af297d_24.second) :=
  found_iff check_d35091af297d_24 e
example : tests check_d35091af297d_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
