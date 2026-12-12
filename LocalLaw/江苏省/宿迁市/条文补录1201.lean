import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第五十四条（节选）　物业服务企业对于业主提出的物业服务要求和需要解答的问题，应当及时处理和答复。
及时办理
-/
def check_9df7081475d8_54 : Rule := ⟨.time, "物业服务企业对于业主提出的物业服务要求和需要解答的问题，", "及时", "处理和答复"⟩
theorem rule_9df7081475d8_54 (e : Evidence) :
    review check_9df7081475d8_54 e = .complete ↔ fulfilled check_9df7081475d8_54 e :=
  complete_iff check_9df7081475d8_54 e
example : tests check_9df7081475d8_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第二十八条（节选）　村道巡查人员发现侵害村道的行为，应当及时向乡镇人民政府报告，
及时办理
-/
def check_0bdce701464a_28 : Rule := ⟨.time, "村道巡查人员发现侵害村道的行为，", "及时", "向乡镇人民政府报告"⟩
theorem rule_0bdce701464a_28 (e : Evidence) :
    review check_0bdce701464a_28 e = .complete ↔ fulfilled check_0bdce701464a_28 e :=
  complete_iff check_0bdce701464a_28 e
example : tests check_0bdce701464a_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第三十六条（节选）　因自然灾害或者其他突发事件导致农村公路中断的，县（区）人民政府和乡镇人民政府应当及时组织力量抢修、抢险，
及时办理
-/
def check_0bdce701464a_36 : Rule := ⟨.time, "因自然灾害或者其他突发事件导致农村公路中断的，县（区）人民政府和乡镇人民政府", "及时", "组织力量抢修、抢险"⟩
theorem rule_0bdce701464a_36 (e : Evidence) :
    review check_0bdce701464a_36 e = .complete ↔ fulfilled check_0bdce701464a_36 e :=
  complete_iff check_0bdce701464a_36 e
example : tests check_0bdce701464a_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第三十一条（节选）　在交付表决前，提案人要求撤回列入市人民代表大会会议议程的地方性法规案，应当书面说明理由，
书面方式
-/
def check_293e5007a7be_31 : Rule := ⟨.written, "在交付表决前，提案人要求撤回列入市人民代表大会会议议程的地方性法规案，", "书面", "说明理由"⟩
theorem rule_293e5007a7be_31 (e : Evidence) :
    review check_293e5007a7be_31 e = .complete ↔ fulfilled check_293e5007a7be_31 e :=
  complete_iff check_293e5007a7be_31 e
example : tests check_293e5007a7be_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第七十六条（节选）　地方性法规施行后上位法制定、修改或者废止的，法规规定的市有关主管部门应当及时提出修改或者废止法规的意见和建议。
及时办理
-/
def check_293e5007a7be_76 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，法规规定的市有关主管部门", "及时", "提出修改或者废止法规的意见和建议"⟩
theorem rule_293e5007a7be_76 (e : Evidence) :
    review check_293e5007a7be_76 e = .complete ↔ fulfilled check_293e5007a7be_76 e :=
  complete_iff check_293e5007a7be_76 e
example : tests check_293e5007a7be_76 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第二十一条（节选）　使用国有资金进行养护的绿地，应当依照有关招标投标法律、法规的规定确定绿地养护实施单位。
依指定依据办理
-/
def check_bd5ad874cf01_21 : Rule := ⟨.basis, "使用国有资金进行养护的绿地，", "依照有关招标投标法律、法规的规定", "确定绿地养护实施单位"⟩
theorem rule_bd5ad874cf01_21 (e : Evidence) :
    review check_bd5ad874cf01_21 e = .complete ↔ fulfilled check_bd5ad874cf01_21 e :=
  complete_iff check_bd5ad874cf01_21 e
example : tests check_bd5ad874cf01_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第二十六条（节选）　绿化行政主管部门负责古树名木的统一管理和指导养护，应当定期组织对城市规划区内的古树名木进行普查，
周期办理
-/
def check_bd5ad874cf01_26 : Rule := ⟨.period, "绿化行政主管部门负责古树名木的统一管理和指导养护，", "定期", "组织对城市规划区内的古树名木进行普查"⟩
theorem rule_bd5ad874cf01_26 (e : Evidence) :
    review check_bd5ad874cf01_26 e = .complete ↔ fulfilled check_bd5ad874cf01_26 e :=
  complete_iff check_bd5ad874cf01_26 e
example : tests check_bd5ad874cf01_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第四十二条（节选）　负有安全生产监督管理职责的部门应当定期对生产经营单位开展安全生产标准化运行情况进行检查，
周期办理
-/
def check_e7605cb52c4c_42 : Rule := ⟨.period, "负有安全生产监督管理职责的部门", "定期", "对生产经营单位开展安全生产标准化运行情况进行检查"⟩
theorem rule_e7605cb52c4c_42 (e : Evidence) :
    review check_e7605cb52c4c_42 e = .complete ↔ fulfilled check_e7605cb52c4c_42 e :=
  complete_iff check_e7605cb52c4c_42 e
