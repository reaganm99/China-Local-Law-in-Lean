import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第四十七条（节选）　列席会议的人员经会议主持人或者召集人同意，方可发言。
事前手续条件分支
-/
def check_b7c33371cae0_47 : Rule := ⟨"列席会议的人员", .prerequisite, "会议主持人或者召集人同意", .consent, "发言"⟩
theorem rule_b7c33371cae0_47 (e : Evidence) :
    review check_b7c33371cae0_47 e = .satisfied ↔ completed check_b7c33371cae0_47 e :=
  completed_iff check_b7c33371cae0_47 e
example : tests check_b7c33371cae0_47 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第十三条（节选）　学校体育设施确需改变性质和用途的，须经县级以上人民政府教育和体育行政部门同意，
必经手续要求
-/
def check_abbdf6758f1d_13 : Rule := ⟨"学校体育设施确需改变性质和用途的，", .duty, "县级以上人民政府教育和体育行政部门同意", .consent, ""⟩
theorem rule_abbdf6758f1d_13 (e : Evidence) :
    review check_abbdf6758f1d_13 e = .satisfied ↔ completed check_abbdf6758f1d_13 e :=
  completed_iff check_abbdf6758f1d_13 e
example : tests check_abbdf6758f1d_13 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第十二条（节选）　使用城市公共供水的单位和个人，需自建二次供水设施的，应当经城市公共供水单位审核同意，
必经手续要求
-/
def check_30a492a1f802_12 : Rule := ⟨"使用城市公共供水的单位和个人，需自建二次供水设施的，", .duty, "城市公共供水单位审核同意", .reviewConsent, ""⟩
theorem rule_30a492a1f802_12 (e : Evidence) :
    review check_30a492a1f802_12 e = .satisfied ↔ completed check_30a492a1f802_12 e :=
  completed_iff check_30a492a1f802_12 e
example : tests check_30a492a1f802_12 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第二十九条（节选）　确需占用林地的，应当经县级以上人民政府林业主管部门审核同意，
必经手续要求
-/
def check_06e6f8ea9e51_29 : Rule := ⟨"确需占用林地的，", .duty, "县级以上人民政府林业主管部门审核同意", .reviewConsent, ""⟩
theorem rule_06e6f8ea9e51_29 (e : Evidence) :
    review check_06e6f8ea9e51_29 e = .satisfied ↔ completed check_06e6f8ea9e51_29 e :=
  completed_iff check_06e6f8ea9e51_29 e
example : tests check_06e6f8ea9e51_29 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第十三条（节选）　需要使用有条件共享类数据的，经提供数据的政务服务实施机构审核同意，方可提供共享服务。
事前手续条件分支
-/
def check_85f02f3fc469_13 : Rule := ⟨"需要使用有条件共享类数据的，", .prerequisite, "提供数据的政务服务实施机构审核同意", .reviewConsent, "提供共享服务"⟩
theorem rule_85f02f3fc469_13 (e : Evidence) :
    review check_85f02f3fc469_13 e = .satisfied ↔ completed check_85f02f3fc469_13 e :=
  completed_iff check_85f02f3fc469_13 e
example : tests check_85f02f3fc469_13 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第二十七条（节选）　严格森林公园林地征收、征用、占用审批，未经批准不得改变森林公园林地性质和用途。
未办手续禁止分支
-/
def check_11f5a6be7026_27 : Rule := ⟨"严格森林公园林地征收、征用、占用审批，", .prohibition, "批准", .approval, "改变森林公园林地性质和用途"⟩
theorem rule_11f5a6be7026_27 (e : Evidence) :
    review check_11f5a6be7026_27 e = .satisfied ↔ completed check_11f5a6be7026_27 e :=
  completed_iff check_11f5a6be7026_27 e
example : tests check_11f5a6be7026_27 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第二十三条（节选）　从事经营性充灌、施放升空气球的单位和个人，须经县级以上气象主管部门技术资格认定后，方可向工商行政主管部门申请办理开业手续。
事前手续条件分支
-/
def check_01531b6967f5_23 : Rule := ⟨"从事经营性充灌、施放升空气球的单位和个人，", .prerequisite, "县级以上气象主管部门技术资格认定", .recognition, "向工商行政主管部门申请办理开业手续"⟩
theorem rule_01531b6967f5_23 (e : Evidence) :
    review check_01531b6967f5_23 e = .satisfied ↔ completed check_01531b6967f5_23 e :=
  completed_iff check_01531b6967f5_23 e
example : tests check_01531b6967f5_23 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
