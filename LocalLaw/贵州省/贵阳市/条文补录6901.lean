import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第十九条（节选）　经审查合格的施工图设计文件不得擅自变更，
擅自行为禁止核对
-/
def check_83ead596ad44_19 : Rule :=
  ⟨"经审查合格的施工图设计文件不得擅自", "", none, true, "变更"⟩
theorem rule_83ead596ad44_19 (e : Evidence) :
    review check_83ead596ad44_19 e = .triggered ↔ triggered check_83ead596ad44_19 e :=
  triggered_iff check_83ead596ad44_19 e
example : tests check_83ead596ad44_19 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第二十五条（节选）　除应急抢险等执行公务的机动车辆和残疾人专用车、儿童车、保洁车等非机动车辆外，其他车辆未经湿地公园管理机构同意不得进入湿地公园。
明示同意或批准门槛核对
-/
def check_c73f9a51d1e1_25 : Rule :=
  ⟨"除应急抢险等执行公务的机动车辆和残疾人专用车、儿童车、保洁车等非机动车辆外，其他车辆未经湿地公园管理机构同意不得", "湿地公园管理机构", (some .consent), false, "进入湿地公园"⟩
theorem rule_c73f9a51d1e1_25 (e : Evidence) :
    review check_c73f9a51d1e1_25 e = .triggered ↔ triggered check_c73f9a51d1e1_25 e :=
  triggered_iff check_c73f9a51d1e1_25 e
example : tests check_c73f9a51d1e1_25 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
