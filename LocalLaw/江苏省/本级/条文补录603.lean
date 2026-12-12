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

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第二十七条（节选）　因特殊原因确需改变捐赠财产用途的，应当征得捐赠人的书面同意；
分句条件义务
-/
def check_b65dfe32da79_27 : Branch := ⟨.d, "因特殊原因确需改变捐赠财产用途的", "", "征得捐赠人的书面同意", ""⟩
theorem rule_b65dfe32da79_27 (e) :
    evaluate check_b65dfe32da79_27 e = .opposed ↔ Violated check_b65dfe32da79_27 e :=
  conflict_iff _ _
example : tests check_b65dfe32da79_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第四十条（节选）　被查询对象收到统计检查查询书后，应当按照规定期限如实书面答复，提供相关证明和资料。
分句条件义务
-/
def check_b2af5621c42d_40 : Branch := ⟨.d, "被查询对象收到统计检查查询书后", "", "按照规定期限如实书面答复，提供相关证明和资料", ""⟩
theorem rule_b2af5621c42d_40 (e) :
    evaluate check_b2af5621c42d_40 e = .opposed ↔ Violated check_b2af5621c42d_40 e :=
  conflict_iff _ _
example : tests check_b2af5621c42d_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第十二条（节选）　县级以上地方人民政府发展改革部门在项目立项时，应当落实绿色建筑要求，并将绿色建筑要求纳入固定资产投资项目节能评估和审查范围。
条件下的两项义务
-/
def check_8714c60de370_12 : Branch := ⟨.dd, "县级以上地方人民政府发展改革部门在项目立项时", "", "落实绿色建筑要求", "将绿色建筑要求纳入固定资产投资项目节能评估和审查范围"⟩
theorem rule_8714c60de370_12 (e) :
    evaluate check_8714c60de370_12 e = .opposed ↔ Violated check_8714c60de370_12 e :=
  conflict_iff _ _
example : tests check_8714c60de370_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第二十七条（节选）　发生上述行为时，物业服务企业、业主委员会或者物业管理委员会应当及时劝阻、制止；
分句条件义务
-/
def check_8714c60de370_27 : Branch := ⟨.d, "发生上述行为时", "物业服务企业、业主委员会或者物业管理委员会", "及时劝阻、制止", ""⟩
theorem rule_8714c60de370_27 (e) :
    evaluate check_8714c60de370_27 e = .opposed ↔ Violated check_8714c60de370_27 e :=
  conflict_iff _ _
example : tests check_8714c60de370_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第四十七条（节选）　有关部门、人民法院应当依法处理，不得推诿、拖延。
义务与禁止
-/
def check_a0eebf2a4b94_47 : Branch := ⟨.db, "", "有关部门、人民法院", "依法处理", "推诿、拖延"⟩
theorem rule_a0eebf2a4b94_47 (e) :
    evaluate check_a0eebf2a4b94_47 e = .opposed ↔ Violated check_a0eebf2a4b94_47 e :=
  conflict_iff _ _
example : tests check_a0eebf2a4b94_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第十七条（节选）　无法避免的，建设单位或者个人应当进行修复。
分句条件义务
-/
def check_997d26a5c758_17 : Branch := ⟨.d, "无法避免的", "建设单位或者个人", "进行修复", ""⟩
theorem rule_997d26a5c758_17 (e) :
    evaluate check_997d26a5c758_17 e = .opposed ↔ Violated check_997d26a5c758_17 e :=
  conflict_iff _ _
example : tests check_997d26a5c758_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第三十一条（节选）　县级以上地方人民政府农业以及其他有关行政主管部门对耕地质量进行监督检查时，被检查的单位和个人应当如实提供有关情况和资料，不得拒绝、阻挠。
条件下的义务与禁止
-/
def check_997d26a5c758_31 : Branch := ⟨.db, "县级以上地方人民政府农业以及其他有关行政主管部门对耕地质量进行监督检查时", "被检查的单位和个人", "如实提供有关情况和资料", "拒绝、阻挠"⟩
theorem rule_997d26a5c758_31 (e) :
    evaluate check_997d26a5c758_31 e = .opposed ↔ Violated check_997d26a5c758_31 e :=
  conflict_iff _ _
example : tests check_997d26a5c758_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第二十四条（节选）　发现劳动者有职业禁忌的，应当及时告知用人单位和劳动者本人。
分句条件义务
-/
def check_c8722aaca1a0_24 : Branch := ⟨.d, "发现劳动者有职业禁忌的", "", "及时告知用人单位和劳动者本人", ""⟩
theorem rule_c8722aaca1a0_24 (e) :
    evaluate check_c8722aaca1a0_24 e = .opposed ↔ Violated check_c8722aaca1a0_24 e :=
  conflict_iff _ _
