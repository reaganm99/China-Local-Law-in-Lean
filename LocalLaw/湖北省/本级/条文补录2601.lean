import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第四十二条（节选）　相对封闭区域的经营者违反本条例第十一条第一款规定，未明码标价的，由价格主管部门责令改正，
责令事项核对
-/
def check_6de1381e0511_42 : Rule := ⟨"相对封闭区域的经营者违反本条例第十一条第一款规定，未明码标价的", "价格主管部门", "", .unmarked, "改正"⟩
theorem rule_6de1381e0511_42 (e : Evidence) :
    review check_6de1381e0511_42 e = .matched ↔ matched check_6de1381e0511_42 e :=
  matched_iff check_6de1381e0511_42 e
example : tests check_6de1381e0511_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第三十三条（节选）　违反本条例，不按照规定实施扶持项目和使用资金的，由有关部门责令限期改正，
限期指令核对
-/
def check_c07c8100ec8d_33 : Rule := ⟨"违反本条例，不按照规定实施扶持项目和使用资金的", "有关部门", "", .deadline, "改正"⟩
theorem rule_c07c8100ec8d_33 (e : Evidence) :
    review check_c07c8100ec8d_33 e = .matched ↔ matched check_c07c8100ec8d_33 e :=
  matched_iff check_c07c8100ec8d_33 e
example : tests check_c07c8100ec8d_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第三十八条（节选）　违反本条例规定，单位未建立内部审计制度或者未开展内部审计工作的，由审计机关责令改正；
责令事项核对
-/
def check_2db6416b9e89_38 : Rule := ⟨"违反本条例规定，单位未建立内部审计制度或者未开展内部审计工作的", "审计机关", "", .unmarked, "改正"⟩
theorem rule_2db6416b9e89_38 (e : Evidence) :
    review check_2db6416b9e89_38 e = .matched ↔ matched check_2db6416b9e89_38 e :=
  matched_iff check_2db6416b9e89_38 e
example : tests check_2db6416b9e89_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第五十七条（节选）　违反本条例第十九条规定，农药、兽药经营者未按照规定建立、保存采购、销售台账，或者伪造、变造采购、销售台账的，由农业农村主管部门责令改正；
责令事项核对
-/
def check_c543ab12af9d_57 : Rule := ⟨"违反本条例第十九条规定，农药、兽药经营者未按照规定建立、保存采购、销售台账，或者伪造、变造采购、销售台账的", "农业农村主管部门", "", .unmarked, "改正"⟩
theorem rule_c543ab12af9d_57 (e : Evidence) :
    review check_c543ab12af9d_57 e = .matched ↔ matched check_c543ab12af9d_57 e :=
  matched_iff check_c543ab12af9d_57 e
example : tests check_c543ab12af9d_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第四十一条（节选）　违反本条例第十九条第一款规定，未束犬链牵引、戴嘴套或者装入犬袋犬笼的，由养犬登记机关责令改正；
责令事项核对
-/
def check_9375f55d4569_41 : Rule := ⟨"违反本条例第十九条第一款规定，未束犬链牵引、戴嘴套或者装入犬袋犬笼的", "养犬登记机关", "", .unmarked, "改正"⟩
theorem rule_9375f55d4569_41 (e : Evidence) :
    review check_9375f55d4569_41 e = .matched ↔ matched check_9375f55d4569_41 e :=
  matched_iff check_9375f55d4569_41 e
example : tests check_9375f55d4569_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第十六条（节选）　违反本条例规定，不办理矿产资源勘查许可证变更登记、延续登记、注销手续的，由登记管理机关责令限期改正；
限期指令核对
-/
def check_f9b96ddbc9d3_16 : Rule := ⟨"违反本条例规定，不办理矿产资源勘查许可证变更登记、延续登记、注销手续的", "登记管理机关", "", .deadline, "改正"⟩
theorem rule_f9b96ddbc9d3_16 (e : Evidence) :
    review check_f9b96ddbc9d3_16 e = .matched ↔ matched check_f9b96ddbc9d3_16 e :=
  matched_iff check_f9b96ddbc9d3_16 e
