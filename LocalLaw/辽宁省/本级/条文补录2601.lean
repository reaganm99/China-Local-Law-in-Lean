import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第三十六条（节选）　违反本条例规定，未依法取得专利服务资质和执业资格的机构和人员以营利为目的从事专利服务的，由专利管理部门责令改正，
责令事项核对
-/
def check_c68baed0e66b_36 : Rule := ⟨"违反本条例规定，未依法取得专利服务资质和执业资格的机构和人员以营利为目的从事专利服务的", "专利管理部门", "", .unmarked, "改正"⟩
theorem rule_c68baed0e66b_36 (e : Evidence) :
    review check_c68baed0e66b_36 e = .matched ↔ matched check_c68baed0e66b_36 e :=
  matched_iff check_c68baed0e66b_36 e
example : tests check_c68baed0e66b_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第三十九条（节选）　市、县人民政府或者其相关行政部门违反本条例规定，未履行义务教育经费保障职责的，由上级人民政府责令改正，
责令事项核对
-/
def check_97cce4475a5f_39 : Rule := ⟨"市、县人民政府或者其相关行政部门违反本条例规定，未履行义务教育经费保障职责的", "上级人民政府", "", .unmarked, "改正"⟩
theorem rule_97cce4475a5f_39 (e : Evidence) :
    review check_97cce4475a5f_39 e = .matched ↔ matched check_97cce4475a5f_39 e :=
  matched_iff check_97cce4475a5f_39 e
example : tests check_97cce4475a5f_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第三十一条（节选）　违反本条例规定，任用会计人员应当实行回避制度而不实行的，由财政部门责令限期改正，
限期指令核对
-/
def check_b2252afcbf85_31 : Rule := ⟨"违反本条例规定，任用会计人员应当实行回避制度而不实行的", "财政部门", "", .deadline, "改正"⟩
theorem rule_b2252afcbf85_31 (e : Evidence) :
    review check_b2252afcbf85_31 e = .matched ↔ matched check_b2252afcbf85_31 e :=
  matched_iff check_b2252afcbf85_31 e
example : tests check_b2252afcbf85_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第四十条（节选）　体育类社团组织及其工作人员违反本条例规定的，由体育、民政行政部门责令改正；
责令事项核对
-/
def check_8524f5f043c9_40 : Rule := ⟨"体育类社团组织及其工作人员违反本条例规定的", "体育、民政行政部门", "", .unmarked, "改正"⟩
theorem rule_8524f5f043c9_40 (e : Evidence) :
    review check_8524f5f043c9_40 e = .matched ↔ matched check_8524f5f043c9_40 e :=
  matched_iff check_8524f5f043c9_40 e
example : tests check_8524f5f043c9_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第四十五条（节选）　违反本条例规定，擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施和供热安全警示识别标志的，由供热行政主管部门责令限期改正；
限期指令核对
-/
def check_0020b69fd860_45 : Rule := ⟨"违反本条例规定，擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施和供热安全警示识别标志的", "供热行政主管部门", "", .deadline, "改正"⟩
theorem rule_0020b69fd860_45 (e : Evidence) :
    review check_0020b69fd860_45 e = .matched ↔ matched check_0020b69fd860_45 e :=
  matched_iff check_0020b69fd860_45 e
example : tests check_0020b69fd860_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第三十九条（节选）　违反本条例规定，新建建设项目附属绿化用地面积未达到规定标准的，由城乡规划行政主管部门责令限期改正；
限期指令核对
-/
def check_6dc80aa549da_39 : Rule := ⟨"违反本条例规定，新建建设项目附属绿化用地面积未达到规定标准的", "城乡规划行政主管部门", "", .deadline, "改正"⟩
theorem rule_6dc80aa549da_39 (e : Evidence) :
    review check_6dc80aa549da_39 e = .matched ↔ matched check_6dc80aa549da_39 e :=
  matched_iff check_6dc80aa549da_39 e
example : tests check_6dc80aa549da_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第二十六条（节选）　违反本条例规定，损毁、涂改或者擅自移动水源保护区及准保护区地理界标、警示标志的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_0d76753d5ac8_26 : Rule := ⟨"违反本条例规定，损毁、涂改或者擅自移动水源保护区及准保护区地理界标、警示标志的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_0d76753d5ac8_26 (e : Evidence) :
    review check_0d76753d5ac8_26 e = .matched ↔ matched check_0d76753d5ac8_26 e :=
  matched_iff check_0d76753d5ac8_26 e