example : tests check_c8722aaca1a0_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第十三条（节选）　计划用水户超计划用水百分之三十以上的，应当进行水平衡测试和接受水行政主管部门的用水审计，并对存在问题予以整改。
条件下的两项义务
-/
def check_9398348b5efe_13 : Branch := ⟨.dd, "计划用水户超计划用水百分之三十以上的", "", "进行水平衡测试和接受水行政主管部门的用水审计", "对存在问题予以整改"⟩
theorem rule_9398348b5efe_13 (e) :
    evaluate check_9398348b5efe_13 e = .opposed ↔ Violated check_9398348b5efe_13 e :=
  conflict_iff _ _
example : tests check_9398348b5efe_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第十七条（节选）　计划用水户用水效率低于控制指标的，水行政主管部门应当削减其用水计划。
分句条件义务
-/
def check_9398348b5efe_17 : Branch := ⟨.d, "计划用水户用水效率低于控制指标的", "水行政主管部门", "削减其用水计划", ""⟩
theorem rule_9398348b5efe_17 (e) :
    evaluate check_9398348b5efe_17 e = .opposed ↔ Violated check_9398348b5efe_17 e :=
  conflict_iff _ _
example : tests check_9398348b5efe_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第二十七条（节选）　建设单位在组织工程竣工验收时，应当有水行政主管部门参加。
分句条件义务
-/
def check_9398348b5efe_27 : Branch := ⟨.d, "建设单位在组织工程竣工验收时", "", "有水行政主管部门参加", ""⟩
theorem rule_9398348b5efe_27 (e) :
    evaluate check_9398348b5efe_27 e = .opposed ↔ Violated check_9398348b5efe_27 e :=
  conflict_iff _ _
example : tests check_9398348b5efe_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第十五条（节选）　设计、建设等单位应当遵守合理用能标准和节能设计规范，不得使用国家明令淘汰的用能设备、生产工艺。
义务与禁止
-/
def check_aab5993d91c1_15 : Branch := ⟨.db, "", "设计、建设等单位", "遵守合理用能标准和节能设计规范", "使用国家明令淘汰的用能设备、生产工艺"⟩
theorem rule_aab5993d91c1_15 (e) :
    evaluate check_aab5993d91c1_15 e = .opposed ↔ Violated check_aab5993d91c1_15 e :=
  conflict_iff _ _
example : tests check_aab5993d91c1_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第四十条（节选）　当事人、利害关系人申请听证符合条件的，行政机关应当受理，并依法组织听证；
条件下的两项义务
-/
def check_9058c6e11002_40 : Branch := ⟨.dd, "当事人、利害关系人申请听证符合条件的", "行政机关", "受理", "依法组织听证"⟩
theorem rule_9058c6e11002_40 (e) :
    evaluate check_9058c6e11002_40 e = .opposed ↔ Violated check_9058c6e11002_40 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第四十三条（节选）　行政机关调查时，工作人员应当依法向当事人或者有关人员主动出示证件，说明调查事项和依据；
分句条件义务
-/
def check_9058c6e11002_43 : Branch := ⟨.d, "行政机关调查时", "工作人员", "依法向当事人或者有关人员主动出示证件，说明调查事项和依据", ""⟩
theorem rule_9058c6e11002_43 (e) :
    evaluate check_9058c6e11002_43 e = .opposed ↔ Violated check_9058c6e11002_43 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第四十七条（节选）　未经法制审核或者审核未通过的，不得作出。
分句条件禁止
-/
def check_9058c6e11002_47 : Branch := ⟨.b, "未经法制审核或者审核未通过的", "", "作出", ""⟩
theorem rule_9058c6e11002_47 (e) :
    evaluate check_9058c6e11002_47 e = .opposed ↔ Violated check_9058c6e11002_47 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_47 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第五十四条（节选）　当事人送达地址发生变更的，应当及时告知行政机关；
分句条件义务
-/
def check_9058c6e11002_54 : Branch := ⟨.d, "当事人送达地址发生变更的", "", "及时告知行政机关", ""⟩
theorem rule_9058c6e11002_54 (e) :
    evaluate check_9058c6e11002_54 e = .opposed ↔ Violated check_9058c6e11002_54 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第五十五条（节选）　受送达人是法人或者其他组织的，应当由法人的法定代表人、其他组织的主要负责人或者该法人、其他组织负责收件的人签收；
分句条件义务
-/
def check_9058c6e11002_55 : Branch := ⟨.d, "受送达人是法人或者其他组织的", "", "由法人的法定代表人、其他组织的主要负责人或者该法人、其他组织负责收件的人签收", ""⟩
theorem rule_9058c6e11002_55 (e) :
    evaluate check_9058c6e11002_55 e = .opposed ↔ Violated check_9058c6e11002_55 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第六十三条（节选）　行政行为不予撤销的，行政机关应当自行采取补救措施；
