import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第三十二条（节选）　侵权人与被侵权人达成专利权转让或者专利实施许可协议的，不适用上款的规定。
分句明示条件·完整前件与排除分支
-/
def check_5798946539f6_32 : Rule :=
  ⟨"侵权人与被侵权人达成专利权转让或者专利实施许可协议的", "不适用上款的规定", .exclusion⟩
theorem rule_5798946539f6_32 (e : Evidence) :
    applyRule check_5798946539f6_32 e = result check_5798946539f6_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5798946539f6_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5798946539f6_32.response = .yes :=
  triggered_iff check_5798946539f6_32 e
example : tests check_5798946539f6_32 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第五十九条（节选）　中医医疗机构和药品经营者对医疗效果和药品性能、功能等方面作虚假或者引人误解的商业宣传的，由监督检查部门责令停止违法行为，依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_ff926fcc50f5_59 : Rule :=
  ⟨"中医医疗机构和药品经营者对医疗效果和药品性能、功能等方面作虚假或者引人误解的商业宣传的", "由监督检查部门责令停止违法行为，依法处理", .assignment⟩
theorem rule_ff926fcc50f5_59 (e : Evidence) :
    applyRule check_ff926fcc50f5_59 e = result check_ff926fcc50f5_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff926fcc50f5_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff926fcc50f5_59.response = .yes :=
  triggered_iff check_ff926fcc50f5_59 e
example : tests check_ff926fcc50f5_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第三十三条（节选）　乡镇人民代表大会代表分工联系选民，有代表三人以上的，可按照居住地区或生产单位组成代表小组，代表小组可邀请上级人大代表参加代表小组活动。
分句明示条件·完整前件与可选分支
-/
def check_a5e50f10c443_33 : Rule :=
  ⟨"乡镇人民代表大会代表分工联系选民，有代表三人以上的", "可按照居住地区或生产单位组成代表小组，代表小组可邀请上级人大代表参加代表小组活动", .option⟩
theorem rule_a5e50f10c443_33 (e : Evidence) :
    applyRule check_a5e50f10c443_33 e = result check_a5e50f10c443_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5e50f10c443_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5e50f10c443_33.response = .yes :=
  triggered_iff check_a5e50f10c443_33 e
example : tests check_a5e50f10c443_33 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第三条（节选）　法律对产品质量的监督部门另有规定的，依照规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_d5e72f3df432_3 : Rule :=
  ⟨"法律对产品质量的监督部门另有规定的", "依照规定执行", .referral⟩
theorem rule_d5e72f3df432_3 (e : Evidence) :
    applyRule check_d5e72f3df432_3 e = result check_d5e72f3df432_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5e72f3df432_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5e72f3df432_3.response = .yes :=
  triggered_iff check_d5e72f3df432_3 e
example : tests check_d5e72f3df432_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第二十三条（节选）　产品质量达不到规定的标准，除食品、药品、医疗器械外，仍具备使用性能并且符合安全、卫生、环境保护、计量等要求的，销售者应当在产品或者其包装的显著位置标明处理品字样。
分句明示条件·完整前件与应办分支
-/
def check_d5e72f3df432_23 : Rule :=
  ⟨"产品质量达不到规定的标准，除食品、药品、医疗器械外，仍具备使用性能并且符合安全、卫生、环境保护、计量等要求的", "销售者应当在产品或者其包装的显著位置标明处理品字样", .duty⟩
theorem rule_d5e72f3df432_23 (e : Evidence) :
    applyRule check_d5e72f3df432_23 e = result check_d5e72f3df432_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5e72f3df432_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5e72f3df432_23.response = .yes :=
  triggered_iff check_d5e72f3df432_23 e
