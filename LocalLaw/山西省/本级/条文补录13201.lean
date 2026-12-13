import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第四十二条（节选）　县级以上地方工会工作人员在工资集体协商工作中不依法履行职责损害职工权益的，依照工会法的有关规定予以处分。
完整前件与适用依据分支
-/
def check_fa111cf5f5b2_42 : Rule :=
  ⟨"县级以上地方工会工作人员在工资集体协商工作中不依法履行职责损害职工权益的", "依照工会法的有关规定予以处分", .referral⟩
theorem rule_fa111cf5f5b2_42 (e : Evidence) :
    applyRule check_fa111cf5f5b2_42 e = result check_fa111cf5f5b2_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa111cf5f5b2_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa111cf5f5b2_42.response = .yes :=
  triggered_iff check_fa111cf5f5b2_42 e
example : tests check_fa111cf5f5b2_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第十六条（节选）　职工代表不履行职责，不能代表和反映职工意愿的，由原选区职工全体会议予以撤换。
完整前件与指定办理分支
-/
def check_eae9ad3893a9_16 : Rule :=
  ⟨"职工代表不履行职责，不能代表和反映职工意愿的", "由原选区职工全体会议予以撤换", .assignment⟩
theorem rule_eae9ad3893a9_16 (e : Evidence) :
    applyRule check_eae9ad3893a9_16 e = result check_eae9ad3893a9_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eae9ad3893a9_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eae9ad3893a9_16.response = .yes :=
  triggered_iff check_eae9ad3893a9_16 e
example : tests check_eae9ad3893a9_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第六十四条（节选）　违反本条例规定，超限运输车辆的型号及运输的物品与超限运输车辆通行证记载的内容不一致的，由公路管理机构依据本条例第六十三条第一款的规定处理。
完整前件与指定办理分支
-/
def check_42190a381f1e_64 : Rule :=
  ⟨"违反本条例规定，超限运输车辆的型号及运输的物品与超限运输车辆通行证记载的内容不一致的", "由公路管理机构依据本条例第六十三条第一款的规定处理", .assignment⟩
theorem rule_42190a381f1e_64 (e : Evidence) :
    applyRule check_42190a381f1e_64 e = result check_42190a381f1e_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42190a381f1e_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42190a381f1e_64.response = .yes :=
  triggered_iff check_42190a381f1e_64 e
example : tests check_42190a381f1e_64 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第六十一条（节选）　本省行政区域内的民办学校实施义务教育依照民办教育的有关法律、法规执行，民办教育有关法律、法规未作规定的，适用义务教育法律、法规。
完整前件与适用依据分支
-/
def check_2a9cad52974b_61 : Rule :=
  ⟨"本省行政区域内的民办学校实施义务教育依照民办教育的有关法律、法规执行，民办教育有关法律、法规未作规定的", "适用义务教育法律、法规", .referral⟩
theorem rule_2a9cad52974b_61 (e : Evidence) :
    applyRule check_2a9cad52974b_61 e = result check_2a9cad52974b_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a9cad52974b_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a9cad52974b_61.response = .yes :=
  triggered_iff check_2a9cad52974b_61 e
example : tests check_2a9cad52974b_61 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第五十五条（节选）　执业资格证书由国家或者其他省、自治区、直辖市有关主管部门颁发的，由省人民政府建设主管部门建议其依法处理。
完整前件与指定办理分支
-/
def check_fe8bf1208709_55 : Rule :=
  ⟨"执业资格证书由国家或者其他省、自治区、直辖市有关主管部门颁发的", "由省人民政府建设主管部门建议其依法处理", .assignment⟩
theorem rule_fe8bf1208709_55 (e : Evidence) :
    applyRule check_fe8bf1208709_55 e = result check_fe8bf1208709_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe8bf1208709_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe8bf1208709_55.response = .yes :=
  triggered_iff check_fe8bf1208709_55 e
example : tests check_fe8bf1208709_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
