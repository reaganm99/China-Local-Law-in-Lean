import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第三十二条（节选）　未被认定为绍兴老字号或者已被取消绍兴老字号称号，伪造、冒用市商务主管部门颁发的绍兴老字号标识、证书、牌匾，违反《中华人民共和国反不正当竞争法》《中华人民共和国广告法》等法律、法规的，由市场监督管理部门依法进行查处。
依法办理主体核对
-/
def check_bb72ebc40a63_32 : Rule := ⟨"未被认定为绍兴老字号或者已被取消绍兴老字号称号，伪造、冒用市商务主管部门颁发的绍兴老字号标识、证书、牌匾，违反《中华人民共和国反不正当竞争法》《中华人民共和国广告法》等法律、法规的，", "市场监督管理部门", .assigned, "进行查处"⟩
theorem rule_bb72ebc40a63_32 (e : Evidence) :
    review check_bb72ebc40a63_32 e = .confirmed ↔ verified check_bb72ebc40a63_32 e :=
  verified_iff check_bb72ebc40a63_32 e
example : tests check_bb72ebc40a63_32 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
