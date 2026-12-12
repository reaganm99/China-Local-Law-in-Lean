import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第五十七条（节选）　平台经济、共享经济等经营者滥用市场支配地位、破坏市场竞争秩序的，由市场监督管理部门责令停止违法行为，
责令事项核对
-/
def check_383ee5cc2574_57 : Rule := ⟨"平台经济、共享经济等经营者滥用市场支配地位、破坏市场竞争秩序的", "市场监督管理部门", "", .unmarked, "停止违法行为"⟩
theorem rule_383ee5cc2574_57 (e : Evidence) :
    review check_383ee5cc2574_57 e = .matched ↔ matched check_383ee5cc2574_57 e :=
  matched_iff check_383ee5cc2574_57 e
example : tests check_383ee5cc2574_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第二十五条（节选）　违反本条例第十一条规定，在传统村落保护范围内进行建设活动，在建筑高度、体量、色彩、风格和材料等方面与传统村落风貌不相协调的，由县（市、区）人民政府住房和城乡建设主管部门责令限期改正，
限期指令核对
-/
def check_a313fc5eb6e1_25 : Rule := ⟨"违反本条例第十一条规定，在传统村落保护范围内进行建设活动，在建筑高度、体量、色彩、风格和材料等方面与传统村落风貌不相协调的", "县（市、区）人民政府住房和城乡建设主管部门", "", .deadline, "改正"⟩
theorem rule_a313fc5eb6e1_25 (e : Evidence) :
    review check_a313fc5eb6e1_25 e = .matched ↔ matched check_a313fc5eb6e1_25 e :=
  matched_iff check_a313fc5eb6e1_25 e
example : tests check_a313fc5eb6e1_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第二十九条（节选）　用人单位有本条例第六条第一项至第八项所列情形之一的，由人力资源和社会保障部门责令改正。
责令事项核对
-/
def check_869b89dc5a13_29 : Rule := ⟨"用人单位有本条例第六条第一项至第八项所列情形之一的", "人力资源和社会保障部门", "", .unmarked, "改正"⟩
theorem rule_869b89dc5a13_29 (e : Evidence) :
    review check_869b89dc5a13_29 e = .matched ↔ matched check_869b89dc5a13_29 e :=
  matched_iff check_869b89dc5a13_29 e
example : tests check_869b89dc5a13_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第三十条（节选）　用人单位有本条例第七条第一项至第八项所列情形之一的，由人力资源和社会保障部门责令改正，
责令事项核对
-/
def check_869b89dc5a13_30 : Rule := ⟨"用人单位有本条例第七条第一项至第八项所列情形之一的", "人力资源和社会保障部门", "", .unmarked, "改正"⟩
theorem rule_869b89dc5a13_30 (e : Evidence) :
    review check_869b89dc5a13_30 e = .matched ↔ matched check_869b89dc5a13_30 e :=
  matched_iff check_869b89dc5a13_30 e
example : tests check_869b89dc5a13_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第二十八条（节选）　违反本条例第十三条第二款规定，擅自变更土地开发整理项目设计的，由县级以上人民政府自然资源行政部门责令限期改正；
限期指令核对
-/
def check_1cfac0445d67_28 : Rule := ⟨"违反本条例第十三条第二款规定，擅自变更土地开发整理项目设计的", "县级以上人民政府自然资源行政部门", "", .deadline, "改正"⟩
theorem rule_1cfac0445d67_28 (e : Evidence) :
    review check_1cfac0445d67_28 e = .matched ↔ matched check_1cfac0445d67_28 e :=
  matched_iff check_1cfac0445d67_28 e
example : tests check_1cfac0445d67_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第四十条（节选）　违反本条例第三十六条规定，侵占、损毁、非法移动地质环境保护设备、设施和标志的，由县级以上人民政府地质环境主管部门责令改正，
责令事项核对
-/
def check_d18d4c4b1a83_40 : Rule := ⟨"违反本条例第三十六条规定，侵占、损毁、非法移动地质环境保护设备、设施和标志的", "县级以上人民政府地质环境主管部门", "", .unmarked, "改正"⟩
theorem rule_d18d4c4b1a83_40 (e : Evidence) :
    review check_d18d4c4b1a83_40 e = .matched ↔ matched check_d18d4c4b1a83_40 e :=
  matched_iff check_d18d4c4b1a83_40 e
example : tests check_d18d4c4b1a83_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第五十六条（节选）　违反本条例第十九条规定损毁城市花草树木、绿化设施的，由城市管理部门责令停止侵害，
责令事项核对
-/
def check_c80f74b9c063_56 : Rule := ⟨"违反本条例第十九条规定损毁城市花草树木、绿化设施的", "城市管理部门", "", .unmarked, "停止侵害"⟩
theorem rule_c80f74b9c063_56 (e : Evidence) :
    review check_c80f74b9c063_56 e = .matched ↔ matched check_c80f74b9c063_56 e :=
  matched_iff check_c80f74b9c063_56 e
