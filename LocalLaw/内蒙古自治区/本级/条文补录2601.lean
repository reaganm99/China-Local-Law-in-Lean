import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第五十五条（节选）　违反本条例第二十九条规定，新建居住区和社区未按照相关标准配套建设体育健身设施的，由旗县级以上人民政府有关部门责令限期改正。
限期指令核对
-/
def check_1ed447b22618_55 : Rule := ⟨"违反本条例第二十九条规定，新建居住区和社区未按照相关标准配套建设体育健身设施的", "旗县级以上人民政府有关部门", "", .deadline, "改正"⟩
theorem rule_1ed447b22618_55 (e : Evidence) :
    review check_1ed447b22618_55 e = .matched ↔ matched check_1ed447b22618_55 e :=
  matched_iff check_1ed447b22618_55 e
example : tests check_1ed447b22618_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第二十四条（节选）　用人单位拒不提供与缴纳社会保险费有关的用人情况、工资表、财务报表等资料，致使无法确定社会保险费应缴数额的，由劳动保障行政部门责令改正，
责令事项核对
-/
def check_84d842b52e57_24 : Rule := ⟨"用人单位拒不提供与缴纳社会保险费有关的用人情况、工资表、财务报表等资料，致使无法确定社会保险费应缴数额的", "劳动保障行政部门", "", .unmarked, "改正"⟩
theorem rule_84d842b52e57_24 (e : Evidence) :
    review check_84d842b52e57_24 e = .matched ↔ matched check_84d842b52e57_24 e :=
  matched_iff check_84d842b52e57_24 e
example : tests check_84d842b52e57_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第二十六条（节选）　用人单位违法招用未取得国家职业资格证书的劳动者从事涉及公共安全、人身健康、生命财产安全等特殊工种的，由劳动保障行政部门责令限期改正，
限期指令核对
-/
def check_84d842b52e57_26 : Rule := ⟨"用人单位违法招用未取得国家职业资格证书的劳动者从事涉及公共安全、人身健康、生命财产安全等特殊工种的", "劳动保障行政部门", "", .deadline, "改正"⟩
theorem rule_84d842b52e57_26 (e : Evidence) :
    review check_84d842b52e57_26 e = .matched ↔ matched check_84d842b52e57_26 e :=
  matched_iff check_84d842b52e57_26 e
example : tests check_84d842b52e57_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第六十四条（节选）　建设单位或者个人未经验线，擅自开工建设的，由建设项目所在地城市、旗县人民政府城乡规划主管部门责令停止建设，
责令事项核对
-/
def check_cb61adabdd67_64 : Rule := ⟨"建设单位或者个人未经验线，擅自开工建设的", "建设项目所在地城市、旗县人民政府城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_cb61adabdd67_64 (e : Evidence) :
    review check_cb61adabdd67_64 e = .matched ↔ matched check_cb61adabdd67_64 e :=
  matched_iff check_cb61adabdd67_64 e
example : tests check_cb61adabdd67_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第六十六条（节选）　违反本条例第五十二条第三款规定，宗教团体、宗教院校、宗教活动场所强迫公民、法人或者其他组织捐赠或者向其摊派的，由宗教事务部门责令限期改正；
限期指令核对
-/
def check_2e018201071f_66 : Rule := ⟨"违反本条例第五十二条第三款规定，宗教团体、宗教院校、宗教活动场所强迫公民、法人或者其他组织捐赠或者向其摊派的", "宗教事务部门", "", .deadline, "改正"⟩
theorem rule_2e018201071f_66 (e : Evidence) :
    review check_2e018201071f_66 e = .matched ↔ matched check_2e018201071f_66 e :=
  matched_iff check_2e018201071f_66 e
