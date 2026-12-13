import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第四十八条（节选）　街道办事处、乡镇人民政府违反本条例第九条、第十一条规定，未及时指导、组建业主大会会议筹备组、业主委员会换届工作小组的，由县（市）区人民政府责令限期改正；
责令限期改正事项核对
-/
def check_acefd529c497_48 : Rule :=
  ⟨"街道办事处、乡镇人民政府违反本条例第九条、第十一条规定，未及时指导、组建业主大会会议筹备组、业主委员会换届工作小组的", "县（市）区人民政府", "改正", .deadline⟩
theorem rule_acefd529c497_48 (e : Evidence) :
    review check_acefd529c497_48 e = .matched ↔ confirmed check_acefd529c497_48 e :=
  matched_iff check_acefd529c497_48 e
example : tests check_acefd529c497_48 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第四十七条（节选）　违反本条例第十二条规定，生产、进口、销售、使用淘汰的设备，或者采用淘汰的工艺的，由市场监督管理、海关、发展和改革、生态环境等部门按照职责分工责令改正，
责令改正事项核对
-/
def check_c18dfeedc321_47 : Rule :=
  ⟨"违反本条例第十二条规定，生产、进口、销售、使用淘汰的设备，或者采用淘汰的工艺的", "市场监督管理、海关、发展和改革、生态环境等部门按照职责分工", "改正", .unspecified⟩
theorem rule_c18dfeedc321_47 (e : Evidence) :
    review check_c18dfeedc321_47 e = .matched ↔ confirmed check_c18dfeedc321_47 e :=
  matched_iff check_c18dfeedc321_47 e
example : tests check_c18dfeedc321_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第二十二条（节选）　违反本条规定的，由市、县（市）区节水管理机构责令整改；
责令改正事项核对
-/
def check_9dc5c5065217_22 : Rule :=
  ⟨"违反本条规定的", "市、县（市）区节水管理机构", "整改", .unspecified⟩
theorem rule_9dc5c5065217_22 (e : Evidence) :
    review check_9dc5c5065217_22 e = .matched ↔ confirmed check_9dc5c5065217_22 e :=
  matched_iff check_9dc5c5065217_22 e
example : tests check_9dc5c5065217_22 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第四十八条（节选）　违反本条例第十四条第二款规定，施工图设计文件审查机构对未达到绿色建筑强制性标准出具施工图审查合格证书的，由市、县（市）区人民政府城乡建设行政主管部门责令改正，
责令改正事项核对
-/
def check_70211215ceab_48 : Rule :=
  ⟨"违反本条例第十四条第二款规定，施工图设计文件审查机构对未达到绿色建筑强制性标准出具施工图审查合格证书的", "市、县（市）区人民政府城乡建设行政主管部门", "改正", .unspecified⟩
theorem rule_70211215ceab_48 (e : Evidence) :
    review check_70211215ceab_48 e = .matched ↔ confirmed check_70211215ceab_48 e :=
  matched_iff check_70211215ceab_48 e
example : tests check_70211215ceab_48 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
