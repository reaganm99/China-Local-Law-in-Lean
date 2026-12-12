import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第二十八条（节选）　本条例由工商行政管理机关负责组织实施。
明示承办与办理环节
-/
def check_f5bed2c6b44f_28 : Rule :=
  ⟨"本条例", false, .body, "工商行政管理机关", .operation, "负责组织实施"⟩
theorem rule_f5bed2c6b44f_28 (e : Evidence) :
    review check_f5bed2c6b44f_28 e = .matched ↔ confirmed check_f5bed2c6b44f_28 e :=
  matched_iff check_f5bed2c6b44f_28 e
example : tests check_f5bed2c6b44f_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第十六条（节选）　供热设施的设计、施工应当符合有关技术标准和规范，由具有相应资质的单位承担。
明示承办与办理环节
-/
def check_9ebeece0cf03_16 : Rule :=
  ⟨"供热设施的设计、施工应当符合有关技术标准和规范，", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_9ebeece0cf03_16 (e : Evidence) :
    review check_9ebeece0cf03_16 e = .matched ↔ confirmed check_9ebeece0cf03_16 e :=
  matched_iff check_9ebeece0cf03_16 e
example : tests check_9ebeece0cf03_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第六十一条（节选）　违反本条例规定，新建、改建、扩建建筑物，未按照规定配建停车泊位的，按照相对集中行政处罚权的规定，由综合执法部门责令停止建设；
明示承办与办理环节
-/
def check_709e18a77cb9_61 : Rule :=
  ⟨"违反本条例规定，新建、改建、扩建建筑物，未按照规定配建停车泊位的，按照相对集中行政处罚权的规定，", false, .department, "综合执法部门", .order, "责令停止建设"⟩
theorem rule_709e18a77cb9_61 (e : Evidence) :
    review check_709e18a77cb9_61 e = .matched ↔ confirmed check_709e18a77cb9_61 e :=
  matched_iff check_709e18a77cb9_61 e
example : tests check_709e18a77cb9_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第二十八条（节选）　未按照本条例有关规定缴纳应当缴纳的补偿费用的,由公路管理机构责令限期缴纳,从欠缴之日起,按日加收千分之三的滞纳金;逾期仍不缴纳的,处欠缴费款三倍以下的罚款。
明示承办与办理环节
-/
def check_f40cfcc2e551_28 : Rule :=
  ⟨"未按照本条例有关规定缴纳应当缴纳的补偿费用的,", false, .agency, "公路管理机构", .order, "责令限期缴纳,从欠缴之日起,按日加收千分之三的滞纳金;逾期仍不缴纳的,处欠缴费款三倍以下的罚款"⟩
theorem rule_f40cfcc2e551_28 (e : Evidence) :
    review check_f40cfcc2e551_28 e = .matched ↔ confirmed check_f40cfcc2e551_28 e :=
  matched_iff check_f40cfcc2e551_28 e
example : tests check_f40cfcc2e551_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第三十一条（节选）　违反本条例第十五条规定,未设置明显标志的,由公路管理机构责令改正。
明示承办与办理环节
-/
def check_f40cfcc2e551_31 : Rule :=
  ⟨"违反本条例第十五条规定,未设置明显标志的,", false, .agency, "公路管理机构", .order, "责令改正"⟩
theorem rule_f40cfcc2e551_31 (e : Evidence) :
    review check_f40cfcc2e551_31 e = .matched ↔ confirmed check_f40cfcc2e551_31 e :=
  matched_iff check_f40cfcc2e551_31 e
example : tests check_f40cfcc2e551_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第三十五条（节选）　省人民代表大会常务委员会批准后的地方性法规，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_031b63057dbd_35 : Rule :=
  ⟨"省人民代表大会常务委员会批准后的地方性法规，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_031b63057dbd_35 (e : Evidence) :
    review check_031b63057dbd_35 e = .matched ↔ confirmed check_031b63057dbd_35 e :=
  matched_iff check_031b63057dbd_35 e
example : tests check_031b63057dbd_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第四十条（节选）　省人民代表大会常务委员会批准后的地方性法规解释，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_031b63057dbd_40 : Rule :=
  ⟨"省人民代表大会常务委员会批准后的地方性法规解释，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_031b63057dbd_40 (e : Evidence) :
    review check_031b63057dbd_40 e = .matched ↔ confirmed check_031b63057dbd_40 e :=
  matched_iff check_031b63057dbd_40 e
