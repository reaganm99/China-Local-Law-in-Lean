import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第八十九条（节选）　违反本规定第六十四条第一款规定，物业出售人未按规定交纳专项维修资金的，由区房屋行政管理部门责令限期改正，
限期指令核对
-/
def check_8951bc663b8b_89 : Rule := ⟨"违反本规定第六十四条第一款规定，物业出售人未按规定交纳专项维修资金的", "区房屋行政管理部门", "", .deadline, "改正"⟩
theorem rule_8951bc663b8b_89 (e : Evidence) :
    review check_8951bc663b8b_89 e = .matched ↔ matched check_8951bc663b8b_89 e :=
  matched_iff check_8951bc663b8b_89 e
example : tests check_8951bc663b8b_89 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第五十八条（节选）　违反本条例第三十六条第一款第二项规定，承租人未及时返还房屋的，由区房屋管理部门责令限期改正；
限期指令核对
-/
def check_c9246deba8e8_58 : Rule := ⟨"违反本条例第三十六条第一款第二项规定，承租人未及时返还房屋的", "区房屋管理部门", "", .deadline, "改正"⟩
theorem rule_c9246deba8e8_58 (e : Evidence) :
    review check_c9246deba8e8_58 e = .matched ↔ matched check_c9246deba8e8_58 e :=
  matched_iff check_c9246deba8e8_58 e
example : tests check_c9246deba8e8_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第五十六条（节选）　用人单位未按照本条例规定与劳动者订立书面劳动合同的，由劳动保障行政部门责令限期改正，
限期指令核对
-/
def check_0c5515efa38c_56 : Rule := ⟨"用人单位未按照本条例规定与劳动者订立书面劳动合同的", "劳动保障行政部门", "", .deadline, "改正"⟩
theorem rule_0c5515efa38c_56 (e : Evidence) :
    review check_0c5515efa38c_56 e = .matched ↔ matched check_0c5515efa38c_56 e :=
  matched_iff check_0c5515efa38c_56 e
example : tests check_0c5515efa38c_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第三十一条（节选）　建设单位违反本条例第二十三条第一款规定，未按照规划预留横向连通位置，或者未按照要求对横向连通位置进行衔接的，由规划资源行政管理部门责令改正，
责令事项核对
-/
def check_4e0a855a74b7_31 : Rule := ⟨"建设单位违反本条例第二十三条第一款规定，未按照规划预留横向连通位置，或者未按照要求对横向连通位置进行衔接的", "规划资源行政管理部门", "", .unmarked, "改正"⟩
theorem rule_4e0a855a74b7_31 (e : Evidence) :
    review check_4e0a855a74b7_31 e = .matched ↔ matched check_4e0a855a74b7_31 e :=
  matched_iff check_4e0a855a74b7_31 e
example : tests check_4e0a855a74b7_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第五十八条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由规划行政管理部门责令停止建设；
责令事项核对
-/
def check_f9563f9fdfd6_58 : Rule := ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "规划行政管理部门", "", .unmarked, "停止建设"⟩
theorem rule_f9563f9fdfd6_58 (e : Evidence) :
    review check_f9563f9fdfd6_58 e = .matched ↔ matched check_f9563f9fdfd6_58 e :=
  matched_iff check_f9563f9fdfd6_58 e
example : tests check_f9563f9fdfd6_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第八十七条（节选）　违反本条例第四十条规定，尾气排放车载诊断系统报警后，未及时送修的，轻型车行驶超过二百公里行驶里程、重型车行驶超过二十四小时行驶时间的，由生态环境部门责令改正，
责令事项核对
-/
def check_8cf39f0bccc5_87 : Rule := ⟨"违反本条例第四十条规定，尾气排放车载诊断系统报警后，未及时送修的，轻型车行驶超过二百公里行驶里程、重型车行驶超过二十四小时行驶时间的", "生态环境部门", "", .unmarked, "改正"⟩
theorem rule_8cf39f0bccc5_87 (e : Evidence) :
    review check_8cf39f0bccc5_87 e = .matched ↔ matched check_8cf39f0bccc5_87 e :=
  matched_iff check_8cf39f0bccc5_87 e
example : tests check_8cf39f0bccc5_87 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第十九条（节选）　公共场所的招牌、设施等的用字违反本办法关于国家通用语言文字使用的规定的，由城市管理行政执法部门责令改正；
责令事项核对
-/
def check_073535fbf1cb_19 : Rule := ⟨"公共场所的招牌、设施等的用字违反本办法关于国家通用语言文字使用的规定的", "城市管理行政执法部门", "", .unmarked, "改正"⟩
theorem rule_073535fbf1cb_19 (e : Evidence) :
    review check_073535fbf1cb_19 e = .matched ↔ matched check_073535fbf1cb_19 e :=
  matched_iff check_073535fbf1cb_19 e
