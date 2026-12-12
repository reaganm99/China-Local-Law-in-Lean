import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第五十六条（节选）　违反本条例第四十二条规定未设置游泳场所相应安全设施的，由有关部门责令限期改正；
限期指令核对
-/
def check_622b7411ad0a_56 : Rule := ⟨"违反本条例第四十二条规定未设置游泳场所相应安全设施的", "有关部门", "", .deadline, "改正"⟩
theorem rule_622b7411ad0a_56 (e : Evidence) :
    review check_622b7411ad0a_56 e = .matched ↔ matched check_622b7411ad0a_56 e :=
  matched_iff check_622b7411ad0a_56 e
example : tests check_622b7411ad0a_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第十四条（节选）　施工单位违反规定在施工现场搅拌混凝土或者砂浆的，由主管部门责令改正，
责令事项核对
-/
def check_520bbccb31f3_14 : Rule := ⟨"施工单位违反规定在施工现场搅拌混凝土或者砂浆的", "主管部门", "", .unmarked, "改正"⟩
theorem rule_520bbccb31f3_14 (e : Evidence) :
    review check_520bbccb31f3_14 e = .matched ↔ matched check_520bbccb31f3_14 e :=
  matched_iff check_520bbccb31f3_14 e
example : tests check_520bbccb31f3_14 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第二十七条（节选）　违反本条例第八条规定，畜屠宰场不符合要求的，由市市场监管部门责令限期整改；
限期指令核对
-/
def check_202d958cc967_27 : Rule := ⟨"违反本条例第八条规定，畜屠宰场不符合要求的", "市市场监管部门", "", .deadline, "整改"⟩
theorem rule_202d958cc967_27 (e : Evidence) :
    review check_202d958cc967_27 e = .matched ↔ matched check_202d958cc967_27 e :=
  matched_iff check_202d958cc967_27 e
example : tests check_202d958cc967_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第三十四条（节选）　职业训练机构违反本条例第十六条第一款规定，未按国家职业（技能）标准或者劳动部门确定的职业规范进行职业训练的，由劳动部门责令限期改正；
限期指令核对
-/
def check_7dfff63d680e_34 : Rule := ⟨"职业训练机构违反本条例第十六条第一款规定，未按国家职业（技能）标准或者劳动部门确定的职业规范进行职业训练的", "劳动部门", "", .deadline, "改正"⟩
theorem rule_7dfff63d680e_34 (e : Evidence) :
    review check_7dfff63d680e_34 e = .matched ↔ matched check_7dfff63d680e_34 e :=
  matched_iff check_7dfff63d680e_34 e
example : tests check_7dfff63d680e_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