example : tests check_031b63057dbd_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第三十二条（节选）　违反城乡规划新建、改建、扩建大型商品流通市场的，由规划主管部门责令停止建设、限期改正，
明示承办与办理环节
-/
def check_6334d38d8d0a_32 : Rule :=
  ⟨"违反城乡规划新建、改建、扩建大型商品流通市场的，", false, .department, "规划主管部门", .order, "责令停止建设、限期改正"⟩
theorem rule_6334d38d8d0a_32 (e : Evidence) :
    review check_6334d38d8d0a_32 e = .matched ↔ confirmed check_6334d38d8d0a_32 e :=
  matched_iff check_6334d38d8d0a_32 e
example : tests check_6334d38d8d0a_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第六条（节选）　确需征收房屋的，由建设项目组织实施单位向房屋征收部门提交拟征收房屋范围的意见和规划部门出具的规划条件或者选址意见书、国土资源部门出具的项目符合土地利用总体规划的证明文件。
明示承办与办理环节
-/
def check_a5073362bb07_6 : Rule :=
  ⟨"确需征收房屋的，", false, .organization, "建设项目组织", .operation, "实施单位向房屋征收部门提交拟征收房屋范围的意见和规划部门出具的规划条件或者选址意见书、国土资源部门出具的项目符合土地利用总体规划的证明文件"⟩
theorem rule_a5073362bb07_6 (e : Evidence) :
    review check_a5073362bb07_6 e = .matched ↔ confirmed check_a5073362bb07_6 e :=
  matched_iff check_a5073362bb07_6 e
example : tests check_a5073362bb07_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第四十三条（节选）　本条例规定的房屋市场价格、异地补偿房屋价款，由具有相应资质的房地产价格评估机构评估确定。
明示承办与办理环节
-/
def check_a5073362bb07_43 : Rule :=
  ⟨"本条例规定的房屋市场价格、异地补偿房屋价款，", false, .agency, "具有相应资质的房地产价格评估机构", .supervision, "评估确定"⟩
theorem rule_a5073362bb07_43 (e : Evidence) :
    review check_a5073362bb07_43 e = .matched ↔ confirmed check_a5073362bb07_43 e :=
  matched_iff check_a5073362bb07_43 e
example : tests check_a5073362bb07_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第三十五条（节选）　违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行地下工程建设的，按照相对集中行政处罚权的规定，由综合执法部门责令停止建设；
明示承办与办理环节
-/
def check_6ec6308781b3_35 : Rule :=
  ⟨"违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行地下工程建设的，按照相对集中行政处罚权的规定，", false, .department, "综合执法部门", .order, "责令停止建设"⟩
theorem rule_6ec6308781b3_35 (e : Evidence) :
    review check_6ec6308781b3_35 e = .matched ↔ confirmed check_6ec6308781b3_35 e :=
  matched_iff check_6ec6308781b3_35 e
example : tests check_6ec6308781b3_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第十四条（节选）　供水设施建设工程的设计、施工、监理,应当由具有相应资质的单位承担,并遵守有关规范和技术标准。
明示承办与办理环节
-/
def check_4b925ffb6665_14 : Rule :=
  ⟨"供水设施建设工程的设计、施工、监理,应当", false, .unit, "具有相应资质的单位", .operation, "承担,并遵守有关规范和技术标准"⟩
theorem rule_4b925ffb6665_14 (e : Evidence) :
    review check_4b925ffb6665_14 e = .matched ↔ confirmed check_4b925ffb6665_14 e :=
  matched_iff check_4b925ffb6665_14 e
example : tests check_4b925ffb6665_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第四十一条（节选）　具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_4b925ffb6665_41 : Rule :=
  ⟨"具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_4b925ffb6665_41 (e : Evidence) :
    review check_4b925ffb6665_41 e = .matched ↔ confirmed check_4b925ffb6665_41 e :=
  matched_iff check_4b925ffb6665_41 e
example : tests check_4b925ffb6665_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第四十一条（节选）　客运经营者违反价格、工商行政、交通安全等有关法律、法规规定的,由相关行政管理部门依法处理。
明示承办与办理环节
-/
def check_aad1d9883f2f_41 : Rule :=
  ⟨"客运经营者违反价格、工商行政、交通安全等有关法律、法规规定的,", false, .department, "相关行政管理部门", .response, "依法处理"⟩
theorem rule_aad1d9883f2f_41 (e : Evidence) :
    review check_aad1d9883f2f_41 e = .matched ↔ confirmed check_aad1d9883f2f_41 e :=
  matched_iff check_aad1d9883f2f_41 e