example : tests check_d5e72f3df432_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第三十四条（节选）　销售者销售本条例规定禁止销售的产品，有充分证据和理由证明其不知道该产品为禁止销售的产品并如实说明其进货来源的，可以从轻或者减轻处罚。
分句明示条件·完整前件与可选分支
-/
def check_d5e72f3df432_34 : Rule :=
  ⟨"销售者销售本条例规定禁止销售的产品，有充分证据和理由证明其不知道该产品为禁止销售的产品并如实说明其进货来源的", "可以从轻或者减轻处罚", .option⟩
theorem rule_d5e72f3df432_34 (e : Evidence) :
    applyRule check_d5e72f3df432_34 e = result check_d5e72f3df432_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5e72f3df432_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5e72f3df432_34.response = .yes :=
  triggered_iff check_d5e72f3df432_34 e
example : tests check_d5e72f3df432_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第四十九条（节选）　法律、行政法规对行使行政处罚权的机关另有规定的，依照有关法律、行政法规的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_d5e72f3df432_49 : Rule :=
  ⟨"法律、行政法规对行使行政处罚权的机关另有规定的", "依照有关法律、行政法规的规定执行", .referral⟩
theorem rule_d5e72f3df432_49 (e : Evidence) :
    applyRule check_d5e72f3df432_49 e = result check_d5e72f3df432_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5e72f3df432_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5e72f3df432_49.response = .yes :=
  triggered_iff check_d5e72f3df432_49 e
example : tests check_d5e72f3df432_49 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第四十八条（节选）　用人单位使用劳务派遣劳动者，有以下情形之一的，由人力资源和社会保障行政部门责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_87247e0a3ac6_48 : Rule :=
  ⟨"用人单位使用劳务派遣劳动者，有以下情形之一的", "由人力资源和社会保障行政部门责令限期改正", .assignment⟩
theorem rule_87247e0a3ac6_48 (e : Evidence) :
    applyRule check_87247e0a3ac6_48 e = result check_87247e0a3ac6_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87247e0a3ac6_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87247e0a3ac6_48.response = .yes :=
  triggered_iff check_87247e0a3ac6_48 e
example : tests check_87247e0a3ac6_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第六十三条（节选）　法律、行政法规对医疗保障基金监督管理另有规定的，依照其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_afcbd31cdcbd_63 : Rule :=
  ⟨"法律、行政法规对医疗保障基金监督管理另有规定的", "依照其规定", .referral⟩
theorem rule_afcbd31cdcbd_63 (e : Evidence) :
    applyRule check_afcbd31cdcbd_63 e = result check_afcbd31cdcbd_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_afcbd31cdcbd_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_afcbd31cdcbd_63.response = .yes :=
  triggered_iff check_afcbd31cdcbd_63 e
example : tests check_afcbd31cdcbd_63 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第五十四条（节选）　县级以上人民政府自然资源主管部门或者农业农村主管部门作出的行政处罚决定，当事人不服的，可以依照《中华人民共和国行政复议法》、《中华人民共和国行政诉讼法》的规定申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_c35184502caf_54 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门或者农业农村主管部门作出的行政处罚决定，当事人不服的", "可以依照《中华人民共和国行政复议法》、《中华人民共和国行政诉讼法》的规定申请行政复议或者提起行政诉讼", .option⟩
theorem rule_c35184502caf_54 (e : Evidence) :
    applyRule check_c35184502caf_54 e = result check_c35184502caf_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c35184502caf_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c35184502caf_54.response = .yes :=
  triggered_iff check_c35184502caf_54 e
example : tests check_c35184502caf_54 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第四十四条（节选）　侮辱、殴打城市市容环境卫生行政执法人员或者阻挠其执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》等有关法律规定处理。
分句明示条件·完整前件与指定办理分支
-/
def check_0de4efdd2590_44 : Rule :=
  ⟨"侮辱、殴打城市市容环境卫生行政执法人员或者阻挠其执行公务的", "由公安机关依照《中华人民共和国治安管理处罚法》等有关法律规定处理", .assignment⟩
theorem rule_0de4efdd2590_44 (e : Evidence) :
    applyRule check_0de4efdd2590_44 e = result check_0de4efdd2590_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0de4efdd2590_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0de4efdd2590_44.response = .yes :=
  triggered_iff check_0de4efdd2590_44 e
