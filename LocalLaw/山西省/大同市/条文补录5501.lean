import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第四十三条（节选）　法律、法规已有规定的，由有关部门依法处理。
依法办理主体核对
-/
def check_200a2db448db_43 : Rule := ⟨"法律、法规已有规定的，", "有关部门", .assigned, "处理"⟩
theorem rule_200a2db448db_43 (e : Evidence) :
    review check_200a2db448db_43 e = .confirmed ↔ verified check_200a2db448db_43 e :=
  verified_iff check_200a2db448db_43 e
example : tests check_200a2db448db_43 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第八条（节选）　（四）常务委员会应当依法监督的其他部门和人员。
依法履行事项核对
-/
def check_d204bd00ac2f_8 : Rule := ⟨"", "（四）常务委员会", .duty, "监督的其他部门和人员"⟩
theorem rule_d204bd00ac2f_8 (e : Evidence) :
    review check_d204bd00ac2f_8 e = .confirmed ↔ verified check_d204bd00ac2f_8 e :=
  verified_iff check_d204bd00ac2f_8 e
example : tests check_d204bd00ac2f_8 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第五十六条（节选）　（四）经专家论证、征求利害关系人的意见后，城乡规划主管部门应当依法提出容积率调整建议并附论证、公示（听证）等相关材料报城市、县人民政府批准；
依法履行事项核对
-/
def check_f61218c63b89_56 : Rule := ⟨"（四）经专家论证、征求利害关系人的意见后，", "城乡规划主管部门", .duty, "提出容积率调整建议并附论证、公示（听证）等相关材料报城市、县人民政府批准"⟩
theorem rule_f61218c63b89_56 (e : Evidence) :
    review check_f61218c63b89_56 e = .confirmed ↔ verified check_f61218c63b89_56 e :=
  verified_iff check_f61218c63b89_56 e
example : tests check_f61218c63b89_56 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第三十五条（节选）　不能改造或者逾期不改造的项目，由住房城乡建设主管部门依法予以处罚。
依法办理主体核对
-/
def check_f8c9cf8043e2_35 : Rule := ⟨"不能改造或者逾期不改造的项目，", "住房城乡建设主管部门", .assigned, "予以处罚"⟩
theorem rule_f8c9cf8043e2_35 (e : Evidence) :
    review check_f8c9cf8043e2_35 e = .confirmed ↔ verified check_f8c9cf8043e2_35 e :=
  verified_iff check_f8c9cf8043e2_35 e
example : tests check_f8c9cf8043e2_35 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第二十一条（节选）　规划和自然资源、住房和城乡建设、城市管理、水务、生态环境、能源、园林、民政、农业农村等部门应当依法制止城乡建设和管理中的不文明行为，及时查处破坏市容环境、违法建设、损坏公共设施、损毁绿地、污染生态环境、影响河道整洁等违法行为。
依法履行事项核对
-/
def check_bfb042dda410_21 : Rule := ⟨"", "规划和自然资源、住房和城乡建设、城市管理、水务、生态环境、能源、园林、民政、农业农村等部门", .duty, "制止城乡建设和管理中的不文明行为，及时查处破坏市容环境、违法建设、损坏公共设施、损毁绿地、污染生态环境、影响河道整洁等违法行为"⟩
theorem rule_bfb042dda410_21 (e : Evidence) :
    review check_bfb042dda410_21 e = .confirmed ↔ verified check_bfb042dda410_21 e :=
  verified_iff check_bfb042dda410_21 e
example : tests check_bfb042dda410_21 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第十六条（节选）　违反本办法，属于违反工商行政、物价、城市规划、土地、卫生等管理方面的法律、法规和规章的，由有关主管部门依法处理。
依法办理主体核对
-/
def check_4282971dfe6b_16 : Rule := ⟨"违反本办法，属于违反工商行政、物价、城市规划、土地、卫生等管理方面的法律、法规和规章的，", "有关主管部门", .assigned, "处理"⟩
theorem rule_4282971dfe6b_16 (e : Evidence) :
    review check_4282971dfe6b_16 e = .confirmed ↔ verified check_4282971dfe6b_16 e :=
  verified_iff check_4282971dfe6b_16 e
example : tests check_4282971dfe6b_16 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第四十四条（节选）　违反本办法规定，煤炭矿山企业和经营企业在特殊、稀缺煤种和配焦煤、优质动力煤产品中掺杂掺假、以次充好的，由市场监督管理部门依法处罚。
依法办理主体核对
-/
def check_a58592d3c24a_44 : Rule := ⟨"违反本办法规定，煤炭矿山企业和经营企业在特殊、稀缺煤种和配焦煤、优质动力煤产品中掺杂掺假、以次充好的，", "市场监督管理部门", .assigned, "处罚"⟩
theorem rule_a58592d3c24a_44 (e : Evidence) :
    review check_a58592d3c24a_44 e = .confirmed ↔ verified check_a58592d3c24a_44 e :=
  verified_iff check_a58592d3c24a_44 e
example : tests check_a58592d3c24a_44 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
