import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第三十条（节选）　违反本条例第七条规定，假冒专利的，由市场监管部门责令改正，
责令事项核对
-/
def check_44591fc634ca_30 : Rule := ⟨"违反本条例第七条规定，假冒专利的", "市场监管部门", "", .unmarked, "改正"⟩
theorem rule_44591fc634ca_30 (e : Evidence) :
    review check_44591fc634ca_30 e = .matched ↔ matched check_44591fc634ca_30 e :=
  matched_iff check_44591fc634ca_30 e
example : tests check_44591fc634ca_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第三十一条（节选）　违反本条例第十九条第一款规定，国有资产占有单位未对专利资产进行评估的，由上级主管机关责令改正，
责令事项核对
-/
def check_44591fc634ca_31 : Rule := ⟨"违反本条例第十九条第一款规定，国有资产占有单位未对专利资产进行评估的", "上级主管机关", "", .unmarked, "改正"⟩
theorem rule_44591fc634ca_31 (e : Evidence) :
    review check_44591fc634ca_31 e = .matched ↔ matched check_44591fc634ca_31 e :=
  matched_iff check_44591fc634ca_31 e
example : tests check_44591fc634ca_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第三十条（节选）　违反本条例第二十三条第一款或者第三款规定的，由会展业主管部门责令限期改正；
限期指令核对
-/
def check_4043a63a668d_30 : Rule := ⟨"违反本条例第二十三条第一款或者第三款规定的", "会展业主管部门", "", .deadline, "改正"⟩
theorem rule_4043a63a668d_30 (e : Evidence) :
    review check_4043a63a668d_30 e = .matched ↔ matched check_4043a63a668d_30 e :=
  matched_iff check_4043a63a668d_30 e
example : tests check_4043a63a668d_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第二十七条（节选）　违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由市规划和自然资源主管部门责令停止建设，
责令事项核对
-/
def check_4c9598dcd48e_27 : Rule := ⟨"违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "市规划和自然资源主管部门", "", .unmarked, "停止建设"⟩
theorem rule_4c9598dcd48e_27 (e : Evidence) :
    review check_4c9598dcd48e_27 e = .matched ↔ matched check_4c9598dcd48e_27 e :=
  matched_iff check_4c9598dcd48e_27 e
example : tests check_4c9598dcd48e_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第三十六条（节选）　违反本条例第二十四条规定，建设单位未按照规划预留地下连通工程接口的，或者未按照规划对连通通道进行衔接的，由城市管理综合行政执法部门责令限期改正，
限期指令核对
-/
def check_0b453f2f8185_36 : Rule := ⟨"违反本条例第二十四条规定，建设单位未按照规划预留地下连通工程接口的，或者未按照规划对连通通道进行衔接的", "城市管理综合行政执法部门", "", .deadline, "改正"⟩
theorem rule_0b453f2f8185_36 (e : Evidence) :
    review check_0b453f2f8185_36 e = .matched ↔ matched check_0b453f2f8185_36 e :=
  matched_iff check_0b453f2f8185_36 e
example : tests check_0b453f2f8185_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第五十五条（节选）　违反本条例第四十七条、第四十八条规定的，由城市管理综合行政执法部门责令停止建设，
责令事项核对
-/
def check_9bd4cf5abcf3_55 : Rule := ⟨"违反本条例第四十七条、第四十八条规定的", "城市管理综合行政执法部门", "", .unmarked, "停止建设"⟩
theorem rule_9bd4cf5abcf3_55 (e : Evidence) :
    review check_9bd4cf5abcf3_55 e = .matched ↔ matched check_9bd4cf5abcf3_55 e :=
  matched_iff check_9bd4cf5abcf3_55 e
example : tests check_9bd4cf5abcf3_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第五十五条（节选）　违反本条例第二十五条规定，在本市使用的重型柴油车、重型燃气车和在用的非道路移动机械未按照规定安装远程排放管理车载终端的，由生态环境部门责令改正，
责令事项核对
-/
def check_e5d34c41c2db_55 : Rule := ⟨"违反本条例第二十五条规定，在本市使用的重型柴油车、重型燃气车和在用的非道路移动机械未按照规定安装远程排放管理车载终端的", "生态环境部门", "", .unmarked, "改正"⟩
theorem rule_e5d34c41c2db_55 (e : Evidence) :
    review check_e5d34c41c2db_55 e = .matched ↔ matched check_e5d34c41c2db_55 e :=
  matched_iff check_e5d34c41c2db_55 e
example : tests check_e5d34c41c2db_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第五十六条（节选）　市政工程设施管理维护机构违反本条例规定，未及时对市政工程设施进行养护、维修的，由市政工程设施主管部门责令限期改正，
限期指令核对
-/
def check_9d62371b0773_56 : Rule := ⟨"市政工程设施管理维护机构违反本条例规定，未及时对市政工程设施进行养护、维修的", "市政工程设施主管部门", "", .deadline, "改正"⟩
theorem rule_9d62371b0773_56 (e : Evidence) :
    review check_9d62371b0773_56 e = .matched ↔ matched check_9d62371b0773_56 e :=
  matched_iff check_9d62371b0773_56 e