分句条件义务
-/
def check_9058c6e11002_63 : Branch := ⟨.d, "行政行为不予撤销的", "行政机关", "自行采取补救措施", ""⟩
theorem rule_9058c6e11002_63 (e) :
    evaluate check_9058c6e11002_63 e = .opposed ↔ Violated check_9058c6e11002_63 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第六十八条（节选）　未经合法性审查或者审查未通过的，不得提请审议。
分句条件禁止
-/
def check_9058c6e11002_68 : Branch := ⟨.b, "未经合法性审查或者审查未通过的", "", "提请审议", ""⟩
theorem rule_9058c6e11002_68 (e) :
    evaluate check_9058c6e11002_68 e = .opposed ↔ Violated check_9058c6e11002_68 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_68 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第七十七条（节选）　行政机关作出涉及市场主体经济活动的重大行政决策时，应当进行公平竞争审查；
分句条件义务
-/
def check_9058c6e11002_77 : Branch := ⟨.d, "行政机关作出涉及市场主体经济活动的重大行政决策时", "", "进行公平竞争审查", ""⟩
theorem rule_9058c6e11002_77 (e) :
    evaluate check_9058c6e11002_77 e = .opposed ↔ Violated check_9058c6e11002_77 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_77 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第九十一条（节选）　不制作行政给付决定书的，应当按照有关规定告知相关当事人。
分句条件义务
-/
def check_9058c6e11002_91 : Branch := ⟨.d, "不制作行政给付决定书的", "", "按照有关规定告知相关当事人", ""⟩
theorem rule_9058c6e11002_91 (e) :
    evaluate check_9058c6e11002_91 e = .opposed ↔ Violated check_9058c6e11002_91 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_91 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第九十三条（节选）　公民、法人或者其他组织以欺骗、胁迫、贿赂等不正当手段取得行政给付的，行政机关应当依法撤销，并予以追回。
条件下的两项义务
-/
def check_9058c6e11002_93 : Branch := ⟨.dd, "公民、法人或者其他组织以欺骗、胁迫、贿赂等不正当手段取得行政给付的", "行政机关", "依法撤销", "予以追回"⟩
theorem rule_9058c6e11002_93 (e) :
    evaluate check_9058c6e11002_93 e = .opposed ↔ Violated check_9058c6e11002_93 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_93 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百二十八条（节选）　行政机关实施物质奖励的，应当设立账册进行登记，并按照有关规定接受审计监督。
条件下的两项义务
-/
def check_9058c6e11002_128 : Branch := ⟨.dd, "行政机关实施物质奖励的", "", "设立账册进行登记", "按照有关规定接受审计监督"⟩
theorem rule_9058c6e11002_128 (e) :
    evaluate check_9058c6e11002_128 e = .opposed ↔ Violated check_9058c6e11002_128 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_128 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百三十六条（节选）　符合受理条件且另一方同意行政调解的，应当受理并依法组织调解；
分句条件义务
-/
def check_9058c6e11002_136 : Branch := ⟨.d, "符合受理条件且另一方同意行政调解的", "", "受理并依法组织调解", ""⟩
theorem rule_9058c6e11002_136 (e) :
    evaluate check_9058c6e11002_136 e = .opposed ↔ Violated check_9058c6e11002_136 e :=
  conflict_iff _ _
example : tests check_9058c6e11002_136 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第十二条（节选）　对方有异议的，应当重新操作并显示量值。
分句条件义务
-/
def check_cd12087beec2_12 : Branch := ⟨.d, "对方有异议的", "", "重新操作并显示量值", ""⟩
theorem rule_cd12087beec2_12 (e) :
    evaluate check_cd12087beec2_12 e = .opposed ↔ Violated check_cd12087beec2_12 e :=
  conflict_iff _ _
example : tests check_cd12087beec2_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第二十七条（节选）　计量行政执法人员和计量检定测试人员在执行公务时，应当为经营者保守商业秘密和技术秘密；
分句条件义务
-/
def check_cd12087beec2_27 : Branch := ⟨.d, "计量行政执法人员和计量检定测试人员在执行公务时", "", "为经营者保守商业秘密和技术秘密", ""⟩
theorem rule_cd12087beec2_27 (e) :
    evaluate check_cd12087beec2_27 e = .opposed ↔ Violated check_cd12087beec2_27 e :=
  conflict_iff _ _
example : tests check_cd12087beec2_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第四十六条（节选）　确需转让或者改变用途的，应当依法履行审批手续。
分句条件义务
-/
def check_07f71b14e6f5_46 : Branch := ⟨.d, "确需转让或者改变用途的", "", "依法履行审批手续", ""⟩
theorem rule_07f71b14e6f5_46 (e) :
    evaluate check_07f71b14e6f5_46 e = .opposed ↔ Violated check_07f71b14e6f5_46 e :=
  conflict_iff _ _