example : tests check_c80f74b9c063_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第十九条（节选）　违反本条例第十六条规定，非法转让、出租、抵押划拨土地使用权的，由县级以上人民政府自然资源部门责令改正，
责令事项核对
-/
def check_76d5e200440f_19 : Rule := ⟨"违反本条例第十六条规定，非法转让、出租、抵押划拨土地使用权的", "县级以上人民政府自然资源部门", "", .unmarked, "改正"⟩
theorem rule_76d5e200440f_19 (e : Evidence) :
    review check_76d5e200440f_19 e = .matched ↔ matched check_76d5e200440f_19 e :=
  matched_iff check_76d5e200440f_19 e
example : tests check_76d5e200440f_19 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第四十八条（节选）　违反本条例第十九条第一款规定，未按照规定成立管理组织的，由宗教事务部门责令改正；
责令事项核对
-/
def check_39a4b2aab65b_48 : Rule := ⟨"违反本条例第十九条第一款规定，未按照规定成立管理组织的", "宗教事务部门", "", .unmarked, "改正"⟩
theorem rule_39a4b2aab65b_48 (e : Evidence) :
    review check_39a4b2aab65b_48 e = .matched ↔ matched check_39a4b2aab65b_48 e :=
  matched_iff check_39a4b2aab65b_48 e
example : tests check_39a4b2aab65b_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第四十三条（节选）　违反本办法第十九条规定，发布招标公告不合要求的，由有关行政监督部门责令限期改正；
限期指令核对
-/
def check_4067b4996b07_43 : Rule := ⟨"违反本办法第十九条规定，发布招标公告不合要求的", "有关行政监督部门", "", .deadline, "改正"⟩
theorem rule_4067b4996b07_43 (e : Evidence) :
    review check_4067b4996b07_43 e = .matched ↔ matched check_4067b4996b07_43 e :=
  matched_iff check_4067b4996b07_43 e
example : tests check_4067b4996b07_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第四十五条（节选）　违反本办法第二十九条、第三十五条规定，有关行政监督部门参与组建评标委员会、干预中标人的确定的，由行政监察部门责令改正，
责令事项核对
-/
def check_4067b4996b07_45 : Rule := ⟨"违反本办法第二十九条、第三十五条规定，有关行政监督部门参与组建评标委员会、干预中标人的确定的", "行政监察部门", "", .unmarked, "改正"⟩
theorem rule_4067b4996b07_45 (e : Evidence) :
    review check_4067b4996b07_45 e = .matched ↔ matched check_4067b4996b07_45 e :=
  matched_iff check_4067b4996b07_45 e
example : tests check_4067b4996b07_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第二十二条（节选）　师范院校和非师范院校中接受师范教育的毕业生以及到中小学或者职业中学任教的非师范大中专院校应届毕业生在服务期内不从事教育教学工作的，由县级以上人民政府教育行政部门责令改正；
责令事项核对
-/
def check_971b2ff5f8e6_22 : Rule := ⟨"师范院校和非师范院校中接受师范教育的毕业生以及到中小学或者职业中学任教的非师范大中专院校应届毕业生在服务期内不从事教育教学工作的", "县级以上人民政府教育行政部门", "", .unmarked, "改正"⟩
theorem rule_971b2ff5f8e6_22 (e : Evidence) :
    review check_971b2ff5f8e6_22 e = .matched ↔ matched check_971b2ff5f8e6_22 e :=
  matched_iff check_971b2ff5f8e6_22 e
example : tests check_971b2ff5f8e6_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第三十六条（节选）　取得港口经营许可证的经营人不再具备法定许可条件继续经营的，由有管辖权的港口管理机构责令限期整改；
限期指令核对
-/
def check_45418695b22d_36 : Rule := ⟨"取得港口经营许可证的经营人不再具备法定许可条件继续经营的", "有管辖权的港口管理机构", "", .deadline, "整改"⟩
theorem rule_45418695b22d_36 (e : Evidence) :
    review check_45418695b22d_36 e = .matched ↔ matched check_45418695b22d_36 e :=
  matched_iff check_45418695b22d_36 e
example : tests check_45418695b22d_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第二十二条（节选）　违反本条例第十条第三款规定，将水泥生产企业生产的散装水泥进行包装后销售的，由散装水泥管理机构责令改正，
责令事项核对
-/
def check_b23c350477b5_22 : Rule := ⟨"违反本条例第十条第三款规定，将水泥生产企业生产的散装水泥进行包装后销售的", "散装水泥管理机构", "", .unmarked, "改正"⟩
theorem rule_b23c350477b5_22 (e : Evidence) :
    review check_b23c350477b5_22 e = .matched ↔ matched check_b23c350477b5_22 e :=
  matched_iff check_b23c350477b5_22 e
