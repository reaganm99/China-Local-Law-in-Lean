import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第二十条（节选）　农村集体经济组织的产品、物资，应当明确专人保管，
明确事项核对
-/
def check_0ddfff664a6d_20 : Rule := ⟨"农村集体经济组织的产品、物资，", .specify, none, "明确", "专人保管", []⟩
theorem rule_0ddfff664a6d_20 (e : Evidence) :
    review check_0ddfff664a6d_20 e = .unmet ↔ deficient check_0ddfff664a6d_20 e :=
  gap_iff check_0ddfff664a6d_20 e
example : tests check_0ddfff664a6d_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第四十六条（节选）　二次供水设施委托管理的，应当签订二次供水服务协议，
签署事项核对
-/
def check_8f7c494d0a49_46 : Rule := ⟨"二次供水设施委托管理的，", .sign, none, "签订", "二次供水服务协议", []⟩
theorem rule_8f7c494d0a49_46 (e : Evidence) :
    review check_8f7c494d0a49_46 e = .unmet ↔ deficient check_8f7c494d0a49_46 e :=
  gap_iff check_8f7c494d0a49_46 e
example : tests check_8f7c494d0a49_46 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第二十三条（节选）　开展其他志愿服务，一方要求签订书面协议的，应当签订书面协议。
签署事项核对
-/
def check_871dc37d252a_23 : Rule := ⟨"开展其他志愿服务，一方要求签订书面协议的，", .sign, none, "签订", "书面协议", []⟩
theorem rule_871dc37d252a_23 (e : Evidence) :
    review check_871dc37d252a_23 e = .unmet ↔ deficient check_871dc37d252a_23 e :=
  gap_iff check_871dc37d252a_23 e
example : tests check_871dc37d252a_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第四十五条（节选）　房地产中介服务机构和个体工商户应当提供真实、准确的信息和安全、便捷的服务。
文书及材料核对
-/
def check_988c0010ec3c_45 : Rule := ⟨"房地产中介服务机构和个体工商户", .submit, none, "提供", "真实、准确的信息和安全、便捷的服务", []⟩
theorem rule_988c0010ec3c_45 (e : Evidence) :
    review check_988c0010ec3c_45 e = .unmet ↔ deficient check_988c0010ec3c_45 e :=
  gap_iff check_988c0010ec3c_45 e
example : tests check_988c0010ec3c_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
