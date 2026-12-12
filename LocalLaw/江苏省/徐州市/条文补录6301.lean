import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第四十三条（节选）　公共数据运营机构、公共管理和服务机构应当按照规定协同构建公共数据安全监管机制。
明示办理依据核对
-/
def check_bbd1aecc70a7_43 : Rule :=
  ⟨"公共数据运营机构、公共管理和服务机构应当", false, "按照规定", "协同构建公共数据安全监管机制", .rules, false⟩
theorem rule_bbd1aecc70a7_43 (e : Evidence) :
    review check_bbd1aecc70a7_43 e = .met ↔ observed check_bbd1aecc70a7_43 e :=
  met_iff check_bbd1aecc70a7_43 e
example : tests check_bbd1aecc70a7_43 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第三十五条（节选）　船舶应当按照规定配备生活污水、生活垃圾、油污水和其他污染物储存装置，
明示办理依据核对
-/
def check_ce61188afabf_35 : Rule :=
  ⟨"船舶应当", false, "按照规定", "配备生活污水、生活垃圾、油污水和其他污染物储存装置", .rules, false⟩
theorem rule_ce61188afabf_35 (e : Evidence) :
    review check_ce61188afabf_35 e = .met ↔ observed check_ce61188afabf_35 e :=
  met_iff check_ce61188afabf_35 e
example : tests check_ce61188afabf_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第十七条（节选）　民政部门等社会救助管理部门、镇人民政府（街道办事处）应当按照职责组织走访有关困难家庭以及社会福利机构、养老服务机构等，
明示办理依据核对
-/
def check_a94ebaa7eec6_17 : Rule :=
  ⟨"民政部门等社会救助管理部门、镇人民政府（街道办事处）应当", false, "按照职责", "组织走访有关困难家庭以及社会福利机构、养老服务机构等", .division, false⟩
theorem rule_a94ebaa7eec6_17 (e : Evidence) :
    review check_a94ebaa7eec6_17 e = .met ↔ observed check_a94ebaa7eec6_17 e :=
  met_iff check_a94ebaa7eec6_17 e
example : tests check_a94ebaa7eec6_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第二十二条（节选）　支持国有企业、事业单位通过和解、调解化解纠纷，达成的和解协议、调解协议应当按照规定程序决策和合法性审查。
明示办理依据核对
-/
def check_a94ebaa7eec6_22 : Rule :=
  ⟨"支持国有企业、事业单位通过和解、调解化解纠纷，达成的和解协议、调解协议应当", false, "按照规定程序", "决策和合法性审查", .process, false⟩
theorem rule_a94ebaa7eec6_22 (e : Evidence) :
    review check_a94ebaa7eec6_22 e = .met ↔ observed check_a94ebaa7eec6_22 e :=
  met_iff check_a94ebaa7eec6_22 e
example : tests check_a94ebaa7eec6_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
