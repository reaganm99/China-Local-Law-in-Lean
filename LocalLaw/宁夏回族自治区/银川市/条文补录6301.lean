import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第十九条（节选）　对现有中小学校、幼儿园的停办、合并、分立、搬迁，应当按照管理权限，经教育和规划主管部门同意，
明示办理依据核对
-/
def check_913ff38b5243_19 : Rule :=
  ⟨"对现有中小学校、幼儿园的停办、合并、分立、搬迁，应当", false, "按照管理权限", "经教育和规划主管部门同意", .power, false⟩
theorem rule_913ff38b5243_19 (e : Evidence) :
    review check_913ff38b5243_19 e = .met ↔ observed check_913ff38b5243_19 e :=
  met_iff check_913ff38b5243_19 e
example : tests check_913ff38b5243_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第十九条（节选）　出租汽车计程计价设备应当按照规定定期检定。
明示办理依据核对
-/
def check_c8cff48f3701_19 : Rule :=
  ⟨"出租汽车计程计价设备应当", false, "按照规定", "定期检定", .rules, false⟩
theorem rule_c8cff48f3701_19 (e : Evidence) :
    review check_c8cff48f3701_19 e = .met ↔ observed check_c8cff48f3701_19 e :=
  met_iff check_c8cff48f3701_19 e
example : tests check_c8cff48f3701_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第二十条（节选）　新设、改设、扩大入河排污口，应当按照规定报经有管辖权的生态环境主管部门或者国务院生态环境主管部门流域生态环境监督管理机构同意。
明示办理依据核对
-/
def check_7a952116babf_20 : Rule :=
  ⟨"新设、改设、扩大入河排污口，应当", false, "按照规定", "报经有管辖权的生态环境主管部门或者国务院生态环境主管部门流域生态环境监督管理机构同意", .rules, false⟩
theorem rule_7a952116babf_20 (e : Evidence) :
    review check_7a952116babf_20 e = .met ↔ observed check_7a952116babf_20 e :=
  met_iff check_7a952116babf_20 e
example : tests check_7a952116babf_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第四十一条（节选）　凿井工程竣工后，应当按照有关规定进行竣工验收，
明示办理依据核对
-/
def check_7a952116babf_41 : Rule :=
  ⟨"凿井工程竣工后，应当", false, "按照有关规定", "进行竣工验收", .rules, false⟩
theorem rule_7a952116babf_41 (e : Evidence) :
    review check_7a952116babf_41 e = .met ↔ observed check_7a952116babf_41 e :=
  met_iff check_7a952116babf_41 e
example : tests check_7a952116babf_41 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