example : tests check_0de4efdd2590_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第四十七条（节选）　以失业保险基金平衡财政收支的，由上级主管部门依法进行监督，责令纠正，对其直接负责的主管人员和其他责任人员依法给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_fe251720b6fc_47 : Rule :=
  ⟨"以失业保险基金平衡财政收支的", "由上级主管部门依法进行监督，责令纠正，对其直接负责的主管人员和其他责任人员依法给予行政处分", .assignment⟩
theorem rule_fe251720b6fc_47 (e : Evidence) :
    applyRule check_fe251720b6fc_47 e = result check_fe251720b6fc_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe251720b6fc_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe251720b6fc_47.response = .yes :=
  triggered_iff check_fe251720b6fc_47 e
example : tests check_fe251720b6fc_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第二十八条（节选）　县级以上人民政府人力资源和社会保障、卫生健康、医疗保障等行政部门的工作人员，不依法履行职责或者对有关申诉、控告、检举不及时调查处理，造成严重后果的，由其主管部门或者监察机关依法给予处理。
分句明示条件·完整前件与指定办理分支
-/
def check_5fdd8cd342ff_28 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障、卫生健康、医疗保障等行政部门的工作人员，不依法履行职责或者对有关申诉、控告、检举不及时调查处理，造成严重后果的", "由其主管部门或者监察机关依法给予处理", .assignment⟩
theorem rule_5fdd8cd342ff_28 (e : Evidence) :
    applyRule check_5fdd8cd342ff_28 e = result check_5fdd8cd342ff_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5fdd8cd342ff_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5fdd8cd342ff_28.response = .yes :=
  triggered_iff check_5fdd8cd342ff_28 e
example : tests check_5fdd8cd342ff_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第五十八条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_4c1bc09cc0a7_58 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_4c1bc09cc0a7_58 (e : Evidence) :
    applyRule check_4c1bc09cc0a7_58 e = result check_4c1bc09cc0a7_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4c1bc09cc0a7_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4c1bc09cc0a7_58.response = .yes :=
  triggered_iff check_4c1bc09cc0a7_58 e
example : tests check_4c1bc09cc0a7_58 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第三十六条（节选）　违反本条例规定，侵占工会经费、财产和国家拨给工会使用的不动产拒不返还的，工会可以依法向人民法院提起诉讼，要求返还并赔偿损失。
分句明示条件·完整前件与可选分支
-/
def check_d15cef4cd80c_36 : Rule :=
  ⟨"违反本条例规定，侵占工会经费、财产和国家拨给工会使用的不动产拒不返还的", "工会可以依法向人民法院提起诉讼，要求返还并赔偿损失", .option⟩
theorem rule_d15cef4cd80c_36 (e : Evidence) :
    applyRule check_d15cef4cd80c_36 e = result check_d15cef4cd80c_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d15cef4cd80c_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d15cef4cd80c_36.response = .yes :=
  triggered_iff check_d15cef4cd80c_36 e
example : tests check_d15cef4cd80c_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第五十八条（节选）　阻碍住房和城乡建设行政主管部门工作人员依法执行职务的，依照《中华人民共和国治安管理处罚法》的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_ad3088d52116_58 : Rule :=
  ⟨"阻碍住房和城乡建设行政主管部门工作人员依法执行职务的", "依照《中华人民共和国治安管理处罚法》的规定处罚", .referral⟩
theorem rule_ad3088d52116_58 (e : Evidence) :
    applyRule check_ad3088d52116_58 e = result check_ad3088d52116_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad3088d52116_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad3088d52116_58.response = .yes :=
  triggered_iff check_ad3088d52116_58 e
example : tests check_ad3088d52116_58 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第四十四条（节选）　本条例未作处罚规定的，依据国务院《建设工程质量管理条例》实施处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_751d72f078e2_44 : Rule :=
  ⟨"本条例未作处罚规定的", "依据国务院《建设工程质量管理条例》实施处罚", .referral⟩
