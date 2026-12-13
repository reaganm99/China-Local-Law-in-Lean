import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第七十八条（节选）　违反本条例规定，物业服务人挪用、侵占属于业主共有的经营收益的，由市、县级物业行政主管部门责令退还，
责令改正事项核对
-/
def check_e2ed5c52b1e0_78 : Rule :=
  ⟨"违反本条例规定，物业服务人挪用、侵占属于业主共有的经营收益的", "市、县级物业行政主管部门", "退还", .unspecified⟩
theorem rule_e2ed5c52b1e0_78 (e : Evidence) :
    review check_e2ed5c52b1e0_78 e = .matched ↔ confirmed check_e2ed5c52b1e0_78 e :=
  matched_iff check_e2ed5c52b1e0_78 e
example : tests check_e2ed5c52b1e0_78 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第六十九条（节选）　公共管理和服务机构及其工作人员未按照规定履行公共数据安全保护义务的，由有关部门责令限期改正；
责令限期改正事项核对
-/
def check_c60da1b0126d_69 : Rule :=
  ⟨"公共管理和服务机构及其工作人员未按照规定履行公共数据安全保护义务的", "有关部门", "改正", .deadline⟩
theorem rule_c60da1b0126d_69 (e : Evidence) :
    review check_c60da1b0126d_69 e = .matched ↔ confirmed check_c60da1b0126d_69 e :=
  matched_iff check_c60da1b0126d_69 e
example : tests check_c60da1b0126d_69 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第三十九条（节选）　违反本条例规定，未经依法登记从事司法鉴定业务的，由省或市（地）司法行政部门责令停止违法活动，
责令停止事项核对
-/
def check_a7757cac9279_39 : Rule :=
  ⟨"违反本条例规定，未经依法登记从事司法鉴定业务的", "省或市（地）司法行政部门", "停止违法活动", .unspecified⟩
theorem rule_a7757cac9279_39 (e : Evidence) :
    review check_a7757cac9279_39 e = .matched ↔ confirmed check_a7757cac9279_39 e :=
  matched_iff check_a7757cac9279_39 e
example : tests check_a7757cac9279_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第四十三条（节选）　违反本条例规定，克扣、截留、挪用哲学社会科学普及经费以及捐赠的财产的，由有关主管部门责令限期归还；
责令限期改正事项核对
-/
def check_0f36afe8b8b3_43 : Rule :=
  ⟨"违反本条例规定，克扣、截留、挪用哲学社会科学普及经费以及捐赠的财产的", "有关主管部门", "归还", .deadline⟩
theorem rule_0f36afe8b8b3_43 (e : Evidence) :
    review check_0f36afe8b8b3_43 e = .matched ↔ confirmed check_0f36afe8b8b3_43 e :=
  matched_iff check_0f36afe8b8b3_43 e
example : tests check_0f36afe8b8b3_43 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第四十四条（节选）　各级人民政府、有关主管部门及其工作人员未履行哲学社会科学普及职责，或者滥用职权、玩忽职守、徇私舞弊的，由有关机关或者所在单位责令改正；
责令改正事项核对
-/
def check_0f36afe8b8b3_44 : Rule :=
  ⟨"各级人民政府、有关主管部门及其工作人员未履行哲学社会科学普及职责，或者滥用职权、玩忽职守、徇私舞弊的", "有关机关或者所在单位", "改正", .unspecified⟩
theorem rule_0f36afe8b8b3_44 (e : Evidence) :
    review check_0f36afe8b8b3_44 e = .matched ↔ confirmed check_0f36afe8b8b3_44 e :=
  matched_iff check_0f36afe8b8b3_44 e
example : tests check_0f36afe8b8b3_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第三十八条（节选）　违反本办法第十四条规定，以性别为由拒绝录取女性学生、提高对女性学生录取标准或者限制女性学生录取比例的，由教育行政部门责令改正，
责令改正事项核对
-/
def check_2e9ac0e0265f_38 : Rule :=
  ⟨"违反本办法第十四条规定，以性别为由拒绝录取女性学生、提高对女性学生录取标准或者限制女性学生录取比例的", "教育行政部门", "改正", .unspecified⟩
theorem rule_2e9ac0e0265f_38 (e : Evidence) :
    review check_2e9ac0e0265f_38 e = .matched ↔ confirmed check_2e9ac0e0265f_38 e :=
  matched_iff check_2e9ac0e0265f_38 e
example : tests check_2e9ac0e0265f_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第五十八条（节选）　违反本条例第三十六条规定，未依法免收残疾人进入政府举办的博物馆、图书馆、体育场（馆）、旅游风景区等场所的费用的，由县级以上文化、体育、旅游等部门根据职责分工责令限期改正；
责令限期改正事项核对
-/
def check_0c10d98d54c1_58 : Rule :=
  ⟨"违反本条例第三十六条规定，未依法免收残疾人进入政府举办的博物馆、图书馆、体育场（馆）、旅游风景区等场所的费用的", "县级以上文化、体育、旅游等部门根据职责分工", "改正", .deadline⟩
theorem rule_0c10d98d54c1_58 (e : Evidence) :
    review check_0c10d98d54c1_58 e = .matched ↔ confirmed check_0c10d98d54c1_58 e :=
  matched_iff check_0c10d98d54c1_58 e
example : tests check_0c10d98d54c1_58 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