example : tests check_aad1d9883f2f_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第三十条（节选）　损坏城市公共供水设施、设备的,由节水行政主管部门责令责任单位赔偿损失,可并处一千元至五千元罚款;情节严重的,并处五千元至一万元罚款。
明示承办与办理环节
-/
def check_4d2331ec7b76_30 : Rule :=
  ⟨"损坏城市公共供水设施、设备的,", false, .department, "节水行政主管部门", .order, "责令责任单位赔偿损失,可并处一千元至五千元罚款;情节严重的,并处五千元至一万元罚款"⟩
theorem rule_4d2331ec7b76_30 (e : Evidence) :
    review check_4d2331ec7b76_30 e = .matched ↔ confirmed check_4d2331ec7b76_30 e :=
  matched_iff check_4d2331ec7b76_30 e
example : tests check_4d2331ec7b76_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第八条（节选）　全市大气环境质量状况公报、大气环境质量预报和其他大气质量及污染防治方面的信息由市生态环境主管部门统一发布。
明示承办与办理环节
-/
def check_1f8d1c09cb9c_8 : Rule :=
  ⟨"全市大气环境质量状况公报、大气环境质量预报和其他大气质量及污染防治方面的信息", false, .department, "市生态环境主管部门", .publication, "统一发布"⟩
theorem rule_1f8d1c09cb9c_8 (e : Evidence) :
    review check_1f8d1c09cb9c_8 e = .matched ↔ confirmed check_1f8d1c09cb9c_8 e :=
  matched_iff check_1f8d1c09cb9c_8 e
example : tests check_1f8d1c09cb9c_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第五十九条（节选）　相关区（市）生产安全事故调查处理存在事实不清、责任不明等情形的，由市安全生产委员会责令纠正；
明示承办与办理环节
-/
def check_95956739203e_59 : Rule :=
  ⟨"相关区（市）生产安全事故调查处理存在事实不清、责任不明等情形的，", false, .committee, "市安全生产委员会", .order, "责令纠正"⟩
theorem rule_95956739203e_59 (e : Evidence) :
    review check_95956739203e_59 e = .matched ↔ confirmed check_95956739203e_59 e :=
  matched_iff check_95956739203e_59 e
example : tests check_95956739203e_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第六条（节选）　烟草专卖批发企业批发的卷烟、雪茄烟应当加注由市烟草专卖行政主管部门确定样式的专卖标识。
明示承办与办理环节
-/
def check_0c68bfe09d54_6 : Rule :=
  ⟨"烟草专卖批发企业批发的卷烟、雪茄烟应当加注", false, .department, "市烟草专卖行政主管部门", .decision, "确定样式的专卖标识"⟩
theorem rule_0c68bfe09d54_6 (e : Evidence) :
    review check_0c68bfe09d54_6 e = .matched ↔ confirmed check_0c68bfe09d54_6 e :=
  matched_iff check_0c68bfe09d54_6 e
example : tests check_0c68bfe09d54_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第五十条（节选）　被调查单位和个人不配合审计机关调查的，由审计机关责令改正，
明示承办与办理环节
-/
def check_f4da8b1917eb_50 : Rule :=
  ⟨"被调查单位和个人不配合审计机关调查的，", false, .body, "审计机关", .order, "责令改正"⟩
theorem rule_f4da8b1917eb_50 (e : Evidence) :
    review check_f4da8b1917eb_50 e = .matched ↔ confirmed check_f4da8b1917eb_50 e :=
  matched_iff check_f4da8b1917eb_50 e
example : tests check_f4da8b1917eb_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第十二条（节选）　各级保护区以及外围保护地带、海域保护区的具体范围，按照风景区规划确定并由崂山风景名胜区管理委员会公布。
明示承办与办理环节
-/
def check_2825c2053589_12 : Rule :=
  ⟨"各级保护区以及外围保护地带、海域保护区的具体范围，按照风景区规划确定并", false, .committee, "崂山风景名胜区管理委员会", .publication, "公布"⟩
theorem rule_2825c2053589_12 (e : Evidence) :
    review check_2825c2053589_12 e = .matched ↔ confirmed check_2825c2053589_12 e :=
  matched_iff check_2825c2053589_12 e