example : tests check_073535fbf1cb_19 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第三十三条（节选）　违反本办法第七条第四款规定，邮政企业擅自转让或者改变划拨土地和配套建设的邮政营业场所、邮件处理场所用途的，由市邮政管理部门责令限期改正；
限期指令核对
-/
def check_363926a23f66_33 : Rule := ⟨"违反本办法第七条第四款规定，邮政企业擅自转让或者改变划拨土地和配套建设的邮政营业场所、邮件处理场所用途的", "市邮政管理部门", "", .deadline, "改正"⟩
theorem rule_363926a23f66_33 (e : Evidence) :
    review check_363926a23f66_33 e = .matched ↔ matched check_363926a23f66_33 e :=
  matched_iff check_363926a23f66_33 e
example : tests check_363926a23f66_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第七十八条（节选）　违反本条例第四十一条第二款规定，虚构用工信息办理就业参保登记手续的，由人力资源社会保障部门责令改正，
责令事项核对
-/
def check_cec54cbf2876_78 : Rule := ⟨"违反本条例第四十一条第二款规定，虚构用工信息办理就业参保登记手续的", "人力资源社会保障部门", "", .unmarked, "改正"⟩
theorem rule_cec54cbf2876_78 (e : Evidence) :
    review check_cec54cbf2876_78 e = .matched ↔ matched check_cec54cbf2876_78 e :=
  matched_iff check_cec54cbf2876_78 e
example : tests check_cec54cbf2876_78 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第五十九条（节选）　违反本条例第四十二条第三款规定，评审专家未客观、公正履行职责的，由市建设行政管理部门责令改正；
责令事项核对
-/
def check_0520e5e1d2ae_59 : Rule := ⟨"违反本条例第四十二条第三款规定，评审专家未客观、公正履行职责的", "市建设行政管理部门", "", .unmarked, "改正"⟩
theorem rule_0520e5e1d2ae_59 (e : Evidence) :
    review check_0520e5e1d2ae_59 e = .matched ↔ matched check_0520e5e1d2ae_59 e :=
  matched_iff check_0520e5e1d2ae_59 e
example : tests check_0520e5e1d2ae_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第七十三条（节选）　无障碍设施管理责任人不履行维护管理职责，致使无障碍设施无法正常、安全使用的，由交通、城管执法等相关部门责令限期改正；
限期指令核对
-/
def check_8ffd735b1987_73 : Rule := ⟨"无障碍设施管理责任人不履行维护管理职责，致使无障碍设施无法正常、安全使用的", "交通、城管执法等相关部门", "", .deadline, "改正"⟩
theorem rule_8ffd735b1987_73 (e : Evidence) :
    review check_8ffd735b1987_73 e = .matched ↔ matched check_8ffd735b1987_73 e :=
  matched_iff check_8ffd735b1987_73 e
example : tests check_8ffd735b1987_73 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第七十六条（节选）　有义务提供无障碍信息的主体未依法提供的，由经济信息化、网信、广播电视、新闻出版等有关主管部门责令限期改正。
限期指令核对
-/
def check_8ffd735b1987_76 : Rule := ⟨"有义务提供无障碍信息的主体未依法提供的", "经济信息化、网信、广播电视、新闻出版等有关主管部门", "", .deadline, "改正"⟩
theorem rule_8ffd735b1987_76 (e : Evidence) :
    review check_8ffd735b1987_76 e = .matched ↔ matched check_8ffd735b1987_76 e :=
  matched_iff check_8ffd735b1987_76 e
example : tests check_8ffd735b1987_76 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第四十条（节选）　违反本条例第十一条第一款、第十五条第一款规定，检验检测机构和人员不再符合资质许可或者执业资格条件仍继续从事相应检验检测活动的，由检验检测监督管理部门责令限期改正；
限期指令核对
-/
def check_7efc45a17005_40 : Rule := ⟨"违反本条例第十一条第一款、第十五条第一款规定，检验检测机构和人员不再符合资质许可或者执业资格条件仍继续从事相应检验检测活动的", "检验检测监督管理部门", "", .deadline, "改正"⟩
theorem rule_7efc45a17005_40 (e : Evidence) :
    review check_7efc45a17005_40 e = .matched ↔ matched check_7efc45a17005_40 e :=
  matched_iff check_7efc45a17005_40 e
example : tests check_7efc45a17005_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第四十一条（节选）　违反本条例第十二条第一款规定，检验检测机构未在经营场所、官方网站、网络交易平台经营活动主页面的醒目位置公示相关信息的，由检验检测监督管理部门责令限期改正；
限期指令核对
-/
def check_7efc45a17005_41 : Rule := ⟨"违反本条例第十二条第一款规定，检验检测机构未在经营场所、官方网站、网络交易平台经营活动主页面的醒目位置公示相关信息的", "检验检测监督管理部门", "", .deadline, "改正"⟩
theorem rule_7efc45a17005_41 (e : Evidence) :
    review check_7efc45a17005_41 e = .matched ↔ matched check_7efc45a17005_41 e :=
  matched_iff check_7efc45a17005_41 e
