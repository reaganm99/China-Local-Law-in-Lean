import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第五十二条（节选）　物业服务企业不履行或者不完全履行物业服务合同约定或者法律、法规规定，以及相关行业规范确定的维修、养护、管理和维护义务的，业主委员会可以依法提起诉讼，要求物业服务企业承担继续履行、采取补救措施或者赔偿损失等违约责任。
依法许可事项核对
-/
def check_834934156f6d_52 : Rule := ⟨"物业服务企业不履行或者不完全履行物业服务合同约定或者法律、法规规定，以及相关行业规范确定的维修、养护、管理和维护义务的，", "业主委员会", .permission, "提起诉讼，要求物业服务企业承担继续履行、采取补救措施或者赔偿损失等违约责任"⟩
theorem rule_834934156f6d_52 (e : Evidence) :
    review check_834934156f6d_52 e = .confirmed ↔ verified check_834934156f6d_52 e :=
  verified_iff check_834934156f6d_52 e
example : tests check_834934156f6d_52 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
