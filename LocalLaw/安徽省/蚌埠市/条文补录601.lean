import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第十五条（节选）　采用书面征求意见形式的，应当将征求意见书送达每一位业主；
分句条件义务
-/
def check_95f0f617c283_15 : Branch := ⟨.d, "采用书面征求意见形式的", "", "将征求意见书送达每一位业主", ""⟩
theorem rule_95f0f617c283_15 (e) :
    evaluate check_95f0f617c283_15 e = .opposed ↔ Violated check_95f0f617c283_15 e :=
  conflict_iff _ _
example : tests check_95f0f617c283_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第二十七条（节选）　给业主造成经济损失的，建设单位应当依法承担赔偿责任。
分句条件义务
-/
def check_95f0f617c283_27 : Branch := ⟨.d, "给业主造成经济损失的", "建设单位", "依法承担赔偿责任", ""⟩
theorem rule_95f0f617c283_27 (e) :
    evaluate check_95f0f617c283_27 e = .opposed ↔ Violated check_95f0f617c283_27 e :=
  conflict_iff _ _
example : tests check_95f0f617c283_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第三十七条（节选）　物业服务企业发现装饰装修活动存在违法违规行为的，应当采取合理措施制止，并及时报告街道办事处、乡镇人民政府依法处理。
条件下的两项义务
-/
def check_95f0f617c283_37 : Branch := ⟨.dd, "物业服务企业发现装饰装修活动存在违法违规行为的", "", "采取合理措施制止", "及时报告街道办事处、乡镇人民政府依法处理"⟩
theorem rule_95f0f617c283_37 (e) :
    evaluate check_95f0f617c283_37 e = .opposed ↔ Violated check_95f0f617c283_37 e :=
  conflict_iff _ _
example : tests check_95f0f617c283_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第四十二条（节选）　业主大会成立前，街道办事处、乡镇人民政府应当设立公共收益共管账户；
分句条件义务
-/
def check_95f0f617c283_42 : Branch := ⟨.d, "业主大会成立前", "街道办事处、乡镇人民政府", "设立公共收益共管账户", ""⟩
theorem rule_95f0f617c283_42 (e) :
    evaluate check_95f0f617c283_42 e = .opposed ↔ Violated check_95f0f617c283_42 e :=
  conflict_iff _ _
example : tests check_95f0f617c283_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第八条（节选）　确需变更的，应当报原审批机关批准。
分句条件义务
-/
def check_ee42c72bc1f9_8 : Branch := ⟨.d, "确需变更的", "", "报原审批机关批准", ""⟩
theorem rule_ee42c72bc1f9_8 (e) :
    evaluate check_ee42c72bc1f9_8 e = .opposed ↔ Violated check_ee42c72bc1f9_8 e :=
  conflict_iff _ _
example : tests check_ee42c72bc1f9_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第二十七条（节选）　交通客运场站、学校、医院、商业综合体以及其他人流密集的公共场所设有机动车临时停靠设施的，机动车驾驶人应当在临时停靠设施内停车上下乘客，并即停即走。
条件下的两项义务
-/
def check_ee42c72bc1f9_27 : Branch := ⟨.dd, "交通客运场站、学校、医院、商业综合体以及其他人流密集的公共场所设有机动车临时停靠设施的", "机动车驾驶人", "在临时停靠设施内停车上下乘客", "即停即走"⟩
theorem rule_ee42c72bc1f9_27 (e) :
    evaluate check_ee42c72bc1f9_27 e = .opposed ↔ Violated check_ee42c72bc1f9_27 e :=
  conflict_iff _ _
example : tests check_ee42c72bc1f9_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第二十一条（节选）　放弃饲养的，应当将犬只妥善处置或者送交犬只收留场所。
分句条件义务
-/
def check_43cdc5e12ee2_21 : Branch := ⟨.d, "放弃饲养的", "", "将犬只妥善处置或者送交犬只收留场所", ""⟩
theorem rule_43cdc5e12ee2_21 (e) :
    evaluate check_43cdc5e12ee2_21 e = .opposed ↔ Violated check_43cdc5e12ee2_21 e :=
  conflict_iff _ _
example : tests check_43cdc5e12ee2_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d
原文节选
第十一条（节选）　医疗废物集中处置单位在接收医疗废物时，应当对医疗废物的包装和标识进行检查，并执行危险废物转移联单制度。
条件下的两项义务
-/
def check_9a7985cd02ea_11 : Branch := ⟨.dd, "医疗废物集中处置单位在接收医疗废物时", "", "对医疗废物的包装和标识进行检查", "执行危险废物转移联单制度"⟩
theorem rule_9a7985cd02ea_11 (e) :
    evaluate check_9a7985cd02ea_11 e = .opposed ↔ Violated check_9a7985cd02ea_11 e :=
  conflict_iff _ _
