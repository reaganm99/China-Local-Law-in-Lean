import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第三十三条（节选）　改变云冈石窟及其附属文物使用用途的，按照文物法规定执行。
明列依据与办理记录核对
-/
def check_200a2db448db_33 : Rule :=
  ⟨"改变云冈石窟及其附属文物使用用途的，", .record, .rule, "按照文物法规定", "执行"⟩
theorem rule_200a2db448db_33 (e : Evidence) :
    review check_200a2db448db_33 e = .matched ↔ confirmed check_200a2db448db_33 e :=
  matched_iff check_200a2db448db_33 e
example : tests check_200a2db448db_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第二十六条（节选）　常务委员会会议审议人事任免案、辞职案、撤职案、罢免案，依照《大同市人民代表大会常务委员会人事任免办法》的有关规定办理。
明列依据与办理记录核对
-/
def check_37b178b023ed_26 : Rule :=
  ⟨"常务委员会会议审议人事任免案、辞职案、撤职案、罢免案，", .record, .rule, "依照《大同市人民代表大会常务委员会人事任免办法》的有关规定", "办理"⟩
theorem rule_37b178b023ed_26 (e : Evidence) :
    review check_37b178b023ed_26 e = .matched ↔ confirmed check_37b178b023ed_26 e :=
  matched_iff check_37b178b023ed_26 e
example : tests check_37b178b023ed_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第五条（节选）　市、县（区）人民政府及其工业和信息化、人力资源社会保障、财政、审计、卫生健康等部门，按照各自职责做好相关工作。
明列依据与办理记录核对
-/
def check_feb4429d0b5c_5 : Rule :=
  ⟨"市、县（区）人民政府及其工业和信息化、人力资源社会保障、财政、审计、卫生健康等部门，", .record, .division, "按照各自职责", "做好相关工作"⟩
theorem rule_feb4429d0b5c_5 (e : Evidence) :
    review check_feb4429d0b5c_5 e = .matched ↔ confirmed check_feb4429d0b5c_5 e :=
  matched_iff check_feb4429d0b5c_5 e
example : tests check_feb4429d0b5c_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第二十二条（节选）　地下建设用地使用权以及地下建（构）筑物的不动产登记，按照不动产登记的相关规定办理。
明列依据与办理记录核对
-/
def check_d8950c058a24_22 : Rule :=
  ⟨"地下建设用地使用权以及地下建（构）筑物的不动产登记，", .record, .rule, "按照不动产登记的相关规定", "办理"⟩
theorem rule_d8950c058a24_22 (e : Evidence) :
    review check_d8950c058a24_22 e = .matched ↔ confirmed check_d8950c058a24_22 e :=
  matched_iff check_d8950c058a24_22 e
example : tests check_d8950c058a24_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第六条（节选）　市人民代表大会及其常务委员会的立法权限，按照《中华人民共和国立法法》的规定执行。
明列依据与办理记录核对
-/
def check_96651660d287_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会的立法权限，", .record, .rule, "按照《中华人民共和国立法法》的规定", "执行"⟩
theorem rule_96651660d287_6 (e : Evidence) :
    review check_96651660d287_6 e = .matched ↔ confirmed check_96651660d287_6 e :=
  matched_iff check_96651660d287_6 e
example : tests check_96651660d287_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第四十一条（节选）　对享受城市最低生活保障待遇家庭的热费补贴，按照市人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_972a537b5bc5_41 : Rule :=
  ⟨"对享受城市最低生活保障待遇家庭的热费补贴，", .record, .rule, "按照市人民政府有关规定", "执行"⟩
theorem rule_972a537b5bc5_41 (e : Evidence) :
    review check_972a537b5bc5_41 e = .matched ↔ confirmed check_972a537b5bc5_41 e :=
  matched_iff check_972a537b5bc5_41 e
example : tests check_972a537b5bc5_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第十四条（节选）　施工图审查机构要严格按照建筑节能设计标准进行审查，
明列依据与办理记录核对
-/
def check_f8c9cf8043e2_14 : Rule :=
  ⟨"施工图审查机构要严格", .record, .standard, "按照建筑节能设计标准", "进行审查"⟩
theorem rule_f8c9cf8043e2_14 (e : Evidence) :
    review check_f8c9cf8043e2_14 e = .matched ↔ confirmed check_f8c9cf8043e2_14 e :=
  matched_iff check_f8c9cf8043e2_14 e
example : tests check_f8c9cf8043e2_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第三条（节选）　护堤地宽度依据水利行业标准确定。
明列依据与办理记录核对
-/
def check_3d83fec97de0_3 : Rule :=
  ⟨"护堤地宽度", .record, .standard, "依据水利行业标准", "确定"⟩
theorem rule_3d83fec97de0_3 (e : Evidence) :
    review check_3d83fec97de0_3 e = .matched ↔ confirmed check_3d83fec97de0_3 e :=
  matched_iff check_3d83fec97de0_3 e
example : tests check_3d83fec97de0_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
