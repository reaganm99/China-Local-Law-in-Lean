import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第二十三条（节选）　公用企事业单位、中介服务机构以及行业协会、商会违反本条例规定损害营商环境的，由有关部门责令改正，
责令事项核对
-/
def check_6de6d2071930_23 : Rule := ⟨"公用企事业单位、中介服务机构以及行业协会、商会违反本条例规定损害营商环境的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_6de6d2071930_23 (e : Evidence) :
    review check_6de6d2071930_23 e = .matched ↔ matched check_6de6d2071930_23 e :=
  matched_iff check_6de6d2071930_23 e
example : tests check_6de6d2071930_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第二十八条（节选）　违反本条例第八条第二款规定，不符合要求发放审查合格文件的，由住房和城乡建设部门责令改正，
责令事项核对
-/
def check_4863eca0bb04_28 : Rule := ⟨"违反本条例第八条第二款规定，不符合要求发放审查合格文件的", "住房和城乡建设部门", "", .unmarked, "改正"⟩
theorem rule_4863eca0bb04_28 (e : Evidence) :
    review check_4863eca0bb04_28 e = .matched ↔ matched check_4863eca0bb04_28 e :=
  matched_iff check_4863eca0bb04_28 e
example : tests check_4863eca0bb04_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第三十三条（节选）　违反本条例第二十六条规定的，由市人民政府文物行政主管部门责令改正。
责令事项核对
-/
def check_6215f8bd69db_33 : Rule := ⟨"违反本条例第二十六条规定的", "市人民政府文物行政主管部门", "", .unmarked, "改正"⟩
theorem rule_6215f8bd69db_33 (e : Evidence) :
    review check_6215f8bd69db_33 e = .matched ↔ matched check_6215f8bd69db_33 e :=
  matched_iff check_6215f8bd69db_33 e
example : tests check_6215f8bd69db_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第三十条（节选）　违反本办法第十条、第十五条、第十六条、第十七条、第十八条规定，城市房屋建筑及市政基础设施的建设、拆除、装饰装修工程施工过程中未采取扬尘污染防治措施的，由县级以上人民政府城市管理行政执法部门、住房城乡建设部门责令改正，
责令事项核对
-/
def check_94eb813a40e6_30 : Rule := ⟨"违反本办法第十条、第十五条、第十六条、第十七条、第十八条规定，城市房屋建筑及市政基础设施的建设、拆除、装饰装修工程施工过程中未采取扬尘污染防治措施的", "县级以上人民政府城市管理行政执法部门、住房城乡建设部门", "", .unmarked, "改正"⟩
theorem rule_94eb813a40e6_30 (e : Evidence) :
    review check_94eb813a40e6_30 e = .matched ↔ matched check_94eb813a40e6_30 e :=
  matched_iff check_94eb813a40e6_30 e
example : tests check_94eb813a40e6_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第二十三条（节选）　违反本条例第十二条第二款规定，破坏、拆除、篡改、屏蔽、伪造机动车、非道路移动机械排放控制系统的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_d9ed3b481b33_23 : Rule := ⟨"违反本条例第十二条第二款规定，破坏、拆除、篡改、屏蔽、伪造机动车、非道路移动机械排放控制系统的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_d9ed3b481b33_23 (e : Evidence) :
    review check_d9ed3b481b33_23 e = .matched ↔ matched check_d9ed3b481b33_23 e :=
  matched_iff check_d9ed3b481b33_23 e
example : tests check_d9ed3b481b33_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第二十五条（节选）　违反本条例第十六条规定，使用排放检验不合格的非道路移动机械的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_d9ed3b481b33_25 : Rule := ⟨"违反本条例第十六条规定，使用排放检验不合格的非道路移动机械的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_d9ed3b481b33_25 (e : Evidence) :
    review check_d9ed3b481b33_25 e = .matched ↔ matched check_d9ed3b481b33_25 e :=
  matched_iff check_d9ed3b481b33_25 e
example : tests check_d9ed3b481b33_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
