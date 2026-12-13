import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第十九条（节选）　在体育设施规划、建设、管理或使用中，违反城市规划、土地管理、治安管理等有关规定的，由有关部门依法作出处理。
分句明示条件·完整前件与指定办理分支
-/
def check_0000635c91b0_19 : Rule :=
  ⟨"在体育设施规划、建设、管理或使用中，违反城市规划、土地管理、治安管理等有关规定的", "由有关部门依法作出处理", .assignment⟩
theorem rule_0000635c91b0_19 (e : Evidence) :
    applyRule check_0000635c91b0_19 e = result check_0000635c91b0_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0000635c91b0_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0000635c91b0_19.response = .yes :=
  triggered_iff check_0000635c91b0_19 e
example : tests check_0000635c91b0_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第十五条（节选）　凡捏造事实、制造伪证、利用举报诬告陷害他人的，依法追究其法律责任。
分句明示条件·完整前件与适用依据分支
-/
def check_faca61ffbb45_15 : Rule :=
  ⟨"凡捏造事实、制造伪证、利用举报诬告陷害他人的", "依法追究其法律责任", .referral⟩
theorem rule_faca61ffbb45_15 (e : Evidence) :
    applyRule check_faca61ffbb45_15 e = result check_faca61ffbb45_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_faca61ffbb45_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_faca61ffbb45_15.response = .yes :=
  triggered_iff check_faca61ffbb45_15 e
example : tests check_faca61ffbb45_15 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第三十六条（节选）　县道、乡道的保护与管理活动，《中华人民共和国公路法》《公路安全保护条例》等相关法律、法规、规章已有规定的，按照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_03304b9e1c24_36 : Rule :=
  ⟨"县道、乡道的保护与管理活动，《中华人民共和国公路法》《公路安全保护条例》等相关法律、法规、规章已有规定的", "按照其规定执行", .referral⟩
theorem rule_03304b9e1c24_36 (e : Evidence) :
    applyRule check_03304b9e1c24_36 e = result check_03304b9e1c24_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03304b9e1c24_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03304b9e1c24_36.response = .yes :=
  triggered_iff check_03304b9e1c24_36 e
example : tests check_03304b9e1c24_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第五十三条（节选）　用人单位违反劳动保障法律、法规或者规章的行为经人力资源社会保障行政部门作出行政处罚决定后，在一年内又发生同类违法行为的，应当依法从重处罚。
分句明示条件·完整前件与应办分支
-/
def check_65bb8addd3c0_53 : Rule :=
  ⟨"用人单位违反劳动保障法律、法规或者规章的行为经人力资源社会保障行政部门作出行政处罚决定后，在一年内又发生同类违法行为的", "应当依法从重处罚", .duty⟩
theorem rule_65bb8addd3c0_53 (e : Evidence) :
    applyRule check_65bb8addd3c0_53 e = result check_65bb8addd3c0_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65bb8addd3c0_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65bb8addd3c0_53.response = .yes :=
  triggered_iff check_65bb8addd3c0_53 e
example : tests check_65bb8addd3c0_53 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第十条（节选）　申请从事的司法鉴定业务涉及相关行业特殊资质要求的，还应当具备相应的行业资质。
分句明示条件·完整前件与应办分支
-/
def check_30a0141263f9_10 : Rule :=
  ⟨"申请从事的司法鉴定业务涉及相关行业特殊资质要求的", "还应当具备相应的行业资质", .duty⟩
theorem rule_30a0141263f9_10 (e : Evidence) :
    applyRule check_30a0141263f9_10 e = result check_30a0141263f9_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30a0141263f9_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30a0141263f9_10.response = .yes :=
  triggered_iff check_30a0141263f9_10 e
example : tests check_30a0141263f9_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第七条（节选）　被征收的房屋需要确认属华侨房屋或者属落实侨房政策发还产权的华侨房屋的，由被征收人提出申请，经房屋所在地县级以上人民政府侨务主管部门审核确认。
分句明示条件·完整前件与指定办理分支
-/
def check_f3b68abb5c63_7 : Rule :=
  ⟨"被征收的房屋需要确认属华侨房屋或者属落实侨房政策发还产权的华侨房屋的", "由被征收人提出申请，经房屋所在地县级以上人民政府侨务主管部门审核确认", .assignment⟩
