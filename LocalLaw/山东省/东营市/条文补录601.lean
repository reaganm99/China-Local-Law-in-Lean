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

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第十九条（节选）　因国家利益、公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行；
分句条件义务
-/
def check_23826127f011_19 : Branch := ⟨.d, "因国家利益、公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", ""⟩
theorem rule_23826127f011_19 (e) :
    evaluate check_23826127f011_19 e = .opposed ↔ Violated check_23826127f011_19 e :=
  conflict_iff _ _
example : tests check_23826127f011_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第三十三条（节选）　未中止的，县级以上人民政府应当责令其中止。
分句条件义务
-/
def check_0bd4a23a317b_33 : Branch := ⟨.d, "未中止的", "县级以上人民政府", "责令其中止", ""⟩
theorem rule_0bd4a23a317b_33 (e) :
    evaluate check_0bd4a23a317b_33 e = .opposed ↔ Violated check_0bd4a23a317b_33 e :=
  conflict_iff _ _
example : tests check_0bd4a23a317b_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第三十四条（节选）　任何组织或者个人不得在健身活动中宣扬封建迷信、邪教、色情、暴力和其他违背公序良俗的不健康内容，不得利用全民健身活动进行赌博等违法行为。
两项禁止
-/
def check_0bd4a23a317b_34 : Branch := ⟨.bb, "", "任何组织或者个人", "在健身活动中宣扬封建迷信、邪教、色情、暴力和其他违背公序良俗的不健康内容", "利用全民健身活动进行赌博等违法行为"⟩
theorem rule_0bd4a23a317b_34 (e) :
    evaluate check_0bd4a23a317b_34 e = .opposed ↔ Violated check_0bd4a23a317b_34 e :=
  conflict_iff _ _
example : tests check_0bd4a23a317b_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第十二条（节选）　确需改变的，应当先按照法定程序修改总体规划。
分句条件义务
-/
def check_4a91a1a6dd0d_12 : Branch := ⟨.d, "确需改变的", "", "先按照法定程序修改总体规划", ""⟩
theorem rule_4a91a1a6dd0d_12 (e) :
    evaluate check_4a91a1a6dd0d_12 e = .opposed ↔ Violated check_4a91a1a6dd0d_12 e :=
  conflict_iff _ _
example : tests check_4a91a1a6dd0d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第二十一条（节选）　因工程建设需要迁移、改建或者拆除城市公共供水管道等设施的，建设单位应当经市、县（区）自然资源部门和城市供水行政主管部门批准，并采取相应的补救措施。
条件下的两项义务
-/
def check_b2664fadfd5f_21 : Branch := ⟨.dd, "因工程建设需要迁移、改建或者拆除城市公共供水管道等设施的", "建设单位", "经市、县（区）自然资源部门和城市供水行政主管部门批准", "采取相应的补救措施"⟩
theorem rule_b2664fadfd5f_21 (e) :
    evaluate check_b2664fadfd5f_21 e = .opposed ↔ Violated check_b2664fadfd5f_21 e :=
  conflict_iff _ _
example : tests check_b2664fadfd5f_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第三十一条（节选）　停水原因消除后，城市供水专业经营单位应当在二十四小时内恢复供水。
分句条件义务
-/
def check_b2664fadfd5f_31 : Branch := ⟨.d, "停水原因消除后", "城市供水专业经营单位", "在二十四小时内恢复供水", ""⟩
theorem rule_b2664fadfd5f_31 (e) :
    evaluate check_b2664fadfd5f_31 e = .opposed ↔ Violated check_b2664fadfd5f_31 e :=
  conflict_iff _ _
example : tests check_b2664fadfd5f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第三十二条（节选）　未经检定或者检定不合格的，不得安装；
分句条件禁止
-/
def check_b2664fadfd5f_32 : Branch := ⟨.b, "未经检定或者检定不合格的", "", "安装", ""⟩
theorem rule_b2664fadfd5f_32 (e) :
    evaluate check_b2664fadfd5f_32 e = .opposed ↔ Violated check_b2664fadfd5f_32 e :=
  conflict_iff _ _
