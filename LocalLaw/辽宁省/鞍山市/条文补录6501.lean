import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第六十三条（节选）　地方性法规解释经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_f9df89fcc933_63 : Rule :=
  ⟨"地方性法规解释经省人民代表大会常务委员会批准后，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_f9df89fcc933_63 (e : Evidence) :
    review check_f9df89fcc933_63 e = .matched ↔ confirmed check_f9df89fcc933_63 e :=
  matched_iff check_f9df89fcc933_63 e
example : tests check_f9df89fcc933_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第十七条（节选）　简单的争议可以由调解组织指定一名调解员主持调解。
可选承办与办理环节
-/
def check_64ea01b7d744_17 : Rule :=
  ⟨"简单的争议可以", true, .organization, "调解组织", .decision, "指定一名调解员主持调解"⟩
theorem rule_64ea01b7d744_17 (e : Evidence) :
    review check_64ea01b7d744_17 e = .matched ↔ confirmed check_64ea01b7d744_17 e :=
  matched_iff check_64ea01b7d744_17 e
example : tests check_64ea01b7d744_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第五十一条（节选）　违反本条例规定，未在施工现场设置建设工程规划许可公告牌的，在本市实行相对集中行政处罚权的区域，由行使相对集中行政处罚权的部门责令限期改正。
明示承办与办理环节
-/
def check_57c46b0142f8_51 : Rule :=
  ⟨"违反本条例规定，未在施工现场设置建设工程规划许可公告牌的，在本市实行相对集中行政处罚权的区域，", false, .department, "行使相对集中行政处罚权的部门", .order, "责令限期改正"⟩
theorem rule_57c46b0142f8_51 (e : Evidence) :
    review check_57c46b0142f8_51 e = .matched ↔ confirmed check_57c46b0142f8_51 e :=
  matched_iff check_57c46b0142f8_51 e
example : tests check_57c46b0142f8_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第五十二条（节选）　违反本条例规定，未履行放线、验线、验槽程序擅自施工的，在本市实行相对集中行政处罚权的区域，由行使相对集中行政处罚权的部门责令改正并补办相关手续。
明示承办与办理环节
-/
def check_57c46b0142f8_52 : Rule :=
  ⟨"违反本条例规定，未履行放线、验线、验槽程序擅自施工的，在本市实行相对集中行政处罚权的区域，", false, .department, "行使相对集中行政处罚权的部门", .order, "责令改正并补办相关手续"⟩
theorem rule_57c46b0142f8_52 (e : Evidence) :
    review check_57c46b0142f8_52 e = .matched ↔ confirmed check_57c46b0142f8_52 e :=
  matched_iff check_57c46b0142f8_52 e
example : tests check_57c46b0142f8_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第五十四条（节选）　违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，在本市实行相对集中行政处罚权的区域，由行使相对集中行政处罚权的部门责令停止建设；
明示承办与办理环节
-/
def check_57c46b0142f8_54 : Rule :=
  ⟨"违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，在本市实行相对集中行政处罚权的区域，", false, .department, "行使相对集中行政处罚权的部门", .order, "责令停止建设"⟩
theorem rule_57c46b0142f8_54 (e : Evidence) :
    review check_57c46b0142f8_54 e = .matched ↔ confirmed check_57c46b0142f8_54 e :=
  matched_iff check_57c46b0142f8_54 e
example : tests check_57c46b0142f8_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第五十六条（节选）　违反本条例规定，擅自对合法建筑物进行翻建、改建、扩建和外立面装饰装修的，在本市实行相对集中行政处罚权的区域，由行使相对集中行政处罚权的部门责令停止建设并限期恢复原状，
明示承办与办理环节
-/
def check_57c46b0142f8_56 : Rule :=
  ⟨"违反本条例规定，擅自对合法建筑物进行翻建、改建、扩建和外立面装饰装修的，在本市实行相对集中行政处罚权的区域，", false, .department, "行使相对集中行政处罚权的部门", .order, "责令停止建设并限期恢复原状"⟩
