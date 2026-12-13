import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第二十二条（节选）　专业技术人员参加单位安排的继续教育，所需费用主要由本单位承担。
明列经办方与办理记录
-/
def check_f57fb986f099_22 : Rule :=
  ⟨"专业技术人员参加单位安排的继续教育，所需费用主要", "本单位", .listed, "承担"⟩
theorem rule_f57fb986f099_22 (e : Evidence) :
    recorded check_f57fb986f099_22 e = true ↔ e.inScope check_f57fb986f099_22.context = true ∧
      e.sameMatter = true ∧ required check_f57fb986f099_22 e :=
  recorded_iff check_f57fb986f099_22 e
example : tests check_f57fb986f099_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第二十八条（节选）　提请批准国民经济和社会发展规划纲要、计划、省级预算的调整方案和省级决算的议案，交财政经济委员会审查，也可以同时交其他有关专门委员会、工作委员会审查，由财政经济委员会汇总后向常务委员会提出审查结果的报告。
明列经办方与办理记录
-/
def check_4ed353778875_28 : Rule :=
  ⟨"提请批准国民经济和社会发展规划纲要、计划、省级预算的调整方案和省级决算的议案，交财政经济委员会审查，也可以同时交其他有关专门委员会、工作委员会审查，", "财政经济委员会", .listed, "汇总后向常务委员会提出审查结果的报告"⟩
theorem rule_4ed353778875_28 (e : Evidence) :
    recorded check_4ed353778875_28 e = true ↔ e.inScope check_4ed353778875_28.context = true ∧
      e.sameMatter = true ∧ required check_4ed353778875_28 e :=
  recorded_iff check_4ed353778875_28 e
example : tests check_4ed353778875_28 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第三十七条（节选）　截留应当直接支付给被征地农民的土地补偿费、安置补助费、地上附着物和青苗补偿费或者没有足额支付给承包户的，由县级以上自然资源主管部门责令改正。
明列经办方与办理记录
-/
def check_39d80c234802_37 : Rule :=
  ⟨"截留应当直接支付给被征地农民的土地补偿费、安置补助费、地上附着物和青苗补偿费或者没有足额支付给承包户的，", "县级以上自然资源主管部门", .listed, "责令改正"⟩
theorem rule_39d80c234802_37 (e : Evidence) :
    recorded check_39d80c234802_37 e = true ↔ e.inScope check_39d80c234802_37.context = true ∧
      e.sameMatter = true ∧ required check_39d80c234802_37 e :=
  recorded_iff check_39d80c234802_37 e
example : tests check_39d80c234802_37 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第十四条（节选）　选区设立选举工作小组，设组长一人，副组长若干人，负责选区内的选举工作，其成员由本级选举委员会决定。
明列经办方与办理记录
-/
def check_85a0262c198f_14 : Rule :=
  ⟨"选区设立选举工作小组，设组长一人，副组长若干人，负责选区内的选举工作，其成员", "本级选举委员会", .listed, "决定"⟩
theorem rule_85a0262c198f_14 (e : Evidence) :
    recorded check_85a0262c198f_14 e = true ↔ e.inScope check_85a0262c198f_14.context = true ∧
      e.sameMatter = true ∧ required check_85a0262c198f_14 e :=
  recorded_iff check_85a0262c198f_14 e
example : tests check_85a0262c198f_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第六十一条（节选）　有违反本条例第四十三条第一项，第四十四条第一项、第三项、第四项规定行为之一的，由县级以上地方人民政府行使监督管理权的部门提出意见，报请本级人民政府责令停止建设或者关闭。
明列经办方与办理记录
-/
def check_f5c26ac4078e_61 : Rule :=
  ⟨"有违反本条例第四十三条第一项，第四十四条第一项、第三项、第四项规定行为之一的，", "县级以上地方人民政府", .listed, "行使监督管理权的部门提出意见，报请本级人民政府责令停止建设或者关闭"⟩
theorem rule_f5c26ac4078e_61 (e : Evidence) :
    recorded check_f5c26ac4078e_61 e = true ↔ e.inScope check_f5c26ac4078e_61.context = true ∧
      e.sameMatter = true ∧ required check_f5c26ac4078e_61 e :=
  recorded_iff check_f5c26ac4078e_61 e
example : tests check_f5c26ac4078e_61 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第二十九条（节选）　被检查的经营者故意拖延或者不如实提供有关资料和情况的，由监督检查部门责令其限期如实提供有关资料和情况。
明列经办方与办理记录
-/
def check_25d9b6c42f86_29 : Rule :=
  ⟨"被检查的经营者故意拖延或者不如实提供有关资料和情况的，", "监督检查部门", .listed, "责令其限期如实提供有关资料和情况"⟩
theorem rule_25d9b6c42f86_29 (e : Evidence) :
    recorded check_25d9b6c42f86_29 e = true ↔ e.inScope check_25d9b6c42f86_29.context = true ∧
      e.sameMatter = true ∧ required check_25d9b6c42f86_29 e :=
  recorded_iff check_25d9b6c42f86_29 e
example : tests check_25d9b6c42f86_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第八十八条（节选）　骗取省科学技术奖励的，由有关部门依法撤销奖励，追回证书和奖金等，并依法给予处分。
明列经办方与办理记录
-/
def check_1ee820d50066_88 : Rule :=
  ⟨"骗取省科学技术奖励的，", "有关部门", .listed, "依法撤销奖励，追回证书和奖金等，并依法给予处分"⟩
theorem rule_1ee820d50066_88 (e : Evidence) :
    recorded check_1ee820d50066_88 e = true ↔ e.inScope check_1ee820d50066_88.context = true ∧
      e.sameMatter = true ∧ required check_1ee820d50066_88 e :=
  recorded_iff check_1ee820d50066_88 e
example : tests check_1ee820d50066_88 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