example : tests check_b2664fadfd5f_32 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第四十条（节选）　生态环境、水行政主管部门发现城市供水水源水质不符合国家相关标准的，应当立即采取措施，并告知所在地城市供水行政主管部门。
条件下的两项义务
-/
def check_b2664fadfd5f_40 : Branch := ⟨.dd, "生态环境、水行政主管部门发现城市供水水源水质不符合国家相关标准的", "", "立即采取措施", "告知所在地城市供水行政主管部门"⟩
theorem rule_b2664fadfd5f_40 (e) :
    evaluate check_b2664fadfd5f_40 e = .opposed ↔ Violated check_b2664fadfd5f_40 e :=
  conflict_iff _ _
example : tests check_b2664fadfd5f_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第二十三条（节选）　出现破损的，应当及时维修或者更换。
分句条件义务
-/
def check_3d281de1720f_23 : Branch := ⟨.d, "出现破损的", "", "及时维修或者更换", ""⟩
theorem rule_3d281de1720f_23 (e) :
    evaluate check_3d281de1720f_23 e = .opposed ↔ Violated check_3d281de1720f_23 e :=
  conflict_iff _ _
example : tests check_3d281de1720f_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第二十八条（节选）　在用机动车排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_68710c08cc61_28 : Branch := ⟨.d, "在用机动车排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_68710c08cc61_28 (e) :
    evaluate check_68710c08cc61_28 e = .opposed ↔ Violated check_68710c08cc61_28 e :=
  conflict_iff _ _
example : tests check_68710c08cc61_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第三十六条（节选）　属于违法行为的，应当及时告知有关执法部门。
分句条件义务
-/
def check_e77ecc27275b_36 : Branch := ⟨.d, "属于违法行为的", "", "及时告知有关执法部门", ""⟩
theorem rule_e77ecc27275b_36 (e) :
    evaluate check_e77ecc27275b_36 e = .opposed ↔ Violated check_e77ecc27275b_36 e :=
  conflict_iff _ _
example : tests check_e77ecc27275b_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第七条（节选）　有关部门在编制海洋功能区划、养殖水域滩涂规划、海上能源发展规划、海上休闲旅游发展规划以及审核海洋牧场、海上风电、海上光伏等项目的海域使用申请时，应当统筹考虑海上交通安全、污染防治和黄河三角洲生态保护的需要，并征求同级交通运输主管部门、海事管理机构的意见。
条件下的两项义务
-/
def check_2e3bed6c48d0_7 : Branch := ⟨.dd, "有关部门在编制海洋功能区划、养殖水域滩涂规划、海上能源发展规划、海上休闲旅游发展规划以及审核海洋牧场、海上风电、海上光伏等项目的海域使用申请时", "", "统筹考虑海上交通安全、污染防治和黄河三角洲生态保护的需要", "征求同级交通运输主管部门、海事管理机构的意见"⟩
theorem rule_2e3bed6c48d0_7 (e) :
    evaluate check_2e3bed6c48d0_7 e = .opposed ↔ Violated check_2e3bed6c48d0_7 e :=
  conflict_iff _ _
example : tests check_2e3bed6c48d0_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第二十三条（节选）　未满一百总吨以及二百二十千瓦的，应当至少由一名持有适任证书的船员值班。
分句条件义务
-/
def check_2e3bed6c48d0_23 : Branch := ⟨.d, "未满一百总吨以及二百二十千瓦的", "", "至少由一名持有适任证书的船员值班", ""⟩
theorem rule_2e3bed6c48d0_23 (e) :
    evaluate check_2e3bed6c48d0_23 e = .opposed ↔ Violated check_2e3bed6c48d0_23 e :=
  conflict_iff _ _
example : tests check_2e3bed6c48d0_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第三十七条（节选）　海洋开发建设单位、施工单位应当及时清除作业活动过程中产生的碍航物，不得遗留有碍航行和作业安全的隐患。
义务与禁止
-/
def check_2e3bed6c48d0_37 : Branch := ⟨.db, "", "海洋开发建设单位、施工单位", "及时清除作业活动过程中产生的碍航物", "遗留有碍航行和作业安全的隐患"⟩
theorem rule_2e3bed6c48d0_37 (e) :
    evaluate check_2e3bed6c48d0_37 e = .opposed ↔ Violated check_2e3bed6c48d0_37 e :=
  conflict_iff _ _
