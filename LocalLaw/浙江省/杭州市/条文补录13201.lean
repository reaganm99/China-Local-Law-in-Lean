import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第五十五条（节选）　市和区、县（市）人民政府及其相关部门、乡镇人民政府的工作人员在乡村建设管理工作中，有滥用职权、玩忽职守、徇私舞弊等行为的，由有权机关依法进行调查处理。
完整前件与指定办理分支
-/
def check_b5495c42a799_55 : Rule :=
  ⟨"市和区、县（市）人民政府及其相关部门、乡镇人民政府的工作人员在乡村建设管理工作中，有滥用职权、玩忽职守、徇私舞弊等行为的", "由有权机关依法进行调查处理", .assignment⟩
theorem rule_b5495c42a799_55 (e : Evidence) :
    applyRule check_b5495c42a799_55 e = result check_b5495c42a799_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b5495c42a799_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b5495c42a799_55.response = .yes :=
  triggered_iff check_b5495c42a799_55 e
example : tests check_b5495c42a799_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第五十三条（节选）　市和区、县（市）人民政府及其有关部门的工作人员，以及其他依法履行公职的人员在健康促进工作中有玩忽职守、滥用职权、徇私舞弊等行为的，由有权机关依法进行调查处理。
完整前件与指定办理分支
-/
def check_f7979d994ea1_53 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关部门的工作人员，以及其他依法履行公职的人员在健康促进工作中有玩忽职守、滥用职权、徇私舞弊等行为的", "由有权机关依法进行调查处理", .assignment⟩
theorem rule_f7979d994ea1_53 (e : Evidence) :
    applyRule check_f7979d994ea1_53 e = result check_f7979d994ea1_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7979d994ea1_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7979d994ea1_53.response = .yes :=
  triggered_iff check_f7979d994ea1_53 e
example : tests check_f7979d994ea1_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第四十八条（节选）　街道办事处履行农村公路相关职责、居民委员会承担农村公路相关工作的，适用本条例关于乡镇人民政府、村民委员会的规定。
完整前件与适用依据分支
-/
def check_70255d153d62_48 : Rule :=
  ⟨"街道办事处履行农村公路相关职责、居民委员会承担农村公路相关工作的", "适用本条例关于乡镇人民政府、村民委员会的规定", .referral⟩
theorem rule_70255d153d62_48 (e : Evidence) :
    applyRule check_70255d153d62_48 e = result check_70255d153d62_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70255d153d62_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70255d153d62_48.response = .yes :=
  triggered_iff check_70255d153d62_48 e
example : tests check_70255d153d62_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第十五条（节选）　被补偿人在市国土资源管理部门发出征地房屋补偿实施方案公告后，进行装修、翻（扩）建的，不予补偿，不作为安置依据。
完整前件与排除分支
-/
def check_ba0a3112b7a6_15 : Rule :=
  ⟨"被补偿人在市国土资源管理部门发出征地房屋补偿实施方案公告后，进行装修、翻（扩）建的", "不予补偿，不作为安置依据", .exclusion⟩
theorem rule_ba0a3112b7a6_15 (e : Evidence) :
    applyRule check_ba0a3112b7a6_15 e = result check_ba0a3112b7a6_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba0a3112b7a6_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba0a3112b7a6_15.response = .yes :=
  triggered_iff check_ba0a3112b7a6_15 e
example : tests check_ba0a3112b7a6_15 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第二条（节选）　电子政务项目的管理，市人民政府另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_97a4c46834ed_2 : Rule :=
  ⟨"电子政务项目的管理，市人民政府另有规定的", "从其规定", .referral⟩
theorem rule_97a4c46834ed_2 (e : Evidence) :
    applyRule check_97a4c46834ed_2 e = result check_97a4c46834ed_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97a4c46834ed_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97a4c46834ed_2.response = .yes :=
  triggered_iff check_97a4c46834ed_2 e
example : tests check_97a4c46834ed_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第二十八条（节选）　因项目单位擅自扩大建设规模、增加建设内容、提高建设标准或者其他不按照批复内容实施建设而导致项目可行性研究报告、初步设计和投资概算需要调整的，原审批机关原则上不予批准。
完整前件与排除分支
-/
def check_97a4c46834ed_28 : Rule :=
  ⟨"因项目单位擅自扩大建设规模、增加建设内容、提高建设标准或者其他不按照批复内容实施建设而导致项目可行性研究报告、初步设计和投资概算需要调整的", "原审批机关原则上不予批准", .exclusion⟩
theorem rule_97a4c46834ed_28 (e : Evidence) :
    applyRule check_97a4c46834ed_28 e = result check_97a4c46834ed_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97a4c46834ed_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97a4c46834ed_28.response = .yes :=
  triggered_iff check_97a4c46834ed_28 e
example : tests check_97a4c46834ed_28 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第二十七条（节选）　法律、行政法规和省的地方性法规对违反机关运行资产管理的行为已有法律责任规定的，从其规定。
完整前件与适用依据分支
-/
def check_12d462e179fe_27 : Rule :=
  ⟨"法律、行政法规和省的地方性法规对违反机关运行资产管理的行为已有法律责任规定的", "从其规定", .referral⟩
theorem rule_12d462e179fe_27 (e : Evidence) :
    applyRule check_12d462e179fe_27 e = result check_12d462e179fe_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_12d462e179fe_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_12d462e179fe_27.response = .yes :=
  triggered_iff check_12d462e179fe_27 e
