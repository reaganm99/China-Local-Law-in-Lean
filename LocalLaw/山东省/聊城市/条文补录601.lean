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

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第四十四条（节选）　属于其他部门职责范围的，应当及时移交并积极配合协助处理。
分句条件义务
-/
def check_b5d95046d618_44 : Branch := ⟨.d, "属于其他部门职责范围的", "", "及时移交并积极配合协助处理", ""⟩
theorem rule_b5d95046d618_44 (e) :
    evaluate check_b5d95046d618_44 e = .opposed ↔ Violated check_b5d95046d618_44 e :=
  conflict_iff _ _
example : tests check_b5d95046d618_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第七条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_4e48627bf47d_7 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_4e48627bf47d_7 (e) :
    evaluate check_4e48627bf47d_7 e = .opposed ↔ Violated check_4e48627bf47d_7 e :=
  conflict_iff _ _
example : tests check_4e48627bf47d_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第十三条（节选）　供热工程未经验收或者验收不合格的，不得交付使用；
分句条件禁止
-/
def check_4e48627bf47d_13 : Branch := ⟨.b, "供热工程未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_4e48627bf47d_13 (e) :
    evaluate check_4e48627bf47d_13 e = .opposed ↔ Violated check_4e48627bf47d_13 e :=
  conflict_iff _ _
example : tests check_4e48627bf47d_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第十七条（节选）　养犬人继续养犬的，应当于签注期满前三十日内，凭有效的犬只狂犬病免疫证办理签注手续。
分句条件义务
-/
def check_9ff6b7dfdd39_17 : Branch := ⟨.d, "养犬人继续养犬的", "", "于签注期满前三十日内，凭有效的犬只狂犬病免疫证办理签注手续", ""⟩
theorem rule_9ff6b7dfdd39_17 (e) :
    evaluate check_9ff6b7dfdd39_17 e = .opposed ↔ Violated check_9ff6b7dfdd39_17 e :=
  conflict_iff _ _
example : tests check_9ff6b7dfdd39_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市危险废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca
原文节选
第十七条（节选）　收集、贮存、利用、处置危险废物的场所和设施停止使用或者关闭时，应当按照国家有关规定、技术规范采取防止污染环境的措施，并对尚未处置的危险废物予以妥善处置。
条件下的两项义务
-/
def check_3bbf19720111_17 : Branch := ⟨.dd, "收集、贮存、利用、处置危险废物的场所和设施停止使用或者关闭时", "", "按照国家有关规定、技术规范采取防止污染环境的措施", "对尚未处置的危险废物予以妥善处置"⟩
theorem rule_3bbf19720111_17 (e) :
    evaluate check_3bbf19720111_17 e = .opposed ↔ Violated check_3bbf19720111_17 e :=
  conflict_iff _ _
example : tests check_3bbf19720111_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第十八条（节选）　网格化服务管理机构将网格化服务管理事项分流到有关部门、单位办理的，有关部门、单位应当及时办理，并及时向网格化服务管理机构反馈办理进度和办理结果。
条件下的两项义务
-/
def check_2e5a840703cc_18 : Branch := ⟨.dd, "网格化服务管理机构将网格化服务管理事项分流到有关部门、单位办理的", "有关部门、单位", "及时办理", "及时向网格化服务管理机构反馈办理进度和办理结果"⟩
theorem rule_2e5a840703cc_18 (e) :
    evaluate check_2e5a840703cc_18 e = .opposed ↔ Violated check_2e5a840703cc_18 e :=
  conflict_iff _ _
example : tests check_2e5a840703cc_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第十六条（节选）　以桥梁为载体设置户外广告设施的，不得在桥梁体（含主桥、引桥和匝道）上设置高立柱户外广告设施，不得利用桥梁防撞墙与隔声窗（隔声墙）或者人行天桥的护栏、落地扶梯设置户外广告设施。
条件下的两项禁止
-/
def check_6686af0e959d_16 : Branch := ⟨.bb, "以桥梁为载体设置户外广告设施的", "", "在桥梁体（含主桥、引桥和匝道）上设置高立柱户外广告设施", "利用桥梁防撞墙与隔声窗（隔声墙）或者人行天桥的护栏、落地扶梯设置户外广告设施"⟩
theorem rule_6686af0e959d_16 (e) :
    evaluate check_6686af0e959d_16 e = .opposed ↔ Violated check_6686af0e959d_16 e :=
  conflict_iff _ _
