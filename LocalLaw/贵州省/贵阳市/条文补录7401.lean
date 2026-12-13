import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第十二条（节选）　停车场的建设单位应当按照国家、省、市的有关规定，配建、加装电动汽车充电基础设施或者预留建设安装条件，
明列依据与办理记录核对
-/
def check_c803c10c221d_12 : Rule :=
  ⟨"停车场的建设单位", .duty, .rule, "按照国家、省、市的有关规定", "配建、加装电动汽车充电基础设施或者预留建设安装条件"⟩
theorem rule_c803c10c221d_12 (e : Evidence) :
    review check_c803c10c221d_12 e = .matched ↔ confirmed check_c803c10c221d_12 e :=
  matched_iff check_c803c10c221d_12 e
example : tests check_c803c10c221d_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第二十五条（节选）　地下建设用地使用权和地下建（构）筑物的权属登记，按照不动产登记的相关规定办理。
明列依据与办理记录核对
-/
def check_6af9e89ced0c_25 : Rule :=
  ⟨"地下建设用地使用权和地下建（构）筑物的权属登记，", .record, .rule, "按照不动产登记的相关规定", "办理"⟩
theorem rule_6af9e89ced0c_25 (e : Evidence) :
    review check_6af9e89ced0c_25 e = .matched ↔ confirmed check_6af9e89ced0c_25 e :=
  matched_iff check_6af9e89ced0c_25 e
example : tests check_6af9e89ced0c_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第十八条（节选）　新建住宅，建设单位应当按照一户一表、水表出户的要求设计和建设供水设施。
明列依据与办理记录核对
-/
def check_22bbf3183a68_18 : Rule :=
  ⟨"新建住宅，建设单位", .duty, .requirement, "按照一户一表、水表出户的要求", "设计和建设供水设施"⟩
theorem rule_22bbf3183a68_18 (e : Evidence) :
    review check_22bbf3183a68_18 e = .matched ↔ confirmed check_22bbf3183a68_18 e :=
  matched_iff check_22bbf3183a68_18 e
example : tests check_22bbf3183a68_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第十三条（节选）　具体办法按照省人民政府的规定办理。
明列依据与办理记录核对
-/
def check_09ed195d39de_13 : Rule :=
  ⟨"具体办法", .record, .rule, "按照省人民政府的规定", "办理"⟩
theorem rule_09ed195d39de_13 (e : Evidence) :
    review check_09ed195d39de_13 e = .matched ↔ confirmed check_09ed195d39de_13 e :=
  matched_iff check_09ed195d39de_13 e
example : tests check_09ed195d39de_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第十一条（节选）　县级以上精神文明建设指导工作机构可以根据文明城市建设推进工作的实际，听取社会公众意见，
明列依据与可选行为核对
-/
def check_25bb6aea62f4_11 : Rule :=
  ⟨"县级以上精神文明建设指导工作机构", .option, .circumstance, "根据文明城市建设推进工作的实际", "听取社会公众意见"⟩
theorem rule_25bb6aea62f4_11 (e : Evidence) :
    review check_25bb6aea62f4_11 e = .matched ↔ confirmed check_25bb6aea62f4_11 e :=
  matched_iff check_25bb6aea62f4_11 e
example : tests check_25bb6aea62f4_11 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第三十三条（节选）　社区服务管理机构、居（村）民委员会应当根据社区居民的需要，组织开展或者引进市场组织开展日间照顾、居家养老、健康咨询、文体娱乐、托幼和维修等服务，
实际情况和需要核对
-/
def check_9eca3a134421_33 : Rule :=
  ⟨"社区服务管理机构、居（村）民委员会", .duty, .need, "根据社区居民的需要", "组织开展或者引进市场组织开展日间照顾、居家养老、健康咨询、文体娱乐、托幼和维修等服务"⟩
theorem rule_9eca3a134421_33 (e : Evidence) :
    review check_9eca3a134421_33 e = .matched ↔ confirmed check_9eca3a134421_33 e :=
  matched_iff check_9eca3a134421_33 e
example : tests check_9eca3a134421_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第四十二条（节选）　吸纳社区戒毒康复人员就业的企业和其他社会组织，按照规定享受政策性扶持经费、社会保险、申请创业担保贷款等方面的优惠政策。
明列依据与办理记录核对
-/
def check_454554ce01c4_42 : Rule :=
  ⟨"吸纳社区戒毒康复人员就业的企业和其他社会组织，", .record, .rule, "按照规定", "享受政策性扶持经费、社会保险、申请创业担保贷款等方面的优惠政策"⟩
theorem rule_454554ce01c4_42 (e : Evidence) :
    review check_454554ce01c4_42 e = .matched ↔ confirmed check_454554ce01c4_42 e :=
  matched_iff check_454554ce01c4_42 e
example : tests check_454554ce01c4_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第九条（节选）　根据高新区发展需要，市场监管、税务等相关主管部门，
实际情况和需要核对
-/
def check_fbb5fd33cf3d_9 : Rule :=
  ⟨"", .record, .need, "根据高新区发展需要", "市场监管、税务等相关主管部门"⟩
theorem rule_fbb5fd33cf3d_9 (e : Evidence) :
    review check_fbb5fd33cf3d_9 e = .matched ↔ confirmed check_fbb5fd33cf3d_9 e :=
  matched_iff check_fbb5fd33cf3d_9 e
example : tests check_fbb5fd33cf3d_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
