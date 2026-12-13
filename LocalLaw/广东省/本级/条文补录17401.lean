import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第二十八条（节选）　不具备补检条件的，由县级以上人民政府农业农村主管部门依法予以收缴销毁。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6697d04bee62_28 : Rule :=
  ⟨"不具备补检条件的", "由县级以上人民政府农业农村主管部门依法予以收缴销毁", .assignment⟩
theorem rule_6697d04bee62_28 (e : Evidence) :
    applyRule check_6697d04bee62_28 e = result check_6697d04bee62_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6697d04bee62_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6697d04bee62_28.response = .yes :=
  triggered_iff check_6697d04bee62_28 e
example : tests check_6697d04bee62_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第十九条（节选）　符合另行安置条件的，按照国家和本省有关规定办理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_09e86461a432_19 : Rule :=
  ⟨"符合另行安置条件的", "按照国家和本省有关规定办理", .referral⟩
theorem rule_09e86461a432_19 (e : Evidence) :
    applyRule check_09e86461a432_19 e = result check_09e86461a432_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_09e86461a432_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_09e86461a432_19.response = .yes :=
  triggered_iff check_09e86461a432_19 e
example : tests check_09e86461a432_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第二十四条（节选）　涉案财物价格不明或者价格有争议的，经有关执法部门提出后，由县级以上人民政府价格主管部门的价格认定机构进行价格认定；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_88046a98248f_24 : Rule :=
  ⟨"涉案财物价格不明或者价格有争议的，经有关执法部门提出后", "由县级以上人民政府价格主管部门的价格认定机构进行价格认定", .assignment⟩
theorem rule_88046a98248f_24 (e : Evidence) :
    applyRule check_88046a98248f_24 e = result check_88046a98248f_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88046a98248f_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88046a98248f_24.response = .yes :=
  triggered_iff check_88046a98248f_24 e
example : tests check_88046a98248f_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第六十五条（节选）　法律、法规规定食品摊贩经营、农民销售自产或者未经加工的农副产品等无需办理商事登记的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_9722add26f57_65 : Rule :=
  ⟨"法律、法规规定食品摊贩经营、农民销售自产或者未经加工的农副产品等无需办理商事登记的", "从其规定", .referral⟩
theorem rule_9722add26f57_65 (e : Evidence) :
    applyRule check_9722add26f57_65 e = result check_9722add26f57_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9722add26f57_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9722add26f57_65.response = .yes :=
  triggered_iff check_9722add26f57_65 e
example : tests check_9722add26f57_65 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第二十一条（节选）　构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》给予处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b7e614c390f1_21 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》给予处罚", .assignment⟩
theorem rule_b7e614c390f1_21 (e : Evidence) :
    applyRule check_b7e614c390f1_21 e = result check_b7e614c390f1_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b7e614c390f1_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b7e614c390f1_21.response = .yes :=
  triggered_iff check_b7e614c390f1_21 e
example : tests check_b7e614c390f1_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第三条（节选）　法律、法规定由其他部门监督检查的，依照其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_1cd413525f61_3 : Rule :=
  ⟨"法律、法规定由其他部门监督检查的", "依照其规定", .referral⟩
theorem rule_1cd413525f61_3 (e : Evidence) :
    applyRule check_1cd413525f61_3 e = result check_1cd413525f61_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1cd413525f61_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1cd413525f61_3.response = .yes :=
  triggered_iff check_1cd413525f61_3 e
example : tests check_1cd413525f61_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第九条（节选）　逾期未申请的，由地级以上市人民政府司法行政部门报省人民政府司法行政部门注销。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3f7309f9e04f_9 : Rule :=
  ⟨"逾期未申请的", "由地级以上市人民政府司法行政部门报省人民政府司法行政部门注销", .assignment⟩
theorem rule_3f7309f9e04f_9 (e : Evidence) :
    applyRule check_3f7309f9e04f_9 e = result check_3f7309f9e04f_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f7309f9e04f_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f7309f9e04f_9.response = .yes :=
  triggered_iff check_3f7309f9e04f_9 e
example : tests check_3f7309f9e04f_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第八条（节选）　不需要履行项目审批、核准手续的，由项目单位依法自主确定招标事项。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5a53884468f0_8 : Rule :=
  ⟨"不需要履行项目审批、核准手续的", "由项目单位依法自主确定招标事项", .assignment⟩