example : tests check_07f71b14e6f5_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第十九条（节选）　任何单位和个人不得擅自改变机动车已登记的结构、构造或者特征，不得擅自改变非机动车已登记的结构、构造。
两项禁止
-/
def check_ea992f929534_19 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变机动车已登记的结构、构造或者特征", "擅自改变非机动车已登记的结构、构造"⟩
theorem rule_ea992f929534_19 (e) :
    evaluate check_ea992f929534_19 e = .opposed ↔ Violated check_ea992f929534_19 e :=
  conflict_iff _ _
example : tests check_ea992f929534_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第二十四条（节选）　未经检验合格的，不得上道路行驶。
分句条件禁止
-/
def check_ea992f929534_24 : Branch := ⟨.b, "未经检验合格的", "", "上道路行驶", ""⟩
theorem rule_ea992f929534_24 (e) :
    evaluate check_ea992f929534_24 e = .opposed ↔ Violated check_ea992f929534_24 e :=
  conflict_iff _ _
example : tests check_ea992f929534_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第四十四条（节选）　遮挡道路交通安全设施或者妨碍交通安全视距的，其所有人、管理人应当及时采取措施排除妨碍。
分句条件义务
-/
def check_ea992f929534_44 : Branch := ⟨.d, "遮挡道路交通安全设施或者妨碍交通安全视距的", "其所有人、管理人", "及时采取措施排除妨碍", ""⟩
theorem rule_ea992f929534_44 (e) :
    evaluate check_ea992f929534_44 e = .opposed ↔ Violated check_ea992f929534_44 e :=
  conflict_iff _ _
example : tests check_ea992f929534_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第六十五条（节选）　公安机关交通管理部门应当妥善保管相关资料，不得用于与调查道路交通事故无关的活动。
义务与禁止
-/
def check_ea992f929534_65 : Branch := ⟨.db, "", "公安机关交通管理部门", "妥善保管相关资料", "用于与调查道路交通事故无关的活动"⟩
theorem rule_ea992f929534_65 (e) :
    evaluate check_ea992f929534_65 e = .opposed ↔ Violated check_ea992f929534_65 e :=
  conflict_iff _ _
example : tests check_ea992f929534_65 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第五十五条（节选）　发现驾驶人员身体条件、心理状况、行为习惯等不适合安全行车要求的，不得安排其驾驶客运、货运车辆。
分句条件禁止
-/
def check_11c787d5efb1_55 : Branch := ⟨.b, "发现驾驶人员身体条件、心理状况、行为习惯等不适合安全行车要求的", "", "安排其驾驶客运、货运车辆", ""⟩
theorem rule_11c787d5efb1_55 (e) :
    evaluate check_11c787d5efb1_55 e = .opposed ↔ Violated check_11c787d5efb1_55 e :=
  conflict_iff _ _
example : tests check_11c787d5efb1_55 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第十五条（节选）　已建成建筑物在主出入口或者楼房地面层无法设置邮件接收场所的，应当为邮政企业投递邮件提供便利，不得无故阻挠邮政企业从业人员进入。
条件下的义务与禁止
-/
def check_9bfbcb0f3f29_15 : Branch := ⟨.db, "已建成建筑物在主出入口或者楼房地面层无法设置邮件接收场所的", "", "为邮政企业投递邮件提供便利", "无故阻挠邮政企业从业人员进入"⟩
theorem rule_9bfbcb0f3f29_15 (e) :
    evaluate check_9bfbcb0f3f29_15 e = .opposed ↔ Violated check_9bfbcb0f3f29_15 e :=
  conflict_iff _ _
example : tests check_9bfbcb0f3f29_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第二十七条（节选）　发生严重道路交通安全违法行为或者重大道路交通事故不能放行时，公安机关交通管理部门应当协助邮政企业及时驳载邮件。
分句条件义务
-/
def check_9bfbcb0f3f29_27 : Branch := ⟨.d, "发生严重道路交通安全违法行为或者重大道路交通事故不能放行时", "公安机关交通管理部门", "协助邮政企业及时驳载邮件", ""⟩
theorem rule_9bfbcb0f3f29_27 (e) :
    evaluate check_9bfbcb0f3f29_27 e = .opposed ↔ Violated check_9bfbcb0f3f29_27 e :=
  conflict_iff _ _