example : tests check_2825c2053589_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第三十六条（节选）　招牌设置技术规范由市市容和环境卫生主管部门负责组织编制并向社会公布。
明示承办与办理环节
-/
def check_eabe4aa2086b_36 : Rule :=
  ⟨"招牌设置技术规范", false, .department, "市市容和环境卫生主管部门", .drafting, "负责组织编制并向社会公布"⟩
theorem rule_eabe4aa2086b_36 (e : Evidence) :
    review check_eabe4aa2086b_36 e = .matched ↔ confirmed check_eabe4aa2086b_36 e :=
  matched_iff check_eabe4aa2086b_36 e
example : tests check_eabe4aa2086b_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第四十条（节选）　对不符合城市容貌标准的建（构）筑物或者设施，有关责任单位或者个人未在城市管理行政执法部门通知的期限内整改或者拆除的，经市、区（市）人民政府批准，由城市管理行政执法部门组织整改或者拆除。
明示承办与办理环节
-/
def check_eabe4aa2086b_40 : Rule :=
  ⟨"对不符合城市容貌标准的建（构）筑物或者设施，有关责任单位或者个人未在城市管理行政执法部门通知的期限内整改或者拆除的，经市、区（市）人民政府批准，", false, .department, "城市管理行政执法部门", .operation, "组织整改或者拆除"⟩
theorem rule_eabe4aa2086b_40 (e : Evidence) :
    review check_eabe4aa2086b_40 e = .matched ↔ confirmed check_eabe4aa2086b_40 e :=
  matched_iff check_eabe4aa2086b_40 e
example : tests check_eabe4aa2086b_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第十二条（节选）　对实行执法责任制工作不力或者问题突出的，由上级执法机关责令限期改正或者通报批评，
明示承办与办理环节
-/
def check_10df6be815cc_12 : Rule :=
  ⟨"对实行执法责任制工作不力或者问题突出的，", false, .body, "上级执法机关", .order, "责令限期改正或者通报批评"⟩
theorem rule_10df6be815cc_12 (e : Evidence) :
    review check_10df6be815cc_12 e = .matched ↔ confirmed check_10df6be815cc_12 e :=
  matched_iff check_10df6be815cc_12 e
example : tests check_10df6be815cc_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第三十三条（节选）　违反本条例规定对无居民海岛资源和生态环境造成损坏的，由海洋主管部门责令当事人限期恢复；
明示承办与办理环节
-/
def check_73d64131dfb5_33 : Rule :=
  ⟨"违反本条例规定对无居民海岛资源和生态环境造成损坏的，", false, .department, "海洋主管部门", .order, "责令当事人限期恢复"⟩
theorem rule_73d64131dfb5_33 (e : Evidence) :
    review check_73d64131dfb5_33 e = .matched ↔ confirmed check_73d64131dfb5_33 e :=
  matched_iff check_73d64131dfb5_33 e
example : tests check_73d64131dfb5_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第四十九条（节选）　本条例规定的吊销许可证处罚，由道路运输管理机构实施。
明示承办与办理环节
-/
def check_9b9ed1827e16_49 : Rule :=
  ⟨"本条例规定的吊销许可证处罚，", false, .agency, "道路运输管理机构", .operation, "实施"⟩
theorem rule_9b9ed1827e16_49 (e : Evidence) :
    review check_9b9ed1827e16_49 e = .matched ↔ confirmed check_9b9ed1827e16_49 e :=
  matched_iff check_9b9ed1827e16_49 e
example : tests check_9b9ed1827e16_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第四十三条（节选）　原档案的价值由档案行政管理部门认定。
明示承办与办理环节
-/
def check_51c366a4ef51_43 : Rule :=
  ⟨"原档案的价值", false, .department, "档案行政管理部门", .decision, "认定"⟩
theorem rule_51c366a4ef51_43 (e : Evidence) :
    review check_51c366a4ef51_43 e = .matched ↔ confirmed check_51c366a4ef51_43 e :=
  matched_iff check_51c366a4ef51_43 e
example : tests check_51c366a4ef51_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第三十四条（节选）　护堤护岸林木由河道主管机关组织营造和管护，
明示承办与办理环节
-/
def check_a4849ce809c9_34 : Rule :=
  ⟨"护堤护岸林木", false, .body, "河道主管机关", .operation, "组织营造和管护"⟩
theorem rule_a4849ce809c9_34 (e : Evidence) :
    review check_a4849ce809c9_34 e = .matched ↔ confirmed check_a4849ce809c9_34 e :=
  matched_iff check_a4849ce809c9_34 e
