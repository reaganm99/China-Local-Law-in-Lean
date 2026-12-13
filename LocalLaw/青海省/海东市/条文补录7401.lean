import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第十三条（节选）　市、县（区）人民政府交通运输主管部门根据乡村旅游发展需要，开通连接景区村镇和乡村旅游聚集地的客运专线，
实际情况和需要核对
-/
def check_63da0db82e1a_13 : Rule :=
  ⟨"市、县（区）人民政府交通运输主管部门", .record, .need, "根据乡村旅游发展需要", "开通连接景区村镇和乡村旅游聚集地的客运专线"⟩
theorem rule_63da0db82e1a_13 (e : Evidence) :
    review check_63da0db82e1a_13 e = .matched ↔ confirmed check_63da0db82e1a_13 e :=
  matched_iff check_63da0db82e1a_13 e
example : tests check_63da0db82e1a_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第七条（节选）　市、县（区）平安建设组织协调机构根据工作需要，确定平安建设成员单位。
实际情况和需要核对
-/
def check_f044ec505346_7 : Rule :=
  ⟨"市、县（区）平安建设组织协调机构", .record, .need, "根据工作需要", "确定平安建设成员单位"⟩
theorem rule_f044ec505346_7 (e : Evidence) :
    review check_f044ec505346_7 e = .matched ↔ confirmed check_f044ec505346_7 e :=
  matched_iff check_f044ec505346_7 e
example : tests check_f044ec505346_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第九条（节选）　市、县（区）人民政府对在开展爱国卫生工作中做出显著贡献的组织和个人，按照有关规定予以表彰和奖励。
明列依据与办理记录核对
-/
def check_872408d1a3ee_9 : Rule :=
  ⟨"市、县（区）人民政府对在开展爱国卫生工作中做出显著贡献的组织和个人，", .record, .rule, "按照有关规定", "予以表彰和奖励"⟩
theorem rule_872408d1a3ee_9 (e : Evidence) :
    review check_872408d1a3ee_9 e = .matched ↔ confirmed check_872408d1a3ee_9 e :=
  matched_iff check_872408d1a3ee_9 e
example : tests check_872408d1a3ee_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第八条（节选）　市、县（区）农业农村、民族宗教、司法行政、财政、自然资源和规划等行政部门，按照各自职责组织实施移风易俗的相关工作。
明列依据与办理记录核对
-/
def check_80f7b6d93112_8 : Rule :=
  ⟨"市、县（区）农业农村、民族宗教、司法行政、财政、自然资源和规划等行政部门，", .record, .division, "按照各自职责", "组织实施移风易俗的相关工作"⟩
theorem rule_80f7b6d93112_8 (e : Evidence) :
    review check_80f7b6d93112_8 e = .matched ↔ confirmed check_80f7b6d93112_8 e :=
  matched_iff check_80f7b6d93112_8 e
example : tests check_80f7b6d93112_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第二十四条（节选）　宗教习俗中的舍散或者布施依照有关规定执行。
明列依据与办理记录核对
-/
def check_80f7b6d93112_24 : Rule :=
  ⟨"宗教习俗中的舍散或者布施", .record, .rule, "依照有关规定", "执行"⟩
theorem rule_80f7b6d93112_24 (e : Evidence) :
    review check_80f7b6d93112_24 e = .matched ↔ confirmed check_80f7b6d93112_24 e :=
  matched_iff check_80f7b6d93112_24 e
example : tests check_80f7b6d93112_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
