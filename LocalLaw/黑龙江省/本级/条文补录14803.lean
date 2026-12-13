import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第十条（节选）　国道、省道的建设由省人民政府统筹负责，建设资金按财政事权和支出责任划分有关规定执行。
明列依据与办理记录核对
-/
def check_847340ced319_10 : Rule :=
  ⟨"国道、省道的建设由省人民政府统筹负责，建设资金", .record, .rule, "按财政事权和支出责任划分有关规定", "执行"⟩
theorem rule_847340ced319_10 (e : Evidence) :
    review check_847340ced319_10 e = .matched ↔ confirmed check_847340ced319_10 e :=
  matched_iff check_847340ced319_10 e
example : tests check_847340ced319_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第十二条（节选）　乡镇企业应当按照国家有关规定，建立健全内部财务会计管理制度和统计制度，
明列依据与办理记录核对
-/
def check_be3312706a53_12 : Rule :=
  ⟨"乡镇企业", .duty, .rule, "按照国家有关规定", "建立健全内部财务会计管理制度和统计制度"⟩
theorem rule_be3312706a53_12 (e : Evidence) :
    review check_be3312706a53_12 e = .matched ↔ confirmed check_be3312706a53_12 e :=
  matched_iff check_be3312706a53_12 e
example : tests check_be3312706a53_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第二十条（节选）　根据教育事业发展需要，扩大师范院校和教师进修院校的建设规模，
实际情况和需要核对
-/
def check_32b7abce4e02_20 : Rule :=
  ⟨"", .record, .need, "根据教育事业发展需要", "扩大师范院校和教师进修院校的建设规模"⟩
theorem rule_32b7abce4e02_20 (e : Evidence) :
    review check_32b7abce4e02_20 e = .matched ↔ confirmed check_32b7abce4e02_20 e :=
  matched_iff check_32b7abce4e02_20 e
example : tests check_32b7abce4e02_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第四十五条（节选）　本条例如有与国家规定相抵触时，按国家规定执行。
明列依据与办理记录核对
-/
def check_32b7abce4e02_45 : Rule :=
  ⟨"本条例如有与国家规定相抵触时，", .record, .rule, "按国家规定", "执行"⟩
theorem rule_32b7abce4e02_45 (e : Evidence) :
    review check_32b7abce4e02_45 e = .matched ↔ confirmed check_32b7abce4e02_45 e :=
  matched_iff check_32b7abce4e02_45 e
example : tests check_32b7abce4e02_45 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第九条（节选）　台湾同胞投资企业的审批，按国家有关规定办理。
明列依据与办理记录核对
-/
def check_8c060a090c18_9 : Rule :=
  ⟨"台湾同胞投资企业的审批，", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_8c060a090c18_9 (e : Evidence) :
    review check_8c060a090c18_9 e = .matched ↔ confirmed check_8c060a090c18_9 e :=
  matched_iff check_8c060a090c18_9 e
example : tests check_8c060a090c18_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第十二条（节选）　教师资格的申请、考试等实施办法，按有关规定执行。
明列依据与办理记录核对
-/
def check_34ed1c097421_12 : Rule :=
  ⟨"教师资格的申请、考试等实施办法，", .record, .rule, "按有关规定", "执行"⟩
theorem rule_34ed1c097421_12 (e : Evidence) :
    review check_34ed1c097421_12 e = .matched ↔ confirmed check_34ed1c097421_12 e :=
  matched_iff check_34ed1c097421_12 e
example : tests check_34ed1c097421_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第十六条（节选）　按照国家有关规定，全省逐步实行教师聘任制度。
明列依据与办理记录核对
-/
def check_34ed1c097421_16 : Rule :=
  ⟨"", .record, .rule, "按照国家有关规定", "全省逐步实行教师聘任制度"⟩
theorem rule_34ed1c097421_16 (e : Evidence) :
    review check_34ed1c097421_16 e = .matched ↔ confirmed check_34ed1c097421_16 e :=
  matched_iff check_34ed1c097421_16 e
example : tests check_34ed1c097421_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第二十四条（节选）　教师的各种津贴，按有关规定执行。
明列依据与办理记录核对
-/
def check_34ed1c097421_24 : Rule :=
  ⟨"教师的各种津贴，", .record, .rule, "按有关规定", "执行"⟩
theorem rule_34ed1c097421_24 (e : Evidence) :
    review check_34ed1c097421_24 e = .matched ↔ confirmed check_34ed1c097421_24 e :=
  matched_iff check_34ed1c097421_24 e
example : tests check_34ed1c097421_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第二十八条（节选）　从事教育教学工作男满三十年、女满二十五年的教师，按省有关规定，退休后享受工资百分之百的退休金待遇。
明列依据与办理记录核对
-/
def check_34ed1c097421_28 : Rule :=
  ⟨"从事教育教学工作男满三十年、女满二十五年的教师，", .record, .rule, "按省有关规定", "退休后享受工资百分之百的退休金待遇"⟩
theorem rule_34ed1c097421_28 (e : Evidence) :
    review check_34ed1c097421_28 e = .matched ↔ confirmed check_34ed1c097421_28 e :=
  matched_iff check_34ed1c097421_28 e
example : tests check_34ed1c097421_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第二十二条（节选）　考古发掘用地，按国家和省的有关规定办理，
明列依据与办理记录核对
-/
def check_68dcd8146f67_22 : Rule :=
  ⟨"考古发掘用地，", .record, .rule, "按国家和省的有关规定", "办理"⟩
theorem rule_68dcd8146f67_22 (e : Evidence) :
    review check_68dcd8146f67_22 e = .matched ↔ confirmed check_68dcd8146f67_22 e :=
  matched_iff check_68dcd8146f67_22 e
example : tests check_68dcd8146f67_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第二十三条（节选）　外国团体或个人来本省进行考古调查、发掘工作，按国家有关规定办理；
明列依据与办理记录核对
-/
def check_68dcd8146f67_23 : Rule :=
  ⟨"外国团体或个人来本省进行考古调查、发掘工作，", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_68dcd8146f67_23 (e : Evidence) :
    review check_68dcd8146f67_23 e = .matched ↔ confirmed check_68dcd8146f67_23 e :=
  matched_iff check_68dcd8146f67_23 e
example : tests check_68dcd8146f67_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第三十七条（节选）　本条例与国家法律、法规有抵触时，按国家规定执行。
明列依据与办理记录核对
-/
def check_8d80eb2d91e9_37 : Rule :=
  ⟨"本条例与国家法律、法规有抵触时，", .record, .rule, "按国家规定", "执行"⟩
theorem rule_8d80eb2d91e9_37 (e : Evidence) :
    review check_8d80eb2d91e9_37 e = .matched ↔ confirmed check_8d80eb2d91e9_37 e :=
  matched_iff check_8d80eb2d91e9_37 e
example : tests check_8d80eb2d91e9_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第二十八条（节选）　按国家有关规定实行就业准入制度。
明列依据与办理记录核对
-/
def check_98b9df1fa250_28 : Rule :=
  ⟨"", .record, .rule, "按国家有关规定", "实行就业准入制度"⟩
theorem rule_98b9df1fa250_28 (e : Evidence) :
    review check_98b9df1fa250_28 e = .matched ↔ confirmed check_98b9df1fa250_28 e :=
  matched_iff check_98b9df1fa250_28 e
example : tests check_98b9df1fa250_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
