import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第四十四条（节选）　人力资源和社会保障主管部门应当会同相关部门完善适应数字经济新型就业形态的劳动用工及社会保障体系，
会同办理
-/
def check_bc6261e59dc5_44 : Rule := ⟨.joint, "人力资源和社会保障主管部门", "会同相关部门", "完善适应数字经济新型就业形态的劳动用工及社会保障体系"⟩
theorem rule_bc6261e59dc5_44 (e : Evidence) :
    review check_bc6261e59dc5_44 e = .complete ↔ fulfilled check_bc6261e59dc5_44 e :=
  complete_iff check_bc6261e59dc5_44 e
example : tests check_bc6261e59dc5_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第六条（节选）　监测中发现污染物超标的，应当立即排查污染源，
立即办理
-/
def check_b9c1d544fdb0_6 : Rule := ⟨.time, "监测中发现污染物超标的，", "立即", "排查污染源"⟩
theorem rule_b9c1d544fdb0_6 (e : Evidence) :
    review check_b9c1d544fdb0_6 e = .complete ↔ fulfilled check_b9c1d544fdb0_6 e :=
  complete_iff check_b9c1d544fdb0_6 e
example : tests check_b9c1d544fdb0_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第十二条（节选）　市、区（市）人民政府应当按照有关规定建立农药、肥料等农业投入品的包装废弃物和废弃农用薄膜等农业固体废物回收网络，
依指定依据办理
-/
def check_b9c1d544fdb0_12 : Rule := ⟨.basis, "市、区（市）人民政府", "按照有关规定", "建立农药、肥料等农业投入品的包装废弃物和废弃农用薄膜等农业固体废物回收网络"⟩
theorem rule_b9c1d544fdb0_12 (e : Evidence) :
    review check_b9c1d544fdb0_12 e = .complete ↔ fulfilled check_b9c1d544fdb0_12 e :=
  complete_iff check_b9c1d544fdb0_12 e
example : tests check_b9c1d544fdb0_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