example : tests check_0d76753d5ac8_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第五十八条（节选）　违反本条例规定，产生含有挥发性有机物废气的生产和服务活动，未按照规定在密闭空间或者设备中进行并安装、使用污染防治设施的，或者无法密闭而未采取措施减少废气排放的，由生态环境主管部门责令限期改正，
限期指令核对
-/
def check_c35d5f74b45e_58 : Rule := ⟨"违反本条例规定，产生含有挥发性有机物废气的生产和服务活动，未按照规定在密闭空间或者设备中进行并安装、使用污染防治设施的，或者无法密闭而未采取措施减少废气排放的", "生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_c35d5f74b45e_58 (e : Evidence) :
    review check_c35d5f74b45e_58 e = .matched ↔ matched check_c35d5f74b45e_58 e :=
  matched_iff check_c35d5f74b45e_58 e
example : tests check_c35d5f74b45e_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第五十九条（节选）　违反本条例规定，建筑工程施工、道路与管线施工、绿化建设和养护作业未采取相应防尘措施的，由住房城乡建设等主管部门责令限期改正，
限期指令核对
-/
def check_c35d5f74b45e_59 : Rule := ⟨"违反本条例规定，建筑工程施工、道路与管线施工、绿化建设和养护作业未采取相应防尘措施的", "住房城乡建设等主管部门", "", .deadline, "改正"⟩
theorem rule_c35d5f74b45e_59 (e : Evidence) :
    review check_c35d5f74b45e_59 e = .matched ↔ matched check_c35d5f74b45e_59 e :=
  matched_iff check_c35d5f74b45e_59 e
example : tests check_c35d5f74b45e_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第六十条（节选）　违反本条例规定，矿山、码头、填埋场和消纳场堆放易产生扬尘物料，未采取有效防尘措施的，由生态环境等主管部门责令限期改正，
限期指令核对
-/
def check_c35d5f74b45e_60 : Rule := ⟨"违反本条例规定，矿山、码头、填埋场和消纳场堆放易产生扬尘物料，未采取有效防尘措施的", "生态环境等主管部门", "", .deadline, "改正"⟩
theorem rule_c35d5f74b45e_60 (e : Evidence) :
    review check_c35d5f74b45e_60 e = .matched ↔ matched check_c35d5f74b45e_60 e :=
  matched_iff check_c35d5f74b45e_60 e
example : tests check_c35d5f74b45e_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第六十一条（节选）　违反本条例规定，在禁止区域外露天烧烤的餐饮业经营者未采取油烟净化措施的，由县以上人民政府确定的监督管理部门责令限期改正，
限期指令核对
-/
def check_c35d5f74b45e_61 : Rule := ⟨"违反本条例规定，在禁止区域外露天烧烤的餐饮业经营者未采取油烟净化措施的", "县以上人民政府确定的监督管理部门", "", .deadline, "改正"⟩
theorem rule_c35d5f74b45e_61 (e : Evidence) :
    review check_c35d5f74b45e_61 e = .matched ↔ matched check_c35d5f74b45e_61 e :=
  matched_iff check_c35d5f74b45e_61 e
example : tests check_c35d5f74b45e_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第六十二条（节选）　违反本条例规定，餐饮服务业经营者和单位食堂将油烟排入私挖地沟、下水管道的，由县以上人民政府确定的监督管理部门责令限期改正，
限期指令核对
-/
def check_c35d5f74b45e_62 : Rule := ⟨"违反本条例规定，餐饮服务业经营者和单位食堂将油烟排入私挖地沟、下水管道的", "县以上人民政府确定的监督管理部门", "", .deadline, "改正"⟩
theorem rule_c35d5f74b45e_62 (e : Evidence) :
    review check_c35d5f74b45e_62 e = .matched ↔ matched check_c35d5f74b45e_62 e :=
  matched_iff check_c35d5f74b45e_62 e
example : tests check_c35d5f74b45e_62 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第三十八条（节选）　政府及相关行政部门违反法律、法规规定，未履行学校安全教育管理和保护职责的，由上级政府或部门责令改正；
责令事项核对
-/
def check_343cf70ce6f5_38 : Rule := ⟨"政府及相关行政部门违反法律、法规规定，未履行学校安全教育管理和保护职责的", "上级政府或部门", "", .unmarked, "改正"⟩
theorem rule_343cf70ce6f5_38 (e : Evidence) :
    review check_343cf70ce6f5_38 e = .matched ↔ matched check_343cf70ce6f5_38 e :=
  matched_iff check_343cf70ce6f5_38 e