theorem rule_5a53884468f0_8 (e : Evidence) :
    applyRule check_5a53884468f0_8 e = result check_5a53884468f0_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a53884468f0_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a53884468f0_8.response = .yes :=
  triggered_iff check_5a53884468f0_8 e
example : tests check_5a53884468f0_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第九条（节选）　建设工程安全设施竣工后，由主管部门会同安监部门验收；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0450a1482a92_9 : Rule :=
  ⟨"建设工程安全设施竣工后", "由主管部门会同安监部门验收", .assignment⟩
theorem rule_0450a1482a92_9 (e : Evidence) :
    applyRule check_0450a1482a92_9 e = result check_0450a1482a92_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0450a1482a92_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0450a1482a92_9.response = .yes :=
  triggered_iff check_0450a1482a92_9 e
example : tests check_0450a1482a92_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第三十五条（节选）　国家尚未制定标准的，执行行业标准；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ffc39548f648_35 : Rule :=
  ⟨"国家尚未制定标准的", "执行行业标准", .referral⟩
theorem rule_ffc39548f648_35 (e : Evidence) :
    applyRule check_ffc39548f648_35 e = result check_ffc39548f648_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ffc39548f648_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ffc39548f648_35.response = .yes :=
  triggered_iff check_ffc39548f648_35 e
example : tests check_ffc39548f648_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第二十八条（节选）　劳动者因涉嫌违法犯罪被采取司法强制措施或者被行政拘留期间，未提供劳动的，用人单位可以不支付工资。
条件或办理时点对应的完整前件与可选分支
-/
def check_f9550d03b971_28 : Rule :=
  ⟨"劳动者因涉嫌违法犯罪被采取司法强制措施或者被行政拘留期间，未提供劳动的", "用人单位可以不支付工资", .option⟩
theorem rule_f9550d03b971_28 (e : Evidence) :
    applyRule check_f9550d03b971_28 e = result check_f9550d03b971_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9550d03b971_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9550d03b971_28.response = .yes :=
  triggered_iff check_f9550d03b971_28 e
example : tests check_f9550d03b971_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第二十七条（节选）　明知是逃离部队的新兵而招录、聘用的，由县级人民政府责令改正，并处一万元以上五万元以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6d95c28e5955_27 : Rule :=
  ⟨"明知是逃离部队的新兵而招录、聘用的", "由县级人民政府责令改正，并处一万元以上五万元以下罚款", .assignment⟩
theorem rule_6d95c28e5955_27 (e : Evidence) :
    applyRule check_6d95c28e5955_27 e = result check_6d95c28e5955_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d95c28e5955_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d95c28e5955_27.response = .yes :=
  triggered_iff check_6d95c28e5955_27 e
example : tests check_6d95c28e5955_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第四十四条（节选）　未记录渔药的名称、来源、用法、用量和使用、停用日期，或者记录不完整、不真实的，由县级以上人民政府农业农村行政主管部门或者渔政监督管理机构责令立即改正，处二万元以上五万元以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_60ca16bfb4cf_44 : Rule :=
  ⟨"未记录渔药的名称、来源、用法、用量和使用、停用日期，或者记录不完整、不真实的", "由县级以上人民政府农业农村行政主管部门或者渔政监督管理机构责令立即改正，处二万元以上五万元以下罚款", .assignment⟩
theorem rule_60ca16bfb4cf_44 (e : Evidence) :
    applyRule check_60ca16bfb4cf_44 e = result check_60ca16bfb4cf_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60ca16bfb4cf_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60ca16bfb4cf_44.response = .yes :=
  triggered_iff check_60ca16bfb4cf_44 e
example : tests check_60ca16bfb4cf_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ba3a17fc959b_2 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_ba3a17fc959b_2 (e : Evidence) :
    applyRule check_ba3a17fc959b_2 e = result check_ba3a17fc959b_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba3a17fc959b_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba3a17fc959b_2.response = .yes :=
  triggered_iff check_ba3a17fc959b_2 e
example : tests check_ba3a17fc959b_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第四十二条（节选）　违反捕捞作业规范，在渔业水域倾倒、遗弃副渔获物、渔具的，给予警告，情节严重的，可以处五百元以上五千元以下罚款。
条件或办理时点对应的完整前件与可选分支
-/
def check_47305c5ca850_42 : Rule :=
  ⟨"违反捕捞作业规范，在渔业水域倾倒、遗弃副渔获物、渔具的，给予警告，情节严重的", "可以处五百元以上五千元以下罚款", .option⟩
