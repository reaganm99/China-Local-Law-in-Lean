import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第二十一条（节选）　除法律、法规和规章另有规定外，同一部门的日常监督检查应当合并进行；
另有规定例外核对
-/
def check_6de6d2071930_21 : Rule :=
  ⟨"除", "法律、法规和规章另有规定", "外，同一部门的日常监督检查应当合并进行", .law, [.regulation, .rules], false⟩
theorem rule_6de6d2071930_21 (e : Evidence) :
    review check_6de6d2071930_21 e = branch check_6de6d2071930_21 ↔ matched check_6de6d2071930_21 e :=
  branch_iff check_6de6d2071930_21 e
example : tests check_6de6d2071930_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文节选
第二十五条（节选）　违反本规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_aac4e6e41bc1_25 : Rule :=
  ⟨"违反本规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_aac4e6e41bc1_25 (e : Evidence) :
    review check_aac4e6e41bc1_25 e = branch check_aac4e6e41bc1_25 ↔ matched check_aac4e6e41bc1_25 e :=
  branch_iff check_aac4e6e41bc1_25 e
example : tests check_aac4e6e41bc1_25 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