theorem rule_57c46b0142f8_56 (e : Evidence) :
    review check_57c46b0142f8_56 e = .matched ↔ confirmed check_57c46b0142f8_56 e :=
  matched_iff check_57c46b0142f8_56 e
example : tests check_57c46b0142f8_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第三十九条（节选）　违反本条例第二十五条、第三十一条规定的，由市容和环境卫生行政主管部门责令停止排放残土垃圾，
明示承办与办理环节
-/
def check_04c0d6be4552_39 : Rule :=
  ⟨"违反本条例第二十五条、第三十一条规定的，", false, .department, "市容和环境卫生行政主管部门", .order, "责令停止排放残土垃圾"⟩
theorem rule_04c0d6be4552_39 (e : Evidence) :
    review check_04c0d6be4552_39 e = .matched ↔ confirmed check_04c0d6be4552_39 e :=
  matched_iff check_04c0d6be4552_39 e
example : tests check_04c0d6be4552_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第四十条（节选）　违反本条例第二十六条规定的，由市容和环境卫生行政主管部门责令其限期处理或者予以没收，
明示承办与办理环节
-/
def check_04c0d6be4552_40 : Rule :=
  ⟨"违反本条例第二十六条规定的，", false, .department, "市容和环境卫生行政主管部门", .order, "责令其限期处理或者予以没收"⟩
theorem rule_04c0d6be4552_40 (e : Evidence) :
    review check_04c0d6be4552_40 e = .matched ↔ confirmed check_04c0d6be4552_40 e :=
  matched_iff check_04c0d6be4552_40 e
example : tests check_04c0d6be4552_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第四十一条（节选）　违反本条例第三十条规定的，由市容和环境卫生行政主管部门予以通报批评，
明示承办与办理环节
-/
def check_04c0d6be4552_41 : Rule :=
  ⟨"违反本条例第三十条规定的，", false, .department, "市容和环境卫生行政主管部门", .publication, "予以通报批评"⟩
theorem rule_04c0d6be4552_41 (e : Evidence) :
    review check_04c0d6be4552_41 e = .matched ↔ confirmed check_04c0d6be4552_41 e :=
  matched_iff check_04c0d6be4552_41 e
example : tests check_04c0d6be4552_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第四十三条（节选）　对违反城市容貌、环境卫生相关法律、行政法规规定的建筑物、构筑物和设施，由市容和环境卫生行政主管部门予以公告，
明示承办与办理环节
-/
def check_04c0d6be4552_43 : Rule :=
  ⟨"对违反城市容貌、环境卫生相关法律、行政法规规定的建筑物、构筑物和设施，", false, .department, "市容和环境卫生行政主管部门", .publication, "予以公告"⟩
theorem rule_04c0d6be4552_43 (e : Evidence) :
    review check_04c0d6be4552_43 e = .matched ↔ confirmed check_04c0d6be4552_43 e :=
  matched_iff check_04c0d6be4552_43 e
example : tests check_04c0d6be4552_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第十二条（节选）　配套设施不全的原有住宅区，应当由政府组织整治，
明示承办与办理环节
-/
def check_0b7d940cc60a_12 : Rule :=
  ⟨"配套设施不全的原有住宅区，应当", false, .government, "政府", .operation, "组织整治"⟩
theorem rule_0b7d940cc60a_12 (e : Evidence) :
    review check_0b7d940cc60a_12 e = .matched ↔ confirmed check_0b7d940cc60a_12 e :=
  matched_iff check_0b7d940cc60a_12 e
example : tests check_0b7d940cc60a_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第十九条（节选）　房屋所有人或者使用人需要改变房屋结构时，不涉及拆改房屋内外承重墙等主体结构或者明显加大荷载的，应向房产管理单位提出书面申请并提供有关资料，由房产管理单位审批。
明示承办与办理环节
-/
def check_0b7d940cc60a_19 : Rule :=
  ⟨"房屋所有人或者使用人需要改变房屋结构时，不涉及拆改房屋内外承重墙等主体结构或者明显加大荷载的，应向房产管理单位提出书面申请并提供有关资料，", false, .unit, "房产管理单位", .approval, "审批"⟩