theorem rule_751d72f078e2_44 (e : Evidence) :
    applyRule check_751d72f078e2_44 e = result check_751d72f078e2_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_751d72f078e2_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_751d72f078e2_44.response = .yes :=
  triggered_iff check_751d72f078e2_44 e
example : tests check_751d72f078e2_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第二十四条（节选）　违反本条例规定的，由技术市场管理机构会同有关部门根据情节轻重，按以下规定处理。
分句明示条件·完整前件与指定办理分支
-/
def check_67b1e7f64844_24 : Rule :=
  ⟨"违反本条例规定的", "由技术市场管理机构会同有关部门根据情节轻重，按以下规定处理", .assignment⟩
theorem rule_67b1e7f64844_24 (e : Evidence) :
    applyRule check_67b1e7f64844_24 e = result check_67b1e7f64844_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67b1e7f64844_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67b1e7f64844_24.response = .yes :=
  triggered_iff check_67b1e7f64844_24 e
example : tests check_67b1e7f64844_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第七条（节选）　达不成一致联防意见的，由各方共同的上一级森林防火指挥机构协调确定。
分句明示条件·完整前件与指定办理分支
-/
def check_ca5fde6b4452_7 : Rule :=
  ⟨"达不成一致联防意见的", "由各方共同的上一级森林防火指挥机构协调确定", .assignment⟩
theorem rule_ca5fde6b4452_7 (e : Evidence) :
    applyRule check_ca5fde6b4452_7 e = result check_ca5fde6b4452_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca5fde6b4452_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca5fde6b4452_7.response = .yes :=
  triggered_iff check_ca5fde6b4452_7 e
example : tests check_ca5fde6b4452_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第五十一条（节选）　公安机关的工作人员在办理新生儿户籍登记时，未查验并留存出生医学证明而进行登记的，由其所在单位或者有关主管部门给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_2faecfb8e650_51 : Rule :=
  ⟨"公安机关的工作人员在办理新生儿户籍登记时，未查验并留存出生医学证明而进行登记的", "由其所在单位或者有关主管部门给予行政处分", .assignment⟩
theorem rule_2faecfb8e650_51 (e : Evidence) :
    applyRule check_2faecfb8e650_51 e = result check_2faecfb8e650_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2faecfb8e650_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2faecfb8e650_51.response = .yes :=
  triggered_iff check_2faecfb8e650_51 e
example : tests check_2faecfb8e650_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第十四条（节选）　其他适用普通程序审理的刑事案件，被告人没有委托辩护人的，人民法院可以通知法律援助机构指派律师担任辩护人。
分句明示条件·完整前件与可选分支
-/
def check_f3f7af0b30d0_14 : Rule :=
  ⟨"其他适用普通程序审理的刑事案件，被告人没有委托辩护人的", "人民法院可以通知法律援助机构指派律师担任辩护人", .option⟩
theorem rule_f3f7af0b30d0_14 (e : Evidence) :
    applyRule check_f3f7af0b30d0_14 e = result check_f3f7af0b30d0_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3f7af0b30d0_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3f7af0b30d0_14.response = .yes :=
  triggered_iff check_f3f7af0b30d0_14 e
example : tests check_f3f7af0b30d0_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第十八条（节选）　刑事公诉案件的被害人及其法定代理人或者近亲属，刑事自诉案件的自诉人及其法定代理人，刑事附带民事诉讼案件的原告人及其法定代理人，因经济困难没有委托诉讼代理人的，可以向法律援助机构申请法律援助。
分句明示条件·完整前件与可选分支
-/
def check_f3f7af0b30d0_18 : Rule :=
  ⟨"刑事公诉案件的被害人及其法定代理人或者近亲属，刑事自诉案件的自诉人及其法定代理人，刑事附带民事诉讼案件的原告人及其法定代理人，因经济困难没有委托诉讼代理人的", "可以向法律援助机构申请法律援助", .option⟩
