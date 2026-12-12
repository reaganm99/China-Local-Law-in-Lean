import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第十二条（节选）　被委托照护人怠于履行或者因紧急情况无法履行照护职责，使农村留守儿童生活处于无人照料状态的，农村留守儿童住所地的村（居）民委员会应当及时向政府有关部门报告，
及时办理
-/
def check_7e40c4a6a930_12 : Rule := ⟨.time, "被委托照护人怠于履行或者因紧急情况无法履行照护职责，使农村留守儿童生活处于无人照料状态的，农村留守儿童住所地的村（居）民委员会", "及时", "向政府有关部门报告"⟩
theorem rule_7e40c4a6a930_12 (e : Evidence) :
    review check_7e40c4a6a930_12 e = .complete ↔ fulfilled check_7e40c4a6a930_12 e :=
  complete_iff check_7e40c4a6a930_12 e
example : tests check_7e40c4a6a930_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第二十八条（节选）　国家机关、村（居）民委员会、密切接触农村留守儿童的单位及其工作人员，在工作中发现农村留守儿童身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安、民政、教育等有关部门报告。
立即办理
-/
def check_7e40c4a6a930_28 : Rule := ⟨.time, "国家机关、村（居）民委员会、密切接触农村留守儿童的单位及其工作人员，在工作中发现农村留守儿童身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "立即", "向公安、民政、教育等有关部门报告"⟩
theorem rule_7e40c4a6a930_28 (e : Evidence) :
    review check_7e40c4a6a930_28 e = .complete ↔ fulfilled check_7e40c4a6a930_28 e :=
  complete_iff check_7e40c4a6a930_28 e
example : tests check_7e40c4a6a930_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第十六条（节选）　建筑垃圾消纳场的选址，应当向社会公开征求意见，
社会公开
-/
def check_7f7b2673f39b_16 : Rule := ⟨.publicNotice, "建筑垃圾消纳场的选址，", "向社会", "公开征求意见"⟩
theorem rule_7f7b2673f39b_16 (e : Evidence) :
    review check_7f7b2673f39b_16 e = .complete ↔ fulfilled check_7f7b2673f39b_16 e :=
  complete_iff check_7f7b2673f39b_16 e
example : tests check_7f7b2673f39b_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第十九条（节选）　工程竣工后，施工单位应当及时清理施工场地，
及时办理
-/
def check_99fabc6ed951_19 : Rule := ⟨.time, "工程竣工后，施工单位", "及时", "清理施工场地"⟩
theorem rule_99fabc6ed951_19 (e : Evidence) :
    review check_99fabc6ed951_19 e = .complete ↔ fulfilled check_99fabc6ed951_19 e :=
  complete_iff check_99fabc6ed951_19 e
example : tests check_99fabc6ed951_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第十三条（节选）　市、县级人民政府文化旅游主管部门应当会同人力资源社会保障部门制定旅游民宿专业人才培养计划和政策，
会同办理
-/
def check_9d97705d184e_13 : Rule := ⟨.joint, "市、县级人民政府文化旅游主管部门", "会同人力资源社会保障部门", "制定旅游民宿专业人才培养计划和政策"⟩
theorem rule_9d97705d184e_13 (e : Evidence) :
    review check_9d97705d184e_13 e = .complete ↔ fulfilled check_9d97705d184e_13 e :=
  complete_iff check_9d97705d184e_13 e
example : tests check_9d97705d184e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《崇左市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f
原文节选
第十六条（节选）　公安机关、应急管理部门接到举报后应当及时调查处理，
及时办理
-/
def check_44f6fcfbfc76_16 : Rule := ⟨.time, "公安机关、应急管理部门接到举报后", "及时", "调查处理"⟩
theorem rule_44f6fcfbfc76_16 (e : Evidence) :
    review check_44f6fcfbfc76_16 e = .complete ↔ fulfilled check_44f6fcfbfc76_16 e :=
  complete_iff check_44f6fcfbfc76_16 e
example : tests check_44f6fcfbfc76_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第十三条（节选）　任何组织和个人发现受伤、受困或者死亡的白头叶猴，应当及时报告自然保护区管理机构或者当地林业主管部门。
及时办理
-/
def check_719c4c6a3d9c_13 : Rule := ⟨.time, "任何组织和个人发现受伤、受困或者死亡的白头叶猴，", "及时", "报告自然保护区管理机构或者当地林业主管部门"⟩
theorem rule_719c4c6a3d9c_13 (e : Evidence) :
    review check_719c4c6a3d9c_13 e = .complete ↔ fulfilled check_719c4c6a3d9c_13 e :=
  complete_iff check_719c4c6a3d9c_13 e
example : tests check_719c4c6a3d9c_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第十五条（节选）　工程竣工后，施工单位应当及时清理施工场地，
及时办理
-/
def check_775a4520fdea_15 : Rule := ⟨.time, "工程竣工后，施工单位", "及时", "清理施工场地"⟩
theorem rule_775a4520fdea_15 (e : Evidence) :
    review check_775a4520fdea_15 e = .complete ↔ fulfilled check_775a4520fdea_15 e :=
  complete_iff check_775a4520fdea_15 e
example : tests check_775a4520fdea_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
