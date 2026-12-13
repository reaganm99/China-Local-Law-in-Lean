import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第十二条（节选）　企业事业单位应当根据专利工作需要建立专利管理制度，
实际情况和需要核对
-/
def check_c70014a067ec_12 : Rule :=
  ⟨"企业事业单位", .duty, .need, "根据专利工作需要", "建立专利管理制度"⟩
theorem rule_c70014a067ec_12 (e : Evidence) :
    review check_c70014a067ec_12 e = .matched ↔ confirmed check_c70014a067ec_12 e :=
  matched_iff check_c70014a067ec_12 e
example : tests check_c70014a067ec_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第十二条（节选）　城市管理、自然资源和规划部门应当根据全域公园城市建设需要，会同有关部门组织编制全域公园城市标准体系和规划实施导则，
实际情况和需要核对
-/
def check_4e77e667146b_12 : Rule :=
  ⟨"城市管理、自然资源和规划部门", .duty, .need, "根据全域公园城市建设需要", "会同有关部门组织编制全域公园城市标准体系和规划实施导则"⟩
theorem rule_4e77e667146b_12 (e : Evidence) :
    review check_4e77e667146b_12 e = .matched ↔ confirmed check_4e77e667146b_12 e :=
  matched_iff check_4e77e667146b_12 e
example : tests check_4e77e667146b_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第四十七条（节选）　市、区县人民政府应当根据各自职责，通过制定规章、规范性文件等措施，
明列依据与办理记录核对
-/
def check_4e77e667146b_47 : Rule :=
  ⟨"市、区县人民政府", .duty, .division, "根据各自职责", "通过制定规章、规范性文件等措施"⟩
theorem rule_4e77e667146b_47 (e : Evidence) :
    review check_4e77e667146b_47 e = .matched ↔ confirmed check_4e77e667146b_47 e :=
  matched_iff check_4e77e667146b_47 e
example : tests check_4e77e667146b_47 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第十六条（节选）　从事城乡建设活动的法人和其他组织，应当根据有关法律、法规和本条例的规定，做好城乡建设档案的管理工作，
明列依据与办理记录核对
-/
def check_acc2d22a4989_16 : Rule :=
  ⟨"从事城乡建设活动的法人和其他组织，", .duty, .rule, "根据有关法律、法规和本条例的规定", "做好城乡建设档案的管理工作"⟩
theorem rule_acc2d22a4989_16 (e : Evidence) :
    review check_acc2d22a4989_16 e = .matched ↔ confirmed check_acc2d22a4989_16 e :=
  matched_iff check_acc2d22a4989_16 e
example : tests check_acc2d22a4989_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第二十六条（节选）　列入城乡建设档案管理机构接收档案范围的工程，城乡建设档案管理机构按照建设工程竣工联合验收的规定对工程档案进行验收。
明列依据与办理记录核对
-/
def check_acc2d22a4989_26 : Rule :=
  ⟨"列入城乡建设档案管理机构接收档案范围的工程，城乡建设档案管理机构", .record, .rule, "按照建设工程竣工联合验收的规定", "对工程档案进行验收"⟩
theorem rule_acc2d22a4989_26 (e : Evidence) :
    review check_acc2d22a4989_26 e = .matched ↔ confirmed check_acc2d22a4989_26 e :=
  matched_iff check_acc2d22a4989_26 e
example : tests check_acc2d22a4989_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第三十一条（节选）　基本农田保护区范围外的其他耕地和土地的保护，按照有关土地管理法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_ec16154cc421_31 : Rule :=
  ⟨"基本农田保护区范围外的其他耕地和土地的保护，", .record, .rule, "按照有关土地管理法律、法规的规定", "执行"⟩
theorem rule_ec16154cc421_31 (e : Evidence) :
    review check_ec16154cc421_31 e = .matched ↔ confirmed check_ec16154cc421_31 e :=
  matched_iff check_ec16154cc421_31 e
example : tests check_ec16154cc421_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第二十九条（节选）　凿井分层取水应当按照相应的技术标准进行永久性分层止水，
明列依据与办理记录核对
-/
def check_dc53312064fc_29 : Rule :=
  ⟨"凿井分层取水", .duty, .standard, "按照相应的技术标准", "进行永久性分层止水"⟩
theorem rule_dc53312064fc_29 (e : Evidence) :
    review check_dc53312064fc_29 e = .matched ↔ confirmed check_dc53312064fc_29 e :=
  matched_iff check_dc53312064fc_29 e
example : tests check_dc53312064fc_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第五条（节选）　水库水体按照国家地表水Ⅲ类水标准实施保护。
明列依据与办理记录核对
-/
def check_8036a5a74981_5 : Rule :=
  ⟨"水库水体", .record, .standard, "按照国家地表水Ⅲ类水标准", "实施保护"⟩
theorem rule_8036a5a74981_5 (e : Evidence) :
    review check_8036a5a74981_5 e = .matched ↔ confirmed check_8036a5a74981_5 e :=
  matched_iff check_8036a5a74981_5 e
example : tests check_8036a5a74981_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第十四条（节选）　市生态环境部门根据水库水质要求，对水库保护范围内的污染源实行重点污染物排放总量控制。
明列依据与办理记录核对
-/
def check_8036a5a74981_14 : Rule :=
  ⟨"市生态环境部门", .record, .requirement, "根据水库水质要求", "对水库保护范围内的污染源实行重点污染物排放总量控制"⟩
theorem rule_8036a5a74981_14 (e : Evidence) :
    review check_8036a5a74981_14 e = .matched ↔ confirmed check_8036a5a74981_14 e :=
  matched_iff check_8036a5a74981_14 e
example : tests check_8036a5a74981_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