example : tests check_9a7985cd02ea_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第二十三条（节选）　对不听劝阻的，应当向属地城市管理行政执法部门举报，并协助调查。
条件下的两项义务
-/
def check_d3ef94b8b963_23 : Branch := ⟨.dd, "对不听劝阻的", "", "向属地城市管理行政执法部门举报", "协助调查"⟩
theorem rule_d3ef94b8b963_23 (e) :
    evaluate check_d3ef94b8b963_23 e = .opposed ↔ Violated check_d3ef94b8b963_23 e :=
  conflict_iff _ _
example : tests check_d3ef94b8b963_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第二十五条（节选）　管理责任人发现收集、运输企业违反分类收集、运输要求的，应当向属地城市管理行政执法部门举报，并协助调查。
条件下的两项义务
-/
def check_d3ef94b8b963_25 : Branch := ⟨.dd, "管理责任人发现收集、运输企业违反分类收集、运输要求的", "", "向属地城市管理行政执法部门举报", "协助调查"⟩
theorem rule_d3ef94b8b963_25 (e) :
    evaluate check_d3ef94b8b963_25 e = .opposed ↔ Violated check_d3ef94b8b963_25 e :=
  conflict_iff _ _
example : tests check_d3ef94b8b963_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第十一条（节选）　当事人、证人拒绝签名或者不在现场的，应当由无利害关系的见证人签名或者盖章；
分句条件义务
-/
def check_4f39c0c07268_11 : Branch := ⟨.d, "当事人、证人拒绝签名或者不在现场的", "", "由无利害关系的见证人签名或者盖章", ""⟩
theorem rule_4f39c0c07268_11 (e) :
    evaluate check_4f39c0c07268_11 e = .opposed ↔ Violated check_4f39c0c07268_11 e :=
  conflict_iff _ _
example : tests check_4f39c0c07268_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第十三条（节选）　依照法律、行政法规规定采取查封、扣押措施后，应当在法定期限查清事实，依法作出没收、销毁或者解除查封、扣押措施的决定。
分句条件义务
-/
def check_4f39c0c07268_13 : Branch := ⟨.d, "依照法律、行政法规规定采取查封、扣押措施后", "", "在法定期限查清事实，依法作出没收、销毁或者解除查封、扣押措施的决定", ""⟩
theorem rule_4f39c0c07268_13 (e) :
    evaluate check_4f39c0c07268_13 e = .opposed ↔ Violated check_4f39c0c07268_13 e :=
  conflict_iff _ _
example : tests check_4f39c0c07268_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第二十五条（节选）　上级部门发现下级部门有不当或者违法行为的，应当责令改正或者撤销具体行政行为；
分句条件义务
-/
def check_4f39c0c07268_25 : Branch := ⟨.d, "上级部门发现下级部门有不当或者违法行为的", "", "责令改正或者撤销具体行政行为", ""⟩
theorem rule_4f39c0c07268_25 (e) :
    evaluate check_4f39c0c07268_25 e = .opposed ↔ Violated check_4f39c0c07268_25 e :=
  conflict_iff _ _
example : tests check_4f39c0c07268_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第二十条（节选）　设计方案确需变更时，应当经原审查、审批机关同意，并不得降低绿化指标。
条件下的义务与禁止
-/
def check_28538618fb8a_20 : Branch := ⟨.db, "设计方案确需变更时", "", "经原审查、审批机关同意", "降低绿化指标"⟩
theorem rule_28538618fb8a_20 (e) :
    evaluate check_28538618fb8a_20 e = .opposed ↔ Violated check_28538618fb8a_20 e :=
  conflict_iff _ _
example : tests check_28538618fb8a_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第二十九条（节选）　属于违法行为的，应当协助调查取证。
分句条件义务
-/
def check_21fdee3ac3dc_29 : Branch := ⟨.d, "属于违法行为的", "", "协助调查取证", ""⟩
theorem rule_21fdee3ac3dc_29 (e) :
    evaluate check_21fdee3ac3dc_29 e = .opposed ↔ Violated check_21fdee3ac3dc_29 e :=
  conflict_iff _ _
example : tests check_21fdee3ac3dc_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第九条（节选）　已经建设的，应当按照景区规划，逐步迁出。
分句条件义务
-/
def check_71a5902281b4_9 : Branch := ⟨.d, "已经建设的", "", "按照景区规划，逐步迁出", ""⟩
theorem rule_71a5902281b4_9 (e) :
    evaluate check_71a5902281b4_9 e = .opposed ↔ Violated check_71a5902281b4_9 e :=
  conflict_iff _ _
example : tests check_71a5902281b4_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第十二条（节选）　未经监督检验或者监督检验不合格的，不得交付使用。
分句条件禁止
-/
def check_ec22b26bd359_12 : Branch := ⟨.b, "未经监督检验或者监督检验不合格的", "", "交付使用", ""⟩
theorem rule_ec22b26bd359_12 (e) :
    evaluate check_ec22b26bd359_12 e = .opposed ↔ Violated check_ec22b26bd359_12 e :=
  conflict_iff _ _
example : tests check_ec22b26bd359_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
