import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第二十八条（节选）　上级审计机关可以将其审计管辖范围内的审计事项，授权下级审计机关进行审计;上级审计机关对下级审计机关管辖范围内的重大审计事项，可以直接进行审计。
选项和选项分句分别核对
-/
def check_b8b5bce993c6_28 : Rule :=
  ⟨⟨"上级审计机关", .option, "将其审计管辖范围内的审计事项，授权下级审计机关进行审计;上级审计机关对下级审计机关管辖范围内的重大审计事项"⟩, ⟨"", .option, "直接进行审计"⟩⟩
theorem rule_b8b5bce993c6_28 (a b : Evidence) :
    verified check_b8b5bce993c6_28.first a (review check_b8b5bce993c6_28 a b).1 ∧
    verified check_b8b5bce993c6_28.second b (review check_b8b5bce993c6_28 a b).2 :=
  verified_pair check_b8b5bce993c6_28 a b
example : tests check_b8b5bce993c6_28 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第三十三条（节选）　开放的文物保护单位和博物馆的陈列品，禁止全面系统拍摄和将文物从展柜中提出拍摄；禁止使用危害文物安全的设备、方法拍摄。
禁令和禁令分句分别核对
-/
def check_68dcd8146f67_33 : Rule :=
  ⟨⟨"开放的文物保护单位和博物馆的陈列品，", .ban, "全面系统拍摄和将文物从展柜中提出拍摄"⟩, ⟨"", .ban, "使用危害文物安全的设备、方法拍摄"⟩⟩
theorem rule_68dcd8146f67_33 (a b : Evidence) :
    verified check_68dcd8146f67_33.first a (review check_68dcd8146f67_33 a b).1 ∧
    verified check_68dcd8146f67_33.second b (review check_68dcd8146f67_33 a b).2 :=
  verified_pair check_68dcd8146f67_33 a b
example : tests check_68dcd8146f67_33 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第二十五条（节选）　民族教育经费应当专款专用，严禁克扣、挪用或者抵顶正常经费。
义务和禁令分句分别核对
-/
def check_a82d1d841bfd_25 : Rule :=
  ⟨⟨"民族教育经费", .duty, "专款专用"⟩, ⟨"", .ban, "克扣、挪用或者抵顶正常经费"⟩⟩
theorem rule_a82d1d841bfd_25 (a b : Evidence) :
    verified check_a82d1d841bfd_25.first a (review check_a82d1d841bfd_25 a b).1 ∧
    verified check_a82d1d841bfd_25.second b (review check_a82d1d841bfd_25 a b).2 :=
  verified_pair check_a82d1d841bfd_25 a b
example : tests check_a82d1d841bfd_25 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