example : tests check_7efc45a17005_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第五十八条（节选）　违反本条例第二十六条第一款规定，管理责任人未按照要求设置收集容器、设施的，由城管执法部门责令限期改正；
限期指令核对
-/
def check_247de5fb2342_58 : Rule := ⟨"违反本条例第二十六条第一款规定，管理责任人未按照要求设置收集容器、设施的", "城管执法部门", "", .deadline, "改正"⟩
theorem rule_247de5fb2342_58 (e : Evidence) :
    review check_247de5fb2342_58 e = .matched ↔ matched check_247de5fb2342_58 e :=
  matched_iff check_247de5fb2342_58 e
example : tests check_247de5fb2342_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第七十条（节选）　不符合心理咨询人员从业要求的人员，违反本条例第二十四条第一款规定，从事心理咨询服务的，由卫生计生部门责令改正，
责令事项核对
-/
def check_fa1fa3a5574d_70 : Rule := ⟨"不符合心理咨询人员从业要求的人员，违反本条例第二十四条第一款规定，从事心理咨询服务的", "卫生计生部门", "", .unmarked, "改正"⟩
theorem rule_fa1fa3a5574d_70 (e : Evidence) :
    review check_fa1fa3a5574d_70 e = .matched ↔ matched check_fa1fa3a5574d_70 e :=
  matched_iff check_fa1fa3a5574d_70 e
example : tests check_fa1fa3a5574d_70 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第五十七条（节选）　各级人民政府及其有关部门违反本条例规定，不履行红色资源保护管理法定职责的，由有关主管部门责令改正；
责令事项核对
-/
def check_37432314a98e_57 : Rule := ⟨"各级人民政府及其有关部门违反本条例规定，不履行红色资源保护管理法定职责的", "有关主管部门", "", .unmarked, "改正"⟩
theorem rule_37432314a98e_57 (e : Evidence) :
    review check_37432314a98e_57 e = .matched ↔ matched check_37432314a98e_57 e :=
  matched_iff check_37432314a98e_57 e
example : tests check_37432314a98e_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第七十三条（节选）　违反本条例第五十三条第一款规定，重点用能单位未设立能源管理岗位，聘任能源管理负责人，并报市相关行政管理部门备案的，由市相关行政管理部门责令改正；
责令事项核对
-/
def check_0ed908e1adff_73 : Rule := ⟨"违反本条例第五十三条第一款规定，重点用能单位未设立能源管理岗位，聘任能源管理负责人，并报市相关行政管理部门备案的", "市相关行政管理部门", "", .unmarked, "改正"⟩
theorem rule_0ed908e1adff_73 (e : Evidence) :
    review check_0ed908e1adff_73 e = .matched ↔ matched check_0ed908e1adff_73 e :=
  matched_iff check_0ed908e1adff_73 e
example : tests check_0ed908e1adff_73 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第四十七条（节选）　行业协会商会有违反本条例第三十一条第二项规定行为的，由登记管理机关责令限期改正，
限期指令核对
-/
def check_3795c534d58a_47 : Rule := ⟨"行业协会商会有违反本条例第三十一条第二项规定行为的", "登记管理机关", "", .deadline, "改正"⟩
theorem rule_3795c534d58a_47 (e : Evidence) :
    review check_3795c534d58a_47 e = .matched ↔ matched check_3795c534d58a_47 e :=
  matched_iff check_3795c534d58a_47 e
example : tests check_3795c534d58a_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第五十三条（节选）　违反本条例规定，向排水管道排放施工泥浆，倾倒垃圾、杂物，或者擅自封堵排水管道的，由水行政主管部门责令限期改正，
限期指令核对
-/
def check_80cb2a349fed_53 : Rule := ⟨"违反本条例规定，向排水管道排放施工泥浆，倾倒垃圾、杂物，或者擅自封堵排水管道的", "水行政主管部门", "", .deadline, "改正"⟩
theorem rule_80cb2a349fed_53 (e : Evidence) :
    review check_80cb2a349fed_53 e = .matched ↔ matched check_80cb2a349fed_53 e :=
  matched_iff check_80cb2a349fed_53 e
example : tests check_80cb2a349fed_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第二十八条（节选）　违反本条例第十一条第二款第四项规定，在饮用水水源一级保护区内使用化肥和化学农药的，由农业行政管理部门责令改正，
责令事项核对
-/
def check_7cffcf441d6c_28 : Rule := ⟨"违反本条例第十一条第二款第四项规定，在饮用水水源一级保护区内使用化肥和化学农药的", "农业行政管理部门", "", .unmarked, "改正"⟩
theorem rule_7cffcf441d6c_28 (e : Evidence) :
    review check_7cffcf441d6c_28 e = .matched ↔ matched check_7cffcf441d6c_28 e :=
  matched_iff check_7cffcf441d6c_28 e
example : tests check_7cffcf441d6c_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
