import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第二十五条（节选）　地下管线工程的勘察、测绘、设计、施工和监理单位，应当具有相应的资质等级，按照有关标准和要求参与地下管线工程建设，并对所完成的工作质量负责。
并列行为核对
-/
def check_cb9c55c4cc90_25 : Rule := ⟨"地下管线工程的勘察、测绘、设计、施工和监理单位，", "具有相应的资质等级，按照有关标准和要求参与地下管线工程建设", .none, "对所完成的工作质量负责"⟩
theorem rule_cb9c55c4cc90_25 (e : Evidence) :
    review check_cb9c55c4cc90_25 e = .met ↔ fulfilled check_cb9c55c4cc90_25 e :=
  met_iff check_cb9c55c4cc90_25 e
example : tests check_cb9c55c4cc90_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第二十条（节选）　自然资源和规划、应急管理、水利等有关部门，应当按照各自工作职责，结合实际情况制定城市山体保护年度地质灾害防治方案和突发性地质灾害应急预案并组织实施。
并列行为核对
-/
def check_01a0ac92ed24_20 : Rule := ⟨"自然资源和规划、应急管理、水利等有关部门，", "按照各自工作职责，结合实际情况制定城市山体保护年度地质灾害防治方案和突发性地质灾害应急预案", .none, "组织实施"⟩
theorem rule_01a0ac92ed24_20 (e : Evidence) :
    review check_01a0ac92ed24_20 e = .met ↔ fulfilled check_01a0ac92ed24_20 e :=
  met_iff check_01a0ac92ed24_20 e
example : tests check_01a0ac92ed24_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第十七条（节选）　任何单位和个人临时占用街道两侧和公共场所，应当经市容和环境卫生主管部门同意后，按照有关规定办理审批手续，并保持周围整洁，
并列行为核对
-/
def check_b059d200837b_17 : Rule := ⟨"任何单位和个人临时占用街道两侧和公共场所，", "经市容和环境卫生主管部门同意后，按照有关规定办理审批手续", .none, "保持周围整洁"⟩
theorem rule_b059d200837b_17 (e : Evidence) :
    review check_b059d200837b_17 e = .met ↔ fulfilled check_b059d200837b_17 e :=
  met_iff check_b059d200837b_17 e
example : tests check_b059d200837b_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第四十四条（节选）　因建设等特殊原因确需拆除、迁移、改建、封闭环境卫生设施的，建设单位应当报有关主管部门批准，并按照规划重新建设，
并列行为核对
-/
def check_b059d200837b_44 : Rule := ⟨"因建设等特殊原因确需拆除、迁移、改建、封闭环境卫生设施的，建设单位", "报有关主管部门批准", .none, "按照规划重新建设"⟩
theorem rule_b059d200837b_44 (e : Evidence) :
    review check_b059d200837b_44 e = .met ↔ fulfilled check_b059d200837b_44 e :=
  met_iff check_b059d200837b_44 e
example : tests check_b059d200837b_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第三十条（节选）　在御窑厂遗址保护范围和建设控制地带内拍摄涉及文物与遗址的电影、电视等影像资料，拍摄单位应当在御窑厂遗址保护管理机构文物管理人员的监督下进行拍摄，并采取必要措施确保文物安全。
并列行为核对
-/
def check_8e12f0863989_30 : Rule := ⟨"在御窑厂遗址保护范围和建设控制地带内拍摄涉及文物与遗址的电影、电视等影像资料，拍摄单位", "在御窑厂遗址保护管理机构文物管理人员的监督下进行拍摄", .none, "采取必要措施确保文物安全"⟩
theorem rule_8e12f0863989_30 (e : Evidence) :
    review check_8e12f0863989_30 e = .met ↔ fulfilled check_8e12f0863989_30 e :=
  met_iff check_8e12f0863989_30 e
example : tests check_8e12f0863989_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当依据陶瓷文化保护专项规划，对实行区域性整体保护的特定区域，制定保护方案，并组织实施。
并列行为核对
-/
def check_1b8a3df69929_22 : Rule := ⟨"市、县（市、区）人民政府", "依据陶瓷文化保护专项规划，对实行区域性整体保护的特定区域，制定保护方案", .none, "组织实施"⟩
theorem rule_1b8a3df69929_22 (e : Evidence) :
    review check_1b8a3df69929_22 e = .met ↔ fulfilled check_1b8a3df69929_22 e :=
  met_iff check_1b8a3df69929_22 e
example : tests check_1b8a3df69929_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第十三条（节选）　风景名胜区管委会应当对风景名胜区内的革命旧址旧居、文物古迹、重要自然景观资源、古树名木、野生动植物和特殊地质遗迹进行调查、鉴定，建立档案，设立保护标识，并按照有关法律、法规的规定制定相应的保护措施。
并列行为核对
-/
def check_c261f9d6802e_13 : Rule := ⟨"风景名胜区管委会", "对风景名胜区内的革命旧址旧居、文物古迹、重要自然景观资源、古树名木、野生动植物和特殊地质遗迹进行调查、鉴定，建立档案，设立保护标识", .none, "按照有关法律、法规的规定制定相应的保护措施"⟩
theorem rule_c261f9d6802e_13 (e : Evidence) :
    review check_c261f9d6802e_13 e = .met ↔ fulfilled check_c261f9d6802e_13 e :=
  met_iff check_c261f9d6802e_13 e
example : tests check_c261f9d6802e_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