theorem rule_f3b68abb5c63_7 (e : Evidence) :
    applyRule check_f3b68abb5c63_7 e = result check_f3b68abb5c63_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3b68abb5c63_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3b68abb5c63_7.response = .yes :=
  triggered_iff check_f3b68abb5c63_7 e
example : tests check_f3b68abb5c63_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第三十八条（节选）　侵占、挪用或者违规投资运营失业保险基金的，由有权机关依法责令追回；
分句明示条件·完整前件与指定办理分支
-/
def check_9a248f14b8e5_38 : Rule :=
  ⟨"侵占、挪用或者违规投资运营失业保险基金的", "由有权机关依法责令追回", .assignment⟩
theorem rule_9a248f14b8e5_38 (e : Evidence) :
    applyRule check_9a248f14b8e5_38 e = result check_9a248f14b8e5_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a248f14b8e5_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a248f14b8e5_38.response = .yes :=
  triggered_iff check_9a248f14b8e5_38 e
example : tests check_9a248f14b8e5_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第二条（节选）　法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_030df7071791_2 : Rule :=
  ⟨"法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全另有规定的", "适用其规定", .referral⟩
theorem rule_030df7071791_2 (e : Evidence) :
    applyRule check_030df7071791_2 e = result check_030df7071791_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_030df7071791_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_030df7071791_2.response = .yes :=
  triggered_iff check_030df7071791_2 e
example : tests check_030df7071791_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第五十六条（节选）　村民委员会、居民委员会对人民调解工作疏于指导和管理，或者不支持人民调解委员会开展工作的，由乡镇人民政府、街道办事处或者基层司法所给予批评教育、责令改正。
分句明示条件·完整前件与指定办理分支
-/
def check_7bba3c8420ee_56 : Rule :=
  ⟨"村民委员会、居民委员会对人民调解工作疏于指导和管理，或者不支持人民调解委员会开展工作的", "由乡镇人民政府、街道办事处或者基层司法所给予批评教育、责令改正", .assignment⟩
theorem rule_7bba3c8420ee_56 (e : Evidence) :
    applyRule check_7bba3c8420ee_56 e = result check_7bba3c8420ee_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7bba3c8420ee_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7bba3c8420ee_56.response = .yes :=
  triggered_iff check_7bba3c8420ee_56 e
example : tests check_7bba3c8420ee_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第五十二条（节选）　县级以上人民政府循环经济发展综合管理部门或者其他主管部门及其工作人员违反本办法规定，发现违反本办法的行为或者接到对违法行为的举报后不予查处，或者有其他不依法履行职责行为的，由本级人民政府或者上一级人民政府有关主管部门责令改正，对直接负责的主管人员和其他直接责任人员应当依法给予处分；
分句明示条件·完整前件与应办分支
-/
def check_c16cb11b4deb_52 : Rule :=
  ⟨"县级以上人民政府循环经济发展综合管理部门或者其他主管部门及其工作人员违反本办法规定，发现违反本办法的行为或者接到对违法行为的举报后不予查处，或者有其他不依法履行职责行为的", "由本级人民政府或者上一级人民政府有关主管部门责令改正，对直接负责的主管人员和其他直接责任人员应当依法给予处分", .duty⟩
theorem rule_c16cb11b4deb_52 (e : Evidence) :
    applyRule check_c16cb11b4deb_52 e = result check_c16cb11b4deb_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c16cb11b4deb_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c16cb11b4deb_52.response = .yes :=
  triggered_iff check_c16cb11b4deb_52 e
example : tests check_c16cb11b4deb_52 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第二十四条（节选）　投标人无正当理由放弃中标或者在投标截止后撤销投标文件，造成招标人重新招标的，招标人可以禁止该投标人再次投标该项目。
分句明示条件·完整前件与可选分支
-/
def check_5a53884468f0_24 : Rule :=
  ⟨"投标人无正当理由放弃中标或者在投标截止后撤销投标文件，造成招标人重新招标的", "招标人可以禁止该投标人再次投标该项目", .option⟩
theorem rule_5a53884468f0_24 (e : Evidence) :
    applyRule check_5a53884468f0_24 e = result check_5a53884468f0_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a53884468f0_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a53884468f0_24.response = .yes :=
  triggered_iff check_5a53884468f0_24 e
