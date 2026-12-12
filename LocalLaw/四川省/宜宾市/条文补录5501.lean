import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第五十条（节选）　相关主管部门及其工作人员在农村生活环境保护管理工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，由有关机关依法给予处理。
依法办理主体核对
-/
def check_b4f1c5c264b9_50 : Rule := ⟨"相关主管部门及其工作人员在农村生活环境保护管理工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，", "有关机关", .assigned, "给予处理"⟩
theorem rule_b4f1c5c264b9_50 (e : Evidence) :
    review check_b4f1c5c264b9_50 e = .confirmed ↔ verified check_b4f1c5c264b9_50 e :=
  verified_iff check_b4f1c5c264b9_50 e
example : tests check_b4f1c5c264b9_50 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第四十五条（节选）　相关主管部门及其工作人员在城镇绿化管理工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，由有关机关依法给予处理。
依法办理主体核对
-/
def check_861b96fa9ff0_45 : Rule := ⟨"相关主管部门及其工作人员在城镇绿化管理工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，", "有关机关", .assigned, "给予处理"⟩
theorem rule_861b96fa9ff0_45 (e : Evidence) :
    review check_861b96fa9ff0_45 e = .confirmed ↔ verified check_861b96fa9ff0_45 e :=
  verified_iff check_861b96fa9ff0_45 e
example : tests check_861b96fa9ff0_45 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第三十条（节选）　相关主管部门及其工作人员在机动车停车管理工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，由有关机关依法给予处理。
依法办理主体核对
-/
def check_2cebf5a3fb07_30 : Rule := ⟨"相关主管部门及其工作人员在机动车停车管理工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，", "有关机关", .assigned, "给予处理"⟩
theorem rule_2cebf5a3fb07_30 (e : Evidence) :
    review check_2cebf5a3fb07_30 e = .confirmed ↔ verified check_2cebf5a3fb07_30 e :=
  verified_iff check_2cebf5a3fb07_30 e
example : tests check_2cebf5a3fb07_30 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第四十五条（节选）　相关主管部门及其工作人员在李庄古镇保护工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，由有关机关依法给予处理。
依法办理主体核对
-/
def check_d25f127fa427_45 : Rule := ⟨"相关主管部门及其工作人员在李庄古镇保护工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，", "有关机关", .assigned, "给予处理"⟩
theorem rule_d25f127fa427_45 (e : Evidence) :
    review check_d25f127fa427_45 e = .confirmed ↔ verified check_d25f127fa427_45 e :=
  verified_iff check_d25f127fa427_45 e
example : tests check_d25f127fa427_45 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第四十六条（节选）　相关主管部门及其工作人员在白酒历史文化保护工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，由有关机关依法给予处理。
依法办理主体核对
-/
def check_bfd71880517c_46 : Rule := ⟨"相关主管部门及其工作人员在白酒历史文化保护工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，", "有关机关", .assigned, "给予处理"⟩
theorem rule_bfd71880517c_46 (e : Evidence) :
    review check_bfd71880517c_46 e = .confirmed ↔ verified check_bfd71880517c_46 e :=
  verified_iff check_bfd71880517c_46 e
example : tests check_bfd71880517c_46 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第二十条（节选）　对无法采取改正措施消除对规划实施影响的违法建设，由查处机关依法责令停止建设、限期拆除。
依法办理主体核对
-/
def check_dbf9364c4ded_20 : Rule := ⟨"对无法采取改正措施消除对规划实施影响的违法建设，", "查处机关", .assigned, "责令停止建设、限期拆除"⟩
theorem rule_dbf9364c4ded_20 (e : Evidence) :
    review check_dbf9364c4ded_20 e = .confirmed ↔ verified check_dbf9364c4ded_20 e :=
  verified_iff check_dbf9364c4ded_20 e
example : tests check_dbf9364c4ded_20 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
