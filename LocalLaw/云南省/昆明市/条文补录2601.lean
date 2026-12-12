import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第二十六条（节选）　违反本条例第十五条、第十六条第二款规定建设的，由城乡规划行政主管部门责令限期改正，
限期指令核对
-/
def check_2bcc2f292a39_26 : Rule := ⟨"违反本条例第十五条、第十六条第二款规定建设的", "城乡规划行政主管部门", "", .deadline, "改正"⟩
theorem rule_2bcc2f292a39_26 (e : Evidence) :
    review check_2bcc2f292a39_26 e = .matched ↔ matched check_2bcc2f292a39_26 e :=
  matched_iff check_2bcc2f292a39_26 e
example : tests check_2bcc2f292a39_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第二十七条（节选）　违反本条例第十五条、第十七条规定转让、出租的，由国土资源行政主管部门责令限期改正，
限期指令核对
-/
def check_2bcc2f292a39_27 : Rule := ⟨"违反本条例第十五条、第十七条规定转让、出租的", "国土资源行政主管部门", "", .deadline, "改正"⟩
theorem rule_2bcc2f292a39_27 (e : Evidence) :
    review check_2bcc2f292a39_27 e = .matched ↔ matched check_2bcc2f292a39_27 e :=
  matched_iff check_2bcc2f292a39_27 e
example : tests check_2bcc2f292a39_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第二十三条（节选）　公园管理单位未按照本条例规定履行相应职责的，由园林绿化行政管理部门责令限期改正；
限期指令核对
-/
def check_e033b96895f6_23 : Rule := ⟨"公园管理单位未按照本条例规定履行相应职责的", "园林绿化行政管理部门", "", .deadline, "改正"⟩
theorem rule_e033b96895f6_23 (e : Evidence) :
    review check_e033b96895f6_23 e = .matched ↔ matched check_e033b96895f6_23 e :=
  matched_iff check_e033b96895f6_23 e
example : tests check_e033b96895f6_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第二十九条（节选）　违反本条例第十四条规定的，由农业（畜牧）行政管理部门责令限期改正，
限期指令核对
-/
def check_989a2c6474d8_29 : Rule := ⟨"违反本条例第十四条规定的", "农业（畜牧）行政管理部门", "", .deadline, "改正"⟩
theorem rule_989a2c6474d8_29 (e : Evidence) :
    review check_989a2c6474d8_29 e = .matched ↔ matched check_989a2c6474d8_29 e :=
  matched_iff check_989a2c6474d8_29 e
example : tests check_989a2c6474d8_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第五十三条（节选）　违反本条例规定，新建住宅小区未按照要求配套建设养老服务设施的，由城市管理综合执法部门责令限期改正，
限期指令核对
-/
def check_314241a8136c_53 : Rule := ⟨"违反本条例规定，新建住宅小区未按照要求配套建设养老服务设施的", "城市管理综合执法部门", "", .deadline, "改正"⟩
theorem rule_314241a8136c_53 (e : Evidence) :
    review check_314241a8136c_53 e = .matched ↔ matched check_314241a8136c_53 e :=
  matched_iff check_314241a8136c_53 e
example : tests check_314241a8136c_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第二十八条（节选）　按照本条例应当编制发展规划而未编制，违反法定权限和程序编制发展规划，或者擅自调整发展规划的，由同级人民政府责令改正；
责令事项核对
-/
def check_849a9b82c6da_28 : Rule := ⟨"按照本条例应当编制发展规划而未编制，违反法定权限和程序编制发展规划，或者擅自调整发展规划的", "同级人民政府", "", .unmarked, "改正"⟩
theorem rule_849a9b82c6da_28 (e : Evidence) :
    review check_849a9b82c6da_28 e = .matched ↔ matched check_849a9b82c6da_28 e :=
  matched_iff check_849a9b82c6da_28 e
example : tests check_849a9b82c6da_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第四十二条（节选）　违反本条例第二十九条、第三十条规定，擅自占用城镇绿地、临时占用绿地超出报批时限或者改变绿地性质到期未还建的，由县（市、区）绿化行政管理部门责令限期改正；
限期指令核对
-/
def check_9068056a7dfd_42 : Rule := ⟨"违反本条例第二十九条、第三十条规定，擅自占用城镇绿地、临时占用绿地超出报批时限或者改变绿地性质到期未还建的", "县（市、区）绿化行政管理部门", "", .deadline, "改正"⟩
theorem rule_9068056a7dfd_42 (e : Evidence) :
    review check_9068056a7dfd_42 e = .matched ↔ matched check_9068056a7dfd_42 e :=
  matched_iff check_9068056a7dfd_42 e