example : tests check_2e3bed6c48d0_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第十六条（节选）　任何单位和个人不得破坏自然岸线保护范围内的地形地貌和景观，不得改变自然岸线属性。
两项禁止
-/
def check_1613ce2759a8_16 : Branch := ⟨.bb, "", "任何单位和个人", "破坏自然岸线保护范围内的地形地貌和景观", "改变自然岸线属性"⟩
theorem rule_1613ce2759a8_16 (e) :
    evaluate check_1613ce2759a8_16 e = .opposed ↔ Violated check_1613ce2759a8_16 e :=
  conflict_iff _ _
example : tests check_1613ce2759a8_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第三十四条（节选）　对不属于本部门职责的，应当及时通知并移交有关部门处理。
分句条件义务
-/
def check_1613ce2759a8_34 : Branch := ⟨.d, "对不属于本部门职责的", "", "及时通知并移交有关部门处理", ""⟩
theorem rule_1613ce2759a8_34 (e) :
    evaluate check_1613ce2759a8_34 e = .opposed ↔ Violated check_1613ce2759a8_34 e :=
  conflict_iff _ _
example : tests check_1613ce2759a8_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门应当严格执行湿地保护规划，不得违反规划批准建设项目或者进行其他开发建设活动。
义务与禁止
-/
def check_68bcc2768834_14 : Branch := ⟨.db, "", "市、县（区）人民政府及其有关部门", "严格执行湿地保护规划", "违反规划批准建设项目或者进行其他开发建设活动"⟩
theorem rule_68bcc2768834_14 (e) :
    evaluate check_68bcc2768834_14 e = .opposed ↔ Violated check_68bcc2768834_14 e :=
  conflict_iff _ _
example : tests check_68bcc2768834_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第六条（节选）　分期建设的，应当与首期工程同步交付使用。
分句条件义务
-/
def check_6c99f1471f73_6 : Branch := ⟨.d, "分期建设的", "", "与首期工程同步交付使用", ""⟩
theorem rule_6c99f1471f73_6 (e) :
    evaluate check_6c99f1471f73_6 e = .opposed ↔ Violated check_6c99f1471f73_6 e :=
  conflict_iff _ _
example : tests check_6c99f1471f73_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第十九条（节选）　发现生活垃圾投放不符合分类规定或者将已经分类的生活垃圾混合的，应当及时要求改正；
分句条件义务
-/
def check_6c99f1471f73_19 : Branch := ⟨.d, "发现生活垃圾投放不符合分类规定或者将已经分类的生活垃圾混合的", "", "及时要求改正", ""⟩
theorem rule_6c99f1471f73_19 (e) :
    evaluate check_6c99f1471f73_19 e = .opposed ↔ Violated check_6c99f1471f73_19 e :=
  conflict_iff _ _
example : tests check_6c99f1471f73_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第二十三条（节选）　单位和个人不得倒卖、变卖、转让厨余垃圾，不得将厨余垃圾及其加工物用于食品生产加工。
两项禁止
-/
def check_6c99f1471f73_23 : Branch := ⟨.bb, "", "单位和个人", "倒卖、变卖、转让厨余垃圾", "将厨余垃圾及其加工物用于食品生产加工"⟩
theorem rule_6c99f1471f73_23 (e) :
    evaluate check_6c99f1471f73_23 e = .opposed ↔ Violated check_6c99f1471f73_23 e :=
  conflict_iff _ _
example : tests check_6c99f1471f73_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第十三条（节选）　市、县（区）人民政府以及有关部门应当严格执行生态保护与修复规划，不得违反规划批准建设项目或者组织开展其他开发建设活动。
义务与禁止
-/
def check_5658314f30bb_13 : Branch := ⟨.db, "", "市、县（区）人民政府以及有关部门", "严格执行生态保护与修复规划", "违反规划批准建设项目或者组织开展其他开发建设活动"⟩
theorem rule_5658314f30bb_13 (e) :
    evaluate check_5658314f30bb_13 e = .opposed ↔ Violated check_5658314f30bb_13 e :=
  conflict_iff _ _
example : tests check_5658314f30bb_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第二十六条（节选）　公益林划定涉及非国有林地的，应当与权利人签订书面协议，并给予合理补偿。
条件下的两项义务
-/
def check_5658314f30bb_26 : Branch := ⟨.dd, "公益林划定涉及非国有林地的", "", "与权利人签订书面协议", "给予合理补偿"⟩
theorem rule_5658314f30bb_26 (e) :
    evaluate check_5658314f30bb_26 e = .opposed ↔ Violated check_5658314f30bb_26 e :=
  conflict_iff _ _
example : tests check_5658314f30bb_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
