import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第七条（节选）　自治州和库尔勒香梨产区县（市）人民政府标准化行政部门应当会同有关部门按照国家标准、行业标准、地方标准，
会同办理
-/
def check_4649d597b744_7 : Rule := ⟨.joint, "自治州和库尔勒香梨产区县（市）人民政府标准化行政部门", "会同有关部门", "按照国家标准、行业标准、地方标准"⟩
theorem rule_4649d597b744_7 (e : Evidence) :
    review check_4649d597b744_7 e = .complete ↔ fulfilled check_4649d597b744_7 e :=
  complete_iff check_4649d597b744_7 e
example : tests check_4649d597b744_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第三十六条（节选）　业主委员会届满后或者业主委员会委员资格终止，应当及时移交有关资料、财物和印章。
及时办理
-/
def check_7544b42e8e33_36 : Rule := ⟨.time, "业主委员会届满后或者业主委员会委员资格终止，", "及时", "移交有关资料、财物和印章"⟩
theorem rule_7544b42e8e33_36 (e : Evidence) :
    review check_7544b42e8e33_36 e = .complete ↔ fulfilled check_7544b42e8e33_36 e :=
  complete_iff check_7544b42e8e33_36 e
example : tests check_7544b42e8e33_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
