import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第十七条（节选）　体现历史文化名城特色的建筑物、构筑物等人文景观，未纳入保护规划的，由市规划行政部门会同市文物、房产等有关行政部门进行勘查。
会同分工核对
-/
def check_cdd50cb917f6_17 : Rule := ⟨"体现历史文化名城特色的建筑物、构筑物等人文景观，未纳入保护规划的，", "市规划行政部门", .assignment, .joint, "市文物、房产等有关行政部门", "进行勘查"⟩
theorem rule_cdd50cb917f6_17 (e : Evidence) :
    review check_cdd50cb917f6_17 e = outcome .assignment (e check_cdd50cb917f6_17).performed ∧
      outcome .assignment (e check_cdd50cb917f6_17).performed ≠ .pending ↔
    corresponds check_cdd50cb917f6_17 e ∧ outcome .assignment (e check_cdd50cb917f6_17).performed ≠ .pending :=
  review_iff check_cdd50cb917f6_17 e
example : tests check_cdd50cb917f6_17 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第十条（节选）　政府投资建设的农田水利工程设施竣工后，由水行政主管部门或者有关部门会同水行政主管部门依法组织验收。
会同分工核对
-/
def check_3bf5821a4a0a_10 : Rule := ⟨"政府投资建设的农田水利工程设施竣工后，", "水行政主管部门或者有关部门", .assignment, .joint, "水行政主管部门", "依法组织验收"⟩
theorem rule_3bf5821a4a0a_10 (e : Evidence) :
    review check_3bf5821a4a0a_10 e = outcome .assignment (e check_3bf5821a4a0a_10).performed ∧
      outcome .assignment (e check_3bf5821a4a0a_10).performed ≠ .pending ↔
    corresponds check_3bf5821a4a0a_10 e ∧ outcome .assignment (e check_3bf5821a4a0a_10).performed ≠ .pending :=
  review_iff check_3bf5821a4a0a_10 e
example : tests check_3bf5821a4a0a_10 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第二十二条（节选）　制定或者调整工业热力价格由市物价部门会同市工业热力主管部门按照法定程序确定。
会同分工核对
-/
def check_e37fe7aefd50_22 : Rule := ⟨"制定或者调整工业热力价格", "市物价部门", .assignment, .joint, "市工业热力主管部门", "按照法定程序确定"⟩
theorem rule_e37fe7aefd50_22 (e : Evidence) :
    review check_e37fe7aefd50_22 e = outcome .assignment (e check_e37fe7aefd50_22).performed ∧
      outcome .assignment (e check_e37fe7aefd50_22).performed ≠ .pending ↔
    corresponds check_e37fe7aefd50_22 e ∧ outcome .assignment (e check_e37fe7aefd50_22).performed ≠ .pending :=
  review_iff check_e37fe7aefd50_22 e
example : tests check_e37fe7aefd50_22 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第十三条（节选）　非国家所有组织的档案归该组织所有，其使用国有资产形成的档案，由市或者县、区档案行政管理部门会同国有资产管理部门认定，属于国家所有部分，列入国有资产管理范围。
会同分工核对
-/
def check_f70145dd7620_13 : Rule := ⟨"非国家所有组织的档案归该组织所有，其使用国有资产形成的档案，", "市或者县、区档案行政管理部门", .assignment, .joint, "国有资产管理部门", "认定，属于国家所有部分，列入国有资产管理范围"⟩
theorem rule_f70145dd7620_13 (e : Evidence) :
    review check_f70145dd7620_13 e = outcome .assignment (e check_f70145dd7620_13).performed ∧
      outcome .assignment (e check_f70145dd7620_13).performed ≠ .pending ↔
    corresponds check_f70145dd7620_13 e ∧ outcome .assignment (e check_f70145dd7620_13).performed ≠ .pending :=
  review_iff check_f70145dd7620_13 e
example : tests check_f70145dd7620_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第十八条（节选）　在民用建筑工程竣工验收时，建设工程质量监督机构应当会同民用建筑节能管理机构，提出该工程项目的节能专项监督意见。
会同办理义务核对
-/
def check_55810b30d087_18 : Rule := ⟨"在民用建筑工程竣工验收时，", "建设工程质量监督机构", .duty, .joint, "民用建筑节能管理机构", "提出该工程项目的节能专项监督意见"⟩
theorem rule_55810b30d087_18 (e : Evidence) :
    review check_55810b30d087_18 e = outcome .duty (e check_55810b30d087_18).performed ∧
      outcome .duty (e check_55810b30d087_18).performed ≠ .pending ↔
    corresponds check_55810b30d087_18 e ∧ outcome .duty (e check_55810b30d087_18).performed ≠ .pending :=
  review_iff check_55810b30d087_18 e
example : tests check_55810b30d087_18 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第二十八条（节选）　坝、闸下最小泄流量，由市或者区、县（市）水务主管部门会同生态环境主管部门提出具体方案，报本级人民政府确定。
会同分工核对
-/
def check_f52b376657da_28 : Rule := ⟨"坝、闸下最小泄流量，", "市或者区、县（市）水务主管部门", .assignment, .joint, "生态环境主管部门", "提出具体方案，报本级人民政府确定"⟩
theorem rule_f52b376657da_28 (e : Evidence) :
    review check_f52b376657da_28 e = outcome .assignment (e check_f52b376657da_28).performed ∧
      outcome .assignment (e check_f52b376657da_28).performed ≠ .pending ↔
    corresponds check_f52b376657da_28 e ∧ outcome .assignment (e check_f52b376657da_28).performed ≠ .pending :=
  review_iff check_f52b376657da_28 e
example : tests check_f52b376657da_28 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第二十条（节选）　建立湿地保护小区由区、县（市）自然资源主管部门会同区、县（市）其他有关主管部门认定并提出申请，区、县（市）人民政府批准公布。
会同分工核对
-/
def check_72b2a6ac4a80_20 : Rule := ⟨"建立湿地保护小区", "区、县（市）自然资源主管部门", .assignment, .joint, "区、县（市）其他有关主管部门", "认定并提出申请，区、县（市）人民政府批准公布"⟩
theorem rule_72b2a6ac4a80_20 (e : Evidence) :
    review check_72b2a6ac4a80_20 e = outcome .assignment (e check_72b2a6ac4a80_20).performed ∧
      outcome .assignment (e check_72b2a6ac4a80_20).performed ≠ .pending ↔
    corresponds check_72b2a6ac4a80_20 e ∧ outcome .assignment (e check_72b2a6ac4a80_20).performed ≠ .pending :=
  review_iff check_72b2a6ac4a80_20 e
example : tests check_72b2a6ac4a80_20 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