example : tests check_5a53884468f0_24 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第三十三条（节选）　有本办法第十六条、第十七条所列情形之一，被依法认定为投标人相互串通投标或者招标人与投标人串通投标的，依照《中华人民共和国招标投标法》第五十二条、第五十三条、《中华人民共和国招标投标法实施条例》第六十七条的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_5a53884468f0_33 : Rule :=
  ⟨"有本办法第十六条、第十七条所列情形之一，被依法认定为投标人相互串通投标或者招标人与投标人串通投标的", "依照《中华人民共和国招标投标法》第五十二条、第五十三条、《中华人民共和国招标投标法实施条例》第六十七条的规定处罚", .referral⟩
theorem rule_5a53884468f0_33 (e : Evidence) :
    applyRule check_5a53884468f0_33 e = result check_5a53884468f0_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a53884468f0_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a53884468f0_33.response = .yes :=
  triggered_iff check_5a53884468f0_33 e
example : tests check_5a53884468f0_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第二十二条（节选）　工伤职工因医疗条件所限需要转院治疗的，应当由签订服务协议的医疗机构提出，经报社会保险经办机构同意；
分句明示条件·完整前件与应办分支
-/
def check_bc79c915c2e6_22 : Rule :=
  ⟨"工伤职工因医疗条件所限需要转院治疗的", "应当由签订服务协议的医疗机构提出，经报社会保险经办机构同意", .duty⟩
theorem rule_bc79c915c2e6_22 (e : Evidence) :
    applyRule check_bc79c915c2e6_22 e = result check_bc79c915c2e6_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc79c915c2e6_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc79c915c2e6_22.response = .yes :=
  triggered_iff check_bc79c915c2e6_22 e
example : tests check_bc79c915c2e6_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第二十五条（节选）　应征公民拒绝、逃避征集服现役的，由县级人民政府责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_6d95c28e5955_25 : Rule :=
  ⟨"应征公民拒绝、逃避征集服现役的", "由县级人民政府责令限期改正", .assignment⟩
theorem rule_6d95c28e5955_25 (e : Evidence) :
    applyRule check_6d95c28e5955_25 e = result check_6d95c28e5955_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d95c28e5955_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d95c28e5955_25.response = .yes :=
  triggered_iff check_6d95c28e5955_25 e
example : tests check_6d95c28e5955_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省征收农民集体所有土地各项补偿费管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e2f4e0ce0
原文节选
第五条（节选）　被征收土地上的青苗属集体所有，但已由单位或者个人承包经营的，被征地单位收取的青苗补偿费应当按承包经营期限合理补偿给承包经营者。
分句明示条件·完整前件与应办分支
-/
def check_62d26dceae56_5 : Rule :=
  ⟨"被征收土地上的青苗属集体所有，但已由单位或者个人承包经营的", "被征地单位收取的青苗补偿费应当按承包经营期限合理补偿给承包经营者", .duty⟩
theorem rule_62d26dceae56_5 (e : Evidence) :
    applyRule check_62d26dceae56_5 e = result check_62d26dceae56_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_62d26dceae56_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_62d26dceae56_5.response = .yes :=
  triggered_iff check_62d26dceae56_5 e
example : tests check_62d26dceae56_5 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第十七条（节选）　擅自挪用房屋预售款，致使房屋不能按期竣工的，应承担违约责任。
分句明示条件·完整前件与应办分支
-/
def check_b412aa7e86aa_17 : Rule :=
  ⟨"擅自挪用房屋预售款，致使房屋不能按期竣工的", "应承担违约责任", .duty⟩
theorem rule_b412aa7e86aa_17 (e : Evidence) :
    applyRule check_b412aa7e86aa_17 e = result check_b412aa7e86aa_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b412aa7e86aa_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b412aa7e86aa_17.response = .yes :=
  triggered_iff check_b412aa7e86aa_17 e
example : tests check_b412aa7e86aa_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第二十六条（节选）　未经批准预售房屋或者向境外出售房屋的，由县以上人民政府住房城乡建设主管部门对售房者处以预售或者出售房屋价款百分之三十以上、百分之五十以下的罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_b412aa7e86aa_26 : Rule :=
  ⟨"未经批准预售房屋或者向境外出售房屋的", "由县以上人民政府住房城乡建设主管部门对售房者处以预售或者出售房屋价款百分之三十以上、百分之五十以下的罚款", .assignment⟩
