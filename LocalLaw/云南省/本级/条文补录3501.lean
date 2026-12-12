import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第十三条（节选）　丽江古城的道路和河道因通讯、电力、有线电视、供排水、消防等公益性基础设施建设需要开挖的，应当提出开挖和修复方案，向丽江古城保护管理机构提出申请，经批准后方可实施。
事前手续条件分支
-/
def check_94c6a4fb732b_13 : Rule := ⟨"丽江古城的道路和河道因通讯、电力、有线电视、供排水、消防等公益性基础设施建设需要开挖的，应当提出开挖和修复方案，向丽江古城保护管理机构提出申请，", .prerequisite, "批准", .approval, "实施"⟩
theorem rule_94c6a4fb732b_13 (e : Evidence) :
    review check_94c6a4fb732b_13 e = .satisfied ↔ completed check_94c6a4fb732b_13 e :=
  completed_iff check_94c6a4fb732b_13 e
example : tests check_94c6a4fb732b_13 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第二十一条（节选）　丽江古城内的施工场地应当设置安全标志和护栏，未经批准不得占地占道堆放建筑材料以及其他堆积物。
未办手续禁止分支
-/
def check_94c6a4fb732b_21 : Rule := ⟨"丽江古城内的施工场地应当设置安全标志和护栏，", .prohibition, "批准", .approval, "占地占道堆放建筑材料以及其他堆积物"⟩
theorem rule_94c6a4fb732b_21 (e : Evidence) :
    review check_94c6a4fb732b_21 e = .satisfied ↔ completed check_94c6a4fb732b_21 e :=
  completed_iff check_94c6a4fb732b_21 e
example : tests check_94c6a4fb732b_21 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第十六条（节选）　口岸开放范围内尚未正式启用的作业区，因口岸建设、应急保障等情形需要临时启用的，应当经省人民政府口岸主管部门商口岸查验机构等单位同意。
必经手续要求
-/
def check_0d599cdc0152_16 : Rule := ⟨"口岸开放范围内尚未正式启用的作业区，因口岸建设、应急保障等情形需要临时启用的，", .duty, "省人民政府口岸主管部门商口岸查验机构等单位同意", .consent, ""⟩
theorem rule_0d599cdc0152_16 (e : Evidence) :
    review check_0d599cdc0152_16 e = .satisfied ↔ completed check_0d599cdc0152_16 e :=
  completed_iff check_0d599cdc0152_16 e
example : tests check_0d599cdc0152_16 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第四十七条（节选）　符合国土空间规划，确需改变该幅土地建设用途的，应当经设区的市、县（市）人民政府自然资源主管部门同意，
必经手续要求
-/
def check_05f6355fd45e_47 : Rule := ⟨"符合国土空间规划，确需改变该幅土地建设用途的，", .duty, "设区的市、县（市）人民政府自然资源主管部门同意", .consent, ""⟩
theorem rule_05f6355fd45e_47 (e : Evidence) :
    review check_05f6355fd45e_47 e = .satisfied ↔ completed check_05f6355fd45e_47 e :=
  completed_iff check_05f6355fd45e_47 e
example : tests check_05f6355fd45e_47 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第三十条（节选）　取得房屋部分所有权的房地产抵押，应当经其他所有权人书面同意。
必经手续要求
-/
def check_0b2ce50a859b_30 : Rule := ⟨"取得房屋部分所有权的房地产抵押，", .duty, "其他所有权人书面同意", .consent, ""⟩
theorem rule_0b2ce50a859b_30 (e : Evidence) :
    review check_0b2ce50a859b_30 e = .satisfied ↔ completed check_0b2ce50a859b_30 e :=
  completed_iff check_0b2ce50a859b_30 e
example : tests check_0b2ce50a859b_30 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第十三条（节选）　州（市）无线电管理机构编制的保护规划和划定保护区的具体方案，在报本级人民政府批准前应当经省无线电管理机构审查同意。
必经手续要求
-/
def check_7de1530649c5_13 : Rule := ⟨"州（市）无线电管理机构编制的保护规划和划定保护区的具体方案，在报本级人民政府批准前", .duty, "省无线电管理机构审查同意", .examinationConsent, ""⟩
theorem rule_7de1530649c5_13 (e : Evidence) :
    review check_7de1530649c5_13 e = .satisfied ↔ completed check_7de1530649c5_13 e :=
  completed_iff check_7de1530649c5_13 e