example : tests check_2e018201071f_66 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第五十五条（节选）　违反本办法第二十七条规定的，由管理节能工作的部门责令限期改正，
限期指令核对
-/
def check_bba3928a378a_55 : Rule := ⟨"违反本办法第二十七条规定的", "管理节能工作的部门", "", .deadline, "改正"⟩
theorem rule_bba3928a378a_55 (e : Evidence) :
    review check_bba3928a378a_55 e = .matched ↔ matched check_bba3928a378a_55 e :=
  matched_iff check_bba3928a378a_55 e
example : tests check_bba3928a378a_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第三十四条（节选）　医疗机构违反本办法第十四条规定，药品上市许可持有人、药品生产企业、药品经营企业、医疗机构违反本办法第十七条规定的，由药品监督管理部门责令改正，
责令事项核对
-/
def check_a3bd5ca8520a_34 : Rule := ⟨"医疗机构违反本办法第十四条规定，药品上市许可持有人、药品生产企业、药品经营企业、医疗机构违反本办法第十七条规定的", "药品监督管理部门", "", .unmarked, "改正"⟩
theorem rule_a3bd5ca8520a_34 (e : Evidence) :
    review check_a3bd5ca8520a_34 e = .matched ↔ matched check_a3bd5ca8520a_34 e :=
  matched_iff check_a3bd5ca8520a_34 e
example : tests check_a3bd5ca8520a_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第三十五条（节选）　医疗机构违反本办法第十八条、第十九条和第二十五条规定的，由药品监督管理部门责令限期改正，
限期指令核对
-/
def check_a3bd5ca8520a_35 : Rule := ⟨"医疗机构违反本办法第十八条、第十九条和第二十五条规定的", "药品监督管理部门", "", .deadline, "改正"⟩
theorem rule_a3bd5ca8520a_35 (e : Evidence) :
    review check_a3bd5ca8520a_35 e = .matched ↔ matched check_a3bd5ca8520a_35 e :=
  matched_iff check_a3bd5ca8520a_35 e
example : tests check_a3bd5ca8520a_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第三十六条（节选）　违反本办法第二十七条规定的，由药品监督管理部门责令限期改正，
限期指令核对
-/
def check_a3bd5ca8520a_36 : Rule := ⟨"违反本办法第二十七条规定的", "药品监督管理部门", "", .deadline, "改正"⟩
theorem rule_a3bd5ca8520a_36 (e : Evidence) :
    review check_a3bd5ca8520a_36 e = .matched ↔ matched check_a3bd5ca8520a_36 e :=
  matched_iff check_a3bd5ca8520a_36 e
example : tests check_a3bd5ca8520a_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第四十三条（节选）　违反本条例规定，企业未按照国家规定安排职工教育经费，或者挪用、侵占职工教育经费的，由人力资源和社会保障行政部门责令改正，
责令事项核对
-/
def check_2f69495977ac_43 : Rule := ⟨"违反本条例规定，企业未按照国家规定安排职工教育经费，或者挪用、侵占职工教育经费的", "人力资源和社会保障行政部门", "", .unmarked, "改正"⟩
theorem rule_2f69495977ac_43 (e : Evidence) :
    review check_2f69495977ac_43 e = .matched ↔ matched check_2f69495977ac_43 e :=
  matched_iff check_2f69495977ac_43 e
example : tests check_2f69495977ac_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第五十四条（节选）　违反本条例第二十七条规定，私分、挪用、截留或者侵占志愿服务活动经费的，由旗县级以上人民政府民政部门责令限期改正；
限期指令核对
-/
def check_14c79919037a_54 : Rule := ⟨"违反本条例第二十七条规定，私分、挪用、截留或者侵占志愿服务活动经费的", "旗县级以上人民政府民政部门", "", .deadline, "改正"⟩
theorem rule_14c79919037a_54 (e : Evidence) :
    review check_14c79919037a_54 e = .matched ↔ matched check_14c79919037a_54 e :=
  matched_iff check_14c79919037a_54 e
