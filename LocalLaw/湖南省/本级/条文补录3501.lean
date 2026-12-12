import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第十九条（节选）　未利用地的开发应当在保护和改善生态环境、防止水土流失的前提下，经过科学论证和评估，经依法批准后方可进行。
事前手续条件分支
-/
def check_7d17c1adf523_19 : Rule := ⟨"未利用地的开发应当在保护和改善生态环境、防止水土流失的前提下，经过科学论证和评估，", .prerequisite, "依法批准", .approval, "进行"⟩
theorem rule_7d17c1adf523_19 (e : Evidence) :
    review check_7d17c1adf523_19 e = .satisfied ↔ completed check_7d17c1adf523_19 e :=
  completed_iff check_7d17c1adf523_19 e
example : tests check_7d17c1adf523_19 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第十七条（节选）　修改城镇体系规划、城市总体规划、县城总体规划、专项规划、控制性详细规划和镇规划、乡规划前，规划组织编制机关应当对原规划的实施情况进行评估总结，并向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_b1c5fb2e22f5_17 : Rule := ⟨"修改城镇体系规划、城市总体规划、县城总体规划、专项规划、控制性详细规划和镇规划、乡规划前，规划组织编制机关应当对原规划的实施情况进行评估总结，并向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_b1c5fb2e22f5_17 (e : Evidence) :
    review check_b1c5fb2e22f5_17 e = .satisfied ↔ completed check_b1c5fb2e22f5_17 e :=
  completed_iff check_b1c5fb2e22f5_17 e
example : tests check_b1c5fb2e22f5_17 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第二十五条（节选）　在武陵源世界自然遗产保护范围内开设新的旅游项目，必须进行环境影响评价，并按照有关规定，经生态环境主管部门审查同意后，方可依法办理报批手续。
事前手续条件分支
-/
def check_74947b0dd3d5_25 : Rule := ⟨"在武陵源世界自然遗产保护范围内开设新的旅游项目，必须进行环境影响评价，并按照有关规定，", .prerequisite, "生态环境主管部门审查同意", .examinationConsent, "依法办理报批手续"⟩
theorem rule_74947b0dd3d5_25 (e : Evidence) :
    review check_74947b0dd3d5_25 e = .satisfied ↔ completed check_74947b0dd3d5_25 e :=
  completed_iff check_74947b0dd3d5_25 e
example : tests check_74947b0dd3d5_25 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第二十三条（节选）　在航站楼、机场地区内的广场和停车场散发广告、宣传品，开展募捐活动，拍摄影视片，举办展销会、促销会、文娱、体育等活动，应当经机场管理机构同意后方可进行。
事前手续条件分支
-/
def check_98fe292538e0_23 : Rule := ⟨"在航站楼、机场地区内的广场和停车场散发广告、宣传品，开展募捐活动，拍摄影视片，举办展销会、促销会、文娱、体育等活动，", .prerequisite, "机场管理机构同意", .consent, "进行"⟩
theorem rule_98fe292538e0_23 (e : Evidence) :
    review check_98fe292538e0_23 e = .satisfied ↔ completed check_98fe292538e0_23 e :=
  completed_iff check_98fe292538e0_23 e
example : tests check_98fe292538e0_23 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第二十条（节选）　在天然水域捕捞三角帆蚌、皱纹冠蚌、背瘤丽蚌、失衡丽蚌等贝类，须经当地县（市）渔业渔政主管部门批准。
必经手续要求
-/
def check_120c656d809b_20 : Rule := ⟨"在天然水域捕捞三角帆蚌、皱纹冠蚌、背瘤丽蚌、失衡丽蚌等贝类，", .duty, "当地县（市）渔业渔政主管部门批准", .approval, ""⟩
theorem rule_120c656d809b_20 (e : Evidence) :
    review check_120c656d809b_20 e = .satisfied ↔ completed check_120c656d809b_20 e :=
  completed_iff check_120c656d809b_20 e
example : tests check_120c656d809b_20 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