example : tests check_9068056a7dfd_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第五十五条（节选）　违反本条例规定，在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆的，由农业农村主管部门责令改正，
责令事项核对
-/
def check_2de1d706e95b_55 : Rule := ⟨"违反本条例规定，在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆的", "农业农村主管部门", "", .unmarked, "改正"⟩
theorem rule_2de1d706e95b_55 (e : Evidence) :
    review check_2de1d706e95b_55 e = .matched ↔ matched check_2de1d706e95b_55 e :=
  matched_iff check_2de1d706e95b_55 e
example : tests check_2de1d706e95b_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第四十五条（节选）　工程建设领域建设单位未按照规定缴存工资保证金的，由市、县（市、区）人力资源社会保障部门责令限期改正；
限期指令核对
-/
def check_3aa9a383fe68_45 : Rule := ⟨"工程建设领域建设单位未按照规定缴存工资保证金的", "市、县（市、区）人力资源社会保障部门", "", .deadline, "改正"⟩
theorem rule_3aa9a383fe68_45 (e : Evidence) :
    review check_3aa9a383fe68_45 e = .matched ↔ matched check_3aa9a383fe68_45 e :=
  matched_iff check_3aa9a383fe68_45 e
example : tests check_3aa9a383fe68_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第二十条（节选）　民办学校未为教职工办理人事代理手续或者未按规定设立风险保证金的，由相关行政部门责令限期改正；
限期指令核对
-/
def check_21dfa473474e_20 : Rule := ⟨"民办学校未为教职工办理人事代理手续或者未按规定设立风险保证金的", "相关行政部门", "", .deadline, "改正"⟩
theorem rule_21dfa473474e_20 (e : Evidence) :
    review check_21dfa473474e_20 e = .matched ↔ matched check_21dfa473474e_20 e :=
  matched_iff check_21dfa473474e_20 e
example : tests check_21dfa473474e_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第三十八条（节选）　违反本条例第十七条第二项至五项规定之一的，由燃气管理部门责令限期改正，
限期指令核对
-/
def check_e1db376a4822_38 : Rule := ⟨"违反本条例第十七条第二项至五项规定之一的", "燃气管理部门", "", .deadline, "改正"⟩
theorem rule_e1db376a4822_38 (e : Evidence) :
    review check_e1db376a4822_38 e = .matched ↔ matched check_e1db376a4822_38 e :=
  matched_iff check_e1db376a4822_38 e
example : tests check_e1db376a4822_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第四十二条（节选）　违反本条例规定，未经批准从事生活垃圾经营性清扫、收集、运输或者处置活动的，由城市管理部门责令停止违法行为，
责令事项核对
-/
def check_8e05d4791ce3_42 : Rule := ⟨"违反本条例规定，未经批准从事生活垃圾经营性清扫、收集、运输或者处置活动的", "城市管理部门", "", .unmarked, "停止违法行为"⟩
theorem rule_8e05d4791ce3_42 (e : Evidence) :
    review check_8e05d4791ce3_42 e = .matched ↔ matched check_8e05d4791ce3_42 e :=
  matched_iff check_8e05d4791ce3_42 e
example : tests check_8e05d4791ce3_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第四十八条（节选）　虚报、冒领、贪污、挪用、截留用于科学技术进步与创新的财政性资金或者社会捐赠资金的，由有关主管部门责令改正，
责令事项核对
-/
def check_9a320f1e1525_48 : Rule := ⟨"虚报、冒领、贪污、挪用、截留用于科学技术进步与创新的财政性资金或者社会捐赠资金的", "有关主管部门", "", .unmarked, "改正"⟩
theorem rule_9a320f1e1525_48 (e : Evidence) :
    review check_9a320f1e1525_48 e = .matched ↔ matched check_9a320f1e1525_48 e :=
  matched_iff check_9a320f1e1525_48 e
example : tests check_9a320f1e1525_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第三十一条（节选）　非物质文化遗产代表性项目保护责任单位、代表性传承人、保护传承基地被举报或者经检查发现不履行保护传承义务的，由市、县（市、区）文化行政主管部门责令限期改正；
限期指令核对
-/
def check_7574ffbe1e09_31 : Rule := ⟨"非物质文化遗产代表性项目保护责任单位、代表性传承人、保护传承基地被举报或者经检查发现不履行保护传承义务的", "市、县（市、区）文化行政主管部门", "", .deadline, "改正"⟩
theorem rule_7574ffbe1e09_31 (e : Evidence) :
    review check_7574ffbe1e09_31 e = .matched ↔ matched check_7574ffbe1e09_31 e :=
  matched_iff check_7574ffbe1e09_31 e
example : tests check_7574ffbe1e09_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