example : tests check_a4849ce809c9_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第三十五条（节选）　对河道管理范围内的阻水障碍物，由河道主管机关提出清障方案，
明示承办与办理环节
-/
def check_a4849ce809c9_35 : Rule :=
  ⟨"对河道管理范围内的阻水障碍物，", false, .body, "河道主管机关", .drafting, "提出清障方案"⟩
theorem rule_a4849ce809c9_35 (e : Evidence) :
    review check_a4849ce809c9_35 e = .matched ↔ confirmed check_a4849ce809c9_35 e :=
  matched_iff check_a4849ce809c9_35 e
example : tests check_a4849ce809c9_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第十二条（节选）　建设海洋牧场可能造成跨行政区域环境影响的，有关生态环境主管部门应当进行会商，经会商对环境影响评价结论有争议的，该海洋牧场建设项目的环境影响评价文件由其共同的上一级生态环境主管部门审批。
明示承办与办理环节
-/
def check_639bd327ba7c_12 : Rule :=
  ⟨"建设海洋牧场可能造成跨行政区域环境影响的，有关生态环境主管部门应当进行会商，经会商对环境影响评价结论有争议的，该海洋牧场建设项目的环境影响评价文件", false, .department, "其共同的上一级生态环境主管部门", .approval, "审批"⟩
theorem rule_639bd327ba7c_12 (e : Evidence) :
    review check_639bd327ba7c_12 e = .matched ↔ confirmed check_639bd327ba7c_12 e :=
  matched_iff check_639bd327ba7c_12 e
example : tests check_639bd327ba7c_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文节选
第二条（节选）　建成区范围由所在区（市）人民政府划定并向社会公布；
明示承办与办理环节
-/
def check_c6e3c9b6baa3_2 : Rule :=
  ⟨"建成区范围", false, .government, "所在区（市）人民政府", .decision, "划定并向社会公布"⟩
theorem rule_c6e3c9b6baa3_2 (e : Evidence) :
    review check_c6e3c9b6baa3_2 e = .matched ↔ confirmed check_c6e3c9b6baa3_2 e :=
  matched_iff check_c6e3c9b6baa3_2 e
example : tests check_c6e3c9b6baa3_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第六十三条（节选）　违反本条例第三十二条第一款规定的，对新建项目，由生态环境主管部门报经有批准权的人民政府批准，
明示承办与办理环节
-/
def check_d42550b1628a_63 : Rule :=
  ⟨"违反本条例第三十二条第一款规定的，对新建项目，", false, .department, "生态环境主管部门", .submission, "报经有批准权的人民政府批准"⟩
theorem rule_d42550b1628a_63 (e : Evidence) :
    review check_d42550b1628a_63 e = .matched ↔ confirmed check_d42550b1628a_63 e :=
  matched_iff check_d42550b1628a_63 e
example : tests check_d42550b1628a_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第二十三条（节选）　在村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由查处机关责令停止建设、限期改正；
明示承办与办理环节
-/
def check_c24146af72c0_23 : Rule :=
  ⟨"在村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，", false, .body, "查处机关", .order, "责令停止建设、限期改正"⟩
theorem rule_c24146af72c0_23 (e : Evidence) :
    review check_c24146af72c0_23 e = .matched ↔ confirmed check_c24146af72c0_23 e :=
  matched_iff check_c24146af72c0_23 e
example : tests check_c24146af72c0_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第二十三条（节选）　本规定具体应用中的问题由青岛市人民政府解释。
明示承办与办理环节
-/
def check_17611a428358_23 : Rule :=
  ⟨"本规定具体应用中的问题", false, .government, "青岛市人民政府", .response, "解释"⟩
theorem rule_17611a428358_23 (e : Evidence) :
    review check_17611a428358_23 e = .matched ↔ confirmed check_17611a428358_23 e :=
  matched_iff check_17611a428358_23 e
example : tests check_17611a428358_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第二十三条（节选）　饮用水水源保护区内的原有排污口，由区（市）人民政府责令限期拆除；
明示承办与办理环节
-/
def check_018cd44129b4_23 : Rule :=
  ⟨"饮用水水源保护区内的原有排污口，", false, .government, "区（市）人民政府", .order, "责令限期拆除"⟩
theorem rule_018cd44129b4_23 (e : Evidence) :
    review check_018cd44129b4_23 e = .matched ↔ confirmed check_018cd44129b4_23 e :=
  matched_iff check_018cd44129b4_23 e
example : tests check_018cd44129b4_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
