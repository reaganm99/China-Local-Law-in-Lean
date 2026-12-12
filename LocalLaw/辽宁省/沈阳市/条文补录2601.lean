import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第三十一条（节选）　区、县（市）人民政府违反本条例第五条规定，未履行义务教育经费保障职责的，由市人民政府责令限期改正；
限期指令核对
-/
def check_2f77d31f0e78_31 : Rule := ⟨"区、县（市）人民政府违反本条例第五条规定，未履行义务教育经费保障职责的", "市人民政府", "", .deadline, "改正"⟩
theorem rule_2f77d31f0e78_31 (e : Evidence) :
    review check_2f77d31f0e78_31 e = .matched ↔ matched check_2f77d31f0e78_31 e :=
  matched_iff check_2f77d31f0e78_31 e
example : tests check_2f77d31f0e78_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第六十三条（节选）　违反本条例第四十条规定，配套建设的环境卫生设施未经验收或者验收不合格投入使用的，由行政执法部门责令限期改正，
限期指令核对
-/
def check_2f130a0cf90e_63 : Rule := ⟨"违反本条例第四十条规定，配套建设的环境卫生设施未经验收或者验收不合格投入使用的", "行政执法部门", "", .deadline, "改正"⟩
theorem rule_2f130a0cf90e_63 (e : Evidence) :
    review check_2f130a0cf90e_63 e = .matched ↔ matched check_2f130a0cf90e_63 e :=
  matched_iff check_2f130a0cf90e_63 e
example : tests check_2f130a0cf90e_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第五十条（节选）　违反本条例规定，建筑工程施工、道路与管线施工、绿化建设和养护作业未采取相应防尘措施的，由城乡建设等相关职能部门责令改正，
责令事项核对
-/
def check_98dd6e7f29af_50 : Rule := ⟨"违反本条例规定，建筑工程施工、道路与管线施工、绿化建设和养护作业未采取相应防尘措施的", "城乡建设等相关职能部门", "", .unmarked, "改正"⟩
theorem rule_98dd6e7f29af_50 (e : Evidence) :
    review check_98dd6e7f29af_50 e = .matched ↔ matched check_98dd6e7f29af_50 e :=
  matched_iff check_98dd6e7f29af_50 e
example : tests check_98dd6e7f29af_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第三十条（节选）　违反本条例第十五条第二款规定，未经批准擅自拆除居家养老服务设施或者改变其用途的，由民政部门责令限期改正；
限期指令核对
-/
def check_cc39fc899056_30 : Rule := ⟨"违反本条例第十五条第二款规定，未经批准擅自拆除居家养老服务设施或者改变其用途的", "民政部门", "", .deadline, "改正"⟩
theorem rule_cc39fc899056_30 (e : Evidence) :
    review check_cc39fc899056_30 e = .matched ↔ matched check_cc39fc899056_30 e :=
  matched_iff check_cc39fc899056_30 e
example : tests check_cc39fc899056_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第二十三条（节选）　建设单位违反本条例第九条第一款规定，工业热力建设工程未组织竣工验收或者验收不合格擅自投入使用的，由城乡建设主管部门责令改正，
责令事项核对
-/
def check_e37fe7aefd50_23 : Rule := ⟨"建设单位违反本条例第九条第一款规定，工业热力建设工程未组织竣工验收或者验收不合格擅自投入使用的", "城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_e37fe7aefd50_23 (e : Evidence) :
    review check_e37fe7aefd50_23 e = .matched ↔ matched check_e37fe7aefd50_23 e :=
  matched_iff check_e37fe7aefd50_23 e
example : tests check_e37fe7aefd50_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第三十六条（节选）　违反本条例规定，建设单位对不符合民用建筑节能强制性标准的建筑项目出具竣工验收合格报告的，由建设行政主管部门责令改正，
责令事项核对
-/
def check_55810b30d087_36 : Rule := ⟨"违反本条例规定，建设单位对不符合民用建筑节能强制性标准的建筑项目出具竣工验收合格报告的", "建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_55810b30d087_36 (e : Evidence) :
    review check_55810b30d087_36 e = .matched ↔ matched check_55810b30d087_36 e :=
  matched_iff check_55810b30d087_36 e
example : tests check_55810b30d087_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第五十九条（节选）　违反本条例规定，虚报、冒领、贪污、挪用、截留用于科学技术进步的财政性资金或者社会捐赠资金的，由有关主管部门责令改正，
责令事项核对
-/
def check_c66ead70a2b7_59 : Rule := ⟨"违反本条例规定，虚报、冒领、贪污、挪用、截留用于科学技术进步的财政性资金或者社会捐赠资金的", "有关主管部门", "", .unmarked, "改正"⟩
theorem rule_c66ead70a2b7_59 (e : Evidence) :
    review check_c66ead70a2b7_59 e = .matched ↔ matched check_c66ead70a2b7_59 e :=
  matched_iff check_c66ead70a2b7_59 e
example : tests check_c66ead70a2b7_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第三十二条（节选）　违反本条例第九条规定，建设单位在新建、改建、扩建城镇居民楼时，未按照国家规定的标准设置信报箱的，由邮政管理部门责令限期改正。
限期指令核对
-/
def check_b4208d65eeef_32 : Rule := ⟨"违反本条例第九条规定，建设单位在新建、改建、扩建城镇居民楼时，未按照国家规定的标准设置信报箱的", "邮政管理部门", "", .deadline, "改正"⟩
theorem rule_b4208d65eeef_32 (e : Evidence) :
    review check_b4208d65eeef_32 e = .matched ↔ matched check_b4208d65eeef_32 e :=
  matched_iff check_b4208d65eeef_32 e
example : tests check_b4208d65eeef_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