example : tests check_f9b96ddbc9d3_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第八十七条（节选）　违反本条例第四十七条第四款规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_5be3f7717b57_87 : Rule := ⟨"违反本条例第四十七条第四款规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_5be3f7717b57_87 (e : Evidence) :
    review check_5be3f7717b57_87 e = .matched ↔ matched check_5be3f7717b57_87 e :=
  matched_iff check_5be3f7717b57_87 e
example : tests check_5be3f7717b57_87 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第五十八条（节选）　违反本条例规定，在寺观教堂外利用投影、灯光或者其他方式营造大型露天宗教造像图像、影像的，由宗教事务部门责令改正，
责令事项核对
-/
def check_eb60720ae008_58 : Rule := ⟨"违反本条例规定，在寺观教堂外利用投影、灯光或者其他方式营造大型露天宗教造像图像、影像的", "宗教事务部门", "", .unmarked, "改正"⟩
theorem rule_eb60720ae008_58 (e : Evidence) :
    review check_eb60720ae008_58 e = .matched ↔ matched check_eb60720ae008_58 e :=
  matched_iff check_eb60720ae008_58 e
example : tests check_eb60720ae008_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第六十二条（节选）　未取得或者已丧失宗教教职人员资格，以宗教教职人员的身份进行宗教活动或者骗取钱财等违法活动的，由宗教事务部门责令改正；
责令事项核对
-/
def check_eb60720ae008_62 : Rule := ⟨"未取得或者已丧失宗教教职人员资格，以宗教教职人员的身份进行宗教活动或者骗取钱财等违法活动的", "宗教事务部门", "", .unmarked, "改正"⟩
theorem rule_eb60720ae008_62 (e : Evidence) :
    review check_eb60720ae008_62 e = .matched ↔ matched check_eb60720ae008_62 e :=
  matched_iff check_eb60720ae008_62 e
example : tests check_eb60720ae008_62 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第二十六条（节选）　本省设立的研究开发机构、高等院校违反规定，未提交科技报告、未汇交科技成果转化等相关信息的，由其主管部门责令改正；
责令事项核对
-/
def check_3c92c55ac398_26 : Rule := ⟨"本省设立的研究开发机构、高等院校违反规定，未提交科技报告、未汇交科技成果转化等相关信息的", "其主管部门", "", .unmarked, "改正"⟩
theorem rule_3c92c55ac398_26 (e : Evidence) :
    review check_3c92c55ac398_26 e = .matched ↔ matched check_3c92c55ac398_26 e :=
  matched_iff check_3c92c55ac398_26 e
example : tests check_3c92c55ac398_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第三十三条（节选）　违反本办法，将未经验收或验收不合格的房地产转让或交付使用的，由市、县建设行政主管部门责令限期改正，
限期指令核对
-/
def check_fda55aeaff0f_33 : Rule := ⟨"违反本办法，将未经验收或验收不合格的房地产转让或交付使用的", "市、县建设行政主管部门", "", .deadline, "改正"⟩
theorem rule_fda55aeaff0f_33 (e : Evidence) :
    review check_fda55aeaff0f_33 e = .matched ↔ matched check_fda55aeaff0f_33 e :=
  matched_iff check_fda55aeaff0f_33 e
example : tests check_fda55aeaff0f_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第二十七条（节选）　违反本办法规定，水土保持设施管护单位未按照规定保存水土保持设施清单和管护记录的，由县级以上人民政府水行政主管部门责令改正；
责令事项核对
-/
def check_278d154d3bcf_27 : Rule := ⟨"违反本办法规定，水土保持设施管护单位未按照规定保存水土保持设施清单和管护记录的", "县级以上人民政府水行政主管部门", "", .unmarked, "改正"⟩
theorem rule_278d154d3bcf_27 (e : Evidence) :
    review check_278d154d3bcf_27 e = .matched ↔ matched check_278d154d3bcf_27 e :=
  matched_iff check_278d154d3bcf_27 e
example : tests check_278d154d3bcf_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第四十七条（节选）　新建城区、新建居住区未按照规划和标准建设养老服务设施的，或者老城区和已建成居住区未按照要求配备养老服务设施的，由城乡规划主管部门责令限期改正；
限期指令核对
-/
def check_ae7d3f2562ee_47 : Rule := ⟨"新建城区、新建居住区未按照规划和标准建设养老服务设施的，或者老城区和已建成居住区未按照要求配备养老服务设施的", "城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_ae7d3f2562ee_47 (e : Evidence) :
    review check_ae7d3f2562ee_47 e = .matched ↔ matched check_ae7d3f2562ee_47 e :=
  matched_iff check_ae7d3f2562ee_47 e
