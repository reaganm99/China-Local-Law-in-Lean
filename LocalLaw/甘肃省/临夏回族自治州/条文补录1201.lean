import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第十一条（节选）　立法建议项目应当向社会公开征集。
社会公开
-/
def check_33bf3bc0a0e0_11 : Rule := ⟨.publicNotice, "立法建议项目", "向社会", "公开征集"⟩
theorem rule_33bf3bc0a0e0_11 (e : Evidence) :
    review check_33bf3bc0a0e0_11 e = .complete ↔ fulfilled check_33bf3bc0a0e0_11 e :=
  complete_iff check_33bf3bc0a0e0_11 e
example : tests check_33bf3bc0a0e0_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第四十八条（节选）　物业存在安全隐患，危及公共利益及他人合法权益时，责任人应当及时维修养护，
及时办理
-/
def check_964f80f2700f_48 : Rule := ⟨.time, "物业存在安全隐患，危及公共利益及他人合法权益时，责任人", "及时", "维修养护"⟩
theorem rule_964f80f2700f_48 (e : Evidence) :
    review check_964f80f2700f_48 e = .complete ↔ fulfilled check_964f80f2700f_48 e :=
  complete_iff check_964f80f2700f_48 e
example : tests check_964f80f2700f_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