theorem rule_b412aa7e86aa_26 (e : Evidence) :
    applyRule check_b412aa7e86aa_26 e = result check_b412aa7e86aa_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b412aa7e86aa_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b412aa7e86aa_26.response = .yes :=
  triggered_iff check_b412aa7e86aa_26 e
example : tests check_b412aa7e86aa_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第四十六条（节选）　违反本条例规定实施不文明行为，行为人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚；
分句明示条件·完整前件与应办分支
-/
def check_74e9b18dd9da_46 : Rule :=
  ⟨"违反本条例规定实施不文明行为，行为人主动消除或者减轻违法行为危害后果的", "应当依法从轻或者减轻行政处罚", .duty⟩
theorem rule_74e9b18dd9da_46 (e : Evidence) :
    applyRule check_74e9b18dd9da_46 e = result check_74e9b18dd9da_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_74e9b18dd9da_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_74e9b18dd9da_46.response = .yes :=
  triggered_iff check_74e9b18dd9da_46 e
example : tests check_74e9b18dd9da_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第五十七条（节选）　未成年人的父母或者其他监护人违反本条例第八条、第十条、第十一条、第五十二条规定，不依法履行监护职责，或者侵害未成年人合法权益的，由其所在单位或者城乡基层群众性自治组织予以劝诫、制止；
分句明示条件·完整前件与指定办理分支
-/
def check_a2efe1393b67_57 : Rule :=
  ⟨"未成年人的父母或者其他监护人违反本条例第八条、第十条、第十一条、第五十二条规定，不依法履行监护职责，或者侵害未成年人合法权益的", "由其所在单位或者城乡基层群众性自治组织予以劝诫、制止", .assignment⟩
theorem rule_a2efe1393b67_57 (e : Evidence) :
    applyRule check_a2efe1393b67_57 e = result check_a2efe1393b67_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a2efe1393b67_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a2efe1393b67_57.response = .yes :=
  triggered_iff check_a2efe1393b67_57 e
example : tests check_a2efe1393b67_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第二十一条（节选）　各级林长未按照要求履行职责的，上级林长可以对其进行约谈，要求其采取措施及时整改，并报告整改情况。
分句明示条件·完整前件与可选分支
-/
def check_bbca3833c592_21 : Rule :=
  ⟨"各级林长未按照要求履行职责的", "上级林长可以对其进行约谈，要求其采取措施及时整改，并报告整改情况", .option⟩
theorem rule_bbca3833c592_21 (e : Evidence) :
    applyRule check_bbca3833c592_21 e = result check_bbca3833c592_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bbca3833c592_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bbca3833c592_21.response = .yes :=
  triggered_iff check_bbca3833c592_21 e
example : tests check_bbca3833c592_21 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第五十六条（节选）　生产、销售本条例第十条第一、二、三、四、五、六、七、八项所列食品，危害人体健康、生命安全的，依照《中华人民共和国食品安全法》的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_cc1bc7fc310f_56 : Rule :=
  ⟨"生产、销售本条例第十条第一、二、三、四、五、六、七、八项所列食品，危害人体健康、生命安全的", "依照《中华人民共和国食品安全法》的规定处罚", .referral⟩
theorem rule_cc1bc7fc310f_56 (e : Evidence) :
    applyRule check_cc1bc7fc310f_56 e = result check_cc1bc7fc310f_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc1bc7fc310f_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc1bc7fc310f_56.response = .yes :=
  triggered_iff check_cc1bc7fc310f_56 e
example : tests check_cc1bc7fc310f_56 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第三十九条（节选）　对因扑救火灾牺牲的人员，符合烈士评定条件的，按照有关规定申报评定烈士；
分句明示条件·完整前件与适用依据分支
-/
def check_c93d9065b1c4_39 : Rule :=
  ⟨"对因扑救火灾牺牲的人员，符合烈士评定条件的", "按照有关规定申报评定烈士", .referral⟩
theorem rule_c93d9065b1c4_39 (e : Evidence) :
    applyRule check_c93d9065b1c4_39 e = result check_c93d9065b1c4_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c93d9065b1c4_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c93d9065b1c4_39.response = .yes :=
  triggered_iff check_c93d9065b1c4_39 e
