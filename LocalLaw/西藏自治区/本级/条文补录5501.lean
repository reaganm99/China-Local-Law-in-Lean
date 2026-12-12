import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第六条（节选）　代表所在单位应当依法为代表提出建议、批评和意见提供保障。
依法履行事项核对
-/
def check_845ea936d5af_6 : Rule := ⟨"", "代表所在单位", .duty, "为代表提出建议、批评和意见提供保障"⟩
theorem rule_845ea936d5af_6 (e : Evidence) :
    review check_845ea936d5af_6 e = .confirmed ↔ verified check_845ea936d5af_6 e :=
  verified_iff check_845ea936d5af_6 e
example : tests check_845ea936d5af_6 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第六十三条（节选）　公民、法人和其他社会组织有权依法对国家生态文明高地建设工作提出建议批评，对国家机关及其工作人员在国家生态文明高地建设工作中的违法失职行为提出申诉、控告和检举，对妨碍或者破坏国家生态文明高地建设的违法行为进行制止和举报。
依法行权事项核对
-/
def check_a6481f2fc140_63 : Rule := ⟨"", "公民、法人和其他社会组织", .right, "对国家生态文明高地建设工作提出建议批评，对国家机关及其工作人员在国家生态文明高地建设工作中的违法失职行为提出申诉、控告和检举，对妨碍或者破坏国家生态文明高地建设的违法行为进行制止和举报"⟩
theorem rule_a6481f2fc140_63 (e : Evidence) :
    review check_a6481f2fc140_63 e = .confirmed ↔ verified check_a6481f2fc140_63 e :=
  verified_iff check_a6481f2fc140_63 e
example : tests check_a6481f2fc140_63 =
    [.confirmed, .deviation, .pending, .unexercisedRight, .unexercisedRight, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第二十六条（节选）　对有经济困难需要法律援助或者司法救助的妇女，法律援助机构或者人民法院应当依法为其提供法律援助或者司法救助。
依法履行事项核对
-/
def check_c06d4353a3e2_26 : Rule := ⟨"对有经济困难需要法律援助或者司法救助的妇女，", "法律援助机构或者人民法院", .duty, "为其提供法律援助或者司法救助"⟩
theorem rule_c06d4353a3e2_26 (e : Evidence) :
    review check_c06d4353a3e2_26 e = .confirmed ↔ verified check_c06d4353a3e2_26 e :=
  verified_iff check_c06d4353a3e2_26 e
example : tests check_c06d4353a3e2_26 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第四十五条（节选）　违反本办法第十五条第二款、第十六条第二款、第二十一条、第二十二条第一款、第二十三条第二款规定的，由其行政主管部门依法责令其改正。
依法办理主体核对
-/
def check_c06d4353a3e2_45 : Rule := ⟨"违反本办法第十五条第二款、第十六条第二款、第二十一条、第二十二条第一款、第二十三条第二款规定的，", "其行政主管部门", .assigned, "责令其改正"⟩
theorem rule_c06d4353a3e2_45 (e : Evidence) :
    review check_c06d4353a3e2_45 e = .confirmed ↔ verified check_c06d4353a3e2_45 e :=
  verified_iff check_c06d4353a3e2_45 e
example : tests check_c06d4353a3e2_45 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第三十三条（节选）　财政拨款的机关、事业单位的工会经费，由财政部门依法足额列入年度预算。
依法办理主体核对
-/
def check_6b3e1c481ee2_33 : Rule := ⟨"财政拨款的机关、事业单位的工会经费，", "财政部门", .assigned, "足额列入年度预算"⟩
theorem rule_6b3e1c481ee2_33 (e : Evidence) :
    review check_6b3e1c481ee2_33 e = .confirmed ↔ verified check_6b3e1c481ee2_33 e :=
  verified_iff check_6b3e1c481ee2_33 e
example : tests check_6b3e1c481ee2_33 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第五十九条（节选）　有关部门或者单位应当依法查处，并予以答复。
依法履行事项核对
-/
def check_1dfd55235607_59 : Rule := ⟨"", "有关部门或者单位", .duty, "查处，并予以答复"⟩
theorem rule_1dfd55235607_59 (e : Evidence) :
    review check_1dfd55235607_59 e = .confirmed ↔ verified check_1dfd55235607_59 e :=
  verified_iff check_1dfd55235607_59 e
example : tests check_1dfd55235607_59 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第二十二条（节选）　水土保持方案经批准后，生产建设项目地点、规模、水土保持措施等发生重大变化的，生产建设单位应当依法补充或者修改水土保持方案，报原审批部门批准。
依法履行事项核对
-/
def check_e236ca883642_22 : Rule := ⟨"水土保持方案经批准后，生产建设项目地点、规模、水土保持措施等发生重大变化的，", "生产建设单位", .duty, "补充或者修改水土保持方案，报原审批部门批准"⟩
theorem rule_e236ca883642_22 (e : Evidence) :
    review check_e236ca883642_22 e = .confirmed ↔ verified check_e236ca883642_22 e :=
  verified_iff check_e236ca883642_22 e
example : tests check_e236ca883642_22 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第九条（节选）　老年人有权依法通过遗嘱、遗赠和扶养协议等形式，处理自己的合法财产。
依法行权事项核对
-/
def check_d526e8aaf9ea_9 : Rule := ⟨"", "老年人", .right, "通过遗嘱、遗赠和扶养协议等形式，处理自己的合法财产"⟩
theorem rule_d526e8aaf9ea_9 (e : Evidence) :
    review check_d526e8aaf9ea_9 e = .confirmed ↔ verified check_d526e8aaf9ea_9 e :=
  verified_iff check_d526e8aaf9ea_9 e
example : tests check_d526e8aaf9ea_9 =
    [.confirmed, .deviation, .pending, .unexercisedRight, .unexercisedRight, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第四十八条（节选）　赔偿义务人应当依法配合生态环境损害调查、鉴定评估等工作，履行生态环境损害修复、支付赔偿金和相关费用等责任。
依法履行事项核对
-/
def check_ded72bf6e466_48 : Rule := ⟨"", "赔偿义务人", .duty, "配合生态环境损害调查、鉴定评估等工作，履行生态环境损害修复、支付赔偿金和相关费用等责任"⟩
theorem rule_ded72bf6e466_48 (e : Evidence) :
    review check_ded72bf6e466_48 e = .confirmed ↔ verified check_ded72bf6e466_48 e :=
  verified_iff check_ded72bf6e466_48 e
example : tests check_ded72bf6e466_48 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