example : tests check_14c79919037a_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第五十五条（节选）　违反本条例第二十八条规定，伪造、变造或者出具、使用伪造、变造的志愿服务记录证明的，由旗县级以上人民政府民政部门责令限期改正，
限期指令核对
-/
def check_14c79919037a_55 : Rule := ⟨"违反本条例第二十八条规定，伪造、变造或者出具、使用伪造、变造的志愿服务记录证明的", "旗县级以上人民政府民政部门", "", .deadline, "改正"⟩
theorem rule_14c79919037a_55 (e : Evidence) :
    review check_14c79919037a_55 e = .matched ↔ matched check_14c79919037a_55 e :=
  matched_iff check_14c79919037a_55 e
example : tests check_14c79919037a_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第十六条（节选）　违反本规定第五条第四项规定，伪造产品产地的，伪造或者冒用他人厂名、厂址的，伪造或者冒用认证标志、防伪标志、商品条码、合格证书、检验报告的，由旗县级以上人民政府市场监督管理部门责令改正，
责令事项核对
-/
def check_2593753e4812_16 : Rule := ⟨"违反本规定第五条第四项规定，伪造产品产地的，伪造或者冒用他人厂名、厂址的，伪造或者冒用认证标志、防伪标志、商品条码、合格证书、检验报告的", "旗县级以上人民政府市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_2593753e4812_16 (e : Evidence) :
    review check_2593753e4812_16 e = .matched ↔ matched check_2593753e4812_16 e :=
  matched_iff check_2593753e4812_16 e
example : tests check_2593753e4812_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第五十三条（节选）　违反本条例规定，建设单位对不符合民用建筑节能强制性标准、绿色建筑标准要求的民用建筑项目出具竣工验收合格报告的，由旗县级以上人民政府住房和城乡建设行政主管部门责令改正，
责令事项核对
-/
def check_10b765ff0dd5_53 : Rule := ⟨"违反本条例规定，建设单位对不符合民用建筑节能强制性标准、绿色建筑标准要求的民用建筑项目出具竣工验收合格报告的", "旗县级以上人民政府住房和城乡建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_10b765ff0dd5_53 (e : Evidence) :
    review check_10b765ff0dd5_53 e = .matched ↔ matched check_10b765ff0dd5_53 e :=
  matched_iff check_10b765ff0dd5_53 e
example : tests check_10b765ff0dd5_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第四十六条（节选）　违反本条例规定，擅自移动湿地保护标志的，由旗县级以上人民政府林业草原主管部门责令限期改正；
限期指令核对
-/
def check_a1bf5b9fc344_46 : Rule := ⟨"违反本条例规定，擅自移动湿地保护标志的", "旗县级以上人民政府林业草原主管部门", "", .deadline, "改正"⟩
theorem rule_a1bf5b9fc344_46 (e : Evidence) :
    review check_a1bf5b9fc344_46 e = .matched ↔ matched check_a1bf5b9fc344_46 e :=
  matched_iff check_a1bf5b9fc344_46 e
example : tests check_a1bf5b9fc344_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第三十七条（节选）　新建城区、新建居住区未按照规划和标准建设养老服务设施的，或者老城区和已建成居住区未按照要求配备养老服务设施的，由旗县级以上人民政府城乡规划主管部门责令限期改正；
限期指令核对
-/
def check_bbafc62abd6b_37 : Rule := ⟨"新建城区、新建居住区未按照规划和标准建设养老服务设施的，或者老城区和已建成居住区未按照要求配备养老服务设施的", "旗县级以上人民政府城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_bbafc62abd6b_37 (e : Evidence) :
    review check_bbafc62abd6b_37 e = .matched ↔ matched check_bbafc62abd6b_37 e :=
  matched_iff check_bbafc62abd6b_37 e
