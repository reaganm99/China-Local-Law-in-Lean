import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第二十八条（节选）　未对专利权属和有关权益进行约定的，专利权归项目承担单位所有，项目承担单位可以依法自主决定专利的实施、许可他人实施、转让、作价入股等，并取得相应的收益。
依法许可事项核对
-/
def check_44591fc634ca_28 : Rule := ⟨"未对专利权属和有关权益进行约定的，专利权归项目承担单位所有，", "项目承担单位", .permission, "自主决定专利的实施、许可他人实施、转让、作价入股等，并取得相应的收益"⟩
theorem rule_44591fc634ca_28 (e : Evidence) :
    review check_44591fc634ca_28 e = .confirmed ↔ verified check_44591fc634ca_28 e :=
  verified_iff check_44591fc634ca_28 e
example : tests check_44591fc634ca_28 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第四十一条（节选）　产品质量监督部门或者工商行政管理部门的工作人员违法实施行政处罚或者违法对产品进行查封、扣押，使生产者或者销售者的合法权益受到损害的，行政机关应当依法承担赔偿责任。
依法履行事项核对
-/
def check_6c9af649edd1_41 : Rule := ⟨"产品质量监督部门或者工商行政管理部门的工作人员违法实施行政处罚或者违法对产品进行查封、扣押，使生产者或者销售者的合法权益受到损害的，", "行政机关", .duty, "承担赔偿责任"⟩
theorem rule_6c9af649edd1_41 (e : Evidence) :
    review check_6c9af649edd1_41 e = .confirmed ↔ verified check_6c9af649edd1_41 e :=
  verified_iff check_6c9af649edd1_41 e
example : tests check_6c9af649edd1_41 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第十二条（节选）　大遗址的建设控制地带经省人民政府批准后，按照文物保护单位等级由省、市、区（市）县人民政府的相关主管部门依法划定。
依法办理主体核对
-/
def check_0dc2fec6ae05_12 : Rule := ⟨"大遗址的建设控制地带经省人民政府批准后，按照文物保护单位等级", "省、市、区（市）县人民政府的相关主管部门", .assigned, "划定"⟩
theorem rule_0dc2fec6ae05_12 (e : Evidence) :
    review check_0dc2fec6ae05_12 e = .confirmed ↔ verified check_0dc2fec6ae05_12 e :=
  verified_iff check_0dc2fec6ae05_12 e
example : tests check_0dc2fec6ae05_12 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第二十四条（节选）　宗教活动场所违反本规定的，由市或区（市）县人民政府宗教事务部门依法给予行政处罚；
依法办理主体核对
-/
def check_6703b884312d_24 : Rule := ⟨"宗教活动场所违反本规定的，", "市或区（市）县人民政府宗教事务部门", .assigned, "给予行政处罚"⟩
theorem rule_6703b884312d_24 (e : Evidence) :
    review check_6703b884312d_24 e = .confirmed ↔ verified check_6703b884312d_24 e :=
  verified_iff check_6703b884312d_24 e
example : tests check_6703b884312d_24 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第二十六条（节选）　违法房屋、构筑物，由建设行政主管部门依法处理。
依法办理主体核对
-/
def check_6703b884312d_26 : Rule := ⟨"违法房屋、构筑物，", "建设行政主管部门", .assigned, "处理"⟩
theorem rule_6703b884312d_26 (e : Evidence) :
    review check_6703b884312d_26 e = .confirmed ↔ verified check_6703b884312d_26 e :=
  verified_iff check_6703b884312d_26 e
example : tests check_6703b884312d_26 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第二十三条（节选）　根据城市建设或者其他特殊需要，市政工程设施主管部门有权依法决定缩短占用时间、缩小占用面积或者停止占用，并根据具体情况退还部分城市道路占用费。
依法行权事项核对
-/
def check_9d62371b0773_23 : Rule := ⟨"根据城市建设或者其他特殊需要，", "市政工程设施主管部门", .right, "决定缩短占用时间、缩小占用面积或者停止占用，并根据具体情况退还部分城市道路占用费"⟩
theorem rule_9d62371b0773_23 (e : Evidence) :
    review check_9d62371b0773_23 e = .confirmed ↔ verified check_9d62371b0773_23 e :=
  verified_iff check_9d62371b0773_23 e
