import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第十一条（节选）　国家机关、企业事业单位应当开展山体保护的宣传教育。
开展活动
-/
def check_7adbee12c46d_11 : Rule := ⟨"国家机关、企业事业单位", .conduct, "山体保护的宣传教育"⟩
theorem rule_7adbee12c46d_11 (e : Evidence) :
    review check_7adbee12c46d_11 e = .missing ↔ gap check_7adbee12c46d_11 e :=
  gap_iff check_7adbee12c46d_11 e
example : tests check_7adbee12c46d_11 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第五条（节选）　市人民政府和有关县（市、区）人民政府应当加强对恐龙地质遗迹保护工作的领导，
加强工作
-/
def check_3641c42cccde_5 : Rule := ⟨"市人民政府和有关县（市、区）人民政府", .strengthen, "对恐龙地质遗迹保护工作的领导"⟩
theorem rule_3641c42cccde_5 (e : Evidence) :
    review check_3641c42cccde_5 e = .missing ↔ gap check_3641c42cccde_5 e :=
  gap_iff check_3641c42cccde_5 e
example : tests check_3641c42cccde_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第六条（节选）　十堰市人民政府应当加强对武当山古建筑群保护工作的领导，
加强工作
-/
def check_9e6c0abf6ecb_6 : Rule := ⟨"十堰市人民政府", .strengthen, "对武当山古建筑群保护工作的领导"⟩
theorem rule_9e6c0abf6ecb_6 (e : Evidence) :
    review check_9e6c0abf6ecb_6 e = .missing ↔ gap check_9e6c0abf6ecb_6 e :=
  gap_iff check_9e6c0abf6ecb_6 e
example : tests check_9e6c0abf6ecb_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第八条（节选）　市、县（市、区）燃气主管部门应当加强燃气行业信息化建设，
加强工作
-/
def check_0a8b83b4af27_8 : Rule := ⟨"市、县（市、区）燃气主管部门", .strengthen, "燃气行业信息化建设"⟩
theorem rule_0a8b83b4af27_8 (e : Evidence) :
    review check_0a8b83b4af27_8 e = .missing ↔ gap check_0a8b83b4af27_8 e :=
  gap_iff check_0a8b83b4af27_8 e
example : tests check_0a8b83b4af27_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当开展水流、森林、山岭、草地、湿地、荒地、滩涂以及探明储量的矿产资源等自然资源统一确权登记，
开展活动
-/
def check_c55f873407d4_42 : Rule := ⟨"市、县（市、区）人民政府", .conduct, "水流、森林、山岭、草地、湿地、荒地、滩涂以及探明储量的矿产资源等自然资源统一确权登记"⟩
theorem rule_c55f873407d4_42 (e : Evidence) :
    review check_c55f873407d4_42 e = .missing ↔ gap check_c55f873407d4_42 e :=
  gap_iff check_c55f873407d4_42 e
example : tests check_c55f873407d4_42 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第四十七条（节选）　市、县（市、区）人民代表大会及其常务委员会应当加强对本地区生态文明建设的监督，
加强工作
-/
def check_c55f873407d4_47 : Rule := ⟨"市、县（市、区）人民代表大会及其常务委员会", .strengthen, "对本地区生态文明建设的监督"⟩
theorem rule_c55f873407d4_47 (e : Evidence) :
    review check_c55f873407d4_47 e = .missing ↔ gap check_c55f873407d4_47 e :=
  gap_iff check_c55f873407d4_47 e
example : tests check_c55f873407d4_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对社会保障卡一卡通服务管理工作的组织领导，
加强工作
-/
def check_60a17cdb9197_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对社会保障卡一卡通服务管理工作的组织领导"⟩
theorem rule_60a17cdb9197_5 (e : Evidence) :
    review check_60a17cdb9197_5 e = .missing ↔ gap check_60a17cdb9197_5 e :=
  gap_iff check_60a17cdb9197_5 e
example : tests check_60a17cdb9197_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
