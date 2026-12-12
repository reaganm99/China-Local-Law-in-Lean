import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第十九条（节选）　新建物业首次业主大会会议的筹备经费根据物业管理区域规模、业主人数和建筑面积等因素确定，由建设单位承担。
办理管理主体
-/
def check_59faf37ad97a_19 : Rule := ⟨"新建物业首次业主大会会议的筹备经费根据物业管理区域规模、业主人数和建筑面积等因素确定，", "建设单位", .administer, "承担", false, false⟩
theorem rule_59faf37ad97a_19 (e : Evidence) :
    review check_59faf37ad97a_19 e = .missing ↔ gap check_59faf37ad97a_19 e :=
  gap_iff check_59faf37ad97a_19 e
example : tests check_59faf37ad97a_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第十九条（节选）　管理人不明确的，由历史建筑所在地县级人民政府确定。
决定审批主体
-/
def check_1df13cb0f7ea_19 : Rule := ⟨"管理人不明确的，", "历史建筑所在地县级人民政府", .decide, "确定", false, false⟩
theorem rule_1df13cb0f7ea_19 (e : Evidence) :
    review check_1df13cb0f7ea_19 e = .missing ↔ gap check_1df13cb0f7ea_19 e :=
  gap_iff check_1df13cb0f7ea_19 e
example : tests check_1df13cb0f7ea_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第二十六条（节选）　已经毁坏的历史建筑需要在原址重建的，由县级人民政府住房和城乡建设主管部门报市人民政府住房和城乡建设主管部门批准；
决定审批主体
-/
def check_1df13cb0f7ea_26 : Rule := ⟨"已经毁坏的历史建筑需要在原址重建的，", "县级人民政府住房和城乡建设主管部门报市人民政府住房和城乡建设主管部门", .decide, "批准", false, false⟩
theorem rule_1df13cb0f7ea_26 (e : Evidence) :
    review check_1df13cb0f7ea_26 e = .missing ↔ gap check_1df13cb0f7ea_26 e :=
  gap_iff check_1df13cb0f7ea_26 e
example : tests check_1df13cb0f7ea_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第五十三条（节选）　对省人民代表大会常务委员会附修改意见批准的法规，市人民代表大会常务委员会法制工作机构按照所附修改意见进行修改后，由市人民代表大会常务委员会发布公告予以公布。
公告发布主体
-/
def check_fd807b6b9127_53 : Rule := ⟨"对省人民代表大会常务委员会附修改意见批准的法规，市人民代表大会常务委员会法制工作机构按照所附修改意见进行修改后，", "市人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_fd807b6b9127_53 (e : Evidence) :
    review check_fd807b6b9127_53 e = .missing ↔ gap check_fd807b6b9127_53 e :=
  gap_iff check_fd807b6b9127_53 e
example : tests check_fd807b6b9127_53 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第五十六条（节选）　市人民代表大会常务委员会法制工作机构负责研究拟订法规解释草案，由主任会议决定列入市人民代表大会常务委员会会议议程。
决定审批主体
-/
def check_fd807b6b9127_56 : Rule := ⟨"市人民代表大会常务委员会法制工作机构负责研究拟订法规解释草案，", "主任会议", .decide, "决定列入市人民代表大会常务委员会会议议程", false, false⟩
theorem rule_fd807b6b9127_56 (e : Evidence) :
    review check_fd807b6b9127_56 e = .missing ↔ gap check_fd807b6b9127_56 e :=
  gap_iff check_fd807b6b9127_56 e
example : tests check_fd807b6b9127_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
