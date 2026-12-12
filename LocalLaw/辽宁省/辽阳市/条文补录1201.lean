import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第二十五条（节选）　任何单位和个人在进行生产、生活活动中发现不可移动文物的，应当立即停止相关活动，
立即办理
-/
def check_43395950b01d_25 : Rule := ⟨.time, "任何单位和个人在进行生产、生活活动中发现不可移动文物的，", "立即", "停止相关活动"⟩
theorem rule_43395950b01d_25 (e : Evidence) :
    review check_43395950b01d_25 e = .complete ↔ fulfilled check_43395950b01d_25 e :=
  complete_iff check_43395950b01d_25 e
example : tests check_43395950b01d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第八条（节选）　各级政府及有关部门对所制定出台的涉企政策及相关解读、履职过程中产生的涉企信息等，应当及时收集整理，
及时办理
-/
def check_f0533ce8fba7_8 : Rule := ⟨.time, "各级政府及有关部门对所制定出台的涉企政策及相关解读、履职过程中产生的涉企信息等，", "及时", "收集整理"⟩
theorem rule_f0533ce8fba7_8 (e : Evidence) :
    review check_f0533ce8fba7_8 e = .complete ↔ fulfilled check_f0533ce8fba7_8 e :=
  complete_iff check_f0533ce8fba7_8 e
example : tests check_f0533ce8fba7_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第四十八条（节选）　地下管线建设单位应当按照有关规定向城乡规划主管部门申请建设工程规划许可证。
依指定依据办理
-/
def check_bfe44ea86808_48 : Rule := ⟨.basis, "地下管线建设单位", "按照有关规定", "向城乡规划主管部门申请建设工程规划许可证"⟩
theorem rule_bfe44ea86808_48 (e : Evidence) :
    review check_bfe44ea86808_48 e = .complete ↔ fulfilled check_bfe44ea86808_48 e :=
  complete_iff check_bfe44ea86808_48 e
example : tests check_bfe44ea86808_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第四条（节选）　市、县（市）城市市容和环境卫生行政主管部门应当会同规划主管部门编制城市市容和环境卫生专项规划，
会同办理
-/
def check_3e34c64940f9_4 : Rule := ⟨.joint, "市、县（市）城市市容和环境卫生行政主管部门", "会同规划主管部门", "编制城市市容和环境卫生专项规划"⟩
theorem rule_3e34c64940f9_4 (e : Evidence) :
    review check_3e34c64940f9_4 e = .complete ↔ fulfilled check_3e34c64940f9_4 e :=
  complete_iff check_3e34c64940f9_4 e
example : tests check_3e34c64940f9_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第二十二条（节选）　管理单位应当定期维护、及时修复，
周期办理
-/
def check_3e34c64940f9_22 : Rule := ⟨.period, "管理单位", "定期", "维护、及时修复"⟩
theorem rule_3e34c64940f9_22 (e : Evidence) :
    review check_3e34c64940f9_22 e = .complete ↔ fulfilled check_3e34c64940f9_22 e :=
  complete_iff check_3e34c64940f9_22 e
example : tests check_3e34c64940f9_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第二十条（节选）　旅游场所遇有突发自然灾害、事故灾难或者出现重大安全隐患时，当地人民政府应当及时启动应急预案，
及时办理
-/
def check_a1555adecda5_20 : Rule := ⟨.time, "旅游场所遇有突发自然灾害、事故灾难或者出现重大安全隐患时，当地人民政府", "及时", "启动应急预案"⟩
theorem rule_a1555adecda5_20 (e : Evidence) :
    review check_a1555adecda5_20 e = .complete ↔ fulfilled check_a1555adecda5_20 e :=
  complete_iff check_a1555adecda5_20 e
example : tests check_a1555adecda5_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第二十四条（节选）　因干旱、洪水以及突发性事件等造成水源水质达不到国家规定水质标准的，水源所在地的县级以上人民政府应当立即启动应急预案，
立即办理
-/
def check_474d8c5b5e06_24 : Rule := ⟨.time, "因干旱、洪水以及突发性事件等造成水源水质达不到国家规定水质标准的，水源所在地的县级以上人民政府", "立即", "启动应急预案"⟩
theorem rule_474d8c5b5e06_24 (e : Evidence) :
    review check_474d8c5b5e06_24 e = .complete ↔ fulfilled check_474d8c5b5e06_24 e :=
  complete_iff check_474d8c5b5e06_24 e
example : tests check_474d8c5b5e06_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