example : tests check_b23c350477b5_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第二十三条（节选）　违反本条例第十五条第一款规定现场机器搅拌混凝土的，由建设行政主管部门责令停止违法行为，
责令事项核对
-/
def check_b23c350477b5_23 : Rule := ⟨"违反本条例第十五条第一款规定现场机器搅拌混凝土的", "建设行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_b23c350477b5_23 (e : Evidence) :
    review check_b23c350477b5_23 e = .matched ↔ matched check_b23c350477b5_23 e :=
  matched_iff check_b23c350477b5_23 e
example : tests check_b23c350477b5_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第五十一条（节选）　违反本条例规定，公共数据资源授权运营机构超出授权范围开展公共数据资源开发、产品经营和技术服务的，由县级以上人民政府数据主管部门责令限期改正，
限期指令核对
-/
def check_466adab482f1_51 : Rule := ⟨"违反本条例规定，公共数据资源授权运营机构超出授权范围开展公共数据资源开发、产品经营和技术服务的", "县级以上人民政府数据主管部门", "", .deadline, "改正"⟩
theorem rule_466adab482f1_51 (e : Evidence) :
    review check_466adab482f1_51 e = .matched ↔ matched check_466adab482f1_51 e :=
  matched_iff check_466adab482f1_51 e
example : tests check_466adab482f1_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第三十九条（节选）　违反本条例第二十二条第一款、第二款规定，未经考古调查、勘探进行工程建设的，由文物行政部门责令改正。
责令事项核对
-/
def check_62f449e0197c_39 : Rule := ⟨"违反本条例第二十二条第一款、第二款规定，未经考古调查、勘探进行工程建设的", "文物行政部门", "", .unmarked, "改正"⟩
theorem rule_62f449e0197c_39 (e : Evidence) :
    review check_62f449e0197c_39 e = .matched ↔ matched check_62f449e0197c_39 e :=
  matched_iff check_62f449e0197c_39 e
example : tests check_62f449e0197c_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第三十一条（节选）　违反本条例第二十三条规定，推广未经试验、示范或者未经专家论证的植物保护新技术、新产品的，由县级以上人民政府农业农村主管部门责令停止违法行为；
责令事项核对
-/
def check_3b05063f65c1_31 : Rule := ⟨"违反本条例第二十三条规定，推广未经试验、示范或者未经专家论证的植物保护新技术、新产品的", "县级以上人民政府农业农村主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_3b05063f65c1_31 (e : Evidence) :
    review check_3b05063f65c1_31 e = .matched ↔ matched check_3b05063f65c1_31 e :=
  matched_iff check_3b05063f65c1_31 e
example : tests check_3b05063f65c1_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第六十五条（节选）　违反本条例第二十六条第一款规定，建设单位、物业服务企业未履行承接查验义务的，由县级以上人民政府物业管理行政主管部门责令限期改正；
限期指令核对
-/
def check_f6cb45b649f8_65 : Rule := ⟨"违反本条例第二十六条第一款规定，建设单位、物业服务企业未履行承接查验义务的", "县级以上人民政府物业管理行政主管部门", "", .deadline, "改正"⟩
theorem rule_f6cb45b649f8_65 (e : Evidence) :
    review check_f6cb45b649f8_65 e = .matched ↔ matched check_f6cb45b649f8_65 e :=
  matched_iff check_f6cb45b649f8_65 e
example : tests check_f6cb45b649f8_65 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第四十一条（节选）　违反本条例第二十四条第一款规定，新建、改建、扩建的绿色建筑项目未按照国家和本省相关规定采用绿色建材的，由县级以上人民政府住房和城乡建设主管部门责令限期改正；
限期指令核对
-/
def check_373c4c22b665_41 : Rule := ⟨"违反本条例第二十四条第一款规定，新建、改建、扩建的绿色建筑项目未按照国家和本省相关规定采用绿色建材的", "县级以上人民政府住房和城乡建设主管部门", "", .deadline, "改正"⟩
theorem rule_373c4c22b665_41 (e : Evidence) :
    review check_373c4c22b665_41 e = .matched ↔ matched check_373c4c22b665_41 e :=
  matched_iff check_373c4c22b665_41 e
