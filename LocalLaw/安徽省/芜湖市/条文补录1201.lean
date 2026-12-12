import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第十六条（节选）　公安机关应当免费办理养犬登记；
免费办理
-/
def check_4442d830991b_16 : Rule := ⟨.free, "公安机关", "免费", "办理养犬登记"⟩
theorem rule_4442d830991b_16 (e : Evidence) :
    review check_4442d830991b_16 e = .complete ↔ fulfilled check_4442d830991b_16 e :=
  complete_iff check_4442d830991b_16 e
example : tests check_4442d830991b_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第三十四条（节选）　犬只伤人的，养犬人应当及时将伤者送至医疗机构诊治，
及时办理
-/
def check_4442d830991b_34 : Rule := ⟨.time, "犬只伤人的，养犬人", "及时", "将伤者送至医疗机构诊治"⟩
theorem rule_4442d830991b_34 (e : Evidence) :
    review check_4442d830991b_34 e = .complete ↔ fulfilled check_4442d830991b_34 e :=
  complete_iff check_4442d830991b_34 e
example : tests check_4442d830991b_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第十二条（节选）　房屋使用安全主管部门、其他负有监督管理职责的部门、镇人民政府、街道办事处应当定期对预制板房、老旧房屋以及人员密集场所的房屋进行检查，
周期办理
-/
def check_c2db54eb4bf2_12 : Rule := ⟨.period, "房屋使用安全主管部门、其他负有监督管理职责的部门、镇人民政府、街道办事处", "定期", "对预制板房、老旧房屋以及人员密集场所的房屋进行检查"⟩
theorem rule_c2db54eb4bf2_12 (e : Evidence) :
    review check_c2db54eb4bf2_12 e = .complete ↔ fulfilled check_c2db54eb4bf2_12 e :=
  complete_iff check_c2db54eb4bf2_12 e
example : tests check_c2db54eb4bf2_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第二十一条（节选）　房屋存在局部坍塌、随时有坍塌危险或者其他严重危及公共安全情形的，市、县（市）区人民政府应当立即启动房屋使用安全应急预案，
立即办理
-/
def check_c2db54eb4bf2_21 : Rule := ⟨.time, "房屋存在局部坍塌、随时有坍塌危险或者其他严重危及公共安全情形的，市、县（市）区人民政府", "立即", "启动房屋使用安全应急预案"⟩
theorem rule_c2db54eb4bf2_21 (e : Evidence) :
    review check_c2db54eb4bf2_21 e = .complete ↔ fulfilled check_c2db54eb4bf2_21 e :=
  complete_iff check_c2db54eb4bf2_21 e
example : tests check_c2db54eb4bf2_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第二十四条（节选）　瓶装燃气安全事故发生后，瓶装燃气经营企业应当立即启动本单位瓶装燃气安全事故应急预案，
立即办理
-/
def check_ad0bf28ba75d_24 : Rule := ⟨.time, "瓶装燃气安全事故发生后，瓶装燃气经营企业", "立即", "启动本单位瓶装燃气安全事故应急预案"⟩
theorem rule_ad0bf28ba75d_24 (e : Evidence) :
    review check_ad0bf28ba75d_24 e = .complete ↔ fulfilled check_ad0bf28ba75d_24 e :=
  complete_iff check_ad0bf28ba75d_24 e
example : tests check_ad0bf28ba75d_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第二十五条（节选）　市、县（区）人民政府负责特种设备安全监督管理的部门应当会同有关部门加强电梯安全领域的诚信体系建设，
会同办理
-/
def check_6ff06faa899d_25 : Rule := ⟨.joint, "市、县（区）人民政府负责特种设备安全监督管理的部门", "会同有关部门", "加强电梯安全领域的诚信体系建设"⟩
theorem rule_6ff06faa899d_25 (e : Evidence) :
    review check_6ff06faa899d_25 e = .complete ↔ fulfilled check_6ff06faa899d_25 e :=
  complete_iff check_6ff06faa899d_25 e
example : tests check_6ff06faa899d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第二十二条（节选）　市和有关县（区）人民政府文化主管部门、工业经济行政主管部门应当定期举办芜湖铁画创新成果展览和创意设计竞赛，
周期办理
-/
def check_6c5f913967a1_22 : Rule := ⟨.period, "市和有关县（区）人民政府文化主管部门、工业经济行政主管部门", "定期", "举办芜湖铁画创新成果展览和创意设计竞赛"⟩
theorem rule_6c5f913967a1_22 (e : Evidence) :
    review check_6c5f913967a1_22 e = .complete ↔ fulfilled check_6c5f913967a1_22 e :=
  complete_iff check_6c5f913967a1_22 e
example : tests check_6c5f913967a1_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
