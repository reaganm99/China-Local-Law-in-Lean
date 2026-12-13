import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第三十一条（节选）　拒绝、阻碍渔政检查人员依法执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_10943c2a2fd2_31 : Rule :=
  ⟨"拒绝、阻碍渔政检查人员依法执行公务的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚", .impose⟩
theorem rule_10943c2a2fd2_31 (e : Evidence) :
    inspectCase check_10943c2a2fd2_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10943c2a2fd2_31.situation = .yes ∧ e.responseScope check_10943c2a2fd2_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10943c2a2fd2_31.branch e = .yes ∧
    e.record check_10943c2a2fd2_31.branch check_10943c2a2fd2_31.response = .yes :=
  documented_iff check_10943c2a2fd2_31 e
example : tests check_10943c2a2fd2_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第十七条（节选）　公共场所取得营业执照后，未按照本规定向公安部门备案的，由县级公安部门责令改正，给予警告。
明示条件分句·处罚条件及认定核对
-/
def check_bad9d2312979_17 : Rule :=
  ⟨"公共场所取得营业执照后，未按照本规定向公安部门备案的", "由县级公安部门责令改正，给予警告", .impose⟩
theorem rule_bad9d2312979_17 (e : Evidence) :
    inspectCase check_bad9d2312979_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bad9d2312979_17.situation = .yes ∧ e.responseScope check_bad9d2312979_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bad9d2312979_17.branch e = .yes ∧
    e.record check_bad9d2312979_17.branch check_bad9d2312979_17.response = .yes :=
  documented_iff check_bad9d2312979_17 e
example : tests check_bad9d2312979_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第五十五条（节选）　拒绝、阻碍监督检查人员依法执行职务，构成违反治安管理行为的，由公安机关依据《中华人民共和国治安管理处罚法》予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_dcffcea8d02f_55 : Rule :=
  ⟨"拒绝、阻碍监督检查人员依法执行职务，构成违反治安管理行为的", "由公安机关依据《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_dcffcea8d02f_55 (e : Evidence) :
    inspectCase check_dcffcea8d02f_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dcffcea8d02f_55.situation = .yes ∧ e.responseScope check_dcffcea8d02f_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dcffcea8d02f_55.branch e = .yes ∧
    e.record check_dcffcea8d02f_55.branch check_dcffcea8d02f_55.response = .yes :=
  documented_iff check_dcffcea8d02f_55 e
example : tests check_dcffcea8d02f_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第五十四条（节选）　违反本条例第二十二条规定，机动车驾驶人驾驶排放检验不合格、排放黑烟或者其他明显可视污染物的机动车上道路行驶的，由市、区（市）县公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e5d34c41c2db_54 : Rule :=
  ⟨"违反本条例第二十二条规定，机动车驾驶人驾驶排放检验不合格、排放黑烟或者其他明显可视污染物的机动车上道路行驶的", "由市、区（市）县公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_e5d34c41c2db_54 (e : Evidence) :
    inspectCase check_e5d34c41c2db_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5d34c41c2db_54.situation = .yes ∧ e.responseScope check_e5d34c41c2db_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5d34c41c2db_54.branch e = .yes ∧
    e.record check_e5d34c41c2db_54.branch check_e5d34c41c2db_54.response = .yes :=
  documented_iff check_e5d34c41c2db_54 e
example : tests check_e5d34c41c2db_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第六十条（节选）　违反本条例第三十一条的规定，石化、医药、涂装制造等使用有机溶剂的企业未按照规定开展检测，或者发生泄漏未按照规定及时修复的，由生态环境主管部门责令改正，处以五万元以上二十万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_e5d34c41c2db_60 : Rule :=
  ⟨"违反本条例第三十一条的规定，石化、医药、涂装制造等使用有机溶剂的企业未按照规定开展检测，或者发生泄漏未按照规定及时修复的", "由生态环境主管部门责令改正，处以五万元以上二十万元以下罚款", .impose⟩
theorem rule_e5d34c41c2db_60 (e : Evidence) :
    inspectCase check_e5d34c41c2db_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5d34c41c2db_60.situation = .yes ∧ e.responseScope check_e5d34c41c2db_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5d34c41c2db_60.branch e = .yes ∧
    e.record check_e5d34c41c2db_60.branch check_e5d34c41c2db_60.response = .yes :=
  documented_iff check_e5d34c41c2db_60 e
example : tests check_e5d34c41c2db_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第六十八条（节选）　个人或者单位拒绝、阻碍交通运输主管部门依法实施监督检查、调查处理的，由公安机关依据《中华人民共和国治安管理处罚法》予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_113683b3c590_68 : Rule :=
  ⟨"个人或者单位拒绝、阻碍交通运输主管部门依法实施监督检查、调查处理的", "由公安机关依据《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_113683b3c590_68 (e : Evidence) :
    inspectCase check_113683b3c590_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_113683b3c590_68.situation = .yes ∧ e.responseScope check_113683b3c590_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_113683b3c590_68.branch e = .yes ∧
    e.record check_113683b3c590_68.branch check_113683b3c590_68.response = .yes :=
  documented_iff check_113683b3c590_68 e
example : tests check_113683b3c590_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第五十三条（节选）　城市管理、建设、交通运输等行政主管部门、公安机关交通管理部门和街道办事处、镇（乡）人民政府及其工作人员在建筑垃圾处置监督管理活动中徇私舞弊、滥用职权或者拒不履行法定职责的，由上级主管部门或者监察机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_56daf865b7ca_53 : Rule :=
  ⟨"城市管理、建设、交通运输等行政主管部门、公安机关交通管理部门和街道办事处、镇（乡）人民政府及其工作人员在建筑垃圾处置监督管理活动中徇私舞弊、滥用职权或者拒不履行法定职责的", "由上级主管部门或者监察机关责令改正", .rectify⟩