example : tests check_373c4c22b665_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第五十四条（节选）　违反本条例第四十二条第二至第五项规定，危害通信设施安全的，由省通信管理机构责令改正；
责令事项核对
-/
def check_7fc5fe70fe96_54 : Rule := ⟨"违反本条例第四十二条第二至第五项规定，危害通信设施安全的", "省通信管理机构", "", .unmarked, "改正"⟩
theorem rule_7fc5fe70fe96_54 (e : Evidence) :
    review check_7fc5fe70fe96_54 e = .matched ↔ matched check_7fc5fe70fe96_54 e :=
  matched_iff check_7fc5fe70fe96_54 e
example : tests check_7fc5fe70fe96_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第二十九条（节选）　违反本条例第十六条规定，网约车聚合平台未落实核验责任或者不配合县级以上人民政府交通运输主管部门调取查阅相关数据信息的，由县级以上人民政府交通运输主管部门责令限期改正；
限期指令核对
-/
def check_64b038802951_29 : Rule := ⟨"违反本条例第十六条规定，网约车聚合平台未落实核验责任或者不配合县级以上人民政府交通运输主管部门调取查阅相关数据信息的", "县级以上人民政府交通运输主管部门", "", .deadline, "改正"⟩
theorem rule_64b038802951_29 (e : Evidence) :
    review check_64b038802951_29 e = .matched ↔ matched check_64b038802951_29 e :=
  matched_iff check_64b038802951_29 e
example : tests check_64b038802951_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第三十条（节选）　违反本条例第二十三条第一款规定，机动车驾驶员培训经营者不在指定的教练路线和时间进行培训的，由县级以上人民政府交通运输主管部门责令改正；
责令事项核对
-/
def check_64b038802951_30 : Rule := ⟨"违反本条例第二十三条第一款规定，机动车驾驶员培训经营者不在指定的教练路线和时间进行培训的", "县级以上人民政府交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_64b038802951_30 (e : Evidence) :
    review check_64b038802951_30 e = .matched ↔ matched check_64b038802951_30 e :=
  matched_iff check_64b038802951_30 e
example : tests check_64b038802951_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第四十条（节选）　违反本条例规定，擅自在韶山风景名胜区进行建设活动的，由韶山市人民政府责令停止违法行为，
责令事项核对
-/
def check_0810c7e216df_40 : Rule := ⟨"违反本条例规定，擅自在韶山风景名胜区进行建设活动的", "韶山市人民政府", "", .unmarked, "停止违法行为"⟩
theorem rule_0810c7e216df_40 (e : Evidence) :
    review check_0810c7e216df_40 e = .matched ↔ matched check_0810c7e216df_40 e :=
  matched_iff check_0810c7e216df_40 e
example : tests check_0810c7e216df_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第三十二条（节选）　小作坊、小餐饮违反本条例第十一条第一款、第十九条第一款规定的，由县级以上人民政府市场监督管理部门责令改正；
责令事项核对
-/
def check_8f5076f2d086_32 : Rule := ⟨"小作坊、小餐饮违反本条例第十一条第一款、第十九条第一款规定的", "县级以上人民政府市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_8f5076f2d086_32 (e : Evidence) :
    review check_8f5076f2d086_32 e = .matched ↔ matched check_8f5076f2d086_32 e :=
  matched_iff check_8f5076f2d086_32 e
example : tests check_8f5076f2d086_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第三十三条（节选）　小作坊、小餐饮违反本条例第八条、第十七条规定，未取得食品生产加工小作坊许可证、食品小经营许可证，从事食品生产加工或者经营活动的，由县级以上人民政府市场监督管理部门责令改正，
责令事项核对
-/
def check_8f5076f2d086_33 : Rule := ⟨"小作坊、小餐饮违反本条例第八条、第十七条规定，未取得食品生产加工小作坊许可证、食品小经营许可证，从事食品生产加工或者经营活动的", "县级以上人民政府市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_8f5076f2d086_33 (e : Evidence) :
    review check_8f5076f2d086_33 e = .matched ↔ matched check_8f5076f2d086_33 e :=
  matched_iff check_8f5076f2d086_33 e
example : tests check_8f5076f2d086_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第五十九条（节选）　违反本条例第三十条规定，高速公路经营者未按照规定纳入联网收费管理或者足额解缴车辆通行费的，由省人民政府交通运输主管部门责令改正，
责令事项核对
-/
def check_d85874de50f2_59 : Rule := ⟨"违反本条例第三十条规定，高速公路经营者未按照规定纳入联网收费管理或者足额解缴车辆通行费的", "省人民政府交通运输主管部门", "", .unmarked, "改正"⟩
theorem rule_d85874de50f2_59 (e : Evidence) :
    review check_d85874de50f2_59 e = .matched ↔ matched check_d85874de50f2_59 e :=
  matched_iff check_d85874de50f2_59 e
example : tests check_d85874de50f2_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
