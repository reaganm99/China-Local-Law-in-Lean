import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第二十七条（节选）　单位逾期不缴、少缴住房公积金的，由管理中心责令限期补缴住房公积金本息，逾期仍不补缴的，依照有关法律规定予以强制执行。
单类引用要求核对
-/
def check_47b0e6591889_27 : Rule :=
  ⟨"单位逾期不缴、少缴住房公积金的，由管理中心责令限期补缴住房公积金本息，逾期仍不补缴的，", "依照有关法律规定", .laws, none, "予以强制执行"⟩
theorem rule_47b0e6591889_27 (e : Evidence) :
    review check_47b0e6591889_27 e = .conforms ↔ aligned check_47b0e6591889_27 e :=
  aligned_iff check_47b0e6591889_27 e
example : tests check_47b0e6591889_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第四十五条（节选）　征收设有他项权利的房屋，由设定他项权利的当事人依据相关法律法规的规定协商确定补偿方式及补偿对象。
两类引用要求核对
-/
def check_8504fb5c92d5_45 : Rule :=
  ⟨"征收设有他项权利的房屋，由设定他项权利的当事人", "依据相关法律法规的规定", .laws, (some .regulations), "协商确定补偿方式及补偿对象"⟩
theorem rule_8504fb5c92d5_45 (e : Evidence) :
    review check_8504fb5c92d5_45 e = .conforms ↔ aligned check_8504fb5c92d5_45 e :=
  aligned_iff check_8504fb5c92d5_45 e
example : tests check_8504fb5c92d5_45 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第五十七条（节选）　征收补偿决定等行政文书的送达按照相关法律的规定执行。
单类引用要求核对
-/
def check_8504fb5c92d5_57 : Rule :=
  ⟨"征收补偿决定等行政文书的送达", "按照相关法律的规定", .laws, none, "执行"⟩
theorem rule_8504fb5c92d5_57 (e : Evidence) :
    review check_8504fb5c92d5_57 e = .conforms ↔ aligned check_8504fb5c92d5_57 e :=
  aligned_iff check_8504fb5c92d5_57 e
example : tests check_8504fb5c92d5_57 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第十七条（节选）　犬只死亡的，在动物疫病防控机构指导和监督下按照有关法律、法规的规定进行无害化处理。
两类引用要求核对
-/
def check_c3481f729050_17 : Rule :=
  ⟨"犬只死亡的，在动物疫病防控机构指导和监督下", "按照有关法律、法规的规定", .laws, (some .regulations), "进行无害化处理"⟩
theorem rule_c3481f729050_17 (e : Evidence) :
    review check_c3481f729050_17 e = .conforms ↔ aligned check_c3481f729050_17 e :=
  aligned_iff check_c3481f729050_17 e
example : tests check_c3481f729050_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第五十三条（节选）　城市景观照明的管理按照相关法律、法规的规定实施。
两类引用要求核对
-/
def check_0ecadfda04d0_53 : Rule :=
  ⟨"城市景观照明的管理", "按照相关法律、法规的规定", .laws, (some .regulations), "实施"⟩
theorem rule_0ecadfda04d0_53 (e : Evidence) :
    review check_0ecadfda04d0_53 e = .conforms ↔ aligned check_0ecadfda04d0_53 e :=
  aligned_iff check_0ecadfda04d0_53 e
example : tests check_0ecadfda04d0_53 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第五十二条（节选）　经营涉及人身安全的特种旅游项目和客运索道、大型游乐项目，其设备、设施应当按照国家有关规定取得检验合格证书后方可运营。
单类引用要求核对
-/
def check_ef06595ad1cd_52 : Rule :=
  ⟨"经营涉及人身安全的特种旅游项目和客运索道、大型游乐项目，其设备、设施应当", "按照国家有关规定", .national, none, "取得检验合格证书后方可运营"⟩
theorem rule_ef06595ad1cd_52 (e : Evidence) :
    review check_ef06595ad1cd_52 e = .conforms ↔ aligned check_ef06595ad1cd_52 e :=
  aligned_iff check_ef06595ad1cd_52 e