example : tests check_9d62371b0773_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第三十八条（节选）　违反本条例第二十四条规定，未在规定期限内将文物拍摄情况或者活动情况向市、区（市）县文物主管部门报告的，由市、区（市）县文物主管部门责令限期改正；
限期指令核对
-/
def check_188a14e6b874_38 : Rule := ⟨"违反本条例第二十四条规定，未在规定期限内将文物拍摄情况或者活动情况向市、区（市）县文物主管部门报告的", "市、区（市）县文物主管部门", "", .deadline, "改正"⟩
theorem rule_188a14e6b874_38 (e : Evidence) :
    review check_188a14e6b874_38 e = .matched ↔ matched check_188a14e6b874_38 e :=
  matched_iff check_188a14e6b874_38 e
example : tests check_188a14e6b874_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第四十条（节选）　违反本条例第二十五条第一款第一、二项规定情形之一的，由市、县（市、区）人民政府消防救援部门责令改正，
责令事项核对
-/
def check_1fe73089caaf_40 : Rule := ⟨"违反本条例第二十五条第一款第一、二项规定情形之一的", "市、县（市、区）人民政府消防救援部门", "", .unmarked, "改正"⟩
theorem rule_1fe73089caaf_40 (e : Evidence) :
    review check_1fe73089caaf_40 e = .matched ↔ matched check_1fe73089caaf_40 e :=
  matched_iff check_1fe73089caaf_40 e
example : tests check_1fe73089caaf_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第四十六条（节选）　违反本条例第十九条第一款规定，擅自改变农用地用途的，由土地行政主管部门责令限期改正，
限期指令核对
-/
def check_ab30fc61aa5b_46 : Rule := ⟨"违反本条例第十九条第一款规定，擅自改变农用地用途的", "土地行政主管部门", "", .deadline, "改正"⟩
theorem rule_ab30fc61aa5b_46 (e : Evidence) :
    review check_ab30fc61aa5b_46 e = .matched ↔ matched check_ab30fc61aa5b_46 e :=
  matched_iff check_ab30fc61aa5b_46 e
example : tests check_ab30fc61aa5b_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第三十五条（节选）　违反本条例第十九条第二款规定，社区教育机构和其他面向社区居民的社会教育培训机构在统计工作中提供虚假数据的，由教育主管部门责令改正；
责令事项核对
-/
def check_946588ca726c_35 : Rule := ⟨"违反本条例第十九条第二款规定，社区教育机构和其他面向社区居民的社会教育培训机构在统计工作中提供虚假数据的", "教育主管部门", "", .unmarked, "改正"⟩
theorem rule_946588ca726c_35 (e : Evidence) :
    review check_946588ca726c_35 e = .matched ↔ matched check_946588ca726c_35 e :=
  matched_iff check_946588ca726c_35 e
example : tests check_946588ca726c_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第五十条（节选）　违反本条例第十九条第二款规定，施工单位未按照绿色建筑有关要求组织施工的，由住建主管部门责令限期改正；
限期指令核对
-/
def check_f0914e60044f_50 : Rule := ⟨"违反本条例第十九条第二款规定，施工单位未按照绿色建筑有关要求组织施工的", "住建主管部门", "", .deadline, "改正"⟩
theorem rule_f0914e60044f_50 (e : Evidence) :
    review check_f0914e60044f_50 e = .matched ↔ matched check_f0914e60044f_50 e :=
  matched_iff check_f0914e60044f_50 e
example : tests check_f0914e60044f_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第三十三条（节选）　违反本条例第八条第四款规定，电动自行车生产者出厂销售不含蓄电池、充电器等关键零部件的非完整电动自行车的，由市场监管部门责令改正，
责令事项核对
-/
def check_096caa27ca8f_33 : Rule := ⟨"违反本条例第八条第四款规定，电动自行车生产者出厂销售不含蓄电池、充电器等关键零部件的非完整电动自行车的", "市场监管部门", "", .unmarked, "改正"⟩
theorem rule_096caa27ca8f_33 (e : Evidence) :
    review check_096caa27ca8f_33 e = .matched ↔ matched check_096caa27ca8f_33 e :=
  matched_iff check_096caa27ca8f_33 e
example : tests check_096caa27ca8f_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第三十八条（节选）　违反本条例第二十三条规定，使用非机动车从事快递、物流、外卖等配送活动的企业不履行企业安全管理规定和交通安全管理义务的，由行业主管部门责令改正，
责令事项核对
-/
def check_096caa27ca8f_38 : Rule := ⟨"违反本条例第二十三条规定，使用非机动车从事快递、物流、外卖等配送活动的企业不履行企业安全管理规定和交通安全管理义务的", "行业主管部门", "", .unmarked, "改正"⟩
theorem rule_096caa27ca8f_38 (e : Evidence) :
    review check_096caa27ca8f_38 e = .matched ↔ matched check_096caa27ca8f_38 e :=
  matched_iff check_096caa27ca8f_38 e
example : tests check_096caa27ca8f_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第三十五条（节选）　违反本条例规定，擅自改变农用地用途的，由市、县（市）国土资源主管部门责令限期改正，
限期指令核对
-/
def check_e581c3678186_35 : Rule := ⟨"违反本条例规定，擅自改变农用地用途的", "市、县（市）国土资源主管部门", "", .deadline, "改正"⟩
theorem rule_e581c3678186_35 (e : Evidence) :
    review check_e581c3678186_35 e = .matched ↔ matched check_e581c3678186_35 e :=
  matched_iff check_e581c3678186_35 e
example : tests check_e581c3678186_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