example : tests check_343cf70ce6f5_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第五十七条（节选）　违反本条例规定，巡游车电召服务运营商不按照要求备案的，由道路运输管理机构责令限期改正；
限期指令核对
-/
def check_88b55be550a7_57 : Rule := ⟨"违反本条例规定，巡游车电召服务运营商不按照要求备案的", "道路运输管理机构", "", .deadline, "改正"⟩
theorem rule_88b55be550a7_57 (e : Evidence) :
    review check_88b55be550a7_57 e = .matched ↔ matched check_88b55be550a7_57 e :=
  matched_iff check_88b55be550a7_57 e
example : tests check_88b55be550a7_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第四十九条（节选）　旅行社违反本条例第二十八条第三项、第四项、第七项规定的，由旅游主管部门责令改正，
责令事项核对
-/
def check_590508e1bd80_49 : Rule := ⟨"旅行社违反本条例第二十八条第三项、第四项、第七项规定的", "旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_590508e1bd80_49 (e : Evidence) :
    review check_590508e1bd80_49 e = .matched ↔ matched check_590508e1bd80_49 e :=
  matched_iff check_590508e1bd80_49 e
example : tests check_590508e1bd80_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第五十一条（节选）　旅行社违反本条例第二十八条第十项、第十一项规定的，由旅游主管部门责令改正，
责令事项核对
-/
def check_590508e1bd80_51 : Rule := ⟨"旅行社违反本条例第二十八条第十项、第十一项规定的", "旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_590508e1bd80_51 (e : Evidence) :
    review check_590508e1bd80_51 e = .matched ↔ matched check_590508e1bd80_51 e :=
  matched_iff check_590508e1bd80_51 e
example : tests check_590508e1bd80_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第五十二条（节选）　旅行社违反本条例第二十八条第十四项规定的，由旅游主管部门责令改正，
责令事项核对
-/
def check_590508e1bd80_52 : Rule := ⟨"旅行社违反本条例第二十八条第十四项规定的", "旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_590508e1bd80_52 (e : Evidence) :
    review check_590508e1bd80_52 e = .matched ↔ matched check_590508e1bd80_52 e :=
  matched_iff check_590508e1bd80_52 e
example : tests check_590508e1bd80_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第二十七条（节选）　违反本条例规定，公共客运、道路运输经营单位以及大型厂矿拒绝申报登记机动车污染物排放状况的，由生态环境主管部门责令限期改正，
限期指令核对
-/
def check_0d77b392756f_27 : Rule := ⟨"违反本条例规定，公共客运、道路运输经营单位以及大型厂矿拒绝申报登记机动车污染物排放状况的", "生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_0d77b392756f_27 (e : Evidence) :
    review check_0d77b392756f_27 e = .matched ↔ matched check_0d77b392756f_27 e :=
  matched_iff check_0d77b392756f_27 e
example : tests check_0d77b392756f_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第二十八条（节选）　违反本条例规定，机动车所有人或者使用人擅自拆除或者改装机动车污染物排放控制装置，造成装置失效的，由生态环境主管部门责令限期改正，
限期指令核对
-/
def check_0d77b392756f_28 : Rule := ⟨"违反本条例规定，机动车所有人或者使用人擅自拆除或者改装机动车污染物排放控制装置，造成装置失效的", "生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_0d77b392756f_28 (e : Evidence) :
    review check_0d77b392756f_28 e = .matched ↔ matched check_0d77b392756f_28 e :=
  matched_iff check_0d77b392756f_28 e
example : tests check_0d77b392756f_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第三十八条（节选）　违反本条例规定，擅自占用、损坏水土保持设施的，由县以上水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_f7223c0aa50d_38 : Rule := ⟨"违反本条例规定，擅自占用、损坏水土保持设施的", "县以上水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_f7223c0aa50d_38 (e : Evidence) :
    review check_f7223c0aa50d_38 e = .matched ↔ matched check_f7223c0aa50d_38 e :=
  matched_iff check_f7223c0aa50d_38 e
example : tests check_f7223c0aa50d_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第四十二条（节选）　违反本条例规定，生产建设单位未按照批准的水土保持方案实施预防和治理措施，造成水土流失的，由县以上水行政主管部门责令限期改正；
限期指令核对
-/
def check_f7223c0aa50d_42 : Rule := ⟨"违反本条例规定，生产建设单位未按照批准的水土保持方案实施预防和治理措施，造成水土流失的", "县以上水行政主管部门", "", .deadline, "改正"⟩
theorem rule_f7223c0aa50d_42 (e : Evidence) :
    review check_f7223c0aa50d_42 e = .matched ↔ matched check_f7223c0aa50d_42 e :=
  matched_iff check_f7223c0aa50d_42 e
