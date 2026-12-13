import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第四十五条（节选）　违反工会法和本办法的规定，阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会的，由人力资源社会保障部门责令其改正；
责令改正事项核对
-/
def check_685ed0246023_45 : Rule :=
  ⟨"违反工会法和本办法的规定，阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会的", "人力资源社会保障部门", "其改正", .unspecified⟩
theorem rule_685ed0246023_45 (e : Evidence) :
    review check_685ed0246023_45 e = .matched ↔ confirmed check_685ed0246023_45 e :=
  matched_iff check_685ed0246023_45 e
example : tests check_685ed0246023_45 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第十八条（节选）　教师违反本办法第七条第二款规定的，由所在学校、其他教育机构或者教育主管部门责令其改正；
责令改正事项核对
-/
def check_8862429a8bcc_18 : Rule :=
  ⟨"教师违反本办法第七条第二款规定的", "所在学校、其他教育机构或者教育主管部门", "其改正", .unspecified⟩
theorem rule_8862429a8bcc_18 (e : Evidence) :
    review check_8862429a8bcc_18 e = .matched ↔ confirmed check_8862429a8bcc_18 e :=
  matched_iff check_8862429a8bcc_18 e
example : tests check_8862429a8bcc_18 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第二十七条（节选）　违反本条例第九条规定的，由县级以上建设行政主管部门或者会同有关部门责令限期改正；
责令限期改正事项核对
-/
def check_7de2d199d388_27 : Rule :=
  ⟨"违反本条例第九条规定的", "县级以上建设行政主管部门或者会同有关部门", "改正", .deadline⟩
theorem rule_7de2d199d388_27 (e : Evidence) :
    review check_7de2d199d388_27 e = .matched ↔ confirmed check_7de2d199d388_27 e :=
  matched_iff check_7de2d199d388_27 e
example : tests check_7de2d199d388_27 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第二十一条（节选）　履行公共服务职能的企业事业单位、社会组织及其工作人员，违反本规定，推诿、拒绝接受使用社会保障卡的，由相关部门责令改正；
责令改正事项核对
-/
def check_5b730631ccdc_21 : Rule :=
  ⟨"履行公共服务职能的企业事业单位、社会组织及其工作人员，违反本规定，推诿、拒绝接受使用社会保障卡的", "相关部门", "改正", .unspecified⟩
theorem rule_5b730631ccdc_21 (e : Evidence) :
    review check_5b730631ccdc_21 e = .matched ↔ confirmed check_5b730631ccdc_21 e :=
  matched_iff check_5b730631ccdc_21 e
example : tests check_5b730631ccdc_21 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第五十条（节选）　违反本条例第四条第三款规定，未将艾滋病防治工作纳入政府目标责任制，或者未实施目标责任制的，由上级人民政府责令限期改正，
责令限期改正事项核对
-/
def check_c27d52a2c860_50 : Rule :=
  ⟨"违反本条例第四条第三款规定，未将艾滋病防治工作纳入政府目标责任制，或者未实施目标责任制的", "上级人民政府", "改正", .deadline⟩
theorem rule_c27d52a2c860_50 (e : Evidence) :
    review check_c27d52a2c860_50 e = .matched ↔ confirmed check_c27d52a2c860_50 e :=
  matched_iff check_c27d52a2c860_50 e
example : tests check_c27d52a2c860_50 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第五十六条（节选）　违反本条例第三十八条、第四十条规定的，由有关主管部门责令限期改正，
责令限期改正事项核对
-/
def check_c27d52a2c860_56 : Rule :=
  ⟨"违反本条例第三十八条、第四十条规定的", "有关主管部门", "改正", .deadline⟩
theorem rule_c27d52a2c860_56 (e : Evidence) :
    review check_c27d52a2c860_56 e = .matched ↔ confirmed check_c27d52a2c860_56 e :=
  matched_iff check_c27d52a2c860_56 e
example : tests check_c27d52a2c860_56 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第五十七条（节选）　违反本条例第四十四条第一款规定，未落实艾滋病防治专项资金的，由上级人民政府责令限期改正，
责令限期改正事项核对
-/
def check_c27d52a2c860_57 : Rule :=
  ⟨"违反本条例第四十四条第一款规定，未落实艾滋病防治专项资金的", "上级人民政府", "改正", .deadline⟩
theorem rule_c27d52a2c860_57 (e : Evidence) :
    review check_c27d52a2c860_57 e = .matched ↔ confirmed check_c27d52a2c860_57 e :=
  matched_iff check_c27d52a2c860_57 e
example : tests check_c27d52a2c860_57 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
