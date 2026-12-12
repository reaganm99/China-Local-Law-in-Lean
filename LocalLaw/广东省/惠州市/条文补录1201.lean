import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第五条（节选）　供电企业应当定期开展供电设施保护和安全用电宣传。
周期办理
-/
def check_8f5ab9f310b9_5 : Rule := ⟨.period, "供电企业", "定期", "开展供电设施保护和安全用电宣传"⟩
theorem rule_8f5ab9f310b9_5 (e : Evidence) :
    review check_8f5ab9f310b9_5 e = .complete ↔ fulfilled check_8f5ab9f310b9_5 e :=
  complete_iff check_8f5ab9f310b9_5 e
example : tests check_8f5ab9f310b9_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第十一条（节选）　新建住宅区、大型公共建筑物、社会公共停车场应当按照国家有关规定建设电动汽车充电设施或者预留安装条件，
依指定依据办理
-/
def check_8f5ab9f310b9_11 : Rule := ⟨.basis, "新建住宅区、大型公共建筑物、社会公共停车场", "按照国家有关规定", "建设电动汽车充电设施或者预留安装条件"⟩
theorem rule_8f5ab9f310b9_11 (e : Evidence) :
    review check_8f5ab9f310b9_11 e = .complete ↔ fulfilled check_8f5ab9f310b9_11 e :=
  complete_iff check_8f5ab9f310b9_11 e
example : tests check_8f5ab9f310b9_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第二十条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_2f0eb137315d_20 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_2f0eb137315d_20 (e : Evidence) :
    review check_2f0eb137315d_20 e = .complete ↔ fulfilled check_2f0eb137315d_20 e :=
  complete_iff check_2f0eb137315d_20 e
example : tests check_2f0eb137315d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第五条（节选）　西枝江流域县级以上人民政府应当每年向同级人民代表大会常务委员会报告水环境状况和水环境保护目标完成情况。
逐年办理
-/
def check_0faa1de155e8_5 : Rule := ⟨.period, "西枝江流域县级以上人民政府", "每年", "向同级人民代表大会常务委员会报告水环境状况和水环境保护目标完成情况"⟩
theorem rule_0faa1de155e8_5 (e : Evidence) :
    review check_0faa1de155e8_5 e = .complete ↔ fulfilled check_0faa1de155e8_5 e :=
  complete_iff check_0faa1de155e8_5 e
example : tests check_0faa1de155e8_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文节选
第七条（节选）　有关单位接到投诉、举报应当及时依法处理，
及时办理
-/
def check_7d65edd5e64d_7 : Rule := ⟨.time, "有关单位接到投诉、举报", "及时", "依法处理"⟩
theorem rule_7d65edd5e64d_7 (e : Evidence) :
    review check_7d65edd5e64d_7 e = .complete ↔ fulfilled check_7d65edd5e64d_7 e :=
  complete_iff check_7d65edd5e64d_7 e
example : tests check_7d65edd5e64d_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