example : tests check_ae7d3f2562ee_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第四十七条（节选）　有关用能单位未按照本办法第二十七条规定报送能源利用状况报告或者报告内容不实的，由节能行政主管部门责令限期改正；
限期指令核对
-/
def check_60eb3371f326_47 : Rule := ⟨"有关用能单位未按照本办法第二十七条规定报送能源利用状况报告或者报告内容不实的", "节能行政主管部门", "", .deadline, "改正"⟩
theorem rule_60eb3371f326_47 (e : Evidence) :
    review check_60eb3371f326_47 e = .matched ↔ matched check_60eb3371f326_47 e :=
  matched_iff check_60eb3371f326_47 e
example : tests check_60eb3371f326_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第三十五条（节选）　用人单位违反本条例第二十九条规定，减损依法履行职责的工会劳动法律监督员合法权益，对其进行打击报复的，由县级以上人民政府人力资源和社会保障部门责令改正；
责令事项核对
-/
def check_72726385ed4a_35 : Rule := ⟨"用人单位违反本条例第二十九条规定，减损依法履行职责的工会劳动法律监督员合法权益，对其进行打击报复的", "县级以上人民政府人力资源和社会保障部门", "", .unmarked, "改正"⟩
theorem rule_72726385ed4a_35 (e : Evidence) :
    review check_72726385ed4a_35 e = .matched ↔ matched check_72726385ed4a_35 e :=
  matched_iff check_72726385ed4a_35 e
example : tests check_72726385ed4a_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第五十四条（节选）　违反本条例第十八条规定，招标代理机构、造价咨询机构转让工程业务的，由建设行政主管部门责令改正，
责令事项核对
-/
def check_6f4ef5f0be3e_54 : Rule := ⟨"违反本条例第十八条规定，招标代理机构、造价咨询机构转让工程业务的", "建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_6f4ef5f0be3e_54 (e : Evidence) :
    review check_6f4ef5f0be3e_54 e = .matched ↔ matched check_6f4ef5f0be3e_54 e :=
  matched_iff check_6f4ef5f0be3e_54 e
example : tests check_6f4ef5f0be3e_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第四十二条（节选）　违反本条例第十八条第二款规定，为非法设置、使用无线电台（站）提供场所、设备等便利条件的，由省无线电管理机构责令改正；
责令事项核对
-/
def check_f4f7a9a06d81_42 : Rule := ⟨"违反本条例第十八条第二款规定，为非法设置、使用无线电台（站）提供场所、设备等便利条件的", "省无线电管理机构", "", .unmarked, "改正"⟩
theorem rule_f4f7a9a06d81_42 (e : Evidence) :
    review check_f4f7a9a06d81_42 e = .matched ↔ matched check_f4f7a9a06d81_42 e :=
  matched_iff check_f4f7a9a06d81_42 e
example : tests check_f4f7a9a06d81_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第三十七条（节选）　违反本条例第十七条第三款规定的，由县级以上气象主管机构责令停止违法行为，
责令事项核对
-/
def check_8d472559ef07_37 : Rule := ⟨"违反本条例第十七条第三款规定的", "县级以上气象主管机构", "", .unmarked, "停止违法行为"⟩
theorem rule_8d472559ef07_37 (e : Evidence) :
    review check_8d472559ef07_37 e = .matched ↔ matched check_8d472559ef07_37 e :=
  matched_iff check_8d472559ef07_37 e
example : tests check_8d472559ef07_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第三十五条（节选）　违反本条例第十三条第二款，水利工程管理者未按照规定进行注册登记的，由县级以上人民政府水行政主管部门责令限期改正；
限期指令核对
-/
def check_8fea2cc63fca_35 : Rule := ⟨"违反本条例第十三条第二款，水利工程管理者未按照规定进行注册登记的", "县级以上人民政府水行政主管部门", "", .deadline, "改正"⟩
theorem rule_8fea2cc63fca_35 (e : Evidence) :
    review check_8fea2cc63fca_35 e = .matched ↔ matched check_8fea2cc63fca_35 e :=
  matched_iff check_8fea2cc63fca_35 e
