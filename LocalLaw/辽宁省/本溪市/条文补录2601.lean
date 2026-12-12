import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第二十五条（节选）　违反本条例规定，进行毁林开荒、小开荒、采石、采砂、采土或者其他活动，造成林木毁坏的，由县级以上人民政府林草部门责令停止违法行为，
责令事项核对
-/
def check_3672ba66ac04_25 : Rule := ⟨"违反本条例规定，进行毁林开荒、小开荒、采石、采砂、采土或者其他活动，造成林木毁坏的", "县级以上人民政府林草部门", "", .unmarked, "停止违法行为"⟩
theorem rule_3672ba66ac04_25 (e : Evidence) :
    review check_3672ba66ac04_25 e = .matched ↔ matched check_3672ba66ac04_25 e :=
  matched_iff check_3672ba66ac04_25 e
example : tests check_3672ba66ac04_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第二十九条（节选）　违反本条例规定，修复治理责任主体未予修复治理或修复治理未达到要求的，由自然资源部门责令限期改正，
限期指令核对
-/
def check_3672ba66ac04_29 : Rule := ⟨"违反本条例规定，修复治理责任主体未予修复治理或修复治理未达到要求的", "自然资源部门", "", .deadline, "改正"⟩
theorem rule_3672ba66ac04_29 (e : Evidence) :
    review check_3672ba66ac04_29 e = .matched ↔ matched check_3672ba66ac04_29 e :=
  matched_iff check_3672ba66ac04_29 e
example : tests check_3672ba66ac04_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第三十三条（节选）　违反本条例规定，擅自改装、移动、覆盖、拆除、损坏共用供热设施和供热安全警示识别标志的，由供热行政主管部门责令限期改正；
限期指令核对
-/
def check_d01c37a854c2_33 : Rule := ⟨"违反本条例规定，擅自改装、移动、覆盖、拆除、损坏共用供热设施和供热安全警示识别标志的", "供热行政主管部门", "", .deadline, "改正"⟩
theorem rule_d01c37a854c2_33 (e : Evidence) :
    review check_d01c37a854c2_33 e = .matched ↔ matched check_d01c37a854c2_33 e :=
  matched_iff check_d01c37a854c2_33 e
example : tests check_d01c37a854c2_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第四十三条（节选）　擅自转让、转租公有房屋使用权的，由房产行政主管部门责令改正，
责令事项核对
-/
def check_20d1ccc376ad_43 : Rule := ⟨"擅自转让、转租公有房屋使用权的", "房产行政主管部门", "", .unmarked, "改正"⟩
theorem rule_20d1ccc376ad_43 (e : Evidence) :
    review check_20d1ccc376ad_43 e = .matched ↔ matched check_20d1ccc376ad_43 e :=
  matched_iff check_20d1ccc376ad_43 e
example : tests check_20d1ccc376ad_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第三十二条（节选）　装饰装修企业违反本条例第八条规定，未到市房产行政主管部门进行年审或年审不合格的，由市房产行政主管部门责令改正；
责令事项核对
-/
def check_41179af19f2f_32 : Rule := ⟨"装饰装修企业违反本条例第八条规定，未到市房产行政主管部门进行年审或年审不合格的", "市房产行政主管部门", "", .unmarked, "改正"⟩
theorem rule_41179af19f2f_32 (e : Evidence) :
    review check_41179af19f2f_32 e = .matched ↔ matched check_41179af19f2f_32 e :=
  matched_iff check_41179af19f2f_32 e
example : tests check_41179af19f2f_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第三十六条（节选）　装饰装修企业违反本条例第二十三条规定，不履行保修义务或者拖延履行保修义务的，由市房产行政主管部门责令改正，
责令事项核对
-/
def check_41179af19f2f_36 : Rule := ⟨"装饰装修企业违反本条例第二十三条规定，不履行保修义务或者拖延履行保修义务的", "市房产行政主管部门", "", .unmarked, "改正"⟩
theorem rule_41179af19f2f_36 (e : Evidence) :
    review check_41179af19f2f_36 e = .matched ↔ matched check_41179af19f2f_36 e :=
  matched_iff check_41179af19f2f_36 e
example : tests check_41179af19f2f_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第四十条（节选）　装修人违反本条例第三十条第一款规定，装饰装修工程不经过竣工验收即交付使用的，由市房产行政主管部门责令改正，
责令事项核对
-/
def check_41179af19f2f_40 : Rule := ⟨"装修人违反本条例第三十条第一款规定，装饰装修工程不经过竣工验收即交付使用的", "市房产行政主管部门", "", .unmarked, "改正"⟩
theorem rule_41179af19f2f_40 (e : Evidence) :
    review check_41179af19f2f_40 e = .matched ↔ matched check_41179af19f2f_40 e :=
  matched_iff check_41179af19f2f_40 e
example : tests check_41179af19f2f_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第二十六条（节选）　违反本条例规定，新建建设项目附属绿化用地面积未达到规定标准的，由城乡规划行政主管部门责令限期改正；
限期指令核对
-/
def check_ccc165c7283c_26 : Rule := ⟨"违反本条例规定，新建建设项目附属绿化用地面积未达到规定标准的", "城乡规划行政主管部门", "", .deadline, "改正"⟩
theorem rule_ccc165c7283c_26 (e : Evidence) :
    review check_ccc165c7283c_26 e = .matched ↔ matched check_ccc165c7283c_26 e :=
  matched_iff check_ccc165c7283c_26 e
