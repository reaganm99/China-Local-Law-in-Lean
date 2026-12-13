import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第四十九条（节选）　临时建设不得擅自改变使用性质，
擅自行为禁止核对
-/
def check_cb61adabdd67_49 : Rule :=
  ⟨"临时建设不得擅自", "", none, true, "改变使用性质"⟩
theorem rule_cb61adabdd67_49 (e : Evidence) :
    review check_cb61adabdd67_49 e = .triggered ↔ triggered check_cb61adabdd67_49 e :=
  triggered_iff check_cb61adabdd67_49 e
example : tests check_cb61adabdd67_49 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第十三条（节选）　预留的供热设施建设用地，任何组织和个人不得擅自占用。
擅自行为禁止核对
-/
def check_bf8296c44935_13 : Rule :=
  ⟨"预留的供热设施建设用地，任何组织和个人不得擅自", "", none, true, "占用"⟩
theorem rule_bf8296c44935_13 (e : Evidence) :
    review check_bf8296c44935_13 e = .triggered ↔ triggered check_bf8296c44935_13 e :=
  triggered_iff check_bf8296c44935_13 e
example : tests check_bf8296c44935_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第三十八条（节选）　森林草原火灾信息由旗县级以上人民政府森林草原防火指挥机构按照国家和自治区规定的权限向社会发布，任何单位和个人不得擅自发布。
擅自行为禁止核对
-/
def check_462d6246078b_38 : Rule :=
  ⟨"森林草原火灾信息由旗县级以上人民政府森林草原防火指挥机构按照国家和自治区规定的权限向社会发布，任何单位和个人不得擅自", "", none, true, "发布"⟩
theorem rule_462d6246078b_38 (e : Evidence) :
    review check_462d6246078b_38 e = .triggered ↔ triggered check_462d6246078b_38 e :=
  triggered_iff check_462d6246078b_38 e
example : tests check_462d6246078b_38 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第二十二条（节选）　湿地范围内已有的交通、通信、能源管道、输电线路、水利等基础设施，依照有关法律、法规的规定进行管理、运行和维护，不得擅自扩大规模与范围。
擅自行为禁止核对
-/
def check_a1bf5b9fc344_22 : Rule :=
  ⟨"湿地范围内已有的交通、通信、能源管道、输电线路、水利等基础设施，依照有关法律、法规的规定进行管理、运行和维护，不得擅自", "", none, true, "扩大规模与范围"⟩
theorem rule_a1bf5b9fc344_22 (e : Evidence) :
    review check_a1bf5b9fc344_22 e = .triggered ↔ triggered check_a1bf5b9fc344_22 e :=
  triggered_iff check_a1bf5b9fc344_22 e
example : tests check_a1bf5b9fc344_22 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
