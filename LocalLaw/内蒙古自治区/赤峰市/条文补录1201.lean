import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第三十五条（节选）　农民专业合作社、生产企业和社会化服务组织等生产主体应当如实记录小米产地、投入品使用、生长期、收获时间、单产、加工、包装、贮存、运输等信息；
如实提供
-/
def check_d2e50ce4c58f_35 : Rule := ⟨.truthful, "农民专业合作社、生产企业和社会化服务组织等生产主体", "如实", "记录小米产地、投入品使用、生长期、收获时间、单产、加工、包装、贮存、运输等信息"⟩
theorem rule_d2e50ce4c58f_35 (e : Evidence) :
    review check_d2e50ce4c58f_35 e = .complete ↔ fulfilled check_d2e50ce4c58f_35 e :=
  complete_iff check_d2e50ce4c58f_35 e
example : tests check_d2e50ce4c58f_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第二十条（节选）　旗县区人民政府有关部门、苏木乡镇人民政府和街道办事处，应当定期排查、整治农村牧区非正规垃圾堆放点。
周期办理
-/
def check_8447f03c27c9_20 : Rule := ⟨.period, "旗县区人民政府有关部门、苏木乡镇人民政府和街道办事处，", "定期", "排查、整治农村牧区非正规垃圾堆放点"⟩
theorem rule_8447f03c27c9_20 (e : Evidence) :
    review check_8447f03c27c9_20 e = .complete ↔ fulfilled check_8447f03c27c9_20 e :=
  complete_iff check_8447f03c27c9_20 e
example : tests check_8447f03c27c9_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第三十一条（节选）　农牧业投入品生产者、销售者和使用者应当及时回收农药、肥料等农牧业投入品的包装废弃物和农用薄膜、灌溉管带、育秧盘、菌棒等，
及时办理
-/
def check_8447f03c27c9_31 : Rule := ⟨.time, "农牧业投入品生产者、销售者和使用者", "及时", "回收农药、肥料等农牧业投入品的包装废弃物和农用薄膜、灌溉管带、育秧盘、菌棒等"⟩
theorem rule_8447f03c27c9_31 (e : Evidence) :
    review check_8447f03c27c9_31 e = .complete ↔ fulfilled check_8447f03c27c9_31 e :=
  complete_iff check_8447f03c27c9_31 e
example : tests check_8447f03c27c9_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第三十二条（节选）　从事畜禽养殖的单位和个人应当按照有关规定处理畜禽粪污和病死畜禽，
依指定依据办理
-/
def check_8447f03c27c9_32 : Rule := ⟨.basis, "从事畜禽养殖的单位和个人", "按照有关规定", "处理畜禽粪污和病死畜禽"⟩
theorem rule_8447f03c27c9_32 (e : Evidence) :
    review check_8447f03c27c9_32 e = .complete ↔ fulfilled check_8447f03c27c9_32 e :=
  complete_iff check_8447f03c27c9_32 e
example : tests check_8447f03c27c9_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第六条（节选）　市、旗县区人民政府水行政主管部门和其他有关部门对损害、污染和违法开发利用地下水的举报、投诉和监督意见，应当及时调查处理，
及时办理
-/
def check_793c0398bb33_6 : Rule := ⟨.time, "市、旗县区人民政府水行政主管部门和其他有关部门对损害、污染和违法开发利用地下水的举报、投诉和监督意见，", "及时", "调查处理"⟩
theorem rule_793c0398bb33_6 (e : Evidence) :
    review check_793c0398bb33_6 e = .complete ↔ fulfilled check_793c0398bb33_6 e :=
  complete_iff check_793c0398bb33_6 e
example : tests check_793c0398bb33_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第二十条（节选）　市、旗县区人民政府文化和旅游主管部门应当会同有关部门统筹规划草原、沙地越野体验游的区域和线路，
会同办理
-/
def check_d778c271d5ab_20 : Rule := ⟨.joint, "市、旗县区人民政府文化和旅游主管部门", "会同有关部门", "统筹规划草原、沙地越野体验游的区域和线路"⟩
theorem rule_d778c271d5ab_20 (e : Evidence) :
    review check_d778c271d5ab_20 e = .complete ↔ fulfilled check_d778c271d5ab_20 e :=
  complete_iff check_d778c271d5ab_20 e
example : tests check_d778c271d5ab_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第十七条（节选）　在红山文化遗址群保护范围内进行文物考古调查、勘探、挖掘以及开展相关科学研究项目，应当按照相关规定履行报批手续，
依指定依据办理
-/
def check_5bf3dd6a2f04_17 : Rule := ⟨.basis, "在红山文化遗址群保护范围内进行文物考古调查、勘探、挖掘以及开展相关科学研究项目，", "按照相关规定", "履行报批手续"⟩
theorem rule_5bf3dd6a2f04_17 (e : Evidence) :
    review check_5bf3dd6a2f04_17 e = .complete ↔ fulfilled check_5bf3dd6a2f04_17 e :=
  complete_iff check_5bf3dd6a2f04_17 e