example : tests check_9d62371b0773_23 =
    [.confirmed, .deviation, .pending, .unexercisedRight, .unexercisedRight, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第二十九条（节选）　规划道路红线或者现状道路边线与临街建筑物外边缘之间的开放式场地内的市政工程设施，按照权属不变、界限明确、一体维护管理的原则，由市政工程设施主管部门依法明确管理主体和方式，相应产权单位或者其委托的管理单位严格按照相关要求进行养护和管理，接受市政工程设施主管部门的指导监督。
依法办理主体核对
-/
def check_9d62371b0773_29 : Rule := ⟨"规划道路红线或者现状道路边线与临街建筑物外边缘之间的开放式场地内的市政工程设施，按照权属不变、界限明确、一体维护管理的原则，", "市政工程设施主管部门", .assigned, "明确管理主体和方式，相应产权单位或者其委托的管理单位严格按照相关要求进行养护和管理，接受市政工程设施主管部门的指导监督"⟩
theorem rule_9d62371b0773_29 (e : Evidence) :
    review check_9d62371b0773_29 e = .confirmed ↔ verified check_9d62371b0773_29 e :=
  verified_iff check_9d62371b0773_29 e
example : tests check_9d62371b0773_29 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第十三条（节选）　涉及专有部分的，由房屋使用安全责任人依法承担。
依法办理主体核对
-/
def check_fdf4e9e1e583_13 : Rule := ⟨"涉及专有部分的，", "房屋使用安全责任人", .assigned, "承担"⟩
theorem rule_fdf4e9e1e583_13 (e : Evidence) :
    review check_fdf4e9e1e583_13 e = .confirmed ↔ verified check_fdf4e9e1e583_13 e :=
  verified_iff check_fdf4e9e1e583_13 e
example : tests check_fdf4e9e1e583_13 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第二十条（节选）　政务部门、公共服务组织应当依法依规高效共享公共数据。
依法履行事项核对
-/
def check_d102e837a934_20 : Rule := ⟨"", "政务部门、公共服务组织", .duty, "依规高效共享公共数据"⟩
theorem rule_d102e837a934_20 (e : Evidence) :
    review check_d102e837a934_20 e = .confirmed ↔ verified check_d102e837a934_20 e :=
  verified_iff check_d102e837a934_20 e
example : tests check_d102e837a934_20 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第四十三条（节选）　法律援助机构决定提供法律援助的案件，经受援人申请，人民法院或者仲裁机构应当依法作出缓交、减交、免交案件诉讼费、仲裁费的决定。
依法履行事项核对
-/
def check_05f22fa19209_43 : Rule := ⟨"法律援助机构决定提供法律援助的案件，经受援人申请，", "人民法院或者仲裁机构", .duty, "作出缓交、减交、免交案件诉讼费、仲裁费的决定"⟩
theorem rule_05f22fa19209_43 (e : Evidence) :
    review check_05f22fa19209_43 e = .confirmed ↔ verified check_05f22fa19209_43 e :=
  verified_iff check_05f22fa19209_43 e
example : tests check_05f22fa19209_43 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第二十七条（节选）　当事人在其烟草专卖品或者涉案物资被烟草专卖行政主管部门先行登记保存后，不接受调查处理的，经烟草专卖行政主管部门书面通知或者自公告通知之日起三十日后仍不接受调查处理的，烟草专卖行政主管部门可以依法将先行登记保存的烟草专卖品连同涉案物资予以没收。
依法许可事项核对
-/
def check_ccabcc784b16_27 : Rule := ⟨"当事人在其烟草专卖品或者涉案物资被烟草专卖行政主管部门先行登记保存后，不接受调查处理的，经烟草专卖行政主管部门书面通知或者自公告通知之日起三十日后仍不接受调查处理的，", "烟草专卖行政主管部门", .permission, "将先行登记保存的烟草专卖品连同涉案物资予以没收"⟩
theorem rule_ccabcc784b16_27 (e : Evidence) :
    review check_ccabcc784b16_27 e = .confirmed ↔ verified check_ccabcc784b16_27 e :=
  verified_iff check_ccabcc784b16_27 e
example : tests check_ccabcc784b16_27 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第七十五条（节选）　（四）自然保护地，是指由各级政府依法划定或者确认，对重要的自然生态系统、自然遗迹、自然景观及其所承载的自然资源、生态功能和文化价值实施长期保护的陆域或者海域。
依法办理主体核对
-/
def check_959632bbfd68_75 : Rule := ⟨"（四）自然保护地，是指", "各级政府", .assigned, "划定或者确认，对重要的自然生态系统、自然遗迹、自然景观及其所承载的自然资源、生态功能和文化价值实施长期保护的陆域或者海域"⟩
theorem rule_959632bbfd68_75 (e : Evidence) :
    review check_959632bbfd68_75 e = .confirmed ↔ verified check_959632bbfd68_75 e :=
  verified_iff check_959632bbfd68_75 e
example : tests check_959632bbfd68_75 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