example : tests check_f7223c0aa50d_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第四十三条（节选）　违反本条例规定，从事水土保持方案的编制、监理、监测及水土流失鉴定的单位伪造、篡改、虚报、瞒报数据的，由县以上水行政主管部门责令限期改正，
限期指令核对
-/
def check_f7223c0aa50d_43 : Rule := ⟨"违反本条例规定，从事水土保持方案的编制、监理、监测及水土流失鉴定的单位伪造、篡改、虚报、瞒报数据的", "县以上水行政主管部门", "", .deadline, "改正"⟩
theorem rule_f7223c0aa50d_43 (e : Evidence) :
    review check_f7223c0aa50d_43 e = .matched ↔ matched check_f7223c0aa50d_43 e :=
  matched_iff check_f7223c0aa50d_43 e
example : tests check_f7223c0aa50d_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第三十六条（节选）　违反本条例规定，法律援助机构及其工作人员不按标准支付法律援助办案补贴，或者擅自扣减、拒绝支付、截留的，由司法行政部门责令改正，
责令事项核对
-/
def check_0d78b7c20544_36 : Rule := ⟨"违反本条例规定，法律援助机构及其工作人员不按标准支付法律援助办案补贴，或者擅自扣减、拒绝支付、截留的", "司法行政部门", "", .unmarked, "改正"⟩
theorem rule_0d78b7c20544_36 (e : Evidence) :
    review check_0d78b7c20544_36 e = .matched ↔ matched check_0d78b7c20544_36 e :=
  matched_iff check_0d78b7c20544_36 e
example : tests check_0d78b7c20544_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第三十八条（节选）　违反本条例规定，中标的测绘单位将测绘地理信息项目违法分包的，由自然资源主管部门责令改正，
责令事项核对
-/
def check_fa85c2912a87_38 : Rule := ⟨"违反本条例规定，中标的测绘单位将测绘地理信息项目违法分包的", "自然资源主管部门", "", .unmarked, "改正"⟩
theorem rule_fa85c2912a87_38 (e : Evidence) :
    review check_fa85c2912a87_38 e = .matched ↔ matched check_fa85c2912a87_38 e :=
  matched_iff check_fa85c2912a87_38 e
example : tests check_fa85c2912a87_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第二十六条（节选）　接受委托的清真食品行业协会及其工作人员，在参与清真食品生产经营监督管理活动中超越委托权限或者对社会公共利益、他人合法权益造成损害的，由省民族事务行政主管部门责令改正，
责令事项核对
-/
def check_1fad915e71b0_26 : Rule := ⟨"接受委托的清真食品行业协会及其工作人员，在参与清真食品生产经营监督管理活动中超越委托权限或者对社会公共利益、他人合法权益造成损害的", "省民族事务行政主管部门", "", .unmarked, "改正"⟩
theorem rule_1fad915e71b0_26 (e : Evidence) :
    review check_1fad915e71b0_26 e = .matched ↔ matched check_1fad915e71b0_26 e :=
  matched_iff check_1fad915e71b0_26 e
example : tests check_1fad915e71b0_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第三十五条（节选）　违反本条例第十七条规定，煤矿企业没有按照国家规定执行领导带班下井制度，或者下井登记档案虚假的，由煤矿安全生产监督管理部门责令改正，
责令事项核对
-/
def check_80cae21d12f7_35 : Rule := ⟨"违反本条例第十七条规定，煤矿企业没有按照国家规定执行领导带班下井制度，或者下井登记档案虚假的", "煤矿安全生产监督管理部门", "", .unmarked, "改正"⟩
theorem rule_80cae21d12f7_35 (e : Evidence) :
    review check_80cae21d12f7_35 e = .matched ↔ matched check_80cae21d12f7_35 e :=
  matched_iff check_80cae21d12f7_35 e