example : tests check_ef06595ad1cd_52 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第十三条（节选）　经批准占用、征收、征用或者临时占用林地的单位和个人应当按照国家有关规定向被占用、征收、征用林地的所有权人或者使用权人支付林地补偿费、林木及附着物补偿费、安置费。
单类引用要求核对
-/
def check_ccb04b3dc651_13 : Rule :=
  ⟨"经批准占用、征收、征用或者临时占用林地的单位和个人应当", "按照国家有关规定", .national, none, "向被占用、征收、征用林地的所有权人或者使用权人支付林地补偿费、林木及附着物补偿费、安置费"⟩
theorem rule_ccb04b3dc651_13 (e : Evidence) :
    review check_ccb04b3dc651_13 e = .conforms ↔ aligned check_ccb04b3dc651_13 e :=
  aligned_iff check_ccb04b3dc651_13 e
example : tests check_ccb04b3dc651_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第十三条（节选）　校长的任职条件和人选按照国家有关规定执行。
单类引用要求核对
-/
def check_a3f4c0a03ef0_13 : Rule :=
  ⟨"校长的任职条件和人选", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a3f4c0a03ef0_13 (e : Evidence) :
    review check_a3f4c0a03ef0_13 e = .conforms ↔ aligned check_a3f4c0a03ef0_13 e :=
  aligned_iff check_a3f4c0a03ef0_13 e
example : tests check_a3f4c0a03ef0_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第十五条（节选）　与气候条件密切相关的城市规划、国家重点建设工程、重大区域性经济开发项目，大型太阳能、风能等气候资源开发利用项目，核、化工等项目应当按照国家和省有关规定，由气象主管机构组织气候可行性论证机构进行气候可行性论证，分析、评估气候适宜性、气象灾害风险性以及项目实施后可能对局地气候产生的影响。
两类引用要求核对
-/
def check_bc61d3ffe012_15 : Rule :=
  ⟨"与气候条件密切相关的城市规划、国家重点建设工程、重大区域性经济开发项目，大型太阳能、风能等气候资源开发利用项目，核、化工等项目应当", "按照国家和省有关规定", .national, (some .provincial), "由气象主管机构组织气候可行性论证机构进行气候可行性论证，分析、评估气候适宜性、气象灾害风险性以及项目实施后可能对局地气候产生的影响"⟩
theorem rule_bc61d3ffe012_15 (e : Evidence) :
    review check_bc61d3ffe012_15 e = .conforms ↔ aligned check_bc61d3ffe012_15 e :=
  aligned_iff check_bc61d3ffe012_15 e
example : tests check_bc61d3ffe012_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第五十一条（节选）　剽窃、篡改、假冒或者以其他方式侵害他人著作权、专利权、发现权、发明权和其他科学技术成果权的，非法窃取技术秘密的，按照有关法律规定处理。
单类引用要求核对
-/
def check_86bf61c1e355_51 : Rule :=
  ⟨"剽窃、篡改、假冒或者以其他方式侵害他人著作权、专利权、发现权、发明权和其他科学技术成果权的，非法窃取技术秘密的，", "按照有关法律规定", .laws, none, "处理"⟩
theorem rule_86bf61c1e355_51 (e : Evidence) :
    review check_86bf61c1e355_51 e = .conforms ↔ aligned check_86bf61c1e355_51 e :=
  aligned_iff check_86bf61c1e355_51 e
example : tests check_86bf61c1e355_51 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第八条（节选）　对绿化工作成绩显著的部门、单位和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_97a3e3e7b107_8 : Rule :=
  ⟨"对绿化工作成绩显著的部门、单位和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_97a3e3e7b107_8 (e : Evidence) :
    review check_97a3e3e7b107_8 e = .conforms ↔ aligned check_97a3e3e7b107_8 e :=
  aligned_iff check_97a3e3e7b107_8 e
example : tests check_97a3e3e7b107_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
