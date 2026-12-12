import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第七条（节选）　农业行政主管部门根据本行政区域的环境保护规划，拟制农业环境保护规划，报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_0da9261f43f9_7 : Rule := ⟨"农业行政主管部门根据本行政区域的环境保护规划，拟制农业环境保护规划，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_0da9261f43f9_7 (e : Evidence) : review check_0da9261f43f9_7 e = .met ↔ inOrder check_0da9261f43f9_7 e :=
  ordered_iff check_0da9261f43f9_7 e
example : tests check_0da9261f43f9_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第七条（节选）　具体许可办法由省人民政府地方金融监督管理部门制定，报省人民政府批准后公布实施。
报批后两项程序核对
-/
def check_3267d4dc36fb_7 : Rule := ⟨"具体许可办法由省人民政府地方金融监督管理部门制定，", "报", "省人民政府", .approval, .publish, some .implement⟩
theorem rule_3267d4dc36fb_7 (e : Evidence) : review check_3267d4dc36fb_7 e = .met ↔ inOrder check_3267d4dc36fb_7 e :=
  ordered_iff check_3267d4dc36fb_7 e
example : tests check_3267d4dc36fb_7 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第二十四条（节选）　县级以上人民政府地质环境主管部门根据本行政区域的地质灾害调查结果和上一级地质灾害防治规划，编制本行政区域的地质灾害防治规划，报本级人民政府批准后实施，
报批后单项程序核对
-/
def check_d18d4c4b1a83_24 : Rule := ⟨"县级以上人民政府地质环境主管部门根据本行政区域的地质灾害调查结果和上一级地质灾害防治规划，编制本行政区域的地质灾害防治规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_d18d4c4b1a83_24 (e : Evidence) : review check_d18d4c4b1a83_24 e = .met ↔ inOrder check_d18d4c4b1a83_24 e :=
  ordered_iff check_d18d4c4b1a83_24 e
example : tests check_d18d4c4b1a83_24 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第二十五条（节选）　移民安置区县级以上人民政府应当编制大中型水库移民后期扶持规划，报上一级人民政府或者其移民管理机构批准后实施。
报批后单项程序核对
-/
def check_154248f7cd84_25 : Rule := ⟨"移民安置区县级以上人民政府应当编制大中型水库移民后期扶持规划，", "报", "上一级人民政府或者其移民管理机构", .approval, .implement, none⟩
theorem rule_154248f7cd84_25 (e : Evidence) : review check_154248f7cd84_25 e = .met ↔ inOrder check_154248f7cd84_25 e :=
  ordered_iff check_154248f7cd84_25 e
example : tests check_154248f7cd84_25 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第二十二条（节选）　调蓄径流和水量分配方案，由县级以上人民政府水行政主管部门按照管理权限拟定，征求有关部门意见后，报本级人民政府批准后执行；
报批后单项程序核对
-/
def check_85db4955626b_22 : Rule := ⟨"调蓄径流和水量分配方案，由县级以上人民政府水行政主管部门按照管理权限拟定，征求有关部门意见后，", "报", "本级人民政府", .approval, .execute, none⟩
theorem rule_85db4955626b_22 (e : Evidence) : review check_85db4955626b_22 e = .met ↔ inOrder check_85db4955626b_22 e :=
  ordered_iff check_85db4955626b_22 e
example : tests check_85db4955626b_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第六条（节选）　具体范围由省人民政府林业主管部门提出意见，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_fd04f3864540_6 : Rule := ⟨"具体范围由省人民政府林业主管部门提出意见，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_fd04f3864540_6 (e : Evidence) : review check_fd04f3864540_6 e = .met ↔ inOrder check_fd04f3864540_6 e :=
  ordered_iff check_fd04f3864540_6 e
example : tests check_fd04f3864540_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第九条（节选）　县级以上人民政府自然资源主管部门会同发展改革、财政、住房城乡建设、水利、交通运输等部门，根据国家和上一级人民政府的基础测绘规划以及本级国民经济和社会发展规划，编制本行政区域的基础测绘规划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_9f50402cc913_9 : Rule := ⟨"县级以上人民政府自然资源主管部门会同发展改革、财政、住房城乡建设、水利、交通运输等部门，根据国家和上一级人民政府的基础测绘规划以及本级国民经济和社会发展规划，编制本行政区域的基础测绘规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_9f50402cc913_9 (e : Evidence) : review check_9f50402cc913_9 e = .met ↔ inOrder check_9f50402cc913_9 e :=
  ordered_iff check_9f50402cc913_9 e
example : tests check_9f50402cc913_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第二十八条（节选）　省人民政府水行政主管部门应当组织有关部门划定湘江流域地下水禁止开采区和限制开采区，经湘江保护协调委员会审核，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_e44140fc931c_28 : Rule := ⟨"省人民政府水行政主管部门应当组织有关部门划定湘江流域地下水禁止开采区和限制开采区，经湘江保护协调委员会审核，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_e44140fc931c_28 (e : Evidence) : review check_e44140fc931c_28 e = .met ↔ inOrder check_e44140fc931c_28 e :=
  ordered_iff check_e44140fc931c_28 e
example : tests check_e44140fc931c_28 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第二十九条（节选）　经监测确认土壤和环境质量已经遭受污染、不适宜特定农产品生产的耕地，县级以上人民政府农业行政主管部门应当会同环境保护部门依法将其划为禁止该特定农产品生产的区域，报本级人民政府批准后公布，
报批后单项程序核对
-/
def check_76716ab7445e_29 : Rule := ⟨"经监测确认土壤和环境质量已经遭受污染、不适宜特定农产品生产的耕地，县级以上人民政府农业行政主管部门应当会同环境保护部门依法将其划为禁止该特定农产品生产的区域，", "报", "本级人民政府", .approval, .publish, none⟩
theorem rule_76716ab7445e_29 (e : Evidence) : review check_76716ab7445e_29 e = .met ↔ inOrder check_76716ab7445e_29 e :=
  ordered_iff check_76716ab7445e_29 e
example : tests check_76716ab7445e_29 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
