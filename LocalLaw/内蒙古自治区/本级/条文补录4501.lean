import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第六条（节选）　旗县级以上气象主管机构商同级有关部门编制人工影响天气年度工作计划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_7472505594c4_6 : Rule := ⟨"旗县级以上气象主管机构商同级有关部门编制人工影响天气年度工作计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_7472505594c4_6 (e : Evidence) : review check_7472505594c4_6 e = .met ↔ inOrder check_7472505594c4_6 e :=
  ordered_iff check_7472505594c4_6 e
example : tests check_7472505594c4_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第十九条（节选）　自治区人民政府经济和信息化部门会同同级管理节能工作的部门，按照有利于节能的原则编制工业结构调整目录，报自治区人民政府批准后公布实施。
报批后两项程序核对
-/
def check_bba3928a378a_19 : Rule := ⟨"自治区人民政府经济和信息化部门会同同级管理节能工作的部门，按照有利于节能的原则编制工业结构调整目录，", "报", "自治区人民政府", .approval, .publish, some .implement⟩
theorem rule_bba3928a378a_19 (e : Evidence) : review check_bba3928a378a_19 e = .met ↔ inOrder check_bba3928a378a_19 e :=
  ordered_iff check_bba3928a378a_19 e
example : tests check_bba3928a378a_19 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第三十八条（节选）　旗县级以上人民政府住房和城乡建设管理部门应当对既有建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命周期等情况进行调查统计和分析，制定既有建筑节能改造计划，明确节能改造的目标、范围和要求，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_bba3928a378a_38 : Rule := ⟨"旗县级以上人民政府住房和城乡建设管理部门应当对既有建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命周期等情况进行调查统计和分析，制定既有建筑节能改造计划，明确节能改造的目标、范围和要求，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_bba3928a378a_38 (e : Evidence) : review check_bba3928a378a_38 e = .met ↔ inOrder check_bba3928a378a_38 e :=
  ordered_iff check_bba3928a378a_38 e
example : tests check_bba3928a378a_38 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第十八条（节选）　引绰济辽工程管理单位综合平衡年度可调水量和兴安盟、通辽市年度用水需求计划，在优先保障水源地生活用水的前提下，制订引绰济辽工程年度水量调度方案，报自治区人民政府水行政主管部门批准后执行。
报批后单项程序核对
-/
def check_41255d3280e0_18 : Rule := ⟨"引绰济辽工程管理单位综合平衡年度可调水量和兴安盟、通辽市年度用水需求计划，在优先保障水源地生活用水的前提下，制订引绰济辽工程年度水量调度方案，", "报", "自治区人民政府水行政主管部门", .approval, .execute, none⟩
theorem rule_41255d3280e0_18 (e : Evidence) : review check_41255d3280e0_18 e = .met ↔ inOrder check_41255d3280e0_18 e :=
  ordered_iff check_41255d3280e0_18 e
example : tests check_41255d3280e0_18 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第十六条（节选）　旗县级以上人民政府住房和城乡建设行政主管部门应当对本行政区域内既有建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命周期等组织调查统计和分析，制定既有建筑节能改造计划，明确节能改造的目标、范围和要求，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_10b765ff0dd5_16 : Rule := ⟨"旗县级以上人民政府住房和城乡建设行政主管部门应当对本行政区域内既有建筑的建设年代、结构形式、用能系统、能源消耗指标、寿命周期等组织调查统计和分析，制定既有建筑节能改造计划，明确节能改造的目标、范围和要求，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_10b765ff0dd5_16 (e : Evidence) : review check_10b765ff0dd5_16 e = .met ↔ inOrder check_10b765ff0dd5_16 e :=
  ordered_iff check_10b765ff0dd5_16 e
example : tests check_10b765ff0dd5_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第九条（节选）　自治区行政区域内黄河、嫩江、西辽河等河湖保护和管理规划，由自治区人民政府水行政主管部门依据国家确定的重要江河、湖泊流域综合规划组织编制，报自治区人民政府批准后实施。
报批后单项程序核对
-/
def check_9e9a8bd937d9_9 : Rule := ⟨"自治区行政区域内黄河、嫩江、西辽河等河湖保护和管理规划，由自治区人民政府水行政主管部门依据国家确定的重要江河、湖泊流域综合规划组织编制，", "报", "自治区人民政府", .approval, .implement, none⟩
theorem rule_9e9a8bd937d9_9 (e : Evidence) : review check_9e9a8bd937d9_9 e = .met ↔ inOrder check_9e9a8bd937d9_9 e :=
  ordered_iff check_9e9a8bd937d9_9 e
example : tests check_9e9a8bd937d9_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第十五条（节选）　自治区行政区域内的界线测绘由自治区人民政府测绘行政主管部门会同自治区人民政府民政主管部门编制计划，报自治区人民政府批准后实施。
报批后单项程序核对
-/
def check_4b2772e0d3f8_15 : Rule := ⟨"自治区行政区域内的界线测绘由自治区人民政府测绘行政主管部门会同自治区人民政府民政主管部门编制计划，", "报", "自治区人民政府", .approval, .implement, none⟩
theorem rule_4b2772e0d3f8_15 (e : Evidence) : review check_4b2772e0d3f8_15 e = .met ↔ inOrder check_4b2772e0d3f8_15 e :=
  ordered_iff check_4b2772e0d3f8_15 e
example : tests check_4b2772e0d3f8_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第七条（节选）　自治区人民政府自然资源主管部门会同有关部门，依据全国矿产资源规划、自治区国民经济和社会发展规划、国土空间规划和地质调查成果等，编制自治区矿产资源规划，经自治区人民政府同意后，报国务院自然资源主管部门批准后实施。
报批后单项程序核对
-/
def check_4b2c6d067d90_7 : Rule := ⟨"自治区人民政府自然资源主管部门会同有关部门，依据全国矿产资源规划、自治区国民经济和社会发展规划、国土空间规划和地质调查成果等，编制自治区矿产资源规划，经自治区人民政府同意后，", "报", "国务院自然资源主管部门", .approval, .implement, none⟩
theorem rule_4b2c6d067d90_7 (e : Evidence) : review check_4b2c6d067d90_7 e = .met ↔ inOrder check_4b2c6d067d90_7 e :=
  ordered_iff check_4b2c6d067d90_7 e
example : tests check_4b2c6d067d90_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第十七条（节选）　草原统计调查项目由旗县级以上人民政府草原行政主管部门制定，报同级统计部门批准后实施。
报批后单项程序核对
-/
def check_0a9b6a3c3d84_17 : Rule := ⟨"草原统计调查项目由旗县级以上人民政府草原行政主管部门制定，", "报", "同级统计部门", .approval, .implement, none⟩
theorem rule_0a9b6a3c3d84_17 (e : Evidence) : review check_0a9b6a3c3d84_17 e = .met ↔ inOrder check_0a9b6a3c3d84_17 e :=
  ordered_iff check_0a9b6a3c3d84_17 e
example : tests check_0a9b6a3c3d84_17 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第十二条（节选）　旗县级以上人民政府地震工作主管部门或者机构应当根据国务院有关规定和上级地震监测台网规划，制定地震监测台网规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_92768b507d8b_12 : Rule := ⟨"旗县级以上人民政府地震工作主管部门或者机构应当根据国务院有关规定和上级地震监测台网规划，制定地震监测台网规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_92768b507d8b_12 (e : Evidence) : review check_92768b507d8b_12 e = .met ↔ inOrder check_92768b507d8b_12 e :=
  ordered_iff check_92768b507d8b_12 e
example : tests check_92768b507d8b_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
