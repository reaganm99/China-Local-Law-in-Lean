import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第十五条（节选）　违反本条例规定，水泥制品生产企业应当使用散装水泥而未使用的，由所在地工业和信息化主管部门责令限期改正，
限期指令核对
-/
def check_e9342f51833b_15 : Rule := ⟨"违反本条例规定，水泥制品生产企业应当使用散装水泥而未使用的", "所在地工业和信息化主管部门", "", .deadline, "改正"⟩
theorem rule_e9342f51833b_15 (e : Evidence) :
    review check_e9342f51833b_15 e = .matched ↔ matched check_e9342f51833b_15 e :=
  matched_iff check_e9342f51833b_15 e
example : tests check_e9342f51833b_15 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第七十一条（节选）　违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由县级以上人民政府城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_e1b3cf9d3cad_71 : Rule := ⟨"违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "县级以上人民政府城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_e1b3cf9d3cad_71 (e : Evidence) :
    review check_e1b3cf9d3cad_71 e = .matched ↔ matched check_e1b3cf9d3cad_71 e :=
  matched_iff check_e1b3cf9d3cad_71 e
example : tests check_e1b3cf9d3cad_71 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第七十二条（节选）　违反本条例第四十五条第一款规定，建设工程勘测、设计单位违法进行勘测、设计的，由城市、县人民政府城乡规划主管部门责令限期改正，
限期指令核对
-/
def check_e1b3cf9d3cad_72 : Rule := ⟨"违反本条例第四十五条第一款规定，建设工程勘测、设计单位违法进行勘测、设计的", "城市、县人民政府城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_e1b3cf9d3cad_72 (e : Evidence) :
    review check_e1b3cf9d3cad_72 e = .matched ↔ matched check_e1b3cf9d3cad_72 e :=
  matched_iff check_e1b3cf9d3cad_72 e
example : tests check_e1b3cf9d3cad_72 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第三十四条（节选）　违反本条例第十六条规定，擅自改变出让合同规定的土地用途的，由县级以上人民政府土地主管部门责令限期改正；
限期指令核对
-/
def check_0a05f7f7fd9a_34 : Rule := ⟨"违反本条例第十六条规定，擅自改变出让合同规定的土地用途的", "县级以上人民政府土地主管部门", "", .deadline, "改正"⟩
theorem rule_0a05f7f7fd9a_34 (e : Evidence) :
    review check_0a05f7f7fd9a_34 e = .matched ↔ matched check_0a05f7f7fd9a_34 e :=
  matched_iff check_0a05f7f7fd9a_34 e
example : tests check_0a05f7f7fd9a_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第三十四条（节选）　违反本办法第十三条第二款规定，单位使用电子计算机进行会计核算的软件及其生成的会计凭证、会计账簿、财务会计报告和其他会计资料不符合会计制度规定的，由财政部门责令限期改正。
限期指令核对
-/
def check_306f0468118d_34 : Rule := ⟨"违反本办法第十三条第二款规定，单位使用电子计算机进行会计核算的软件及其生成的会计凭证、会计账簿、财务会计报告和其他会计资料不符合会计制度规定的", "财政部门", "", .deadline, "改正"⟩
theorem rule_306f0468118d_34 (e : Evidence) :
    review check_306f0468118d_34 e = .matched ↔ matched check_306f0468118d_34 e :=
  matched_iff check_306f0468118d_34 e
example : tests check_306f0468118d_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第七十条（节选）　经营者违反本办法第二十五条规定，销售没有商品名称、生产厂厂名、厂址等中文包装标识的商品的，由市场监督管理部门责令改正；
责令事项核对
-/
def check_35382b1984c0_70 : Rule := ⟨"经营者违反本办法第二十五条规定，销售没有商品名称、生产厂厂名、厂址等中文包装标识的商品的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_35382b1984c0_70 (e : Evidence) :
    review check_35382b1984c0_70 e = .matched ↔ matched check_35382b1984c0_70 e :=
  matched_iff check_35382b1984c0_70 e
