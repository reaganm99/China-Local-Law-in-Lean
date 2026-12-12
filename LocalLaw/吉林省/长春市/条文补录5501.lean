import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第三十三条（节选）　逾期未改正的，由城乡规划行政主管部门依法查处。
依法办理主体核对
-/
def check_a12901c45cbf_33 : Rule := ⟨"逾期未改正的，", "城乡规划行政主管部门", .assigned, "查处"⟩
theorem rule_a12901c45cbf_33 (e : Evidence) :
    review check_a12901c45cbf_33 e = .confirmed ↔ verified check_a12901c45cbf_33 e :=
  verified_iff check_a12901c45cbf_33 e
example : tests check_a12901c45cbf_33 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第三十二条（节选）　债务人不履行债务时，抵押权人有权依法以抵押的房地产拍卖所得的价款优先受偿。
依法行权事项核对
-/
def check_264a0976f5e9_32 : Rule := ⟨"债务人不履行债务时，", "抵押权人", .right, "以抵押的房地产拍卖所得的价款优先受偿"⟩
theorem rule_264a0976f5e9_32 (e : Evidence) :
    review check_264a0976f5e9_32 e = .confirmed ↔ verified check_264a0976f5e9_32 e :=
  verified_iff check_264a0976f5e9_32 e
example : tests check_264a0976f5e9_32 =
    [.confirmed, .deviation, .pending, .unexercisedRight, .unexercisedRight, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第四十二条（节选）　对坚持不改，造成严重影响的，由有关机关依法处理。
依法办理主体核对
-/
def check_0f14257b68c7_42 : Rule := ⟨"对坚持不改，造成严重影响的，", "有关机关", .assigned, "处理"⟩
theorem rule_0f14257b68c7_42 (e : Evidence) :
    review check_0f14257b68c7_42 e = .confirmed ↔ verified check_0f14257b68c7_42 e :=
  verified_iff check_0f14257b68c7_42 e
example : tests check_0f14257b68c7_42 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第三十八条（节选）　破坏永久基本农田水利、水土保持设施、农田防护林的，分别由县级以上水利、林业行政主管部门依法处理。
依法办理主体核对
-/
def check_ed6aa9107147_38 : Rule := ⟨"破坏永久基本农田水利、水土保持设施、农田防护林的，分别", "县级以上水利、林业行政主管部门", .assigned, "处理"⟩
theorem rule_ed6aa9107147_38 (e : Evidence) :
    review check_ed6aa9107147_38 e = .confirmed ↔ verified check_ed6aa9107147_38 e :=
  verified_iff check_ed6aa9107147_38 e
example : tests check_ed6aa9107147_38 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第十一条（节选）　轨道交通设施用地由市人民政府依法划拨。
依法办理主体核对
-/
def check_2ed894ca30c5_11 : Rule := ⟨"轨道交通设施用地", "市人民政府", .assigned, "划拨"⟩
theorem rule_2ed894ca30c5_11 (e : Evidence) :
    review check_2ed894ca30c5_11 e = .confirmed ↔ verified check_2ed894ca30c5_11 e :=
  verified_iff check_2ed894ca30c5_11 e
example : tests check_2ed894ca30c5_11 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第十四条（节选）　逾期未开工或者未达到开发建设要求的，由市国土主管部门依法处置。
依法办理主体核对
-/
def check_1be11c7ab170_14 : Rule := ⟨"逾期未开工或者未达到开发建设要求的，", "市国土主管部门", .assigned, "处置"⟩
theorem rule_1be11c7ab170_14 (e : Evidence) :
    review check_1be11c7ab170_14 e = .confirmed ↔ verified check_1be11c7ab170_14 e :=
  verified_iff check_1be11c7ab170_14 e
example : tests check_1be11c7ab170_14 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
