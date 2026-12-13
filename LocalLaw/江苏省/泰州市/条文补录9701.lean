import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第十七条（节选）　有关主管部门应当加强对水、电、气、热、通信网络等供应可靠性、安全性的监督管理。
应为事项正反记录核对
-/
def check_b18b82cdcd80_17 : Rule :=
  ⟨"有关主管部门", .duty, "加强对水、电、气、热、通信网络等供应可靠性、安全性的监督管理"⟩
theorem rule_b18b82cdcd80_17 (e : Evidence) :
    (review check_b18b82cdcd80_17 e = present check_b18b82cdcd80_17.mode ↔ eligible check_b18b82cdcd80_17 e ∧
      e.confirms check_b18b82cdcd80_17.conduct = .yes ∧ e.refutes check_b18b82cdcd80_17.conduct = .no) ∧
    (review check_b18b82cdcd80_17 e = absent check_b18b82cdcd80_17.mode ↔ eligible check_b18b82cdcd80_17 e ∧
      e.confirms check_b18b82cdcd80_17.conduct = .no ∧ e.refutes check_b18b82cdcd80_17.conduct = .yes) ∧
    (review check_b18b82cdcd80_17 e = .conflict ↔ eligible check_b18b82cdcd80_17 e ∧
      e.confirms check_b18b82cdcd80_17.conduct = .yes ∧ e.refutes check_b18b82cdcd80_17.conduct = .yes) :=
  outcomes check_b18b82cdcd80_17 e
example : tests check_b18b82cdcd80_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第三十四条（节选）　对确需企业提出申请的惠企政策，有关部门应当编制兑现事项清单和办事指南，并向社会公布。
应为事项正反记录核对
-/
def check_b18b82cdcd80_34 : Rule :=
  ⟨"对确需企业提出申请的惠企政策，有关部门", .duty, "编制兑现事项清单和办事指南，并向社会公布"⟩
theorem rule_b18b82cdcd80_34 (e : Evidence) :
    (review check_b18b82cdcd80_34 e = present check_b18b82cdcd80_34.mode ↔ eligible check_b18b82cdcd80_34 e ∧
      e.confirms check_b18b82cdcd80_34.conduct = .yes ∧ e.refutes check_b18b82cdcd80_34.conduct = .no) ∧
    (review check_b18b82cdcd80_34 e = absent check_b18b82cdcd80_34.mode ↔ eligible check_b18b82cdcd80_34 e ∧
      e.confirms check_b18b82cdcd80_34.conduct = .no ∧ e.refutes check_b18b82cdcd80_34.conduct = .yes) ∧
    (review check_b18b82cdcd80_34 e = .conflict ↔ eligible check_b18b82cdcd80_34 e ∧
      e.confirms check_b18b82cdcd80_34.conduct = .yes ∧ e.refutes check_b18b82cdcd80_34.conduct = .yes) :=
  outcomes check_b18b82cdcd80_34 e
example : tests check_b18b82cdcd80_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第四十九条（节选）　有关部门应当按照国家和省规定的行政裁量权基准，规范开展行政执法工作。
应为事项正反记录核对
-/
def check_b18b82cdcd80_49 : Rule :=
  ⟨"有关部门", .duty, "按照国家和省规定的行政裁量权基准，规范开展行政执法工作"⟩
theorem rule_b18b82cdcd80_49 (e : Evidence) :
    (review check_b18b82cdcd80_49 e = present check_b18b82cdcd80_49.mode ↔ eligible check_b18b82cdcd80_49 e ∧
      e.confirms check_b18b82cdcd80_49.conduct = .yes ∧ e.refutes check_b18b82cdcd80_49.conduct = .no) ∧
    (review check_b18b82cdcd80_49 e = absent check_b18b82cdcd80_49.mode ↔ eligible check_b18b82cdcd80_49 e ∧
      e.confirms check_b18b82cdcd80_49.conduct = .no ∧ e.refutes check_b18b82cdcd80_49.conduct = .yes) ∧
    (review check_b18b82cdcd80_49 e = .conflict ↔ eligible check_b18b82cdcd80_49 e ∧
      e.confirms check_b18b82cdcd80_49.conduct = .yes ∧ e.refutes check_b18b82cdcd80_49.conduct = .yes) :=
  outcomes check_b18b82cdcd80_49 e
example : tests check_b18b82cdcd80_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第三十五条（节选）　物业服务人应当按照物业服务合同约定指派项目负责人。
应为事项正反记录核对
-/
def check_c919c7221288_35 : Rule :=
  ⟨"物业服务人", .duty, "按照物业服务合同约定指派项目负责人"⟩