example : tests check_c93d9065b1c4_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第二十六条（节选）　各级河长湖长未按照要求履行职责的，上级河长湖长或者河长制办公室可以对其进行约谈，要求其采取措施及时整改，并报告整改情况。
分句明示条件·完整前件与可选分支
-/
def check_acca8ae37184_26 : Rule :=
  ⟨"各级河长湖长未按照要求履行职责的", "上级河长湖长或者河长制办公室可以对其进行约谈，要求其采取措施及时整改，并报告整改情况", .option⟩
theorem rule_acca8ae37184_26 (e : Evidence) :
    applyRule check_acca8ae37184_26 e = result check_acca8ae37184_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_acca8ae37184_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_acca8ae37184_26.response = .yes :=
  triggered_iff check_acca8ae37184_26 e
example : tests check_acca8ae37184_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第二十一条（节选）　农村村民因自建房屋需要采挖河砂的，依照《广东省河道采砂管理条例》的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_0a4d2fb00dff_21 : Rule :=
  ⟨"农村村民因自建房屋需要采挖河砂的", "依照《广东省河道采砂管理条例》的规定执行", .referral⟩
theorem rule_0a4d2fb00dff_21 (e : Evidence) :
    applyRule check_0a4d2fb00dff_21 e = result check_0a4d2fb00dff_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a4d2fb00dff_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a4d2fb00dff_21.response = .yes :=
  triggered_iff check_0a4d2fb00dff_21 e
example : tests check_0a4d2fb00dff_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第十四条（节选）　其他刑事案件中通知法律援助机构指派律师担任辩护人的，按照国家和省的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_722b769ff7dd_14 : Rule :=
  ⟨"其他刑事案件中通知法律援助机构指派律师担任辩护人的", "按照国家和省的规定执行", .referral⟩
theorem rule_722b769ff7dd_14 (e : Evidence) :
    applyRule check_722b769ff7dd_14 e = result check_722b769ff7dd_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_722b769ff7dd_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_722b769ff7dd_14.response = .yes :=
  triggered_iff check_722b769ff7dd_14 e
example : tests check_722b769ff7dd_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第二十六条（节选）　县级以上人民政府未按照本条例规定履行法治宣传教育工作职责的，由上级人民政府约谈其主要负责人或者通报批评，并限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_b7dbaa5b76f6_26 : Rule :=
  ⟨"县级以上人民政府未按照本条例规定履行法治宣传教育工作职责的", "由上级人民政府约谈其主要负责人或者通报批评，并限期改正", .assignment⟩
theorem rule_b7dbaa5b76f6_26 (e : Evidence) :
    applyRule check_b7dbaa5b76f6_26 e = result check_b7dbaa5b76f6_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b7dbaa5b76f6_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b7dbaa5b76f6_26.response = .yes :=
  triggered_iff check_b7dbaa5b76f6_26 e
example : tests check_b7dbaa5b76f6_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第四十八条（节选）　对知识产权侵权行为作出的行政处罚决定或者知识产权侵权纠纷行政裁决、司法判决生效后，自然人、法人和非法人组织以相同行为再次侵犯同一知识产权的，负责知识产权保护的主管部门应当对其从重处罚。
分句明示条件·完整前件与应办分支
-/
def check_8e1f04055e97_48 : Rule :=
  ⟨"对知识产权侵权行为作出的行政处罚决定或者知识产权侵权纠纷行政裁决、司法判决生效后，自然人、法人和非法人组织以相同行为再次侵犯同一知识产权的", "负责知识产权保护的主管部门应当对其从重处罚", .duty⟩
theorem rule_8e1f04055e97_48 (e : Evidence) :
    applyRule check_8e1f04055e97_48 e = result check_8e1f04055e97_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8e1f04055e97_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8e1f04055e97_48.response = .yes :=
  triggered_iff check_8e1f04055e97_48 e
example : tests check_8e1f04055e97_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第五十二条（节选）　申请就业救助的，应当向住所地乡镇人民政府、街道办事处或者社区承担公共就业服务的机构提出，经核实、登记后，按照规定享受有关就业救助服务和扶持政策。
分句明示条件·完整前件与应办分支
-/
def check_8df9b92c80c1_52 : Rule :=
  ⟨"申请就业救助的", "应当向住所地乡镇人民政府、街道办事处或者社区承担公共就业服务的机构提出，经核实、登记后，按照规定享受有关就业救助服务和扶持政策", .duty⟩