theorem rule_56daf865b7ca_53 (e : Evidence) :
    inspectCase check_56daf865b7ca_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56daf865b7ca_53.situation = .yes ∧ e.responseScope check_56daf865b7ca_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56daf865b7ca_53.branch e = .yes ∧
    e.record check_56daf865b7ca_53.branch check_56daf865b7ca_53.response = .yes :=
  documented_iff check_56daf865b7ca_53 e
example : tests check_56daf865b7ca_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《成都市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
原文节选
第十一条（节选）　违反本规定第六条、第七条、第八条、第九条第三款规定的，由质监、工商、交通运输、公安机关交通管理等行政管理部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e4e65d7c4a9f_11 : Rule :=
  ⟨"违反本规定第六条、第七条、第八条、第九条第三款规定的", "由质监、工商、交通运输、公安机关交通管理等行政管理部门依法处罚", .impose⟩
theorem rule_e4e65d7c4a9f_11 (e : Evidence) :
    inspectCase check_e4e65d7c4a9f_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4e65d7c4a9f_11.situation = .yes ∧ e.responseScope check_e4e65d7c4a9f_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4e65d7c4a9f_11.branch e = .yes ∧
    e.record check_e4e65d7c4a9f_11.branch check_e4e65d7c4a9f_11.response = .yes :=
  documented_iff check_e4e65d7c4a9f_11 e
example : tests check_e4e65d7c4a9f_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第四十八条（节选）　违反本条例第三十七条第一项、第二项或者第四项规定的，由公安机关依法责令恢复原状、承担赔偿责任。
明示条件分句·追责前提及认定核对
-/
def check_7ec8d810156a_48 : Rule :=
  ⟨"违反本条例第三十七条第一项、第二项或者第四项规定的", "由公安机关依法责令恢复原状、承担赔偿责任", .liability⟩
theorem rule_7ec8d810156a_48 (e : Evidence) :
    inspectCase check_7ec8d810156a_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ec8d810156a_48.situation = .yes ∧ e.responseScope check_7ec8d810156a_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ec8d810156a_48.branch e = .yes ∧
    e.record check_7ec8d810156a_48.branch check_7ec8d810156a_48.response = .yes :=
  documented_iff check_7ec8d810156a_48 e
example : tests check_7ec8d810156a_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第七十二条（节选）　违反本条例，阻碍生活垃圾管理监督检查人员依法执行职务，或者围堵生活垃圾收集、转运、处理设施和运输车辆，或者阻碍生活垃圾收集、转运、处理设施建设和正常运行，违反治安管理规定的，由公安机关依照《中华人民共和国治安管理处罚法》处理。
明示条件分句·处罚条件及认定核对
-/
def check_2a90d6335968_72 : Rule :=
  ⟨"违反本条例，阻碍生活垃圾管理监督检查人员依法执行职务，或者围堵生活垃圾收集、转运、处理设施和运输车辆，或者阻碍生活垃圾收集、转运、处理设施建设和正常运行，违反治安管理规定的", "由公安机关依照《中华人民共和国治安管理处罚法》处理", .impose⟩
theorem rule_2a90d6335968_72 (e : Evidence) :
    inspectCase check_2a90d6335968_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a90d6335968_72.situation = .yes ∧ e.responseScope check_2a90d6335968_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a90d6335968_72.branch e = .yes ∧
    e.record check_2a90d6335968_72.branch check_2a90d6335968_72.response = .yes :=
  documented_iff check_2a90d6335968_72 e
example : tests check_2a90d6335968_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第三十一条（节选）　违反本条例规定，实施违法建设的，查处机关除依法对违法建设进行处置以外，还应当按照城乡规划领域相关法律法规的规定对违法建设当事人处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f71d83d87f9e_31 : Rule :=
  ⟨"违反本条例规定，实施违法建设的", "查处机关除依法对违法建设进行处置以外，还应当按照城乡规划领域相关法律法规的规定对违法建设当事人处以罚款", .impose⟩
theorem rule_f71d83d87f9e_31 (e : Evidence) :
    inspectCase check_f71d83d87f9e_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f71d83d87f9e_31.situation = .yes ∧ e.responseScope check_f71d83d87f9e_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f71d83d87f9e_31.branch e = .yes ∧
    e.record check_f71d83d87f9e_31.branch check_f71d83d87f9e_31.response = .yes :=
  documented_iff check_f71d83d87f9e_31 e
example : tests check_f71d83d87f9e_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第三十四条（节选）　违法建设当事人拒绝或者阻碍执法人员依法进行现场检查、勘验等工作的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f71d83d87f9e_34 : Rule :=
  ⟨"违法建设当事人拒绝或者阻碍执法人员依法进行现场检查、勘验等工作的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚", .impose⟩
theorem rule_f71d83d87f9e_34 (e : Evidence) :
    inspectCase check_f71d83d87f9e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f71d83d87f9e_34.situation = .yes ∧ e.responseScope check_f71d83d87f9e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f71d83d87f9e_34.branch e = .yes ∧
    e.record check_f71d83d87f9e_34.branch check_f71d83d87f9e_34.response = .yes :=
  documented_iff check_f71d83d87f9e_34 e
example : tests check_f71d83d87f9e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