theorem rule_47305c5ca850_42 (e : Evidence) :
    applyRule check_47305c5ca850_42 e = result check_47305c5ca850_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_47305c5ca850_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_47305c5ca850_42.response = .yes :=
  triggered_iff check_47305c5ca850_42 e
example : tests check_47305c5ca850_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第十六条（节选）　国有和县以上集体所有制单位的原干部和固定职工，在当地实施《广东省职工社会养老保险暂行规定》前，按照国家原规定计算的连续工龄视同缴费年限。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_dbc68c29efae_16 : Rule :=
  ⟨"国有和县以上集体所有制单位的原干部和固定职工，在当地实施《广东省职工社会养老保险暂行规定》前", "按照国家原规定计算的连续工龄视同缴费年限", .referral⟩
theorem rule_dbc68c29efae_16 (e : Evidence) :
    applyRule check_dbc68c29efae_16 e = result check_dbc68c29efae_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dbc68c29efae_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dbc68c29efae_16.response = .yes :=
  triggered_iff check_dbc68c29efae_16 e
example : tests check_dbc68c29efae_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第三十条（节选）　法律、行政法规或者国务院、国务院机构编制管理机关另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_1606ed57b61b_30 : Rule :=
  ⟨"法律、行政法规或者国务院、国务院机构编制管理机关另有规定的", "从其规定", .referral⟩
theorem rule_1606ed57b61b_30 (e : Evidence) :
    applyRule check_1606ed57b61b_30 e = result check_1606ed57b61b_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1606ed57b61b_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1606ed57b61b_30.response = .yes :=
  triggered_iff check_1606ed57b61b_30 e
example : tests check_1606ed57b61b_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第四十条（节选）　法律、行政法规没有规定的，由机构编制管理机关参照本条例进行管理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1606ed57b61b_40 : Rule :=
  ⟨"法律、行政法规没有规定的", "由机构编制管理机关参照本条例进行管理", .assignment⟩
theorem rule_1606ed57b61b_40 (e : Evidence) :
    applyRule check_1606ed57b61b_40 e = result check_1606ed57b61b_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1606ed57b61b_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1606ed57b61b_40.response = .yes :=
  triggered_iff check_1606ed57b61b_40 e
example : tests check_1606ed57b61b_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第四十二条（节选）　计算机信息系统的运营、使用单位违反本条例第十四条规定，没有向地级市以上人民政府公安机关备案的，或者违反本条例第三十六条规定，接到公安机关要求整改的通知后拒不按要求整改的，由公安机关处以警告或者停机整顿。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ff0f08617738_42 : Rule :=
  ⟨"计算机信息系统的运营、使用单位违反本条例第十四条规定，没有向地级市以上人民政府公安机关备案的，或者违反本条例第三十六条规定，接到公安机关要求整改的通知后拒不按要求整改的", "由公安机关处以警告或者停机整顿", .assignment⟩
theorem rule_ff0f08617738_42 (e : Evidence) :
    applyRule check_ff0f08617738_42 e = result check_ff0f08617738_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff0f08617738_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff0f08617738_42.response = .yes :=
  triggered_iff check_ff0f08617738_42 e
example : tests check_ff0f08617738_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第二十七条（节选）　没有相关证明的，不得运输、寄递，并向野生动物保护主管部门或者动物卫生监督机构报告。
条件或办理时点对应的完整前件与禁止分支
-/
def check_325032f06bc0_27 : Rule :=
  ⟨"没有相关证明的", "不得运输、寄递，并向野生动物保护主管部门或者动物卫生监督机构报告", .ban⟩
theorem rule_325032f06bc0_27 (e : Evidence) :
    applyRule check_325032f06bc0_27 e = result check_325032f06bc0_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_325032f06bc0_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_325032f06bc0_27.response = .yes :=
  triggered_iff check_325032f06bc0_27 e
example : tests check_325032f06bc0_27 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第五十二条（节选）　拒不改正的，由登记部门吊销食品摊贩登记卡。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3a2b557dc59b_52 : Rule :=
  ⟨"拒不改正的", "由登记部门吊销食品摊贩登记卡", .assignment⟩
theorem rule_3a2b557dc59b_52 (e : Evidence) :
    applyRule check_3a2b557dc59b_52 e = result check_3a2b557dc59b_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a2b557dc59b_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a2b557dc59b_52.response = .yes :=
  triggered_iff check_3a2b557dc59b_52 e
example : tests check_3a2b557dc59b_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
