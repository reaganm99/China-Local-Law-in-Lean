import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第二十二条（节选）　对越权作出的决定，由市人大常委会依法予以撤销；
依法办理主体核对
-/
def check_a7862a613140_22 : Rule := ⟨"对越权作出的决定，", "市人大常委会", .assigned, "予以撤销"⟩
theorem rule_a7862a613140_22 (e : Evidence) :
    review check_a7862a613140_22 e = .confirmed ↔ verified check_a7862a613140_22 e :=
  verified_iff check_a7862a613140_22 e
example : tests check_a7862a613140_22 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第四十六条（节选）　涉及土地违法的，由自然资源和规划部门依法查处。
依法办理主体核对
-/
def check_c423a8a4710f_46 : Rule := ⟨"涉及土地违法的，", "自然资源和规划部门", .assigned, "查处"⟩
theorem rule_c423a8a4710f_46 (e : Evidence) :
    review check_c423a8a4710f_46 e = .confirmed ↔ verified check_c423a8a4710f_46 e :=
  verified_iff check_c423a8a4710f_46 e
example : tests check_c423a8a4710f_46 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第十五条（节选）　无法协商一致，涉及物业权利人共同决定事项的，由物业权利人依法表决确定实施主体。
依法办理主体核对
-/
def check_ee104240cedd_15 : Rule := ⟨"无法协商一致，涉及物业权利人共同决定事项的，", "物业权利人", .assigned, "表决确定实施主体"⟩
theorem rule_ee104240cedd_15 (e : Evidence) :
    review check_ee104240cedd_15 e = .confirmed ↔ verified check_ee104240cedd_15 e :=
  verified_iff check_ee104240cedd_15 e
example : tests check_ee104240cedd_15 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第三十一条（节选）　对于经济确有困难申请司法救助的妇女，人民法院应当依法提供司法救助，实行诉讼费用的缓交、减交或者免交。
依法履行事项核对
-/
def check_579dbfe4c4c3_31 : Rule := ⟨"对于经济确有困难申请司法救助的妇女，", "人民法院", .duty, "提供司法救助，实行诉讼费用的缓交、减交或者免交"⟩
theorem rule_579dbfe4c4c3_31 (e : Evidence) :
    review check_579dbfe4c4c3_31 e = .confirmed ↔ verified check_579dbfe4c4c3_31 e :=
  verified_iff check_579dbfe4c4c3_31 e
example : tests check_579dbfe4c4c3_31 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第十一条（节选）　对国家和省确定范围内的石油化工、大型水库、特大桥梁、超限高层建（构）筑物等重大建设工程，建设单位应当依法建设专用地震监测台网或者设置强震动监测设施。
依法履行事项核对
-/
def check_6130f85cc416_11 : Rule := ⟨"对国家和省确定范围内的石油化工、大型水库、特大桥梁、超限高层建（构）筑物等重大建设工程，", "建设单位", .duty, "建设专用地震监测台网或者设置强震动监测设施"⟩
theorem rule_6130f85cc416_11 (e : Evidence) :
    review check_6130f85cc416_11 e = .confirmed ↔ verified check_6130f85cc416_11 e :=
  verified_iff check_6130f85cc416_11 e
example : tests check_6130f85cc416_11 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
