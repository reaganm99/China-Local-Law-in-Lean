import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第四十条（节选）　违反本条例第二十一条第四项规定，物业服务人采取停止供水、供电、供气、供热或者限制业主及其车辆出入等方式催收物业费的，由城市管理部门责令限期改正；
限期指令核对
-/
def check_edf1389b5a53_40 : Rule := ⟨"违反本条例第二十一条第四项规定，物业服务人采取停止供水、供电、供气、供热或者限制业主及其车辆出入等方式催收物业费的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_edf1389b5a53_40 (e : Evidence) :
    review check_edf1389b5a53_40 e = .matched ↔ matched check_edf1389b5a53_40 e :=
  matched_iff check_edf1389b5a53_40 e
example : tests check_edf1389b5a53_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第四十二条（节选）　违反本条例第二十三条规定，物业服务人未按照规定如实公开并及时更新有关信息的，由城市管理部门责令限期改正；
限期指令核对
-/
def check_edf1389b5a53_42 : Rule := ⟨"违反本条例第二十三条规定，物业服务人未按照规定如实公开并及时更新有关信息的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_edf1389b5a53_42 (e : Evidence) :
    review check_edf1389b5a53_42 e = .matched ↔ matched check_edf1389b5a53_42 e :=
  matched_iff check_edf1389b5a53_42 e
example : tests check_edf1389b5a53_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第二十五条（节选）　违反本条例第九条规定，装修人应当在开工前委托检测鉴定机构进行安全性鉴定而未委托进行鉴定或者经鉴定属于危险房屋，在未采取加固、维修等技术措施解除危险前仍进行装饰装修的，由住房和城乡建设行政主管部门责令改正。
责令事项核对
-/
def check_0ce9a52758d8_25 : Rule := ⟨"违反本条例第九条规定，装修人应当在开工前委托检测鉴定机构进行安全性鉴定而未委托进行鉴定或者经鉴定属于危险房屋，在未采取加固、维修等技术措施解除危险前仍进行装饰装修的", "住房和城乡建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_0ce9a52758d8_25 (e : Evidence) :
    review check_0ce9a52758d8_25 e = .matched ↔ matched check_0ce9a52758d8_25 e :=
  matched_iff check_0ce9a52758d8_25 e
example : tests check_0ce9a52758d8_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第三十条（节选）　违反本条例第十四条、第十五条规定，擅自设置大型户外广告设施，影响市容的，由城市管理部门责令停止违法行为，
责令事项核对
-/
def check_5ccb4ed885ae_30 : Rule := ⟨"违反本条例第十四条、第十五条规定，擅自设置大型户外广告设施，影响市容的", "城市管理部门", "", .unmarked, "停止违法行为"⟩
theorem rule_5ccb4ed885ae_30 (e : Evidence) :
    review check_5ccb4ed885ae_30 e = .matched ↔ matched check_5ccb4ed885ae_30 e :=
  matched_iff check_5ccb4ed885ae_30 e
example : tests check_5ccb4ed885ae_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第三十三条（节选）　违反本条例第二十五条规定，设置人未履行相关维护管理责任，对存在安全隐患的户外广告和牌匾标识，未及时维修或者更新的，由城市管理部门责令限期改正，
限期指令核对
-/
def check_5ccb4ed885ae_33 : Rule := ⟨"违反本条例第二十五条规定，设置人未履行相关维护管理责任，对存在安全隐患的户外广告和牌匾标识，未及时维修或者更新的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_5ccb4ed885ae_33 (e : Evidence) :
    review check_5ccb4ed885ae_33 e = .matched ↔ matched check_5ccb4ed885ae_33 e :=
  matched_iff check_5ccb4ed885ae_33 e
example : tests check_5ccb4ed885ae_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第三十四条（节选）　违反本条例第二十六条规定，未进行安全检测并提交年度安全检测报告的，由城市管理部门责令限期改正，
限期指令核对
-/
def check_5ccb4ed885ae_34 : Rule := ⟨"违反本条例第二十六条规定，未进行安全检测并提交年度安全检测报告的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_5ccb4ed885ae_34 (e : Evidence) :
    review check_5ccb4ed885ae_34 e = .matched ↔ matched check_5ccb4ed885ae_34 e :=
  matched_iff check_5ccb4ed885ae_34 e
example : tests check_5ccb4ed885ae_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第三十三条（节选）　违反本条例第十条第十三项规定，在公共场所随地吐痰、乱扔果皮、纸屑和烟头的，由城市管理部门责令纠正违法行为，
责令事项核对
-/
def check_b46706248e9c_33 : Rule := ⟨"违反本条例第十条第十三项规定，在公共场所随地吐痰、乱扔果皮、纸屑和烟头的", "城市管理部门", "", .unmarked, "纠正违法行为"⟩
theorem rule_b46706248e9c_33 (e : Evidence) :
    review check_b46706248e9c_33 e = .matched ↔ matched check_b46706248e9c_33 e :=
  matched_iff check_b46706248e9c_33 e
example : tests check_b46706248e9c_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第四十六条（节选）　违反本条例第九条第一款规定，建设单位采购电梯不符合选型配置要求的，由特种设备安全监督管理部门责令限期改正；
限期指令核对
-/
def check_daae9d32e122_46 : Rule := ⟨"违反本条例第九条第一款规定，建设单位采购电梯不符合选型配置要求的", "特种设备安全监督管理部门", "", .deadline, "改正"⟩
theorem rule_daae9d32e122_46 (e : Evidence) :
    review check_daae9d32e122_46 e = .matched ↔ matched check_daae9d32e122_46 e :=
  matched_iff check_daae9d32e122_46 e
example : tests check_daae9d32e122_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