theorem rule_0b7d940cc60a_19 (e : Evidence) :
    review check_0b7d940cc60a_19 e = .matched ↔ confirmed check_0b7d940cc60a_19 e :=
  matched_iff check_0b7d940cc60a_19 e
example : tests check_0b7d940cc60a_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第三十一条（节选）　房产中介服务人员承办业务，须由其所在的中介机构统一受理并与委托人签订书面中介服务合同。
明示承办与办理环节
-/
def check_0b7d940cc60a_31 : Rule :=
  ⟨"房产中介服务人员承办业务，须", false, .agency, "其所在的中介机构", .operation, "统一受理并与委托人签订书面中介服务合同"⟩
theorem rule_0b7d940cc60a_31 (e : Evidence) :
    review check_0b7d940cc60a_31 e = .matched ↔ confirmed check_0b7d940cc60a_31 e :=
  matched_iff check_0b7d940cc60a_31 e
example : tests check_0b7d940cc60a_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第三十九条（节选）　违反本条例第二十八条规定，未取得《商品房预售许可证》擅自预售商品房的，由房产行政主管部门责令停止预售活动，
明示承办与办理环节
-/
def check_0b7d940cc60a_39 : Rule :=
  ⟨"违反本条例第二十八条规定，未取得《商品房预售许可证》擅自预售商品房的，", false, .department, "房产行政主管部门", .order, "责令停止预售活动"⟩
theorem rule_0b7d940cc60a_39 (e : Evidence) :
    review check_0b7d940cc60a_39 e = .matched ↔ confirmed check_0b7d940cc60a_39 e :=
  matched_iff check_0b7d940cc60a_39 e
example : tests check_0b7d940cc60a_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第二十五条（节选）　违反本条例规定，不按规定缴纳水土保持补偿费的，由水行政主管部门责令限期缴纳，
明示承办与办理环节
-/
def check_bb56fd22be1f_25 : Rule :=
  ⟨"违反本条例规定，不按规定缴纳水土保持补偿费的，", false, .department, "水行政主管部门", .order, "责令限期缴纳"⟩
theorem rule_bb56fd22be1f_25 (e : Evidence) :
    review check_bb56fd22be1f_25 e = .matched ↔ confirmed check_bb56fd22be1f_25 e :=
  matched_iff check_bb56fd22be1f_25 e
example : tests check_bb56fd22be1f_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第二十六条（节选）　违反本条例第十四条规定，生产、销售国家明令淘汰的用能产品的，由县级以上人民政府市场监督管理部门责令停止生产、销售，
明示承办与办理环节
-/
def check_8849bf7d82dd_26 : Rule :=
  ⟨"违反本条例第十四条规定，生产、销售国家明令淘汰的用能产品的，", false, .department, "县级以上人民政府市场监督管理部门", .order, "责令停止生产、销售"⟩
theorem rule_8849bf7d82dd_26 (e : Evidence) :
    review check_8849bf7d82dd_26 e = .matched ↔ confirmed check_8849bf7d82dd_26 e :=
  matched_iff check_8849bf7d82dd_26 e
example : tests check_8849bf7d82dd_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第二十六条（节选）　本条例由鞍山市人民政府负责解释。
明示承办与办理环节
-/
def check_6d29969ce931_26 : Rule :=
  ⟨"本条例", false, .government, "鞍山市人民政府", .response, "负责解释"⟩
theorem rule_6d29969ce931_26 (e : Evidence) :
    review check_6d29969ce931_26 e = .matched ↔ confirmed check_6d29969ce931_26 e :=
  matched_iff check_6d29969ce931_26 e
example : tests check_6d29969ce931_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