theorem rule_8df9b92c80c1_52 (e : Evidence) :
    applyRule check_8df9b92c80c1_52 e = result check_8df9b92c80c1_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8df9b92c80c1_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8df9b92c80c1_52.response = .yes :=
  triggered_iff check_8df9b92c80c1_52 e
example : tests check_8df9b92c80c1_52 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第九十条（节选）　违反本条例规定，截留、挤占、挪用、私分社会救助资金、物资的，由有关部门责令追回；
分句明示条件·完整前件与指定办理分支
-/
def check_8df9b92c80c1_90 : Rule :=
  ⟨"违反本条例规定，截留、挤占、挪用、私分社会救助资金、物资的", "由有关部门责令追回", .assignment⟩
theorem rule_8df9b92c80c1_90 (e : Evidence) :
    applyRule check_8df9b92c80c1_90 e = result check_8df9b92c80c1_90.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8df9b92c80c1_90.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8df9b92c80c1_90.response = .yes :=
  triggered_iff check_8df9b92c80c1_90 e
example : tests check_8df9b92c80c1_90 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第十条（节选）　指定医疗机构申请进口使用的急需港澳药械属于大型医用设备的，应当取得省级以上人民政府卫生健康主管部门核发的大型医用设备配置许可证，并由省人民政府商务主管部门按照有关规定出具进口审核意见。
分句明示条件·完整前件与应办分支
-/
def check_8311c39bb2bf_10 : Rule :=
  ⟨"指定医疗机构申请进口使用的急需港澳药械属于大型医用设备的", "应当取得省级以上人民政府卫生健康主管部门核发的大型医用设备配置许可证，并由省人民政府商务主管部门按照有关规定出具进口审核意见", .duty⟩
theorem rule_8311c39bb2bf_10 (e : Evidence) :
    applyRule check_8311c39bb2bf_10 e = result check_8311c39bb2bf_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8311c39bb2bf_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8311c39bb2bf_10.response = .yes :=
  triggered_iff check_8311c39bb2bf_10 e
example : tests check_8311c39bb2bf_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第二十一条（节选）　非营利性指定医疗机构使用急需港澳药械提供医疗服务，按照国家和省的有关规定需要新设立医疗服务价格项目的，可以参考其他地区成熟做法，遵循公平、合法和诚实信用原则自主确定项目和价格，并报省人民政府医疗保障部门备案。
分句明示条件·完整前件与可选分支
-/
def check_8311c39bb2bf_21 : Rule :=
  ⟨"非营利性指定医疗机构使用急需港澳药械提供医疗服务，按照国家和省的有关规定需要新设立医疗服务价格项目的", "可以参考其他地区成熟做法，遵循公平、合法和诚实信用原则自主确定项目和价格，并报省人民政府医疗保障部门备案", .option⟩
theorem rule_8311c39bb2bf_21 (e : Evidence) :
    applyRule check_8311c39bb2bf_21 e = result check_8311c39bb2bf_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8311c39bb2bf_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8311c39bb2bf_21.response = .yes :=
  triggered_iff check_8311c39bb2bf_21 e
example : tests check_8311c39bb2bf_21 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第三十五条（节选）　当事人对航道部门的处罚不服的，可以按《行政复议条例》的规定申请复议，或直接向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_07285a1726b2_35 : Rule :=
  ⟨"当事人对航道部门的处罚不服的", "可以按《行政复议条例》的规定申请复议，或直接向人民法院起诉", .option⟩
theorem rule_07285a1726b2_35 (e : Evidence) :
    applyRule check_07285a1726b2_35 e = result check_07285a1726b2_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07285a1726b2_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07285a1726b2_35.response = .yes :=
  triggered_iff check_07285a1726b2_35 e
example : tests check_07285a1726b2_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第三十三条（节选）　未经登记或者被撤销登记后以行业协会名义开展活动的，由登记管理机关予以取缔，没收非法财产，并向社会公告。
分句明示条件·完整前件与指定办理分支
-/
def check_1ed78d4841c5_33 : Rule :=
  ⟨"未经登记或者被撤销登记后以行业协会名义开展活动的", "由登记管理机关予以取缔，没收非法财产，并向社会公告", .assignment⟩
theorem rule_1ed78d4841c5_33 (e : Evidence) :
    applyRule check_1ed78d4841c5_33 e = result check_1ed78d4841c5_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1ed78d4841c5_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1ed78d4841c5_33.response = .yes :=
  triggered_iff check_1ed78d4841c5_33 e