example : tests check_35382b1984c0_70 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第六十条（节选）　违反本办法第三十七条第二款规定，擅自改变养老服务设施用途或者拆除的，由县级以上人民政府民政主管部门责令限期改正；
限期指令核对
-/
def check_a0a3e8b3a550_60 : Rule := ⟨"违反本办法第三十七条第二款规定，擅自改变养老服务设施用途或者拆除的", "县级以上人民政府民政主管部门", "", .deadline, "改正"⟩
theorem rule_a0a3e8b3a550_60 (e : Evidence) :
    review check_a0a3e8b3a550_60 e = .matched ↔ matched check_a0a3e8b3a550_60 e :=
  matched_iff check_a0a3e8b3a550_60 e
example : tests check_a0a3e8b3a550_60 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第四十八条（节选）　志愿服务组织、学校违反本条例规定，组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动的，由民政、教育主管部门责令改正；
责令事项核对
-/
def check_d543a621503f_48 : Rule := ⟨"志愿服务组织、学校违反本条例规定，组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动的", "民政、教育主管部门", "", .unmarked, "改正"⟩
theorem rule_d543a621503f_48 (e : Evidence) :
    review check_d543a621503f_48 e = .matched ↔ matched check_d543a621503f_48 e :=
  matched_iff check_d543a621503f_48 e
example : tests check_d543a621503f_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第四十四条（节选）　违反本条例第三十一条第二款规定的，由县级以上人民政府住房和城乡建设、自然资源主管部门责令停止违法行为，
责令事项核对
-/
def check_afc61c98027f_44 : Rule := ⟨"违反本条例第三十一条第二款规定的", "县级以上人民政府住房和城乡建设、自然资源主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_afc61c98027f_44 (e : Evidence) :
    review check_afc61c98027f_44 e = .matched ↔ matched check_afc61c98027f_44 e :=
  matched_iff check_afc61c98027f_44 e
example : tests check_afc61c98027f_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第五十五条（节选）　违反本条例的规定，用人单位未依法为残疾人缴纳社会保险费或者有其他侵犯残疾人劳动权益行为的，由县级以上人民政府有关主管部门责令改正，
责令事项核对
-/
def check_2d81521eaaf1_55 : Rule := ⟨"违反本条例的规定，用人单位未依法为残疾人缴纳社会保险费或者有其他侵犯残疾人劳动权益行为的", "县级以上人民政府有关主管部门", "", .unmarked, "改正"⟩
theorem rule_2d81521eaaf1_55 (e : Evidence) :
    review check_2d81521eaaf1_55 e = .matched ↔ matched check_2d81521eaaf1_55 e :=
  matched_iff check_2d81521eaaf1_55 e
example : tests check_2d81521eaaf1_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第四十五条（节选）　民办高等学校违反本条例规定，超过核定的招生计划招生的，由教育行政部门责令改正，
责令事项核对
-/
def check_f367c1328ca0_45 : Rule := ⟨"民办高等学校违反本条例规定，超过核定的招生计划招生的", "教育行政部门", "", .unmarked, "改正"⟩
theorem rule_f367c1328ca0_45 (e : Evidence) :
    review check_f367c1328ca0_45 e = .matched ↔ matched check_f367c1328ca0_45 e :=
  matched_iff check_f367c1328ca0_45 e
example : tests check_f367c1328ca0_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第五十六条（节选）　违反本条例第四十三条第一款规定，信用服务机构继续使用已停止公示的民营经济组织失信信息的，或者未及时在对外提供服务的平台撤除的，由县级以上人民政府发展改革部门责令改正；
责令事项核对
-/
def check_5d38638ae8f6_56 : Rule := ⟨"违反本条例第四十三条第一款规定，信用服务机构继续使用已停止公示的民营经济组织失信信息的，或者未及时在对外提供服务的平台撤除的", "县级以上人民政府发展改革部门", "", .unmarked, "改正"⟩
theorem rule_5d38638ae8f6_56 (e : Evidence) :
    review check_5d38638ae8f6_56 e = .matched ↔ matched check_5d38638ae8f6_56 e :=
  matched_iff check_5d38638ae8f6_56 e
