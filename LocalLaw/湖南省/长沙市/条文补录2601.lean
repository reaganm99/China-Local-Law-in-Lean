import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第二十条（节选）　违反本规定第十一条规定的，未在施工路段两端设置明显标志的，由交通行政部门责令改正。
责令事项核对
-/
def check_6a80de6dc6a8_20 : Rule := ⟨"违反本规定第十一条规定的，未在施工路段两端设置明显标志的", "交通行政部门", "", .unmarked, "改正"⟩
theorem rule_6a80de6dc6a8_20 (e : Evidence) :
    review check_6a80de6dc6a8_20 e = .matched ↔ matched check_6a80de6dc6a8_20 e :=
  matched_iff check_6a80de6dc6a8_20 e
example : tests check_6a80de6dc6a8_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第二十六条（节选）　违反本条例第十六条第二项规定，未保持安全警示标志或者应急设备、设施完好的，由城市桥梁隧道管理机构责令限期改正；
限期指令核对
-/
def check_96d06283357f_26 : Rule := ⟨"违反本条例第十六条第二项规定，未保持安全警示标志或者应急设备、设施完好的", "城市桥梁隧道管理机构", "", .deadline, "改正"⟩
theorem rule_96d06283357f_26 (e : Evidence) :
    review check_96d06283357f_26 e = .matched ↔ matched check_96d06283357f_26 e :=
  matched_iff check_96d06283357f_26 e
example : tests check_96d06283357f_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第四十四条（节选）　违反本条例第二十八条第二款规定，未报水行政主管部门备案的，由水行政主管部门责令改正。
责令事项核对
-/
def check_93c037c72ffe_44 : Rule := ⟨"违反本条例第二十八条第二款规定，未报水行政主管部门备案的", "水行政主管部门", "", .unmarked, "改正"⟩
theorem rule_93c037c72ffe_44 (e : Evidence) :
    review check_93c037c72ffe_44 e = .matched ↔ matched check_93c037c72ffe_44 e :=
  matched_iff check_93c037c72ffe_44 e
example : tests check_93c037c72ffe_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第四十二条（节选）　违反本条例第十一条第二款规定，损毁或者擅自移动饮用水水源保护区地理界标、警示标志和宣传标志、责任公示牌以及护栏围网的，由生态环境主管部门责令停止违法行为，
责令事项核对
-/
def check_4f541893adba_42 : Rule := ⟨"违反本条例第十一条第二款规定，损毁或者擅自移动饮用水水源保护区地理界标、警示标志和宣传标志、责任公示牌以及护栏围网的", "生态环境主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_4f541893adba_42 (e : Evidence) :
    review check_4f541893adba_42 e = .matched ↔ matched check_4f541893adba_42 e :=
  matched_iff check_4f541893adba_42 e
example : tests check_4f541893adba_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第三十六条（节选）　违反本条例第二十条、第二十六条规定，未征求炭河里遗址保护管理机构意见的，由市文化行政主管部门责令改正。
责令事项核对
-/
def check_fe561022b93d_36 : Rule := ⟨"违反本条例第二十条、第二十六条规定，未征求炭河里遗址保护管理机构意见的", "市文化行政主管部门", "", .unmarked, "改正"⟩
theorem rule_fe561022b93d_36 (e : Evidence) :
    review check_fe561022b93d_36 e = .matched ↔ matched check_fe561022b93d_36 e :=
  matched_iff check_fe561022b93d_36 e
example : tests check_fe561022b93d_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第三十七条（节选）　违反本条例第三十一条规定，扰乱炭河里遗址保护范围及建设控制地带内经营管理秩序的，由相关行政管理部门或机构责令改正，
责令事项核对
-/
def check_fe561022b93d_37 : Rule := ⟨"违反本条例第三十一条规定，扰乱炭河里遗址保护范围及建设控制地带内经营管理秩序的", "相关行政管理部门或机构", "", .unmarked, "改正"⟩
theorem rule_fe561022b93d_37 (e : Evidence) :
    review check_fe561022b93d_37 e = .matched ↔ matched check_fe561022b93d_37 e :=
  matched_iff check_fe561022b93d_37 e