example : tests check_1ed78d4841c5_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第四十五条（节选）　因不可抗力导致行政执法行为被撤销或者变更的，不予追究行政执法责任。
分句明示条件·完整前件与排除分支
-/
def check_42a641fe546f_45 : Rule :=
  ⟨"因不可抗力导致行政执法行为被撤销或者变更的", "不予追究行政执法责任", .exclusion⟩
theorem rule_42a641fe546f_45 (e : Evidence) :
    applyRule check_42a641fe546f_45 e = result check_42a641fe546f_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42a641fe546f_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42a641fe546f_45.response = .yes :=
  triggered_iff check_42a641fe546f_45 e
example : tests check_42a641fe546f_45 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e5addd50ec
原文节选
第二条（节选）　尚未制定法律、行政法规或者地方性法规的，规章对违反行政管理秩序的行为，设定的罚款数额不得超过二十万元；
分句明示条件·完整前件与禁止分支
-/
def check_f6c9033a54ef_2 : Rule :=
  ⟨"尚未制定法律、行政法规或者地方性法规的", "规章对违反行政管理秩序的行为，设定的罚款数额不得超过二十万元", .ban⟩
theorem rule_f6c9033a54ef_2 (e : Evidence) :
    applyRule check_f6c9033a54ef_2 e = result check_f6c9033a54ef_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f6c9033a54ef_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f6c9033a54ef_2.response = .yes :=
  triggered_iff check_f6c9033a54ef_2 e
example : tests check_f6c9033a54ef_2 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第六十六条（节选）　未取得机动车驾驶证驾驶车辆发生交通事故后逃逸，尚未构成犯罪的，五年内不得申领机动车驾驶证；
分句明示条件·完整前件与禁止分支
-/
def check_9798e26ad56c_66 : Rule :=
  ⟨"未取得机动车驾驶证驾驶车辆发生交通事故后逃逸，尚未构成犯罪的", "五年内不得申领机动车驾驶证", .ban⟩
theorem rule_9798e26ad56c_66 (e : Evidence) :
    applyRule check_9798e26ad56c_66 e = result check_9798e26ad56c_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9798e26ad56c_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9798e26ad56c_66.response = .yes :=
  triggered_iff check_9798e26ad56c_66 e
example : tests check_9798e26ad56c_66 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第二十六条（节选）　野生动物及其制品作为药品经营和利用的，还应当遵守有关药品管理的法律法规。
分句明示条件·完整前件与应办分支
-/
def check_325032f06bc0_26 : Rule :=
  ⟨"野生动物及其制品作为药品经营和利用的", "还应当遵守有关药品管理的法律法规", .duty⟩
theorem rule_325032f06bc0_26 (e : Evidence) :
    applyRule check_325032f06bc0_26 e = result check_325032f06bc0_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_325032f06bc0_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_325032f06bc0_26.response = .yes :=
  triggered_iff check_325032f06bc0_26 e
example : tests check_325032f06bc0_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第四十七条（节选）　违反本条例其他规定的，依照相关法律法规从重处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_325032f06bc0_47 : Rule :=
  ⟨"违反本条例其他规定的", "依照相关法律法规从重处罚", .referral⟩
theorem rule_325032f06bc0_47 (e : Evidence) :
    applyRule check_325032f06bc0_47 e = result check_325032f06bc0_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_325032f06bc0_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_325032f06bc0_47.response = .yes :=
  triggered_iff check_325032f06bc0_47 e
example : tests check_325032f06bc0_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第二十一条（节选）　未经批准擅自经营高危险性体育项目，或者经营者取得许可证后，不再符合本规定规定的条件仍经营该体育项目的，由县级以上人民政府体育主管部门按照管理权限依法予以处理。
分句明示条件·完整前件与指定办理分支
-/
def check_85a933f48918_21 : Rule :=
  ⟨"未经批准擅自经营高危险性体育项目，或者经营者取得许可证后，不再符合本规定规定的条件仍经营该体育项目的", "由县级以上人民政府体育主管部门按照管理权限依法予以处理", .assignment⟩
theorem rule_85a933f48918_21 (e : Evidence) :
    applyRule check_85a933f48918_21 e = result check_85a933f48918_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85a933f48918_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85a933f48918_21.response = .yes :=
  triggered_iff check_85a933f48918_21 e
example : tests check_85a933f48918_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
