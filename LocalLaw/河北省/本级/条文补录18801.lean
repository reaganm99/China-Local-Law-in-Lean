import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第十一条（节选）　驻在本行政区内不属于县级以下人民政府领导的机关、学校、厂矿和其它企业事业单位，选举出席驻地县级人民代表大会的代表名额，由县级选举委员会与驻本行政区的有关单位协商确定。
事项与原文指定办理方
-/
def check_8cc259167bfe_11 : Rule :=
  ⟨"驻在本行政区内不属于县级以下人民政府领导的机关、学校、厂矿和其它企业事业单位，选举出席驻地县级人民代表大会的代表名额，", "由县级选举委员会与驻本行政区的有关单位协商确定", .assignment⟩
theorem rule_8cc259167bfe_11 (e : Evidence) :
    applyRule check_8cc259167bfe_11 e = result check_8cc259167bfe_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8cc259167bfe_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8cc259167bfe_11.response = .yes :=
  triggered_iff check_8cc259167bfe_11 e
example : tests check_8cc259167bfe_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第七十四条（节选）　情节严重的，经财政、税务部门提出，由登记管理机关或者批准设立机关吊销其登记证书或者设立许可。
事项与原文指定办理方
-/
def check_111af4b3a8ea_74 : Rule :=
  ⟨"情节严重的，经财政、税务部门提出，", "由登记管理机关或者批准设立机关吊销其登记证书或者设立许可", .assignment⟩
theorem rule_111af4b3a8ea_74 (e : Evidence) :
    applyRule check_111af4b3a8ea_74 e = result check_111af4b3a8ea_74.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_111af4b3a8ea_74.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_111af4b3a8ea_74.response = .yes :=
  triggered_iff check_111af4b3a8ea_74 e
example : tests check_111af4b3a8ea_74 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第四十八条（节选）　本办法规定的行政处罚和行政强制措施，由项目审批部门或者有关行政监督部门依其管理权限决定。
事项与原文指定办理方
-/
def check_8362e02d1fea_48 : Rule :=
  ⟨"本办法规定的行政处罚和行政强制措施，", "由项目审批部门或者有关行政监督部门依其管理权限决定", .assignment⟩
theorem rule_8362e02d1fea_48 (e : Evidence) :
    applyRule check_8362e02d1fea_48 e = result check_8362e02d1fea_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8362e02d1fea_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8362e02d1fea_48.response = .yes :=
  triggered_iff check_8362e02d1fea_48 e
example : tests check_8362e02d1fea_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第十六条（节选）　城市道路的交通信号灯、交通标志、交通标线和交通隔离护栏等交通安全设施，由当地公安机关交通管理部门负责设置和维护。
事项与原文指定办理方
-/
def check_50416c5d08e1_16 : Rule :=
  ⟨"城市道路的交通信号灯、交通标志、交通标线和交通隔离护栏等交通安全设施，", "由当地公安机关交通管理部门负责设置和维护", .assignment⟩
theorem rule_50416c5d08e1_16 (e : Evidence) :
    applyRule check_50416c5d08e1_16 e = result check_50416c5d08e1_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50416c5d08e1_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50416c5d08e1_16.response = .yes :=
  triggered_iff check_50416c5d08e1_16 e
example : tests check_50416c5d08e1_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第十七条（节选）　前款所规定场所的具体周边距离由所在设区的市、县（市）人民政府具体划定，报省人民政府批准。
事项与原文指定办理方
-/
def check_899137d7a792_17 : Rule :=
  ⟨"前款所规定场所的具体周边距离", "由所在设区的市、县（市）人民政府具体划定，报省人民政府批准", .assignment⟩
theorem rule_899137d7a792_17 (e : Evidence) :
    applyRule check_899137d7a792_17 e = result check_899137d7a792_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_899137d7a792_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_899137d7a792_17.response = .yes :=
  triggered_iff check_899137d7a792_17 e
example : tests check_899137d7a792_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第二十条（节选）　在家庭接生的新生儿，由接生人员报所在乡级医疗保健机构出具出生医学证明。
事项与原文指定办理方
-/
def check_78aeaaba71f9_20 : Rule :=
  ⟨"在家庭接生的新生儿，", "由接生人员报所在乡级医疗保健机构出具出生医学证明", .assignment⟩
theorem rule_78aeaaba71f9_20 (e : Evidence) :
    applyRule check_78aeaaba71f9_20 e = result check_78aeaaba71f9_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78aeaaba71f9_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78aeaaba71f9_20.response = .yes :=
  triggered_iff check_78aeaaba71f9_20 e