example : tests check_12d462e179fe_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第三十六条（节选）　社会信用主管部门、行业领域信用管理部门、公共信用信息工作机构等有关部门、单位及其工作人员违反本条例规定，在社会信用工作中有玩忽职守、滥用职权、徇私舞弊等行为的，由有权机关依法进行调查处理。
完整前件与指定办理分支
-/
def check_0c87d3256e78_36 : Rule :=
  ⟨"社会信用主管部门、行业领域信用管理部门、公共信用信息工作机构等有关部门、单位及其工作人员违反本条例规定，在社会信用工作中有玩忽职守、滥用职权、徇私舞弊等行为的", "由有权机关依法进行调查处理", .assignment⟩
theorem rule_0c87d3256e78_36 (e : Evidence) :
    applyRule check_0c87d3256e78_36 e = result check_0c87d3256e78_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c87d3256e78_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c87d3256e78_36.response = .yes :=
  triggered_iff check_0c87d3256e78_36 e
example : tests check_0c87d3256e78_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第三十八条（节选）　扣压科学技术人员应得的荣誉证书、奖金或者报酬的，由有权机关按照管理权限依法给予处分。
完整前件与指定办理分支
-/
def check_36a13ff6c870_38 : Rule :=
  ⟨"扣压科学技术人员应得的荣誉证书、奖金或者报酬的", "由有权机关按照管理权限依法给予处分", .assignment⟩
theorem rule_36a13ff6c870_38 (e : Evidence) :
    applyRule check_36a13ff6c870_38 e = result check_36a13ff6c870_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_36a13ff6c870_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_36a13ff6c870_38.response = .yes :=
  triggered_iff check_36a13ff6c870_38 e
example : tests check_36a13ff6c870_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第三十五条（节选）　市人民政府、余杭区人民政府、良渚古城遗址保护管理机构和其他有关部门的工作人员，在良渚古城遗址保护管理工作中有玩忽职守、滥用职权、徇私舞弊等行为的，由有权机关依法进行调查处理。
完整前件与指定办理分支
-/
def check_89cebb83f849_35 : Rule :=
  ⟨"市人民政府、余杭区人民政府、良渚古城遗址保护管理机构和其他有关部门的工作人员，在良渚古城遗址保护管理工作中有玩忽职守、滥用职权、徇私舞弊等行为的", "由有权机关依法进行调查处理", .assignment⟩
theorem rule_89cebb83f849_35 (e : Evidence) :
    applyRule check_89cebb83f849_35 e = result check_89cebb83f849_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89cebb83f849_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89cebb83f849_35.response = .yes :=
  triggered_iff check_89cebb83f849_35 e
example : tests check_89cebb83f849_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第四十条（节选）　有关部门、单位及其工作人员在西湖龙井茶保护和管理工作中有玩忽职守、滥用职权、徇私舞弊等行为的，由有权机关依法进行调查处理。
完整前件与指定办理分支
-/
def check_102a912afffd_40 : Rule :=
  ⟨"有关部门、单位及其工作人员在西湖龙井茶保护和管理工作中有玩忽职守、滥用职权、徇私舞弊等行为的", "由有权机关依法进行调查处理", .assignment⟩
theorem rule_102a912afffd_40 (e : Evidence) :
    applyRule check_102a912afffd_40 e = result check_102a912afffd_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_102a912afffd_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_102a912afffd_40.response = .yes :=
  triggered_iff check_102a912afffd_40 e
example : tests check_102a912afffd_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第三十五条（节选）　法律、法规对淳安特别生态功能区等钱塘江及两岸区域内的特定区域另有专门规定的，适用其规定。
完整前件与适用依据分支
-/
def check_151e28daca59_35 : Rule :=
  ⟨"法律、法规对淳安特别生态功能区等钱塘江及两岸区域内的特定区域另有专门规定的", "适用其规定", .referral⟩
theorem rule_151e28daca59_35 (e : Evidence) :
    applyRule check_151e28daca59_35 e = result check_151e28daca59_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_151e28daca59_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_151e28daca59_35.response = .yes :=
  triggered_iff check_151e28daca59_35 e
example : tests check_151e28daca59_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第十九条（节选）　违反本规定，从事犬类养殖、销售、诊疗的，由工商行政管理部门、农业部门依法处理。
完整前件与指定办理分支
-/
def check_f08faaa45063_19 : Rule :=
  ⟨"违反本规定，从事犬类养殖、销售、诊疗的", "由工商行政管理部门、农业部门依法处理", .assignment⟩
theorem rule_f08faaa45063_19 (e : Evidence) :
    applyRule check_f08faaa45063_19 e = result check_f08faaa45063_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f08faaa45063_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f08faaa45063_19.response = .yes :=
  triggered_iff check_f08faaa45063_19 e
example : tests check_f08faaa45063_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第六十一条（节选）　管理机构、有关部门及其工作人员在湿地公园管理工作中有玩忽职守、滥用职权、徇私舞弊行为的，由有权机关依法进行调查处理。
完整前件与指定办理分支
-/
def check_4a4ad3f009f2_61 : Rule :=
  ⟨"管理机构、有关部门及其工作人员在湿地公园管理工作中有玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关依法进行调查处理", .assignment⟩
theorem rule_4a4ad3f009f2_61 (e : Evidence) :
    applyRule check_4a4ad3f009f2_61 e = result check_4a4ad3f009f2_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a4ad3f009f2_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a4ad3f009f2_61.response = .yes :=
  triggered_iff check_4a4ad3f009f2_61 e
example : tests check_4a4ad3f009f2_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
