import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第二十五条（节选）　政府采购和招标投标等公共资源交易活动，不得有下列限制或者排斥潜在供应商或者投标人的行为：（一）违法限定潜在供应商或者投标人的所有制形式或者组织形式；（二）违法要求潜在供应商或者投标人设立分支机构；（三）以特定行政区域或者特定行业的业绩、奖项作为加分条件；（四）限定或者指定特定的专利、商标、品牌、原产地或者供应商等；（五）其他限制或者排斥潜在供应商或者投标人的行为。
逐项禁止与行为发生核对
-/
def check_00d0640f5c72_25 : Rule :=
  ⟨"政府采购和招标投标等公共资源交易活动，不得有下列限制或者排斥潜在供应商或者投标人的行为：", .ban, "违法限定潜在供应商或者投标人的所有制形式或者组织形式", "违法要求潜在供应商或者投标人设立分支机构", ["以特定行政区域或者特定行业的业绩、奖项作为加分条件",
   "限定或者指定特定的专利、商标、品牌、原产地或者供应商等",
   "其他限制或者排斥潜在供应商或者投标人的行为"]⟩
theorem rule_00d0640f5c72_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_00d0640f5c72_25 s xs = hit check_00d0640f5c72_25.mode ↔
      s = .yes ∧ xs.length = count check_00d0640f5c72_25 ∧ witness check_00d0640f5c72_25.mode ∈ xs :=
  hit_iff check_00d0640f5c72_25 s xs
example : tests check_00d0640f5c72_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第三十二条（节选）　有关政府部门及其工作人员应当按照有利于经营主体的原则办理政务服务事项，并遵守下列规定：（一）按照办事指南的规定办理政务服务事项，不得提出办事指南规定以外的要求；（二）能够通过政府部门之间信息共享获取的材料，不得要求经营主体提供；（三）需要进行现场踏勘、现场核查、技术审查、听证论证的，应当在规定时限内及时安排，不得推诿、拖延；（四）同一政务服务事项在同等情况下，应当同标准受理、同标准办理；（五）遵守工作纪律，不得与经营主体有任何影响依法履职的交往。
逐项履行和适用性核对
-/
def check_00d0640f5c72_32 : Rule :=
  ⟨"有关政府部门及其工作人员应当按照有利于经营主体的原则办理政务服务事项，并遵守下列规定：", .joint, "按照办事指南的规定办理政务服务事项，不得提出办事指南规定以外的要求", "能够通过政府部门之间信息共享获取的材料，不得要求经营主体提供", ["需要进行现场踏勘、现场核查、技术审查、听证论证的，应当在规定时限内及时安排，不得推诿、拖延",
   "同一政务服务事项在同等情况下，应当同标准受理、同标准办理",
   "遵守工作纪律，不得与经营主体有任何影响依法履职的交往"]⟩
theorem rule_00d0640f5c72_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_00d0640f5c72_32 s xs = hit check_00d0640f5c72_32.mode ↔
      s = .yes ∧ xs.length = count check_00d0640f5c72_32 ∧ witness check_00d0640f5c72_32.mode ∈ xs :=
  hit_iff check_00d0640f5c72_32 s xs
example : tests check_00d0640f5c72_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第三十七条（节选）　住房租赁企业不得有下列行为：（一）以隐瞒、欺骗、强迫等不正当手段开展业务；（二）诱导承租人使用住房租金贷款，或者在住房租赁合同中包含租金贷款相关内容；（三）违反《中华人民共和国价格法》《中华人民共和国反垄断法》等法律法规，哄抬租金、捆绑消费、捏造散布涨价信息等扰乱市场秩序。
逐项禁止与行为发生核对
-/
def check_22d355d9b812_37 : Rule :=
  ⟨"住房租赁企业不得有下列行为：", .ban, "以隐瞒、欺骗、强迫等不正当手段开展业务", "诱导承租人使用住房租金贷款，或者在住房租赁合同中包含租金贷款相关内容", ["违反《中华人民共和国价格法》《中华人民共和国反垄断法》等法律法规，哄抬租金、捆绑消费、捏造散布涨价信息等扰乱市场秩序"]⟩
theorem rule_22d355d9b812_37 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_22d355d9b812_37 s xs = hit check_22d355d9b812_37.mode ↔
      s = .yes ∧ xs.length = count check_22d355d9b812_37 ∧ witness check_22d355d9b812_37.mode ∈ xs :=
  hit_iff check_22d355d9b812_37 s xs