example : tests check_fe561022b93d_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第二十八条（节选）　违反本条例第九条规定，蔬菜基地生产经营者在蔬菜基地内弃种抛荒的或者擅自改变蔬菜基地的性质和用途的，由市、区、县（市）蔬菜行政主管部门责令限期改正；
限期指令核对
-/
def check_3da03c6a3dc5_28 : Rule := ⟨"违反本条例第九条规定，蔬菜基地生产经营者在蔬菜基地内弃种抛荒的或者擅自改变蔬菜基地的性质和用途的", "市、区、县（市）蔬菜行政主管部门", "", .deadline, "改正"⟩
theorem rule_3da03c6a3dc5_28 (e : Evidence) :
    review check_3da03c6a3dc5_28 e = .matched ↔ matched check_3da03c6a3dc5_28 e :=
  matched_iff check_3da03c6a3dc5_28 e
example : tests check_3da03c6a3dc5_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第二十九条（节选）　违反本条例第十八条规定，蔬菜基地生产经营者未配备蔬菜质量检测设施或者没有对蔬菜质量进行检测的，由市、区、县（市）蔬菜行政主管部门责令限期改正；
限期指令核对
-/
def check_3da03c6a3dc5_29 : Rule := ⟨"违反本条例第十八条规定，蔬菜基地生产经营者未配备蔬菜质量检测设施或者没有对蔬菜质量进行检测的", "市、区、县（市）蔬菜行政主管部门", "", .deadline, "改正"⟩
theorem rule_3da03c6a3dc5_29 (e : Evidence) :
    review check_3da03c6a3dc5_29 e = .matched ↔ matched check_3da03c6a3dc5_29 e :=
  matched_iff check_3da03c6a3dc5_29 e
example : tests check_3da03c6a3dc5_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第三十一条（节选）　120急救（指挥）中心及其工作人员违反本条例第七条、第八条、第十九条第一款有关规定的，由卫生行政主管部门责令改正；
责令事项核对
-/
def check_83b81b3316f7_31 : Rule := ⟨"120急救（指挥）中心及其工作人员违反本条例第七条、第八条、第十九条第一款有关规定的", "卫生行政主管部门", "", .unmarked, "改正"⟩
theorem rule_83b81b3316f7_31 (e : Evidence) :
    review check_83b81b3316f7_31 e = .matched ↔ matched check_83b81b3316f7_31 e :=
  matched_iff check_83b81b3316f7_31 e
example : tests check_83b81b3316f7_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第三十三条（节选）　违反本条例第十八条、第二十六条规定，未征求长沙铜官窑遗址保护管理机构意见的，由市文化行政主管部门责令改正。
责令事项核对
-/
def check_ccf8c61819f7_33 : Rule := ⟨"违反本条例第十八条、第二十六条规定，未征求长沙铜官窑遗址保护管理机构意见的", "市文化行政主管部门", "", .unmarked, "改正"⟩
theorem rule_ccf8c61819f7_33 (e : Evidence) :
    review check_ccf8c61819f7_33 e = .matched ↔ matched check_ccf8c61819f7_33 e :=
  matched_iff check_ccf8c61819f7_33 e
example : tests check_ccf8c61819f7_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第三十四条（节选）　违反本条例第三十条规定，扰乱长沙铜官窑遗址保护范围和建设控制地带内经营管理秩序的，由相关行政管理部门责令改正，
责令事项核对
-/
def check_ccf8c61819f7_34 : Rule := ⟨"违反本条例第三十条规定，扰乱长沙铜官窑遗址保护范围和建设控制地带内经营管理秩序的", "相关行政管理部门", "", .unmarked, "改正"⟩
theorem rule_ccf8c61819f7_34 (e : Evidence) :
    review check_ccf8c61819f7_34 e = .matched ↔ matched check_ccf8c61819f7_34 e :=
  matched_iff check_ccf8c61819f7_34 e
example : tests check_ccf8c61819f7_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
