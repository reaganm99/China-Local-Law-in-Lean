import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当及时组织梳理依法设定的行政许可事项，
及时办理
-/
def check_5f37970b3d5d_44 : Rule := ⟨.time, "市、县（市、区）人民政府", "及时", "组织梳理依法设定的行政许可事项"⟩
theorem rule_5f37970b3d5d_44 (e : Evidence) :
    review check_5f37970b3d5d_44 e = .complete ↔ fulfilled check_5f37970b3d5d_44 e :=
  complete_iff check_5f37970b3d5d_44 e
example : tests check_5f37970b3d5d_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第七十二条（节选）　市人民代表大会及其常务委员会通过的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在湛江人大网和《湛江日报》上刊载。
及时办理
-/
def check_8f14e4ea4198_72 : Rule := ⟨.time, "市人民代表大会及其常务委员会通过的地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在湛江人大网和《湛江日报》上刊载"⟩
theorem rule_8f14e4ea4198_72 (e : Evidence) :
    review check_8f14e4ea4198_72 e = .complete ↔ fulfilled check_8f14e4ea4198_72 e :=
  complete_iff check_8f14e4ea4198_72 e
example : tests check_8f14e4ea4198_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第二十条（节选）　井盖、沟盖出现损坏、移位或者丢失的，权属单位或者维护管理单位在发现或者在接到报告、通知后，应当及时采取设置警示标志、护栏等临时防护措施，
及时办理
-/
def check_da9342de2aa1_20 : Rule := ⟨.time, "井盖、沟盖出现损坏、移位或者丢失的，权属单位或者维护管理单位在发现或者在接到报告、通知后，", "及时", "采取设置警示标志、护栏等临时防护措施"⟩
theorem rule_da9342de2aa1_20 (e : Evidence) :
    review check_da9342de2aa1_20 e = .complete ↔ fulfilled check_da9342de2aa1_20 e :=
  complete_iff check_da9342de2aa1_20 e
example : tests check_da9342de2aa1_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第二十四条（节选）　自然资源、生态环境、水务等部门应当定期在湖光岩景区开展地质、环境、水文等监测活动，
周期办理
-/
def check_d16a7ba4c34c_24 : Rule := ⟨.period, "自然资源、生态环境、水务等部门", "定期", "在湖光岩景区开展地质、环境、水文等监测活动"⟩
theorem rule_d16a7ba4c34c_24 (e : Evidence) :
    review check_d16a7ba4c34c_24 e = .complete ↔ fulfilled check_d16a7ba4c34c_24 e :=
  complete_iff check_d16a7ba4c34c_24 e
example : tests check_d16a7ba4c34c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第八条（节选）　市、县（市、区）城市管理和综合执法部门应当会同有关部门根据生活垃圾处理专项规划，
会同办理
-/
def check_2c29fa8beeac_8 : Rule := ⟨.joint, "市、县（市、区）城市管理和综合执法部门", "会同有关部门", "根据生活垃圾处理专项规划"⟩
theorem rule_2c29fa8beeac_8 (e : Evidence) :
    review check_2c29fa8beeac_8 e = .complete ↔ fulfilled check_2c29fa8beeac_8 e :=
  complete_iff check_2c29fa8beeac_8 e
example : tests check_2c29fa8beeac_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第二十条（节选）　市、县（市、区）城市管理和综合执法部门应当会同相关管理部门建立应急机制，
会同办理
-/
def check_2c29fa8beeac_20 : Rule := ⟨.joint, "市、县（市、区）城市管理和综合执法部门", "会同相关管理部门", "建立应急机制"⟩
theorem rule_2c29fa8beeac_20 (e : Evidence) :
    review check_2c29fa8beeac_20 e = .complete ↔ fulfilled check_2c29fa8beeac_20 e :=
  complete_iff check_2c29fa8beeac_20 e
example : tests check_2c29fa8beeac_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