example : tests check_ccc165c7283c_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第二十九条（节选）　违反本条例规定，绿地保护管理单位拒不履行绿地管理养护责任的，由城市绿化行政主管部门责令限期改正；
限期指令核对
-/
def check_ccc165c7283c_29 : Rule := ⟨"违反本条例规定，绿地保护管理单位拒不履行绿地管理养护责任的", "城市绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_ccc165c7283c_29 (e : Evidence) :
    review check_ccc165c7283c_29 e = .matched ↔ matched check_ccc165c7283c_29 e :=
  matched_iff check_ccc165c7283c_29 e
example : tests check_ccc165c7283c_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第四十八条（节选）　违反本条例第三十六条规定，企业未按照国家规定足额提取职工教育经费，或者侵占、挪用教育经费的，由人力资源和社会保障行政部门责令改正，
责令事项核对
-/
def check_95bc22e31300_48 : Rule := ⟨"违反本条例第三十六条规定，企业未按照国家规定足额提取职工教育经费，或者侵占、挪用教育经费的", "人力资源和社会保障行政部门", "", .unmarked, "改正"⟩
theorem rule_95bc22e31300_48 (e : Evidence) :
    review check_95bc22e31300_48 e = .matched ↔ matched check_95bc22e31300_48 e :=
  matched_iff check_95bc22e31300_48 e
example : tests check_95bc22e31300_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第二十条（节选）　违反本条例规定，强迫或阻碍林权权利人流转森林资源，侵占、截留、挪用和平调森林资源流转收益的，由市、县（区）林业行政主管部门责令限期改正，
限期指令核对
-/
def check_f68e13a011d1_20 : Rule := ⟨"违反本条例规定，强迫或阻碍林权权利人流转森林资源，侵占、截留、挪用和平调森林资源流转收益的", "市、县（区）林业行政主管部门", "", .deadline, "改正"⟩
theorem rule_f68e13a011d1_20 (e : Evidence) :
    review check_f68e13a011d1_20 e = .matched ↔ matched check_f68e13a011d1_20 e :=
  matched_iff check_f68e13a011d1_20 e
example : tests check_f68e13a011d1_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第三十八条（节选）　实行火葬地区将遗体土葬的，由县以上民政部门责令限期改正，
限期指令核对
-/
def check_8e4aec44149c_38 : Rule := ⟨"实行火葬地区将遗体土葬的", "县以上民政部门", "", .deadline, "改正"⟩
theorem rule_8e4aec44149c_38 (e : Evidence) :
    review check_8e4aec44149c_38 e = .matched ↔ matched check_8e4aec44149c_38 e :=
  matched_iff check_8e4aec44149c_38 e
example : tests check_8e4aec44149c_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第四十五条（节选）　排污单位超标排放水污染物的，由环境保护行政主管部门责令限期改正；
限期指令核对
-/
def check_cc71a3922a2c_45 : Rule := ⟨"排污单位超标排放水污染物的", "环境保护行政主管部门", "", .deadline, "改正"⟩
theorem rule_cc71a3922a2c_45 (e : Evidence) :
    review check_cc71a3922a2c_45 e = .matched ↔ matched check_cc71a3922a2c_45 e :=
  matched_iff check_cc71a3922a2c_45 e
example : tests check_cc71a3922a2c_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第五十四条（节选）　违反本条例第三十二条第二款规定，河流和湖泊上的控制性水利工程未按照规定标准保证最小生态流量，造成下游断流或影响饮用水水源取水的，由环境保护行政主管部门责令限期改正；
限期指令核对
-/
def check_cc71a3922a2c_54 : Rule := ⟨"违反本条例第三十二条第二款规定，河流和湖泊上的控制性水利工程未按照规定标准保证最小生态流量，造成下游断流或影响饮用水水源取水的", "环境保护行政主管部门", "", .deadline, "改正"⟩
theorem rule_cc71a3922a2c_54 (e : Evidence) :
    review check_cc71a3922a2c_54 e = .matched ↔ matched check_cc71a3922a2c_54 e :=
  matched_iff check_cc71a3922a2c_54 e
example : tests check_cc71a3922a2c_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第六十条（节选）　违反本条例第四十四条第二款规定，规模化畜禽养殖企业未按规定采取水污染防治措施的，由环境保护行政主管部门责令限期改正，
限期指令核对
-/
def check_cc71a3922a2c_60 : Rule := ⟨"违反本条例第四十四条第二款规定，规模化畜禽养殖企业未按规定采取水污染防治措施的", "环境保护行政主管部门", "", .deadline, "改正"⟩
theorem rule_cc71a3922a2c_60 (e : Evidence) :
    review check_cc71a3922a2c_60 e = .matched ↔ matched check_cc71a3922a2c_60 e :=
  matched_iff check_cc71a3922a2c_60 e
example : tests check_cc71a3922a2c_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第六十条（节选）　开发建设单位不履行保修义务或者拖延履行保修义务的，由建设行政主管部门责令改正；
责令事项核对
-/
def check_aebbb4524b01_60 : Rule := ⟨"开发建设单位不履行保修义务或者拖延履行保修义务的", "建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_aebbb4524b01_60 (e : Evidence) :
    review check_aebbb4524b01_60 e = .matched ↔ matched check_aebbb4524b01_60 e :=
  matched_iff check_aebbb4524b01_60 e
example : tests check_aebbb4524b01_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
