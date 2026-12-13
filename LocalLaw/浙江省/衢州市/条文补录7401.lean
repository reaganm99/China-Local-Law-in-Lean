import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第二十三条（节选）　乡（镇）人大主席团、人大街道工委可以根据人大代表联络站工作需要，向高校、科研机构、律师事务所等第三方机构购买服务。
明列依据与可选行为核对
-/
def check_599152f2ac93_23 : Rule :=
  ⟨"乡（镇）人大主席团、人大街道工委", .option, .need, "根据人大代表联络站工作需要", "向高校、科研机构、律师事务所等第三方机构购买服务"⟩
theorem rule_599152f2ac93_23 (e : Evidence) :
    review check_599152f2ac93_23 e = .matched ↔ confirmed check_599152f2ac93_23 e :=
  matched_iff check_599152f2ac93_23 e
example : tests check_599152f2ac93_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第十八条（节选）　市人民政府在信安湖内依法划定水利、航运枢纽工程管理范围，交由运行管理单位按照相关技术规范要求进行管理。
明列依据与办理记录核对
-/
def check_13b9d075f0b8_18 : Rule :=
  ⟨"市人民政府在信安湖内依法划定水利、航运枢纽工程管理范围，交由运行管理单位", .record, .requirement, "按照相关技术规范要求", "进行管理"⟩
theorem rule_13b9d075f0b8_18 (e : Evidence) :
    review check_13b9d075f0b8_18 e = .matched ↔ confirmed check_13b9d075f0b8_18 e :=
  matched_iff check_13b9d075f0b8_18 e
example : tests check_13b9d075f0b8_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第三十三条（节选）　住房和城乡建设、自然资源和规划等主管部门应当根据城市品牌建设的需要，在相关公共建筑、公共场所、交通设施等的规划和设计中融入南孔文化元素。
实际情况和需要核对
-/
def check_a7216d840af1_33 : Rule :=
  ⟨"住房和城乡建设、自然资源和规划等主管部门", .duty, .need, "根据城市品牌建设的需要", "在相关公共建筑、公共场所、交通设施等的规划和设计中融入南孔文化元素"⟩
theorem rule_a7216d840af1_33 (e : Evidence) :
    review check_a7216d840af1_33 e = .matched ↔ confirmed check_a7216d840af1_33 e :=
  matched_iff check_a7216d840af1_33 e
example : tests check_a7216d840af1_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第五条（节选）　发展改革、财政、自然资源和规划、生态环境、交通运输、水利、农业农村、商务、文化旅游、卫生健康、体育、综合行政执法、大数据发展管理等部门按照各自职责，做好国际花园城市促进相关工作。
明列依据与办理记录核对
-/
def check_6479b605db2b_5 : Rule :=
  ⟨"发展改革、财政、自然资源和规划、生态环境、交通运输、水利、农业农村、商务、文化旅游、卫生健康、体育、综合行政执法、大数据发展管理等部门", .record, .division, "按照各自职责", "做好国际花园城市促进相关工作"⟩
theorem rule_6479b605db2b_5 (e : Evidence) :
    review check_6479b605db2b_5 e = .matched ↔ confirmed check_6479b605db2b_5 e :=
  matched_iff check_6479b605db2b_5 e
example : tests check_6479b605db2b_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
