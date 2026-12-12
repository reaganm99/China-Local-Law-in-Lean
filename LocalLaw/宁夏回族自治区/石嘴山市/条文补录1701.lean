import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第五十五条（节选）　市人民政府及其有关部门应当加强对地方性法规的宣传，
加强工作
-/
def check_0230585ca992_55 : Rule := ⟨"市人民政府及其有关部门", .strengthen, "对地方性法规的宣传"⟩
theorem rule_0230585ca992_55 (e : Evidence) :
    review check_0230585ca992_55 e = .missing ↔ gap check_0230585ca992_55 e :=
  gap_iff check_0230585ca992_55 e
example : tests check_0230585ca992_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第十二条（节选）　生态环境主管部门及其他负有相关监督管理职责部门应当加强工业企业大气污染防治信息化建设；
加强工作
-/
def check_cf4631e12b72_12 : Rule := ⟨"生态环境主管部门及其他负有相关监督管理职责部门", .strengthen, "工业企业大气污染防治信息化建设"⟩
theorem rule_cf4631e12b72_12 (e : Evidence) :
    review check_cf4631e12b72_12 e = .missing ↔ gap check_cf4631e12b72_12 e :=
  gap_iff check_cf4631e12b72_12 e
example : tests check_cf4631e12b72_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第十九条（节选）　粉煤灰、脱硫石膏、煤矸石、炉渣、冶炼渣等工业固体废物产生单位应当加强工业固体废物综合利用。
加强工作
-/
def check_5a84f254ab96_19 : Rule := ⟨"粉煤灰、脱硫石膏、煤矸石、炉渣、冶炼渣等工业固体废物产生单位", .strengthen, "工业固体废物综合利用"⟩
theorem rule_5a84f254ab96_19 (e : Evidence) :
    review check_5a84f254ab96_19 e = .missing ↔ gap check_5a84f254ab96_19 e :=
  gap_iff check_5a84f254ab96_19 e
example : tests check_5a84f254ab96_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当加强工业遗产保护的宣传教育，
加强工作
-/
def check_5d52a1278cf9_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "工业遗产保护的宣传教育"⟩
theorem rule_5d52a1278cf9_6 (e : Evidence) :
    review check_5d52a1278cf9_6 e = .missing ↔ gap check_5d52a1278cf9_6 e :=
  gap_iff check_5d52a1278cf9_6 e
example : tests check_5d52a1278cf9_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b
原文节选
第六条（节选）　市、县（区）人民政府应当加强文明祭祀宣传教育，
加强工作
-/
def check_c60ebdb02dd1_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "文明祭祀宣传教育"⟩
theorem rule_c60ebdb02dd1_6 (e : Evidence) :
    review check_c60ebdb02dd1_6 e = .missing ↔ gap check_c60ebdb02dd1_6 e :=
  gap_iff check_c60ebdb02dd1_6 e
example : tests check_c60ebdb02dd1_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第二十四条（节选）　市、县（区）人民政府农业农村主管部门应当加强对种植业、养殖业的监督管理；
加强工作
-/
def check_ee218804171f_24 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", .strengthen, "对种植业、养殖业的监督管理"⟩
theorem rule_ee218804171f_24 (e : Evidence) :
    review check_ee218804171f_24 e = .missing ↔ gap check_ee218804171f_24 e :=
  gap_iff check_ee218804171f_24 e
example : tests check_ee218804171f_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第二十五条（节选）　市、县（区）人民政府自然资源主管部门应当组织对饮用水水源保护区内的林业、花卉苗木等农药化肥施用情况进行监督管理；
组织活动
-/
def check_ee218804171f_25 : Rule := ⟨"市、县（区）人民政府自然资源主管部门", .organize, "对饮用水水源保护区内的林业、花卉苗木等农药化肥施用情况进行监督管理"⟩
theorem rule_ee218804171f_25 (e : Evidence) :
    review check_ee218804171f_25 e = .missing ↔ gap check_ee218804171f_25 e :=
  gap_iff check_ee218804171f_25 e
example : tests check_ee218804171f_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
