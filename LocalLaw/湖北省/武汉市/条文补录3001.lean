import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第二十二条（节选）　公积金管理中心与受委托银行应当签订协议，
签署事项核对
-/
def check_e181b4e11718_22 : Rule := ⟨"公积金管理中心与受委托银行", .sign, none, "签订", "协议", []⟩
theorem rule_e181b4e11718_22 (e : Evidence) :
    review check_e181b4e11718_22 e = .unmet ↔ deficient check_e181b4e11718_22 e :=
  gap_iff check_e181b4e11718_22 e
example : tests check_e181b4e11718_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第八条（节选）　提出的议案应当写明案由、案据和方案。
明示记载内容核对
-/
def check_17f5b6d06518_8 : Rule := ⟨"提出的议案", .record, none, "写明", "案由、案据和方案", []⟩
theorem rule_17f5b6d06518_8 (e : Evidence) :
    review check_17f5b6d06518_8 e = .unmet ↔ deficient check_17f5b6d06518_8 e :=
  gap_iff check_17f5b6d06518_8 e
example : tests check_17f5b6d06518_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第十条（节选）　出租人和承租人应当依法订立住房租赁合同。
签署事项核对
-/
def check_6d3113ccfabc_10 : Rule := ⟨"出租人和承租人", .sign, some "依法", "订立", "住房租赁合同", []⟩
theorem rule_6d3113ccfabc_10 (e : Evidence) :
    review check_6d3113ccfabc_10 e = .unmet ↔ deficient check_6d3113ccfabc_10 e :=
  gap_iff check_6d3113ccfabc_10 e
example : tests check_6d3113ccfabc_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第四十五条（节选）　供水单位、用户应当签订供用水合同，
签署事项核对
-/
def check_91bbf04d9f30_45 : Rule := ⟨"供水单位、用户", .sign, none, "签订", "供用水合同", []⟩
theorem rule_91bbf04d9f30_45 (e : Evidence) :
    review check_91bbf04d9f30_45 e = .unmet ↔ deficient check_91bbf04d9f30_45 e :=
  gap_iff check_91bbf04d9f30_45 e
example : tests check_91bbf04d9f30_45 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第二十九条（节选）　工会及所属单位应当提供运用电子计算机储存、处理的会计电算化数据以及有关资料。
文书及材料核对
-/
def check_c6bac84f89d1_29 : Rule := ⟨"工会及所属单位", .submit, none, "提供", "运用电子计算机储存、处理的会计电算化数据以及有关资料", []⟩
theorem rule_c6bac84f89d1_29 (e : Evidence) :
    review check_c6bac84f89d1_29 e = .unmet ↔ deficient check_c6bac84f89d1_29 e :=
  gap_iff check_c6bac84f89d1_29 e
example : tests check_c6bac84f89d1_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第十七条（节选）　建设单位与物业买受人签订的房屋买卖合同应当包含前期物业服务合同约定的内容。
明确事项核对
-/
def check_e20e554c4e88_17 : Rule := ⟨"建设单位与物业买受人签订的房屋买卖合同", .specify, none, "包含", "前期物业服务合同约定的内容", []⟩
theorem rule_e20e554c4e88_17 (e : Evidence) :
    review check_e20e554c4e88_17 e = .unmet ↔ deficient check_e20e554c4e88_17 e :=
  gap_iff check_e20e554c4e88_17 e
example : tests check_e20e554c4e88_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
