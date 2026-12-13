import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第二十八条（节选）　生活垃圾按照可回收物、有害垃圾、厨余垃圾和其他垃圾四类标准实施分类。
明列依据与办理记录核对
-/
def check_f6dbdcda5567_28 : Rule :=
  ⟨"生活垃圾", .record, .standard, "按照可回收物、有害垃圾、厨余垃圾和其他垃圾四类标准", "实施分类"⟩
theorem rule_f6dbdcda5567_28 (e : Evidence) :
    review check_f6dbdcda5567_28 e = .matched ↔ confirmed check_f6dbdcda5567_28 e :=
  matched_iff check_f6dbdcda5567_28 e
example : tests check_f6dbdcda5567_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第四十六条（节选）　城市市容和环境卫生主管部门及有关部门的工作人员玩忽职守、滥用职权、徇私舞弊的，按照有关规定对直接负责的主管人员和其他直接责任人员，
明列依据与办理记录核对
-/
def check_f6dbdcda5567_46 : Rule :=
  ⟨"城市市容和环境卫生主管部门及有关部门的工作人员玩忽职守、滥用职权、徇私舞弊的，", .record, .rule, "按照有关规定", "对直接负责的主管人员和其他直接责任人员"⟩
theorem rule_f6dbdcda5567_46 (e : Evidence) :
    review check_f6dbdcda5567_46 e = .matched ↔ confirmed check_f6dbdcda5567_46 e :=
  matched_iff check_f6dbdcda5567_46 e
example : tests check_f6dbdcda5567_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