example : tests check_8fea2cc63fca_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第六十九条（节选）　违反本条例第二十六条规定，危害航道通航安全的，由交通运输主管部门责令改正，
责令事项核对
-/
def check_9e49b8e8a7f1_69 : Rule := ⟨"违反本条例第二十六条规定，危害航道通航安全的", "交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_9e49b8e8a7f1_69 (e : Evidence) :
    review check_9e49b8e8a7f1_69 e = .matched ↔ matched check_9e49b8e8a7f1_69 e :=
  matched_iff check_9e49b8e8a7f1_69 e
example : tests check_9e49b8e8a7f1_69 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第七十一条（节选）　违反本条例第四十七条第一款规定，无船舶证书、无船籍港且无船名船号的船舶从事客货运输的，由交通运输主管部门责令停止违法行为，
责令事项核对
-/
def check_9e49b8e8a7f1_71 : Rule := ⟨"违反本条例第四十七条第一款规定，无船舶证书、无船籍港且无船名船号的船舶从事客货运输的", "交通运输主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_9e49b8e8a7f1_71 (e : Evidence) :
    review check_9e49b8e8a7f1_71 e = .matched ↔ matched check_9e49b8e8a7f1_71 e :=
  matched_iff check_9e49b8e8a7f1_71 e
example : tests check_9e49b8e8a7f1_71 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第二十三条（节选）　国家机关、社会团体、企业事业单位和其他组织不履行本条例规定职责的，由法制宣传教育工作领导机构和有关主管部门责令限期改正；
限期指令核对
-/
def check_aee6523730c0_23 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织不履行本条例规定职责的", "法制宣传教育工作领导机构和有关主管部门", "", .deadline, "改正"⟩
theorem rule_aee6523730c0_23 (e : Evidence) :
    review check_aee6523730c0_23 e = .matched ↔ matched check_aee6523730c0_23 e :=
  matched_iff check_aee6523730c0_23 e
example : tests check_aee6523730c0_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第四十条（节选）　有关国家机关、国有企业事业单位和社会团体以及仲裁机构、公证机构、司法鉴定机构，对法律援助事项，未按本条例规定减免相关费用的，由其主管部门责令改正，
责令事项核对
-/
def check_09bf010a5a0e_40 : Rule := ⟨"有关国家机关、国有企业事业单位和社会团体以及仲裁机构、公证机构、司法鉴定机构，对法律援助事项，未按本条例规定减免相关费用的", "其主管部门", "", .unmarked, "改正"⟩
theorem rule_09bf010a5a0e_40 (e : Evidence) :
    review check_09bf010a5a0e_40 e = .matched ↔ matched check_09bf010a5a0e_40 e :=
  matched_iff check_09bf010a5a0e_40 e
example : tests check_09bf010a5a0e_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第五十条（节选）　经营者违反本条例第十一条第一项，未按照规定公示营业执照等法定证件、营业执照信息、营业执照电子链接标识或者特许人、被特许人的名称和标记的，由市场监督管理部门责令限期改正；
限期指令核对
-/
def check_95bd2cc527c3_50 : Rule := ⟨"经营者违反本条例第十一条第一项，未按照规定公示营业执照等法定证件、营业执照信息、营业执照电子链接标识或者特许人、被特许人的名称和标记的", "市场监督管理部门", "", .deadline, "改正"⟩
theorem rule_95bd2cc527c3_50 (e : Evidence) :
    review check_95bd2cc527c3_50 e = .matched ↔ matched check_95bd2cc527c3_50 e :=
  matched_iff check_95bd2cc527c3_50 e
example : tests check_95bd2cc527c3_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第五十二条（节选）　经营者违反本条例第二十四条，设定最低消费额、拒绝消费者自带酒水、收取开瓶费等不合理费用的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_95bd2cc527c3_52 : Rule := ⟨"经营者违反本条例第二十四条，设定最低消费额、拒绝消费者自带酒水、收取开瓶费等不合理费用的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_95bd2cc527c3_52 (e : Evidence) :
    review check_95bd2cc527c3_52 e = .matched ↔ matched check_95bd2cc527c3_52 e :=
  matched_iff check_95bd2cc527c3_52 e