example : tests check_80cae21d12f7_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第四十六条（节选）　违反本条例第二十九条规定，通过签订排他性协议等方式，阻碍其他电信业务经营者提供服务或者妨碍其他电信业务经营者使用项目配套的电信设施的，由省电信管理机构责令限期改正；
限期指令核对
-/
def check_d7c453eee350_46 : Rule := ⟨"违反本条例第二十九条规定，通过签订排他性协议等方式，阻碍其他电信业务经营者提供服务或者妨碍其他电信业务经营者使用项目配套的电信设施的", "省电信管理机构", "", .deadline, "改正"⟩
theorem rule_d7c453eee350_46 (e : Evidence) :
    review check_d7c453eee350_46 e = .matched ↔ matched check_d7c453eee350_46 e :=
  matched_iff check_d7c453eee350_46 e
example : tests check_d7c453eee350_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第四十八条（节选）　违反本条例第三十四条第一款规定，泄露、篡改、出售或者非法向他人提供电信用户真实身份信息的，由省电信管理机构责令限期改正，
限期指令核对
-/
def check_d7c453eee350_48 : Rule := ⟨"违反本条例第三十四条第一款规定，泄露、篡改、出售或者非法向他人提供电信用户真实身份信息的", "省电信管理机构", "", .deadline, "改正"⟩
theorem rule_d7c453eee350_48 (e : Evidence) :
    review check_d7c453eee350_48 e = .matched ↔ matched check_d7c453eee350_48 e :=
  matched_iff check_d7c453eee350_48 e
example : tests check_d7c453eee350_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第三十三条（节选）　违反本条例规定，擅自占用或者改变依法取得的电力设施用地和依法划定的架空输电线路走廊、电力电缆通道的，由电力管理部门责令限期改正；
限期指令核对
-/
def check_28c7987d7db7_33 : Rule := ⟨"违反本条例规定，擅自占用或者改变依法取得的电力设施用地和依法划定的架空输电线路走廊、电力电缆通道的", "电力管理部门", "", .deadline, "改正"⟩
theorem rule_28c7987d7db7_33 (e : Evidence) :
    review check_28c7987d7db7_33 e = .matched ↔ matched check_28c7987d7db7_33 e :=
  matched_iff check_28c7987d7db7_33 e
example : tests check_28c7987d7db7_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第三十五条（节选）　违反本条例规定，畜禽养殖场、养殖小区、养殖专业户未按照国家有关兽药安全使用规定使用兽药的，由畜牧兽医主管部门责令改正，
责令事项核对
-/
def check_95a90ad40c50_35 : Rule := ⟨"违反本条例规定，畜禽养殖场、养殖小区、养殖专业户未按照国家有关兽药安全使用规定使用兽药的", "畜牧兽医主管部门", "", .unmarked, "改正"⟩
theorem rule_95a90ad40c50_35 (e : Evidence) :
    review check_95a90ad40c50_35 e = .matched ↔ matched check_95a90ad40c50_35 e :=
  matched_iff check_95a90ad40c50_35 e
example : tests check_95a90ad40c50_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第四十一条（节选）　违反本条例规定，饲养者、收购者、屠宰者、贮运者使用瘦肉精、三聚氰胺等国家规定禁止使用的药品和其他化合物的，由畜牧兽医主管部门责令改正，
责令事项核对
-/
def check_95a90ad40c50_41 : Rule := ⟨"违反本条例规定，饲养者、收购者、屠宰者、贮运者使用瘦肉精、三聚氰胺等国家规定禁止使用的药品和其他化合物的", "畜牧兽医主管部门", "", .unmarked, "改正"⟩
theorem rule_95a90ad40c50_41 (e : Evidence) :
    review check_95a90ad40c50_41 e = .matched ↔ matched check_95a90ad40c50_41 e :=
  matched_iff check_95a90ad40c50_41 e
example : tests check_95a90ad40c50_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第三十九条（节选）　超过规定时间未进行勘查施工、建矿的，不按期办理延续、变更或者注销登记手续的，由自然资源主管部门责令限期改正，
限期指令核对
-/
def check_4d35f96b8c0c_39 : Rule := ⟨"超过规定时间未进行勘查施工、建矿的，不按期办理延续、变更或者注销登记手续的", "自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_4d35f96b8c0c_39 (e : Evidence) :
    review check_4d35f96b8c0c_39 e = .matched ↔ matched check_4d35f96b8c0c_39 e :=
  matched_iff check_4d35f96b8c0c_39 e