example : tests check_7de1530649c5_13 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第二十八条（节选）　在生态保护核心区从事科研、考古、影视拍摄工作，举办体育赛事、文化活动的，应当经通海县人民政府湖泊管理机构批准。
必经手续要求
-/
def check_3987c82b6028_28 : Rule := ⟨"在生态保护核心区从事科研、考古、影视拍摄工作，举办体育赛事、文化活动的，", .duty, "通海县人民政府湖泊管理机构批准", .approval, ""⟩
theorem rule_3987c82b6028_28 (e : Evidence) :
    review check_3987c82b6028_28 e = .satisfied ↔ completed check_3987c82b6028_28 e :=
  completed_iff check_3987c82b6028_28 e
example : tests check_3987c82b6028_28 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第三十六条（节选）　采伐被占用、征收、征用或者流转林地上林木的，应当向所在地县级以上人民政府林业主管部门申请办理林木采伐许可证，未经批准不得采伐。
未办手续禁止分支
-/
def check_728fa0ad8392_36 : Rule := ⟨"采伐被占用、征收、征用或者流转林地上林木的，应当向所在地县级以上人民政府林业主管部门申请办理林木采伐许可证，", .prohibition, "批准", .approval, "采伐"⟩
theorem rule_728fa0ad8392_36 (e : Evidence) :
    review check_728fa0ad8392_36 e = .satisfied ↔ completed check_728fa0ad8392_36 e :=
  completed_iff check_728fa0ad8392_36 e
example : tests check_728fa0ad8392_36 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第二十四条（节选）　民族乡一经设立，未经省人民政府批准，不得撤销、更名、变更行政区域界线和迁移人民政府驻地。
未办手续禁止分支
-/
def check_2591f34581ed_24 : Rule := ⟨"民族乡一经设立，", .prohibition, "省人民政府批准", .approval, "撤销、更名、变更行政区域界线和迁移人民政府驻地"⟩
theorem rule_2591f34581ed_24 (e : Evidence) :
    review check_2591f34581ed_24 e = .satisfied ↔ completed check_2591f34581ed_24 e :=
  completed_iff check_2591f34581ed_24 e
example : tests check_2591f34581ed_24 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第十条（节选）　在城市规划区内使用宅基地新建、改建、扩建房屋应当按照规划要求进行建设，未经批准不得扩大建筑面积或者在屋顶、地下进行加层等行为。
未办手续禁止分支
-/
def check_b9e686adc1df_10 : Rule := ⟨"在城市规划区内使用宅基地新建、改建、扩建房屋应当按照规划要求进行建设，", .prohibition, "批准", .approval, "扩大建筑面积或者在屋顶、地下进行加层等行为"⟩
theorem rule_b9e686adc1df_10 (e : Evidence) :
    review check_b9e686adc1df_10 e = .satisfied ↔ completed check_b9e686adc1df_10 e :=
  completed_iff check_b9e686adc1df_10 e
example : tests check_b9e686adc1df_10 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第十八条（节选）　阳宗海保护区内的新建、改建、扩建项目应当符合国土空间规划、保护区专项规划和产业政策，并经管理机构依法批准，方可组织实施。
事前手续条件分支
-/
def check_a6c1c93fcfac_18 : Rule := ⟨"阳宗海保护区内的新建、改建、扩建项目应当符合国土空间规划、保护区专项规划和产业政策，并", .prerequisite, "管理机构依法批准", .approval, "组织实施"⟩
theorem rule_a6c1c93fcfac_18 (e : Evidence) :
    review check_a6c1c93fcfac_18 e = .satisfied ↔ completed check_a6c1c93fcfac_18 e :=
  completed_iff check_a6c1c93fcfac_18 e
example : tests check_a6c1c93fcfac_18 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第二十九条（节选）　在生态保护核心区开展科研、考古、影视拍摄、大型水上和水下活动或者其他涉及资源保护和利用的活动，在确保环境和水体不受污染的前提下，依法经管理机构、有关行业主管部门批准后方可实施。
事前手续条件分支
-/
def check_a6c1c93fcfac_29 : Rule := ⟨"在生态保护核心区开展科研、考古、影视拍摄、大型水上和水下活动或者其他涉及资源保护和利用的活动，在确保环境和水体不受污染的前提下，依法", .prerequisite, "管理机构、有关行业主管部门批准", .approval, "实施"⟩
theorem rule_a6c1c93fcfac_29 (e : Evidence) :
    review check_a6c1c93fcfac_29 e = .satisfied ↔ completed check_a6c1c93fcfac_29 e :=
  completed_iff check_a6c1c93fcfac_29 e
example : tests check_a6c1c93fcfac_29 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