example : tests check_22d355d9b812_37 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第四十八条（节选）　房地产经纪机构不得有下列行为：（一）为不符合规定的住房提供经纪服务；（二）赚取租金差价；（三）以隐瞒、欺骗、强迫等不正当手段开展业务；（四）违反《中华人民共和国价格法》《中华人民共和国反垄断法》等法律法规，哄抬租金、捆绑消费、捏造散布涨价信息等扰乱市场秩序。
逐项禁止与行为发生核对
-/
def check_22d355d9b812_48 : Rule :=
  ⟨"房地产经纪机构不得有下列行为：", .ban, "为不符合规定的住房提供经纪服务", "赚取租金差价", ["以隐瞒、欺骗、强迫等不正当手段开展业务",
   "违反《中华人民共和国价格法》《中华人民共和国反垄断法》等法律法规，哄抬租金、捆绑消费、捏造散布涨价信息等扰乱市场秩序"]⟩
theorem rule_22d355d9b812_48 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_22d355d9b812_48 s xs = hit check_22d355d9b812_48.mode ↔
      s = .yes ∧ xs.length = count check_22d355d9b812_48 ∧ witness check_22d355d9b812_48.mode ∈ xs :=
  hit_iff check_22d355d9b812_48 s xs
example : tests check_22d355d9b812_48 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第二十七条（节选）　私营企业和个体工商户的合法权益受到行政机关侵害时，可以通过以下途径解决：（一）向私营个体经济协会反映；（二）向监察机关或者上级行政机关投诉；（三）依法申请行政复议；（四）依法提起行政诉讼。
逐项可选行为核对
-/
def check_30c186e41709_27 : Rule :=
  ⟨"私营企业和个体工商户的合法权益受到行政机关侵害时，可以通过以下途径解决：", .option, "向私营个体经济协会反映", "向监察机关或者上级行政机关投诉", ["依法申请行政复议",
   "依法提起行政诉讼"]⟩
theorem rule_30c186e41709_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_30c186e41709_27 s xs = hit check_30c186e41709_27.mode ↔
      s = .yes ∧ xs.length = count check_30c186e41709_27 ∧ witness check_30c186e41709_27.mode ∈ xs :=
  hit_iff check_30c186e41709_27 s xs
example : tests check_30c186e41709_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第五十四条（节选）　法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_8d2ac0144783_54 : Rule :=
  ⟨"法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_8d2ac0144783_54 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8d2ac0144783_54 s xs = hit check_8d2ac0144783_54.mode ↔
      s = .yes ∧ xs.length = count check_8d2ac0144783_54 ∧ witness check_8d2ac0144783_54.mode ∈ xs :=
  hit_iff check_8d2ac0144783_54 s xs
example : tests check_8d2ac0144783_54 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第二十四条（节选）　市和区、县渔政监督管理机构履行监督管理职责时，有权采取下列措施：（一）进入渔业生产活动场所进行检查；（二）要求被检查单位和个人就有关问题作出说明；（三）查阅、复制被检查单位和个人的有关文件、凭证和资料；（四）依法查封、扣押渔业生产活动中涉嫌违法的物品；（五）对不符合质量安全标准的水产品进行无害化处理或者监督销毁；（六）责令被检查单位和个人改正违反渔业法律法规的行为。
逐项可选行为核对
-/
def check_a9d6f84a4a88_24 : Rule :=
  ⟨"市和区、县渔政监督管理机构履行监督管理职责时，有权采取下列措施：", .option, "进入渔业生产活动场所进行检查", "要求被检查单位和个人就有关问题作出说明", ["查阅、复制被检查单位和个人的有关文件、凭证和资料",
   "依法查封、扣押渔业生产活动中涉嫌违法的物品",
   "对不符合质量安全标准的水产品进行无害化处理或者监督销毁",
   "责令被检查单位和个人改正违反渔业法律法规的行为"]⟩
theorem rule_a9d6f84a4a88_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a9d6f84a4a88_24 s xs = hit check_a9d6f84a4a88_24.mode ↔
      s = .yes ∧ xs.length = count check_a9d6f84a4a88_24 ∧ witness check_a9d6f84a4a88_24.mode ∈ xs :=
  hit_iff check_a9d6f84a4a88_24 s xs