example : tests check_9bfbcb0f3f29_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第三十八条（节选）　快递运输车辆在运递快件发生道路交通安全违法行为或者道路交通事故时，公安机关交通管理部门应当尽快处理，并协助经营快递业务的企业保护快件安全；
条件下的两项义务
-/
def check_9bfbcb0f3f29_38 : Branch := ⟨.dd, "快递运输车辆在运递快件发生道路交通安全违法行为或者道路交通事故时", "公安机关交通管理部门", "尽快处理", "协助经营快递业务的企业保护快件安全"⟩
theorem rule_9bfbcb0f3f29_38 (e) :
    evaluate check_9bfbcb0f3f29_38 e = .opposed ↔ Violated check_9bfbcb0f3f29_38 e :=
  conflict_iff _ _
example : tests check_9bfbcb0f3f29_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第十一条（节选）　确需新建、改建、扩建建筑物、构筑物的，应当依法报经自然资源主管部门批准；
分句条件义务
-/
def check_3dd2126df802_11 : Branch := ⟨.d, "确需新建、改建、扩建建筑物、构筑物的", "", "依法报经自然资源主管部门批准", ""⟩
theorem rule_3dd2126df802_11 (e) :
    evaluate check_3dd2126df802_11 e = .opposed ↔ Violated check_3dd2126df802_11 e :=
  conflict_iff _ _
example : tests check_3dd2126df802_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第十七条（节选）　与高速铁路并行的，应当提高防护设施安全防撞等级。
分句条件义务
-/
def check_3dd2126df802_17 : Branch := ⟨.d, "与高速铁路并行的", "", "提高防护设施安全防撞等级", ""⟩
theorem rule_3dd2126df802_17 (e) :
    evaluate check_3dd2126df802_17 e = .opposed ↔ Violated check_3dd2126df802_17 e :=
  conflict_iff _ _
example : tests check_3dd2126df802_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第二十三条（节选）　因安全保卫、应急救援、现场勘察、农业作业、施工作业、气象探测等确需开展上述飞行活动的，应当提前通知铁路运输企业，并按照规定采取必要的安全防护措施。
条件下的两项义务
-/
def check_3dd2126df802_23 : Branch := ⟨.dd, "因安全保卫、应急救援、现场勘察、农业作业、施工作业、气象探测等确需开展上述飞行活动的", "", "提前通知铁路运输企业", "按照规定采取必要的安全防护措施"⟩
theorem rule_3dd2126df802_23 (e) :
    evaluate check_3dd2126df802_23 e = .opposed ↔ Violated check_3dd2126df802_23 e :=
  conflict_iff _ _
example : tests check_3dd2126df802_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第三十条（节选）　在电气化铁路接触网及其支柱附挂通信、有线电视电缆等设施设备的，应当符合铁路安全相关技术规范要求，并按照有关规定报经批准。
条件下的两项义务
-/
def check_3dd2126df802_30 : Branch := ⟨.dd, "在电气化铁路接触网及其支柱附挂通信、有线电视电缆等设施设备的", "", "符合铁路安全相关技术规范要求", "按照有关规定报经批准"⟩
theorem rule_3dd2126df802_30 (e) :
    evaluate check_3dd2126df802_30 e = .opposed ↔ Violated check_3dd2126df802_30 e :=
  conflict_iff _ _
example : tests check_3dd2126df802_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第三十一条（节选）　铁路运输对沿线既有住宅、办公楼等噪声敏感建筑物造成噪声污染的，铁路运输企业和铁路沿线设区的市、县（市、区）人民政府应当对噪声污染情况进行调查，制定噪声污染治理方案。
分句条件义务
-/
def check_3dd2126df802_31 : Branch := ⟨.d, "铁路运输对沿线既有住宅、办公楼等噪声敏感建筑物造成噪声污染的", "铁路运输企业和铁路沿线设区的市、县（市、区）人民政府", "对噪声污染情况进行调查，制定噪声污染治理方案", ""⟩
theorem rule_3dd2126df802_31 (e) :
    evaluate check_3dd2126df802_31 e = .opposed ↔ Violated check_3dd2126df802_31 e :=
  conflict_iff _ _
example : tests check_3dd2126df802_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第十五条（节选）　已经圈圩的，应当按照防洪规划的要求进行治理，有计划地实施退地、平圩还湖或者合理调整利用。
分句条件义务
-/
def check_3744af96fb70_15 : Branch := ⟨.d, "已经圈圩的", "", "按照防洪规划的要求进行治理，有计划地实施退地、平圩还湖或者合理调整利用", ""⟩
theorem rule_3744af96fb70_15 (e) :
    evaluate check_3744af96fb70_15 e = .opposed ↔ Violated check_3744af96fb70_15 e :=
  conflict_iff _ _
