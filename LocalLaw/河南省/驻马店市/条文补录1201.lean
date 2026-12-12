import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第十六条（节选）　因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性生产经营困难的，市、县（区）人民政府应当及时制定推动经济循环畅通和稳定持续发展的扶持政策，
及时办理
-/
def check_d031c4f9c2b2_16 : Rule := ⟨.time, "因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性生产经营困难的，市、县（区）人民政府", "及时", "制定推动经济循环畅通和稳定持续发展的扶持政策"⟩
theorem rule_d031c4f9c2b2_16 (e : Evidence) :
    review check_d031c4f9c2b2_16 e = .complete ↔ fulfilled check_d031c4f9c2b2_16 e :=
  complete_iff check_d031c4f9c2b2_16 e
example : tests check_d031c4f9c2b2_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第八条（节选）　农村生活垃圾治理责任人应当及时清扫责任区域内的生活垃圾，
及时办理
-/
def check_31768060d934_8 : Rule := ⟨.time, "农村生活垃圾治理责任人", "及时", "清扫责任区域内的生活垃圾"⟩
theorem rule_31768060d934_8 (e : Evidence) :
    review check_31768060d934_8 e = .complete ↔ fulfilled check_31768060d934_8 e :=
  complete_iff check_31768060d934_8 e
example : tests check_31768060d934_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第十条（节选）　乡镇人民政府、街道办事处、村（居）民委员会应当定期开展公共区域卫生整治和公益卫生活动，
周期办理
-/
def check_31768060d934_10 : Rule := ⟨.period, "乡镇人民政府、街道办事处、村（居）民委员会", "定期", "开展公共区域卫生整治和公益卫生活动"⟩
theorem rule_31768060d934_10 (e : Evidence) :
    review check_31768060d934_10 e = .complete ↔ fulfilled check_31768060d934_10 e :=
  complete_iff check_31768060d934_10 e
example : tests check_31768060d934_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第二十五条（节选）　卫生健康行政主管部门应当定期对用户水龙头出水水质进行监督检测。
周期办理
-/
def check_065526bfbc6a_25 : Rule := ⟨.period, "卫生健康行政主管部门", "定期", "对用户水龙头出水水质进行监督检测"⟩
theorem rule_065526bfbc6a_25 (e : Evidence) :
    review check_065526bfbc6a_25 e = .complete ↔ fulfilled check_065526bfbc6a_25 e :=
  complete_iff check_065526bfbc6a_25 e
example : tests check_065526bfbc6a_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第三十五条（节选）　由城市公共供水企业负责管理维护的供水设施发生水管爆裂、折断等事故，需要占用城市道路的，城市公共供水企业应当立即组织抢修，
立即办理
-/
def check_065526bfbc6a_35 : Rule := ⟨.time, "由城市公共供水企业负责管理维护的供水设施发生水管爆裂、折断等事故，需要占用城市道路的，城市公共供水企业", "立即", "组织抢修"⟩
theorem rule_065526bfbc6a_35 (e : Evidence) :
    review check_065526bfbc6a_35 e = .complete ↔ fulfilled check_065526bfbc6a_35 e :=
  complete_iff check_065526bfbc6a_35 e
example : tests check_065526bfbc6a_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第三十六条（节选）　市、县、区人民政府应当定期组织不同级别、不同类型的供水应急演练。
周期办理
-/
def check_065526bfbc6a_36 : Rule := ⟨.period, "市、县、区人民政府", "定期", "组织不同级别、不同类型的供水应急演练"⟩
theorem rule_065526bfbc6a_36 (e : Evidence) :
    review check_065526bfbc6a_36 e = .complete ↔ fulfilled check_065526bfbc6a_36 e :=
  complete_iff check_065526bfbc6a_36 e
example : tests check_065526bfbc6a_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第四十三条（节选）　二次供水水质不符合国家规定的饮用水标准的，二次供水设施管理单位应当立即停止供水，
立即办理
-/
def check_065526bfbc6a_43 : Rule := ⟨.time, "二次供水水质不符合国家规定的饮用水标准的，二次供水设施管理单位", "立即", "停止供水"⟩
theorem rule_065526bfbc6a_43 (e : Evidence) :
    review check_065526bfbc6a_43 e = .complete ↔ fulfilled check_065526bfbc6a_43 e :=
  complete_iff check_065526bfbc6a_43 e
example : tests check_065526bfbc6a_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第二十一条（节选）　市、县人民政府交通运输主管部门应当定期对城市公共汽车客运情况进行监督检查，
周期办理
-/
def check_a33f5a33cc2b_21 : Rule := ⟨.period, "市、县人民政府交通运输主管部门", "定期", "对城市公共汽车客运情况进行监督检查"⟩
theorem rule_a33f5a33cc2b_21 (e : Evidence) :
    review check_a33f5a33cc2b_21 e = .complete ↔ fulfilled check_a33f5a33cc2b_21 e :=
  complete_iff check_a33f5a33cc2b_21 e
example : tests check_a33f5a33cc2b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第三十四条（节选）　活动结束后，应当及时拆除设置的设施，
及时办理
-/
def check_6e0584873b33_34 : Rule := ⟨.time, "活动结束后，", "及时", "拆除设置的设施"⟩
theorem rule_6e0584873b33_34 (e : Evidence) :
    review check_6e0584873b33_34 e = .complete ↔ fulfilled check_6e0584873b33_34 e :=
  complete_iff check_6e0584873b33_34 e
example : tests check_6e0584873b33_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第三十一条（节选）　在每年汛期前或者遇暴雨等极端天气时应当及时开展排查。
及时办理
-/
def check_6bfc63f50cca_31 : Rule := ⟨.time, "在每年汛期前或者遇暴雨等极端天气时", "及时", "开展排查"⟩
theorem rule_6bfc63f50cca_31 (e : Evidence) :
    review check_6bfc63f50cca_31 e = .complete ↔ fulfilled check_6bfc63f50cca_31 e :=
  complete_iff check_6bfc63f50cca_31 e
example : tests check_6bfc63f50cca_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第十六条（节选）　燃气供应严重短缺、供应中断等突发事件发生后，市、县（区）人民政府应当及时采取动用储备、紧急调度等应急措施，
及时办理
-/
def check_7a125f218c58_16 : Rule := ⟨.time, "燃气供应严重短缺、供应中断等突发事件发生后，市、县（区）人民政府", "及时", "采取动用储备、紧急调度等应急措施"⟩
theorem rule_7a125f218c58_16 (e : Evidence) :
    review check_7a125f218c58_16 e = .complete ↔ fulfilled check_7a125f218c58_16 e :=
  complete_iff check_7a125f218c58_16 e
example : tests check_7a125f218c58_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第三十五条（节选）　燃气安全事故发生后，燃气经营者应当立即启动燃气安全事故应急预案，
立即办理
-/
def check_7a125f218c58_35 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营者", "立即", "启动燃气安全事故应急预案"⟩
theorem rule_7a125f218c58_35 (e : Evidence) :
    review check_7a125f218c58_35 e = .complete ↔ fulfilled check_7a125f218c58_35 e :=
  complete_iff check_7a125f218c58_35 e
example : tests check_7a125f218c58_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
