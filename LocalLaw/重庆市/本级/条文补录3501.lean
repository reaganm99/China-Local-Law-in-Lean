import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第十条（节选）　经依法批准的国土空间规划是各类开发、保护、建设活动的基本依据，未经依法批准，不得修改、变更，
未办手续禁止分支
-/
def check_22e4e7aa1373_10 : Rule := ⟨"经依法批准的国土空间规划是各类开发、保护、建设活动的基本依据，", .prohibition, "依法批准", .approval, "修改、变更"⟩
theorem rule_22e4e7aa1373_10 (e : Evidence) :
    review check_22e4e7aa1373_10 e = .satisfied ↔ completed check_22e4e7aa1373_10 e :=
  completed_iff check_22e4e7aa1373_10 e
example : tests check_22e4e7aa1373_10 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第三十三条（节选）　在天然水域发生污染事故时，任何单位和个人未经批准不得进入污染区域进行捕捞。
未办手续禁止分支
-/
def check_d8770e9b5b00_33 : Rule := ⟨"在天然水域发生污染事故时，任何单位和个人", .prohibition, "批准", .approval, "进入污染区域进行捕捞"⟩
theorem rule_d8770e9b5b00_33 (e : Evidence) :
    review check_d8770e9b5b00_33 e = .satisfied ↔ completed check_d8770e9b5b00_33 e :=
  completed_iff check_d8770e9b5b00_33 e
example : tests check_d8770e9b5b00_33 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第七条（节选）　以国家机关、社会团体、企业事业单位的名义组织或参加集会、游行、示威，必须经本单位负责人批准。
必经手续要求
-/
def check_bdcd4dad9c90_7 : Rule := ⟨"以国家机关、社会团体、企业事业单位的名义组织或参加集会、游行、示威，", .duty, "本单位负责人批准", .approval, ""⟩
theorem rule_bdcd4dad9c90_7 (e : Evidence) :
    review check_bdcd4dad9c90_7 e = .satisfied ↔ completed check_bdcd4dad9c90_7 e :=
  completed_iff check_bdcd4dad9c90_7 e
example : tests check_bdcd4dad9c90_7 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第三十九条（节选）　任何单位和个人未经批准，不得擅自使用。
未办手续禁止分支
-/
def check_540e00300e52_39 : Rule := ⟨"任何单位和个人", .prohibition, "批准", .approval, "擅自使用"⟩
theorem rule_540e00300e52_39 (e : Evidence) :
    review check_540e00300e52_39 e = .satisfied ↔ completed check_540e00300e52_39 e :=
  completed_iff check_540e00300e52_39 e
example : tests check_540e00300e52_39 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第二十九条（节选）　重大市政公用建设工程的初步设计，应当在其方案设计经市规划自然资源主管部门会同市住房城乡建设等有关部门依法审查合格后，方可开展。
事前手续条件分支
-/
def check_5bd4a108cdc1_29 : Rule := ⟨"重大市政公用建设工程的初步设计，应当在其方案设计", .prerequisite, "市规划自然资源主管部门会同市住房城乡建设等有关部门依法审查合格", .qualification, "开展"⟩
theorem rule_5bd4a108cdc1_29 (e : Evidence) :
    review check_5bd4a108cdc1_29 e = .satisfied ↔ completed check_5bd4a108cdc1_29 e :=
  completed_iff check_5bd4a108cdc1_29 e
example : tests check_5bd4a108cdc1_29 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第十四条（节选）　调压调蓄设施经验收合格方可投入使用。
事前手续条件分支
-/
def check_c4c5ea623b58_14 : Rule := ⟨"调压调蓄设施", .prerequisite, "验收合格", .acceptance, "投入使用"⟩
theorem rule_c4c5ea623b58_14 (e : Evidence) :
    review check_c4c5ea623b58_14 e = .satisfied ↔ completed check_c4c5ea623b58_14 e :=
  completed_iff check_c4c5ea623b58_14 e
example : tests check_c4c5ea623b58_14 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第十八条（节选）　因特殊需要变更林地经营单位的隶属关系及经营界线的，须经上一级主管部门同意；
必经手续要求
-/
def check_2e959ad86fb5_18 : Rule := ⟨"因特殊需要变更林地经营单位的隶属关系及经营界线的，", .duty, "上一级主管部门同意", .consent, ""⟩
theorem rule_2e959ad86fb5_18 (e : Evidence) :
    review check_2e959ad86fb5_18 e = .satisfied ↔ completed check_2e959ad86fb5_18 e :=
  completed_iff check_2e959ad86fb5_18 e
example : tests check_2e959ad86fb5_18 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第二十四条（节选）　传媒机构采用政府统计机构或者有关部门尚未公布的统计资料，应当经统计机构或者有关部门审核同意，
必经手续要求
-/
def check_842985b7e795_24 : Rule := ⟨"传媒机构采用政府统计机构或者有关部门尚未公布的统计资料，", .duty, "统计机构或者有关部门审核同意", .reviewConsent, ""⟩
theorem rule_842985b7e795_24 (e : Evidence) :
    review check_842985b7e795_24 e = .satisfied ↔ completed check_842985b7e795_24 e :=
  completed_iff check_842985b7e795_24 e
example : tests check_842985b7e795_24 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