example : tests check_bbafc62abd6b_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第三十五条（节选）　违反本条例规定，使用货车、拖拉机、三轮汽车、低速货车、客货两用车、摩托车、二轮和三轮电瓶车等车辆从事客运经营的，由旗县级以上人民政府交通运输主管部门责令改正，
责令事项核对
-/
def check_71cb0ec0684f_35 : Rule := ⟨"违反本条例规定，使用货车、拖拉机、三轮汽车、低速货车、客货两用车、摩托车、二轮和三轮电瓶车等车辆从事客运经营的", "旗县级以上人民政府交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_71cb0ec0684f_35 (e : Evidence) :
    review check_71cb0ec0684f_35 e = .matched ↔ matched check_71cb0ec0684f_35 e :=
  matched_iff check_71cb0ec0684f_35 e
example : tests check_71cb0ec0684f_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第五十四条（节选）　违反本条例第三十四条规定，快递企业经营快递业务不符合快递服务标准的，由自治区邮政管理部门责令改正，
责令事项核对
-/
def check_af706742a885_54 : Rule := ⟨"违反本条例第三十四条规定，快递企业经营快递业务不符合快递服务标准的", "自治区邮政管理部门", "", .unmarked, "改正"⟩
theorem rule_af706742a885_54 (e : Evidence) :
    review check_af706742a885_54 e = .matched ↔ matched check_af706742a885_54 e :=
  matched_iff check_af706742a885_54 e
example : tests check_af706742a885_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第五十九条（节选）　违反本条例规定，公民、法人和其他组织在申报非物质文化遗产代表性项目及其保护单位或者代表性传承人的过程中弄虚作假的，由旗县级以上人民政府文化主管部门责令改正，
责令事项核对
-/
def check_6aff1fe5dfaf_59 : Rule := ⟨"违反本条例规定，公民、法人和其他组织在申报非物质文化遗产代表性项目及其保护单位或者代表性传承人的过程中弄虚作假的", "旗县级以上人民政府文化主管部门", "", .unmarked, "改正"⟩
theorem rule_6aff1fe5dfaf_59 (e : Evidence) :
    review check_6aff1fe5dfaf_59 e = .matched ↔ matched check_6aff1fe5dfaf_59 e :=
  matched_iff check_6aff1fe5dfaf_59 e
example : tests check_6aff1fe5dfaf_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第四十八条（节选）　违反本条例第二十一条规定，食品小作坊、小餐饮店、小食杂店和食品摊贩不履行证件公示义务的，由旗县级以上人民政府食品安全监督管理部门责令限期改正；
限期指令核对
-/
def check_0c1b0e5c5225_48 : Rule := ⟨"违反本条例第二十一条规定，食品小作坊、小餐饮店、小食杂店和食品摊贩不履行证件公示义务的", "旗县级以上人民政府食品安全监督管理部门", "", .deadline, "改正"⟩
theorem rule_0c1b0e5c5225_48 (e : Evidence) :
    review check_0c1b0e5c5225_48 e = .matched ↔ matched check_0c1b0e5c5225_48 e :=
  matched_iff check_0c1b0e5c5225_48 e
example : tests check_0c1b0e5c5225_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第四十九条（节选）　违反本条例第二十三条、第二十六条、第二十八条规定，食品小作坊、小餐饮店和小食杂店在生产经营过程中不符合生产经营条件的，由旗县级以上人民政府食品安全监督管理部门责令限期改正，
限期指令核对
-/
def check_0c1b0e5c5225_49 : Rule := ⟨"违反本条例第二十三条、第二十六条、第二十八条规定，食品小作坊、小餐饮店和小食杂店在生产经营过程中不符合生产经营条件的", "旗县级以上人民政府食品安全监督管理部门", "", .deadline, "改正"⟩
theorem rule_0c1b0e5c5225_49 (e : Evidence) :
    review check_0c1b0e5c5225_49 e = .matched ↔ matched check_0c1b0e5c5225_49 e :=
  matched_iff check_0c1b0e5c5225_49 e
example : tests check_0c1b0e5c5225_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
