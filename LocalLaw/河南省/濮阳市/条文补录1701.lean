import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第四条（节选）　市、县、区人民政府应当加强中小学校、幼儿园规划建设的组织领导，
加强工作
-/
def check_27540e950a77_4 : Rule := ⟨"市、县、区人民政府", .strengthen, "中小学校、幼儿园规划建设的组织领导"⟩
theorem rule_27540e950a77_4 (e : Evidence) :
    review check_27540e950a77_4 e = .missing ↔ gap check_27540e950a77_4 e :=
  gap_iff check_27540e950a77_4 e
example : tests check_27540e950a77_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第二十条（节选）　市、卫河流域县人民政府和卫河河务部门应当组织对卫河流域内水功能区水质不达标的河段进行治理和生态修复。
组织活动
-/
def check_ade3587b5d82_20 : Rule := ⟨"市、卫河流域县人民政府和卫河河务部门", .organize, "对卫河流域内水功能区水质不达标的河段进行治理和生态修复"⟩
theorem rule_ade3587b5d82_20 (e : Evidence) :
    review check_ade3587b5d82_20 e = .missing ↔ gap check_ade3587b5d82_20 e :=
  gap_iff check_ade3587b5d82_20 e
example : tests check_ade3587b5d82_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第三十五条（节选）　卫河河务部门和卫河流域县人民政府水利、文旅等部门应当加强古河道、古堤防、古码头等水文化遗址保护，
加强工作
-/
def check_ade3587b5d82_35 : Rule := ⟨"卫河河务部门和卫河流域县人民政府水利、文旅等部门", .strengthen, "古河道、古堤防、古码头等水文化遗址保护"⟩
theorem rule_ade3587b5d82_35 (e : Evidence) :
    review check_ade3587b5d82_35 e = .missing ↔ gap check_ade3587b5d82_35 e :=
  gap_iff check_ade3587b5d82_35 e
example : tests check_ade3587b5d82_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第四条（节选）　市、县、区人民政府应当加强本行政区域内历史建筑保护管理工作的领导，
加强工作
-/
def check_453af2a7422d_4 : Rule := ⟨"市、县、区人民政府", .strengthen, "本行政区域内历史建筑保护管理工作的领导"⟩
theorem rule_453af2a7422d_4 (e : Evidence) :
    review check_453af2a7422d_4 e = .missing ↔ gap check_453af2a7422d_4 e :=
  gap_iff check_453af2a7422d_4 e
example : tests check_453af2a7422d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第六条（节选）　市、县、区人民政府及其有关部门应当加强历史建筑保护的宣传教育，
加强工作
-/
def check_453af2a7422d_6 : Rule := ⟨"市、县、区人民政府及其有关部门", .strengthen, "历史建筑保护的宣传教育"⟩
theorem rule_453af2a7422d_6 (e : Evidence) :
    review check_453af2a7422d_6 e = .missing ↔ gap check_453af2a7422d_6 e :=
  gap_iff check_453af2a7422d_6 e
example : tests check_453af2a7422d_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第二十八条（节选）　市、有关县（区）及其农业农村等有关部门和机构应当加强对农业生态发展的支持和指导，
加强工作
-/
def check_64efa20cae60_28 : Rule := ⟨"市、有关县（区）及其农业农村等有关部门和机构", .strengthen, "对农业生态发展的支持和指导"⟩
theorem rule_64efa20cae60_28 (e : Evidence) :
    review check_64efa20cae60_28 e = .missing ↔ gap check_64efa20cae60_28 e :=
  gap_iff check_64efa20cae60_28 e
example : tests check_64efa20cae60_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第三十七条（节选）　上级人民政府及其有关部门应当加强对下级人民政府及其有关部门马颊河保护管理工作落实情况的监督。
加强工作
-/
def check_64efa20cae60_37 : Rule := ⟨"上级人民政府及其有关部门", .strengthen, "对下级人民政府及其有关部门马颊河保护管理工作落实情况的监督"⟩
theorem rule_64efa20cae60_37 (e : Evidence) :
    review check_64efa20cae60_37 e = .missing ↔ gap check_64efa20cae60_37 e :=
  gap_iff check_64efa20cae60_37 e
example : tests check_64efa20cae60_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