example : tests check_4d35f96b8c0c_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第四十二条（节选）　违反本条例规定，施工图设计文件审查机构未按照绿色建筑标准对施工图设计文件进行审查的，或者为不符合绿色建筑标准的施工图设计文件出具施工图设计文件审查合格证书的，由住房城乡建设主管部门责令改正，
责令事项核对
-/
def check_bed2fa4b6c06_42 : Rule := ⟨"违反本条例规定，施工图设计文件审查机构未按照绿色建筑标准对施工图设计文件进行审查的，或者为不符合绿色建筑标准的施工图设计文件出具施工图设计文件审查合格证书的", "住房城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_bed2fa4b6c06_42 (e : Evidence) :
    review check_bed2fa4b6c06_42 e = .matched ↔ matched check_bed2fa4b6c06_42 e :=
  matched_iff check_bed2fa4b6c06_42 e
example : tests check_bed2fa4b6c06_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第四十三条（节选）　违反本条例规定，施工单位未按照施工图设计文件进行施工的，或者使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、供暖制冷系统、照明设备、非传统水源利用设施、可再生能源利用设施、节水器具等建筑材料、建筑构配件和设施设备的，由住房城乡建设主管部门责令改正，
责令事项核对
-/
def check_bed2fa4b6c06_43 : Rule := ⟨"违反本条例规定，施工单位未按照施工图设计文件进行施工的，或者使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、供暖制冷系统、照明设备、非传统水源利用设施、可再生能源利用设施、节水器具等建筑材料、建筑构配件和设施设备的", "住房城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_bed2fa4b6c06_43 (e : Evidence) :
    review check_bed2fa4b6c06_43 e = .matched ↔ matched check_bed2fa4b6c06_43 e :=
  matched_iff check_bed2fa4b6c06_43 e
example : tests check_bed2fa4b6c06_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第四十五条（节选）　违反本条例规定，建设单位未进行绿色建筑专项验收或者对专项验收不合格予以竣工验收通过的，由住房城乡建设主管部门责令改正，
责令事项核对
-/
def check_bed2fa4b6c06_45 : Rule := ⟨"违反本条例规定，建设单位未进行绿色建筑专项验收或者对专项验收不合格予以竣工验收通过的", "住房城乡建设主管部门", "", .unmarked, "改正"⟩
theorem rule_bed2fa4b6c06_45 (e : Evidence) :
    review check_bed2fa4b6c06_45 e = .matched ↔ matched check_bed2fa4b6c06_45 e :=
  matched_iff check_bed2fa4b6c06_45 e
example : tests check_bed2fa4b6c06_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第四十五条（节选）　用人单位单方变更参加集体协商的职工代表的工作岗位或者降低其工资待遇的，由人力资源社会保障行政部门责令改正，
责令事项核对
-/
def check_8c9a21e0286c_45 : Rule := ⟨"用人单位单方变更参加集体协商的职工代表的工作岗位或者降低其工资待遇的", "人力资源社会保障行政部门", "", .unmarked, "改正"⟩
theorem rule_8c9a21e0286c_45 (e : Evidence) :
    review check_8c9a21e0286c_45 e = .matched ↔ matched check_8c9a21e0286c_45 e :=
  matched_iff check_8c9a21e0286c_45 e
example : tests check_8c9a21e0286c_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第三十九条（节选）　邮政企业、快递企业未按照国家有关规定上报或者提供有关资料的，由邮政管理部门责令改正；
责令事项核对
-/
def check_d654b16c1caf_39 : Rule := ⟨"邮政企业、快递企业未按照国家有关规定上报或者提供有关资料的", "邮政管理部门", "", .unmarked, "改正"⟩
theorem rule_d654b16c1caf_39 (e : Evidence) :
    review check_d654b16c1caf_39 e = .matched ↔ matched check_d654b16c1caf_39 e :=
  matched_iff check_d654b16c1caf_39 e
example : tests check_d654b16c1caf_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第七十三条（节选）　食品小作坊、小餐饮、小食杂店、食品摊贩违反本条例第三十六条第二款、第四十三条第一款规定，未按规定公示或者明示许可证、登记备案卡、食品安全承诺书或者使用的食品添加剂目录的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_7eb974fe22eb_73 : Rule := ⟨"食品小作坊、小餐饮、小食杂店、食品摊贩违反本条例第三十六条第二款、第四十三条第一款规定，未按规定公示或者明示许可证、登记备案卡、食品安全承诺书或者使用的食品添加剂目录的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_7eb974fe22eb_73 (e : Evidence) :
    review check_7eb974fe22eb_73 e = .matched ↔ matched check_7eb974fe22eb_73 e :=
  matched_iff check_7eb974fe22eb_73 e
example : tests check_7eb974fe22eb_73 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
