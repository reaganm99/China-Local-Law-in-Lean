import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第二十四条（节选）　单位和个人确需在历史建筑核心保护范围内进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当按照历史建筑保护和利用规划的要求编制实施方案，经市自然资源、住房和城乡建设、文物主管部门审核同意，报市人民政府批准后，依照有关法律、法规的规定办理相关手续。
分句明示条件·完整前件与应办分支
-/
def check_c0619fd4103b_24 : Rule :=
  ⟨"单位和个人确需在历史建筑核心保护范围内进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "应当按照历史建筑保护和利用规划的要求编制实施方案，经市自然资源、住房和城乡建设、文物主管部门审核同意，报市人民政府批准后，依照有关法律、法规的规定办理相关手续", .duty⟩
theorem rule_c0619fd4103b_24 (e : Evidence) :
    applyRule check_c0619fd4103b_24 e = result check_c0619fd4103b_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c0619fd4103b_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c0619fd4103b_24.response = .yes :=
  triggered_iff check_c0619fd4103b_24 e
example : tests check_c0619fd4103b_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第三十四条（节选）　违反本条例规定，新建住宅未实行分户计量、温度控制的，不得接入集中供热管网，并由供热行政主管部门责令改正，处以供热改造工程总造价二倍的罚款。
分句明示条件·完整前件与禁止分支
-/
def check_7643bc850a98_34 : Rule :=
  ⟨"违反本条例规定，新建住宅未实行分户计量、温度控制的", "不得接入集中供热管网，并由供热行政主管部门责令改正，处以供热改造工程总造价二倍的罚款", .ban⟩
theorem rule_7643bc850a98_34 (e : Evidence) :
    applyRule check_7643bc850a98_34 e = result check_7643bc850a98_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7643bc850a98_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7643bc850a98_34.response = .yes :=
  triggered_iff check_7643bc850a98_34 e
example : tests check_7643bc850a98_34 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第五十一条（节选）　本条例规定的行政处罚，属于依法批准的相对集中行政处罚权范围的，由市、县（市）人民政府确定的行政机关实施。
分句明示条件·完整前件与指定办理分支
-/
def check_bf4c1a855f11_51 : Rule :=
  ⟨"本条例规定的行政处罚，属于依法批准的相对集中行政处罚权范围的", "由市、县（市）人民政府确定的行政机关实施", .assignment⟩
theorem rule_bf4c1a855f11_51 (e : Evidence) :
    applyRule check_bf4c1a855f11_51 e = result check_bf4c1a855f11_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf4c1a855f11_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf4c1a855f11_51.response = .yes :=
  triggered_iff check_bf4c1a855f11_51 e
example : tests check_bf4c1a855f11_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第三十一条（节选）　房屋租赁当事人违反本条例其他规定，法律、法规规定行政处罚的，由相关管理部门依法予以查处。
分句明示条件·完整前件与指定办理分支
-/
def check_a5bef903a226_31 : Rule :=
  ⟨"房屋租赁当事人违反本条例其他规定，法律、法规规定行政处罚的", "由相关管理部门依法予以查处", .assignment⟩
theorem rule_a5bef903a226_31 (e : Evidence) :
    applyRule check_a5bef903a226_31 e = result check_a5bef903a226_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5bef903a226_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5bef903a226_31.response = .yes :=
  triggered_iff check_a5bef903a226_31 e
example : tests check_a5bef903a226_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第五十一条（节选）　本条例规定的行政许可和行政处罚，属于依法批准的相对集中行政许可权和相对集中行政处罚权范围的，由市人民政府确定的行政机关实施。
分句明示条件·完整前件与指定办理分支
-/
def check_7a952116babf_51 : Rule :=
  ⟨"本条例规定的行政许可和行政处罚，属于依法批准的相对集中行政许可权和相对集中行政处罚权范围的", "由市人民政府确定的行政机关实施", .assignment⟩
theorem rule_7a952116babf_51 (e : Evidence) :
    applyRule check_7a952116babf_51 e = result check_7a952116babf_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a952116babf_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a952116babf_51.response = .yes :=
  triggered_iff check_7a952116babf_51 e
example : tests check_7a952116babf_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第二十二条（节选）　违反本条例第十三条规定，在施工中发现贺兰山岩画及其他文物隐匿不报或者拒不上交，尚不构成犯罪的，由市文物行政部门会同公安部门追缴；
分句明示条件·完整前件与指定办理分支
-/
def check_00cc04e32c86_22 : Rule :=
  ⟨"违反本条例第十三条规定，在施工中发现贺兰山岩画及其他文物隐匿不报或者拒不上交，尚不构成犯罪的", "由市文物行政部门会同公安部门追缴", .assignment⟩
theorem rule_00cc04e32c86_22 (e : Evidence) :
    applyRule check_00cc04e32c86_22 e = result check_00cc04e32c86_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_00cc04e32c86_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_00cc04e32c86_22.response = .yes :=
  triggered_iff check_00cc04e32c86_22 e
example : tests check_00cc04e32c86_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第二十七条（节选）　当事人对行政处罚决定不服的，可依法申请复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_00cc04e32c86_27 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或者提起行政诉讼", .option⟩
theorem rule_00cc04e32c86_27 (e : Evidence) :
    applyRule check_00cc04e32c86_27 e = result check_00cc04e32c86_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_00cc04e32c86_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_00cc04e32c86_27.response = .yes :=
  triggered_iff check_00cc04e32c86_27 e
example : tests check_00cc04e32c86_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