theorem rule_f3f7af0b30d0_18 (e : Evidence) :
    applyRule check_f3f7af0b30d0_18 e = result check_f3f7af0b30d0_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3f7af0b30d0_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3f7af0b30d0_18.response = .yes :=
  triggered_iff check_f3f7af0b30d0_18 e
example : tests check_f3f7af0b30d0_18 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第二十六条（节选）　消费者因商品质量问题要求退货的，遇价格下降时，经营者应当按照原价格退还货款；
分句明示条件·完整前件与应办分支
-/
def check_5f56872ff003_26 : Rule :=
  ⟨"消费者因商品质量问题要求退货的", "遇价格下降时，经营者应当按照原价格退还货款", .duty⟩
theorem rule_5f56872ff003_26 (e : Evidence) :
    applyRule check_5f56872ff003_26 e = result check_5f56872ff003_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5f56872ff003_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5f56872ff003_26.response = .yes :=
  triggered_iff check_5f56872ff003_26 e
example : tests check_5f56872ff003_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第二十七条（节选）　价格鉴证机构从事价格评估社会中介业务的，由价格主管部门责令改正，给予警告；
分句明示条件·完整前件与指定办理分支
-/
def check_70c73e77f330_27 : Rule :=
  ⟨"价格鉴证机构从事价格评估社会中介业务的", "由价格主管部门责令改正，给予警告", .assignment⟩
theorem rule_70c73e77f330_27 (e : Evidence) :
    applyRule check_70c73e77f330_27 e = result check_70c73e77f330_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70c73e77f330_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70c73e77f330_27.response = .yes :=
  triggered_iff check_70c73e77f330_27 e
example : tests check_70c73e77f330_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第四十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_0bad8bc0616e_46 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_0bad8bc0616e_46 (e : Evidence) :
    applyRule check_0bad8bc0616e_46 e = result check_0bad8bc0616e_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0bad8bc0616e_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0bad8bc0616e_46.response = .yes :=
  triggered_iff check_0bad8bc0616e_46 e
example : tests check_0bad8bc0616e_46 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第二十八条（节选）　违反本条例规定，擅自开征、停征、多征、少征、提前征收、延缓征收或者摊派税款的，应当立即改正，补征应征未征税款，及时、足额退还多征税款，并由有权机关视情节依法追究责任。
分句明示条件·完整前件与应办分支
-/
def check_edb296c1ed6e_28 : Rule :=
  ⟨"违反本条例规定，擅自开征、停征、多征、少征、提前征收、延缓征收或者摊派税款的", "应当立即改正，补征应征未征税款，及时、足额退还多征税款，并由有权机关视情节依法追究责任", .duty⟩
theorem rule_edb296c1ed6e_28 (e : Evidence) :
    applyRule check_edb296c1ed6e_28 e = result check_edb296c1ed6e_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edb296c1ed6e_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edb296c1ed6e_28.response = .yes :=
  triggered_iff check_edb296c1ed6e_28 e
example : tests check_edb296c1ed6e_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第三十九条（节选）　违反本条例规定，非法进行影响国（边）界线走向活动的，由公安机关依照《中华人民共和国治安管理处罚法》处十日以上十五日以下拘留。
分句明示条件·完整前件与指定办理分支
-/
def check_745591c921d2_39 : Rule :=
  ⟨"违反本条例规定，非法进行影响国（边）界线走向活动的", "由公安机关依照《中华人民共和国治安管理处罚法》处十日以上十五日以下拘留", .assignment⟩
theorem rule_745591c921d2_39 (e : Evidence) :
    applyRule check_745591c921d2_39 e = result check_745591c921d2_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_745591c921d2_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_745591c921d2_39.response = .yes :=
  triggered_iff check_745591c921d2_39 e