example : tests check_95bd2cc527c3_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第六十八条（节选）　专业经营单位违反本条例第十五条第二款、第十六条第二款和第六十五条第一款，未按照规定接收专业经营设施设备或者未按照规定对专业经营设施设备进行维修、养护、更新的，由县级以上人民政府相关行政主管部门责令限期改正；
限期指令核对
-/
def check_298c3d502484_68 : Rule := ⟨"专业经营单位违反本条例第十五条第二款、第十六条第二款和第六十五条第一款，未按照规定接收专业经营设施设备或者未按照规定对专业经营设施设备进行维修、养护、更新的", "县级以上人民政府相关行政主管部门", "", .deadline, "改正"⟩
theorem rule_298c3d502484_68 (e : Evidence) :
    review check_298c3d502484_68 e = .matched ↔ matched check_298c3d502484_68 e :=
  matched_iff check_298c3d502484_68 e
example : tests check_298c3d502484_68 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第七十一条（节选）　建设单位、物业服务企业违反本条例第五十四条，销售或者变相销售停车位、车库的，由县级以上人民政府房产行政主管部门责令改正，
责令事项核对
-/
def check_298c3d502484_71 : Rule := ⟨"建设单位、物业服务企业违反本条例第五十四条，销售或者变相销售停车位、车库的", "县级以上人民政府房产行政主管部门", "", .unmarked, "改正"⟩
theorem rule_298c3d502484_71 (e : Evidence) :
    review check_298c3d502484_71 e = .matched ↔ matched check_298c3d502484_71 e :=
  matched_iff check_298c3d502484_71 e
example : tests check_298c3d502484_71 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第三十七条（节选）　违反本条例第十八条第三款规定，在石家河遗址保护范围内进行取土、打井、挖建沟渠池塘、深翻土地、建坟、立碑等影响文物安全活动的，由天门市人民政府文物行政部门责令限期恢复原状；
限期指令核对
-/
def check_a11a0060db5d_37 : Rule := ⟨"违反本条例第十八条第三款规定，在石家河遗址保护范围内进行取土、打井、挖建沟渠池塘、深翻土地、建坟、立碑等影响文物安全活动的", "天门市人民政府文物行政部门", "", .deadline, "恢复原状"⟩
theorem rule_a11a0060db5d_37 (e : Evidence) :
    review check_a11a0060db5d_37 e = .matched ↔ matched check_a11a0060db5d_37 e :=
  matched_iff check_a11a0060db5d_37 e
example : tests check_a11a0060db5d_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第二十六条（节选）　违反本条例规定，开采回采率、采矿贫化率和选矿回收率连续三年达不到矿山设计要求或者省地质矿产部门核定的指标的，由县级以上地质矿产管理部门责令限期改正；
限期指令核对
-/
def check_5816917c217b_26 : Rule := ⟨"违反本条例规定，开采回采率、采矿贫化率和选矿回收率连续三年达不到矿山设计要求或者省地质矿产部门核定的指标的", "县级以上地质矿产管理部门", "", .deadline, "改正"⟩
theorem rule_5816917c217b_26 (e : Evidence) :
    review check_5816917c217b_26 e = .matched ↔ matched check_5816917c217b_26 e :=
  matched_iff check_5816917c217b_26 e
example : tests check_5816917c217b_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第三十六条（节选）　违反本条例第十四条第四款规定，计划用水单位虚报、瞒报、伪造、篡改原始用水记录台账的，由水行政主管部门责令限期改正；
限期指令核对
-/
def check_bc94d2a8ca32_36 : Rule := ⟨"违反本条例第十四条第四款规定，计划用水单位虚报、瞒报、伪造、篡改原始用水记录台账的", "水行政主管部门", "", .deadline, "改正"⟩
theorem rule_bc94d2a8ca32_36 (e : Evidence) :
    review check_bc94d2a8ca32_36 e = .matched ↔ matched check_bc94d2a8ca32_36 e :=
  matched_iff check_bc94d2a8ca32_36 e