example : tests check_e7605cb52c4c_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第四十四条（节选）　负有安全生产监督管理职责的部门对安全生产工作中存在严重违法行为记录的生产经营单位，应当按照法律、法规的规定向社会公告，
依指定依据办理
-/
def check_e7605cb52c4c_44 : Rule := ⟨.basis, "负有安全生产监督管理职责的部门对安全生产工作中存在严重违法行为记录的生产经营单位，", "按照法律、法规的规定", "向社会公告"⟩
theorem rule_e7605cb52c4c_44 (e : Evidence) :
    review check_e7605cb52c4c_44 e = .complete ↔ fulfilled check_e7605cb52c4c_44 e :=
  complete_iff check_e7605cb52c4c_44 e
example : tests check_e7605cb52c4c_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第二十七条（节选）　户外广告设施设置者应当定期对户外广告设施进行安全检测和检查。
周期办理
-/
def check_7efeecd3398a_27 : Rule := ⟨.period, "户外广告设施设置者", "定期", "对户外广告设施进行安全检测和检查"⟩
theorem rule_7efeecd3398a_27 (e : Evidence) :
    review check_7efeecd3398a_27 e = .complete ↔ fulfilled check_7efeecd3398a_27 e :=
  complete_iff check_7efeecd3398a_27 e
example : tests check_7efeecd3398a_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第三十四条（节选）　店招标牌出现残缺破损、污渍明显、缺笔少画的，设置者应当及时更换、修复。
及时办理
-/
def check_7efeecd3398a_34 : Rule := ⟨.time, "店招标牌出现残缺破损、污渍明显、缺笔少画的，设置者", "及时", "更换、修复"⟩
theorem rule_7efeecd3398a_34 (e : Evidence) :
    review check_7efeecd3398a_34 e = .complete ↔ fulfilled check_7efeecd3398a_34 e :=
  complete_iff check_7efeecd3398a_34 e
example : tests check_7efeecd3398a_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第三十六条（节选）　劝阻、制止无效的，应当及时报告有关负有行政管理职责的部门，
及时办理
-/
def check_8c9cd573149f_36 : Rule := ⟨.time, "劝阻、制止无效的，", "及时", "报告有关负有行政管理职责的部门"⟩
theorem rule_8c9cd573149f_36 (e : Evidence) :
    review check_8c9cd573149f_36 e = .complete ↔ fulfilled check_8c9cd573149f_36 e :=
  complete_iff check_8c9cd573149f_36 e
example : tests check_8c9cd573149f_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第八条（节选）　市、县（区）旅游主管部门应当会同有关部门组织开展本行政区域内的旅游资源普查、评估，
会同办理
-/
def check_7bd1d74e24e6_8 : Rule := ⟨.joint, "市、县（区）旅游主管部门", "会同有关部门", "组织开展本行政区域内的旅游资源普查、评估"⟩
theorem rule_7bd1d74e24e6_8 (e : Evidence) :
    review check_7bd1d74e24e6_8 e = .complete ↔ fulfilled check_7bd1d74e24e6_8 e :=
  complete_iff check_7bd1d74e24e6_8 e
example : tests check_7bd1d74e24e6_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第二十六条（节选）　旅游主管部门应当会同有关部门组织旅游经营者参加推介会、博览会等活动，
会同办理
-/
def check_7bd1d74e24e6_26 : Rule := ⟨.joint, "旅游主管部门", "会同有关部门", "组织旅游经营者参加推介会、博览会等活动"⟩
theorem rule_7bd1d74e24e6_26 (e : Evidence) :
    review check_7bd1d74e24e6_26 e = .complete ↔ fulfilled check_7bd1d74e24e6_26 e :=
  complete_iff check_7bd1d74e24e6_26 e
example : tests check_7bd1d74e24e6_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第三十七条（节选）　旅游主管部门应当会同有关部门建立、健全旅游投诉处理工作机制，
会同办理
-/
def check_7bd1d74e24e6_37 : Rule := ⟨.joint, "旅游主管部门", "会同有关部门", "建立、健全旅游投诉处理工作机制"⟩
theorem rule_7bd1d74e24e6_37 (e : Evidence) :
    review check_7bd1d74e24e6_37 e = .complete ↔ fulfilled check_7bd1d74e24e6_37 e :=
  complete_iff check_7bd1d74e24e6_37 e
example : tests check_7bd1d74e24e6_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第十二条（节选）　在骆马湖区域内举办水上运动、赛事或者其他文旅活动，举办方应当及时收集处理废弃物，
及时办理
-/
def check_2c8c98e524ed_12 : Rule := ⟨.time, "在骆马湖区域内举办水上运动、赛事或者其他文旅活动，举办方", "及时", "收集处理废弃物"⟩
theorem rule_2c8c98e524ed_12 (e : Evidence) :
    review check_2c8c98e524ed_12 e = .complete ↔ fulfilled check_2c8c98e524ed_12 e :=
  complete_iff check_2c8c98e524ed_12 e
example : tests check_2c8c98e524ed_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第二十八条（节选）　生态环境主管部门应当会同有关主管部门对骆马湖区域内既有排污口开展排查，
会同办理
-/
def check_2c8c98e524ed_28 : Rule := ⟨.joint, "生态环境主管部门", "会同有关主管部门", "对骆马湖区域内既有排污口开展排查"⟩
theorem rule_2c8c98e524ed_28 (e : Evidence) :
    review check_2c8c98e524ed_28 e = .complete ↔ fulfilled check_2c8c98e524ed_28 e :=
  complete_iff check_2c8c98e524ed_28 e
example : tests check_2c8c98e524ed_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
