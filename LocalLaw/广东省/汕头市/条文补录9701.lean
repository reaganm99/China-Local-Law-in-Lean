import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第十条（节选）　城市供水设施建设应当由具有相应资质的设计、施工、监理单位承担，并符合国家、行业或者地方的相关技术标准和规范。
应为事项正反记录核对
-/
def check_1483ca679844_10 : Rule :=
  ⟨"城市供水设施建设", .duty, "由具有相应资质的设计、施工、监理单位承担，并符合国家、行业或者地方的相关技术标准和规范"⟩
theorem rule_1483ca679844_10 (e : Evidence) :
    (review check_1483ca679844_10 e = present check_1483ca679844_10.mode ↔ eligible check_1483ca679844_10 e ∧
      e.confirms check_1483ca679844_10.conduct = .yes ∧ e.refutes check_1483ca679844_10.conduct = .no) ∧
    (review check_1483ca679844_10 e = absent check_1483ca679844_10.mode ↔ eligible check_1483ca679844_10 e ∧
      e.confirms check_1483ca679844_10.conduct = .no ∧ e.refutes check_1483ca679844_10.conduct = .yes) ∧
    (review check_1483ca679844_10 e = .conflict ↔ eligible check_1483ca679844_10 e ∧
      e.confirms check_1483ca679844_10.conduct = .yes ∧ e.refutes check_1483ca679844_10.conduct = .yes) :=
  outcomes check_1483ca679844_10 e
example : tests check_1483ca679844_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第十条（节选）　旅游行政主管部门或者管理旅游工作的部门应当会同发展和改革、规划、国土资源、建设、环境保护、城市管理、文化、林业、水务、海洋与渔业、宗教等部门，依法对旅游资源开发项目的开发情况进行监督检查，督促有关单位和个人按期实施开发项目。
应为事项正反记录核对
-/
def check_80080adb45c9_10 : Rule :=
  ⟨"旅游行政主管部门或者管理旅游工作的部门", .duty, "会同发展和改革、规划、国土资源、建设、环境保护、城市管理、文化、林业、水务、海洋与渔业、宗教等部门，依法对旅游资源开发项目的开发情况进行监督检查，督促有关单位和个人按期实施开发项目"⟩
theorem rule_80080adb45c9_10 (e : Evidence) :
    (review check_80080adb45c9_10 e = present check_80080adb45c9_10.mode ↔ eligible check_80080adb45c9_10 e ∧
      e.confirms check_80080adb45c9_10.conduct = .yes ∧ e.refutes check_80080adb45c9_10.conduct = .no) ∧
    (review check_80080adb45c9_10 e = absent check_80080adb45c9_10.mode ↔ eligible check_80080adb45c9_10 e ∧
      e.confirms check_80080adb45c9_10.conduct = .no ∧ e.refutes check_80080adb45c9_10.conduct = .yes) ∧
    (review check_80080adb45c9_10 e = .conflict ↔ eligible check_80080adb45c9_10 e ∧
      e.confirms check_80080adb45c9_10.conduct = .yes ∧ e.refutes check_80080adb45c9_10.conduct = .yes) :=
  outcomes check_80080adb45c9_10 e
example : tests check_80080adb45c9_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第二十条（节选）　旅游发展专项资金应当根据当地经济发展情况和旅游业发展需要逐步增加。
应为事项正反记录核对
-/
def check_80080adb45c9_20 : Rule :=
  ⟨"旅游发展专项资金", .duty, "根据当地经济发展情况和旅游业发展需要逐步增加"⟩
theorem rule_80080adb45c9_20 (e : Evidence) :
    (review check_80080adb45c9_20 e = present check_80080adb45c9_20.mode ↔ eligible check_80080adb45c9_20 e ∧
      e.confirms check_80080adb45c9_20.conduct = .yes ∧ e.refutes check_80080adb45c9_20.conduct = .no) ∧
    (review check_80080adb45c9_20 e = absent check_80080adb45c9_20.mode ↔ eligible check_80080adb45c9_20 e ∧
      e.confirms check_80080adb45c9_20.conduct = .no ∧ e.refutes check_80080adb45c9_20.conduct = .yes) ∧
    (review check_80080adb45c9_20 e = .conflict ↔ eligible check_80080adb45c9_20 e ∧
      e.confirms check_80080adb45c9_20.conduct = .yes ∧ e.refutes check_80080adb45c9_20.conduct = .yes) :=
  outcomes check_80080adb45c9_20 e