example : tests check_bc94d2a8ca32_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第三十二条（节选）　单位或者个人向水体排放或者施用未经无害化处理的人畜粪便的，由所在地乡（镇）人民政府责令限期整改；
限期指令核对
-/
def check_3a961b5359b9_32 : Rule := ⟨"单位或者个人向水体排放或者施用未经无害化处理的人畜粪便的", "所在地乡（镇）人民政府", "", .deadline, "整改"⟩
theorem rule_3a961b5359b9_32 (e : Evidence) :
    review check_3a961b5359b9_32 e = .matched ↔ matched check_3a961b5359b9_32 e :=
  matched_iff check_3a961b5359b9_32 e
example : tests check_3a961b5359b9_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第四十一条（节选）　已经依法取得道路运输经营许可的经营者，经监督检查发现其在经营过程中不符合法定条件，或者取得道路运输经营许可后连续6个月未从事相应经营活动的，由县级以上运管机构责令改正，
责令事项核对
-/
def check_6c94a8a8a5c2_41 : Rule := ⟨"已经依法取得道路运输经营许可的经营者，经监督检查发现其在经营过程中不符合法定条件，或者取得道路运输经营许可后连续6个月未从事相应经营活动的", "县级以上运管机构", "", .unmarked, "改正"⟩
theorem rule_6c94a8a8a5c2_41 (e : Evidence) :
    review check_6c94a8a8a5c2_41 e = .matched ↔ matched check_6c94a8a8a5c2_41 e :=
  matched_iff check_6c94a8a8a5c2_41 e
example : tests check_6c94a8a8a5c2_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第五十一条（节选）　邮政企业违反本条例第八条第四款规定，擅自转让或者改变划拨土地和配套建设的邮政营业场所、邮件处理场所用途的，由邮政管理部门责令限期改正；
限期指令核对
-/
def check_2c9507505cfe_51 : Rule := ⟨"邮政企业违反本条例第八条第四款规定，擅自转让或者改变划拨土地和配套建设的邮政营业场所、邮件处理场所用途的", "邮政管理部门", "", .deadline, "改正"⟩
theorem rule_2c9507505cfe_51 (e : Evidence) :
    review check_2c9507505cfe_51 e = .matched ↔ matched check_2c9507505cfe_51 e :=
  matched_iff check_2c9507505cfe_51 e
example : tests check_2c9507505cfe_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第五十六条（节选）　违反本条例第二十三条第二款规定，船舶水污染物接收单位未按照规定接收船舶交付的船舶水污染物的，由船舶污染防治主管部门责令改正，
责令事项核对
-/
def check_5dcb054b2bcb_56 : Rule := ⟨"违反本条例第二十三条第二款规定，船舶水污染物接收单位未按照规定接收船舶交付的船舶水污染物的", "船舶污染防治主管部门", "", .unmarked, "改正"⟩
theorem rule_5dcb054b2bcb_56 (e : Evidence) :
    review check_5dcb054b2bcb_56 e = .matched ↔ matched check_5dcb054b2bcb_56 e :=
  matched_iff check_5dcb054b2bcb_56 e
example : tests check_5dcb054b2bcb_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第五十八条（节选）　违反本条例第二十九条第一款规定，船舶排放明显可见黑烟的，由船舶污染防治主管部门责令改正，
责令事项核对
-/
def check_5dcb054b2bcb_58 : Rule := ⟨"违反本条例第二十九条第一款规定，船舶排放明显可见黑烟的", "船舶污染防治主管部门", "", .unmarked, "改正"⟩
theorem rule_5dcb054b2bcb_58 (e : Evidence) :
    review check_5dcb054b2bcb_58 e = .matched ↔ matched check_5dcb054b2bcb_58 e :=
  matched_iff check_5dcb054b2bcb_58 e
example : tests check_5dcb054b2bcb_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第二十三条（节选）　违反本条例规定，未取得防雷装置检测资质以及超出资质范围开展业务的，由县级以上气象主管机构责令停止违法行为，
责令事项核对
-/
def check_0be4e1b69f9a_23 : Rule := ⟨"违反本条例规定，未取得防雷装置检测资质以及超出资质范围开展业务的", "县级以上气象主管机构", "", .unmarked, "停止违法行为"⟩
theorem rule_0be4e1b69f9a_23 (e : Evidence) :
    review check_0be4e1b69f9a_23 e = .matched ↔ matched check_0be4e1b69f9a_23 e :=
  matched_iff check_0be4e1b69f9a_23 e
example : tests check_0be4e1b69f9a_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
