import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本行政区域内农村生活垃圾分类处理工作的领导，
加强工作
-/
def check_e2921eecb814_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内农村生活垃圾分类处理工作的领导"⟩
theorem rule_e2921eecb814_4 (e : Evidence) :
    review check_e2921eecb814_4 e = .missing ↔ gap check_e2921eecb814_4 e :=
  gap_iff check_e2921eecb814_4 e
example : tests check_e2921eecb814_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第六条（节选）　市、县（区）人民政府应当组织相关部门依据国土空间规划和城市综合交通体系规划，
组织活动
-/
def check_27469e382ad1_6 : Rule := ⟨"市、县（区）人民政府", .organize, "相关部门依据国土空间规划和城市综合交通体系规划"⟩
theorem rule_27469e382ad1_6 (e : Evidence) :
    review check_27469e382ad1_6 e = .missing ↔ gap check_27469e382ad1_6 e :=
  gap_iff check_27469e382ad1_6 e
example : tests check_27469e382ad1_6 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第十九条（节选）　市场监督管理部门应当加强对车辆停放服务收费行为的监督管理。
加强工作
-/
def check_27469e382ad1_19 : Rule := ⟨"市场监督管理部门", .strengthen, "对车辆停放服务收费行为的监督管理"⟩
theorem rule_27469e382ad1_19 (e : Evidence) :
    review check_27469e382ad1_19 e = .missing ↔ gap check_27469e382ad1_19 e :=
  gap_iff check_27469e382ad1_19 e
example : tests check_27469e382ad1_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市电动车停放充电消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3
原文节选
第八条（节选）　消防救援部门应当加强对设置充电安全提示牌的指导。
加强工作
-/
def check_8a7b007d5b76_8 : Rule := ⟨"消防救援部门", .strengthen, "对设置充电安全提示牌的指导"⟩
theorem rule_8a7b007d5b76_8 (e : Evidence) :
    review check_8a7b007d5b76_8 e = .missing ↔ gap check_8a7b007d5b76_8 e :=
  gap_iff check_8a7b007d5b76_8 e
example : tests check_8a7b007d5b76_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第三条（节选）　市、县（区）人民政府应当加强对蒙顶山茶文化保护工作的组织领导，
加强工作
-/
def check_38cd5cd7c107_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对蒙顶山茶文化保护工作的组织领导"⟩
theorem rule_38cd5cd7c107_3 (e : Evidence) :
    review check_38cd5cd7c107_3 e = .missing ↔ gap check_38cd5cd7c107_3 e :=
  gap_iff check_38cd5cd7c107_3 e
example : tests check_38cd5cd7c107_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第十九条（节选）　市、县（区）人民政府应当加强地校合作，
加强工作
-/
def check_38cd5cd7c107_19 : Rule := ⟨"市、县（区）人民政府", .strengthen, "地校合作"⟩
theorem rule_38cd5cd7c107_19 (e : Evidence) :
    review check_38cd5cd7c107_19 e = .missing ↔ gap check_38cd5cd7c107_19 e :=
  gap_iff check_38cd5cd7c107_19 e
example : tests check_38cd5cd7c107_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第十八条（节选）　市、县（区）人民政府水行政主管部门应当加强河道采砂的管理和监督工作。
加强工作
-/
def check_8eb83104e554_18 : Rule := ⟨"市、县（区）人民政府水行政主管部门", .strengthen, "河道采砂的管理和监督工作"⟩
theorem rule_8eb83104e554_18 (e : Evidence) :
    review check_8eb83104e554_18 e = .missing ↔ gap check_8eb83104e554_18 e :=
  gap_iff check_8eb83104e554_18 e
example : tests check_8eb83104e554_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