example : tests check_745591c921d2_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百一十二条（节选）　机动车发生道路交通事故造成人身伤亡、财产损失，当事人有条件报案或者保护现场但没有报案或者保护现场，致使事故成因无法查清的，由保险公司在交通事故责任强制保险责任限额范围内赔偿。
分句明示条件·完整前件与指定办理分支
-/
def check_d3f68cd1e21b_112 : Rule :=
  ⟨"机动车发生道路交通事故造成人身伤亡、财产损失，当事人有条件报案或者保护现场但没有报案或者保护现场，致使事故成因无法查清的", "由保险公司在交通事故责任强制保险责任限额范围内赔偿", .assignment⟩
theorem rule_d3f68cd1e21b_112 (e : Evidence) :
    applyRule check_d3f68cd1e21b_112 e = result check_d3f68cd1e21b_112.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3f68cd1e21b_112.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3f68cd1e21b_112.response = .yes :=
  triggered_iff check_d3f68cd1e21b_112 e
example : tests check_d3f68cd1e21b_112 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百四十三条（节选）　机动车交易企业允许已达报废标准的机动车或者拼装机动车进入市场交易的，由有关部门对机动车交易企业按照每台机动车二千元的标准处以罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_d3f68cd1e21b_143 : Rule :=
  ⟨"机动车交易企业允许已达报废标准的机动车或者拼装机动车进入市场交易的", "由有关部门对机动车交易企业按照每台机动车二千元的标准处以罚款", .assignment⟩
theorem rule_d3f68cd1e21b_143 (e : Evidence) :
    applyRule check_d3f68cd1e21b_143 e = result check_d3f68cd1e21b_143.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3f68cd1e21b_143.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3f68cd1e21b_143.response = .yes :=
  triggered_iff check_d3f68cd1e21b_143 e
example : tests check_d3f68cd1e21b_143 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百四十九条（节选）　使用拼装或者达到报废标准的机动车接送学生的，由公安机关交通管理部门对驾驶人处以五千元罚款，对车辆所有人处以十万元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_d3f68cd1e21b_149 : Rule :=
  ⟨"使用拼装或者达到报废标准的机动车接送学生的", "由公安机关交通管理部门对驾驶人处以五千元罚款，对车辆所有人处以十万元罚款", .assignment⟩
theorem rule_d3f68cd1e21b_149 (e : Evidence) :
    applyRule check_d3f68cd1e21b_149 e = result check_d3f68cd1e21b_149.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3f68cd1e21b_149.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3f68cd1e21b_149.response = .yes :=
  triggered_iff check_d3f68cd1e21b_149 e
example : tests check_d3f68cd1e21b_149 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第四十一条（节选）　邮政企业、快递企业发现交寄、夹寄违禁物品的，不予寄递，并交由有关部门依法处理。
分句明示条件·完整前件与排除分支
-/
def check_1189bf0ba1b8_41 : Rule :=
  ⟨"邮政企业、快递企业发现交寄、夹寄违禁物品的", "不予寄递，并交由有关部门依法处理", .exclusion⟩
theorem rule_1189bf0ba1b8_41 (e : Evidence) :
    applyRule check_1189bf0ba1b8_41 e = result check_1189bf0ba1b8_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1189bf0ba1b8_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1189bf0ba1b8_41.response = .yes :=
  triggered_iff check_1189bf0ba1b8_41 e
example : tests check_1189bf0ba1b8_41 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第六十八条（节选）　违反本条例规定，违法将黑土地用于非农建设的，依照土地管理等有关法律法规的规定从重处罚；
分句明示条件·完整前件与适用依据分支
-/
def check_66727f392d76_68 : Rule :=
  ⟨"违反本条例规定，违法将黑土地用于非农建设的", "依照土地管理等有关法律法规的规定从重处罚", .referral⟩
theorem rule_66727f392d76_68 (e : Evidence) :
    applyRule check_66727f392d76_68 e = result check_66727f392d76_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_66727f392d76_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_66727f392d76_68.response = .yes :=
  triggered_iff check_66727f392d76_68 e
example : tests check_66727f392d76_68 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