example : tests check_5d38638ae8f6_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第三十条（节选）　违反本条例规定，开展气象探测活动未向省气象主管机构备案的，由县级以上气象主管机构责令改正，
责令事项核对
-/
def check_0e237a72c83b_30 : Rule := ⟨"违反本条例规定，开展气象探测活动未向省气象主管机构备案的", "县级以上气象主管机构", "", .unmarked, "改正"⟩
theorem rule_0e237a72c83b_30 (e : Evidence) :
    review check_0e237a72c83b_30 e = .matched ↔ matched check_0e237a72c83b_30 e :=
  matched_iff check_0e237a72c83b_30 e
example : tests check_0e237a72c83b_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第四十条（节选）　违反本条例第二十三条第二款规定，有关测绘项目未委托开展测绘成果质量检验检测的，由县级以上人民政府自然资源主管部门责令限期改正。
限期指令核对
-/
def check_7233263cad29_40 : Rule := ⟨"违反本条例第二十三条第二款规定，有关测绘项目未委托开展测绘成果质量检验检测的", "县级以上人民政府自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_7233263cad29_40 (e : Evidence) :
    review check_7233263cad29_40 e = .matched ↔ matched check_7233263cad29_40 e :=
  matched_iff check_7233263cad29_40 e
example : tests check_7233263cad29_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第四十五条（节选）　违反本条例第二十四条第二款规定，破坏或者擅自移动湿地自然保护区界标的，由湿地自然保护区管理机构责令限期恢复原状，
限期指令核对
-/
def check_017f367cf7cb_45 : Rule := ⟨"违反本条例第二十四条第二款规定，破坏或者擅自移动湿地自然保护区界标的", "湿地自然保护区管理机构", "", .deadline, "恢复原状"⟩
theorem rule_017f367cf7cb_45 (e : Evidence) :
    review check_017f367cf7cb_45 e = .matched ↔ matched check_017f367cf7cb_45 e :=
  matched_iff check_017f367cf7cb_45 e
example : tests check_017f367cf7cb_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第四十七条（节选）　违反本条例第三十六条第二款规定，在鄱阳湖湿地区域种植有碍湿地功能林木的，由所在地的县级人民政府林业主管部门责令停止违法行为，
责令事项核对
-/
def check_017f367cf7cb_47 : Rule := ⟨"违反本条例第三十六条第二款规定，在鄱阳湖湿地区域种植有碍湿地功能林木的", "所在地的县级人民政府林业主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_017f367cf7cb_47 (e : Evidence) :
    review check_017f367cf7cb_47 e = .matched ↔ matched check_017f367cf7cb_47 e :=
  matched_iff check_017f367cf7cb_47 e
example : tests check_017f367cf7cb_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第七十四条（节选）　物业服务企业的服务质量不符合服务规范和等级标准的，由县级以上人民政府房地产主管部门责令限期改正。
限期指令核对
-/
def check_6f620ce6e5e2_74 : Rule := ⟨"物业服务企业的服务质量不符合服务规范和等级标准的", "县级以上人民政府房地产主管部门", "", .deadline, "改正"⟩
theorem rule_6f620ce6e5e2_74 (e : Evidence) :
    review check_6f620ce6e5e2_74 e = .matched ↔ matched check_6f620ce6e5e2_74 e :=
  matched_iff check_6f620ce6e5e2_74 e
example : tests check_6f620ce6e5e2_74 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第七十四条（节选）　违反本条例，开采回采率、选矿回收率和综合利用率连续三年达不到矿山设计要求或者省人民政府地质矿产主管部门核定的指标的，由县级以上人民政府地质矿产主管部门责令限期改正；
限期指令核对
-/
def check_bf45389dc0e3_74 : Rule := ⟨"违反本条例，开采回采率、选矿回收率和综合利用率连续三年达不到矿山设计要求或者省人民政府地质矿产主管部门核定的指标的", "县级以上人民政府地质矿产主管部门", "", .deadline, "改正"⟩
theorem rule_bf45389dc0e3_74 (e : Evidence) :
    review check_bf45389dc0e3_74 e = .matched ↔ matched check_bf45389dc0e3_74 e :=
  matched_iff check_bf45389dc0e3_74 e
