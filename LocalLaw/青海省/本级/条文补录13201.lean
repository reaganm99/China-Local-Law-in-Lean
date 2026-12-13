import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第十二条（节选）　未注明或者不提供产品采用的标准的，按照国家和省市场监管部门制定或者批准的产品质量评价规则判定。
完整前件与适用依据分支
-/
def check_21f017c20b8f_12 : Rule :=
  ⟨"未注明或者不提供产品采用的标准的", "按照国家和省市场监管部门制定或者批准的产品质量评价规则判定", .referral⟩
theorem rule_21f017c20b8f_12 (e : Evidence) :
    applyRule check_21f017c20b8f_12 e = result check_21f017c20b8f_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_21f017c20b8f_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_21f017c20b8f_12.response = .yes :=
  triggered_iff check_21f017c20b8f_12 e
example : tests check_21f017c20b8f_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第二十六条（节选）　承包方以其他方式承包或者通过流转方式取得荒山、荒沟、荒丘、荒滩等土地承包经营权，未按合同约定进行开发治理超过三年的，发包方或者原承包方有权终止承包合同。
完整前件与行权分支
-/
def check_3f743455ffc4_26 : Rule :=
  ⟨"承包方以其他方式承包或者通过流转方式取得荒山、荒沟、荒丘、荒滩等土地承包经营权，未按合同约定进行开发治理超过三年的", "发包方或者原承包方有权终止承包合同", .right⟩
theorem rule_3f743455ffc4_26 (e : Evidence) :
    applyRule check_3f743455ffc4_26 e = result check_3f743455ffc4_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f743455ffc4_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f743455ffc4_26.response = .yes :=
  triggered_iff check_3f743455ffc4_26 e
example : tests check_3f743455ffc4_26 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第二十条（节选）　归侨、侨眷的合法权益受到侵犯的，归侨、侨眷有权要求有关主管部门依法处理，或者依法向人民法院提起诉讼。
完整前件与行权分支
-/
def check_34be0b939556_20 : Rule :=
  ⟨"归侨、侨眷的合法权益受到侵犯的", "归侨、侨眷有权要求有关主管部门依法处理，或者依法向人民法院提起诉讼", .right⟩
theorem rule_34be0b939556_20 (e : Evidence) :
    applyRule check_34be0b939556_20 e = result check_34be0b939556_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34be0b939556_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34be0b939556_20.response = .yes :=
  triggered_iff check_34be0b939556_20 e
example : tests check_34be0b939556_20 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第十六条（节选）　招标文件要求中标人提交履约保证金的，也应当同时向中标人提供工程款支付担保。
完整前件与应办分支
-/
def check_d9776e78a871_16 : Rule :=
  ⟨"招标文件要求中标人提交履约保证金的", "也应当同时向中标人提供工程款支付担保", .duty⟩
theorem rule_d9776e78a871_16 (e : Evidence) :
    applyRule check_d9776e78a871_16 e = result check_d9776e78a871_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d9776e78a871_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d9776e78a871_16.response = .yes :=
  triggered_iff check_d9776e78a871_16 e
example : tests check_d9776e78a871_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第四十六条（节选）　家庭教育服务机构未依法登记，或者在家庭教育活动中违反法律、法规规定的，由有关部门依法进行处理。
完整前件与指定办理分支
-/
def check_640598eb8fb8_46 : Rule :=
  ⟨"家庭教育服务机构未依法登记，或者在家庭教育活动中违反法律、法规规定的", "由有关部门依法进行处理", .assignment⟩
theorem rule_640598eb8fb8_46 (e : Evidence) :
    applyRule check_640598eb8fb8_46 e = result check_640598eb8fb8_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_640598eb8fb8_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_640598eb8fb8_46.response = .yes :=
  triggered_iff check_640598eb8fb8_46 e
example : tests check_640598eb8fb8_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第六条（节选）　村民委员会的选举工作经费由本村承担，确有困难的，由县级人民政府给予适当补助。
完整前件与指定办理分支
-/
def check_a93a589f7836_6 : Rule :=
  ⟨"村民委员会的选举工作经费由本村承担，确有困难的", "由县级人民政府给予适当补助", .assignment⟩
theorem rule_a93a589f7836_6 (e : Evidence) :
    applyRule check_a93a589f7836_6 e = result check_a93a589f7836_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a93a589f7836_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a93a589f7836_6.response = .yes :=
  triggered_iff check_a93a589f7836_6 e
example : tests check_a93a589f7836_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律法规的有关规定。
完整前件与适用依据分支
-/
def check_5c83bb455641_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护法律法规的有关规定", .referral⟩
theorem rule_5c83bb455641_3 (e : Evidence) :
    applyRule check_5c83bb455641_3 e = result check_5c83bb455641_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5c83bb455641_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5c83bb455641_3.response = .yes :=
  triggered_iff check_5c83bb455641_3 e
example : tests check_5c83bb455641_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第六十二条（节选）　《中华人民共和国民族区域自治法》对自治州、自治县预算管理另有规定的，依照其规定进行审查监督。
完整前件与适用依据分支
-/
def check_0da8de37db15_62 : Rule :=
  ⟨"《中华人民共和国民族区域自治法》对自治州、自治县预算管理另有规定的", "依照其规定进行审查监督", .referral⟩
theorem rule_0da8de37db15_62 (e : Evidence) :
    applyRule check_0da8de37db15_62 e = result check_0da8de37db15_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0da8de37db15_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0da8de37db15_62.response = .yes :=
  triggered_iff check_0da8de37db15_62 e
example : tests check_0da8de37db15_62 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
