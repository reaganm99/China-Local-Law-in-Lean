import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第三十三条（节选）　市监察委员会主任提请任命的市监察委员会副主任、委员，市中级人民法院院长提请任命的审判人员，市人民检察院检察长提请任命的检察人员，在市人民代表大会换届后，其职务无变动的，不再重新任命。
分句明示条件·完整前件与排除分支
-/
def check_ca8334b4bb06_33 : Rule :=
  ⟨"市监察委员会主任提请任命的市监察委员会副主任、委员，市中级人民法院院长提请任命的审判人员，市人民检察院检察长提请任命的检察人员，在市人民代表大会换届后，其职务无变动的", "不再重新任命", .exclusion⟩
theorem rule_ca8334b4bb06_33 (e : Evidence) :
    applyRule check_ca8334b4bb06_33 e = result check_ca8334b4bb06_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca8334b4bb06_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca8334b4bb06_33.response = .yes :=
  triggered_iff check_ca8334b4bb06_33 e
example : tests check_ca8334b4bb06_33 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第六十条（节选）　建设工程施工危害城市公共供水设施和二次供水设施的，由城市供水主管部门责令停止危害活动；
分句明示条件·完整前件与指定办理分支
-/
def check_7b8391d0e3f8_60 : Rule :=
  ⟨"建设工程施工危害城市公共供水设施和二次供水设施的", "由城市供水主管部门责令停止危害活动", .assignment⟩
theorem rule_7b8391d0e3f8_60 (e : Evidence) :
    applyRule check_7b8391d0e3f8_60 e = result check_7b8391d0e3f8_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7b8391d0e3f8_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7b8391d0e3f8_60.response = .yes :=
  triggered_iff check_7b8391d0e3f8_60 e
example : tests check_7b8391d0e3f8_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第七十条（节选）　城乡规划组织编制机关委托不具有相应资质等级的单位编制城乡规划的，由上级人民政府责令改正，通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_5152916e18a2_70 : Rule :=
  ⟨"城乡规划组织编制机关委托不具有相应资质等级的单位编制城乡规划的", "由上级人民政府责令改正，通报批评", .assignment⟩
theorem rule_5152916e18a2_70 (e : Evidence) :
    applyRule check_5152916e18a2_70 e = result check_5152916e18a2_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5152916e18a2_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5152916e18a2_70.response = .yes :=
  triggered_iff check_5152916e18a2_70 e
example : tests check_5152916e18a2_70 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第二条（节选）　法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_df78ac8642fc_2 : Rule :=
  ⟨"法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_df78ac8642fc_2 (e : Evidence) :
    applyRule check_df78ac8642fc_2 e = result check_df78ac8642fc_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df78ac8642fc_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df78ac8642fc_2.response = .yes :=
  triggered_iff check_df78ac8642fc_2 e
example : tests check_df78ac8642fc_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第五十九条（节选）　发生燃气安全事故的，由市、区人民政府组织燃气、应急管理等部门和公安机关依法进行调查处理。
分句明示条件·完整前件与指定办理分支
-/
def check_efdbfeede6b7_59 : Rule :=
  ⟨"发生燃气安全事故的", "由市、区人民政府组织燃气、应急管理等部门和公安机关依法进行调查处理", .assignment⟩
theorem rule_efdbfeede6b7_59 (e : Evidence) :
    applyRule check_efdbfeede6b7_59 e = result check_efdbfeede6b7_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_efdbfeede6b7_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_efdbfeede6b7_59.response = .yes :=
  triggered_iff check_efdbfeede6b7_59 e
example : tests check_efdbfeede6b7_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第五十条（节选）　统计机构、统计人员泄漏国家秘密的，依法追究法律责任。
分句明示条件·完整前件与适用依据分支
-/
def check_b878de13e74a_50 : Rule :=
  ⟨"统计机构、统计人员泄漏国家秘密的", "依法追究法律责任", .referral⟩
theorem rule_b878de13e74a_50 (e : Evidence) :
    applyRule check_b878de13e74a_50 e = result check_b878de13e74a_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b878de13e74a_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b878de13e74a_50.response = .yes :=
  triggered_iff check_b878de13e74a_50 e
example : tests check_b878de13e74a_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第十九条（节选）　凡《中华人民共和国野生动物保护法》和其他有关法律禁止猎捕、交易、运输、食用野生动物的，必须严格禁止。
分句明示条件·完整前件与应办分支
-/
def check_0c94c44f86b9_19 : Rule :=
  ⟨"凡《中华人民共和国野生动物保护法》和其他有关法律禁止猎捕、交易、运输、食用野生动物的", "必须严格禁止", .duty⟩
theorem rule_0c94c44f86b9_19 (e : Evidence) :
    applyRule check_0c94c44f86b9_19 e = result check_0c94c44f86b9_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c94c44f86b9_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c94c44f86b9_19.response = .yes :=
  triggered_iff check_0c94c44f86b9_19 e
example : tests check_0c94c44f86b9_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第三十二条（节选）　被申请人拒不履行人身安全保护令，申请人向居民委员会、村民委员会、工会、共产主义青年团、妇女联合会、残疾人联合会、老龄工作委员会投诉、求助的，收到投诉求助的组织、机构应当协助申请人向作出人身安全保护令的人民法院报告或者向公安机关报案。
分句明示条件·完整前件与应办分支
-/
def check_b285b05dbf89_32 : Rule :=
  ⟨"被申请人拒不履行人身安全保护令，申请人向居民委员会、村民委员会、工会、共产主义青年团、妇女联合会、残疾人联合会、老龄工作委员会投诉、求助的", "收到投诉求助的组织、机构应当协助申请人向作出人身安全保护令的人民法院报告或者向公安机关报案", .duty⟩
theorem rule_b285b05dbf89_32 (e : Evidence) :
    applyRule check_b285b05dbf89_32 e = result check_b285b05dbf89_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b285b05dbf89_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b285b05dbf89_32.response = .yes :=
  triggered_iff check_b285b05dbf89_32 e
example : tests check_b285b05dbf89_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
