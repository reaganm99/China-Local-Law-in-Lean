import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第十条（节选）　鉴定机构、鉴定人应当依法进行登记或者备案登记。
依法履行事项核对
-/
def check_bd4bf52e716e_10 : Rule := ⟨"", "鉴定机构、鉴定人", .duty, "进行登记或者备案登记"⟩
theorem rule_bd4bf52e716e_10 (e : Evidence) :
    review check_bd4bf52e716e_10 e = .confirmed ↔ verified check_bd4bf52e716e_10 e :=
  verified_iff check_bd4bf52e716e_10 e
example : tests check_bd4bf52e716e_10 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第九条（节选）　学生父母或者其他监护人应当依法履行监护义务，加强对学生的安全教育，配合学校做好学生的安全教育、管理和保护工作。
依法履行事项核对
-/
def check_343cf70ce6f5_9 : Rule := ⟨"", "学生父母或者其他监护人", .duty, "履行监护义务，加强对学生的安全教育，配合学校做好学生的安全教育、管理和保护工作"⟩
theorem rule_343cf70ce6f5_9 (e : Evidence) :
    review check_343cf70ce6f5_9 e = .confirmed ↔ verified check_343cf70ce6f5_9 e :=
  verified_iff check_343cf70ce6f5_9 e
example : tests check_343cf70ce6f5_9 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第四十五条（节选）　执法检查中发现的涉嫌违法问题，统一交由有关机关依法处理。
依法办理主体核对
-/
def check_2f9819b82902_45 : Rule := ⟨"执法检查中发现的涉嫌违法问题，统一交", "有关机关", .assigned, "处理"⟩
theorem rule_2f9819b82902_45 (e : Evidence) :
    review check_2f9819b82902_45 e = .confirmed ↔ verified check_2f9819b82902_45 e :=
  verified_iff check_2f9819b82902_45 e
example : tests check_2f9819b82902_45 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第十四条（节选）　语言文字工作主管部门和其他有关部门及其工作人员应当依法履行职责；
依法履行事项核对
-/
def check_0473f72108c5_14 : Rule := ⟨"", "语言文字工作主管部门和其他有关部门及其工作人员", .duty, "履行职责"⟩
theorem rule_0473f72108c5_14 (e : Evidence) :
    review check_0473f72108c5_14 e = .confirmed ↔ verified check_0473f72108c5_14 e :=
  verified_iff check_0473f72108c5_14 e
example : tests check_0473f72108c5_14 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第四条（节选）　国家机关、企业事业单位和其他社会组织举办的学校和教育机构的教师，由其主管部门依法履行管理职责。
依法办理主体核对
-/
def check_1f943f699e04_4 : Rule := ⟨"国家机关、企业事业单位和其他社会组织举办的学校和教育机构的教师，", "其主管部门", .assigned, "履行管理职责"⟩
theorem rule_1f943f699e04_4 (e : Evidence) :
    review check_1f943f699e04_4 e = .confirmed ↔ verified check_1f943f699e04_4 e :=
  verified_iff check_1f943f699e04_4 e
example : tests check_1f943f699e04_4 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第十九条（节选）　逾期不改建、扩建或者拆除的，由县以上水行政主管部门依法采取处置措施，所需费用由工程产权单位承担。
依法办理主体核对
-/
def check_74cae7631d21_19 : Rule := ⟨"逾期不改建、扩建或者拆除的，", "县以上水行政主管部门", .assigned, "采取处置措施，所需费用由工程产权单位承担"⟩
theorem rule_74cae7631d21_19 (e : Evidence) :
    review check_74cae7631d21_19 e = .confirmed ↔ verified check_74cae7631d21_19 e :=
  verified_iff check_74cae7631d21_19 e
example : tests check_74cae7631d21_19 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第三十六条（节选）　对以志愿服务名义进行营利性活动的组织和个人，由民政、市场监督管理等有关部门依法查处。
依法办理主体核对
-/
def check_64cbf5323ab4_36 : Rule := ⟨"对以志愿服务名义进行营利性活动的组织和个人，", "民政、市场监督管理等有关部门", .assigned, "查处"⟩
theorem rule_64cbf5323ab4_36 (e : Evidence) :
    review check_64cbf5323ab4_36 e = .confirmed ↔ verified check_64cbf5323ab4_36 e :=
  verified_iff check_64cbf5323ab4_36 e
example : tests check_64cbf5323ab4_36 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第七条（节选）　水文基础设施建设用地属于公益性事业建设用地的，由县以上人民政府及有关部门依法划拨。
依法办理主体核对
-/
def check_5448d1d67fce_7 : Rule := ⟨"水文基础设施建设用地属于公益性事业建设用地的，", "县以上人民政府及有关部门", .assigned, "划拨"⟩
theorem rule_5448d1d67fce_7 (e : Evidence) :
    review check_5448d1d67fce_7 e = .confirmed ↔ verified check_5448d1d67fce_7 e :=
  verified_iff check_5448d1d67fce_7 e
example : tests check_5448d1d67fce_7 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第七条（节选）　朝阳市人民政府应当依法在牛河梁遗址保护范围和建设控制地带设置保护标志和界桩。
依法履行事项核对
-/
def check_0d324779ffc9_7 : Rule := ⟨"", "朝阳市人民政府", .duty, "在牛河梁遗址保护范围和建设控制地带设置保护标志和界桩"⟩
theorem rule_0d324779ffc9_7 (e : Evidence) :
    review check_0d324779ffc9_7 e = .confirmed ↔ verified check_0d324779ffc9_7 e :=
  verified_iff check_0d324779ffc9_7 e
example : tests check_0d324779ffc9_7 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第三十九条（节选）　造成严重后果的，责令停业整顿或者由原发证部门依法吊销许可证。
依法办理主体核对
-/
def check_95a90ad40c50_39 : Rule := ⟨"造成严重后果的，责令停业整顿或者", "原发证部门", .assigned, "吊销许可证"⟩
theorem rule_95a90ad40c50_39 (e : Evidence) :
    review check_95a90ad40c50_39 e = .confirmed ↔ verified check_95a90ad40c50_39 e :=
  verified_iff check_95a90ad40c50_39 e
example : tests check_95a90ad40c50_39 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第四十条（节选）　情节严重的，由原发证部门依法吊销许可证。
依法办理主体核对
-/
def check_95a90ad40c50_40 : Rule := ⟨"情节严重的，", "原发证部门", .assigned, "吊销许可证"⟩
theorem rule_95a90ad40c50_40 (e : Evidence) :
    review check_95a90ad40c50_40 e = .confirmed ↔ verified check_95a90ad40c50_40 e :=
  verified_iff check_95a90ad40c50_40 e
example : tests check_95a90ad40c50_40 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第三十五条（节选）　情节特别严重的，由县级以上人民政府市场监督管理部门依法吊销营业执照。
依法办理主体核对
-/
def check_4aae65160395_35 : Rule := ⟨"情节特别严重的，", "县级以上人民政府市场监督管理部门", .assigned, "吊销营业执照"⟩
theorem rule_4aae65160395_35 (e : Evidence) :
    review check_4aae65160395_35 e = .confirmed ↔ verified check_4aae65160395_35 e :=
  verified_iff check_4aae65160395_35 e
example : tests check_4aae65160395_35 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