example : tests check_a9d6f84a4a88_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第十一条（节选）　开办小食杂店，应当向所在地的区市场监督管理部门办理备案，并提交下列材料：（一）拟经营食品类别的说明；（二）经营场所平面图；（三）食品安全承诺书。
逐项履行和适用性核对
-/
def check_02061cc0a627_11 : Rule :=
  ⟨"开办小食杂店，应当向所在地的区市场监督管理部门办理备案，并提交下列材料：", .joint, "拟经营食品类别的说明", "经营场所平面图", ["食品安全承诺书"]⟩
theorem rule_02061cc0a627_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_02061cc0a627_11 s xs = hit check_02061cc0a627_11.mode ↔
      s = .yes ∧ xs.length = count check_02061cc0a627_11 ∧ witness check_02061cc0a627_11.mode ∈ xs :=
  hit_iff check_02061cc0a627_11 s xs
example : tests check_02061cc0a627_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第五十二条（节选）　在公共场所禁止下列影响市容环境卫生的行为：（一）随地吐痰、便溺；（二）乱丢瓜果皮核、烟头、纸屑、口香糖、塑料袋、包装物等废弃物；（三）乱倒污水、垃圾，焚烧树叶、垃圾；（四）其他影响市容环境卫生的行为。
逐项禁止与行为发生核对
-/
def check_eece1816ecf7_52 : Rule :=
  ⟨"在公共场所禁止下列影响市容环境卫生的行为：", .ban, "随地吐痰、便溺", "乱丢瓜果皮核、烟头、纸屑、口香糖、塑料袋、包装物等废弃物", ["乱倒污水、垃圾，焚烧树叶、垃圾",
   "其他影响市容环境卫生的行为"]⟩
theorem rule_eece1816ecf7_52 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eece1816ecf7_52 s xs = hit check_eece1816ecf7_52.mode ↔
      s = .yes ∧ xs.length = count check_eece1816ecf7_52 ∧ witness check_eece1816ecf7_52.mode ∈ xs :=
  hit_iff check_eece1816ecf7_52 s xs
example : tests check_eece1816ecf7_52 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第十八条（节选）　符合下列条件之一的，应当列入市级湿地名录：（一）河流湿地、湖泊湿地和沼泽湿地；（二）库容量在1000万立方米以上的库塘湿地；（三）具有重要的人文、科学研究和宣传教育价值的湿地；（四）具有生态系统典型性和代表性的湿地。
择一事由和适用性核对
-/
def check_89753a224609_18 : Rule :=
  ⟨"符合下列条件之一的，应当列入市级湿地名录：", .trigger, "河流湿地、湖泊湿地和沼泽湿地", "库容量在1000万立方米以上的库塘湿地", ["具有重要的人文、科学研究和宣传教育价值的湿地",
   "具有生态系统典型性和代表性的湿地"]⟩
theorem rule_89753a224609_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_89753a224609_18 s xs = hit check_89753a224609_18.mode ↔
      s = .yes ∧ xs.length = count check_89753a224609_18 ∧ witness check_89753a224609_18.mode ∈ xs :=
  hit_iff check_89753a224609_18 s xs
example : tests check_89753a224609_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第二十八条（节选）　网络服务提供者应当依法履行知识产权保护义务，并遵守下列规定：（一）建立知识产权保护规则，明确网络用户的知识产权保护义务、知识产权治理措施、争议解决方式等内容；（二）采取与其技术能力、经营规模以及服务类型相适应的预防侵权措施；（三）在显著位置公示权利人提交侵权通知的主要渠道，不得采用限定渠道、限制次数等方式限制或者变相限制权利人提交通知；（四）及时公示侵权通知、不存在侵权行为的声明及处理结果。
逐项履行和适用性核对
-/
def check_37cf4ece56e5_28 : Rule :=
  ⟨"网络服务提供者应当依法履行知识产权保护义务，并遵守下列规定：", .joint, "建立知识产权保护规则，明确网络用户的知识产权保护义务、知识产权治理措施、争议解决方式等内容", "采取与其技术能力、经营规模以及服务类型相适应的预防侵权措施", ["在显著位置公示权利人提交侵权通知的主要渠道，不得采用限定渠道、限制次数等方式限制或者变相限制权利人提交通知",
   "及时公示侵权通知、不存在侵权行为的声明及处理结果"]⟩
theorem rule_37cf4ece56e5_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_37cf4ece56e5_28 s xs = hit check_37cf4ece56e5_28.mode ↔
      s = .yes ∧ xs.length = count check_37cf4ece56e5_28 ∧ witness check_37cf4ece56e5_28.mode ∈ xs :=
  hit_iff check_37cf4ece56e5_28 s xs
example : tests check_37cf4ece56e5_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