example : tests check_bf45389dc0e3_74 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第七十五条（节选）　违反本条例，采取破坏性开采方法开采矿产资源的，由省人民政府地质矿产主管部门责令限期改正，
限期指令核对
-/
def check_bf45389dc0e3_75 : Rule := ⟨"违反本条例，采取破坏性开采方法开采矿产资源的", "省人民政府地质矿产主管部门", "", .deadline, "改正"⟩
theorem rule_bf45389dc0e3_75 (e : Evidence) :
    review check_bf45389dc0e3_75 e = .matched ↔ matched check_bf45389dc0e3_75 e :=
  matched_iff check_bf45389dc0e3_75 e
example : tests check_bf45389dc0e3_75 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第三十二条（节选）　违反本条例第二十六条规定的，由水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_8b6d3b098901_32 : Rule := ⟨"违反本条例第二十六条规定的", "水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_8b6d3b098901_32 (e : Evidence) :
    review check_8b6d3b098901_32 e = .matched ↔ matched check_8b6d3b098901_32 e :=
  matched_iff check_8b6d3b098901_32 e
example : tests check_8b6d3b098901_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第六十五条（节选）　道路运输及相关业务经营者不再具备规定的许可条件的，由原许可机构责令限期整改；
限期指令核对
-/
def check_27675f8628bd_65 : Rule := ⟨"道路运输及相关业务经营者不再具备规定的许可条件的", "原许可机构", "", .deadline, "整改"⟩
theorem rule_27675f8628bd_65 (e : Evidence) :
    review check_27675f8628bd_65 e = .matched ↔ matched check_27675f8628bd_65 e :=
  matched_iff check_27675f8628bd_65 e
example : tests check_27675f8628bd_65 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第二十七条（节选）　违反本条例第二十四条第一款规定，生产、销售、使用不合格的含磷洗涤剂或者违法改变阳台、露台污水管道等户内污水收集系统的，由相关主管部门依法责令改正，
责令事项核对
-/
def check_cee3b18c0e6e_27 : Rule := ⟨"违反本条例第二十四条第一款规定，生产、销售、使用不合格的含磷洗涤剂或者违法改变阳台、露台污水管道等户内污水收集系统的", "相关主管部门", "依法", .unmarked, "改正"⟩
theorem rule_cee3b18c0e6e_27 (e : Evidence) :
    review check_cee3b18c0e6e_27 e = .matched ↔ matched check_cee3b18c0e6e_27 e :=
  matched_iff check_cee3b18c0e6e_27 e
example : tests check_cee3b18c0e6e_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第二十条（节选）　违反本办法第十三条规定，销售无采矿许可证开采的石料、粘土的，由县级以上人民政府自然资源主管部门责令改正，
责令事项核对
-/
def check_def7f30fb3e0_20 : Rule := ⟨"违反本办法第十三条规定，销售无采矿许可证开采的石料、粘土的", "县级以上人民政府自然资源主管部门", "", .unmarked, "改正"⟩
theorem rule_def7f30fb3e0_20 (e : Evidence) :
    review check_def7f30fb3e0_20 e = .matched ↔ matched check_def7f30fb3e0_20 e :=
  matched_iff check_def7f30fb3e0_20 e
example : tests check_def7f30fb3e0_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第三十六条（节选）　企业擅自变更或者解除职工协商代表的劳动合同的，由人力资源和社会保障主管部门责令改正，
责令事项核对
-/
def check_a9f5c93d8fb4_36 : Rule := ⟨"企业擅自变更或者解除职工协商代表的劳动合同的", "人力资源和社会保障主管部门", "", .unmarked, "改正"⟩
theorem rule_a9f5c93d8fb4_36 (e : Evidence) :
    review check_a9f5c93d8fb4_36 e = .matched ↔ matched check_a9f5c93d8fb4_36 e :=
  matched_iff check_a9f5c93d8fb4_36 e
example : tests check_a9f5c93d8fb4_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
