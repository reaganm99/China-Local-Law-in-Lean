import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第四十四条（节选）　公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；
责令改正事项核对
-/
def check_be873c80843f_44 : Rule :=
  ⟨"公共人力资源服务机构违反本条例规定的", "上级主管机关", "改正", .unspecified⟩
theorem rule_be873c80843f_44 (e : Evidence) :
    review check_be873c80843f_44 e = .matched ↔ confirmed check_be873c80843f_44 e :=
  matched_iff check_be873c80843f_44 e
example : tests check_be873c80843f_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第六十七条（节选）　违反本办法规定，学校侵犯未成年学生受教育权，学校、幼儿园教职员工实施体罚、变相体罚或者其他侮辱人格尊严的行为的，由教育行政部门责令改正；
责令改正事项核对
-/
def check_4bf38e4a815f_67 : Rule :=
  ⟨"违反本办法规定，学校侵犯未成年学生受教育权，学校、幼儿园教职员工实施体罚、变相体罚或者其他侮辱人格尊严的行为的", "教育行政部门", "改正", .unspecified⟩
theorem rule_4bf38e4a815f_67 (e : Evidence) :
    review check_4bf38e4a815f_67 e = .matched ↔ confirmed check_4bf38e4a815f_67 e :=
  matched_iff check_4bf38e4a815f_67 e
example : tests check_4bf38e4a815f_67 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第五十一条（节选）　违反本办法规定，拒不缴纳水土保持补偿费的，由县级以上人民政府水行政主管部门责令限期缴纳；
责令限期改正事项核对
-/
def check_e236ca883642_51 : Rule :=
  ⟨"违反本办法规定，拒不缴纳水土保持补偿费的", "县级以上人民政府水行政主管部门", "缴纳", .deadline⟩
theorem rule_e236ca883642_51 (e : Evidence) :
    review check_e236ca883642_51 e = .matched ↔ confirmed check_e236ca883642_51 e :=
  matched_iff check_e236ca883642_51 e
example : tests check_e236ca883642_51 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第七十九条（节选）　违反本条例第三十七条第一款规定的，由县级以上人民政府交通主管部门责令停止违法行为，
责令停止事项核对
-/
def check_88912db05c36_79 : Rule :=
  ⟨"违反本条例第三十七条第一款规定的", "县级以上人民政府交通主管部门", "停止违法行为", .unspecified⟩
theorem rule_88912db05c36_79 (e : Evidence) :
    review check_88912db05c36_79 e = .matched ↔ confirmed check_88912db05c36_79 e :=
  matched_iff check_88912db05c36_79 e
example : tests check_88912db05c36_79 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第四十二条（节选）　司法行政部门未按照本条例规定履行法治宣传教育工作职责的，由本级人民政府、上级司法行政部门责令限期改正；
责令限期改正事项核对
-/
def check_ea614c42eb4b_42 : Rule :=
  ⟨"司法行政部门未按照本条例规定履行法治宣传教育工作职责的", "本级人民政府、上级司法行政部门", "改正", .deadline⟩
theorem rule_ea614c42eb4b_42 (e : Evidence) :
    review check_ea614c42eb4b_42 e = .matched ↔ confirmed check_ea614c42eb4b_42 e :=
  matched_iff check_ea614c42eb4b_42 e
example : tests check_ea614c42eb4b_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