example : tests check_5bf3dd6a2f04_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第二十一条（节选）　发生危及红山文化遗址群安全的突发事件或者发现红山文化遗址群存在安全隐患时，红山文化遗址群保护管理机构应当立即启动应急预案，
立即办理
-/
def check_5bf3dd6a2f04_21 : Rule := ⟨.time, "发生危及红山文化遗址群安全的突发事件或者发现红山文化遗址群存在安全隐患时，红山文化遗址群保护管理机构", "立即", "启动应急预案"⟩
theorem rule_5bf3dd6a2f04_21 (e : Evidence) :
    review check_5bf3dd6a2f04_21 e = .complete ↔ fulfilled check_5bf3dd6a2f04_21 e :=
  complete_iff check_5bf3dd6a2f04_21 e
example : tests check_5bf3dd6a2f04_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第九条（节选）　对在辽代都城州城帝陵遗址保护工作中有突出贡献的单位和个人，市、旗县区人民政府应当按照国家和自治区的有关规定给予表彰和奖励。
依指定依据办理
-/
def check_f4b4f5e90d3d_9 : Rule := ⟨.basis, "对在辽代都城州城帝陵遗址保护工作中有突出贡献的单位和个人，市、旗县区人民政府", "按照国家和自治区的有关规定", "给予表彰和奖励"⟩
theorem rule_f4b4f5e90d3d_9 (e : Evidence) :
    review check_f4b4f5e90d3d_9 e = .complete ↔ fulfilled check_f4b4f5e90d3d_9 e :=
  complete_iff check_f4b4f5e90d3d_9 e
example : tests check_f4b4f5e90d3d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第二十二条（节选）　辽代都城州城帝陵遗址所在地旗县区人民政府文物主管部门应当会同有关部门制定应急预案，
会同办理
-/
def check_f4b4f5e90d3d_22 : Rule := ⟨.joint, "辽代都城州城帝陵遗址所在地旗县区人民政府文物主管部门", "会同有关部门", "制定应急预案"⟩
theorem rule_f4b4f5e90d3d_22 (e : Evidence) :
    review check_f4b4f5e90d3d_22 e = .complete ↔ fulfilled check_f4b4f5e90d3d_22 e :=
  complete_iff check_f4b4f5e90d3d_22 e
example : tests check_f4b4f5e90d3d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第二十三条（节选）　任何单位和个人在辽代都城州城帝陵遗址保护范围和建设控制地带内进行考古调查、勘探、发掘以及开展有关科学研究项目，应当按照有关规定履行报批手续，
依指定依据办理
-/
def check_f4b4f5e90d3d_23 : Rule := ⟨.basis, "任何单位和个人在辽代都城州城帝陵遗址保护范围和建设控制地带内进行考古调查、勘探、发掘以及开展有关科学研究项目，", "按照有关规定", "履行报批手续"⟩
theorem rule_f4b4f5e90d3d_23 (e : Evidence) :
    review check_f4b4f5e90d3d_23 e = .complete ↔ fulfilled check_f4b4f5e90d3d_23 e :=
  complete_iff check_f4b4f5e90d3d_23 e
example : tests check_f4b4f5e90d3d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第十三条（节选）　农田使用人应当及时清理田间残留农用薄膜等农业投入品和农作物秸秆、杂草，
及时办理
-/
def check_467676a4929c_13 : Rule := ⟨.time, "农田使用人", "及时", "清理田间残留农用薄膜等农业投入品和农作物秸秆、杂草"⟩
theorem rule_467676a4929c_13 (e : Evidence) :
    review check_467676a4929c_13 e = .complete ↔ fulfilled check_467676a4929c_13 e :=
  complete_iff check_467676a4929c_13 e
example : tests check_467676a4929c_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第十条（节选）　市、长城所在地旗县区人民政府及其文物主管部门，应当按照国家和自治区的有关规定对在长城保护工作中做出突出贡献的组织或者个人给予表彰奖励。
依指定依据办理
-/
def check_f87695877851_10 : Rule := ⟨.basis, "市、长城所在地旗县区人民政府及其文物主管部门，", "按照国家和自治区的有关规定", "对在长城保护工作中做出突出贡献的组织或者个人给予表彰奖励"⟩
theorem rule_f87695877851_10 (e : Evidence) :
    review check_f87695877851_10 e = .complete ↔ fulfilled check_f87695877851_10 e :=
  complete_iff check_f87695877851_10 e
example : tests check_f87695877851_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第十九条（节选）　对危害长城安全、破坏长城历史风貌的建筑物、构筑物，市、长城所在地旗县区人民政府应当及时调查处理；
及时办理
-/
def check_f87695877851_19 : Rule := ⟨.time, "对危害长城安全、破坏长城历史风貌的建筑物、构筑物，市、长城所在地旗县区人民政府", "及时", "调查处理"⟩
theorem rule_f87695877851_19 (e : Evidence) :
    review check_f87695877851_19 e = .complete ↔ fulfilled check_f87695877851_19 e :=
  complete_iff check_f87695877851_19 e
example : tests check_f87695877851_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第二十二条（节选）　修缮长城应当按照有关规定办理审批手续，
依指定依据办理
-/
def check_f87695877851_22 : Rule := ⟨.basis, "修缮长城", "按照有关规定", "办理审批手续"⟩
theorem rule_f87695877851_22 (e : Evidence) :
    review check_f87695877851_22 e = .complete ↔ fulfilled check_f87695877851_22 e :=
  complete_iff check_f87695877851_22 e
example : tests check_f87695877851_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