theorem rule_c919c7221288_35 (e : Evidence) :
    (review check_c919c7221288_35 e = present check_c919c7221288_35.mode ↔ eligible check_c919c7221288_35 e ∧
      e.confirms check_c919c7221288_35.conduct = .yes ∧ e.refutes check_c919c7221288_35.conduct = .no) ∧
    (review check_c919c7221288_35 e = absent check_c919c7221288_35.mode ↔ eligible check_c919c7221288_35 e ∧
      e.confirms check_c919c7221288_35.conduct = .no ∧ e.refutes check_c919c7221288_35.conduct = .yes) ∧
    (review check_c919c7221288_35 e = .conflict ↔ eligible check_c919c7221288_35 e ∧
      e.confirms check_c919c7221288_35.conduct = .yes ∧ e.refutes check_c919c7221288_35.conduct = .yes) :=
  outcomes check_c919c7221288_35 e
example : tests check_c919c7221288_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第五十四条（节选）　业主大会可以在业主大会议事规则和管理规约中约定住宅专项维修资金的使用采取异议表决方式。
可选事项正反记录核对
-/
def check_c919c7221288_54 : Rule :=
  ⟨"业主大会", .choice, "在业主大会议事规则和管理规约中约定住宅专项维修资金的使用采取异议表决方式"⟩
theorem rule_c919c7221288_54 (e : Evidence) :
    (review check_c919c7221288_54 e = present check_c919c7221288_54.mode ↔ eligible check_c919c7221288_54 e ∧
      e.confirms check_c919c7221288_54.conduct = .yes ∧ e.refutes check_c919c7221288_54.conduct = .no) ∧
    (review check_c919c7221288_54 e = absent check_c919c7221288_54.mode ↔ eligible check_c919c7221288_54 e ∧
      e.confirms check_c919c7221288_54.conduct = .no ∧ e.refutes check_c919c7221288_54.conduct = .yes) ∧
    (review check_c919c7221288_54 e = .conflict ↔ eligible check_c919c7221288_54 e ∧
      e.confirms check_c919c7221288_54.conduct = .yes ∧ e.refutes check_c919c7221288_54.conduct = .yes) :=
  outcomes check_c919c7221288_54 e
example : tests check_c919c7221288_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第二十六条（节选）　历史城区、历史文化街区、历史文化名镇、历史地段保护范围内现有建筑物、构筑物与传统格局和历史风貌有严重冲突的，应当进行整治改善，逐步恢复传统格局和历史风貌。
应为事项正反记录核对
-/
def check_906544868dc1_26 : Rule :=
  ⟨"历史城区、历史文化街区、历史文化名镇、历史地段保护范围内现有建筑物、构筑物与传统格局和历史风貌有严重冲突的，", .duty, "进行整治改善，逐步恢复传统格局和历史风貌"⟩
theorem rule_906544868dc1_26 (e : Evidence) :
    (review check_906544868dc1_26 e = present check_906544868dc1_26.mode ↔ eligible check_906544868dc1_26 e ∧
      e.confirms check_906544868dc1_26.conduct = .yes ∧ e.refutes check_906544868dc1_26.conduct = .no) ∧
    (review check_906544868dc1_26 e = absent check_906544868dc1_26.mode ↔ eligible check_906544868dc1_26 e ∧
      e.confirms check_906544868dc1_26.conduct = .no ∧ e.refutes check_906544868dc1_26.conduct = .yes) ∧
    (review check_906544868dc1_26 e = .conflict ↔ eligible check_906544868dc1_26 e ∧
      e.confirms check_906544868dc1_26.conduct = .yes ∧ e.refutes check_906544868dc1_26.conduct = .yes) :=
  outcomes check_906544868dc1_26 e
example : tests check_906544868dc1_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第十九条（节选）　紧急情况结束后，电力企业应当依法向林业或者园林绿化主管部门办理砍伐林木的相关手续。
应为事项正反记录核对
-/
def check_60f694c8ea35_19 : Rule :=
  ⟨"紧急情况结束后，电力企业", .duty, "依法向林业或者园林绿化主管部门办理砍伐林木的相关手续"⟩
theorem rule_60f694c8ea35_19 (e : Evidence) :
    (review check_60f694c8ea35_19 e = present check_60f694c8ea35_19.mode ↔ eligible check_60f694c8ea35_19 e ∧
      e.confirms check_60f694c8ea35_19.conduct = .yes ∧ e.refutes check_60f694c8ea35_19.conduct = .no) ∧
    (review check_60f694c8ea35_19 e = absent check_60f694c8ea35_19.mode ↔ eligible check_60f694c8ea35_19 e ∧
      e.confirms check_60f694c8ea35_19.conduct = .no ∧ e.refutes check_60f694c8ea35_19.conduct = .yes) ∧
    (review check_60f694c8ea35_19 e = .conflict ↔ eligible check_60f694c8ea35_19 e ∧
      e.confirms check_60f694c8ea35_19.conduct = .yes ∧ e.refutes check_60f694c8ea35_19.conduct = .yes) :=
  outcomes check_60f694c8ea35_19 e
example : tests check_60f694c8ea35_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
