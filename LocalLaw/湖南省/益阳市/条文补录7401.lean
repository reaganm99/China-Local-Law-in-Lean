import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第五条（节选）　其他相关行政主管部门，按照各自职责，依法做好安化黑茶文化遗产的保护、保存工作。
明列依据与办理记录核对
-/
def check_7b9782f5cf34_5 : Rule :=
  ⟨"其他相关行政主管部门，", .record, .division, "按照各自职责", "依法做好安化黑茶文化遗产的保护、保存工作"⟩
theorem rule_7b9782f5cf34_5 (e : Evidence) :
    review check_7b9782f5cf34_5 e = .matched ↔ confirmed check_7b9782f5cf34_5 e :=
  matched_iff check_7b9782f5cf34_5 e
example : tests check_7b9782f5cf34_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第四十四条（节选）　折算比例按照湖南省人民政府的规定实施。
明列依据与办理记录核对
-/
def check_dde632f7bb66_44 : Rule :=
  ⟨"折算比例", .record, .rule, "按照湖南省人民政府的规定", "实施"⟩
theorem rule_dde632f7bb66_44 (e : Evidence) :
    review check_dde632f7bb66_44 e = .matched ↔ confirmed check_dde632f7bb66_44 e :=
  matched_iff check_dde632f7bb66_44 e
example : tests check_dde632f7bb66_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第二十九条（节选）　市、资江流域县（区）人民政府林业主管部门应当根据资江流域生态环境功能需要，以安化县雪峰湖、桃江县羞女湖等国家湿地公园为重点组织开展生态湿地保护与修复，
实际情况和需要核对
-/
def check_3903067399c5_29 : Rule :=
  ⟨"市、资江流域县（区）人民政府林业主管部门", .duty, .need, "根据资江流域生态环境功能需要", "以安化县雪峰湖、桃江县羞女湖等国家湿地公园为重点组织开展生态湿地保护与修复"⟩
theorem rule_3903067399c5_29 (e : Evidence) :
    review check_3903067399c5_29 e = .matched ↔ confirmed check_3903067399c5_29 e :=
  matched_iff check_3903067399c5_29 e
example : tests check_3903067399c5_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第四十三条（节选）　市人民政府与邵阳市、娄底市人民政府依据国家、省关于流域生态保护补偿有关规定，采取签订协议等方式建立资江流域横向生态保护补偿长效机制，
明列依据与办理记录核对
-/
def check_3903067399c5_43 : Rule :=
  ⟨"市人民政府与邵阳市、娄底市人民政府", .record, .rule, "依据国家、省关于流域生态保护补偿有关规定", "采取签订协议等方式建立资江流域横向生态保护补偿长效机制"⟩
theorem rule_3903067399c5_43 (e : Evidence) :
    review check_3903067399c5_43 e = .matched ↔ confirmed check_3903067399c5_43 e :=
  matched_iff check_3903067399c5_43 e
example : tests check_3903067399c5_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