example : tests check_80080adb45c9_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第十四条（节选）　新建、改建、扩建电力线路工程项目设计方案应当根据项目涉及情形征求国土资源、城乡规划、住房和城乡建设、交通、林业和市政设施等行政管理部门意见。
应为事项正反记录核对
-/
def check_efe8b96558f0_14 : Rule :=
  ⟨"新建、改建、扩建电力线路工程项目设计方案", .duty, "根据项目涉及情形征求国土资源、城乡规划、住房和城乡建设、交通、林业和市政设施等行政管理部门意见"⟩
theorem rule_efe8b96558f0_14 (e : Evidence) :
    (review check_efe8b96558f0_14 e = present check_efe8b96558f0_14.mode ↔ eligible check_efe8b96558f0_14 e ∧
      e.confirms check_efe8b96558f0_14.conduct = .yes ∧ e.refutes check_efe8b96558f0_14.conduct = .no) ∧
    (review check_efe8b96558f0_14 e = absent check_efe8b96558f0_14.mode ↔ eligible check_efe8b96558f0_14 e ∧
      e.confirms check_efe8b96558f0_14.conduct = .no ∧ e.refutes check_efe8b96558f0_14.conduct = .yes) ∧
    (review check_efe8b96558f0_14 e = .conflict ↔ eligible check_efe8b96558f0_14 e ∧
      e.confirms check_efe8b96558f0_14.conduct = .yes ∧ e.refutes check_efe8b96558f0_14.conduct = .yes) :=
  outcomes check_efe8b96558f0_14 e
example : tests check_efe8b96558f0_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第二十四条（节选）　因条件限制，输电线路走廊确需穿越已批建用地并影响土地正常使用的，电力设施建设单位应当对土地使用权人给予补偿，补偿标准由电力设施建设单位与土地使用权人协商。
应为事项正反记录核对
-/
def check_efe8b96558f0_24 : Rule :=
  ⟨"因条件限制，输电线路走廊确需穿越已批建用地并影响土地正常使用的，电力设施建设单位", .duty, "对土地使用权人给予补偿，补偿标准由电力设施建设单位与土地使用权人协商"⟩
theorem rule_efe8b96558f0_24 (e : Evidence) :
    (review check_efe8b96558f0_24 e = present check_efe8b96558f0_24.mode ↔ eligible check_efe8b96558f0_24 e ∧
      e.confirms check_efe8b96558f0_24.conduct = .yes ∧ e.refutes check_efe8b96558f0_24.conduct = .no) ∧
    (review check_efe8b96558f0_24 e = absent check_efe8b96558f0_24.mode ↔ eligible check_efe8b96558f0_24 e ∧
      e.confirms check_efe8b96558f0_24.conduct = .no ∧ e.refutes check_efe8b96558f0_24.conduct = .yes) ∧
    (review check_efe8b96558f0_24 e = .conflict ↔ eligible check_efe8b96558f0_24 e ∧
      e.confirms check_efe8b96558f0_24.conduct = .yes ∧ e.refutes check_efe8b96558f0_24.conduct = .yes) :=
  outcomes check_efe8b96558f0_24 e
example : tests check_efe8b96558f0_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第十六条（节选）　行政执法机关之间在行政执法过程中发生职责争议的，应当向共同的上一级行政执法监督机关申请协调或者裁决。
应为事项正反记录核对
-/
def check_b08768e9fe3f_16 : Rule :=
  ⟨"行政执法机关之间在行政执法过程中发生职责争议的，", .duty, "向共同的上一级行政执法监督机关申请协调或者裁决"⟩
theorem rule_b08768e9fe3f_16 (e : Evidence) :
    (review check_b08768e9fe3f_16 e = present check_b08768e9fe3f_16.mode ↔ eligible check_b08768e9fe3f_16 e ∧
      e.confirms check_b08768e9fe3f_16.conduct = .yes ∧ e.refutes check_b08768e9fe3f_16.conduct = .no) ∧
    (review check_b08768e9fe3f_16 e = absent check_b08768e9fe3f_16.mode ↔ eligible check_b08768e9fe3f_16 e ∧
      e.confirms check_b08768e9fe3f_16.conduct = .no ∧ e.refutes check_b08768e9fe3f_16.conduct = .yes) ∧
    (review check_b08768e9fe3f_16 e = .conflict ↔ eligible check_b08768e9fe3f_16 e ∧
      e.confirms check_b08768e9fe3f_16.conduct = .yes ∧ e.refutes check_b08768e9fe3f_16.conduct = .yes) :=
  outcomes check_b08768e9fe3f_16 e
example : tests check_b08768e9fe3f_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
