import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第三十四条（节选）　本市地方性法规需要进一步明确具体含义，或者地方性法规制定后出现新的情况需要明确适用地方性法规依据的，由常务委员会解释，
明示承办与办理环节
-/
def check_465b776b4f52_34 : Rule :=
  ⟨"本市地方性法规需要进一步明确具体含义，或者地方性法规制定后出现新的情况需要明确适用地方性法规依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_465b776b4f52_34 (e : Evidence) :
    review check_465b776b4f52_34 e = .matched ↔ confirmed check_465b776b4f52_34 e :=
  matched_iff check_465b776b4f52_34 e
example : tests check_465b776b4f52_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第三十九条（节选）　违反本条例第二十五条、第二十六条的规定，擅自占用城市绿化规划用地或者改变其使用性质，擅自占用城市绿地或者临时占用城市绿地超过批准期限的，由城市绿化行政主管部门责令限期退还、恢复原状，
明示承办与办理环节
-/
def check_5ac078019551_39 : Rule :=
  ⟨"违反本条例第二十五条、第二十六条的规定，擅自占用城市绿化规划用地或者改变其使用性质，擅自占用城市绿地或者临时占用城市绿地超过批准期限的，", false, .department, "城市绿化行政主管部门", .order, "责令限期退还、恢复原状"⟩
theorem rule_5ac078019551_39 (e : Evidence) :
    review check_5ac078019551_39 e = .matched ↔ confirmed check_5ac078019551_39 e :=
  matched_iff check_5ac078019551_39 e
example : tests check_5ac078019551_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第四十条（节选）　违反本条例第二十九条规定，擅自砍伐树木的，由城市绿化行政主管部门责令补种被擅自砍伐的同种同质树木，
明示承办与办理环节
-/
def check_5ac078019551_40 : Rule :=
  ⟨"违反本条例第二十九条规定，擅自砍伐树木的，", false, .department, "城市绿化行政主管部门", .order, "责令补种被擅自砍伐的同种同质树木"⟩
theorem rule_5ac078019551_40 (e : Evidence) :
    review check_5ac078019551_40 e = .matched ↔ confirmed check_5ac078019551_40 e :=
  matched_iff check_5ac078019551_40 e
example : tests check_5ac078019551_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第四十一条（节选）　违反本条例第三十一条规定，砍伐、擅自迁移古树名木或者因养护不善致使古树名木受到损伤或者死亡的，由城市绿化行政主管部门责令停止侵害，
明示承办与办理环节
-/
def check_5ac078019551_41 : Rule :=
  ⟨"违反本条例第三十一条规定，砍伐、擅自迁移古树名木或者因养护不善致使古树名木受到损伤或者死亡的，", false, .department, "城市绿化行政主管部门", .order, "责令停止侵害"⟩
theorem rule_5ac078019551_41 (e : Evidence) :
    review check_5ac078019551_41 e = .matched ↔ confirmed check_5ac078019551_41 e :=
  matched_iff check_5ac078019551_41 e
example : tests check_5ac078019551_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第三十三条（节选）　违反本条例第二十三条规定，以虚假资料取得乡村建设规划许可证进行建设、未取得乡村建设规划许可证或者未按乡村建设规划许可证的规定进行建设等涉及村庄建设禁止的行为，由乡（镇）人民政府责令停止建设，
明示承办与办理环节
-/
def check_ff5879871bbb_33 : Rule :=
  ⟨"违反本条例第二十三条规定，以虚假资料取得乡村建设规划许可证进行建设、未取得乡村建设规划许可证或者未按乡村建设规划许可证的规定进行建设等涉及村庄建设禁止的行为，", false, .government, "乡（镇）人民政府", .order, "责令停止建设"⟩
theorem rule_ff5879871bbb_33 (e : Evidence) :
    review check_ff5879871bbb_33 e = .matched ↔ confirmed check_ff5879871bbb_33 e :=
  matched_iff check_ff5879871bbb_33 e
example : tests check_ff5879871bbb_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第三十二条（节选）　违反本条例第十七条第二款规定，擅自破坏、移动灌区管理工程和保护界桩、告示牌、警示标志等标识的，由县级以上水行政主管部门责令停止违法行为、限期恢复原状或者赔偿损失。
明示承办与办理环节
-/
def check_21aae30947d7_32 : Rule :=
  ⟨"违反本条例第十七条第二款规定，擅自破坏、移动灌区管理工程和保护界桩、告示牌、警示标志等标识的，", false, .department, "县级以上水行政主管部门", .order, "责令停止违法行为、限期恢复原状或者赔偿损失"⟩
theorem rule_21aae30947d7_32 (e : Evidence) :
    review check_21aae30947d7_32 e = .matched ↔ confirmed check_21aae30947d7_32 e :=
  matched_iff check_21aae30947d7_32 e
example : tests check_21aae30947d7_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
