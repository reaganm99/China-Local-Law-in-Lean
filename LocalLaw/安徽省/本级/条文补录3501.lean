import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第十三条（节选）　规划用于建设学校的土地，未经批准，不得改变用途。
未办手续禁止分支
-/
def check_32660792da83_13 : Rule := ⟨"规划用于建设学校的土地，", .prohibition, "批准", .approval, "改变用途"⟩
theorem rule_32660792da83_13 (e : Evidence) :
    review check_32660792da83_13 e = .satisfied ↔ completed check_32660792da83_13 e :=
  completed_iff check_32660792da83_13 e
example : tests check_32660792da83_13 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国产品质量法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761cf0d35d402e
原文节选
第八条（节选）　市场监督管理部门依法采取查封或者扣押措施，应当经本部门负责人批准。
必经手续要求
-/
def check_2ddd2eea2da8_8 : Rule := ⟨"市场监督管理部门依法采取查封或者扣押措施，", .duty, "本部门负责人批准", .approval, ""⟩
theorem rule_2ddd2eea2da8_8 (e : Evidence) :
    review check_2ddd2eea2da8_8 e = .satisfied ↔ completed check_2ddd2eea2da8_8 e :=
  completed_iff check_2ddd2eea2da8_8 e
example : tests check_2ddd2eea2da8_8 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第十二条（节选）　航道建设工程竣工后，应当按照国家有关规定及时组织竣工验收，经验收合格方可正式投入使用。
事前手续条件分支
-/
def check_b3248b2e4633_12 : Rule := ⟨"航道建设工程竣工后，应当按照国家有关规定及时组织竣工验收，", .prerequisite, "验收合格", .acceptance, "正式投入使用"⟩
theorem rule_b3248b2e4633_12 (e : Evidence) :
    review check_b3248b2e4633_12 e = .satisfied ↔ completed check_b3248b2e4633_12 e :=
  completed_iff check_b3248b2e4633_12 e
example : tests check_b3248b2e4633_12 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第三十条（节选）　在城市桥梁、路灯上设置广告牌或者其它悬挂物，以及依附于城市道路敷设管线、杆线，应当经市政设施主管部门或者其他有关部门批准。
必经手续要求
-/
def check_e721475e534e_30 : Rule := ⟨"在城市桥梁、路灯上设置广告牌或者其它悬挂物，以及依附于城市道路敷设管线、杆线，", .duty, "市政设施主管部门或者其他有关部门批准", .approval, ""⟩
theorem rule_e721475e534e_30 (e : Evidence) :
    review check_e721475e534e_30 e = .satisfied ↔ completed check_e721475e534e_30 e :=
  completed_iff check_e721475e534e_30 e
example : tests check_e721475e534e_30 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第十二条（节选）　举办营业性演出，应当依法向演出所在地县级人民政府文化行政部门提出申请，经批准后方可举办。
事前手续条件分支
-/
def check_fe34fe33036a_12 : Rule := ⟨"举办营业性演出，应当依法向演出所在地县级人民政府文化行政部门提出申请，", .prerequisite, "批准", .approval, "举办"⟩
theorem rule_fe34fe33036a_12 (e : Evidence) :
    review check_fe34fe33036a_12 e = .satisfied ↔ completed check_fe34fe33036a_12 e :=
  completed_iff check_fe34fe33036a_12 e
example : tests check_fe34fe33036a_12 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第五条（节选）　科学技术团体的成立、变更或者终止，须经其业务主管单位审查同意，
必经手续要求
-/
def check_ac090430a75e_5 : Rule := ⟨"科学技术团体的成立、变更或者终止，", .duty, "其业务主管单位审查同意", .examinationConsent, ""⟩
theorem rule_ac090430a75e_5 (e : Evidence) :
    review check_ac090430a75e_5 e = .satisfied ↔ completed check_ac090430a75e_5 e :=
  completed_iff check_ac090430a75e_5 e
example : tests check_ac090430a75e_5 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