example : tests check_3744af96fb70_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第二十八条（节选）　对各类房屋建筑及其附属设施进行装修、维修、改建时，不得擅自破坏主体结构、增加荷载，不得破坏抗震设施。
条件下的两项禁止
-/
def check_63d1cbdae674_28 : Branch := ⟨.bb, "对各类房屋建筑及其附属设施进行装修、维修、改建时", "", "擅自破坏主体结构、增加荷载", "破坏抗震设施"⟩
theorem rule_63d1cbdae674_28 (e) :
    evaluate check_63d1cbdae674_28 e = .opposed ↔ Violated check_63d1cbdae674_28 e :=
  conflict_iff _ _
example : tests check_63d1cbdae674_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第二十二条（节选）　协商代表应当保守在集体协商中知悉的用人单位的商业秘密，不得泄露。
义务与禁止
-/
def check_7456336c1af2_22 : Branch := ⟨.db, "", "协商代表", "保守在集体协商中知悉的用人单位的商业秘密", "泄露"⟩
theorem rule_7456336c1af2_22 (e) :
    evaluate check_7456336c1af2_22 e = .opposed ↔ Violated check_7456336c1af2_22 e :=
  conflict_iff _ _
example : tests check_7456336c1af2_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第五十四条（节选）　发现保护规划未能有效实施或者保护工作不力的，应当及时纠正、处理。
分句条件义务
-/
def check_3790a84de09f_54 : Branch := ⟨.d, "发现保护规划未能有效实施或者保护工作不力的", "", "及时纠正、处理", ""⟩
theorem rule_3790a84de09f_54 (e) :
    evaluate check_3790a84de09f_54 e = .opposed ↔ Violated check_3790a84de09f_54 e :=
  conflict_iff _ _
example : tests check_3790a84de09f_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第九条（节选）　未作规定的，不得委托执收。
分句条件禁止
-/
def check_77baf3d05e85_9 : Branch := ⟨.b, "未作规定的", "", "委托执收", ""⟩
theorem rule_77baf3d05e85_9 (e) :
    evaluate check_77baf3d05e85_9 e = .opposed ↔ Violated check_77baf3d05e85_9 e :=
  conflict_iff _ _
example : tests check_77baf3d05e85_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第十条（节选）　县级以上地方人民政府及其财政部门应当加强非税收入执收管理，不得向执收单位下达非税收入执收指标。
义务与禁止
-/
def check_77baf3d05e85_10 : Branch := ⟨.db, "", "县级以上地方人民政府及其财政部门", "加强非税收入执收管理", "向执收单位下达非税收入执收指标"⟩
theorem rule_77baf3d05e85_10 (e) :
    evaluate check_77baf3d05e85_10 e = .opposed ↔ Violated check_77baf3d05e85_10 e :=
  conflict_iff _ _
example : tests check_77baf3d05e85_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第三十条（节选）　调解不成的，行政机关应当及时作出裁决。
分句条件义务
-/
def check_bfddedf5b047_30 : Branch := ⟨.d, "调解不成的", "行政机关", "及时作出裁决", ""⟩
theorem rule_bfddedf5b047_30 (e) :
    evaluate check_bfddedf5b047_30 e = .opposed ↔ Violated check_bfddedf5b047_30 e :=
  conflict_iff _ _
example : tests check_bfddedf5b047_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第二十五条（节选）　学校发现未成年学生有严重不良行为的，应当及时制止，并向公安机关报告。
条件下的两项义务
-/
def check_e484e80ff537_25 : Branch := ⟨.dd, "学校发现未成年学生有严重不良行为的", "", "及时制止", "向公安机关报告"⟩
theorem rule_e484e80ff537_25 (e) :
    evaluate check_e484e80ff537_25 e = .opposed ↔ Violated check_e484e80ff537_25 e :=
  conflict_iff _ _
example : tests check_e484e80ff537_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第四十二条（节选）　发现可能存在犯罪行为或者未成年人遭受不法侵害的，应当立即向公安机关报告。
分句条件义务
-/
def check_e484e80ff537_42 : Branch := ⟨.d, "发现可能存在犯罪行为或者未成年人遭受不法侵害的", "", "立即向公安机关报告", ""⟩
theorem rule_e484e80ff537_42 (e) :
    evaluate check_e484e80ff537_42 e = .opposed ↔ Violated check_e484e80ff537_42 e :=
  conflict_iff _ _
example : tests check_e484e80ff537_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第十二条（节选）　风景名胜区总体规划批准后，应当标明风景名胜区及其保护地带内的界址，并向社会公布。
条件下的两项义务
-/
def check_2f536304f663_12 : Branch := ⟨.dd, "风景名胜区总体规划批准后", "", "标明风景名胜区及其保护地带内的界址", "向社会公布"⟩
theorem rule_2f536304f663_12 (e) :
    evaluate check_2f536304f663_12 e = .opposed ↔ Violated check_2f536304f663_12 e :=
  conflict_iff _ _
