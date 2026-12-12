import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第九条（节选）　市和县、区人民政府应当加强政银企合作，
加强工作
-/
def check_6de6d2071930_9 : Rule := ⟨"市和县、区人民政府", .strengthen, "政银企合作"⟩
theorem rule_6de6d2071930_9 (e : Evidence) :
    review check_6de6d2071930_9 e = .missing ↔ gap check_6de6d2071930_9 e :=
  gap_iff check_6de6d2071930_9 e
example : tests check_6de6d2071930_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第八条（节选）　市和县、区人民政府及其有关部门应当加强工业遗产保护的宣传教育，
加强工作
-/
def check_6215f8bd69db_8 : Rule := ⟨"市和县、区人民政府及其有关部门", .strengthen, "工业遗产保护的宣传教育"⟩
theorem rule_6215f8bd69db_8 (e : Evidence) :
    review check_6215f8bd69db_8 e = .missing ↔ gap check_6215f8bd69db_8 e :=
  gap_iff check_6215f8bd69db_8 e
example : tests check_6215f8bd69db_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第二十一条（节选）　县、区住房和城乡建设部门应当组织相关部门对申请人提供的申请材料进行联合审查，
组织活动
-/
def check_39a349172ede_21 : Rule := ⟨"县、区住房和城乡建设部门", .organize, "相关部门对申请人提供的申请材料进行联合审查"⟩
theorem rule_39a349172ede_21 (e : Evidence) :
    review check_39a349172ede_21 e = .missing ↔ gap check_39a349172ede_21 e :=
  gap_iff check_39a349172ede_21 e
example : tests check_39a349172ede_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第三条（节选）　市和县、区人民政府应当加强对机动车和非道路移动机械排气污染防治工作的领导，
加强工作
-/
def check_d9ed3b481b33_3 : Rule := ⟨"市和县、区人民政府", .strengthen, "对机动车和非道路移动机械排气污染防治工作的领导"⟩
theorem rule_d9ed3b481b33_3 (e : Evidence) :
    review check_d9ed3b481b33_3 e = .missing ↔ gap check_d9ed3b481b33_3 e :=
  gap_iff check_d9ed3b481b33_3 e
example : tests check_d9ed3b481b33_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
