import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第三十四条（节选）　业主委员会活动经费收支情况应当每年在物业管理区域内的显著位置公示，
逐年办理
-/
def check_a7d2d527fada_34 : Rule := ⟨.period, "业主委员会活动经费收支情况", "每年", "在物业管理区域内的显著位置公示"⟩
theorem rule_a7d2d527fada_34 (e : Evidence) :
    review check_a7d2d527fada_34 e = .complete ↔ fulfilled check_a7d2d527fada_34 e :=
  complete_iff check_a7d2d527fada_34 e
example : tests check_a7d2d527fada_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第十条（节选）　有关部门对投诉、举报的事项应当及时处理和反馈。
及时办理
-/
def check_8c1344660cc4_10 : Rule := ⟨.time, "有关部门对投诉、举报的事项", "及时", "处理和反馈"⟩
theorem rule_8c1344660cc4_10 (e : Evidence) :
    review check_8c1344660cc4_10 e = .complete ↔ fulfilled check_8c1344660cc4_10 e :=
  complete_iff check_8c1344660cc4_10 e
example : tests check_8c1344660cc4_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第二十条（节选）　活禽存栏区、销售区、屠宰区之间应当按照国家和省有关规定进行物理隔离。
依指定依据办理
-/
def check_b3ff1089132b_20 : Rule := ⟨.basis, "活禽存栏区、销售区、屠宰区之间", "按照国家和省有关规定", "进行物理隔离"⟩
theorem rule_b3ff1089132b_20 (e : Evidence) :
    review check_b3ff1089132b_20 e = .complete ↔ fulfilled check_b3ff1089132b_20 e :=
  complete_iff check_b3ff1089132b_20 e
example : tests check_b3ff1089132b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第二十条（节选）　共享出行工具的经营者应当及时回收已损坏或者已遗弃的共享出行工具。
及时办理
-/
def check_55eb2ab81a46_20 : Rule := ⟨.time, "共享出行工具的经营者", "及时", "回收已损坏或者已遗弃的共享出行工具"⟩
theorem rule_55eb2ab81a46_20 (e : Evidence) :
    review check_55eb2ab81a46_20 e = .complete ↔ fulfilled check_55eb2ab81a46_20 e :=
  complete_iff check_55eb2ab81a46_20 e
example : tests check_55eb2ab81a46_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第三十一条（节选）　发生阻塞、外溢情况，城市市容和环境卫生主管部门应当及时协调责任人清除、疏通或者组织有关环境卫生专业服务单位先行清除、疏通，
及时办理
-/
def check_55eb2ab81a46_31 : Rule := ⟨.time, "发生阻塞、外溢情况，城市市容和环境卫生主管部门", "及时", "协调责任人清除、疏通或者组织有关环境卫生专业服务单位先行清除、疏通"⟩
theorem rule_55eb2ab81a46_31 (e : Evidence) :
    review check_55eb2ab81a46_31 e = .complete ↔ fulfilled check_55eb2ab81a46_31 e :=
  complete_iff check_55eb2ab81a46_31 e
example : tests check_55eb2ab81a46_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第二十八条（节选）　有关单位应当及时调查处理投诉、举报事项。
及时办理
-/
def check_1657d9fc1d42_28 : Rule := ⟨.time, "有关单位", "及时", "调查处理投诉、举报事项"⟩
theorem rule_1657d9fc1d42_28 (e : Evidence) :
    review check_1657d9fc1d42_28 e = .complete ↔ fulfilled check_1657d9fc1d42_28 e :=
  complete_iff check_1657d9fc1d42_28 e
example : tests check_1657d9fc1d42_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第十八条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家有关规定向商务、邮政管理等部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_7f6cc3eec192_18 : Rule := ⟨.basis, "商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家有关规定", "向商务、邮政管理等部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_7f6cc3eec192_18 (e : Evidence) :
    review check_7f6cc3eec192_18 e = .complete ↔ fulfilled check_7f6cc3eec192_18 e :=
  complete_iff check_7f6cc3eec192_18 e
example : tests check_7f6cc3eec192_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第二十六条（节选）　市、县（市、区）城市管理主管部门应当会同有关部门制定生活垃圾收集、运输设施的建设规范，
会同办理
-/
def check_7f6cc3eec192_26 : Rule := ⟨.joint, "市、县（市、区）城市管理主管部门", "会同有关部门", "制定生活垃圾收集、运输设施的建设规范"⟩
theorem rule_7f6cc3eec192_26 (e : Evidence) :
    review check_7f6cc3eec192_26 e = .complete ↔ fulfilled check_7f6cc3eec192_26 e :=
  complete_iff check_7f6cc3eec192_26 e
example : tests check_7f6cc3eec192_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第三十条（节选）　生活垃圾收集、运输单位发现收集、运输的责任区域交付的生活垃圾不符合分类要求的，应当及时告知该区域生活垃圾分类投放管理责任人，
及时办理
-/
def check_7f6cc3eec192_30 : Rule := ⟨.time, "生活垃圾收集、运输单位发现收集、运输的责任区域交付的生活垃圾不符合分类要求的，", "及时", "告知该区域生活垃圾分类投放管理责任人"⟩
theorem rule_7f6cc3eec192_30 (e : Evidence) :
    review check_7f6cc3eec192_30 e = .complete ↔ fulfilled check_7f6cc3eec192_30 e :=
  complete_iff check_7f6cc3eec192_30 e
example : tests check_7f6cc3eec192_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第三十八条（节选）　投诉或者举报的受理部门应当及时调查和依法处理，
及时办理
-/
def check_7f6cc3eec192_38 : Rule := ⟨.time, "投诉或者举报的受理部门", "及时", "调查和依法处理"⟩
theorem rule_7f6cc3eec192_38 (e : Evidence) :
    review check_7f6cc3eec192_38 e = .complete ↔ fulfilled check_7f6cc3eec192_38 e :=
  complete_iff check_7f6cc3eec192_38 e
example : tests check_7f6cc3eec192_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第十条（节选）　宜春明月山管委会应当会同有关主管部门对宜春明月山景区内的动植物资源、历史建筑、历史遗迹、地质遗迹和非物质文化遗产等进行调查、鉴定、登记，
会同办理
-/
def check_18a097ee3813_10 : Rule := ⟨.joint, "宜春明月山管委会", "会同有关主管部门", "对宜春明月山景区内的动植物资源、历史建筑、历史遗迹、地质遗迹和非物质文化遗产等进行调查、鉴定、登记"⟩
theorem rule_18a097ee3813_10 (e : Evidence) :
    review check_18a097ee3813_10 e = .complete ↔ fulfilled check_18a097ee3813_10 e :=
  complete_iff check_18a097ee3813_10 e
example : tests check_18a097ee3813_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第二十三条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_18a097ee3813_23 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_18a097ee3813_23 (e : Evidence) :
    review check_18a097ee3813_23 e = .complete ↔ fulfilled check_18a097ee3813_23 e :=
  complete_iff check_18a097ee3813_23 e
example : tests check_18a097ee3813_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