example : tests check_2f536304f663_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第十五条（节选）　采取承包、委托等方式经营食堂的，应当选择取得相应食品经营许可的餐饮服务提供者，并加强对食堂承包方、受委托经营方的监督。
条件下的两项义务
-/
def check_62d68ff1a1b0_15 : Branch := ⟨.dd, "采取承包、委托等方式经营食堂的", "", "选择取得相应食品经营许可的餐饮服务提供者", "加强对食堂承包方、受委托经营方的监督"⟩
theorem rule_62d68ff1a1b0_15 (e) :
    evaluate check_62d68ff1a1b0_15 e = .opposed ↔ Violated check_62d68ff1a1b0_15 e :=
  conflict_iff _ _
example : tests check_62d68ff1a1b0_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第二十七条（节选）　发现食品安全违法行为的，应当及时向所在地县（市、区）食品安全监督管理部门报告。
分句条件义务
-/
def check_62d68ff1a1b0_27 : Branch := ⟨.d, "发现食品安全违法行为的", "", "及时向所在地县（市、区）食品安全监督管理部门报告", ""⟩
theorem rule_62d68ff1a1b0_27 (e) :
    evaluate check_62d68ff1a1b0_27 e = .opposed ↔ Violated check_62d68ff1a1b0_27 e :=
  conflict_iff _ _
example : tests check_62d68ff1a1b0_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第二十九条（节选）　食品安全标准未规定生产工艺的，生产企业应当加强生产过程管理，不得使用可能会给人体带来健康风险的生产工艺组织生产。
条件下的义务与禁止
-/
def check_62d68ff1a1b0_29 : Branch := ⟨.db, "食品安全标准未规定生产工艺的", "生产企业", "加强生产过程管理", "使用可能会给人体带来健康风险的生产工艺组织生产"⟩
theorem rule_62d68ff1a1b0_29 (e) :
    evaluate check_62d68ff1a1b0_29 e = .opposed ↔ Violated check_62d68ff1a1b0_29 e :=
  conflict_iff _ _
example : tests check_62d68ff1a1b0_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第三十五条（节选）　将不同生产日期或者生产批号的食品混装销售的，应当标注最早的生产日期和最先到期的保质期；
分句条件义务
-/
def check_62d68ff1a1b0_35 : Branch := ⟨.d, "将不同生产日期或者生产批号的食品混装销售的", "", "标注最早的生产日期和最先到期的保质期", ""⟩
theorem rule_62d68ff1a1b0_35 (e) :
    evaluate check_62d68ff1a1b0_35 e = .opposed ↔ Violated check_62d68ff1a1b0_35 e :=
  conflict_iff _ _
example : tests check_62d68ff1a1b0_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第三十七条（节选）　改变产品名称、配方、生产工艺、标签说明书等产品技术要求内容的，应当按照有关规定申请变更注册或者备案。
分句条件义务
-/
def check_62d68ff1a1b0_37 : Branch := ⟨.d, "改变产品名称、配方、生产工艺、标签说明书等产品技术要求内容的", "", "按照有关规定申请变更注册或者备案", ""⟩
theorem rule_62d68ff1a1b0_37 (e) :
    evaluate check_62d68ff1a1b0_37 e = .opposed ↔ Violated check_62d68ff1a1b0_37 e :=
  conflict_iff _ _
example : tests check_62d68ff1a1b0_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第四十八条（节选）　贮存、配送食品时，应当采取措施防止食品受到污染；
分句条件义务
-/
def check_62d68ff1a1b0_48 : Branch := ⟨.d, "贮存、配送食品时", "", "采取措施防止食品受到污染", ""⟩
theorem rule_62d68ff1a1b0_48 (e) :
    evaluate check_62d68ff1a1b0_48 e = .opposed ↔ Violated check_62d68ff1a1b0_48 e :=
  conflict_iff _ _
example : tests check_62d68ff1a1b0_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第五十九条（节选）　拒不改正的，应当终止委托检验；
分句条件义务
-/
def check_62d68ff1a1b0_59 : Branch := ⟨.d, "拒不改正的", "", "终止委托检验", ""⟩
theorem rule_62d68ff1a1b0_59 (e) :
    evaluate check_62d68ff1a1b0_59 e = .opposed ↔ Violated check_62d68ff1a1b0_59 e :=
  conflict_iff _ _
example : tests check_62d68ff1a1b0_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第十二条（节选）　有效期满需要延续的，应当在届满三十日前，向原发证部门提出申请。
分句条件义务
-/
def check_2a254412145f_12 : Branch := ⟨.d, "有效期满需要延续的", "", "在届满三十日前，向原发证部门提出申请", ""⟩
theorem rule_2a254412145f_12 (e) :
    evaluate check_2a254412145f_12 e = .opposed ↔ Violated check_2a254412145f_12 e :=
  conflict_iff _ _
