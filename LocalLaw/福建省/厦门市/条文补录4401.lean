import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第十六条（节选）　城市设计由市城乡规划主管部门会同相关单位组织编制，对规划区域内的建筑、公共空间的形态、布局和景观控制提出规划管理的要求。
会同分工核对
-/
def check_480b70ef33e5_16 : Rule := ⟨"城市设计", "市城乡规划主管部门", .assignment, .joint, "相关单位", "组织编制，对规划区域内的建筑、公共空间的形态、布局和景观控制提出规划管理的要求"⟩
theorem rule_480b70ef33e5_16 (e : Evidence) :
    review check_480b70ef33e5_16 e = outcome .assignment (e check_480b70ef33e5_16).performed ∧
      outcome .assignment (e check_480b70ef33e5_16).performed ≠ .pending ↔
    corresponds check_480b70ef33e5_16 e ∧ outcome .assignment (e check_480b70ef33e5_16).performed ≠ .pending :=
  review_iff check_480b70ef33e5_16 e
example : tests check_480b70ef33e5_16 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第八条（节选）　需出让砂、石、土采矿权的，由市资源规划管理部门会同市建设、生态环境、林业、园林绿化、农业、水利、水土保持等行政管理部门进行会审，确定开采方案和治理方案。
会同分工核对
-/
def check_ec0c86a69adf_8 : Rule := ⟨"需出让砂、石、土采矿权的，", "市资源规划管理部门", .assignment, .joint, "市建设、生态环境、林业、园林绿化、农业、水利、水土保持等行政管理部门", "进行会审，确定开采方案和治理方案"⟩
theorem rule_ec0c86a69adf_8 (e : Evidence) :
    review check_ec0c86a69adf_8 e = outcome .assignment (e check_ec0c86a69adf_8).performed ∧
      outcome .assignment (e check_ec0c86a69adf_8).performed ≠ .pending ↔
    corresponds check_ec0c86a69adf_8 e ∧ outcome .assignment (e check_ec0c86a69adf_8).performed ≠ .pending :=
  review_iff check_ec0c86a69adf_8 e
example : tests check_ec0c86a69adf_8 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第三十一条（节选）　市、区节能行政主管部门应当会同有关部门，组织实施节能示范项目和重点节能工程。
会同办理义务核对
-/
def check_ea9fad361c4a_31 : Rule := ⟨"", "市、区节能行政主管部门", .duty, .joint, "有关部门", "组织实施节能示范项目和重点节能工程"⟩
theorem rule_ea9fad361c4a_31 (e : Evidence) :
    review check_ea9fad361c4a_31 e = outcome .duty (e check_ea9fad361c4a_31).performed ∧
      outcome .duty (e check_ea9fad361c4a_31).performed ≠ .pending ↔
    corresponds check_ea9fad361c4a_31 e ∧ outcome .duty (e check_ea9fad361c4a_31).performed ≠ .pending :=
  review_iff check_ea9fad361c4a_31 e
example : tests check_ea9fad361c4a_31 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