example : tests check_6686af0e959d_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第二十九条（节选）　新设置的，不得影响本体安全、风貌以及周边景观。
分句条件禁止
-/
def check_6686af0e959d_29 : Branch := ⟨.b, "新设置的", "", "影响本体安全、风貌以及周边景观", ""⟩
theorem rule_6686af0e959d_29 (e) :
    evaluate check_6686af0e959d_29 e = .opposed ↔ Violated check_6686af0e959d_29 e :=
  conflict_iff _ _
example : tests check_6686af0e959d_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第十一条（节选）　属于文物认定申请主体的，应当及时向市、县（市、区）文物主管部门提出文物认定申请。
分句条件义务
-/
def check_306def16cd77_11 : Branch := ⟨.d, "属于文物认定申请主体的", "", "及时向市、县（市、区）文物主管部门提出文物认定申请", ""⟩
theorem rule_306def16cd77_11 (e) :
    evaluate check_306def16cd77_11 e = .opposed ↔ Violated check_306def16cd77_11 e :=
  conflict_iff _ _
example : tests check_306def16cd77_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第二十三条（节选）　排放餐饮污水的，应当设置符合标准的隔油和残渣过滤设施，并保证设施正常运行。
条件下的两项义务
-/
def check_c05b328b2e02_23 : Branch := ⟨.dd, "排放餐饮污水的", "", "设置符合标准的隔油和残渣过滤设施", "保证设施正常运行"⟩
theorem rule_c05b328b2e02_23 (e) :
    evaluate check_c05b328b2e02_23 e = .opposed ↔ Violated check_c05b328b2e02_23 e :=
  conflict_iff _ _
example : tests check_c05b328b2e02_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第三十三条（节选）　生态环境主管部门接到报告后，应当及时向本级人民政府报告，并抄送水行政、应急管理等有关部门。
条件下的两项义务
-/
def check_c05b328b2e02_33 : Branch := ⟨.dd, "生态环境主管部门接到报告后", "", "及时向本级人民政府报告", "抄送水行政、应急管理等有关部门"⟩
theorem rule_c05b328b2e02_33 (e) :
    evaluate check_c05b328b2e02_33 e = .opposed ↔ Violated check_c05b328b2e02_33 e :=
  conflict_iff _ _
example : tests check_c05b328b2e02_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第二十一条（节选）　确需设置栅栏（防盗网）的，应当符合国家标准的要求，并能从内部易于开启。
条件下的两项义务
-/
def check_3c46f8904565_21 : Branch := ⟨.dd, "确需设置栅栏（防盗网）的", "", "符合国家标准的要求", "能从内部易于开启"⟩
theorem rule_3c46f8904565_21 (e) :
    evaluate check_3c46f8904565_21 e = .opposed ↔ Violated check_3c46f8904565_21 e :=
  conflict_iff _ _
example : tests check_3c46f8904565_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第十一条（节选）　计算面积不足一百平方米的，应当按照不低于一百平方米的标准配置。
分句条件义务
-/
def check_1d5ed61d42c6_11 : Branch := ⟨.d, "计算面积不足一百平方米的", "", "按照不低于一百平方米的标准配置", ""⟩
theorem rule_1d5ed61d42c6_11 (e) :
    evaluate check_1d5ed61d42c6_11 e = .opposed ↔ Violated check_1d5ed61d42c6_11 e :=
  conflict_iff _ _
example : tests check_1d5ed61d42c6_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第十六条（节选）　业主小组推选的业主代表应当亲自参加业主大会会议，不得转委托他人。
义务与禁止
-/
def check_1d5ed61d42c6_16 : Branch := ⟨.db, "", "业主小组推选的业主代表", "亲自参加业主大会会议", "转委托他人"⟩
theorem rule_1d5ed61d42c6_16 (e) :
    evaluate check_1d5ed61d42c6_16 e = .opposed ↔ Violated check_1d5ed61d42c6_16 e :=
  conflict_iff _ _
example : tests check_1d5ed61d42c6_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第二十三条（节选）　不能拓宽的，应当设置警示标志等必要的安全设施。
分句条件义务
-/
def check_c558358b5288_23 : Branch := ⟨.d, "不能拓宽的", "", "设置警示标志等必要的安全设施", ""⟩
theorem rule_c558358b5288_23 (e) :
    evaluate check_c558358b5288_23 e = .opposed ↔ Violated check_c558358b5288_23 e :=
  conflict_iff _ _
example : tests check_c558358b5288_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