example : tests check_2a254412145f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第十八条（节选）　食品小作坊生产加工散装食品的，应当在盛放该食品的容器上采用贴标或者挂牌等方式标明食品的名称、生产日期、保质期、贮存条件等信息；
分句条件义务
-/
def check_2a254412145f_18 : Branch := ⟨.d, "食品小作坊生产加工散装食品的", "", "在盛放该食品的容器上采用贴标或者挂牌等方式标明食品的名称、生产日期、保质期、贮存条件等信息", ""⟩
theorem rule_2a254412145f_18 (e) :
    evaluate check_2a254412145f_18 e = .opposed ↔ Violated check_2a254412145f_18 e :=
  conflict_iff _ _
example : tests check_2a254412145f_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第十一条（节选）　在高速公路通车前，建设单位应当将上跨高速公路的与高速公路分离的桥梁、下穿高速公路的道路、收费站连接线等设施及时移交给原道路管理单位管理；
分句条件义务
-/
def check_c88e4faede7c_11 : Branch := ⟨.d, "在高速公路通车前", "建设单位", "将上跨高速公路的与高速公路分离的桥梁、下穿高速公路的道路、收费站连接线等设施及时移交给原道路管理单位管理", ""⟩
theorem rule_c88e4faede7c_11 (e) :
    evaluate check_c88e4faede7c_11 e = .opposed ↔ Violated check_c88e4faede7c_11 e :=
  conflict_iff _ _
example : tests check_c88e4faede7c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第十四条（节选）　高速公路桥梁的桥下空间和涵洞内有堆积物、搭建设施的，高速公路经营管理单位应当及时组织清除；
分句条件义务
-/
def check_c88e4faede7c_14 : Branch := ⟨.d, "高速公路桥梁的桥下空间和涵洞内有堆积物、搭建设施的", "高速公路经营管理单位", "及时组织清除", ""⟩
theorem rule_c88e4faede7c_14 (e) :
    evaluate check_c88e4faede7c_14 e = .opposed ↔ Violated check_c88e4faede7c_14 e :=
  conflict_iff _ _
example : tests check_c88e4faede7c_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第十五条（节选）　对达不到高速公路技术规范要求的，应当责成高速公路经营管理单位限期采取相应措施。
分句条件义务
-/
def check_c88e4faede7c_15 : Branch := ⟨.d, "对达不到高速公路技术规范要求的", "", "责成高速公路经营管理单位限期采取相应措施", ""⟩
theorem rule_c88e4faede7c_15 (e) :
    evaluate check_c88e4faede7c_15 e = .opposed ↔ Violated check_c88e4faede7c_15 e :=
  conflict_iff _ _
example : tests check_c88e4faede7c_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第二十一条（节选）　省高速公路管理机构在路政巡查中发现高速公路桥梁的桥下空间和涵洞内有堆积物、搭建设施的，应当责令当事人清除；
分句条件义务
-/
def check_c88e4faede7c_21 : Branch := ⟨.d, "省高速公路管理机构在路政巡查中发现高速公路桥梁的桥下空间和涵洞内有堆积物、搭建设施的", "", "责令当事人清除", ""⟩
theorem rule_c88e4faede7c_21 (e) :
    evaluate check_c88e4faede7c_21 e = .opposed ↔ Violated check_c88e4faede7c_21 e :=
  conflict_iff _ _
example : tests check_c88e4faede7c_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第二十八条（节选）　发现桥梁及其防碰撞设施受损的，应当及时通知高速公路经营管理单位，并根据情况发布航行通告。
条件下的两项义务
-/
def check_c88e4faede7c_28 : Branch := ⟨.dd, "发现桥梁及其防碰撞设施受损的", "", "及时通知高速公路经营管理单位", "根据情况发布航行通告"⟩
theorem rule_c88e4faede7c_28 (e) :
    evaluate check_c88e4faede7c_28 e = .opposed ↔ Violated check_c88e4faede7c_28 e :=
  conflict_iff _ _
example : tests check_c88e4faede7c_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第九条（节选）　高速公路发生火灾等灾害事故后，公安、交通运输等部门和高速公路经营管理单位应当按照职责立即依法采取相应措施，保障应急救援车辆和人员迅速通行。
分句条件义务
-/
def check_aef4f1b806b2_9 : Branch := ⟨.d, "高速公路发生火灾等灾害事故后", "公安、交通运输等部门和高速公路经营管理单位", "按照职责立即依法采取相应措施，保障应急救援车辆和人员迅速通行", ""⟩
theorem rule_aef4f1b806b2_9 (e) :
    evaluate check_aef4f1b806b2_9 e = .opposed ↔ Violated check_aef4f1b806b2_9 e :=
  conflict_iff _ _
example : tests check_aef4f1b806b2_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