example : tests check_78aeaaba71f9_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第四十五条（节选）　母婴保健服务项目和母婴保健医学技术鉴定的收费标准以及对边远贫困地区或者交费确有困难的人员的减免办法由省人民政府制定。
事项与原文指定办理方
-/
def check_78aeaaba71f9_45 : Rule :=
  ⟨"母婴保健服务项目和母婴保健医学技术鉴定的收费标准以及对边远贫困地区或者交费确有困难的人员的减免办法", "由省人民政府制定", .assignment⟩
theorem rule_78aeaaba71f9_45 (e : Evidence) :
    applyRule check_78aeaaba71f9_45 e = result check_78aeaaba71f9_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78aeaaba71f9_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78aeaaba71f9_45.response = .yes :=
  triggered_iff check_78aeaaba71f9_45 e
example : tests check_78aeaaba71f9_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第六十条（节选）　本条例规定的行政处罚，由县级以上人民政府渔业行政主管部门或者其所属的渔政监督管理机构决定。
事项与原文指定办理方
-/
def check_02a90266dee8_60 : Rule :=
  ⟨"本条例规定的行政处罚，", "由县级以上人民政府渔业行政主管部门或者其所属的渔政监督管理机构决定", .assignment⟩
theorem rule_02a90266dee8_60 (e : Evidence) :
    applyRule check_02a90266dee8_60 e = result check_02a90266dee8_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_02a90266dee8_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_02a90266dee8_60.response = .yes :=
  triggered_iff check_02a90266dee8_60 e
example : tests check_02a90266dee8_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第十二条（节选）　主要港口的总体规划由港口所在地设区的市人民政府报国务院交通运输主管部门会同省人民政府批准后公布实施；
事项与原文指定办理方
-/
def check_eec7fa385f1c_12 : Rule :=
  ⟨"主要港口的总体规划", "由港口所在地设区的市人民政府报国务院交通运输主管部门会同省人民政府批准后公布实施", .assignment⟩
theorem rule_eec7fa385f1c_12 (e : Evidence) :
    applyRule check_eec7fa385f1c_12 e = result check_eec7fa385f1c_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eec7fa385f1c_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eec7fa385f1c_12.response = .yes :=
  triggered_iff check_eec7fa385f1c_12 e
example : tests check_eec7fa385f1c_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第十三条（节选）　省公安机关交通管理部门建设全省统一的电动自行车登记管理系统，电动自行车登记由设区的市、县（市）公安机关交通管理部门办理。
事项与原文指定办理方
-/
def check_5929cc01053f_13 : Rule :=
  ⟨"省公安机关交通管理部门建设全省统一的电动自行车登记管理系统，电动自行车登记", "由设区的市、县（市）公安机关交通管理部门办理", .assignment⟩
theorem rule_5929cc01053f_13 (e : Evidence) :
    applyRule check_5929cc01053f_13 e = result check_5929cc01053f_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5929cc01053f_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5929cc01053f_13.response = .yes :=
  triggered_iff check_5929cc01053f_13 e
example : tests check_5929cc01053f_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第十九条（节选）　公共信用信息的披露方式由信息提供单位在公共信用信息目录中予以明确。
事项与原文指定办理方
-/
def check_c80fa973b298_19 : Rule :=
  ⟨"公共信用信息的披露方式", "由信息提供单位在公共信用信息目录中予以明确", .assignment⟩
theorem rule_c80fa973b298_19 (e : Evidence) :
    applyRule check_c80fa973b298_19 e = result check_c80fa973b298_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c80fa973b298_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c80fa973b298_19.response = .yes :=
  triggered_iff check_c80fa973b298_19 e
example : tests check_c80fa973b298_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第七十一条（节选）　对该单位主要负责人和其他直接责任人员，由有关部门依法给予处分。
事项与原文指定办理方
-/
def check_9542cafb405c_71 : Rule :=
  ⟨"对该单位主要负责人和其他直接责任人员，", "由有关部门依法给予处分", .assignment⟩
theorem rule_9542cafb405c_71 (e : Evidence) :
    applyRule check_9542cafb405c_71 e = result check_9542cafb405c_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9542cafb405c_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9542cafb405c_71.response = .yes :=
  triggered_iff check_9542cafb405c_71 e
example : tests check_9542cafb405c_71 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第二十三条（节选）　错案和执法过错分别由责任人所在机关或者其上级机关的审判委员会、检察委员会和厅（局）务会讨论确定。
事项与原文指定办理方
-/
def check_cf68aa3299a4_23 : Rule :=
  ⟨"错案和执法过错分别", "由责任人所在机关或者其上级机关的审判委员会、检察委员会和厅（局）务会讨论确定", .assignment⟩
theorem rule_cf68aa3299a4_23 (e : Evidence) :
    applyRule check_cf68aa3299a4_23 e = result check_cf68aa3299a4_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf68aa3299a4_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf68aa3299a4_23.response = .yes :=
  triggered_iff check_cf68aa3299a4_23 e
example : tests check_cf68aa3299a4_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
